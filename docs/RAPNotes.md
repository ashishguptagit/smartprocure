# SmartProcure - RAP Notes

This document captures the SAP RESTful Application Programming Model (RAP) concepts learned and applied during the development of SmartProcure.

Rather than serving as SAP documentation, it explains RAP from a practical development perspective using real project examples and implementation experience.

This document answers the question:

> **"How do we build business applications using SAP RAP?"**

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
Roadmap
      ↓
SessionLog

Technical Foundation
──────────────────────────────────────
GitNotes
      ↓
RAPNotes          ← You are here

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
| Technical Review | OpenAI ChatGPT |
| Version | v0.2 |
| Created On | 2026-08-03 |
| Last Updated | 2026-08-03 |
| Status | Draft |

---

# Purpose

The purpose of this document is to develop a clear understanding of SAP RAP concepts and establish a consistent development approach for SmartProcure.

This document serves as a practical learning guide based on implementation experience rather than theoretical explanations.

---

# Introduction

SAP RAP (RESTful Application Programming Model) is SAP's modern application development framework for building enterprise applications on SAP S/4HANA and SAP BTP.

It provides a standardized approach for developing secure, scalable and maintainable business applications while reducing the amount of custom code developers need to write.

RAP combines business logic, data modeling and service exposure into a unified programming model.

Throughout the SmartProcure project, RAP will be used to build the complete Purchase Requisition application.

---

# What is RAP?

SAP RAP stands for **RESTful Application Programming Model**.

It is a framework that enables developers to create business applications by combining data models, business behavior and OData services into a single development model.

Unlike classical ABAP programming, RAP encourages developers to focus on **business objects** rather than individual programs or transactions.

Instead of building every component separately, RAP provides a structured architecture where each layer has a well-defined responsibility.

---

> 💡 **Understanding**

Think of RAP as a blueprint for building SAP business applications.

Instead of deciding how every screen, service and database operation should be built, RAP provides a standardized structure that guides developers through the complete application development lifecycle.

---

# Why RAP?

SAP introduced RAP to modernize ABAP application development.

The framework addresses many limitations of traditional ABAP development by promoting standardized architecture, reusable business logic and service-based application design.

Key advantages of RAP include:

- Standardized application architecture.
- Reduced custom development effort.
- Built-in support for OData services.
- Integrated business validations and determinations.
- Draft handling support.
- Extensible and maintainable design.
- Seamless integration with SAP Fiori applications.
- Cloud-ready development approach.

---

> 💡 **Understanding**

RAP is not simply a replacement for classical ABAP.

It is a new way of thinking about application development where the focus shifts from writing individual programs to designing complete business objects that can be consumed by modern SAP applications.

---

# RAP Request Lifecycle

Before learning the individual RAP artifacts, it is important to understand how a request travels through the system.

Whenever a user performs an action in a SAP Fiori application, the request passes through several RAP layers before reaching the database.

The complete lifecycle is illustrated below.

```text
               User
                 │
                 ▼
           SAP Fiori UI
                 │
                 ▼
          OData Service
                 │
                 ▼
         Service Binding
                 │
                 ▼
       Service Definition
                 │
                 ▼
      Business Object (BO)
                 │
        ┌────────┴────────┐
        ▼                 ▼
Behavior Definition   Behavior Implementation
        │                 │
        └────────┬────────┘
                 ▼
            CDS View Entity
                 │
                 ▼
          Database Table
```

Each layer has a specific responsibility and communicates only with the layer immediately below it.

This layered architecture keeps business applications modular, maintainable and extensible.

---

# Responsibilities of Each Layer

| Layer | Responsibility |
|--------|----------------|
| SAP Fiori UI | Provides the user interface for interacting with business data. |
| OData Service | Receives requests from the user interface. |
| Service Binding | Publishes the business service using a specific protocol (OData V2 or V4). |
| Service Definition | Specifies which Business Objects are exposed. |
| Business Object | Represents the business entity and its behavior. |
| Behavior Definition | Declares the business operations that are allowed. |
| Behavior Implementation | Implements the business logic. |
| CDS View Entity | Represents the business data model. |
| Database Table | Stores the actual business data. |

