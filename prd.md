# PRD: FairShift Copilot

## Product Summary

**Product:** FairShift Copilot
**Format:** Mobile-first prototype
**Primary user:** Jackie, a full-time hotel housekeeper / room attendant
**Workflow:** Fair shift assignment + live shift replanning for housekeeping work
**Prototype scope:** Dummy data only. No backend required. Interactive front-end experience that demonstrates the core workflow end-to-end.

## Product Thesis

AI should benefit both the business and employees by creating fairer, more sustainable shifts — balancing room difficulty, physical load, route efficiency, and urgent requests in real time.

The goal is not to make housekeepers work faster. The goal is to make each shift more fair, predictable, and manageable, while helping the hotel reduce room-readiness delays, improve guest experience, and retain frontline staff.

---

## Guiding Design Principles

### 1. Built for Low-Tech Users

Housekeepers are not power users. Many are not digital natives. The app must be immediately understandable with zero training.

**Rules:**
- **Big tap targets.** Every interactive element must be large enough to tap with one hand, even while wearing gloves or rushing between rooms.
- **Minimal clutter.** Each screen shows only what Jackie needs right now. Remove anything that doesn't help her make an immediate decision or take an immediate action.
- **Recommendation first, explanation follows.** The AI's suggested action must be the most prominent element on screen — bold, clear, unmissable. Supporting details (route impact, workload math, supply logistics) are available but secondary, shown below or on tap.
- **Front and center communication.** New messages from the front desk and AI recommendations must dominate the screen when they appear. They are not sidebar items or notification badges — they are the main event.
- **Reduce visual noise.** Stats, labels, and secondary info should be visually quiet. Use size, weight, and contrast to create a clear hierarchy: action → context → detail.

---

# 1. Problem Statement and Hypothesis

## Problem Statement

Hotel housekeepers are the backbone of the guest experience, but their work is physically demanding, frequently interrupted, and often planned using static room lists, handwritten notes, radio calls, or fragmented systems.

A housekeeper may be assigned “14 rooms,” but not all rooms are equal. A checkout room, stayover, suite, public area task, VIP early-arrival room, and room with a guest request all carry different levels of effort, urgency, walking distance, and physical load.

Today, many shift plans treat room count as the main unit of work. This creates hidden unfairness:

* One housekeeper may get fewer rooms but much harder work.
* Another may absorb more urgent requests during the day.
* A route may look efficient on paper but cause unnecessary walking or supply-room trips.
* End-of-day learnings often do not feed into tomorrow’s assignments.
* Managers may not see overload until someone is already behind, exhausted, or frustrated.

This creates pain for both employees and the business:

* Employees experience physical strain, stress, and burnout.
* Hotels experience slower room readiness, more escalations, inconsistent service quality, and higher churn.

## Hypothesis

If we give housekeepers a mobile-first AI teammate that turns room assignments, guest requests, cart inventory, and shift updates into a fair and adaptive shift plan, then housekeepers will feel less overloaded and more supported, while hotels will improve room readiness, reduce operational escalations, and create a more sustainable workforce.

## Core Product Hypotheses

### H1: Fairer workload planning will reduce perceived shift overload

If the product balances workload by room difficulty, physical load, route distance, and prior-day strain instead of only room count, then housekeepers will perceive their shifts as more fair and manageable.

### H2: Real-time replanning will reduce chaos during the shift

If the product converts new guest or manager messages into recommended actions, route changes, and supply checks, then housekeepers will spend less mental energy deciding what to do next.

### H3: Better shift visibility will improve business outcomes

If the hotel can identify room-readiness risks and overload earlier, then managers can prevent delays, rebalance work, and improve guest readiness before issues escalate.

---

# 2. Customer Problem

## Primary User: Jackie, Housekeeper / Room Attendant

Jackie is a full-time housekeeper at a large hotel. Her shift starts early in the morning. She receives a room assignment list, checks shift notes, stocks her cart, and starts moving through the hotel.

Her work is physical and mobile. She is often walking between rooms, pushing a heavy cart, searching for supplies, responding to manager messages, and trying to keep track of changing priorities.

## Jackie’s Jobs To Be Done

### Functional Job

“I need to know what to clean, in what order, what supplies I need, and how to adapt when something changes.”

### Emotional Job

