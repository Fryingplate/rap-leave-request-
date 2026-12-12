# SAP ABAP RAP: Employee Leave Request Application (Managed + Draft)

          +---------------------------------------------------+

          |              SAP FIORI ELEMENTS UI                |
          |            (List Report & Object Page)            |
          +-------------------------+-------------------------+
                                    ▲
                                    │  OData V4 Protocol
                                    │
+-----------------------------------+-----------------------------------+

| LAYER 3: BUSINESS SERVICE PROVISIONING                                |
|   • Service Binding:     ZUI_LEAVE_REQ_99_O4                          |
|   • Service Definition:  ZUI_LEAVE_REQ_99                             |
+-----------------------------------+-----------------------------------+
                                    ▲
                                    │
+-----------------------------------+-----------------------------------+

| LAYER 2: DATA MODELING & BEHAVIOR (THE CORE BO)                       |
|   • Projection Layer:    ZC_LEAVE_REQ_99  (CDS + BDEF)                |
|   • Interface Layer:     ZI_LEAVE_REQ_99  (CDS + BDEF)                |
|   • Behavior Pool:       ZBP_I_LEAVE_REQ_99 (ABAP/EML)                |
+-----------------------------------+-----------------------------------+
                                    ▲
                                    │  Managed Runtime (Auto SQL & Locking)
                                    │
+-----------------------------------+-----------------------------------+

| LAYER 1: PERSISTENCE (SAP HANA DATABASE)                              |
|   • Active Table:        ZLEAVE_REQ_99                                |
|   • Draft Table:         ZLEAVE_REQ_99_D                              |
+-----------------------------------------------------------------------+

*HOW TO USE IT*
You will be needing a practice system or sandbox of abap cloud

## How to Set Up & Run in an ABAP System

1. **Create a Local Package:** Create a package (e.g., `$ZLEAVE_99` or `$TMP`) in **VS Code (ABAP Development Tools)** or **Eclipse ADT**.
2. **Create & Activate Objects in Order:**
   1. Database Tables: `ZLEAVE_REQ_99` and `ZLEAVE_REQ_99_D`
   2. CDS Views: `ZI_LEAVE_REQ_99` (Interface) and `ZC_LEAVE_REQ_99` (Projection)
   3. Behavior & Implementation: `ZI_LEAVE_REQ_99` (BDEF), `ZBP_I_LEAVE_REQ_99` (Class + Local Implementations), and `ZC_LEAVE_REQ_99` (Projection BDEF)
   4. Service Exposure: `ZUI_LEAVE_REQ_99` (Service Definition)
3. **Create & Publish Service Binding:**
   * Create `ZUI_LEAVE_REQ_99_O4` with Binding Type **OData V4 - UI** referencing `ZUI_LEAVE_REQ_99`.
   * Activate and click **Publish**.
4. **Launch Fiori Preview:**
   * Select the `LeaveRequest` entity set and click **Preview** to open the Fiori Elements application in your browser.


## Tech Stack
* **Backend:** SAP S/4HANA / ABAP Cloud (ABAP 7.56+ / ABAP RESTful Application Programming Model)
* **Data Modeling:** ABAP Core Data Services (CDS)
* **Protocol:** OData V4
* **Frontend:** SAP Fiori Elements (List Report & Object Page)
* **IDE:** Visual Studio Code with ABAP Development Tools (ADT)

