# Lane 50 — The Even–Paz RAT-degree conjecture

Eden Hartman, Erel Segal-Halevi, and Biaoshuai Tao,
*It’s Not All Black and White: Degree of Truthfulness for Risk-Avoiding Agents*,
Proceedings of the 26th ACM Conference on Economics and Computation (EC ’25),
996–1016, July 2025, [DOI 10.1145/3736252.3742658](https://doi.org/10.1145/3736252.3742658).
The target is the conjecture immediately before Open Question 6.2, on printed
p. 1008 ([extended version §6.3](https://arxiv.org/pdf/2502.18805v2#page=16)).

**Verbatim conjecture-bearing clause:** “we conjecture that its RAT-degree is
⌈n/2⌉, but the question remains open.”

“Its” refers to the classic Even–Paz algorithm. We target the stated formula,
not the broader request to determine the exact degree for every n.
The rule is Even and Paz’s deterministic protocol P1, §2, printed p. 288,
[A Note on Cake Cutting](https://www.eecs.harvard.edu/cs286r/courses/fall11/papers/EP84.pdf#page=4):
cut at the lower central mark and recurse, including when two agents remain.
Use fixed priority to break equal agent marks. The counterexample works for
every such priority. It uses an ex-ante fixed valuation report, not an
adaptive cut strategy.

**Admission:** The sprint’s 122-entry exclusion index, explicit exclusions,
and sibling TARGET files contained no matching Even–Paz project. Targeted
searches for the exact conjecture, its authors, and later work did not locate
a resolution. The earlier round-robin candidate was not retained: its
lower bound follows from IJCAI 2024 Theorem 4 by positivity shift.