“I want my shift to feel fair and manageable. I do not want to feel like I am being punished with the hardest rooms or blamed for delays caused by changing requests.”

### Social Job

“I want to communicate clearly with my supervisor and teammates without constantly stopping my work or feeling like I am falling behind.”

## Customer Pain Points

### Pain 1: Room count does not equal workload fairness

A housekeeper assigned 12 checkout rooms may have a much harder day than someone assigned 14 light stayovers. Current planning often misses room difficulty, room type, distance, special requests, and prior-day load.

### Pain 2: Urgent requests disrupt the route

During the shift, Jackie may receive new requests from the front desk, manager, or guest services. Each request forces her to mentally recalculate whether she should do it now, later, ask for help, or change her route.

### Pain 3: Cart inventory is disconnected from live requests

Jackie stocks her cart before starting, but new requests may require supplies she does not have. This leads to extra walking, supply-room trips, delays, and frustration.

### Pain 4: Messaging creates more work unless it turns into action

Messages alone do not solve the problem. A manager text such as “Can you handle room 816 ASAP?” still requires Jackie to understand priority, supplies, route impact, and whether it will delay other rooms.

### Pain 5: End-of-day learning is lost

If a room took longer because of a party cleanup, missing towels, or a broken fixture, that information often does not improve tomorrow’s assignment plan.

## Business Problem

For hotel operators, unfair or chaotic housekeeping workflows lead to:

* Room readiness delays
* Increased front desk escalations
* More guest dissatisfaction during check-in
* Lower service consistency
* Higher supervisor coordination burden
* Higher housekeeper burnout and churn

---

# 3. Key User Scenario

## Scenario Title: Jackie’s Fair and Adaptive Morning Shift

## Context

It is 8:10 AM at a 220-room hotel. Jackie is assigned to Floor 8. Check-in begins at 3 PM, but several early arrivals and guest requests are already creating pressure.

Jackie starts the day with a mobile route plan generated from dummy operational data:

* Room assignments
* Room type: checkout, stayover, suite, public area
* Estimated workload points
* Required supplies
* Distance from supply closet
* Guest notes
* Priority level
* Previous shift notes
* Manager messages

## Starting Assignment

Jackie’s original route:

1. Room 812 — Stayover refresh
2. Room 814 — Checkout clean
3. Room 818 — Extra towels request
4. Room 821 — VIP early-arrival room
5. Public area touch-up near elevator bank

The system shows:

* Jackie has 22 workload points today.
* Team average is 23 workload points.
* Her route is mostly clustered on Floor 8.
* She has 3 checkout-equivalent tasks, 2 lighter tasks, and 1 VIP room.
* Her cart should include extra towel sets, hypoallergenic pillows, and VIP amenity kit.

The system explains: “Your shift is balanced within team range. Most rooms are clustered to reduce walking.”

## Interruption

At 8:40 AM, a new message arrives from the front desk:

“Guest in 816 needs hypoallergenic pillows ASAP. Also, room 821 is now an early arrival and needs to be ready before noon.”

Normally, Jackie would need to stop and think:

* Should I go to 816 now?
* Do I have hypoallergenic pillows on my cart?
* Will this delay 821?
* Should I ask someone else?
* What should I tell my manager?

## AI-Assisted Workflow

FairShift Copilot turns the message into a structured action card:

**New Request Detected**
Room 816: hypoallergenic pillows requested
Urgency: Medium-high
Supply needed: hypoallergenic pillows
Cart status: not currently stocked
Nearest supply closet: Floor 8, west wing
Route impact: +9 minutes if Jackie handles it now
Fairness impact: Jackie would move from 22 to 25 workload points
Risk: Room 821 may be delayed if this is handled immediately

**AI recommendation:**
Finish Room 814 first, stop by Supply Closet B, deliver pillows to 816, then continue to 821. Send front desk a 20-minute ETA. This keeps 821 on track and avoids a second supply trip.

Jackie can choose:

* Accept route update
* Edit plan
* Ask teammate for help
* Send ETA to front desk
* Mark as blocked

## Human Confirmation

Before any operationally binding action happens, Jackie confirms:

* Sending ETA to front desk
* Changing her route
* Requesting help from another housekeeper
* Marking a room complete
* Marking a room blocked

AI drafts the message, but Jackie approves it:

“816 pillow request received. I can deliver after finishing 814. ETA 20 minutes. 821 is still on track before noon.”

