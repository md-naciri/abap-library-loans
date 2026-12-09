# Library Loans – SAP ABAP Cloud & RAP

A small but complete **library management app** built with **SAP ABAP Cloud** and the **ABAP RESTful Application Programming Model (RAP)**.
It manages books and loans, enforces business rules (availability, dates, ISBN), calculates overdue fines, and exposes three **SAP Fiori Elements** apps through **OData V4**.

> Built as a hands-on project after completing the SAP Learning course *"Learning Basic ABAP Programming"*, to apply every concept end to end.

---

## Features

**Books app**
- Create, edit and delete books (draft-enabled)
- Mandatory fields and ISBN validation (exactly 13 digits)
- **Available copies** column, calculated live from open loans

**Loans app**
- Create a loan by picking a book from a searchable **value help**
- Default values on creation: loan date = today, due date = +14 days, status = `OPEN`
- Status switches to `RETURNED` as soon as a return date is entered (with UI side effects)
- Validations: due/return dates must be consistent, and a book can only be lent if a copy is available
- **Days late**, **fine** and **OVERDUE** status calculated on the fly (virtual elements)

**Activity app** (read-only)
- One chronological log of all borrowings and returns, built with a CDS `UNION`

---

## Architecture

```mermaid
flowchart TB
    UI["Fiori Elements apps<br/>(Books · Loans · Activity)"]
    SB["Service Bindings – OData V4 UI"]
    SD["Service Definitions"]
    C["Projection layer (C)<br/>CDS projections · projection behavior · metadata extensions"]
    R["Business object layer (R)<br/>CDS root views · behavior definitions · behavior implementation classes"]
    DB[("Database tables<br/>+ draft tables")]
    UI --> SB --> SD --> C --> R --> DB
    I["Reusable views (I)<br/>value help · open loans · availability"] --> R
    V["Virtual element class<br/>+ fine calculator"] --> C
```

Each business object (**Book**, **Loan**) follows the standard RAP layering:

| Layer | Book | Loan |
|---|---|---|
| Database table | `ZLIB_BOOK_5459` | `ZLIB_LOAN_5459` |
| Draft table | `ZLIB_BOOK_5459_D` | `ZLIB_LOAN_5459_D` |
| Root CDS view (R) | `ZR_LIB_BOOK_5459` | `ZR_LIB_LOAN_5459` |
| Behavior definition + implementation | `ZR_LIB_BOOK_5459` / `ZBP_R_LIB_BOOK_5459` | `ZR_LIB_LOAN_5459` / `ZBP_R_LIB_LOAN_5459` |
| Projection view + behavior (C) | `ZC_LIB_BOOK_5459` | `ZC_LIB_LOAN_5459` |
| Metadata extension (UI) | `ZC_LIB_BOOK_5459` | `ZC_LIB_LOAN_5459` |
| Service definition / binding | `ZUI_LIB_BOOK_5459_O4` | `ZUI_LIB_LOAN_5459_O4` |

Supporting objects:

| Object | Purpose |
|---|---|
| `ZI_LIB_BOOK_VH_5459` | Value help for books (with fuzzy search) |
| `ZI_LIB_OPEN_LOANS_5459` | Open loans per book (`COUNT` / `GROUP BY`) |
| `ZI_LIB_BOOK_AVAIL_5459` | Available copies per book (`LEFT OUTER JOIN`, `COALESCE`) |
| `ZC_LIB_ACTIVITY_5459` + `ZUI_LIB_ACTIVITY_5459` | Read-only activity log (`UNION ALL`) |
| `ZCL_LIB_FINE_CALC_5459` | Overdue days and fine calculation (OOP) |
| `ZCX_LIB_LOAN_5459` | Custom exception class |
| `ZCL_LIB_LOAN_VIRT_5459` | Virtual elements: days late, fine, current status |
| `ZLIB_5459` (message class) | Error messages used by validations |
| `ZCL_LIB_DATA_GEN_5459` | Resets and fills demo data |
| `ZCL_LIB_REPORT_5459` | Console reports (sorted/hashed tables, SQL `UNION`) |
| `ZCL_LIB_FINE_TEST_5459` | Console test of the fine calculator (SQL join, exceptions) |
| `ZCL_LIB_EML_TEST_5459` | Creates a loan with EML to show that rules also apply outside the UI |

> The `_5459` suffix comes from the shared SAP training system, where every object name must be unique per user.

---

## Concepts demonstrated

**ABAP language**
- Structures, internal tables (standard, sorted, hashed), `LOOP`, `MODIFY`, table expressions
- Constructor expressions: `VALUE #( )`, `CORRESPONDING`, `NEW`
- String templates, `TRY / CATCH`, custom exception classes

**Object-oriented ABAP**
- Global classes with instance and static attributes, constants, `READ-ONLY`
- `constructor` and `class_constructor`, `IMPORTING` / `RETURNING` / `RAISING`
- Encapsulation with private attributes

**Database & CDS**
- ABAP SQL: `SELECT SINGLE`, `INNER JOIN`, `COUNT`, `GROUP BY`, `UNION ALL`
- CDS view entities, associations, path expressions, `LEFT OUTER JOIN`, `COALESCE`, `CAST`

**RAP**
- Managed business objects with draft and UUID managed numbering
- Determinations (`on modify`), validations (`on save`) with `failed` / `reported` and a message class
- Field control (`readonly`, `mandatory`), side effects
- EML: `READ ENTITIES`, `MODIFY ENTITIES`, `COMMIT ENTITIES`
- Virtual elements, value helps, text associations
- UI annotations: `@UI.lineItem`, `@UI.identification`, `@UI.selectionField`, `@UI.headerInfo`, `@UI.facet`, `@UI.hidden`
- Service definitions and OData V4 UI service bindings

---

## How to run it

1. Get an ABAP Cloud system (for example the **SAP BTP ABAP environment trial**) and connect **Eclipse + ABAP Development Tools**.
2. Install the **abapGit plugin** for ADT and clone this repository into a new package.
3. Activate all objects (`Ctrl + Shift + F3`).
4. Run `ZCL_LIB_DATA_GEN_5459` (`F9`) to create demo books and loans.
5. Open the service bindings of the three apps, click **Publish**, then **Preview**.

---

## Screenshots

**Books app** – available copies calculated live from open loans

![Books app](docs/screenshots/books.png)

**Loans app** – overdue status, days late and fine calculated on the fly

![Loans app](docs/screenshots/loans.png)

**Value help** – pick a book with search instead of typing an ID

![Value help](docs/screenshots/value-help.png)

**Validation** – a book cannot be lent when no copy is available

![Validation](docs/screenshots/validation.png)

**Activity app** – read-only log of borrowings and returns (CDS UNION)

![Activity app](docs/screenshots/activity.png)

---

## 👤 Author

**Mohammed Naciri** – [GitHub](https://github.com/md-naciri)
