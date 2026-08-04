# SmartProcure - Business Object Design

This document defines the business object model of the SmartProcure application.

It identifies the core business entities, their responsibilities and the relationships between them before technical implementation begins.

This document focuses on business object modelling and does not describe database implementation, CDS View Entities, RAP Behavior Definitions or SAP Fiori development details.

This document answers the question:

> **"What are the business objects that make up the SmartProcure application?"**

---

# Document Information

| Property | Value |
|----------|-------|
| Document Owner | Ashish Gupta |
| Architectural Review | OpenAI ChatGPT |
| Version | v0.2 |
| Created On | 2026-08-04 |
| Last Updated | 2026-08-04 |
| Status | Active |

---

# Documentation Journey

```text
Business Analysis
──────────────────────────────────────
Requirements        
      ↓
Decisions           
      ↓
BusinessFlow
      ↓
BusinessObjectDesign       
      ↓
Roadmap             ← You are here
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

# 1. Purpose

The purpose of this document is to define the business object model that serves as the foundation of the SmartProcure application.

By identifying the primary business object, supporting entities and their relationships before implementation, the subsequent database design, CDS modelling and RAP Business Object development remain aligned with the business requirements and architectural principles.

---

# 2. Business Object Design Principles

The SmartProcure business object model is designed using the following principles:

- Every business object represents a real-world business concept.
- Each business object has a single, clearly defined responsibility.
- One primary business object serves as the root of the application.
- Child entities exist only to support the lifecycle of the root business object.
- Business object relationships should reflect actual business processes.
- The model should remain extensible to support future enhancements without major redesign.

These principles ensure that the RAP Business Object implementation remains aligned with the business domain while following SAP best practices.

---

# 3. Primary Business Object

The primary business object of the SmartProcure application is the **Purchase Requisition**.

A Purchase Requisition represents a formal request raised by an employee to procure goods or services required for business operations.

The Purchase Requisition owns the complete business lifecycle defined in the project, including:

- Draft creation
- Submission
- Recall
- Approval
- Rejection
- Revision
- Resubmission
- Completion

Since every major business process revolves around the Purchase Requisition, it is selected as the **Root Business Object** of the application.

---

# 4. Root Business Object

The **Purchase Requisition** acts as the root entity within the SmartProcure business object model.

As the root business object, it is responsible for:

- Maintaining the overall business state.
- Controlling the lifecycle of related child entities.
- Enforcing business rules.
- Providing the primary entry point for business operations.
- Ensuring transactional consistency across the business object.

All future technical implementation within SAP RAP will be centered around this Root Business Object.

---

# 5. Business Object Hierarchy

The SmartProcure application is centered around a single Root Business Object with supporting child entities.

The following hierarchy represents the planned business object model.

```text
Purchase Requisition (Root Business Object)

│

├── Purchase Requisition Item
│      (Version 1)

├── Approval History
│      (Future Enhancement)

├── Attachments
│      (Future Enhancement)

└── Comments
       (Future Enhancement)
```

The hierarchy is intentionally designed to support future business growth while keeping Version 1 focused on the essential procurement process.

---

# 6. Business Object Responsibilities

## Purchase Requisition (Root Business Object)

The Purchase Requisition is responsible for:

- Managing the complete Purchase Requisition lifecycle.
- Maintaining the overall business status.
- Controlling all related child entities.
- Enforcing business validations.
- Serving as the primary business object exposed through SAP RAP.

---

## Purchase Requisition Item

The Purchase Requisition Item represents an individual line item requested within a Purchase Requisition.

Each item belongs to exactly one Purchase Requisition and cannot exist independently.

Its responsibilities include:

- Describing the requested material or service.
- Maintaining requested quantity.
- Maintaining unit of measure.
- Maintaining estimated price.
- Providing item-level business information required for procurement.

---

## Future Business Objects

The following entities are intentionally excluded from Version 1 but are considered during the overall business object design.

### Approval History

Will maintain the complete approval trail when multi-level approval workflows are introduced.

---

### Attachments

Will allow supporting business documents to be uploaded against a Purchase Requisition.

Examples include:

- Vendor Quotations
- Technical Specifications
- Supporting Documents

---

### Comments

Will allow business users and approvers to exchange contextual information throughout the Purchase Requisition lifecycle.

These future entities can be added without requiring structural changes to the Root Business Object.

---

# 7. Business Object Attributes

Each business object maintains a set of business attributes that describe its state and support the procurement process.

Each business object maintains a set of business attributes that describe its state and support the procurement process.

The business attributes defined in this document have now been implemented in the Persistence Layer and Interface CDS Data Model.

Future project phases will extend these attributes with business behavior, validations, actions and UI semantics through SAP RAP.

---

## Purchase Requisition

The Purchase Requisition maintains information such as:

- Purchase Requisition Number
- Description
- Requested By
- Department
- Total Amount
- Currency
- Status
- Required Date
- Created By
- Created At
- Last Changed By
- Last Changed At

These attributes describe the Purchase Requisition as a whole and apply to every related item.

---

## Purchase Requisition Item

Each Purchase Requisition Item maintains information specific to an individual requested item.

Typical business attributes include:

- Item Number
- Material Description
- Quantity
- Unit of Measure
- Estimated Price
- Currency
- Delivery Date
- Plant
- Storage Location
- Purchasing Group
- Cost Center
- Item Remarks

Each item inherits the business context of its parent Purchase Requisition while maintaining its own item-specific information.

---

# 8. Business Object Relationships

The SmartProcure business object model follows a parent-child relationship.

```text
Purchase Requisition

        1

        │

        │ contains

        ▼

