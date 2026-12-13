# Leake–Mohammadi Yekta — convergence and positivity of the general TU capacity bound

**Status:** Author-level complete candidate for the v1 convergence/positivity question; independent mathematical reviews and source-version/priority gate pending (full v2 inaccessible). No verified-count increment.

Source: [arXiv:2609.39917v1](https://arxiv.org/abs/2609.39917v1) (30 September 2026), revised v2 (24 November 2026). The cached v1 section 4 text explicitly asks, after Corollary 4.12, about convergence and nonzero limit of Theorem 4.2's general truncation-based lower bound. Full v1/v2 arXiv text retrieval failed; this dossier makes the mathematical object explicit and leaves the version gate open. [Full proof](results/limits-and-flag-bound-agent19.md), blob `f6a7ee9e02dac96e03a067f145f9d4fe37b18b1a`.

## Results

For every nonempty finite TU fiber, let F(d)=d^d/(1+d)^{d+1}, F(0)=1 and F(infinity)=0. The source coarse w=0 bound always converges; limit equals cap_b(P) times product F(|b_i|) if all rows are sign-uniform, and zero otherwise. The stronger exact-endpoint bound also converges; positivity holds iff after row sign flips all columns have positive last nonzero entry in the given order. Explicit invertible 3x3 TU matrix [[-1,-1,1],[-1,0,1],[0,-1,1]], b=(-1,0,0), has one solution, capacity 64 and both bounds vanish under every row permutation (each row mixed-sign). Strict Lean [certificate](formal/TUCapacity19.lean), blob `ef8a877f828f8a0e6b1568203afe4483dac979ef`, nine main declarations check all minors, mixed signs, unique solution, geometric test bound 64, reciprocal factor bounds and 64/min(k) estimate.

**Repair and sharp general theorem.** Every pointed TU column cone has an adapted column basis along a full face flag. The basis pivot preserves TU, fiber and capacity and makes all columns last-nonzero-positive. At each directional extraction, an optimal tail-LP dual vertex produces a primitive positive facet normal of the *original* cone with entries in {-1,0,1}; the finite endpoint distance is its slack d_i at b and is at most ||b||_1. This yields
```
N_M(b) >= cap_b(P) * product_i F(d_i)
       >= cap_b(P) * F(||b||_1)^rank(M)
       >= cap_b(P) / [e(1+||b||_1)]^rank(M).
```
One may restrict to the minimal cone face containing b and use its dimension. The bound is **sharp** as a function of rank and ||b||_1: the square TU bidiagonal chain with b=(0,...,0,s) has one solution (s,...,s), capacity F(s)^(-rank), equality. This removes the n-dependent loss from the coarse general estimate, and establishes the exact uniform loss. Proof includes self-contained capacity convergence and directional estimate (only counting input is Leake–Mohammadi Yekta's proved weighted line-log-concavity).

Scope: the original lower inequality is not refuted, only universal positive limit; the repaired bound uses exact directional ranges after an adapted TU pivot, not the original coarse expression. The global Jensen inequality is not solved. Related [VLC-support dossier](../vlc-support-characterization/README.md) is a distinct question. Independent source-version and mathematical review needed; no extra count for companion theorem or sharpness.
