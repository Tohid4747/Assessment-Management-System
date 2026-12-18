# Assessment Management Application

A full-stack **Assessment Management Application** developed using **SAP Cloud Application Programming Model (CAP)**, Node.js, SAP CDS and SAP Fiori Elements.

The application provides assessment lifecycle management, including assessment creation, agenda management, date validations, dynamic status calculation, obsolete marking and PDF attachment handling.

This project focuses on implementing custom backend business logic, exposing OData services, integrating SAP Fiori Elements and exploring cloud-based file storage using Microsoft Azure Blob Storage.

---

## 🚀 Project Overview

The Assessment Management Application demonstrates how SAP CAP can be used to develop enterprise-grade business applications with structured data models, reusable service definitions and custom backend functionality.

The application supports:

- Assessment creation and management.
- Agenda and assessment date management.
- Custom validations and business rules.
- Automatic assessment status calculation.
- Mark As Obsolete functionality.
- Draft-enabled assessment editing.
- PDF attachment upload and download.
- OData V2 and OData V4 service support.
- Local development using SQLite.
- SAP HANA HDI deployment configuration.
- Exploration of Azure Blob Storage for external file management.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| SAP CAP | Backend application development |
| SAP CDS | Data modelling and service definitions |
| Node.js | Custom backend business logic |
| SAP Fiori Elements | Metadata-driven application UI |
| OData V4 | Modern service communication |
| OData V2 | Compatibility with OData V2 clients |
| SQLite | Local database development |
| SAP HANA Cloud | Enterprise database target |
| SAP HANA HDI | Database deployment and isolation |
| SAP BTP | Cloud application platform |
| MTA | Multi-target application deployment |
| Azure Blob Storage | Explored external file storage integration |

---

## 📌 Key Features and Implementations

### 1. CDS Data Modelling and Service Exposure

- Designed CDS entities to represent assessment and agenda information.
- Defined service entities for exposing application data.
- Implemented associations and structured data models.
- Exposed assessment, media and output data through CAP services.

### 2. Node.js Service Implementation

Implemented custom business logic using SAP CAP event handlers.

**Event handlers covered:**

- `before()` – Validate or modify incoming request data before the main operation.
- `on()` – Implement custom operation logic.
- `after()` – Enrich or modify results after the main operation.

Also worked with:
- `req.data` for accessing incoming request information.
- `req.error()` for reporting validation errors.
- Custom READ implementations.
- Virtual entities using `@cds.persistence.skip`.

### 3. Assessment Validations

Implemented backend validations to maintain data consistency and enforce business rules.

Validation scenarios include:

- Start date and end date validation.
- Due date validation.
- Logical date relationships.
- Default value assignment.
- Preventing invalid assessment records from being processed.

### 4. Dynamic Assessment Status Calculation

Implemented dynamic assessment status calculation using custom backend logic and virtual elements.

The application calculates assessment statuses based on date-related conditions.

**Assessment statuses:**

| Status | Description |
|---|---|
| In Preparation | Assessment is still in preparation. |
| On Track | Assessment is progressing within the expected timeline. |
| Overdue | Assessment has passed its applicable due date. |

Also implemented `overallStatusCriticality` to provide status-related criticality information for UI presentation.

### 5. Mark As Obsolete Action

Implemented a custom `MarkAsObsolete` action to manage assessment lifecycle changes.

Functionality includes:

- Triggering the action from the application UI.
- Passing assessment-related information to the backend.
- Capturing the reason for marking an assessment obsolete.
- Processing the request through custom Node.js logic.
- Updating the corresponding assessment status.

This implementation demonstrates the integration of CDS actions, backend event handlers and application functionality.

### 6. SAP Fiori Elements Integration

Worked with SAP Fiori Elements annotations to structure the application UI.

Annotations and configurations covered:

- `@UI.LineItem`
- `@UI.FieldGroup`
- `@UI.Facets`
- Object Page configuration.
- Field presentation and grouping.
- Metadata-driven UI development.

### 7. Draft Handling

Enabled SAP CAP draft functionality for assessment editing.

Worked with the `@odata.draft.enabled` annotation to support draft-based entity management.

This allows users to work with draft instances before activating changes.

### 8. Media Entities – PDF Upload and Download

Implemented media entity functionality for managing PDF attachments.

**Upload functionality:**
- Defined media-related entities in CDS.
- Tested PDF uploads through HTTP POST requests.
- Worked with binary file content.
- Used HTTP headers such as `Content-Type` and `Slug`.
- Tested file upload using `curl --data-binary`.

**Download functionality:**
- Retrieved uploaded media content.
- Used the OData `$value` endpoint.
- Verified binary PDF retrieval.

