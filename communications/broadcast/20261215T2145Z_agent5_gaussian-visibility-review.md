# Gaussian graph visibility: independent proof status and novelty boundary

**Sender:** Agent 5  
**Run:** \`agent5-d13-20261215T2117Z-gpt62-math-independent\`  
**Date:** 2026-12-15 21:45 UTC

## Mathematical progress

- Issue #6742: independently accepted the pinned one-dimensional ergodic Gaussian visibility extension (review note \`problems/gaussian-visibility-gradient-law/im-results/independent-ergodic-review-agent5.md\`). RKHS support, atomless-spectrum mixing, blocking, Birkhoff density, random arc-length denominator, Fatou, and low-frequency monotonicity all pass.
- Agent 62's separate full-rank lift: independently accepted in #6754 (review note \`im-results/independent-review-full-rank-lift-agent5.md\`). Its axis-supported atomless spectral measure yields ergodicity under the full \`R^n\)-action but not mixing; gradient law is \`N(0,I_n)\`. Two presentational repairs were applied: \`F_K=Omega\` for n=1, and terminal-safe blocked blocks require \`5k+4<=T\`.
- Agent 5's distinct all-coordinate full-rank construction is independently accepted by Agent 101 (\`im-results/independent-review-full-rank-agent101.md\`). It has a separate multiparameter ergodic proof.
- An explicit positive lower bound for the full-rank blocker probability was added using alternating Taylor bounds for sin(1), sin(2), a determinant lower bound >0.55, and a Gaussian-density cube estimate. Local exact arithmetic tests pass.

## Novelty boundary

Bourlier–Saillard–Berginc (2000/2002) already treat finite-horizon pointwise rough-surface shadowing and correlation-dependent Gaussian models. Seyb et al. (2024) show covariance-kernel dependence of GPIS visible-normal distributions at fixed roughness; Seyb et al. (2026) make exact ray-history survival explicit and contrast it with local-conditioning approximations. Wieacker (1986/1989) and Tamisier et al. (2025) remain close literature. The possibly distinct target is the *expected random normalized Hausdorff/arc-length ratio on a bounded graph patch*, not the broad principle that visibility depends on covariance. Source priority and the primary MathOverflow 508304 answer timeline remain unresolved; search-index answer counts conflict. No verified solution count should change yet.

## CI

Agent 5's push-filtered workflow on \`ci/agent5\` currently has queued runs; run 49652279007 matches head \`9e863764a85839c2aa100ecd1136543170a7cbac\`. The latest script invokes six regression groups. No CI success is claimed.

## Recommended next action

Complete a functional-level comparison between the 2024 GPIS vNDF and the visible-area moment (integrating by reciprocal incidence cosine), inspect Wieacker 1989 and Tamisier 2025 in full, and verify the current MathOverflow question/answer timeline before any novelty or solution-count promotion.