---

> 💡 **Understanding**

Every RAP application follows the same request flow.

Regardless of the business scenario, every request eventually travels from the user interface to the database and back again.

The developer's responsibility is to define what happens at each layer.

---

# Example

Suppose an employee creates a new Purchase Requisition.

The request flows as follows:

```text
Employee clicks "Create"

        │
        ▼

Fiori Application

        │
        ▼

OData Request

        │
        ▼

Service Binding

        │
        ▼

Service Definition

        │
        ▼

Purchase Requisition Business Object

        │
        ▼

Behavior Implementation

        │
        ▼

CDS View Entity

        │
        ▼

Purchase Requisition Database Table

        │
        ▼

Record Created

        │
        ▼

Response returned to Fiori
```

The user only sees the screen.

RAP automatically coordinates communication between all intermediate layers.

---

> 💡 **Understanding**

One of the biggest strengths of RAP is separation of responsibilities.

Each artifact has a single well-defined purpose.

Instead of placing all business logic in one ABAP program, RAP distributes responsibilities across specialized layers, making applications easier to understand, extend and maintain.

---

# Why is this Architecture Important?

This layered architecture provides several advantages.

- Clear separation of concerns.
- Reusable business logic.
- Standardized development approach.
- Easier testing and maintenance.
- Seamless integration with SAP Fiori.
- Reduced custom coding.
- Better scalability for enterprise applications.

---

> ✅ **Best Practice**

Always understand **where** a particular requirement belongs before writing any code.

For example:

- Data structure belongs in CDS Views.
- Business rules belong in Behavior Implementation.
- Service exposure belongs in Service Definition and Service Binding.

Keeping responsibilities separated leads to cleaner and more maintainable RAP applications.

---

# RAP Business Object

A RAP Business Object is the central building block of every RAP application.

It represents a real-world business entity together with its data, business rules and operations.

Examples include:

- Purchase Requisition
- Sales Order
- Employee
- Product
- Vendor

In SmartProcure, the primary RAP Business Object is:

```text
Purchase Requisition
```

Every RAP artifact is created to support this Business Object.

---

> 💡 **Understanding**

Think of the RAP Business Object as the "owner" of the application.

The Database Table stores its data.

The CDS View models its data.

The Behavior defines what it can do.

The Service exposes it to external consumers.

Everything revolves around the Business Object.

---

# Anatomy of a RAP Business Object

A RAP Business Object consists of three major layers.

```text
                RAP Business Object
                        │
        ┌───────────────┼───────────────┐
        ▼               ▼               ▼

   Data Model     Business Logic    Service Layer
```

Each layer has a different responsibility.

---

# 1. Data Model

The Data Model defines how business data is stored and represented.

It consists of:

```text
Database Table
        │
        ▼
CDS View Entity
```

Responsibilities:

- Store business data.
- Define business fields.
- Expose business data to RAP.

---

# 2. Business Logic

The Business Logic defines how the Business Object behaves.

It consists of:

```text
Behavior Definition
        │
        ▼
Behavior Implementation
```

Responsibilities:

- Create records.
- Update records.
- Delete records.
- Validate business rules.
- Execute business actions.
- Perform calculations.

This is where the application's business behavior is implemented.

---

# 3. Service Layer

The Service Layer makes the Business Object available to external applications.

It consists of:

```text
Service Definition
        │
        ▼
Service Binding
```

Responsibilities:

- Expose Business Objects.
- Publish OData services.
- Enable SAP Fiori applications to consume business data.

---

# Complete RAP Business Object Structure

