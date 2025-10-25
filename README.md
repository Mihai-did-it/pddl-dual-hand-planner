# Dual-Hand PDDL Planner

This project implements a set of **PDDL (Planning Domain Definition Language)** domains and problems designed to simulate navigation, item collection, and task planning in a multi-room environment.  
It extends the original one-hand setup into a **dual-hand planning system**, allowing more efficient action sequences and parallel item management.

---

## Overview
The goal of this project was to model how an intelligent agent navigates multiple rooms, collects items, and returns them to the start while obeying environmental constraints such as locked doors and key dependencies.

To improve realism and complexity, I introduced:
- **Expanded room layouts** with additional connectivity
- **Key-door dependencies** that enforce specific traversal orders
- **Dual-hand manipulation**, where each hand is treated as a separate resource

The planner was tested with multiple PDDL problem instances to analyze how multi-hand logic affects plan efficiency and structure.

---

## Features
- **Dual-Hand Object Model:** Each hand is defined as its own object, allowing independent use during plan generation.  
- **Key-Based Locking System:** Certain rooms can only be accessed by unlocking doors with corresponding keys.  
- **Multi-Room Navigation:** Problems 4–7 feature complex room graphs requiring sequential exploration.  
- **Optimized Plans:** Reduced redundant actions and travel time by enabling concurrent item/key carrying.  
- **Reusable Domain Logic:** Fully compatible with standard PDDL planners (e.g., Fast Downward, Metric-FF).

---

## Files
| File | Description |
|------|--------------|
| `domain.pddl` | Original single-hand version of the domain |
| `domain2.pddl` | Dual-hand version allowing separate left/right hand actions |
| `problem1.pddl`–`problem3.pddl` | Initial test problems with simple navigation and single-hand use |
| `problem4.pddl`–`problem7.pddl` | Extended problems featuring multiple rooms, locks, and dual-hand actions |
| `retrospective.pdf` | Report describing design, debugging, and testing process |

---

## Implementation Notes
- Each `pick-up`, `drop`, and `unlock` action explicitly specifies **which hand** is used.  
- Hands maintain their own `free` or `occupied` states, preventing resource conflicts.  
- Map connectivity is defined in each problem file through `connected` predicates.  
- Dual-hand logic introduces greater efficiency without breaking causal dependencies.

---

## Example Planner Run
**Command:**
```bash
fast-downward --plan-file plan.txt domain2.pddl problem6.pddl