# SmartProcure - Decision Log (Architecture Decision Records)

This document records the significant architectural, business, technology, engineering and project decisions made during the SmartProcure project.

An Architecture Decision Record (ADR) is created only when multiple valid alternatives exist and a conscious decision has been made after evaluating the trade-offs.

This document answers the question:

> **"Why did we choose this approach?"**

---

# Documentation Journey

```text
Business Analysis
──────────────────────────────────────
Requirements        
      ↓
Decisions           ← You are here
      ↓
BusinessFlow
      ↓
BusinessObjectDesign
      ↓
Roadmap
      ↓
SessionLog

Technical Foundation
──────────────────────────────────────
GitNotes
      ↓
RAPNotes

Solution Design
──────────────────────────────────────
Architecture
      ↓
FioriNotes

Project Overview
──────────────────────────────────────
README
```

---

# Document Information

| Property | Value |
|----------|-------|
| Document Owner | Ashish Gupta |
| Architectural Review | OpenAI ChatGPT |
| Version | v0.2 |
| Created On | 2026-08-03 |
| Last Updated | 2026-08-03 |
| Status | Active |

---

# ADR Index

| ID | Category | Title | Status | Date |
|----|----------|-------|--------|------|
| ARCH-ADR-001 | Architecture | Use UUID as Technical Primary Key | Approved | 2026-08-03 |
| ARCH-ADR-002 | Architecture | Separate Technical ID from Business Number | Approved | 2026-08-03 |
| BUS-ADR-001 | Business | Allow Recall Before Approval | Approved | 2026-08-03 |
| BUS-ADR-002 | Business | Never Physically Delete Submitted Purchase Requisitions | Approved | 2026-08-03 |
| TECH-ADR-001 | Technology | Build SmartProcure using SAP RAP | Approved | 2026-08-03 |
| GIT-ADR-001 | Git | SmartProcure Git Workflow | Approved | 2026-08-03 |
| DOC-ADR-001 | Documentation | Documentation is Part of the Product | Approved | 2026-08-03 |
| DOC-ADR-002 | Documentation | Repository Documentation Order | Approved | 2026-08-03 |

---

# Architecture Decisions

---

## ARCH-ADR-001 - Use UUID as Technical Primary Key

**Status:** Approved

**Date:** 2026-08-03

### Decision

Use UUID (RAW 16) as the technical primary key for all business objects.

### Alternatives Considered

- Sequential Integer Key
- Business Number
- UUID (RAW 16)

### Reason

- Globally unique
- Independent of business numbering
- Supports distributed systems
- Easier future integrations
- Eliminates duplicate key generation concerns

### Consequences

- Database relationships use UUID.
- Business numbers become display identifiers only.
- External integrations should rely on UUID internally.

---

## ARCH-ADR-002 - Separate Technical ID from Business Number

**Status:** Approved

**Date:** 2026-08-03

### Decision

Maintain separate identifiers for technical processing and business presentation.

- UUID will be the technical identifier.
- Purchase Requisition Number will be the business identifier.

### Alternatives Considered

- Business Number as Primary Key
- UUID for both Technical and Display Purposes
- Separate Technical and Business Identifiers

### Reason

- Stable database relationships
- User-friendly display
- Business numbering can change independently
- Better maintainability

### Consequences

- End users never interact with UUID.
- Business numbering strategy can evolve without database impact.
- Technical implementation remains independent of business requirements.

---

## ARCH-ADR-003 - Use Composition and Association for Parent–Child Relationship

**Status:** Approved

**Date:** 2026-08-04

### Decision

Purchase Requisition Header shall own Purchase Requisition Items using **Composition**, while Purchase Requisition Items shall maintain an **Association** back to their Header.

### Reason

- Composition models ownership.
- Association enables navigation.
- Follows SAP RAP modeling best practices.
- Preserves clear parent–child lifecycle.

### Consequence

Deleting a Purchase Requisition automatically removes all related Items while still allowing child-to-parent navigation.

---

## ARCH-ADR-004 - Keep Interface CDS Independent from UI

**Status:** Approved

**Date:** 2026-08-04

### Decision

Interface CDS View Entities shall contain only business data modeling and semantic annotations.

UI-specific annotations shall be implemented only in Projection CDS Views.

### Reason

- Separates business model from presentation layer.
- Improves maintainability.
- Enables reuse across multiple UI technologies.
- Follows SAP RAP layered architecture.

### Consequence

Business logic remains independent from UI implementation, allowing the same Interface CDS to support multiple presentation layers.

---

# Business Decisions

---

## BUS-ADR-001 - Allow Recall Before Approval

**Status:** Approved

**Date:** 2026-08-03

### Decision

Allow users to recall a submitted Purchase Requisition until an approver takes action.

### Alternatives Considered

- No Recall (Force Rejection & Resubmission)
- Allow Recall Before Approval

### Reason

- Allows users to correct genuine mistakes.
- Improves overall user experience.
- Reduces unnecessary rejection cycles.
- Prevents creation of duplicate Purchase Requisitions.