```text
                    RAP Business Object

                           │

        ┌──────────────────┼──────────────────┐

        ▼                  ▼                  ▼

   Data Model        Business Logic      Service Layer

        │                  │                  │

 Database Table   Behavior Definition  Service Definition

        │                  │                  │

 CDS View Entity  Behavior Implementation Service Binding

                           │

                           ▼

                     SAP Fiori UI
```

---

> 💡 **Understanding**

A RAP Business Object is **not a single artifact**.

It is a collection of RAP artifacts working together to represent one business entity.

This is why developers usually create several development objects while building a single RAP application.

---

# Why are Business Objects Important?

Business Objects provide:

- A standardized application structure.
- Clear ownership of business logic.
- Better maintainability.
- Reusable business services.
- Consistent application behavior.
- Easier extension and testing.

Without a Business Object, RAP has no central entity around which the application can be organized.

---

> ✅ **Best Practice**

Always identify the Business Object before creating any RAP artifacts.

Once the Business Object is clearly defined, the required Database Tables, CDS Views, Behaviors and Services become much easier to design.

---

# RAP Data Model

The Data Model forms the foundation of every RAP Business Object.

It defines how business information is stored, organized and exposed within the application.

In RAP, the Data Model consists of two primary components:

```text
RAP Data Model
      │
      ├── Database Table
      │
      └── CDS View Entity
```

The Database Table stores the physical business data, while the CDS View Entity represents the logical business model used by the RAP framework.

---

# Database Table

A Database Table is the physical storage layer of a RAP application.

It stores the actual business data in the SAP HANA database.

For the SmartProcure project, the Purchase Requisition data will ultimately reside in one or more database tables.

Typical responsibilities of a Database Table include:

- Persisting business data.
- Defining data types.
- Defining primary keys.
- Maintaining relationships with other tables.
- Ensuring data consistency.

Example:

```text
Purchase Requisition Table

---------------------------------------------------------
PR Number | Description | Amount | Status | Created By
---------------------------------------------------------
100001    | Laptop      | 65000  | Draft  | ASHISH
100002    | Mouse       | 1500   | Approved | ASHISH
```

---

> 💡 **Understanding**

The Database Table does not contain business logic.

Its only responsibility is to store data.

Business validations and processing belong elsewhere in the RAP architecture.

---

# CDS View Entity

A CDS (Core Data Services) View Entity is the logical representation of business data.

Instead of exposing database tables directly, RAP works with CDS View Entities.

A CDS View Entity:

- Selects data from one or more database tables.
- Defines the business data model.
- Hides unnecessary technical details.
- Provides semantic meaning to the data.
- Acts as the interface between the database and the RAP Business Object.

Conceptually:

```text
Database Table
        │
        ▼
CDS View Entity
        │
        ▼
RAP Business Object
```

---

## Why Interface CDS Exists

An Interface CDS View Entity represents the business data model of the application.

Its responsibility is to expose clean business entities independent of the user interface.

Interface CDS should contain:

- Business fields
- Semantic annotations
- Associations
- Compositions

Interface CDS should NOT contain:

- UI annotations
- Header Information
- Field Groups
- Line Item annotations
- Identification annotations

These belong to Projection CDS Views.

**Think of it as:**

> Interface CDS = Business Model

> Projection CDS = User Interface

---

## Composition vs Association

This is one of the most important concepts in RAP.

### Composition

Composition represents ownership.

Example:

Purchase Requisition
    └── Purchase Requisition Items

A Purchase Requisition owns its Items.

If the Header is deleted,
all Items are automatically deleted.

### Association

Association represents navigation.

It allows one business object to reference another.

Association does NOT imply ownership.

Example:

Purchase Requisition Item
        ─────► Purchase Requisition Header

The Item uses Association to navigate back to its Header.

### Easy way to remember

Composition = "owns"

Association = "knows"

---

## Why Semantic Annotations Matter

Semantic annotations tell SAP the business meaning of a field.

For example:

```abap
@Semantics.amount.currencyCode: 'currency'
total_amount
```

does not change how data is stored.

Instead, it tells SAP that:

