# 01. Problem Statement & Project Scope

## 1. The Problem
Individuals and small-to-mid-sized teams frequently rely on scattered tools—spreadsheets, chat threads, and basic to-do lists—to manage daily work. As projects grow, these informal setups break down:

* **Lack of Accountability:** Tasks have unclear ownership, or multiple contributors work on the same item without visibility.
* **No Workflow Visibility:** Managers cannot easily see which tasks are overdue, blocked in review, or unevenly distributed across team members.
* **Zero Historical Context:** Standard to-do apps overwrite a task's status in place, erasing valuable audit data (e.g., *who* moved a task, *when* it changed, and *how long* it sat in a bottleneck).
* **Weak Data Integrity:** Ad-hoc tools allow orphaned subtasks, duplicate assignments, invalid statuses, and accidental permanent deletion of critical project records.

---

## 2. Proposed Solution
**Task Management DB** is a normalized, production-grade relational database designed to power both individual and multi-user team task management. 

Rather than treating the database as a passive storage layer for an application framework, this design enforces **strict referential integrity, role-based project access, soft-delete safety, and built-in historical auditing** directly at the schema level. It is engineered to support fast transactional operations (Kanban boards, task updates) alongside high-value analytical reporting (workload distribution, cycle time, and bottleneck detection).

---

## 3. Target Users & Personas


| Persona | Primary Goal | Key Database Interactions |
| :--- | :--- | :--- |
| **Individual User** | Organize personal projects, priorities, and deadlines. | Create projects, manage tasks/subtasks, apply labels, track due dates. |
| **Team Member** | Execute assigned work and collaborate asynchronously. | View assigned tasks, update task statuses, post comments. |
| **Project Manager** | Balance team workload, track progress, and unblock bottlenecks. | Assign multiple users, monitor overdue items, analyze status cycle times. |
| **Workspace Admin** | Maintain workspace governance and audit accountability. | Manage project roles (`owner`, `admin`, `member`, `viewer`), review activity logs. |

---

## 4. Scope Definition

### In-Scope (MVP)
* **User & Project Management:** User accounts, workspaces/projects, and role-based project membership.
* **Core Task Engine:** Tasks with status workflows (`todo`, `in_progress`, `in_review`, `done`, `cancelled`), priority levels, due dates, custom board ordering (`position`), and hierarchical subtasks (`parent_task_id`).
* **Collaboration:** Multi-user task assignments, color-coded labels/tags, and threaded task comments.
* **Audit & History:** Dedicated status-transition history (`task_status_history`) for cycle-time analytics, plus a general `activity_logs` trail.
* **Data Safety & Analytics:** Soft deletes on primary entities, strict `CHECK`/`UNIQUE` constraints, and indexed analytical queries.

### Out-of-Scope (Current Phase)
To keep the relational core focused and well-engineered, the following features are intentionally excluded from v1:
* Real-time collaborative editing (WebSockets / CRDTs)
* File attachments and object storage (S3/Blob links)
* Automated notifications (email, push, Slack webhooks)
* Recurring/scheduled task automation (cron-based task generation)
* Frontend UI / Mobile application layers

---

## 5. Success Criteria
The database design is considered successful when it can:
1. **Guarantee Integrity:** Reject invalid statuses, self-referencing subtasks, duplicate task assignments, and orphaned foreign keys at the database level.
2. **Preserve History:** Reconstruct the exact lifecycle and time spent in each status for any task.
3. **Answer Business Questions:** Efficiently execute analytical queries (overdue counts, user workload, completion rates, review bottlenecks) using verified index-backed execution plans (`EXPLAIN ANALYZE`).