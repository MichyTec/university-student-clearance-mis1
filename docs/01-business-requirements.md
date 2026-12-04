# Business Requirements Document (BRD): Student Clearance Portal

## 1. Stakeholder Matrix

| Stakeholder | Role in System | Primary Goal |
| :--- | :--- | :--- |
| **Final-Year Student** | End User | Submit clearance request, resolve holds, and download final clearance certificate. |
| **Departmental Officer** *(Library, Finance, Hall, HOD)* | Approver | Verify student records (books, fees, lab equipment) and approve or flag holds. |
| **Academic Registry / Admin** | System Owner | Monitor overall clearance completion rates and issue final graduation/NSS clearance. |

## 2. As-Is vs. To-Be Process Improvement
* **As-Is (Current State):** Student collects a physical form -> queues at 4–6 separate campus offices -> officers manually check ledgers -> form risks getting lost -> Registry manually compiles final list.
* **To-Be (Future State):** Student logs in with Student ID -> system triggers parallel requests to all departments -> officers review flagged items online -> once all statuses = `Approved`, system auto-generates a QR-verified Clearance Certificate.

## 3. Functional Requirements (Agile User Stories)

### Epic 1: Student Clearance Initiation & Tracking
* **US-01:** *As a final-year student*, I want to initiate my clearance online with one click so that I do not have to visit multiple offices physically.
  * **Acceptance Criteria:** System validates student matriculation number and creates pending approval records for all required departments simultaneously.
* **US-02:** *As a student*, I want to view a real-time status dashboard (Pending, Hold, Approved) with clear reasons for any hold so that I know how to resolve issues immediately.

### Epic 2: Departmental Review & Hold Management
* **US-03:** *As a Finance or Library officer*, I want to filter pending clearance requests by faculty or student ID so that I can process batch approvals quickly.
* **US-04:** *As a departmental officer*, I want to place a "Hold" with a specific comment (e.g., *"Unreturned library book: Intro to MIS"*) so that the student receives an automated email/SMS alert.

### Epic 3: Final Verification & Reporting
* **US-05:** *As an Academic Registry administrator*, I want to view a summary report of cleared vs. pending students by department so that I can identify administrative bottlenecks before NSS posting deadlines.

## 4. Non-Functional Requirements
* **Security:** Role-Based Access Control (RBAC) ensuring officers can only approve requests for their assigned department.
* **Auditability:** Every approval or hold action must log `officer_id`, `timestamp`, and `remarks`.
* **Usability:** Mobile-responsive interface accessible on low-bandwidth campus networks.