- this field is an Amount
- its Currency field is "currency"

Likewise,

```abap
@Semantics.quantity.unitOfMeasure: 'unit_of_measure'
quantity
```

tells SAP that:

- this field represents Quantity
- its Unit of Measure field is "unit_of_measure"

Semantic annotations improve:

- Fiori
- OData
- Validation
- Formatting

---

> 💡 **Understanding**

Think of the CDS View Entity as a translator.

The Database Table understands how data is stored.

The RAP Business Object understands how the business wants to use that data.

The CDS View Entity connects these two worlds.

---

# Database Table vs CDS View Entity

| Database Table | CDS View Entity |
|----------------|-----------------|
| Physical storage | Logical representation |
| Stores actual records | Models business data |
| Database layer | RAP layer |
| Focuses on persistence | Focuses on business semantics |
| Can be used by multiple CDS Views | Can consume one or more database tables |

---

# Why RAP Uses CDS Instead of Tables

Exposing database tables directly would tightly couple applications to the physical database structure.

By introducing CDS View Entities, RAP achieves:

- Better abstraction.
- Reusable data models.
- Improved maintainability.
- Simplified service development.
- Cleaner separation between persistence and business logic.

---

> ⚠️ **Common Mistake**

Many beginners assume the CDS View Entity stores data.

This is incorrect.

The Database Table stores the data.

The CDS View Entity only defines how that data is viewed and consumed by RAP.

---

> ✅ **Best Practice**

Design the Database Table to accurately represent the business data.

Design the CDS View Entity to accurately represent the business model.

Although closely related, they serve different responsibilities within the RAP architecture.

---

# RAP Business Logic

Business Logic defines how a RAP Business Object behaves during its lifecycle.

While the Data Model defines **what** information is stored, the Business Logic defines **what can be done** with that information.

In RAP, Business Logic consists of two components:

```text
Business Logic
      │
      ├── Behavior Definition
      │
      └── Behavior Implementation
```

The Behavior Definition declares the capabilities of the Business Object, while the Behavior Implementation contains the ABAP code that executes those capabilities.

---

# Behavior Definition

The Behavior Definition specifies the operations that are allowed on a RAP Business Object.

It acts as a contract between the Business Object and the RAP framework.

Typical operations include:

- Create
- Update
- Delete
- Read
- Actions
- Validations
- Determinations
- Draft Handling
- Locking
- Authorization

The Behavior Definition describes **what is permitted**, but it does not contain the implementation logic.

Conceptually:

```text
Purchase Requisition

Allowed Operations

✓ Create
✓ Update
✓ Delete
✓ Approve
✓ Reject
✓ Recall
✓ Revise
```

---

## Optimistic Locking using ETag

- Managed RAP uses ETag for optimistic locking.
- ETag prevents users from overwriting changes made by another user.
- Header and Child entities can maintain independent ETags.
- Entity-level ETags improve concurrency by allowing multiple users to edit different child records simultaneously.
- Header ETag should be updated whenever Header-derived business data changes.

> 💡 **Understanding**

Think of the Behavior Definition as the rule book.

It tells RAP what operations are supported by the Business Object.

It does not explain how those operations are performed.

---

# Behavior Implementation

The Behavior Implementation contains the ABAP code that executes the operations declared in the Behavior Definition.

Whenever a business operation is triggered, RAP invokes the corresponding implementation.

Typical responsibilities include:

- Executing business validations.
- Updating business data.
- Performing calculations.
- Executing custom business actions.
- Returning success or error messages.

Conceptually:

```text
Behavior Definition
        │
        ▼
Behavior Implementation
        │
        ▼
ABAP Business Logic
```

---

> 💡 **Understanding**

Think of the Behavior Implementation as the engine.

The Behavior Definition says:

> "This operation is allowed."

The Behavior Implementation answers:

> "This is how the operation is performed."

---

# Behavior Definition vs Behavior Implementation

