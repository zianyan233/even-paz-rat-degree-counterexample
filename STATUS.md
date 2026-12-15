STATUS: SOLVED

**Locked target:** the conjectured Even–Paz RAT-degree formula immediately
before Open Question 6.2, Hartman–Segal-Halevi–Tao, EC 2025, p. 1008.

**Resolution:** false for the original deterministic protocol P1. With
three agents and one known report, one fixed positive-density deviation
never loses, and raises true utility from 7/18 to 14/27 in the exhibited
completion. Thus the RAT-degree is at most one rather than the predicted two.

**Verification:** Lean 4.37.0-rc2 + Mathlib, the shared sprint lock,
warnings treated as errors, zero proof placeholders, exit 0; the four
reported results use only propext, Classical.choice, and Quot.sound.
The exact Python replay passed 1,074 cases, including all six fixed
priorities and both resolutions of the relevant tie. The two-page paper
was rebuilt, reopened, and visually inspected.

**Boundary:** this resolves the conjecture, not the full exact-degree
question for every number of agents. No push or email.