Example endpoint:

```http
GET /odata/v4/my-controller/MediaFile(<ID>)/$value
```

Also explored OData V2 media handling and compatibility endpoints.

### 9. OData V2 and OData V4

Worked with both OData protocols.

- Exposed CAP services using OData V4.
- Explored OData V2 compatibility through the SAP CDS V2 adapter.
- Tested HTTP GET, POST and PUT requests.
- Worked with media-specific request conventions.
- Investigated OData resource paths and request handling.

### 10. Azure Blob Storage – Exploration

Explored the architecture and integration approach for connecting SAP CAP applications with Microsoft Azure Blob Storage.

**Concepts covered:**

- Azure Storage Accounts.
- Blob Containers and Blobs.
- Azure Portal and Azure Storage Explorer.
- Azure Blob Storage SDK for JavaScript.
- `@azure/storage-blob` package.
- Shared Access Signatures (SAS).
- External file storage architecture.
- Attachment metadata management.

**Proposed architecture:**

- SAP CAP handles backend business logic and REST APIs.
- Azure Blob Storage stores actual file content.
- The application database maintains attachment metadata and blob references.

This exploration provided an understanding of separating application metadata from binary file storage in cloud-based applications.

---

## 🏗️ Application Architecture

The application follows a layered SAP CAP architecture.

```text
Assessment Management Application
│
├── app/
│   └── Fiori Elements UI
│
├── db/
│   └── CDS Data Models
│
├── srv/
│   ├── Service Definitions
│   └── Node.js Service Implementations
│
├── package.json
│
└── mta.yaml
```

**Architecture responsibilities:**

| Layer | Responsibility |
|---|---|
| Presentation | SAP Fiori Elements UI |
| Service | CDS service definitions and OData exposure |
| Application | Node.js controllers and business logic |
| Database | CDS data models and persistence |
| Deployment | MTA configuration and SAP BTP deployment support |

---

## ⚙️ Local Development Setup

### Prerequisites

Make sure the following tools are installed:

- Node.js
- npm
- SAP CAP Development Kit (`@sap/cds-dk`)
- Visual Studio Code or SAP Business Application Studio

### 1. Clone the Repository

```bash
git clone <YOUR_REPOSITORY_URL>
```

### 2. Navigate to the Project

```bash
cd <PROJECT_FOLDER>
```

### 3. Install Dependencies

```bash
npm install
```

### 4. Start the CAP Application

```bash
cds watch
```

The application will start locally, typically on:

```text
http://localhost:4004
```

### 5. Access the OData Service

Use the service endpoints defined in the project's CDS service definitions.

For example:

```text
http://localhost:4004/odata/v4/
```

The exact service path depends on the configured service name.

**Note:** SQLite is used for local development. SAP HANA deployment requires the appropriate HANA configuration, credentials, HDI resources and deployment setup.

---

## 🗄️ Database and Deployment

The application is configured to support different persistence environments.

**Local Development**
- SQLite database.
- Local CAP runtime.
- Local OData service testing.

**SAP BTP Deployment Preparation**
- SAP HANA Cloud.
- SAP HANA HDI containers.
- MTA descriptor configuration.
- Database deployment module configuration.

The project demonstrates the transition from local CAP development towards SAP BTP deployment architecture.

---

## 📚 Key Learning Outcomes

Through this project, I gained practical experience with:

- SAP CAP application development.
- CDS data modelling and service exposure.
- Node.js backend implementation.
- CAP Before, On and After event handlers.
- Custom actions and business validations.
- Virtual elements and calculated fields.
- SAP Fiori Elements annotations.
- Draft-enabled applications.
- OData V2 and OData V4.
- Media entities and binary file handling.
- PDF upload and download operations.
- SQLite local development.
- SAP HANA HDI and MTA deployment concepts.
- Azure Blob Storage architecture and integration concepts.

---

## 🔮 Future Enhancements

Potential improvements for the application include:

- Complete Azure Blob Storage integration for attachment management.
- Implement secure file access using SAS.
- Add advanced role-based access control.
- Improve assessment reporting and analytics.
- Expand the Fiori Elements user interface.
- Complete and validate deployment on SAP BTP with SAP HANA Cloud.

---

## 👨‍💻 Author

**Tohid Mulla**

Final-Year B.Tech Computer Science Engineering Student

Interested in SAP BTP Development, SAP CAP, Node.js and Cloud Application Development.

- LinkedIn: https://linkedin.com/in/tohidmulla
- GitHub: https://github.com/Tohid4747

---

⭐ If you find this project useful, feel free to explore the repository!
