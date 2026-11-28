<h1 align="center">Inplace Issue Editor Plugin</h1>

<p align="center">
  <strong>Click-to-edit any Redmine issue field from the list or detail view — no full-page reload, no lost context.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Redmine-6.0.7%2B%20%7C%207.x-red?logo=ruby&logoColor=white" alt="Redmine 6.0.7+" />
  <img src="https://img.shields.io/badge/version-1.0.0-blue" alt="Version" />
  <img src="https://img.shields.io/badge/Ruby-3.2+-CC342D?logo=ruby&logoColor=white" alt="Ruby" />
  <img src="https://img.shields.io/badge/Rails-7.x-CC0000?logo=rubyonrails&logoColor=white" alt="Rails" />
  <img src="https://img.shields.io/badge/JavaScript-ES6+-F7DF1E?logo=javascript&logoColor=black" alt="JavaScript" />
  <img src="https://img.shields.io/badge/license-GPL--2.0-blue" alt="License" />
</p>

<p align="center">
  <strong>Author & Maintainer:</strong> Arean Narrayan (<a href="mailto:arean@synorastudio.in">arean@synorastudio.in</a>) ·
  <a href="https://github.com/Arean82/inplace_issue_editor">GitHub</a> ·
  <a href="#installation">Installation</a>
</p>

---

## Overview

The Inplace Issue Editor Plugin adds click-to-edit capability universally across Redmine — working seamlessly on the issue list, issue detail views, project tables, project cards, and custom queries without requiring any third-party plugins. Every standard field — status, priority, assignee, due date, estimated time — and every configured custom field is editable in place. Changes save immediately without a page reload. The audit trail is identical to standard form edits.

```
Click field → Edit value → Save → Continue — no navigation, no reload, no lost context
```

Redmine's default edit flow requires opening a full form for every field change. Triaging ten issues means ten full-page loads. Sprint planning requires navigating into each issue to reassign or re-estimate. This plugin removes that overhead entirely.

---

## Screenshots

<!--
  SCREENSHOT GUIDELINES FOR CONTRIBUTORS:
  - Resolution: 1280 x 720 pixels (16:9 ratio)
  - Format: PNG (no JPEG — text must be crisp)
  - Browser: Use Chrome at 100% zoom, hide bookmarks bar
  - Data: Use demo data with realistic names (no "test123" or "admin")
  - Theme: Use the Scarlet or Daisy theme
  - Crop: Full page width, no browser chrome, no OS taskbar
  - Naming: inplace-editor-{view-name}.png (lowercase, hyphens)
  - Location: assets/images/
-->

### List View Inplace Editing

<!-- TODO: Add screenshot — 1280x720 PNG showing the issue list with an active inplace edit field open (e.g. assignee dropdown visible) -->
![List View inplace Editing](assets/images/inplace-editor-list-view.png)

*Edit any field directly from the issue list — filter and sort remain stable after each save.*

### Click-to-Edit on Issue Detail

<!-- TODO: Add screenshot — 1280x720 PNG showing inplace editing active on the issue detail page with a field in edit mode -->
![Issue Detail inplace Edit](assets/images/inplace-editor-detail.png)

*Click a field on the issue detail page to edit inplace — no navigation to the full edit form.*

---

## Features

### For Developers / Team Members
- Click any field to edit inplace — no full-page form required
- Edits save immediately; cancel with Escape or click away
- List position, filters, and sort order remain stable after each save
- Keyboard navigation: Tab between fields, arrow keys between issues, Enter to save
- Works with all standard Redmine list views and saved custom queries

### For Managers / Project Managers
- Update status, assignee, and priority during standup or review without navigation overhead
- Bulk field changes — apply one value to multiple selected issues in a single action
- Confirmation prompt before bulk edits prevents accidental mass overwrites
- Full audit trail: every inplace edit logged in the issue journal with old value, new value, timestamp, and author

### For Administrators
- inplace editing respects all existing Redmine role and field-level permissions — no bypasses
- Custom fields configured in Redmine are available for inplace editing
- Compatible with Redmine's existing permission system — no additional permission configuration required
- Swagger API documentation available at `/inplace_issue_editor/api_doc`

### Reporting & Audit
- Every inplace edit recorded identically to standard form edits in the issue journal
- Changed field, old value, new value, timestamp, and user logged on every change
- Bulk edit history logged against each affected issue individually for full traceability
- No separate audit log required — standard Redmine journal is the record

---

## Tech Stack

| Component | Technology |
|-----------|-----------|
| **Backend** | Ruby on Rails (Redmine plugin) |
| **Frontend** | JavaScript (ES6), ERB templates |
| **Database** | MySQL 5.7+ / PostgreSQL 9.6+ / SQLite 3 |
| **Auth** | Redmine native (session + API key) |
| **API Docs** | Swagger UI (built-in) |

---

## Installation

### Prerequisites

- Redmine 6.0.7+
- Ruby 3.1+, Rails 7.x

### Install

