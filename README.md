# Travello - Collaborative Travel and Event Planning Platform

Travello is a robust, full-stack web application built on ASP.NET Core MVC and MongoDB designed to facilitate collaborative travel planning, event creation, attendee management, real-time messaging, and in-trip decision making via interactive polls.

The system connects event organizers with participants, offering features such as detailed itinerary management, expense estimation, Google Maps integration, dynamic notifications, and direct cloud media uploads.

---

## Tech Stack

### Backend & Database
- **Framework:** ASP.NET Core 10.0 MVC
- **Language:** C#
- **Database:** MongoDB Atlas (via official `MongoDB.Driver`)
- **Real-time Communication:** Native WebSockets & ASP.NET Core SignalR infrastructure
- **Authentication & Session:** ASP.NET Core Distributed Memory Session with SHA256 Password Security
- **Cloud Storage:** Cloudinary API (via `CloudinaryDotNet`) for dynamic image hosting

### Frontend
- **Templating Engine:** Razor Views (CSHTML)
- **Client-Side Technologies:** HTML5, CSS3, JavaScript (ES6+), WebSocket API
- **Styling & Assets:** Custom CSS with responsive layouts and scoping

### Cloud & DevOps
- **Containerization:** Docker & Docker Compose
- **Container Orchestration:** Google Kubernetes Engine (`travello-cluster` in `asia-southeast1-a` on `e2-medium` nodes)
- **Ingress & Traffic Management:** NGINX Ingress Controller with canary traffic splitting (`canary-weight`) and isolated `stable-service` / `canary-service` endpoints
- **CI/CD Automation:** GitHub Actions with Workload Identity Federation for automated builds, rolling updates (`travello-app-stable`), and manual canary releases (`travello-app-canary`)
- **DNS & Edge Security:** Cloudflare DNS, proxy routing, and SSL/TLS on `travello.jirayudear.me`

---

## Key Features

### 1. Event & Itinerary Management
- **Comprehensive Event Creation:** Organizers can define event titles, details, categories, custom tags, attendee limits, trip rules, recruit screening questions, and registration open/closing dates.
- **Detailed Itinerary & Route Planning:** Add day-by-day itineraries, specific activity locations, direct Google Maps link validation, precise geographic coordinates, and notes.
- **Expense Breakdown:** Detailed budget tracking with individual place expense lists and aggregate total expense calculations.
- **Packing List Generator:** Dynamic client-side packing list creation stored centrally in MongoDB documents.
- **Event Lifecycle Controls:** Automatic or manual registration closure based on capacity limits or expiration dates. Support for owner-driven event cancellation with participant warning alerts.

### 2. Participant Application & Host Approval Workflow
- **Screening Questions:** Organizers can define mandatory questions for prospective attendees.
- **Approval Pipeline:** Hosts can view pending requests, inspect user responses, and approve or reject participants.
- **Roster Control:** Real-time visibility into approved and pending attendees with system-driven threshold notifications when events reach half or full capacity.

### 3. Real-Time Chat & Communications
- **Dedicated Event Chat Rooms:** Automatically provisions a dedicated chat channel upon event creation.
- **Real-Time Delivery:** Low-latency message broadcasting powered by WebSockets.
- **Media & File Attachments:** Share photos and documents directly within the chat interface.
- **Interactive Media Feed:** Side-panel view of shared event assets and historical messages.

### 4. Interactive In-Chat Polling System
- **Custom Poll Creation:** Single-choice or multiple-choice polls with optional anonymity and configurable deadlines.
- **Live Voting Updates:** Immediate UI synchronization upon vote submission.
- **Event Data Integration:** Poll outcomes can be permanently finalized and stored directly into the official event document as confirmed decision results.

### 5. Notification System
- **Event Alerts:** Automated real-time alerts for host request reviews, participant approval/rejection updates, and event cancellations.
- **Notification Feed:** In-app dropdown with unread status flags, formatted relative timestamps, and direct navigation links.

### 6. User Management & Public Profiles
- **Secure Registration & Login:** Password hashing using SHA256, custom username availability checks, and profile image uploads to Cloudinary.
- **Personal & Public Profiles:** Profile editing with custom user tags, bio, gender, and birth date. Profile views showcase hosted and joined events.

### 7. Search & Discovery
- **Multi-Criteria Filtering:** Search events by location regex, target dates, or category tags.
- **Popular Tags Analytics:** Aggregation pipeline evaluating active tags across all MongoDB event documents.
- **Pagination & Partial Views:** Dynamic data loading for improved frontend performance.

---
## Project Structure

