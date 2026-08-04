# SmartProcure - Fiori Notes

This document defines the frontend design principles and user experience guidelines for the SmartProcure application.

It serves as the primary reference for designing a consistent, intuitive and maintainable SAP Fiori user interface.

Rather than focusing on SAPUI5 implementation details, this document explains how the SmartProcure user experience should be designed to support the project's business requirements.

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
RAPNotes
      ↓
Architecture

User Experience
──────────────────────────────────────
FioriNotes      ← You are here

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
| Status | Draft |

---

# Purpose

The purpose of this document is to define how the SmartProcure user interface should be designed and implemented.

It establishes common design principles, user experience guidelines and frontend architectural decisions to ensure that every screen provides a consistent experience for end users.

This document focuses on **how users interact with SmartProcure**, while technical implementation details remain documented separately.

---

# User Personas

The SmartProcure application is designed for different categories of users.

Each user interacts with the application differently based on their business responsibilities.

| User Persona | Primary Responsibility |
|--------------|------------------------|
| Employee (Requestor) | Create, edit, submit, track and revise Purchase Requisitions. |
| Approver | Review, approve or reject submitted Purchase Requisitions. |
| Procurement Team *(Future)* | Monitor and manage procurement activities. |
| System Administrator *(Future)* | Configure and maintain application settings. |

Version 1 primarily focuses on the Employee and Approver personas.

---

> 💡 **Understanding**

Every screen, action and UI component should exist because it supports one or more user personas.

User experience should always be driven by business responsibilities rather than technical implementation.

---

# SmartProcure Design Principles

The SmartProcure user interface shall follow a consistent set of design principles.

These principles guide every frontend decision throughout the application and ensure a predictable, intuitive and enterprise-ready user experience.

---

# 1. Simplicity First

The application should present only the information necessary for the current task.

Users should never feel overwhelmed by excessive controls or unnecessary information.

Principles:

- Minimize visual clutter.
- Display only relevant actions.
- Avoid unnecessary navigation.
- Keep forms concise.

---

# 2. Business-Driven User Experience

The user interface should reflect the business process rather than the underlying technical implementation.

Users should think in terms of:

- Purchase Requisitions
- Drafts
- Approvals
- Rejections
- Status

Users should never need to understand RAP, OData or database concepts.

---

# 3. Consistency

Similar actions should behave consistently throughout the application.

Examples include:

- Buttons remain in consistent locations.
- Status indicators use consistent colors.
- Forms follow the same layout.
- Navigation behaves predictably.
- Similar business actions share similar interaction patterns.

Consistency reduces the learning curve for users.

---

# 4. Minimal User Effort

The application should require the fewest possible interactions to complete a task.

Examples:

- Intelligent default values.
- Automatic field population where appropriate.
- Context-sensitive actions.
- Reduced data entry.

The system should perform repetitive work whenever possible.

---

# 5. Immediate User Feedback

Every user action should produce clear and timely feedback.

Examples include:

- Success messages.
- Error messages.
- Validation feedback.
- Loading indicators.
- Confirmation dialogs for important actions.

Users should never be uncertain about the outcome of an operation.

---

# 6. Responsive by Design

The application should adapt to different screen sizes without compromising usability.

Layouts should remain usable on:

- Desktop
- Laptop
- Tablet

Version 1 primarily targets desktop users, while maintaining responsiveness for future device support.

---

# 7. Accessibility

The interface should be usable by as many users as possible.

General principles include:

- Clear labels.
- Readable typography.
- Sufficient spacing.
- Logical keyboard navigation.
- Meaningful icons.
- Appropriate color contrast.

Accessibility should be considered throughout the design process rather than added later.

---

# Design Principles Summary

| Principle | Objective |
|-----------|-----------|
| Simplicity First | Reduce unnecessary complexity. |
| Business-Driven UX | Focus on business tasks rather than technical details. |
| Consistency | Provide a predictable user experience. |
| Minimal User Effort | Reduce the number of user interactions. |
| Immediate User Feedback | Clearly communicate the result of user actions. |
| Responsive by Design | Support multiple screen sizes. |
| Accessibility | Ensure usability for all users. |

---

> 💡 **Understanding**

Whenever a new screen or feature is designed, it should be evaluated against these principles.

If a proposed design violates one or more principles, the design should be reconsidered before implementation.

These principles establish a consistent user experience across the entire SmartProcure application.

---

# Application Navigation

The SmartProcure application is organized around the Purchase Requisition lifecycle.

Navigation should be simple, predictable and aligned with the user's business responsibilities.

Users should always understand:

- Where they are.
- What actions are available.
- What the next business step is.

---

# High-Level Navigation