## After the Action

Once Jackie completes the request, the product updates:

* Room 816 pillow request: completed
* Room 814: completed
* Room 821: still on track
* Workload points: updated
* End-of-shift summary: will include interruption and route change

At the end of the shift, Jackie completes a lightweight check-out:

* Was today’s route manageable?
* Which room took longer than expected?
* Did you miss a break?
* Any missing supplies?
* Any task that felt unfair?

The system summarizes:

“Jackie completed 12 tasks, including 4 checkouts, 5 stayovers, 1 VIP room, 1 guest supply request, and 1 public area task. Room 816 added 3 workload points. No missed break reported. Room 814 took 12 minutes longer than expected due to linen restock issue. Recommend increasing linen stock on Floor 8 tomorrow.”

---

# 4. Requirements for MVP

## MVP Goal

Build an interactive mobile-first prototype that demonstrates how FairShift Copilot helps Jackie start with a fair route, adapt to urgent requests, confirm AI-recommended actions, and complete an end-of-shift report that improves future planning.

## Prototype Constraints

* Dummy data only
* No backend required
* No real PMS integration
* No authentication required
* No real AI model required
* AI recommendations can be rule-based and pre-written
* Prototype should feel realistic and interactive
* Data should simulate hotel operations scenarios

## Target Device

Mobile-first experience optimized for a phone viewport.

Recommended design assumptions:

* One-handed usage
* Large tap targets
* Low text density
* Clear priority colors / labels
* Fast task completion interactions
* Minimal typing
* Voice or quick-tap inputs can be simulated, but not required

## MVP User Flow

### Flow 1: Start Shift

Jackie opens the app and sees her shift summary.

Required elements:

* Date and shift time
* Assigned floor or zone
* Total rooms / tasks
* Total workload points
* Team average workload points
* Fairness status: balanced, heavy, or light
* Route clustering note
* Cart prep recommendation
* “Start route” CTA

### Flow 2: Review Today’s Route

Jackie sees her task list in recommended order.

Each task card should include:

* Room or area name
* Task type: checkout, stayover, suite, public area, guest request
* Priority level
* Estimated time
* Workload points
* Supplies needed
* Status: not started, in progress, completed, blocked
* Short note if relevant

Tasks should be grouped or ordered by route logic.

### Flow 3: Open Task Detail

Jackie taps into a task and sees the context needed before acting.

Required elements:

* Room number
* Task type
* Priority
* Guest or operational notes
* Required supplies
* Estimated effort
* Related messages
* Previous shift note
* Buttons: Start, Complete, Blocked, Need help

### Flow 4: Receive New Request

A simulated incoming message appears during the shift.

Example:

“Front desk: Guest in 816 needs hypoallergenic pillows ASAP. Also 821 is now early arrival.”

The product should convert this message into an action card.

Required elements:

* Parsed request
* Room affected
* Urgency level
* Supplies needed
* Whether supplies are on cart
* Route impact
* Workload fairness impact
* AI recommendation
* Confidence / uncertainty note

### Flow 5: AI Recommendation + Human Confirmation

The system recommends a route change and message draft.

Required elements:

* Suggested next step
* Explanation of why
* What will change
* ETA message draft
* Confirmation buttons: Confirm, Edit, Cancel

AI should not automatically send or commit the action.

### Flow 6: Messaging as Workflow

Messaging should be embedded into the task workflow, not shown as a generic inbox.

Required elements:

* Front desk or manager message
* AI summary of message
* Draft response
* Confirmation before sending
* Sent message state
* Link from message to task card

### Flow 7: Update Route

After Jackie confirms, the route should update.

Required elements:

* Reordered task list
* New task added
* Workload points updated
* Room 821 risk status updated
* Clear explanation of what changed

### Flow 8: Complete or Block a Task

Jackie can mark a task as complete or blocked.

Required elements:

* Complete action
* Blocked action
* Blocking reason options: missing supplies, maintenance issue, guest in room, safety issue, need manager help
* If blocked, AI suggests next step

### Flow 9: End-of-Shift Report

At the end of the prototype, Jackie completes a lightweight report.

Required elements:

* Summary of completed tasks
* Added urgent requests
* Rooms that took longer than expected
* Missed break / manageable shift check
* Supplies issues
* Open handoff items
* AI-generated shift summary

