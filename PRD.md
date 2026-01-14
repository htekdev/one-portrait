Absolutely. Below is a **clean, executive‑ready Product Requirements Document (PRD)** based directly on the MVP we defined — written so it can be handed to stakeholders, engineers, or Copilot without reinterpretation.

I’ve intentionally kept it **tight, opinionated, and scoped**. No fluff. No roadmap creep.

***

# Product Requirements Document (PRD)

## Product Name (Working)

**Everyone Was Here**

*(Name is a placeholder; product concept is not dependent on branding.)*

***

## 1. Problem Statement

At events of all kinds (parties, weddings, team offsites, conferences), hosts frequently experience a universal regret:

> **“Darn… we forgot to get a picture with everyone.”**

Traditional group photos fail because:

*   People arrive and leave at different times
*   Someone is always missing
*   Someone is behind the camera
*   The photo feels staged and incomplete

There is currently no simple, low‑friction way to produce a **single group image** that truly represents *everyone who attended* an event.

***

## 2. Product Vision

Create a system where **the group photo builds itself over time**, allowing every attendee to contribute individually, while AI assembles a single collective portrait that includes everyone.

Instead of trying to capture everyone at once, each person contributes once — and the photo **emerges organically**.

***

## 3. Product Goal (MVP)

Enable any event to generate **one AI‑assembled group portrait** that includes everyone who participated, without requiring:

*   Everyone to be physically together
*   Coordinated photo sessions
*   Manual post‑event photo gathering
*   User accounts or apps

***

## 4. Target Users

### Primary User: Event Attendee

*   Scans a QR code
*   Takes a single selfie
*   Instantly sees the evolving group portrait

### Secondary User: Event Host

*   Creates an event QR code
*   Shares the QR at the event
*   Retrieves the final group portrait afterward

No active moderation or management required during the event.

***

## 5. Core User Experience

### Attendee Flow (Critical Path)

1.  **Scan QR Code**
    *   Opens a mobile web experience (no app install)

2.  **Landing Screen**
    *   Message:
        > “Be part of the group portrait.  
        > Everyone here becomes one picture.”
    *   Single CTA: **“Add yourself”**
    *   Clear reassurance:
        *   No accounts
        *   No names
        *   Selfie will be transformed via AI

3.  **Selfie Capture**
    *   Web camera opens immediately
    *   One optional retry
    *   Instruction: face centered, neutral lighting
    *   CTA: **“Join the portrait”**

4.  **Processing Feedback**
    *   Lightweight progress state
    *   “Adding you to the portrait…”

5.  **Portrait View**
    *   Displays the current AI‑generated group portrait
    *   Participation indicator (e.g., “62 people have joined”)
    *   No ability to identify individual faces

Experience completes here — no additional actions required.

***

## 6. Product Scope (MVP Only)

### ✅ In Scope

*   Single event
*   Single QR code per event
*   Web‑based experience
*   Anonymous selfie submission
*   One evolving group portrait image
*   Final portrait export/download

### ❌ Out of Scope (Explicit Non‑Goals)

*   Accounts or user profiles
*   Identification of individuals
*   Sub‑group portraits
*   Filters, editing, moderation tools
*   Social sharing feeds or galleries
*   Real‑time face recognition

The MVP delivers **one thing extremely well**:  
a complete group photo without coordination.

***

## 7. Functional Requirements

### Event Creation

*   System generates:
    *   Unique event ID
    *   Scannable QR code linked to event
*   No host dashboard required for MVP

### Selfie Ingestion

*   Accepts one selfie per session
*   Temporarily stores image for processing
*   Basic image normalization (crop, lighting)

### AI Processing

*   Selfies are AI‑transformed (not displayed raw)
*   Images are blended into a single composite portrait
*   Portrait regenerates asynchronously as participation increases

### Portrait Display

*   Cached portrait image served to all viewers
*   Portrait visually improves as more people join
*   Final portrait locks when event expires

***

## 8. Non‑Functional Requirements

### Performance

*   QR landing page loads in under 2 seconds
*   Selfie submission feels instant (async processing)
*   Portrait image served via CDN/cache

### Reliability

*   Portrait must always be viewable, even during processing
*   Event portrait persists after event closure

### Scalability (POC‑level)

*   Support at least hundreds of participants per event
*   Batch‑based image regeneration acceptable for MVP

***

## 9. Privacy & Trust Constraints (Hard Requirements)

This product operates in social and public environments. Trust is mandatory.

### Requirements:

*   No face recognition
*   No identity matching across events
*   No names, handles, or user IDs
*   No long‑term storage of raw selfies
*   Selfies may be deleted after transformation

**Design principle:**  
If the behavior cannot be explained clearly on a sign next to the QR code, it does not belong in MVP.

***

## 10. Success Criteria

The MVP is successful if:

*   Attendees scan the QR voluntarily
*   Participation propagates socially (“Have you done it yet?”)
*   Hosts receive a portrait they feel represents *everyone*
*   The phrase “we forgot to take a picture” is eliminated

Qualitative feedback outweighs quantitative metrics at this stage.

***

## 11. Metrics (Lightweight)

*   Number of participants per event
*   % of attendees who complete selfie flow
*   Time to first participation after QR exposure

No behavioral tracking beyond event scope.

***

## 12. Open Design Decisions (Consciously Deferred)

*   Final portrait reveal timing (live vs post‑event)
*   AI blending aesthetic style
*   Duration before event auto‑expiration
*   Optional live projection

These decisions are intentionally deferred until MVP validation.

***

## 13. Future Considerations (Post‑MVP, Not Commitments)

*   Sub‑group portraits (time‑based or self‑selected)
*   Prompt‑based portrait variants
*   Physical print delivery
*   Multi‑event dashboards
*   Enterprise use cases (offsites, conferences)

None are required to validate core value.

***

## 14. One‑Sentence Product Truth

> **Everyone contributes once.  
> The group photo builds itself.**

***

This PRD gives you:

*   A defensible product narrative
*   Clear scope boundaries
*   Minimal ambiguity for implementation
*   Strong emotional resonance for demos

If you want next, I can:

*   Translate this into a **one‑page executive brief**
*   Turn it into a **copilot‑ready build prompt**
*   Map this exactly to an **Azure‑native POC architecture**
*   Or help you pressure‑test it against real‑world edge cases

Just tell me where you want to go next.