### Consequences

- Recall action is available only while the Purchase Requisition is awaiting approval.
- Every recall action must be captured in the audit history.
- Once approval processing starts, recall is no longer permitted.

---

## BUS-ADR-002 - Never Physically Delete Submitted Purchase Requisitions

**Status:** Approved

**Date:** 2026-08-03

### Decision

Purchase Requisitions that have entered the approval process shall never be physically deleted from the system.

### Alternatives Considered

- Physical Deletion
- Soft Deletion
- No Deletion

### Reason

- Preserve complete business history.
- Support audit and compliance requirements.
- Maintain transaction traceability.
- Ensure data integrity.

### Consequences

- Submitted Purchase Requisitions remain permanently available.
- Rejected Purchase Requisitions remain in the system and may be revised and resubmitted.
- Historical reporting remains accurate.

---

# Technology Decisions

---

## TECH-ADR-001 - Build SmartProcure using SAP RAP

**Status:** Approved

**Date:** 2026-08-03

### Decision

Develop SmartProcure using the SAP RESTful ABAP Programming Model (RAP).

### Alternatives Considered

- Classical ABAP Programming
- SAP RAP

### Reason

- SAP's strategic development framework.
- Standardized Business Object architecture.
- Native Draft capabilities.
- Better extensibility.
- Improved maintainability.
- Seamless SAP Fiori integration.

### Consequences

- Development follows RAP best practices.
- Business Objects become the foundation of the application.
- Future enhancements align with SAP's recommended architecture.

---

## TECH-ADR-002 - Use CLIENT Field in Persistence Tables

**Status:** Approved

**Date:** 2026-08-04

### Decision

All persistence tables shall include the SAP client field (`CLIENT`) as part of the primary key.

### Reason

- Aligns with SAP standard development practices.
- Supports client-dependent business data.
- Ensures compatibility with enterprise SAP landscapes.
- Follows SAP Cloud development standards.

### Consequence

Every persistence table will use:

- CLIENT
- UUID

as the technical key.

---

## TECH-ADR-003 - Use UUID as Technical Key

**Status:** Approved

**Date:** 2026-08-04

### Decision

Purchase Requisitions shall use UUID as the technical identifier rather than the Purchase Requisition Number.

### Reason

- UUID never changes.
- Business document numbers may change.
- Cloud-ready design.
- Supports distributed systems.

### Consequence

Business numbers remain meaningful to users while UUID uniquely identifies every Purchase Requisition internally.

---

## TECH-ADR-004 - Use DEC Data Types with CDS Semantic Annotations

**Status:** Approved

**Date:** 2026-08-04

### Decision

Business amounts and quantities shall use DEC data types in persistence tables while exposing their business meaning through CDS semantic annotations.

### Reason

- Simplifies persistence modeling.
- Keeps the database independent of UI semantics.
- Aligns with modern RAP development practices.
- Improves flexibility for future enhancements.

### Consequence

Currency and Quantity semantics are defined within CDS View Entities rather than database tables.

---

## TECH-ADR-005 - Managed RAP Implementation Model

**Status:** Approved

**Date:** 2026-08-05

### Decision

SmartProcure will be implemented using **Managed RAP**.

### Reason

The application is a Greenfield development built entirely on custom database tables and CDS View Entities. Managed RAP allows the framework to automatically handle persistence operations (Create, Update, Delete, Locking, Transactions and Save Sequence), allowing the implementation to focus solely on business logic such as validations, determinations and actions.

### Alternatives Considered

- Unmanaged RAP

### Reason for Rejection

Unmanaged RAP is more suitable when integrating with existing SAP business logic, legacy applications or custom persistence handling where the developer is responsible for implementing CRUD operations manually. SmartProcure does not require this level of control.

### Outcome

Business logic will be implemented in RAP Behavior Implementations while persistence lifecycle will be managed by the RAP framework.

---

## TECH-ADR-006 - Draft Enabled Business Object

**Status:** Approved

**Date:** 2026-08-05

### Decision

SmartProcure Purchase Requisition Business Object will be implemented as a **Draft-enabled** RAP application.

### Reason

Purchase Requisitions are document-centric business objects where users may spend significant time entering header information and multiple line items. Draft support protects users from accidental data loss caused by browser crashes, session timeouts or interrupted work, allowing unfinished Purchase Requisitions to be resumed later.

### Alternatives Considered

- Non-Draft Business Object

### Reason for Rejection

Non-Draft applications only persist data when the user explicitly saves the document. Any interruption before saving would result in complete loss of user-entered data, leading to a poor user experience for long business documents.

### Outcome

The RAP framework will manage draft persistence while SmartProcure benefits from an enterprise-grade document editing experience.

---

## TECH-ADR-007 - ETag Strategy for SmartProcure Business Object

**Status:** Approved

**Date:** 2026-08-05

### Decision

SmartProcure will implement **entity-level optimistic locking** using ETags for both the Purchase Requisition Header and Purchase Requisition Items. The Header and Item entities will each maintain their own `local_last_changed_at` field as the ETag.