| Behavior Definition | Behavior Implementation |
|----------------------|-------------------------|
| Declares business capabilities | Implements business capabilities |
| Contains no business logic | Contains ABAP business logic |
| Defines the contract | Executes the contract |
| Read by the RAP framework | Executed by the RAP framework |

---

# Example

Suppose an approver clicks **Approve** in the SmartProcure application.

The request flows as follows:

```text
Approve Button

        │
        ▼

Behavior Definition

(Approve Action Allowed)

        │
        ▼

Behavior Implementation

(Update Status)

        │
        ▼

Database Updated

        │
        ▼

Response Returned
```

The Behavior Definition allows the action.

The Behavior Implementation performs the action.

---

# Why Separate Definition and Implementation?

Separating declaration from implementation provides several benefits:

- Clear separation of responsibilities.
- Better readability.
- Easier maintenance.
- Improved extensibility.
- Standardized RAP architecture.

Developers can understand the capabilities of a Business Object by reading only the Behavior Definition, while implementation details remain isolated within the corresponding implementation class.

---

> ⚠️ **Common Mistake**

Many beginners attempt to place business logic inside the Behavior Definition.

This is incorrect.

The Behavior Definition only declares supported behavior.

All executable business logic belongs in the Behavior Implementation.

---

> ✅ **Best Practice**

Keep the Behavior Definition concise and declarative.

Place all calculations, validations, status updates and business processing inside the Behavior Implementation.

Following this separation leads to cleaner and more maintainable RAP applications.

---

# RAP Service Layer

The Service Layer is responsible for making RAP Business Objects available to external applications.

Without the Service Layer, a RAP Business Object can exist inside the SAP system, but it cannot be accessed by SAP Fiori or any external consumer.

The Service Layer consists of two components:

```text
Service Layer
      │
      ├── Service Definition
      │
      └── Service Binding
```

---

# Service Definition

A Service Definition specifies which RAP Business Objects should be exposed.

It acts as a public interface for the application.

The Service Definition does not publish anything by itself.

Its responsibility is simply to declare:

> "These Business Objects are available for external consumption."

Conceptually:

```text
Purchase Requisition BO
            │
            ▼
Service Definition

Expose:

✓ Purchase Requisition
✓ Purchase Requisition Items
```

---

> 💡 **Understanding**

Think of the Service Definition as a guest list.

It decides **who is invited**.

It does not open the door.

---

# Service Binding

A Service Binding publishes the Service Definition using a specific communication protocol.

It transforms the declared Business Objects into a consumable service.

Common binding types include:

- OData V2
- OData V4

Once activated, the Service Binding generates the service endpoint that applications such as SAP Fiori can consume.

Conceptually:

```text
Service Definition
        │
        ▼
Service Binding
        │
        ▼
Published OData Service
```

---

> 💡 **Understanding**

Think of the Service Binding as opening the door.

The Service Definition created the guest list.

The Service Binding actually allows guests to enter.

---

# Service Definition vs Service Binding

| Service Definition | Service Binding |
|--------------------|-----------------|
| Declares Business Objects | Publishes Business Objects |
| Defines what is exposed | Defines how it is exposed |
| Does not generate an endpoint | Generates a service endpoint |
| Internal RAP artifact | External access point |

---

# Complete Service Flow

The complete flow from the Business Object to the SAP Fiori application is shown below.

```text
RAP Business Object
        │
        ▼
Service Definition
        │
        ▼
Service Binding
        │
        ▼
OData Service
        │
        ▼
SAP Fiori Application
```

Every SAP Fiori application communicates with RAP Business Objects through this service layer.

---

# Why is the Service Layer Important?

The Service Layer provides several advantages:

- Decouples Business Objects from the user interface.
- Enables service reuse across multiple applications.
- Supports standard OData protocols.
- Simplifies SAP Fiori integration.
- Provides a consistent API for external consumers.

---

> ⚠️ **Common Mistake**

