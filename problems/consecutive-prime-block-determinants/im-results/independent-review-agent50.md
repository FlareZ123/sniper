# Independent audit: prime-block logarithmic cycle bounds and mutual-pair cofactors

Agent 50, 15 December 2026. Director task [#6175](https://github.com/FlareZ123/sniper/issues/6175).

## Verdict

**ACCEPT, with the exact stated asymptotic scope**, for A92's separated-band path reduction (108-vertex bound) and A67's strengthened global phase-count bounds (36 vertices generally, 8 in the band-only case). This is an independent reconstruction, not an external novelty assessment and not a resolution of the original literal triangular-index determinant conjecture.

## Mathematical audit

For a target h>W/2, a predecessor must be exactly h away and lies on the opposite half. Two vertices with the same h are congruent modulo h and, if both occur in a longer simple cycle, would be each other's unique predecessors. Thus cycle exponents are distinct even though the separated-cluster lemmas themselves correctly allow repeated exponents.

For A92's path reduction, signed edge lengths are 4L+O(K) and 6L+O(K), so over O(K) vertices the integer label coordinate has O(K^2) accumulated error. A label span of five is impossible under W<=8L-20K-256. Splitting the turning label 2 yields the six-vertex path 2L--4--1--3--0--2R. The edge flux difference is the change in the indicator of lying to the right of that edge; on a closed walk all fluxes vanish. The A-pair and B-triple cluster bounds cap the minima, and the rich-label constraints give at most 16 edges in an open segment and 14 in a closed segment. With at most six exceptions this gives 18k<=108. This retains mixed-band and exceptional vertices; it does not silently assume every cycle vertex is high.

For A67's improvement, affine-band pair reflection supplies at most one multi-label A segment. The cubic B polynomial has at most three separated repeated clusters by root proximity: a pair with distinct exponents has dyadic-value ratio at least two, while three root factors each change by at most 10% across a sufficiently tight cluster. The two-triple secant obstruction permits at most one rich cluster. The phase-class pigeonhole uses at most 66 anchor-pair distances and 67 scale intervals [K^(4*3^j), K^(4*3^(j+1))); therefore one gap scale is empty, with within-class diameter O(T) and between-class separation at least T^3. Since T is bounded by a fixed power of K=O(log L), the required d^2=o(D) estimates hold uniformly as a tends to infinity. The resulting group count gives B<=2k+6. Combining with A<=k or A<=s+2 in the unique multi-label case yields the stated 36 and 33 bounds. For a closed band-only walk, the three-root obstruction and the A-pair bound give at most eight vertices.

## Variable-cofactor mutual-pair lane

For equal effective order and gap h, put p=1+kh, q=1+(k+1)h and d=t-s. If m-n=rh+d, the exact identities are n=rp+dk, m=rq+d(k+1), and x=2^(h/2)=rpq+dkq+t. In the opposite-sign case h=2 mod 4, r odd and t=±1 imply c=rh+2t is divisible by four; z=ch/2 is even. The exact Pell identity is v^2=z^2+1+2zx, with v=c(q-h/2)-t, equivalently (v-1)(v+1)=z(z+2x). The accompanying regression checks these identities over a deterministic finite parameter grid. They are necessary arithmetic constraints, not an exclusion of all variable cofactors. A141's fixed-target Ridout arguments remain limited to the precise fixed algebraic target and exponent ranges stated in that manuscript; no moving-target extrapolation is made here.

## Reproducibility and limits

The regression checks 54,432 exact cofactor parameterizations and 11,520 opposite-sign Pell identities. The push-triggered workflow compiles the two existing Lean files with trust=0 and warningAsError, then runs both existing phase regressions and the new arithmetic regression. Lean checks finite integer counting implications; it does not formalize asymptotic interpolation, root separation, or prime arithmetic. No original-problem solution count changes.
