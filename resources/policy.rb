# frozen_string_literal: true

provides :apparmor_policy
unified_mode true

property :source_cookbook, String
property :source_filename, String

property :profile_name, String, default: lazy { name }
property :content, String
property :template_source, String
property :variables, Hash, default: {}

property :validate_profile, [true, false], default: false
property :replace_existing, [true, false], default: true
property :backup, [Integer, FalseClass], default: 5, callbacks: { 'must be false or non-negative' => ->(value) { value == false || value >= 0 } }
property :file_mode, String, default: '0644', regex: /\A0?[0-7]{3}\z/

action_class do
  def profile_path
    filename = new_resource.profile_name
    if filename.empty? || filename.match?(/[[:cntrl:]]/) || filename.split('/', -1).any? { |part| ['', '.', '..'].include?(part) }
      raise ArgumentError, 'profile_name must be a relative path without empty, . or .. components'
    end

    "/etc/apparmor.d/#{filename}"
  end

  def profile_resource
    if new_resource.content
      raise ArgumentError, 'content cannot be combined with a source' if new_resource.source_cookbook || new_resource.source_filename || new_resource.template_source
    end
    raise ArgumentError, 'variables require template_source' unless new_resource.template_source || new_resource.variables.empty?
    raise ArgumentError, 'template_source conflicts with source_filename' if new_resource.template_source && new_resource.source_filename

    return :file if new_resource.content
    return :template if new_resource.template_source

    :cookbook_file
  end
end

action :add do
  declare_resource(profile_resource, profile_path) do
    content new_resource.content if new_resource.content
    if new_resource.template_source
      source new_resource.template_source
      variables new_resource.variables
    end
    cookbook new_resource.source_cookbook if new_resource.source_cookbook
    source new_resource.source_filename if new_resource.source_filename
    owner 'root'
    group 'root'
    mode new_resource.file_mode
    backup new_resource.backup
    sensitive new_resource.sensitive
    action :create_if_missing unless new_resource.replace_existing
    if new_resource.validate_profile
      verify do |candidate|
        shell_out!('apparmor_parser', '--skip-kernel-load', '--skip-cache', candidate)
        true
      end
    end
    notifies :reload, 'service[apparmor]', :immediately
  end

  service 'apparmor' do
    supports status: true, restart: true, reload: true
    action [:nothing]
  end
end

action :remove do
  file profile_path do
    backup new_resource.backup
    sensitive new_resource.sensitive
    action :delete
    notifies :reload, 'service[apparmor]', :immediately
    notifies :run, 'execute[aa-remove-unknown]', :immediately
  end

  service 'apparmor' do
    supports status: true, restart: true, reload: true
    action :nothing
  end

  execute 'aa-remove-unknown' do
    action :nothing
  end
end