The Version 1 application consists of two primary user journeys.

```text
                    SmartProcure

                         │

        ┌────────────────┴────────────────┐

        ▼                                 ▼

---

# Page Design Standards

Every SmartProcure page should follow a consistent design structure.

A standardized page design improves usability, reduces the learning curve and provides a predictable user experience across the application.

---

# Standard Page Structure

All primary application pages should follow the structure below.

```text
────────────────────────────────────────────

Page Header

────────────────────────────────────────────

Page Toolbar

────────────────────────────────────────────

Filter Area (when applicable)

────────────────────────────────────────────

Main Content

────────────────────────────────────────────

Footer Actions (when applicable)

────────────────────────────────────────────
```

Not every page requires all sections, but the overall structure should remain consistent.

---

# Page Header

The Page Header introduces the current business context.

It should include:

- Page title.
- Optional subtitle.
- Business context where appropriate.

Examples:

- My Purchase Requisitions
- Create Purchase Requisition
- Purchase Requisition Details
- My Approvals

The page title should clearly describe the user's current task.

---

# Page Toolbar

The toolbar contains actions related to the current page.

Typical actions include:

- Create
- Edit
- Save
- Submit
- Recall
- Refresh
- Search

Toolbar actions should always relate to the content currently displayed.

---

# Filter Area

Pages displaying multiple business objects should provide filtering capabilities.

Examples include:

- Purchase Requisition Status
- Created By
- Creation Date
- PR Number

Filters should help users locate information quickly without overwhelming them.

---

# Main Content Area

The content area represents the primary focus of the page.

Examples include:

- Purchase Requisition list.
- Purchase Requisition form.
- Purchase Requisition details.
- Approval details.

The content should receive the greatest visual emphasis.

---

# Footer Actions

The footer contains actions that complete or commit a business process.

Typical actions include:

- Save Draft
- Submit
- Approve
- Reject
- Cancel

Footer actions should represent the primary business decision for the current page.

---

# Action Placement Guidelines

To provide a consistent user experience, business actions should appear in predictable locations.

| Action Type | Preferred Location |
|-------------|--------------------|
| Navigation | Page Header or Toolbar |
| Search / Filter | Filter Area |
| Create | Toolbar |
| Edit | Toolbar |
| Save Draft | Footer |
| Submit | Footer |
| Approve | Footer |
| Reject | Footer |
| Cancel | Footer |

Users should not search for important actions.

Their placement should remain consistent across all pages.

---

# Visual Hierarchy

Every page should establish a clear visual hierarchy.

Priority should be given in the following order:

1. Business context (Page Header)
2. Available actions (Toolbar)
3. Business content (Main Content)
4. Completion actions (Footer)

This hierarchy helps users naturally focus on the most important information first.

---

> 💡 **Understanding**

A consistent page design allows users to transfer knowledge from one screen to another.

Instead of learning each page independently, users become familiar with a common interaction pattern across the entire SmartProcure application.

This consistency improves productivity and reduces training effort.

---

# UI Standards

The SmartProcure user interface should use SAP Fiori controls consistently throughout the application.

The objective is not to maximize the number of UI components, but to use the appropriate component for each business scenario.

Every UI element should have a clear purpose and consistent behavior.

---

# Tables

Tables are the primary component for displaying collections of Purchase Requisitions.

Typical usage includes:

- My Purchase Requisitions
- My Approvals
- Search Results

Guidelines:

- Display only relevant business columns.
- Support sorting and filtering where appropriate.
- Enable row selection only when required.
- Avoid horizontal scrolling whenever possible.

---

# Forms

Forms are used for creating, editing and displaying Purchase Requisition details.

Guidelines:

- Group related information together.
- Clearly distinguish mandatory and optional fields.
- Present information in a logical business sequence.
- Minimize unnecessary user input.

Forms should guide users naturally through the business process.

---

# Buttons

Buttons represent business actions.

Typical examples include:

- Save Draft
- Submit
- Approve
- Reject
- Recall
- Revise
- Cancel

Guidelines:

- Each page should have only one primary action.
- Secondary actions should remain visually less prominent.
- Button labels should describe the business action rather than the technical operation.

---

# Status Indicators

Purchase Requisition status should always be visible.

Recommended semantic mapping:

| Status | Semantic Meaning |
|--------|------------------|
| Draft | Neutral |
| Submitted | Information |
| Approved | Success |
| Rejected | Error |

Users should understand the current business state without reading additional details.

---

# Dialogs

Dialogs should be used sparingly.

Appropriate scenarios include:

- Confirming irreversible actions.
- Displaying critical warnings.
- Requesting small amounts of additional information.

Dialogs should not replace full business pages.

---

# Messages

Messages communicate the result of user actions.

Message priorities should be:

- Success
- Information
- Warning
- Error

Messages should:

- Clearly explain the outcome.
- Describe the problem when applicable.
- Suggest corrective action where appropriate.

Technical messages should never be exposed directly to business users.

---

# Icons

Icons improve visual recognition but should not replace descriptive text.

Guidelines:

- Use standard SAP Fiori icons.
- Pair icons with meaningful labels whenever possible.
- Avoid excessive decorative icons.
- Maintain consistent icon usage across the application.

---

## Why We Chose Fiori Elements

SmartProcure uses **SAP Fiori Elements** instead of Freestyle SAPUI5.

### Reasons

- Faster development
- Less UI code to maintain
- Standard SAP user experience
- Metadata-driven UI generation
- Native integration with RAP and OData V4

### When to choose Freestyle UI5

Freestyle SAPUI5 should only be used when:

- Complex user interactions are required.
- Standard Fiori Elements templates cannot satisfy business requirements.
- Highly customized UI behavior is needed.

For SmartProcure, Fiori Elements provides the best balance between development speed and enterprise standards.

---

# SmartProcure UI Standards Summary

| UI Element | Standard |
|------------|----------|
| Tables | Display business object collections. |
| Forms | Capture and display business information. |
| Buttons | Execute business actions. |
| Status Indicators | Show Purchase Requisition lifecycle state. |
| Dialogs | Confirm important user decisions. |
| Messages | Provide immediate user feedback. |
| Icons | Support recognition, not replace text. |

---

> 💡 **Understanding**

Users should spend their time completing business tasks rather than learning the interface.

Consistent use of UI elements creates familiarity, improves productivity and reduces training effort across the application.

---

# User Experience Guidelines

The SmartProcure application should provide a consistent, responsive and business-focused user experience.

The following guidelines should be applied to every new screen and feature introduced into the application.

---

# Performance

Users should receive immediate feedback for every interaction.

General principles:

- Pages should load quickly.
- Long-running operations should display loading indicators.
- Background processing should not block the user interface unnecessarily.
- Refresh only the information that has changed whenever possible.

The application should always feel responsive.

---

# Empty States

An empty screen should explain why no information is available.

Examples include:

- No Purchase Requisitions found.
- No pending approvals.
- No search results.

Whenever possible, provide guidance on what the user can do next.

Example:

```text
No Purchase Requisitions found.

