
require_relative 'lib/editor_hooks'
require_relative 'lib/timer/timer_hooks'

Redmine::Plugin.register :inplace_issue_editor do
  name 'Redmineflux Inline Issue Editor plugin'
  author 'Arean Narrayan'
  author_url 'https://github.com/Arean82'
  description 'Enables seamless inline editing of various fields in Redmine, enhancing user experience and productivity with real-time updates and support for custom fields/plugins.'
  version '6.0.0'
  url 'https://github.com/Arean82/inplace_issue_editor'
  requires_redmine version_or_higher: '5.0.0'
  settings partial: 'settings/blank_pages'
end
