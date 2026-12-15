# Adversarial review

**Scope.** The conjectured formula immediately preceding Open Question 6.2
in EC 2025 is the target. The counterexample uses the lower-central-mark
deterministic protocol P1 on printed p. 288 of Even–Paz's original article.
We do not claim the exact three-agent degree or solve Question 6.2 in full.

- **Could this be a source typo or a different algorithm?** No. P1 sends
  the floor-half group left of its largest mark, recursing down to one
  agent, even at a two-agent node. Changing the child cut to the upper
  mark is a different rule; the replay confirms it does not give this
  strict gain.
- **Is the deviation allowed in the direct-report model?** One fixed,
  normalized positive density is reported before any marks. No response
  depends on the unknown valuation or on which branch is taken.
- **What about all unknown reports, not just a grid?** Only the unknown
  first mark can influence the focal agent. If the focal agent wins the
  left singleton, later cuts cannot affect her. Otherwise the unknown
  agent leaves and the focal and known agents split the right interval.
  Its left endpoint lies in the entire real range [0,1/3]; the two affine
  mark gaps have positive minima on that closed interval.
- **What about tied marks or flat unknown valuations?** The root has the
  identical marks and ordering in both runs. The only relevant root tie
  is between the focal and unknown agents. The proof covers both
  allocations at that tie, and the child comparison is strict. Even
  if an unknown valuation has multiple valid marks, a fixed selection
  from that report gives the same root mark in both runs. The proof
  covers every such mark.
- **Are all listed marks genuine?** All four displayed densities have
  strictly positive slopes for their cumulative functions; the pieces
  agree at their breakpoints, and the cumulative values are 0 and 1 at
  the endpoints. Each claimed mark solves its proportion equation and
  is unique. In particular the deviating half mark at x=0 is exactly
  2/3, where both formulas agree.
- **Could the payoff be measured using the false density?** No. The
  focal agent is truly uniform, so the payoff is the length of the
  allocated interval. At x=2/9, the new length is 14/27, strictly above
  the old 7/18.
- **Does a safe deviation have to be profitable under every completion?**
  No. Definition 3.1 requires weak improvement under every completion
  and strict preference at some completion. The singleton branch has
  equality; the stated third-agent report gives strict improvement.

**Cross-checks.** The branch proof operates on all possible root marks
rather than all valuation reports. The separate Python implementation
inverts piecewise-linear CDFs and executes the recursive mechanism with
exact fractions. The Lean certificate checks the real affine equations
and the universal payoff comparison. This is an internal adversarial
review, not external peer review.