Create your first Purchase Requisition using the
"Create" button above.
```

---

# Error Handling

Business users should receive clear and actionable error messages.

Guidelines:

- Explain what happened.
- Explain why it happened, when appropriate.
- Suggest how the user can resolve the issue.
- Avoid exposing technical terminology.

Example:

❌ **Poor**

```text
Backend Exception
```

✅ **Better**

```text
Purchase Requisition cannot be submitted because the required fields are incomplete.
```

---

# Loading Experience

Whenever data is being retrieved or processed, the interface should communicate that progress to the user.

Examples include:

- Loading indicators.
- Busy states.
- Progress feedback for long-running operations.

Users should never wonder whether the application is still working.

---

# Accessibility

Accessibility should be considered throughout the application lifecycle.

General guidelines include:

- Meaningful labels for all interactive elements.
- Logical keyboard navigation.
- Consistent focus order.
- Sufficient color contrast.
- Icons that support, rather than replace, descriptive text.

Accessibility should be part of the design process rather than an afterthought.

---

# User Experience Checklist

Before releasing any new screen, verify the following:

- The business purpose of the screen is immediately clear.
- Navigation is intuitive and consistent.
- Primary actions are easy to locate.
- User feedback is provided for every significant action.
- Empty states are meaningful.
- Error messages are understandable.
- The screen follows the SmartProcure page design standards.
- The interface remains consistent with existing screens.

If any item cannot be satisfied, the screen design should be reviewed before implementation.

---

## Fiori Learning Philosophy

When learning SAP Fiori, always understand:

1. Why the application is generated.
2. Which metadata controls the UI.
3. Which RAP artifact is responsible for the behavior.

A Fiori application is the result of metadata, not manually written screens.

---

# Revision History

| Version | Date | Description |
|----------|------|-------------|
| v0.1 | 2026-08-03 | Initial Fiori Notes created for the SmartProcure project. |

---

# Notes

- This document defines the frontend design standards for SmartProcure.
- SAPUI5 implementation details should be documented within the source code where appropriate.
- Business behavior is documented in BusinessFlow.md.
- RAP implementation guidance is documented in RAPNotes.md.
- Solution architecture is documented in Architecture.md.
- UI decisions should remain consistent with the principles defined in this document.

---

