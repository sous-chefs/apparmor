# apparmor_policy

[Back to resource list](../README.md#custom-resources)

Adds or removes AppArmor policy files.

## Actions

| Action | Description |
| --- | --- |
| `:add` | Adds a new AppArmor policy using a provided policy file (default) |
| `:remove` | Removes a specified AppArmor policy |

## Properties

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | String | Resource name | The name of the policy as stored in `/etc/apparmor.d/` |
| `source_cookbook` | String | | Cookbook to source the policy file from if not in the same cookbook |
| `source_filename` | String | | Name of the source file if it doesn't match the resource name |
| `profile_name` | String | Resource name | Destination relative to `/etc/apparmor.d/` for add and remove. Use existing directories and omit empty, `.` and `..` components. |
| `content` | String | unset | Inline policy. Omit all source properties. |
| `template_source` | String | unset | ERB template from the calling cookbook or `source_cookbook`. Omit `source_filename`. |
| `variables` | Hash | `{}` | Values available to the ERB template as instance variables. |
| `validate_profile` | Boolean | `false` | Check a staged complete profile with `apparmor_parser` before installing. Leave off for include fragments. |
| `replace_existing` | Boolean | `true` | Set to false to create only missing files and leave existing content and metadata alone. |
| `file_mode` | String | `0644` | Octal permissions for installed root-owned files. |
| `backup` | Integer or false | `5` | Number of Chef backups for updates and removal. Set false to disable. |
| `sensitive` | Boolean | `false` | Suppress Chef file diffs, including on removal. Set backup separately. |

## Examples

### Validate before installation

```ruby
apparmor_policy 'usr.bin.worker' do
  validate_profile true
  file_mode '0600'
  sensitive true
  backup false
end
```

Install AppArmor first. The [parser](https://manpages.debian.org/bookworm/apparmor/apparmor_parser.8.en.html) checks the candidate without loading it or using its cache.


### Render a profile from a template

```ruby
apparmor_policy 'manage worker policy' do
  profile_name 'usr.bin.worker'
  template_source 'worker.erb'
  variables directory: '/var/data'
end
```

### Manage an inline local include

```ruby
apparmor_policy 'local/usr.bin.worker' do
  content "/var/data/report r,\n"
end
```

The parent profile must include this local file.


### Basic usage

```ruby
apparmor_policy 'my_super_app'
```

### Policy from a different cookbook

```ruby
apparmor_policy 'my_super_app' do
  source_cookbook 'acme_apparmor_profiles'
  source_filename 'my_super_app_am_policy'
end
```

### Remove a policy

```ruby
apparmor_policy 'my_super_app' do
  action :remove
end
```
