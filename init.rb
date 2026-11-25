if Redmine::VERSION::MAJOR == 4
  require_relative './lib/editor_hooks.rb'
  require_relative './lib/timer/timer_hooks.rb'
elsif Redmine::VERSION::MAJOR >= 5
  require File.expand_path('./lib/editor_hooks.rb', __dir__)
  require File.expand_path('./lib/timer/timer_hooks.rb', __dir__)
end

Redmine::Plugin.register :inplace_issue_editor do
  name        'Redmineflux Inline Issue Editor plugin'
  author      'Arean Narrayan'
  author_url  'https://github.com/Arean82'
  description 'Professional inline editing for Redmine issues, projects, and custom fields. ' \
              'Supports issue list, issue detail, project table, and project card views with ' \
              'clean searchable dropdowns, permission-aware controls, and zero layout disruption.'
  version     '7.0.0'
  url         'https://github.com/Arean82/inplace_issue_editor'
  requires_redmine version_or_higher: '5.0.0'
  settings partial: 'settings/blank_pages'
end
