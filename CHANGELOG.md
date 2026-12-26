# apparmor Cookbook CHANGELOG

This file is used to list changes made in each version of the apparmor cookbook.

## [5.1.0](https://github.com/sous-chefs/apparmor/compare/v5.0.1...v5.1.0) (2026-12-26)


### Features

* support inline and templated AppArmor profiles ([#178](https://github.com/sous-chefs/apparmor/issues/178)) ([7666398](https://github.com/sous-chefs/apparmor/commit/76663983afbec77db999ca1beb54a8c0502d46b3))

## [5.0.1](https://github.com/sous-chefs/apparmor/compare/apparmor-v5.0.0...apparmor-v5.0.1) (2026-10-10)


### Bug Fixes

* sync AppArmor cookbook release versions ([#175](https://github.com/sous-chefs/apparmor/issues/175)) ([7cae613](https://github.com/sous-chefs/apparmor/commit/7cae613049b222a153af55023992f6d7c374ca34))

## [5.0.0](https://github.com/sous-chefs/apparmor/compare/apparmor-v4.1.15...apparmor-v5.0.0) (2026-03-17)


### ⚠ BREAKING CHANGES

* recipes/default.rb and attributes removed. Use apparmor_service resource instead.

### Features

* modernize cookbook to custom resources ([#69](https://github.com/sous-chefs/apparmor/issues/69)) ([e351250](https://github.com/sous-chefs/apparmor/commit/e351250f5a58995da04115ec8f6034544dc786d0))

## [4.1.15](https://github.com/sous-chefs/apparmor/compare/apparmor-v4.1.14...apparmor-v4.1.15) (2026-01-15)


### Bug Fixes

* **docs:** Fix the README and resource documentation ([#68](https://github.com/sous-chefs/apparmor/issues/68)) ([ce301f5](https://github.com/sous-chefs/apparmor/commit/ce301f59bcd5444aaea9d6487329aae921e8b3fa))
* remove EOL platforms and update to supported versions ([#66](https://github.com/sous-chefs/apparmor/issues/66)) ([6969c61](https://github.com/sous-chefs/apparmor/commit/6969c6161a0ac2c90fecc0646aafac5c12b6e227))

## [4.1.14](https://github.com/sous-chefs/apparmor/compare/apparmor-v4.1.13...apparmor-v4.1.14) (2025-10-15)


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#56](https://github.com/sous-chefs/apparmor/issues/56)) ([d3c4cc4](https://github.com/sous-chefs/apparmor/commit/d3c4cc47ac651c29895d1e997b6a400119417e3e))
* **ci:** Update workflows to use release pipeline ([#57](https://github.com/sous-chefs/apparmor/issues/57)) ([e691ca9](https://github.com/sous-chefs/apparmor/commit/e691ca9032c6397b50f845980939976ef5abdcc2))

## 4.1.6 - *2023-03-02*

* Fix yaml

## 4.1.5 - *2023-03-01*

* Update workflows to 2.0.1
* Remove mdl and replace with markdownlint-cli2

## 4.1.1 - *2023-02-13*

* Remove delivery folder

## 4.1.0 - *2021-09-16*

* Fix issues when running in a docker container
* Fix disabling apparmor on Ubuntu 18.04
* Set `delay_mins` to 1 to help with CI problems

## 4.0.0 - *2021-09-15*

* Sous Chef Adoption
* Enable `unified_mode` and require Chef 15.3 or later
* Add `node['apparmor']['automatic_reboot']` attribute which is set to false by default to allow for automatic rebooting after enabling or disabling AppArmor.
* Add grub config to set `apparmor=0` when being disabled
* Run `aa-remove-unknown` when removing a policy so that it gets properly removed
* Add Debian testing

## 3.1.0 (2019-08-05)

* Remove ChefSpec matchers which are no longer necessary - [@tas50](https://github.com/tas50)
* Test Ubuntu 18.04 - [@tas50](https://github.com/tas50)
* Require Chef 12.7 or later - [@tas50](https://github.com/tas50)
* Remove EOL Ubuntu 14.04 testing - [@tas50](https://github.com/tas50)
* fix failures when removing apparmor on Ubuntu 18.04
* Remove respond_to in the metaadata - [@tas50](https://github.com/tas50)
* Modernize testing setup - [@tas50](https://github.com/tas50)

## 3.0.2 (2017-11-14)

* Resolve FC108 warning

## 3.0.1 (2017-08-17)

* Test with local delivery and not Rake
* Update apache2 license string to be a SPDX compliant string
* Resolve Chef 14 deprecation warnings
* Move maintainer information into the readme
* Convert tests to InSpec and use dokken images in Travis

## 3.0.0 (2017-02-14)

* Require Chef 12.5 and remove compat_resource
* Added integration testing in Travis CI

## 2.0.3 (2016-12-22)

* Remove Gemfile.lock file
* Depend on the latest compat_resource
* Add ChefSpec matchers
* Cookstyle and copyright header updates

## 2.0.2 (2016-09-15)

* Disable FC016
* Format markdown and clarify that we require Chef 12.1
* Add chef_version metadata and remove chef 11 compat code
* Depend on compat_resource 12.14+

## v2.0.1 (2015-11-10)

* Fix usage of variables in the custom resource

## v2.0.0 (2015-10-22)

* Converted the LWRP to a 12.5 custom resource with 12.X compatibility provided by compat_resource. This cookbook now requires Chef 12
* Updated Travis to use kitchen-docker for full integration tests and chefdk for lint/unit testing
* Added the Chef standard rubocop config
* Updated development dependencies in the Gemfile
* Fixed the integration test policy to sucessfully parse

## v1.0.0 (2015-09-23)

WARNING: This is a breaking release that includes a refactor of the default behavior and the inclusion of a LWRP

* Default behavior is now to install and enable AppArmor instead of disable / remove
* Added new LWRP for managing AppArmor policies. See the Readme for usage.
* Added bats tests in Test Kitchen

## v0.9.4 (2015-09-11)

* Updated Kitchen CI config for the latest format and platforms
* Updated Travis testing to include modern ruby releases
* Added basic cookbook convergence Chefspec
* Updated Berksfile to 3.0 format and remove apt/yum dependencies
* Updated Opscode -> Chef Software Inc.
* Updated Contributing and Testing documentation
* Updated development dependencies in the Gemfile
* Added a maintainers file and a Rake task for generating the md file from a toml file
* Migrated from opscode-cookbooks to chef-cookbooks
* Add cookbook release badge to the readme
* Set the minimum supported Chef release to 11
* Add a Rakefile for simplified testing
* Moved attributes/apparmor.rb to attributes/default.rb
* Added a chefignore file
* Added long_description, source_url and issues_url metadata

## v0.9.2

### Bug

* Fix an issue where apparmor cannot be stopped by the service on Ubuntu 9.10+

## v0.9.0

* First public release