```bash
# 1. Copy plugin
cp -R inplace_issue_editor /path/to/redmine/plugins/

# 2. Install gems
cd /path/to/redmine
bundle install

# 3. Run migrations
bundle exec rake redmine:plugins:migrate NAME=inplace_issue_editor RAILS_ENV=production

# 4. Restart Redmine
touch tmp/restart.txt
```

### Verify

Navigate to **Administration > Plugins** — the Inplace Issue Editor plugin should appear with version 1.0.0.

---

## Configuration

**Administration > Plugins > Inplace Issue Editor > Configure**

The plugin uses Redmine's native permission and field configuration. No additional plugin-level settings are required for standard operation. inplace editing is active immediately after installation for all fields the user's role permits.

### Enabling Custom Fields for inplace Editing

Custom fields configured in **Administration > Custom Fields** are automatically available for inplace editing. Field type determines the input control rendered inplace (text, dropdown, date picker, checkbox).

---

## Permissions

The Inplace Issue Editor Plugin does not introduce new Redmine permissions. inplace editing is governed entirely by the existing Redmine role and field-level permission system.

| Redmine Permission | inplace Editing Behaviour |
|-------------------|--------------------------|
| `edit_issues` | Full inplace editing available for all permitted fields |
| Field-level restrictions | inplace edit control is not rendered for restricted fields |
| Read-only fields | Displayed as text — no click-to-edit activated |
| Project membership | Users outside the project cannot edit inplace — standard Redmine rules apply |

No permission configuration is needed after installation. inplace editing respects whatever permissions are already configured in your Redmine instance.

---

## API

The plugin exposes REST API endpoints with Redmine API key authentication. All endpoints use `accept_api_auth` for external integration.

**Swagger UI** is available at `/inplace_issue_editor/api_doc` once the plugin is installed.

### Key Endpoints

| Action | Method | Endpoint |
|--------|--------|----------|
| Get active project members | GET | `/projects/:id/active_memberss` |
| Get allowed status transitions | GET | `/issues/:id/allowed_status` |
| List all custom fields | GET | `/all_custom_fields.json` |
| List all projects | GET | `/all_projects.json` |
| List versions for project | GET | `/:id/all_versions` |
| Check Agile Board enabled | GET | `/:id/check_agile_board_enabled` |
| Get issue images | GET | `/issue_images` |

```bash
# Example: Get allowed status transitions for an issue
curl -H "X-Redmine-API-Key: YOUR_KEY" \
  "http://localhost:3000/issues/42/allowed_status"

# Example: List all custom fields
curl -H "X-Redmine-API-Key: YOUR_KEY" \
  "http://localhost:3000/all_custom_fields.json"
```

---

## Running Tests

```bash
cd /path/to/redmine

# All tests
bundle exec rails test plugins/inplace_issue_editor/test

# Single file
bundle exec rails test plugins/inplace_issue_editor/test/unit/models/issue_table_test.rb
```

---

## Uninstall

```bash
cd /path/to/redmine

# Roll back migrations
bundle exec rake redmine:plugins:migrate NAME=inplace_issue_editor VERSION=0 RAILS_ENV=production

# Remove plugin
rm -rf plugins/inplace_issue_editor

# Restart
touch tmp/restart.txt
```

---

## FAQ

**Does inplace editing bypass any Redmine permissions?**
No. The plugin respects all existing Redmine role and field-level permissions. A user can only edit a field inplace if their role permits editing that field through the standard form. inplace editing is a UI improvement — no permission rules are bypassed.

**Which fields can be edited inplace?**
Standard Redmine fields — status, priority, assignee, due date, estimated time, and category — are all editable inplace. Custom fields configured in your Redmine instance can also be edited inplace. Available fields depend on your Redmine configuration and the user's role permissions.

**Are inplace edits recorded in the issue journal?**
Yes. Every inplace edit is logged in the issue journal with the same detail as a standard form edit: changed field, old value, new value, timestamp, and the user who made the change. The audit trail is identical regardless of whether the edit was made inplace or through the full edit form.

**Which Redmine versions are supported?**
This plugin (`v1.0.0`) targets Redmine 6.0.7+ and 7.x out of the box.

**Does bulk editing work with all field types?**
Bulk inplace editing is supported for assignee, status, priority, and other list-type fields. Date and text fields are editable inplace per-issue but are not available in bulk mode. A confirmation prompt appears before bulk changes are applied.

**Does the list reset after an inplace save?**
No. The list position, active filters, and sort order remain stable after every inplace save. The page does not reload — the updated value replaces the old one in place and the list stays exactly where it was.

---

## Known Limitations

- **No offline editing** — inplace edits require an active connection to the Redmine server. There is no offline mode with sync.
- **Bulk edit limited to list-type fields** — Date fields and free-text fields are not available in bulk inplace mode. Edit these per-issue.
- **No mobile app** — The plugin works in mobile browsers but there is no dedicated iOS/Android app.
- **Custom field availability depends on Redmine version** — Some custom field types introduced in newer Redmine versions may not render an inplace input control in all configurations.
- **No conditional field visibility** — inplace editing does not support conditional field display rules. If a field is visible in the list, it is editable inplace for users with the appropriate permission.




