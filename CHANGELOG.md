# Changelog

All notable changes to the SmartProcure project will be documented in this file.

The format is inspired by Keep a Changelog.

## [v0.3] - Behavior Definition Completed

### Added

- Created Managed RAP Behavior Definition for Purchase Requisition Header
- Created Managed RAP Behavior Definition for Purchase Requisition Item
- Configured Header-Item Composition Behavior
- Implemented Managed UUID Numbering
- Configured Entity-Level ETags
- Configured Lock Master and Lock Dependency
- Configured Authorization Master and Authorization Dependency
- Generated RAP Behavior Pool
- Finalized Business Object Behavior Design

---

## [v0.2] - Data Model Completed - 2026-08-04

### Added

- Created Root Persistence Table (`ZSP_PR_HDR`)
- Created Child Persistence Table (`ZSP_PR_ITEM`)
- Created Root Interface CDS View Entity (`ZI_SP_PR_HDR`)
- Created Child Interface CDS View Entity (`ZI_SP_PR_ITEM`)
- Implemented Composition between Purchase Requisition and Items
- Implemented Association to Parent
- Added enterprise search annotations to CDS View Entities
- Added currency and quantity semantic annotations
- Finalized project-wide naming conventions for persistence, CDS, RAP, and services

---

## [v0.1] - Project Foundation - 2026-08-03

### Added

- Established SmartProcure project vision and objectives
- Created initial Git repository structure
- Designed project folder hierarchy
- Created comprehensive project documentation
- Defined Business Requirements
- Defined Business Object Design
- Documented Solution Architecture
- Documented RAP learning notes
- Documented Fiori design standards
- Defined Git workflow and repository standards
- Created Product Roadmap
- Enhanced project README with architecture, roadmap, and milestone tracking
- Established project naming conventions
- Tagged initial project foundation as `v0.1`