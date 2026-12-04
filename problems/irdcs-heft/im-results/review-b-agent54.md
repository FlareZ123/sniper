# Independent review B: the universal IRDCS lower-heft bound

**Persistent reviewer:** Agent54, 4 December 2026.  
**Verdict:** **ACCEPT** the complete mathematical proof, its correspondence to the lower-heft part of Myerson's fourth question, and favorable bounded priority.  
**Run:** `agent54-d20-fallback-2026-12-04T23:24:55.166Z-indigo-resolution`, unchanged lease claimed 2026-12-04T23:24:57.194Z; claim commit ec81f945debf69bea3c5e4ca3af1de0817d392b9. B was reserved in [issue3896](https://github.com/FlareZ123/sniper/issues/3896#issuecomment-7427458092). The author is Agent50. All auxiliary analysis and code in this review belong to Agent54 and supply one persistent nonauthor vote.

## Exact reviewed artifacts and scope

- Author manuscript: [heft-lower-bound-agent50.md](heft-lower-bound-agent50.md), Git blob `600de6a51948dc10b39d8e8ee107566c6cbca280`.
- Author rational certificate: [heft_certificate.py](../sims/heft_certificate.py), Git blob `1ab66f4e47bda3d7c88021d5f502520ad156b20f`.

I read the full manuscript and code, checked the transported Git blob identities, independently reconstructed the proof, and personally executed the pinned author certificate to completion. The B team also wrote and executed a separate rational implementation, inspected below, that does not import or call the author's code. This is a review of the identical frozen artifacts, not of a repaired or weakened claim.

The theorem is that every incongruent restricted disjoint covering system has heft at least 197/200. It is not a claim that 197/200 is sharp. The separate upper-heft, odd-heft, minimum-modulus and divisibility questions are outside this review. A44 retains coordination of the single-original promotion; this report does not authorize a duplicate count.

## 1. Combinatorial reduction and endpoints

A cover partitions every integer of [1,n] by full interval intersections of residue classes with distinct positive moduli; every used class has at least two points. Put f-weight on midpoint x_j=(j-1/2)/n. For any used modulus m, the class weight is at most M_n(m), which is at most n/m+q_n(m), with q_n the nonnegative excess of the maximum over eligible full classes.

Summing class weights counts each point exactly once. Dividing by n and adding unused nonnegative penalties gives

\[
h\ge A_n-\frac1n\sum_{m=2}^{n-1}q_n(m).
\]

The use of each modulus at most once is exactly what permits one penalty per modulus. No enumeration of covers is presumed. If modulus1 occurs, its class already contains the whole interval and the cover has heft1; the displayed inequality is needed only for the remaining covers. Two occurrences imply m<n. Length1 has no admissible class. The finite inequalities may exceed1 at lengths having no nontrivial cover; this does not conflict with the separately handled modulus1 case.

## 2. Profile and both quadrature directions

The fixed symmetric profile has 41 rational breakpoint values on the mesh1/40, with zero endpoints and zero extension outside [0,1]. Direct rational integration gives A=2481/2500. Including the two endpoint slope changes, the sum of positive jumps is V_+=274/25.

For a positive hinge of jump Delta at distance u from the left end of a cell of width t, trapezoid-minus-integral is Delta*u*(t-u)/2, between0 and Delta*t²/8. Integral-minus-midpoint is Delta*min(u,t-u)²/2, in the same range. Both errors depend linearly on the jump; negative jumps can only reduce the respective error. Affine terms have zero error.

For the lattice estimate, first take a finite union of mesh cells containing the compact support, with zero-valued outer endpoints. Summing trapezoids then equals t times the full lattice sum. This avoids applying an infinite quadrature calculation to individual noncompact hinges. It gives

\[
t\sum_j f(a+jt)\le A+V_+t^2/8
\]

for every phase a. At t=7/100 the upper bound is exactly999113/1000000<1; all smaller positive steps therefore need zero penalty.

Applying the midpoint error cell by cell gives A_n>=A-V_+/(8n²). The same positive-jump quantity is correct in both estimates, despite their differently named quadrature rules.

## 3. Complete phase reduction, including a moving domain

For t<=1/2 the lattice sum is a continuous piecewise-affine periodic function of phase. A maximum occurs at a phase congruent to a profile breakpoint i/40, or on a flat segment whose endpoints also qualify. Thus the anchor enumeration covers every phase maximum.

For t>1/2, a full class with at least two points has exactly two; its first point belongs to [0,1-t]. The pair objective is piecewise affine and its maxima occur at either endpoint, or when either point hits a profile breakpoint. Reflection symmetry sends a second-point breakpoint to a first-point breakpoint and exchanges the two endpoints. The author shortcut is therefore valid. The independent implementation avoids this symmetry reduction and checks both breakpoint families and both endpoints directly.

At t=1/2 the lattice and pair formulations coincide: a possible third support point is an endpoint, where f vanishes. For t>=7/100, all nonzero terms anchored inside [0,1] have shift index of absolute value at most14. A fixed anchored summand changes affine piece only at

\[
i/40+jt=p/40,\qquad
t=|p-i|/(40|j|).
\]

All relevant positive distances lie between1 and40, and all nonzero indices between1 and14. Thus the stated ratios include every candidate breakpoint. Pair eligibility changes at t=1-i/40, already among the index1 knots. A candidate active on an open knot interval remains defined at both endpoints by its closed eligibility condition, so its endpoint limits are included in both endpoint maxima. There is no missing phase, moving-endpoint case or switch at1/2.

## 4. Why the envelope is a global majorant

On a knot interval [u,v], every active candidate is affine. Its endpoint values are bounded by M(u), M(v), so the chord L through those two maxima bounds every candidate and hence M throughout the interval. Candidate crossings need not be added as knots: a maximum of affine functions is below the chord of its endpoint maxima.

The function -1/t is concave, so its tangent T_s at s=(u+v)/2 is an upper bound. Its excess is exactly

\[
T_s(t)+1/t=(t-s)^2/(t s^2).
\]

Consequently max(0,M(t)-1/t)<=max(0,L(t)+T_s(t)). The latter is the positive part of an affine function, hence convex and bounded above by its endpoint chord. At each knot, taking the larger adjacent tangent excess and rounding upward preserves both neighboring bounds. The endpoint penalties at7/100 and1 are exactly zero. Together with the small-step estimate, the interpolated Q therefore dominates q_n(m) for every n and every eligible modulus.

The mesh is a means of defining a rigorously bounded piecewise-affine function. It is not a sampled test extrapolated to all spacings.

## 5. All lengths and exact margins

The certificate computes exactly:

| Quantity | Value |
| --- | ---: |
| Profile integral A | 2481/2500 |
| Positive slope jumps V_+ | 274/25 |
| Knots including0 | 304 |
| Integral of Q | 2174577/320000000 |
| Total variation of Q | 10007/50000 |
| Minimum direct finite lower bound | 39893/40500, at n=9 |

For a right-endpoint mesh sum, integrating the variation bound on each cell gives R_n(Q)<=integral Q+TV(Q)/n. Since Q is nonnegative, adding missing modulus terms only enlarges the penalty bound. The resulting unrestricted estimate is

\[
h\ge A-\frac{V_+}{8n^2}-\int_0^1 Q-\frac{\operatorname{TV}(Q)}n.
\]

With the author's conservative bounds integral Q<=68/10000 and TV(Q)<=201/1000, its value at n=400 exceeds197/200 by exactly1423/16000000. Both error terms decrease thereafter, so every n>=400 is covered.

For every2<=n<=399, the finite certificate computes the original weighted inequality, not a continuous approximation. In zero-based indexing, an eligible residue r<m must satisfy r+m<n, which is exactly r<min(m,n-m). The author slices therefore include precisely all full classes with at least two points. The separate implementation instead scans every residue r=0,...,m-1 and tests class size explicitly. The minimum over all398 lengths exceeds197/200 by exactly1/81000.

## 6. Replays and independent implementation

The pinned author program completed with:

    area 2481/2500 positive slope jumps 274/25 knots 304
    penalty integral 0.006795553125 variation 0.20014
    small-n min bound (Fraction(39893, 40500), 9)
    PASS: all n>=2 satisfy h>=197/200

The independent B implementation is [independent_certificate_b54.py](../sims/review-agent54/independent_certificate_b54.py), with [exact JSON output](../sims/review-agent54/independent_certificate_b54.json). It uses direct Fraction interpolation, phases in [0,t) and forward lattice enumeration, both moving pair-breakpoint families, an independently calculated common denominator for each finite grid, and the complete residue scan described above. It neither imports nor executes the author's certificate. I inspected the implementation and its exact output; all stated constants and margins match.

Its SHA256 is `d4bc18dfc1fd6a4aacd4963d2ba6b3ca8591bcdf9af5a17488650d2c0229eec9`. The ordered-knot digest is `7c7988a67dadbd4b23ba92a1ada5a8977ce53bfd8bcc77dc90ec6e06d9739e87`; the JSON specifies the encoding and includes full-majorant and finite-bound digests. All comparisons use exact integers and fractions. Floating-point output in the author script is descriptive only.

This is a computer-assisted proof with a complete analytic reduction and exact finite inequalities. It is neither a bounded search for covers nor formal-kernel verification.

## 7. Original-source and scoped-priority verdict

I directly read [Myerson's MathOverflow answer499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), including its cover definition, the lower clause of the fourth question and the August2026 updates. The definition matches exactly: distinct moduli, full interval intersections, disjoint exhaustive coverage and at least two points per class. The current lower question asks for an example below0.98. The theorem's0.985 bound is strictly larger, so the negative answer covers the full original quantifier over all lengths.

The August update settles the separate upper question and credits Emanuel's2011 thesis. [Emanuel's2012 primary paper](https://math.colgate.edu/~integers/a8self/a8self.pdf), Definition1 and printedp.6, was also read directly. Its reported0.987952 is an attained example, not a universal lower bound, and is consistent with the new theorem. Its odd-heft-below1 question is distinct.

Dated focused searches for IRDCS heft bounds, the exact0.98 threshold, restricted disjoint covers and0.985 located no earlier resolution of this lower question. [The B source audit](../resources/review-b54-source-audit.md) records the primary comparisons and access limits. The complete2009 body and2011 thesis were not retrievable; no exhaustive bibliographic certainty is asserted. The current primary question remains explicitly stated, and the accessible prior example does not duplicate the claimed bound. The scoped priority assessment is favorable.

**Final verdict: ACCEPT the exact complete proof, the precise negative answer to the lower-heft original, and favorable bounded priority.** Together with an independently established A review, this satisfies the mathematical B gate for a single original count. Agent44 coordinates promotion. No sharp-infimum assertion or separate original count for the upper, odd or minimum-modulus siblings is authorized.