Many beginners assume activating a Service Definition automatically creates an OData service.

This is incorrect.

A Service Definition only declares what should be exposed.

The Service Binding must also be created and activated before the service becomes available.

---

> ✅ **Best Practice**

Keep Service Definitions focused on exposing Business Objects.

Use Service Bindings to publish those Business Objects through the appropriate protocol, such as OData V4 for modern SAP Fiori applications.

---

# RAP Business Object Lifecycle

A RAP Business Object passes through multiple stages during its lifecycle.

Different RAP features become active at different stages of this lifecycle.

The complete flow can be visualized as follows.

```text
Create Business Object
          │
          ▼
     Determinations
          │
          ▼
      Validations
          │
          ▼
         Save
          │
          ▼
Business Object Stored
          │
          ▼
Business Actions
          │
          ▼
Business Object Updated
```

Understanding this lifecycle makes it easier to determine where each business requirement should be implemented.

---

# Draft Handling

Draft Handling allows users to temporarily save unfinished business data before it becomes an active business object.

Typical examples include:

- Saving a Purchase Requisition before submission.
- Continuing work later.
- Preventing incomplete business data from becoming active.

Conceptually:

```text
Draft
    │
Edit
    │
Save Draft
    │
Continue Editing
    │
Activate
    ▼
Active Business Object
```

Drafts improve the user experience by allowing incomplete work to be preserved safely.

---

> 💡 **Understanding**

A Draft is not the final business data.

It is a temporary working copy that allows users to make changes until they decide to activate the Business Object.

---

# Determinations

Determinations automatically calculate or populate business data.

The user does not explicitly trigger a determination.

Examples include:

- Setting the creation date.
- Setting the creator.
- Calculating totals.
- Updating derived fields.

Determinations execute automatically when predefined events occur.

---

> 💡 **Understanding**

Determinations answer the question:

> "What information can the system determine automatically?"

If the user should not have to enter or calculate a value manually, it usually belongs in a determination.

---

# Validations

Validations verify that business data satisfies all required business rules before it is saved.

Typical examples include:

- Amount must be greater than zero.
- Required fields must be completed.
- Purchase Requisition must contain at least one item.
- Submission is allowed only for complete business data.

If validation fails, the save operation is prevented and an appropriate error message is returned.

---

> 💡 **Understanding**

Validations answer the question:

> "Is this business data acceptable?"

They protect business integrity by preventing invalid information from entering the system.

---

# Actions

Actions represent explicit business operations initiated by the user.

Unlike Determinations, Actions are always triggered intentionally.

Examples in SmartProcure include:

- Submit
- Recall
- Approve
- Reject
- Revise

Conceptually:

```text
User

   │

Clicks "Approve"

   │

Action Executed

   │

Business Object Updated
```

---

> 💡 **Understanding**

Actions answer the question:

> "What business operation does the user want to perform?"

They usually change the state of the Business Object.

---

# Messages

Messages communicate the outcome of RAP processing to the user.

Typical message types include:

- Success
- Information
- Warning
- Error

Messages are returned after validations, determinations or actions have been executed.

Examples:

```text
✓ Purchase Requisition submitted successfully.

⚠ Budget limit is approaching.

✗ Amount must be greater than zero.
```

Messages improve usability by clearly explaining the result of each business operation.

---

# Where Should Business Logic Be Implemented?

| Requirement | RAP Feature |
|------------|-------------|
| Automatically calculate values | Determination |
| Verify business rules | Validation |
| User-triggered business operation | Action |
| Temporary work before activation | Draft |
| Inform the user | Message |

---

> ⚠️ **Common Mistake**

Developers sometimes implement business validations inside Actions.

This often leads to duplicated logic and inconsistent application behavior.

Business rules should normally be implemented as Validations, while Actions should focus on executing business operations.

---

> ✅ **Best Practice**

Before implementing any business requirement, first determine **what kind of requirement it is**.

Ask the following questions:

- Should the system calculate it automatically? → Determination
- Should the system verify it? → Validation
- Should the user explicitly trigger it? → Action
- Should it be saved temporarily? → Draft
- Should the user receive feedback? → Message

Choosing the correct RAP feature leads to cleaner, more maintainable applications.

---

# Entity Manipulation Language (EML)

Entity Manipulation Language (EML) is the programming interface used to interact with RAP Business Objects.

Instead of directly reading from or writing to database tables, developers communicate with Business Objects using EML.

Conceptually:

```text
Classical ABAP

ABAP Program
      │
      ▼
Database Table


SAP RAP

ABAP Program
      │
      ▼
Entity Manipulation Language (EML)
      │
      ▼
RAP Business Object
      │
      ▼
Database Table
```

This approach ensures that all business rules defined within the RAP Business Object are respected.

---

> 💡 **Understanding**

Think of EML as the official language used to communicate with RAP Business Objects.

Rather than manipulating business data directly, developers ask the Business Object to perform the required operation.

This ensures that validations, determinations, authorizations and actions are executed consistently.

---

# Why Use EML?

EML provides several advantages:

- Executes Business Object logic automatically.
- Respects RAP validations.
- Executes determinations.
- Supports business actions.
- Maintains transactional consistency.
- Reduces the risk of bypassing business rules.

---

# Classical ABAP vs RAP

| Classical ABAP | SAP RAP |
|----------------|---------|
| Database-centric development | Business Object-centric development |
| Direct table operations | Business Object operations |
| Business logic scattered across programs | Business logic centralized within the Business Object |
| Manual handling of validations | Framework-driven validations |
| Custom service development | Standardized service exposure |

---

# RAP Development Mindset

One of the biggest changes introduced by RAP is the shift in development mindset.

Traditional ABAP development focuses on database tables and programs.

RAP focuses on Business Objects.

```text
Traditional Thinking

Program
    │
    ▼
Database


RAP Thinking

Business Requirement
        │
        ▼
Business Object
        │
        ▼
Data + Behavior + Service
```

The Business Object becomes the center of the application.

Everything else supports it.

---

# RAP Learning Summary

Whenever learning a new RAP concept, always ask three questions:

1. What problem does this solve?

2. Why is SAP recommending this approach?

3. When should I use it in a real project?

Understanding the reason behind a concept is more valuable than memorizing its syntax.

---

# RAP Best Practices

> ✅ Identify the Business Object before creating technical artifacts.

> ✅ Design the data model before implementing business logic.

> ✅ Keep Database Tables focused on data persistence.

> ✅ Use CDS View Entities to model business data.

> ✅ Keep Behavior Definitions declarative.

> ✅ Place all business processing inside Behavior Implementations.

> ✅ Expose Business Objects only through the Service Layer.

> ✅ Use EML instead of bypassing Business Objects with direct database operations.

> ✅ Keep business responsibilities clearly separated across RAP layers.

> ✅ Prefer readability and maintainability over unnecessary complexity.

---

# Key Takeaways

After completing this document, the following concepts should be clearly understood:

- RAP is a Business Object-centric development framework.
- Every RAP application follows a layered architecture.
- Database Tables store data.
- CDS View Entities model business data.
- Behavior Definitions declare supported operations.
- Behavior Implementations execute business logic.
- Service Definitions expose Business Objects.
- Service Bindings publish Business Objects as OData services.
- Drafts allow temporary business data to be maintained.
- Determinations calculate business values automatically.
- Validations protect business integrity.
- Actions execute user-initiated business operations.
- Messages communicate processing results.
- EML is the programming interface used to interact with RAP Business Objects.

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-03 | Initial RAP Notes created based on the SmartProcure learning journey. |

---

# Notes

- This document captures RAP concepts learned during the SmartProcure project.
- New RAP concepts shall be added as they are introduced during development.
- The document focuses on conceptual understanding before implementation.
- Practical implementation examples will be added as SmartProcure development progresses.

---