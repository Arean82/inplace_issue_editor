# Redmineflux Inline Issue Editor Plugin (Enterprise Edition)

[![Redmine](https://img.shields.io/badge/Redmine-5.x%20%7C%206.x%20%7C%207.x-blue.svg)](https://www.redmine.org/)
[![Ruby](https://img.shields.io/badge/Ruby-3.x%20%7C%204.x-red.svg)](https://www.ruby-lang.org/)
[![License: GPL-2.0](https://img.shields.io/badge/License-GPL--2.0-green.svg)](LICENSE)

An inline editing plugin for Redmine that enables fast, seamless editing of issue attributes, statuses, assignees, dates, and descriptions directly from issue and project tables without full page reloads.

*Maintained and modernized by **Arean Narrayan** (<arean@synorastudio.in>)*  
*Original project by [Redmineflux / Zehntech Technologies Inc](https://www.redmineflux.com).*

---

## 🌟 Key Features

- **Inline Issue Editing:** Edit issue subject, status, tracker, priority, assignee, target version, start/due dates, and percent done directly from issue lists and cards.
- **Rich Text & Description Editor:** Integrated rich-text editor for on-the-fly description updates.
- **Dynamic Field Fetching:** AJAX-driven retrieval of allowed statuses and active project members.
- **Custom Fields Support:** Handles standard and custom fields dynamically.
- **Modern Rails 7 / Ruby 4 & Zeitwerk Ready:** Cleanly structured hooks and controllers compatible with modern Redmine 6.x and 7.x.

---

## 🚀 Installation

1. Clone or copy into your Redmine `plugins` directory:
   ```bash
   cd /data/redmine/plugins
   git clone https://github.com/Arean82/inplace_issue_editor.git
   ```

2. Restart your Redmine application server:
   ```bash
   sudo systemctl restart redmine
   ```

3. Configure permissions and start editing issues inline directly in issue tables and views.

---

## 👤 Author & Support

- **Author & Maintainer:** Arean Narrayan  
- **Email:** [arean@synorastudio.in](mailto:arean@synorastudio.in)  
- **GitHub:** [@Arean82](https://github.com/Arean82)  
- **Repository:** [https://github.com/Arean82/inplace_issue_editor](https://github.com/Arean82/inplace_issue_editor)

---

## 📄 License

Distributed under the **GNU General Public License v2 (GPL-2.0)**.  
Copyright (c) 2024–2026 Arean Narrayan (<arean@synorastudio.in>).
