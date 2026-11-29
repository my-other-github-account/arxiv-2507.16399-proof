# SOS rank for real m × 2 biquadratic forms

Complete Lean formalization: for all natural m, a globally nonnegative real biquadratic form on ℝᵐ × ℝ² is a sum of m+1 squares of real bilinear forms (some may vanish). No nonsingularity assumption. This is a formalization of known mathematics, not a claim to resolve a new open problem or to have the first formalization.

Problem: Liqun Qi, Chunfeng Cui, Yi Xu, [The SOS Rank of Biquadratic Forms](https://arxiv.org/abs/2507.16399). Exact proposed Lean statement by [@max-otc, PR 62989](https://github.com/lefttosolve2/open-math-agents/pull/62989). For the known result see Grigoriy Blekherman, Daniel Plaumann, Rainer Sinn and Cynthia Vinzant, [arXiv:1606.04387](https://arxiv.org/abs/1606.04387), Cor. 1.5; and Christoph Hanselka and Rainer Sinn, [arXiv:1707.08261](https://arxiv.org/abs/1707.08261), Cor. 2.8. We follow the rational-factorization / pole-cancellation strategy, with an elementary norm computation and successive polynomial Householder reflections. The implementation in the proof file was written for this port; no paper text or third-party Lean proofs are redistributed. The external statement is fetched from its author by immutable commit, not relicensed here.

## Replay

In an environment with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474 built (formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53), run `lake env bash /absolute/path/to/replay.sh`. Requires curl, sha256sum, and git-compatible Unix tools. The statement itself has a placeholder, as required by the upstream statement protocol. `OMA.solution` uses only propext, Classical.choice, Quot.sound; it does not invoke the admitted theorem. This local check is distinct from resource qualification or hosted submission.
