## Live Demo:
https://dainty-snickerdoodle-854c02.netlify.app/

## Demo Video:
https://drive.google.com/file/d/15TBJBljyozVo_AzLUdTZ2ynMlKlmSWV1/view?usp=drive_link

# Insurance Claim Management System

A Flutter application for managing hospital insurance claims.

## Overview
This app allows users to create and manage patient insurance claims.  
It supports bill entry, advance payments, settlement amounts, automatic pending calculation, and claim status tracking.

## Features
- Create a patient claim
- Manage:
  - Bills
  - Advances
  - Settlements
  - Pending amount (auto-calculated)
- Claim status workflow:
  - Draft
  - Approved
  - Partially Settled
- Dashboard view of all claims

## Automatic Calculation
Pending Amount is calculated as:

Pending = Total Bill − Advance − Settlement

## Tech Stack
- Flutter
- Dart

## How to Run the Project
1. Clone the repository
2. Run the following commands:

```bash
flutter pub get
flutter run

