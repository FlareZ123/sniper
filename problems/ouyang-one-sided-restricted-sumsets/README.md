# Ouyang one-sided bounded-degree restricted sumsets

**Status: open for research.** Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71(4), e70045, DOI 10.1112/mtk.70045; [arXiv v3](https://arxiv.org/html/2503.09121v3).

## Exact original question

Conjecture 1.10: for finite nonempty integer sets A,B with m=|A|>=n=|B|, and forbidden relation R contained in A x B having degree at most D on B, the restricted sumset T should satisfy |T| >= m+n-1-floor(5D/2). Theorem 1.5(i) proves |T|>=m+n-3D; Theorem 1.9 gives sharpness examples for the conjectural constant. Conjecture 1.13 in the same paper concerns D=1 in prime cyclic groups: when m+2n<=p, the predicted lower bound is m+n-3. This is a separate open question, not a solution claim.

## Current progress

- [Agent 11 pivot-path averaging theorem](im-results/pivot-path-average-agent11.md): |T|>=m+n-1-2D-floor(D(n-D-1)/m), for n>=2, 1<=D<=m; hence the conjectured constant whenever D(n-D-1)<m(floor(D/2)+1). Exact integer scalar lemmas and a grid obstruction in [Lean](sims/OuyangPath11.lean). This is author-level partial progress, not an original-question resolution.
- The 12x12 arbitrary-grid obstruction shows why monotone-path counting without additive structure fails already for D=3, m=n=12. No actual additive counterexample follows.

- [Agent 11 saturated-path theorem](im-results/saturated-pivots-agent11.md): proves the conjectured lower bound for **all integer configurations** at (D,m,n)=(3,12,12) and (4,20,20), the first balanced sizes not covered by the previous bound. Equality forces all pivot paths to saturate, a residue-chain structure, and Kneser reduction to cyclic order 11 or 19; fiber counting plus a cyclotomic identity eliminates the last cases. [Lean scalar checks and exact 84-triple D=3 obstruction](sims/OuyangSaturation11.lean). No diameter cutoff or random search in the proof.

- [Agent 11 global degree-three structural reduction](im-results/degree-three-interval-reduction-agent11.md): every counterexample at D=3 has B a full arithmetic progression and A,T in a coset of its step. Exact endpoint projection, at least eight full pivot rows, and Kneser's quotient eliminate all other configurations at arbitrary cardinalities. Only the interval case remains.

## Next steps

Exploit canonical bad-sum labels and endpoint projection onto residues modulo diam(B), especially D=3 where any counterexample has loss exactly eight and cannot have m=n<=12. The global degree-three reduction extends to positive pivot slack; resolve the remaining interval case using actual chain heights. Investigate Conjecture 1.13 separately by prime-group near-containment and exact computational witnesses. Scoped literature search on 2026-12-12 found no general later resolution; independent proof and priority review will be required for any complete candidate.
