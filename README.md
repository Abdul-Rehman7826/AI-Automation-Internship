# AI Automation Internship — Day 03

Today I learned the fundamentals of APIs, REST, and HTTP by building and testing a lead-management automation. I connected n8n webhooks with Google Sheets and used Postman to test the complete CRUD workflow.

## What I Learned

### APIs and REST APIs

An API (Application Programming Interface) allows different software systems to communicate. A REST API commonly uses HTTP requests, resource-based endpoints, and JSON data to exchange information between a client and a server.

The basic communication flow is:

```text
Client → HTTP request → Server
Client ← HTTP response ← Server
```

### HTTP Methods and CRUD

I learned how common HTTP methods map to CRUD operations:

| HTTP method | CRUD operation | Purpose |
| --- | --- | --- |
| `POST` | Create | Add a new resource |
| `GET` | Read | Retrieve an existing resource |
| `PUT` | Update | Modify an existing resource |
| `DELETE` | Delete | Remove an existing resource |

### HTTP Status Codes

I also studied the status codes returned by servers to describe the result of a request:

| Status code | Meaning |
| --- | --- |
| `200 OK` | The request completed successfully |
| `201 Created` | A new resource was created |
| `400 Bad Request` | The request was invalid or malformed |
| `401 Unauthorized` | Authentication is required or invalid |
| `404 Not Found` | The requested resource was not found |
| `500 Internal Server Error` | An unexpected server error occurred |

### JSON Data

I used JSON to send lead information between Postman and n8n. The workflow handles fields such as `name`, `email`, `phone`, `company`, and `interest`, while Google Sheets also records the creation date.

## Lead-Management Automation

I created an active n8n workflow with four webhook-based operations. Each webhook receives a request, performs the corresponding Google Sheets action, and returns a response.

| Operation | HTTP method | Relative endpoint | Google Sheets action |
| --- | --- | --- | --- |
| Create lead | `POST` | `/create` | Append a row |
| Get lead | `GET` | `/getLead` | Read matching row(s) |
| Update lead | `PUT` | `/update` | Find and update a row |
| Delete lead | `DELETE` | `/delete` | Find and delete a row |

The complete workflow uses this flow:

```text
Postman → n8n webhook → Google Sheets operation → Webhook response
```

I configured a Postman environment with a reusable `baseURL` variable and created separate requests for all four operations. In the demonstrated collection, the GET request includes JSON request data; this documents the tested workflow and is not intended as a general REST recommendation.

## Visual Evidence

### Complete n8n CRUD Workflow

![Complete n8n lead-management CRUD workflow](Day-03/n8n/Workflow%20Screenshots/Screenshot%202026-08-08%20043419.png)

### Google Sheets Lead Structure

The sheet stores the lead name, email, phone, company, interest, and creation date.

![Google Sheets columns used for lead storage](Day-03/Google%20Sheets/Sheet%20Screenshots/Google%20Sheet.png)

### Postman Create Lead Request

![Postman request for creating a lead](Day-03/Postman/Screenshots/Create%20Lead%20Req.png)

### Git and GitHub Practice

I practiced cloning a GitHub repository and explored a collection of reusable n8n workflow templates.

![Cloning an n8n workflow-template repository with Git](Day-03/GitHub/Screenshots/Screenshot%202026-08-08%20010824.png)

## Day 03 Artifacts

- [n8n lead-management workflow](Day-03/n8n/Lead%20Managment.json)
- [Postman collection](Day-03/Postman/MATalogics%20Internship%20Collection.postman_collection.json)
- [Postman environment](Day-03/Postman/MATalogics%20Internship.postman_environment.json)
- [API, REST, and HTTP study notes](Day-03/Postman/API_REST_HTTP_Study_Notes.docx)
- [Google Sheet reference](Day-03/Google%20Sheets/Google%20Sheet%20link.txt)
- [Postman screenshots](Day-03/Postman/Screenshots/)
- [n8n workflow screenshots](Day-03/n8n/Workflow%20Screenshots/)
- [GitHub learning artifacts](Day-03/GitHub/)

> **Note:** `Day-03 Report.docx` is currently empty, so it is not included as a completed deliverable.

## Key Takeaway

Today’s work helped me understand how a client sends HTTP requests, how an automation workflow processes those requests, how data is stored in Google Sheets, and how HTTP responses communicate the outcome back to the client.