```text
travello/
├── Controllers/
│   ├── ChatController.cs           # Manages chat room listing & metadata
│   ├── ChatMessageController.cs    # Handles message sending, media uploads, and WebSocket triggers
│   ├── CreateEventController.cs    # Validates and creates new event documents
│   ├── EventController.cs          # Event details, editing, attendee approval, joining/leaving
│   ├── HomeController.cs           # Main feed, search filtering, user profile rendering
│   ├── NotificationController.cs   # User notification fetch and read status endpoints
│   ├── PollController.cs           # Poll creation, voting logic, and saving outcomes to events
│   └── UserController.cs           # Authentication (Login/Register/Logout) and profile edits
├── DTOs/
│   └── ChatHistoryResponse.cs      # Data transfer object for structured chat response payloads
├── Hubs/
│   └── ChatHub.cs                  # SignalR Hub definition for real-time group communication
├── Models/
│   ├── ChatMessageModel.cs         # Chat message schema
│   ├── ChatRoomModel.cs            # Chat room metadata schema
│   ├── CreateAccountViewModel.cs   # User registration view model & validation
│   ├── CreateEventInputModel.cs    # Form input model for event creation and itineraries
│   ├── EditProfileViewModel.cs     # Profile edit data binding model
│   ├── Event.cs / EventDocument.cs # Core MongoDB document mappings for events
│   ├── EventParticipant.cs         # Event participation join request schema
│   ├── MongoDbSettings.cs          # Database connection configuration options
│   ├── NotificationDocument.cs     # Notification database record schema
│   ├── PollModel.cs                # In-chat polling schema and option models
│   └── User.cs / UserModel.cs      # Core user document models
├── Services/
│   ├── ChatService.cs              # Database interactions for chat rooms and message history
│   ├── CloudinaryImageUploadService.cs # Cloudinary file upload service
│   ├── EventService.cs             # Business logic for event data, participants, and closure
│   ├── NotificationService.cs      # Notification collection management
│   ├── PollService.cs              # Polling business logic and event document result writing
│   └── WebSocketManage.cs          # Socket connection registry and broadcasting engine
├── Views/                          # Razor View files organized by controller domain
├── wwwroot/                        # Static assets (CSS styles, JS scripts, icons, default images)
├── k8s/                            # Kubernetes Deployments, Services, and NGINX Ingress manifests
├── .github/workflows/              # GitHub Actions CI/CD pipelines for GKE & canary releases
├── Dockerfile                      # Multi-stage container build for ASP.NET Core 10.0
├── Program.cs                      # Application entry point, DI container configurations, middleware
└── appsettings.json                # Primary app settings configuration file
```

---

## Configuration & Environment Variables

The application can read configurations from either environment variables or a `.env` file located at the root of the project.

### Required Environment Variables

| Variable Key | Description | Example |
| :--- | :--- | :--- |
| `MONGODB_CONNECTION_STRING` | MongoDB connection URI | `mongodb+srv://user:pass@cluster.mongodb.net/` |
| `MONGODB_DATABASE_NAME` | Target database name | `TravelloDb` |
| `CLOUDINARY_CLOUD_NAME` | Cloudinary Account Name | `my_cloud_name` |
| `CLOUDINARY_API_KEY` | Cloudinary API Key | `123456789012345` |
| `CLOUDINARY_API_SECRET` | Cloudinary API Secret | `aBcDeFgHiJkLmNoPqRsTuVwXyZ` |

---

## How to Run

### Prerequisites
* **.NET 10.0 SDK** or higher installed on your system.
* **MongoDB Instance** (Local MongoDB instance or MongoDB Atlas cluster).
* **Cloudinary Account** for hosting images and document uploads.

### Step-by-Step Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/travello.git
   cd travello/travello
   ```

2. **Configure Environment Variables:**
   Create a `.env` file in the project directory (`travello/`) with the following content:
   ```env
   MONGODB_CONNECTION_STRING=mongodb+srv://<username>:<password>@<cluster-url>/
   MONGODB_DATABASE_NAME=travello_db
   CLOUDINARY_CLOUD_NAME=your_cloud_name
   CLOUDINARY_API_KEY=your_api_key
   CLOUDINARY_API_SECRET=your_api_secret
   ```

3. **Restore Dependencies:**
   ```bash
   dotnet restore
   ```

4. **Build the Application:**
   ```bash
   dotnet build
   ```

5. **Run the Application:**
   ```bash
   dotnet run
   ```

6. **Access the Application:**
   Open your browser and navigate to:
   ```text
   http://localhost:5000  (or https://localhost:5001)
   ```

---

## Architecture Highlights

* **Custom WebSocket Manager:** The application uses a custom in-memory socket registry (`WebSocketManage`) alongside a dedicated endpoint mapping (`app.Map("/ws", ...)`) to support low-overhead real-time message broadcasting within isolated event rooms.
* **MongoDB Aggregation:** Heavy database computations such as calculating top-trending tags or matching complex search filters are executed directly on the database engine using MongoDB aggregation frameworks and typed Builders.
* **Flexible Cloud Storage:** All media assets (user avatar uploads, event banners, chat attachments) are routed via `CloudinaryImageUploadService`, providing dynamic image URLs and reducing local file storage dependencies.