### Flow 10: Tomorrow’s Planning Signal

The product should show that today’s report improves future planning.

Required elements:

* “Learned for tomorrow” summary
* Example recommendation: increase linen stock, balance Jackie’s checkout load, avoid assigning too many urgent requests to one person
* This can be a simple final screen using dummy data

## MVP Functional Requirements

### Requirement 1: Fair Workload Summary

The system must show that Jackie’s shift is evaluated by workload points, not only room count.

Acceptance criteria:

* User can see total workload points.
* User can see team average.
* User can see why the assignment is considered balanced or heavy.
* Workload is broken down by task type.

### Requirement 2: Route-Based Task List

The system must show Jackie what to do next in route order.

Acceptance criteria:

* User can view task cards.
* User can tap a task card for details.
* User can start and complete tasks.
* Task status updates in the UI.

### Requirement 3: Cart Prep Guidance

The system must recommend what Jackie should stock before starting.

Acceptance criteria:

* User can see required supplies for the shift.
* User can see which supplies are needed for special requests.
* New requests can identify missing cart items.

### Requirement 4: Incoming Request Handling

The system must simulate an incoming operational message and convert it into a structured workflow.

Acceptance criteria:

* Incoming message appears.
* System identifies room, urgency, supply need, and route impact.
* System recommends an action.
* User can accept or reject the recommendation.

### Requirement 5: AI Recommendation Explanation

The system must explain why it recommends a route change.

Acceptance criteria:

* Recommendation includes rationale.
* Rationale references route, workload, supplies, and urgency.
* AI uncertainty is visible when relevant.

### Requirement 6: Human Confirmation

The system must require confirmation for important actions.

Actions requiring confirmation:

* Sending ETA to front desk
* Changing route order
* Requesting help from teammate
* Marking room complete
* Marking room blocked

Acceptance criteria:

* AI drafts or recommends.
* User must confirm before action is applied.
* UI shows confirmed state after action.

### Requirement 7: Embedded Messaging

The system must show messaging as part of the operational workflow.

Acceptance criteria:

* Message is attached to a room or task.
* AI summarizes the message.
* AI drafts a response.
* User confirms before sending.

### Requirement 8: End-of-Shift Feedback Loop

The system must collect a lightweight report and turn it into future planning insight.

Acceptance criteria:

* User can report whether the shift was manageable.
* User can identify difficult rooms or missing supplies.
* System generates a shift summary.
* System shows at least one recommendation for tomorrow.

## Out of Scope for MVP

* Real PMS integration
* Real messaging integration
* Real staff scheduling system
* Payroll or labor optimization
* Performance scoring of individual housekeepers
* Fully automated room assignment
* Guest-facing messaging without employee confirmation
* Real-time location tracking
* Manager analytics dashboard beyond simple dummy summary
* Multi-property support
* Voice transcription or radio integration

## Dummy Data Needed

### Housekeeper Data

* Name: Jackie
* Role: Room Attendant
* Shift: 6:00 AM–2:30 PM
* Assigned zone: Floor 8
* Prior-day load: high, normal, or light
* Today’s workload points
* Team average workload points

### Task Data

Each task should include:

* Room / area
* Task type
* Priority
* Estimated minutes
* Workload points
* Supplies needed
* Status
* Notes
* Route position

Example tasks:

* Room 812 — Stayover refresh — 1 point
* Room 814 — Checkout clean — 3 points
* Room 818 — Extra towels — 1 point
* Room 821 — VIP early arrival — 4 points
* Elevator lobby — Public area touch-up — 1 point

### Message Data

Example messages:

* Front desk: “Guest in 816 needs hypoallergenic pillows ASAP.”
* Supervisor: “821 is now early arrival. Can we prioritize before noon?”
* Maintenance: “814 had linen restock issue yesterday.”

### Supply Data

* Towels
* Sheets
* Toiletries
* Hypoallergenic pillows
* VIP amenity kit
* Crib
* Rollaway bed
* Cleaning solution
* Trash bags

### Workload Scoring Example

* Stayover refresh: 1 point
* Public area touch-up: 1 point
* Standard checkout: 2–3 points
* Suite checkout: 4 points
* VIP early arrival: +1 urgency modifier
* Special supply request: +1 point
* Long walking distance: +1 point
* Maintenance or blocked-room issue: +1 point

