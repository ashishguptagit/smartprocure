# SmartProcure - Business Flow

This document describes the end-to-end business process of the SmartProcure application.

It explains how a Purchase Requisition moves through its lifecycle, who participates in each stage, the business rules governing each transition, and the expected system behavior.

This document serves as the bridge between business requirements and SAP RAP implementation.

This document answers the question:

> **"How does the business process work?"**

---

# Documentation Journey

```text
Business Analysis
──────────────────────────────────────
Requirements        
      ↓
Decisions           
      ↓
BusinessFlow        ← You are here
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
| Business Review | OpenAI ChatGPT |
| Version | v0.2 |
| Created On | 2026-08-03 |
| Last Updated | 2026-08-03 |
| Status | Draft |

---

# Purpose

The purpose of this document is to define the business process for SmartProcure Version 1.

It provides a common understanding of how the application behaves from the moment a Purchase Requisition is created until the approval process is completed.

This document will be used as the primary reference for designing:

- SAP RAP Business Objects
- CDS Data Model
- Behavior Definitions
- SAP Fiori User Interface
- Business Validations
- Approval Logic

---

# Scope

This document covers the complete business flow for SmartProcure Version 1, including:

- Purchase Requisition creation
- Draft management
- Submission for approval
- Single-level approval process
- Recall before approval
- Approval decision processing  
- Rejection decision processing

---

# Assumptions

The following assumptions apply to SmartProcure Version 1:

- A Purchase Requisition has a single owner (Requester).
- Each Purchase Requisition is assigned to one Approver.
- Version 1 supports a single approval level.
- The Approver represents the Requester's Reporting Manager.
- Purchase Requisitions are created manually.
- Submitted Purchase Requisitions cannot be physically deleted.
- Business users interact using the Purchase Requisition Number, while the system internally uses UUID.

---

# Out of Scope

The following features are intentionally excluded from SmartProcure Version 1:

- Multi-level approval
- Parallel approval
- Delegation
- Escalation
- Auto approval
- Approval SLA
- Email notifications
- Integration with external procurement systems
- Mobile application
- Procurement analytics and dashboards

---

# Business Object

## Purchase Requisition

The Purchase Requisition is the primary business object of SmartProcure.

It represents a formal request raised by a Requester to procure one or more materials or services.

Every Purchase Requisition progresses through a predefined business lifecycle and is tracked using a unique Purchase Requisition Number.

Internally, each Purchase Requisition is uniquely identified using a UUID.

---

# Actors

The following business actors participate in SmartProcure Version 1.

| Actor | Responsibility |
|--------|----------------|
| Requester | Creates, edits, submits and recalls a Purchase Requisition before approval. |
| Approver | Reviews submitted Purchase Requisitions and either approves or rejects them. |
| SmartProcure System | Performs validations, manages state transitions, stores business data and maintains audit information. |

---

# Business Lifecycle

The business lifecycle describes the overall journey of a Purchase Requisition.

```text
Create
   ↓
Draft
   ├── Discard → Removed
   ↓
Submit
   ↓
Review
   ├── Approve → Approved
   └── Reject → Rejected
                    ↓
                 Revise
                    ↓
                  Draft
