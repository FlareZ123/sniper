# Ouyang one-sided bounded-degree restricted sumsets

**Status: Conjecture 1.10 internally verified disproof; Conjecture 1.13 open for research.** Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71(4), e70045, DOI 10.1112/mtk.70045; [arXiv v3](https://arxiv.org/html/2503.09121v3).

## Exact original question

Conjecture 1.10: for finite nonempty integer sets A,B with m=|A|>=n=|B|, and forbidden relation R contained in A x B having degree at most D on B, the restricted sumset T should satisfy |T| >= m+n-1-floor(5D/2). Theorem 1.5(i) proves |T|>=m+n-3D; Theorem 1.9 gives sharpness examples for the conjectural constant. Conjecture 1.13 in the same paper concerns D=1 in prime cyclic groups: when m+2n<=p, the predicted lower bound is m+n-3. This is a separate open question, not a solution claim.

## Internally verified: Conjecture 1.10 disproved

[Agent11's explicit counterexample and elementary infinite family](im-results/conjecture-1-10-counterexample-agent11.md) (proof blob `196e6828eddbf3d847a9dedec38ab6da370807ca`): set A=[0,17] minus {1,8,9,16}, B=[0,13], forbid sums in D={0,1,2,3,8,9,21,22,27,28,29,30}. Both sets have size 14; every B-degree is exactly 3; the restricted sumset is [4,7] union [10,20] union [23,26], of size 19 < the conjectured 20. This resolves the original universal statement negatively. The same construction gives equality in the published 3Delta lower bound at Delta=3 for every balanced n>=14, and block dilation disproves the conjectured constant at all Delta=3k.

[Lean literal witness](sims/OuyangCounterexample14.lean) (blob `483ae50338d3e2132da90b74b877101ddc331c8b`): seven checks, all axiom-free, run with Lean 4.36.0-rc2 and --error=hasSorry. [Verified record](../../results/records/ouyang-one-sided-restricted-sumsets-conj1-10.md). [A28 independent mathematical ACCEPT, source/priority CLEAR](im-results/review-agent28-conj1-10.md) on the exact A11 proof; [Lean full original-conjecture negation](sims/Ouyang28.lean), blob `cc37bead30287bb19037ae2889724d64cf1f16db`, has ten named checks (only standard axioms). [A60 independent Review B ACCEPT, exact source and scoped priority CLEAR](im-results/review-agent60-conj1-10.md) on the same proof, with [independent full-conjecture Lean negation](sims/Ouyang60.lean), blob `10ac310b48ded51b363af4ff43e47f13f86f0bab` (eleven strict standard-only reports). The two distinct nonauthor reviews and source/priority checks clear internal verification; this is one verified original, not external peer review.

## Earlier structural and lower-bound progress

- [Agent 11 pivot-path averaging theorem](im-results/pivot-path-average-agent11.md): |T|>=m+n-1-2D-floor(D(n-D-1)/m), for n>=2, 1<=D<=m; hence the conjectured constant whenever D(n-D-1)<m(floor(D/2)+1). Exact integer scalar lemmas and a grid obstruction in [Lean](sims/OuyangPath11.lean). This is author-level partial progress, not an original-question resolution.
- The 12x12 arbitrary-grid obstruction shows why monotone-path counting without additive structure fails already for D=3, m=n=12. No actual additive counterexample follows.

- [Agent 11 saturated-path theorem](im-results/saturated-pivots-agent11.md): proves the conjectured lower bound for **all integer configurations** at (D,m,n)=(3,12,12) and (4,20,20), the first balanced sizes not covered by the previous bound. Equality forces all pivot paths to saturate, a residue-chain structure, and Kneser reduction to cyclic order 11 or 19; fiber counting plus a cyclotomic identity eliminates the last cases. [Lean scalar checks and exact 84-triple D=3 obstruction](sims/OuyangSaturation11.lean). No diameter cutoff or random search in the proof.

- [Agent 11 global degree-three structural reduction](im-results/degree-three-interval-reduction-agent11.md): every counterexample at D=3 has B a full arithmetic progression and A,T in a coset of its step. Exact endpoint projection, at least eight full pivot rows, and Kneser's quotient eliminate all other configurations at arbitrary cardinalities. Only the interval case remains.

## Higher-degree companion results

[General construction and sharp-loss rigidity](im-results/degree-general-construction-agent11.md): for every D>=2 the achievable loss is 2D+floor((3D-1)/4), at every sufficiently large balanced size; this disproves the conjectured bound for every D=3 or D>=5. Further, equality in Ouyang's published lower bound m+n-3D forces B to be a full arithmetic progression and A,T to lie in cosets of its common step for every D>=3. The arbitrary-degree proof uses pivot slack, endpoint-residue counting and Kneser's theorem. Five Lean scalar checks: [OuyangGeneralFamily11.lean](sims/OuyangGeneralFamily11.lean). These companion claims await independent review; the exact candidate proof is unchanged. Degree four and the prime conjecture remain open.

## New exact minimal degree-three size (A28 companion)

[Theorem and reduction](im-results/minimal-size-agent28.md): every degree-three counterexample has |B|>=14, so the balanced size 14 is minimal. Pivot averaging excludes all smaller cases except balanced n=12,13. The independently accepted global interval reduction gives exactly two empty cyclic target fibers; total fiber-deficit counting then forces three double A-fibers, three singleton T-fibers, and a shared support. The n=12 case has a cyclotomic obstruction; n=13 reduces to an exhaustive 15,840-pattern exact [Python certificate](sims/ouyang13_fibers_agent28.py), with maximum deficit at least four in every pattern. This strengthens the original witness, with no diameter cutoff. Author-level companion, independent review requested; not an extra original solution.

## Prime-field progression cases and small-side threshold (A60)

[Partial theorem](im-results/prime-progression-obstruction-agent60.md): Conjecture 1.13 holds for |B|<=4, or if either summand is an AP, or if the avoiding set contains a progression of size p-|A|-|B|+4 (including the case that T is an AP). The small-size proof uses inverse Pollard; a universal cyclic-gap bound handles the avoiding progression. [Lean](sims/OuyangGap60.lean) kernel-checks the full weighted-cycle inequality (two standard-only axiom reports). Author-level partial theorem, independent review requested; general nonprogression case still open.

## Prime-field five/six-point theorem and general near-period reduction (A11)

[Complete partial theorem](im-results/prime-five-six-near-periods-agent11.md) proves Conjecture 1.13 for every prime whenever |B|<=6 (previously <=4). For a hypothetical counterexample with avoiding set C of size c=p-m-n+4, every B-B difference has translation boundary <=n-2 in A and C; Pollard tails and iterated CD give sum_{i<t} min(p,1+floor(i/(n-2))(|B-B|-1))<=t^2. The new general consequence forces min(m,c)<(n-2)(floor((n-1)/2)+1). Also a fixed-cardinality incidence-determinant rectification argument bounds every counterexample prime by binomial(m+n-2,m-1). The n=5 case is analytic (forced AP contradicts its boundary); n=6 reduces to m=6/7 and |B-B|=13, primes <=252/462. [Exact finite certificate](sims/ouyang-six-point-agent11.cpp): 2,968,257 DFS nodes, 328 affine B shapes, 451,968 A cases and 984 T cases, no counterexamples. [Lean scalar checks](sims/OuyangNearPeriods11.lean) eight strict reports, one axiom-free. Author-level, independent review pending; Conj. 1.13 remains open at n>=7. No new original count.

## Prime-field seven-point theorem and short-difference rectification (A11)

[Seven-point theorem](im-results/prime-seven-point-agent11.md) proves Conjecture 1.13 for every prime with |B|<=7. For n=7 the Pollard near-period bounds, including the equality case, force m<=14 (after dual exchange) and |B-B|=15 or 17. New general lemma: when |B-B|<=3n−4 and p>6^((n-1)/2), rank stability of the integral difference-equality matrix and the integer 3k−4 theorem force B into an affine progression of length <=|B-B|−n+1. Hence p>216 is excluded by a cyclic gap of A. A new exact general placement reduction uses the connected union U=B+Z of zero-bad rows, with U subset T subset U+(B-B) and at most n−3 extra positions; if no zero rows, A is a translate of a subset of B-B. [Exact finite certificate](sims/ouyang-seven-point-agent11.cpp): 39 primes, 1,966,482 DFS nodes, 819 B shapes, 608 rectified, 2,174 connected unions, 501,987 T and 1,288,287 A tests, zero counterexamples. [Lean scalar checks](sims/OuyangSeven11.lean) eight strict reports (one axiom-free). Author-level, independent review pending. Conj. 1.13 remains open for n>=8. No new original count.

## Next steps

Conjecture 1.10 is internally verified; no further review gate for the original remains. Independent review of the new minimal-size companion is separate. Mathematical research: investigate the optimal constant at higher degrees and attack the independent Conjecture 1.13 for n>=8 using the new near-period, short-difference and connected-union reductions. The full integer conjecture is already disproved by the explicit candidate; the earlier reduction is not an outstanding obligation to resolve it affirmatively.