---

# 5. How Do We Evaluate Success?

## Success Definition

The MVP is successful if hotel staff understand the product quickly, trust the recommendations enough to use them during a shift, and believe the system would make housekeeping work fairer and easier to coordinate.

Because the prototype uses dummy data and no backend, evaluation should focus on qualitative validation, task completion, trust, and product comprehension.

## Primary Success Metric

**Task success rate:** Percent of test users who can complete the core workflow without help.

Core workflow:

1. Understand Jackie’s shift fairness summary
2. Start the route
3. Review task details
4. Respond to an incoming urgent request
5. Understand the AI recommendation
6. Confirm route update and message draft
7. Complete the task
8. Finish end-of-shift report

Target for prototype testing:

* 80%+ of users can complete the flow without facilitator guidance.

## Product Value Metrics

### 1. Perceived Fairness

Question:

“Does this product make the shift feel more fair and manageable?”

Target:

* 70%+ of housekeepers or supervisors say the workload explanation feels useful and credible.

### 2. Trust in AI Recommendation

Question:

“Would you trust this recommendation enough to act on it, edit it, or discuss it with your supervisor?”

Target:

* 70%+ of testers say the recommendation is understandable and reasonable.

### 3. Mental Load Reduction

Question:

“Does this reduce the amount of replanning you have to do in your head?”

Target:

* Testers report that the product reduces decision burden during interruptions.

### 4. Operational Clarity

Question:

“Can you tell what changed, why it changed, and what to do next?”

Target:

* 80%+ of testers can explain the recommended route change in their own words.

### 5. Messaging-to-Action Conversion

Question:

“Does the product successfully turn a message into an actionable task?”

Target:

* Testers understand that chat is not the endpoint; it becomes a task with owner, priority, ETA, and follow-up.

## Business Metrics for a Real Pilot

If this moved beyond prototype into a real pilot, success should be measured by:

* Room readiness rate before check-in
* Reduction in late-room escalations
* Reduction in front desk follow-up messages to housekeeping
* Reduction in urgent requests assigned unevenly to one person
* Housekeeper-reported shift manageability
* Supervisor time spent replanning assignments
* Missed break rate
* Housekeeper retention or churn trend over time

## Counter-Metrics

We should make sure the product does not create harm while trying to improve efficiency.

Counter-metrics:

* Housekeepers feel more monitored or surveilled
* Managers use workload data to pressure employees to do more
* AI recommendations increase confusion
* Route changes create more walking instead of less
* Staff ignore the product and return to radio or handwritten notes
* Faster room completion reduces cleaning quality

## Guardrails

The product should stop or require review if:

* AI marks a room complete without human confirmation
* AI sends guest-facing or front desk commitments without approval
* AI recommendations consistently create unfair assignments
* Workers report that the product feels punitive or like surveillance
* Cleaning quality or guest safety is compromised
* Maintenance or safety blockers are ignored

## What Would Make Us Kill, Narrow, or Expand

### Kill

Kill the product if housekeepers do not trust the recommendations, feel surveilled, or find the app slower than their current workflow.

### Narrow

Narrow the product if full shift planning is too broad. Focus only on one high-value workflow, such as urgent guest requests during a shift or fair checkout-room balancing before the shift.

### Expand

Expand if housekeepers and supervisors both find value: housekeepers feel the shift is more manageable, and supervisors see fewer delays, fewer escalations, and less manual replanning.

Expansion paths:

* Supervisor assignment planning
* Maintenance coordination
* Front desk escalation handling
* Multi-role operational command center
* Shift-to-shift handoff intelligence
* Integration with PMS and housekeeping management systems

---

# MVP North Star

For prototype validation:

**Percent of test users who say FairShift Copilot would make a housekeeping shift feel more fair, clear, and manageable.**

For a real product pilot:

**Percent of housekeeping shifts completed on time without overload signals, missed breaks, or room-readiness escalations.**

---

# Final Product Positioning

FairShift Copilot is a mobile-first AI teammate for hotel housekeeping teams. It helps housekeepers start with a fair route, adapt when urgent requests come in, understand what to do next, and close the loop with end-of-shift reporting.

The product does not use AI to squeeze more work out of employees. It uses AI to make invisible workload visible, reduce mental burden, and help hotels run better by protecting the people who keep operations moving.
