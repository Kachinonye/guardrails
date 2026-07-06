# 🛡️ Guardrails — Safe Linux File & Directory Management Utility

**Guardrails** is a Bash-based Linux administration utility that provides a safer way to create, delete, and manage files and directories while maintaining a complete audit trail of every operation.

Designed as a practical Linux administration project, Guardrails combines filesystem management, logging, validation, and automation into a lightweight command-line tool suitable for everyday administrative tasks.

---

## ✨ Features

* 📄 Create files safely
* 📁 Create directories
* 🗑️ Delete files securely
* 📂 Delete directories
* 📝 Log every operation with timestamps
* 🛡️ Basic validation before performing destructive actions
* ⚡ Lightweight and easy to deploy
* 🐧 Compatible with most Linux distributions

---

## 📂 Project Structure

```text
Guardrails/
├── guardrails.sh
├── logs/
└── README.md
```

---

## 🚀 Installation

Clone the repository:

```bash
git clone https://github.com/Kachinonye/guardrails.git
```

Navigate into the project:

```bash
cd guardrails
```

Make the script executable:

```bash
chmod +x guardrails.sh
```

---

## ▶️ Usage

Run the utility:

```bash
./guardrails.sh
```

Guardrails provides an interactive interface for managing files and directories while automatically recording each operation in an audit log.

---

## 📋 Supported Operations

Guardrails currently supports:

* Create files
* Delete files
* Create directories
* Delete directories
* Automatic audit logging
* Timestamped activity records

---

## 📝 Audit Logging

Every operation is recorded with timestamps, making it easier to:

* Review administrative actions
* Troubleshoot mistakes
* Maintain an audit history
* Track filesystem changes

Example log entry:

```text
2026-07-06 14:35:12 | Created directory: /home/user/projects
2026-07-06 14:40:51 | Deleted file: /home/user/test.sh
```

---

## 💼 Skills Demonstrated

This project showcases practical experience with:

* Linux System Administration
* Bash Shell Scripting
* File System Management
* Directory Management
* Automation
* Audit Logging
* User Input Handling
* Process Validation
* Technical Documentation

---

## 🎯 Use Cases

Guardrails is useful for:

* Linux System Administrators
* DevOps Engineers
* Home Lab Environments
* Linux Automation
* Administrative File Operations
* Bash Scripting Practice

---

## 🔮 Planned Enhancements

Future releases may include:

* Confirmation prompts for destructive actions
* Recursive directory deletion
* File permission management
* Batch operations
* Restore functionality
* Configuration file support
* Colorized terminal interface
* JSON audit logs
* HTML audit reports

---

## 👨‍💻 Author

**Kachinonye Nmezi**

Linux Administrator | Bash Automation Specialist | AWS Cloud Learner

GitHub: https://github.com/Kachinonye

LinkedIn: https://www.linkedin.com/in/kachinonye-nmezi-74170723b/

---

## 📜 License

Licensed under the MIT License.