```

### Lifecycle Description

**Create**

The Requester creates a new Purchase Requisition.

↓

**Draft**

The Purchase Requisition is saved as a draft and may be modified multiple times.

↓

**Submit**

The Requester submits the Purchase Requisition for approval.

↓

**Review**

The Approver reviews the submitted Purchase Requisition.

↓

**Decision**

The Approver either approves or rejects the Purchase Requisition.

↓

**Completed**

The approval process is completed and the Purchase Requisition reaches its final business outcome.

---

# Business States

Unlike the Business Lifecycle, Business States represent the actual state stored by the application.

| State | Description |
|--------|-------------|
| Draft | Purchase Requisition is being prepared by the Requester. |
| Submitted | Purchase Requisition has been submitted and is awaiting review. |
| Approved | Purchase Requisition has been approved by the Approver. |
| Rejected | Purchase Requisition has been rejected by the Approver. |

---

# State Transition Matrix

The following table defines the valid transitions for a Purchase Requisition during its lifecycle.

| Current State | Business Action | Next State |
|---------------|-----------------|------------|
| Draft | Save | Draft |
| Draft | Submit | Submitted |
| Submitted | Recall | Draft |
| Submitted | Approve | Approved |
| Submitted | Reject | Rejected |
| Rejected | Revise | Draft |

Any transition not listed above shall be considered invalid.

---

# Business Rules

The following business rules govern the Purchase Requisition lifecycle.

## BR-001

A Purchase Requisition must always begin in the Draft state.

---

## BR-002

Only the Requester can edit a Purchase Requisition while it is in Draft state.

---

## BR-003

Only a Submitted Purchase Requisition can be approved.

---

## BR-004

Only a Submitted Purchase Requisition can be rejected.

---

## BR-005

A Submitted Purchase Requisition may be recalled only before the Approver takes an approval decision.

---

## BR-006

Approved Purchase Requisitions are read-only.

---

## BR-007

Rejected Purchase Requisitions may be revised by the Requester.

Revision moves the Purchase Requisition back to Draft state, after which it can be edited and resubmitted.

---

## BR-008

Submitted Purchase Requisitions cannot be physically deleted.

---

## BR-009

A Draft Purchase Requisition may be discarded by the Requester.

Discarding a Draft Purchase Requisition physically removes the record because it has not entered the approval process.

---

# Business Process Flow

The following steps describe the complete business process for SmartProcure Version 1.

---

## Step 1 – Create Purchase Requisition

The Requester creates a new Purchase Requisition.

The system:

- Generates an internal UUID.
- Creates a new Purchase Requisition Number.
- Initializes the Purchase Requisition in Draft state.

---

## Step 2 – Save Draft

The Requester enters or updates business information.

The system:

- Validates the entered information.
- Saves the Purchase Requisition.
- Keeps the Purchase Requisition in Draft state.

---

## Step 3 – Delete Draft

The Requester may discard a Draft Purchase Requisition if it is no longer required.

The system:

- Verifies that the Purchase Requisition is in Draft state.
- Physically removes the Purchase Requisition.
- Ends the business process.

---

## Step 4 – Submit Purchase Requisition

The Requester submits the Purchase Requisition for approval.

The system:

- Validates all mandatory business information.
- Changes the state from Draft to Submitted.
- Assigns the Purchase Requisition to the Approver.

---

## Step 5 – Review Purchase Requisition

The Approver reviews the submitted Purchase Requisition.

The Approver may:

- Approve the Purchase Requisition.
- Reject the Purchase Requisition.

---

## Step 6 – Recall Submitted Purchase Requisition

Before an approval decision is made, the Requester may recall the submitted Purchase Requisition.

The system:

- Changes the state from Submitted to Draft.
- Allows further modifications.
- Preserves the submission history.

---

## Step 7 – Approve Purchase Requisition

The Approver approves the Purchase Requisition.

The system:

- Changes the state from Submitted to Approved.
- Records the approval details.
- Completes the approval process.

---

## Step 8 – Reject Purchase Requisition

The Approver rejects the Purchase Requisition.

The system:

- Changes the state from Submitted to Rejected.
- Records the rejection details.
- Makes the Purchase Requisition available for revision.

---

## Step 9 – Revise Rejected Purchase Requisition

The Requester revises the rejected Purchase Requisition.

The system:

- Changes the state from Rejected to Draft.
- Preserves the rejection history.
- Allows the Purchase Requisition to be edited and resubmitted.

---

## Step 10 – Resubmit Purchase Requisition

The Requester submits the revised Purchase Requisition again.

The system:

- Performs all business validations.
- Changes the state from Draft to Submitted.
- Routes the Purchase Requisition to the Approver again.

---

# Business Validations

The following validations must be performed before allowing business actions.

---

## BV-001 - Mandatory Information Validation

Before submission, the system shall ensure that all mandatory Purchase Requisition information has been provided.

---

## BV-002 - State-Based Action Validation

The system shall allow business actions only when the Purchase Requisition is in the appropriate state.

Examples:

- Submit is allowed only from Draft state.
- Recall is allowed only from Submitted state before approval decision.
- Approve is allowed only from Submitted state.
- Reject is allowed only from Submitted state.
- Revise is allowed only from Rejected state.

---

## BV-003 - Authorization Validation

The system shall ensure that users can perform only the actions permitted for their assigned role.

Examples:

- Requester can create, edit, discard, submit and revise their Purchase Requisitions.
- Approver can approve or reject assigned Purchase Requisitions.

---

# Exception Scenarios

The following scenarios define expected system behavior when business operations cannot be completed.

---

## EX-001 - Invalid State Action

Scenario:

A user attempts to perform an action that is not allowed for the current Purchase Requisition state.

Expected Behavior:

- The system prevents the action.
- A meaningful error message is displayed.
- No data change occurs.

---

## EX-002 - Missing Mandatory Information

Scenario:

A Requester attempts to submit a Purchase Requisition without required information.

Expected Behavior:

- Submission is prevented.
- Missing information is highlighted.
- The Purchase Requisition remains in Draft state.

---

## EX-003 - Unauthorized Action

Scenario:

A user attempts to perform an action without sufficient authorization.

Expected Behavior:

- The system prevents the action.
- Unauthorized access is recorded where applicable.

---

# Future Enhancements

The following capabilities are planned for future versions but are not part of SmartProcure Version 1.

- Multi-level approval workflow
- Parallel approval workflow
- Approval delegation
- Approval escalation
- Approval SLA management
- Automated notifications
- External procurement system integration
- Mobile application support
- Procurement analytics and reporting

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-03 | Initial Business Flow document created for SmartProcure Version 1. |

---

# Notes

- Purchase Requisition lifecycle decisions documented here are aligned with Requirements.md and Decisions.md.
- Business Flow defines business behavior and does not describe technical implementation details.
- Technical implementation decisions shall be documented separately in Architecture.md and RAPNotes.md.
- Audit history shall capture important business events including creation, submission, recall, approval, rejection, revision and resubmission.
- Detailed audit data model design will be addressed during architecture design.

---
