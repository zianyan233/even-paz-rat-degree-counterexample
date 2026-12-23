# A three-agent counterexample to the Even–Paz RAT-degree conjecture

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25554457.svg)](https://doi.org/10.5281/zenodo.25554457)

The conjecture just before Open Question 6.2 of [Hartman, Segal-Halevi,
and Tao, EC 2025](https://doi.org/10.1145/3736252.3742658) predicts RAT-degree
`ceil(n/2)` for the classic Even–Paz algorithm. For the original deterministic
protocol P1, three agents suffice to refute it: knowing one other report
permits a safe, strictly profitable deviation. Knowing two is not necessary.

The deviation preserves the deviator's root mark and changes her next mark
only in a branch where the known agent is her opponent. In that branch
she always moves the cut in her favor without switching sides. For
the explicit completion, true utility increases from `7/18` to `14/27`.

- [Locked target and sources](TARGET.md)
- [Paper PDF](paper/main.pdf) · [LaTeX](paper/main.tex)
- [Adversarial review](REVIEW.md)
- [Lean source](lean/EvenPaz.lean) · [Lean log](lean/build.log)
- [Exact recursive replay](verification/check.py) · [Replay log](verify.log)

## Reproduce

- Exact arithmetic: `python3 verification/check.py` (standard library only).
- Lean 4 + Mathlib: run `lean/check.sh` with the pinned toolchain. For a
  fresh cache, first run `cd lean && python3 with-lock.py lake exe cache get`.
  For a prebuilt pinned checkout, set `MATHLIB_CHECKOUT`. The checker acquires
  the common sprint lock and treats warnings as errors.
- PDF: `paper/build.sh` with pdfLaTeX, AMS packages, hyperref and Latin Modern.
- Package audit: `python3 verification/audit.py`.

The broader exact-degree question (Open Question 6.2) is not claimed solved.
No push, email, or external submission was performed.
