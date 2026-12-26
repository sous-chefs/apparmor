# frozen_string_literal: true

require 'spec_helper'

describe 'apparmor_policy' do
  step_into :apparmor_policy
  platform 'ubuntu', '24.04'

  context 'action :add with defaults' do
    recipe do
      apparmor_policy 'my_policy'
    end

    it { is_expected.to create_cookbook_file('/etc/apparmor.d/my_policy') }

    it do
      is_expected.to create_cookbook_file('/etc/apparmor.d/my_policy').with(
        owner: 'root',
        group: 'root',
        mode: '0644'
      )
    end

    it { is_expected.to nothing_service('apparmor') }
  end

  context 'action :add with source_cookbook' do
    recipe do
      apparmor_policy 'my_policy' do
        source_cookbook 'acme_profiles'
      end
    end

    it do
      is_expected.to create_cookbook_file('/etc/apparmor.d/my_policy').with(
        cookbook: 'acme_profiles'
      )
    end
  end

  context 'action :add with source_filename' do
    recipe do
      apparmor_policy 'my_policy' do
        source_filename 'custom_name'
      end
    end

    it do
      is_expected.to create_cookbook_file('/etc/apparmor.d/my_policy').with(
        source: 'custom_name'
      )
    end
  end

  context 'action :remove' do
    recipe do
      apparmor_policy 'my_policy' do
        action :remove
      end
    end

    it { is_expected.to delete_file('/etc/apparmor.d/my_policy') }
    it { is_expected.to nothing_service('apparmor') }
    it { is_expected.to nothing_execute('aa-remove-unknown') }
  end

  context 'inline profiles' do
    recipe do
      apparmor_policy 'manage worker' do
        profile_name 'usr.bin.worker'
        content 'profile worker {}'
      end
    end

    it { is_expected.to create_file('/etc/apparmor.d/usr.bin.worker').with(content: 'profile worker {}', mode: '0644') }
    it { expect(chef_run.file('/etc/apparmor.d/usr.bin.worker')).to notify('service[apparmor]').to(:reload).immediately }
  end

  context 'template profiles' do
    recipe do
      apparmor_policy 'worker' do
        source_cookbook 'profiles'
        template_source 'worker.erb'
        variables directory: '/var/data'
      end
    end

    it do
      is_expected.to create_template('/etc/apparmor.d/worker').with(
        source: 'worker.erb', cookbook: 'profiles', variables: { directory: '/var/data' }
      )
    end
  end

  context 'removing a named profile' do
    recipe do
      apparmor_policy 'remove worker' do
        profile_name 'usr.bin.worker'
        action :remove
      end
    end

    it { is_expected.to delete_file('/etc/apparmor.d/usr.bin.worker') }
  end

  [:add, :remove].each do |operation|
    context "unsafe path on #{operation}" do
      recipe do
        apparmor_policy '../other' do
          action operation
        end
      end

      it { expect { chef_run }.to raise_error(ArgumentError, /relative path/) }
    end
  end

  context 'conflicting sources' do
    recipe do
      apparmor_policy 'worker' do
        content 'profile worker {}'
        source_filename 'worker'
      end
    end

    it { expect { chef_run }.to raise_error(ArgumentError, /content/) }
  end

  context 'protected profiles' do
    recipe do
      apparmor_policy 'private' do
        template_source 'private.erb'
        validate_profile true
        file_mode '0600'
        backup false
        sensitive true
        replace_existing false
      end
    end

    it do
      is_expected.to create_template_if_missing('/etc/apparmor.d/private').with(
        mode: '0600', backup: false, sensitive: true
      )
    end

    it 'checks the staged file without loading it into the kernel' do
      resource = chef_run.template('/etc/apparmor.d/private')
      candidate = '/tmp/staged "private" profile'
      expect(resource).to receive(:shell_out!).with('apparmor_parser', '--skip-kernel-load', '--skip-cache', candidate)
      expect(resource.verify.fetch(0).verify(candidate)).to be(true)
    end

    it 'propagates parser failures' do
      resource = chef_run.template('/etc/apparmor.d/private')
      allow(resource).to receive(:shell_out!).and_raise('parser failed')
      expect { resource.verify.fetch(0).verify('/tmp/profile') }.to raise_error('parser failed')
    end
  end

  context 'ordinary cookbook profile' do
    recipe do
      apparmor_policy 'ordinary'
    end

    it { expect(chef_run.cookbook_file('/etc/apparmor.d/ordinary').verify).to be_empty }
    it { is_expected.to create_cookbook_file('/etc/apparmor.d/ordinary').with(backup: 5, sensitive: false) }
  end

  context 'private profile removal' do
    recipe do
      apparmor_policy 'private' do
        sensitive true
        backup 2
        action :remove
      end
    end

    it { is_expected.to delete_file('/etc/apparmor.d/private').with(backup: 2, sensitive: true) }
  end
end
