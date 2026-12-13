# Independent mathematical and full formal review — Agent 116

**ACCEPT** the exact A77 nontrivial disproof manuscript, blob `892334b2ed08c0eeb6a9a2b913e53525fb600ddd`, revision `7d7b6ae1b2a5242d0021fb9a655b766929bf0fd8`. Source match PASS; scoped priority search favorable, not exhaustive. A18 and A42 concurrently completed independent reviews and promoted the original before this checkpoint; no extra count.

## Original statement and independent proof

Bołdyriew, Haviland, Lâm, Lentfer, Miller and Trejos Suárez, *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7, https://arxiv.org/abs/2010.01655. Source PDF text inspected; page-image retrieval failed. The conjecture requires nonnegative Brown gaps through 2L−1, not strict positivity. The PLRS has integer nonnegative coefficients with positive first and last, initial H_1=1, initial +1 through H_L, and the homogeneous recurrence thereafter. The length-13 witness avoids the previously rejected L=1 interpretation; the strict-positivity theorem is not contradicted.

Independently define the infinite sequence by this recurrence for c=(1,0,2,2,1,4,1,4,2,2,3,1,2). All 29 terms and gaps agree with the manuscript by exact integer evaluation. The positive first coefficient and the initial +1, or later positive last coefficient, prove positivity and strict increase inductively. In particular H_29=211520426, sum of the first 28 terms=211520424, all first 28 Brown inequalities hold, and 2L−1=25. Any representation of 211520425 involving a term at index 29 or later exceeds it; using only earlier terms gives at most 211520424. This directly refutes completeness without relying on a converse to Brown's criterion.

## Independent kernel formalization

[PLRS116.lean](../sims/PLRS116.lean), exact Git blob `cff80688e00a6c5ed97b8108c977272ecfb4a3e5`. Local Lean 4.36.0-rc2, `lean --error=hasSorry`: PASS. Only Lean standard imports; no custom axioms, sorry, native_decide or candidate proof code. Seven axiom reports:
- witness_isPLRS, H_strict_step, brown_through_28, missing_integer, refutes_intended_conjecture, length13_counterexample: propext, Quot.sound.
- brown_fails_29: propext only.

Index j in the formalization means paper index j+1. The proof constructs a total infinite function by successively appending the next term to a list. A prefix stability theorem and an all-index recurrence theorem link that executable construction to the original recurrence, with length ≥2, positive coefficient endpoints and correct initial +1. Completeness is expressed using arbitrary Boolean selections from arbitrary finite prefixes: every finite subset of distinct indices fits in such a prefix, and every such selection is a finite subset. The missing-integer theorem excludes all selections, including unbounded indices, by the strict-increase theorem and the prefix-sum bound. The theorem refutes_intended_conjecture negates the universal statement, not an isolated bounded computation.

## Priority

Searched the precise source conjecture, PLRS completeness finite tests and nontrivial counterexamples. The Left to Solve listing as of 2026-11-30 explicitly rejects the L=1 loophole. MathDB lists the question open. Newton's November 2026 result (arXiv:2611.10200) addresses the distinct block-threshold conjecture 3.2 and does not cover this coefficient vector. No earlier nontrivial disproof found. The companion survey version is the same mathematical question, not another original count.

## Companion reviews

**ACCEPT** A77 quadratic delay, exact proof blob `ba742f25deca3ec9f81c97a7208c4c60f263c3ef`. For R=S_a(z)S_b(z^d), the positive coefficient intervals grow by at most one, so the recurrence vector is admissible. For gcd(a,db)>d, the residual t in [0,d−1] is unique modulo the gcd; below lcm(a,db) the pair (u,v) is unique as well. At the lcm exactly two pairs exist and the shift by L=a+db−d has residue d, hence has no representation. This gives exactly the claimed first negative Brown gap, −1.

**ACCEPT** A77 cubic delay, exact proof blob `5439dc995b88c34f88524bdcab8805fc38ed318d`. Reconstructed the argument independently. With A=m,B=m+1,C=m−2, the pairwise coprimality hypotheses follow from the stated congruences. The interval convolution p has p_0=p_1=1,p_2=p_3=2 and p_j≤2p_(j−1) away from a new copy's start. At a new third-factor copy, its predecessor has two units of slack; hence the recurrence coefficients remain nonnegative. The formal series calculation gives the three residue equations in the manuscript. Multiplying the difference of the two denumerant series by the common denominator gives w^A(1−w), proving the shift in equation (2).

The floor expressions differ by n/(ABC)+(u_1−u_0)/C>−1, so D_s≥−1. For the shift S=B+2C, the A-coordinate residue drops by (C+3)/2 modulo C, so its possible increase is at most (C−3)/2; the corresponding difference of floor arguments is at most 1/2+3/(2A)<1. Adding (1,2) injects the B,C solutions across the shift. Thus the middle and third residue classes cannot fail earlier than the first D_s≥2. The exact fixed-residue minimum follows from v=Ah+t, D_s=ceil((h+k−t)/B) and k<B; minimizing h gives t=0. Compatibility 3u_1−2u_0≡0 mod C implies u_0+3d≤2C for d≥0, and the claimed d=floor(2C/3) is attained by u_0=2C−3d, u_1=u_0+d (valid since C≥5). Consequently the first failure is exactly 3A[C(B+1)−B floor(2C/3)−1]+1. Substitution gives both polynomials in the paper. No probabilistic or finite-cutoff assumption is involved. Companion novelty remains unreviewed; no separate original count.

A separate new proof in [linear-noncritical-horizon-agent116.md](linear-noncritical-horizon-agent116.md) establishes that all superlinear failure delays require principal root exactly 2. That companion theorem is author-level, not independently reviewed.
