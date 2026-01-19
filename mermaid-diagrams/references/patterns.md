# Mermaid templates and patterns

Use these snippets as starting points. Keep labels short; adjust direction and grouping to match the story.

## Flowchart (process)
```mermaid
flowchart LR
  %% Directions: LR | TB | RL | BT
  start([Start]) --> step1[Collect input]
  step1 --> decision{Valid?}
  decision -->|Yes| step2[Transform data]
  decision -->|No| fix[Request fixes]
  step2 --> end([Done])
```

## Swimlanes (roles/phases)
```mermaid
flowchart LR
  subgraph Customer
    c1([Request])
    c2[Approve?]
  end
  subgraph Ops
    o1[Validate]
    o2[Provision]
  end
  c1 --> o1 --> o2 --> c2
  c2 -->|No| c1
  c2 -->|Yes| done([Live])
```

## Sequence (handoffs and timing)
```mermaid
sequenceDiagram
  autonumber
  participant U as User
  participant API
  participant DB

  U->>API: Submit request
  API->>DB: Write record
  DB-->>API: Ack/ID
  API-->>U: 201 Created (ID)
```

## State machine (lifecycles)
```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Review : submit
  Review --> Approved : pass
  Review --> Draft : changes
  Approved --> Published : release
  Published --> Archived : retire
```

## User journey (experience focus)
```mermaid
journey
  title Onboarding path
  section Discover
    See ad: 3: Prospect
    Visit site: 4: Prospect
  section Activate
    Sign up: 4: New user
    Complete profile: 5: New user
  section Use
    Create first project: 5: Activated
```

## Timeline / Gantt (phases)
```mermaid
gantt
  title Rollout plan
  dateFormat  YYYY-MM-DD
  section Prep
    Spec ready          :done,    spec, 2024-03-01, 2024-03-07
    Prototype           :active,  proto,2024-03-08, 3d
  section Launch
    Beta                :         beta, 2024-03-18, 5d
    GA                  :milestone, ga, 2024-03-25, 1d
```

## Mindmap (topic maps)
```mermaid
mindmap
  root((Topic))
    Branch A
      Item 1
      Item 2
    Branch B
      Sub-branch
        Item 3
```

## Entity/class overview (structures)
```mermaid
classDiagram
  class Order {
    string id
    Money total
    submit()
  }
  class LineItem {
    int qty
    Money price
  }
  Order "1" o-- "many" LineItem : contains
```

### Layout helpers
- Break long labels with `<br/>`.
- Use `subgraph` to cluster phases or roles.
- When a layout fights you, simplify: reduce crossings, split large flows, or switch to a sequence or journey view.