### Reason

The Purchase Requisition consists of a Header and multiple independent Item entities. Different users may work on different Items simultaneously without creating a data conflict. Using entity-level ETags allows concurrent updates to separate Items while still protecting each individual entity from lost updates.

Whenever business logic updates Header-level derived information (such as `total_amount`) because of Item changes, the Header's `local_last_changed_at` will also be updated through RAP Determinations. This ensures that Header-level optimistic locking remains accurate while still allowing safe concurrent editing of independent Item records.

### Alternatives Considered

- Single Header-level ETag for the entire Business Object

### Reason for Rejection

Using only a Header-level ETag would invalidate the entire Purchase Requisition whenever any Item changes, unnecessarily preventing multiple users from working on different Items simultaneously. This would reduce usability without providing additional business value for SmartProcure.

### Outcome

SmartProcure will use entity-level ETags together with RAP Determinations to maintain Header consistency and derived values while supporting safe concurrent editing of independent Purchase Requisition Items.

---

# Git Decisions

---

## GIT-ADR-001 - SmartProcure Git Workflow

**Status:** Approved

**Date:** 2026-08-03

### Decision

The SmartProcure repository shall follow a milestone-based Git workflow.

Development shall follow the sequence below:

1. Complete one logical unit of work.
2. Review the implementation.
3. Review the documentation.
4. Update all affected project documents.
5. Perform a final review.
6. Create one meaningful Git commit.
7. Push the commit to the remote repository.

### Alternatives Considered

- Commit after every file modification.
- Commit after every development session.
- Commit after every logical project milestone.

### Reason

- Produces a clean and understandable Git history.
- Makes every commit meaningful.
- Simplifies rollback.
- Makes project evolution easy to understand.
- Encourages proper documentation before committing.

### Consequences

- A single commit may contain multiple related files.
- Documentation and implementation remain synchronized.
- Every commit tells a meaningful part of the project's evolution.

---

# Documentation Decisions

---

## DOC-ADR-001 - Documentation is Part of the Product

**Status:** Approved

**Date:** 2026-08-03

### Decision

Project documentation shall be developed and maintained alongside the application source code throughout the entire project lifecycle.

Documentation is considered a deliverable of equal importance to the source code.

### Alternatives Considered

- Documentation only at project completion.
- Continuous documentation throughout development.

### Reason

- Preserves architectural knowledge.
- Simplifies onboarding.
- Improves maintainability.
- Reduces knowledge loss.
- Makes future enhancements easier.

### Consequences

- Every significant implementation milestone shall update the corresponding documentation.
- Documentation evolves together with the application.
- Future developers can understand not only *what* was built, but also *why* it was built.

---

## DOC-ADR-002 - Repository Documentation Order

**Status:** Approved

**Date:** 2026-08-03

### Decision

Repository documentation shall be created and maintained in the following sequence:

1. Requirements
2. Decision Log (ADR)
3. Business Flow
4. Roadmap
5. Session Log
6. Git Notes
7. RAP Notes
8. Architecture
9. Fiori Notes
10. README

### Alternatives Considered

- Create documentation in any order.
- Follow a predefined documentation sequence.

### Reason

- Each document builds upon the previous one.
- Reduces inconsistencies.
- Creates a structured learning journey.
- Keeps project knowledge organized.

### Consequences

- Repository documentation remains consistent.
- Future contributors can understand the project progressively.
- Documentation quality improves throughout the project lifecycle.

---

# Architectural Backlog

The following topics have been identified for future architectural discussions and may result in additional ADRs as the project evolves.

| Category | Candidate ADR |
|----------|---------------|
| Architecture | RAP Managed vs Unmanaged Implementation |
| Architecture | Draft Implementation Strategy |
| Architecture | Purchase Requisition Status Lifecycle |
| Database | Purchase Requisition Numbering Strategy |
| Database | Audit Trail Data Model |
| Business | Multi-Level Approval Workflow |
| Business | Approval Matrix Design |
| Security | Authorization Strategy |
| Security | Role-Based Access Control (RBAC) |
| UI | SAP Fiori Application Structure |
| UI | Object Page Design Strategy |
| UI | List Report Design Strategy |
| Integration | SAP Build Process Automation Integration |
| Integration | Email Notification Strategy |
| Integration | External System Integration Strategy |
| Performance | Data Retrieval Strategy |
| Performance | CDS View Optimization Strategy |
| Error Handling | Business Exception Handling Strategy |
| Error Handling | Validation Strategy |
| Git | Branching Strategy |
| Git | Release & Versioning Strategy |
| Documentation | Repository Contribution Guidelines |

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-03 | Initial Decision Log created with foundational ADRs for SmartProcure. |

---

# Notes

- ADR identifiers are permanent and shall never be reused.
- Existing ADRs shall not be modified without proper architectural review.
- New ADRs should be added rather than altering historical decisions.
- When an existing decision changes, create a new ADR that supersedes the previous one while preserving the project's decision history.

---