Purchase Requisition Item

        *

(One Purchase Requisition may contain multiple Purchase Requisition Items.)

Each Purchase Requisition Item belongs to exactly one Purchase Requisition.
```

This relationship ensures that:

- Purchase Requisition Items cannot exist independently.
- The Purchase Requisition controls the lifecycle of all related items.
- Business consistency is maintained across the entire Purchase Requisition.

This parent-child relationship will later be implemented using RAP Composition.

---

# 9. Business Object Lifecycle

The Purchase Requisition progresses through a predefined business lifecycle from creation to completion.

The Root Business Object controls this lifecycle and ensures that all related child entities remain consistent throughout each business transition.

The lifecycle is illustrated below.

```text
Draft

   │

   ▼

Submitted

   │

   ├──────────────┐

   ▼              ▼

Approved      Rejected

                  │

                  ▼

             Revised

                  │

                  ▼

             Resubmitted

                  │

                  ▼

             Submitted
```

The detailed business process, business actions and state transitions are documented separately in **BusinessFlow.md**.

---

# 10. Business Object Ownership

Ownership defines which business object is responsible for managing related information.

The ownership model for SmartProcure is as follows.

| Business Object | Owns |
|-----------------|------|
| Purchase Requisition | Purchase Requisition Items |
| Purchase Requisition | Business Status |
| Purchase Requisition | Business Lifecycle |
| Purchase Requisition | Audit Information |
| Purchase Requisition | Future Approval History |
| Purchase Requisition | Future Attachments |
| Purchase Requisition | Future Comments |

The Purchase Requisition acts as the single point of ownership for all information associated with a procurement request.

---

# 11. Design Considerations

The SmartProcure business object model has been designed with the following considerations:

- Keep Version 1 intentionally simple.
- Design for future extensibility.
- Ensure clear ownership of business data.
- Maintain consistency between business and technical models.
- Minimize future structural changes.
- Align with SAP RAP composition principles.

These considerations help ensure that future enhancements can be introduced without redesigning the core business object structure.

---

# 12. Business Object Design Summary

The SmartProcure business object model has been designed to accurately represent the procurement process while remaining aligned with SAP RAP design principles.

The key design decisions are:

- Purchase Requisition is the Root Business Object.
- Purchase Requisition Item is the only child entity in Version 1.
- Child entities cannot exist independently of their parent Purchase Requisition.
- The Root Business Object owns the complete business lifecycle and overall business status.
- Future entities such as Approval History, Attachments and Comments can be introduced without changing the core business object structure.

This design provides a stable and extensible foundation for the technical implementation of SmartProcure.

---

# 13. Relationship with Other Documents

This document bridges the gap between business analysis and technical implementation.

It should be read together with the following documents:

| Document | Relationship |
|----------|--------------|
| Requirements.md | Defines the business requirements addressed by the business objects. |
| Decisions.md | Records the architectural decisions influencing the business object model. |
| BusinessFlow.md | Describes the business lifecycle managed by the Root Business Object. |
| Architecture.md | Explains how the business object model fits within the overall solution architecture. |
| RAPNotes.md | Describes how the business object model will be implemented using SAP RAP. |

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-04 | Initial Business Object Design created for the SmartProcure project. |

---

# Notes

- This document defines the logical business object model only.
- Technical implementation details such as database tables, CDS View Entities, RAP Behavior Definitions and Service Definitions are intentionally documented elsewhere.
- Any future changes to the business object model should be evaluated against the business requirements and architectural decisions before implementation.
- The Purchase Requisition shall remain the Root Business Object unless a future architectural review determines otherwise.

---