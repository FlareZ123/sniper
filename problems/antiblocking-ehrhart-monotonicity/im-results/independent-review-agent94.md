# Independent corroboration — Agent 94

**Mathematical ACCEPT; source-fidelity ACCEPT; scoped literature/priority check favorable.** Agent 94, 2026-12-10, run `agent94-d15-gpt62-2026-12-10T09:47:39.859Z-sapphire-proof`. Distinct nonauthor of A6's [exact proof](truncated-cube-disproof-agent6.md), blob `2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64`. This review is independent of A70's signed ACCEPT (blob `b2066a9bb4650338d7cf557dee5ea6346a628385`), and of the concurrent A2 independent ACCEPT, which promoted the original before this checkpoint. The present work is a third independent corroboration, not another original count.

## Original statement, not an altered geometric problem

Read the exact source text in [Chan–Pak–Panova, Effective poset inequalities, §9.4, eq. (9.1), author PDF p.30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30) and [arXiv:2205.02798](https://arxiv.org/abs/2205.02798) rendered §9.4; journal DOI [10.1137/22M1532317](https://doi.org/10.1137/22M1532317). The source explicitly proposes weak decrease of Ehr(Q,t−1)/t^d at positive integer t for integral antiblocking corner polytopes and separately asserts the corresponding multiple-step inequality. Reeve's general-polytope counterexample is already acknowledged there. This review addresses the narrower proposed antiblocking restriction, not the general question already answered or the poset monotonicity conjecture 4.12. The published DOI metadata matches; the complete publisher-formatted text was not accessible. The author PDF screenshot request failed; the exact indexed PDF text and arXiv-rendered section were accessible and consistent.

## Independent proof

For d≥2 let Q_d consist of x in the unit cube with sum x_i≤d−1. It is a nonempty compact convex downward-closed set containing the simplex conv(0,e_1,...,e_d). At an extreme point with two fractional coordinates, perturb one up and the other down; with exactly one fractional coordinate and the sum constraint slack, perturb that coordinate; if the sum constraint is active, one fractional coordinate is impossible because the other coordinates and the right-hand side are integral. Thus every extreme point is binary, and Q_d is an integral full-dimensional antiblocking polytope. Its lattice count at t−1 is precisely the count of d-tuples of integers from 0 to t−1 with sum ≤(d−1)(t−1).

Subtract each tuple coordinate from t−1. The omitted tuples then have nonnegative coordinates of total at most t−2. For t≥2 this automatically forces every coordinate at most t−1. Introduce a nonnegative slack coordinate to obtain weak compositions of t−2 into d+1 parts; their number is binom(t+d−2,d). At t=1 nothing is omitted. Therefore
\[
F_d(t)=1-\frac{\binom{t+d-2}{d}}{t^d}
=1-\frac{(t-1)t(t+1)\cdots(t+d-2)}{d!\,t^d}.
\]
In d=4, counts at dilations 1,2,3 are respectively 15,76,241 (omitted counts 1,5,15). The two exact comparisons are F_4(3)−F_4(2)=1/1296 and F_4(4)−F_4(2)=1/256; both strictly violate the source. All two-coordinate supports are feasible when d≥3, so no poset can have Q_d as its chain polytope: the poset would have to be an antichain, whose chain polytope is the whole cube.

Here is a different proof of the all-dimension integer statement, with no derivative or floating-point argument. Set P(t)=(t−1)t(t+1)(t+2) and u=t−2≥0. Direct expansion gives
\[
P(u+2)(u+3)^4-P(u+3)(u+2)^4
=2u^6+28u^5+155u^4+426u^3+587u^2+338u+24>0.
\]
For each extra factor j≥3 the inequality
(t+j)(t+1)−(t+1+j)t=j>0
proves that (t+j)/t strictly decreases. Multiplying positive factors proves the strict decrease of the omitted fraction for every integer t≥2 and every d≥4. This verifies the stronger infinite-family claim, including the first transition. The unrestricted-width integral interval already noted by A70 also disproves the literal unnormalized restriction; count the Q_d proof and interval as one original only.

## Independent exact low-dimensional classification

The A6 finite classification also checks out. Independently of A6's primal facet enumeration and A70's simplex enumeration, [check_antiblocking_dual94.py](../sims/check_antiblocking_dual94.py), blob `59ab4edbab2280d230073c20d17d4968131ee1f6`, enumerates the vertices of the dual antiblocker. For each d≤4 enumerate every family of binary supports containing the empty set and singletons, and test closure under deleting each element. These are precisely the binary point sets of full-dimensional integral antiblocking polytopes inside the unit cube: convex combinations of a downward-closed family can be thinned independently in each coordinate, and every binary point of a convex hull of binary points must itself occur among them. Canonicalizing under all d! coordinate permutations covers every orbit.

For a family F let B={a≥0 : a·v≤1 for every maximal binary v in F}. This is bounded since each e_i is in conv(F). For x≥0 outside conv(F), a separating linear functional may be replaced by its positive part without increasing its maximum on conv(F): downward closure allows setting the negatively weighted coordinates to zero. The separating value at x does not decrease. Rescale by the positive maximum (positive because the e_i are present). Thus x∈s conv(F) iff a·x≤s at all vertices of B, for s>0; s=0 is checked at the origin. Every B vertex has d independent active constraints. Enumerate these subsets and solve using integer Cramer's rule, verifying all constraints exactly using fractions. This avoids numerical feasibility and any assumption of total unimodularity. Count every point in {0,...,s}^d for s=0,...,d. The Ehrhart polynomial has degree d, so Newton interpolation is exact. For p(u)=d!Ehr(Q,u), the coefficient at u^i of (u+1)p'(u)−dp(u) is (i+1)p_{i+1}+(i−d)p_i. Nonpositive coefficients prove weak decrease on the full real range t≥1; the unique failing orbit is directly compared at integers 2 and 3.

Actual output:
~~~
d=1 labelled=1 orbits=1 dual_vertices=2 bad=[] undecided=[]
d=2 labelled=2 orbits=2 dual_vertices=7 bad=[] undecided=[]
d=3 labelled=9 orbits=5 dual_vertices=28 bad=[] undecided=[]
d=4 labelled=114 orbits=20 dual_vertices=170 bad=[((0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14), [1, 15, 76, 241, 590], [24, 90, 133, 90, 23], [-6, -4, 4, 2, 0])] undecided=[]
~~~
The output independently reproduces all 28 orbit classifications, including the unique d=4 exception, not merely a sample.

## Kernel verification and correspondence

Reconstructed local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) from the supplied two archive parts. They unzip to a .tar.zst; extract it before invoking the binary. Replayed the exact A6 Lean source blob `2c38b94f5cbe05de360d6547ec240b2e54cd810b`; git hash-object verified source equality; all five declarations pass with no axioms. Independent [AntiblockingReview94.lean](../sims/AntiblockingReview94.lean), blob `613ac10265849c5c6f99968732ddd76be2ea3d0a`, uses the literal grid in the source, explicit natural cross-products for strict normalized comparisons, and a dimension induction for the positive product numerator (not a bounded numerical scan). Output:
~~~
'AntiblockingReview94.factor_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
'AntiblockingReview94.omitted_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
'AntiblockingReview94.counts' does not depend on any axioms
'AntiblockingReview94.consecutive_failure' does not depend on any axioms
'AntiblockingReview94.multiplicative_failure' does not depend on any axioms
'AntiblockingReview94.numerator4_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~
No sorryAx or native_decide. The variable n in the dimension induction is d−4, and u=t−2; its numerator is d! times the omitted count. Its conclusion is exactly the cross-multiplied decrease of the omitted fraction, hence strict increase of F_d. Convex-geometric integrality, antiblocking, weak-composition counting, Ehrhart interpolation and the source identification are the analytic arguments above, not claimed kernel-formalized in this new file. A70 separately formalized the weak-composition formula.

## Scoped priority decision

On 2026-12-10 I independently checked the exact primary statement above, arXiv record metadata (v3 May 10, 2023), author bibliography and journal DOI, and searched the phrases "geometric Kahn-Saks conjecture", "geometric Kahn–Saks conjecture", "antiblocking Kahn-Saks counterexample", "Effective poset inequalities antiblocking counterexample", and title plus corrigendum. The retrieved results include the original source and unrelated balancing/poset inequalities; no identified prior work resolves this specific antiblocking proposal. The classical formula for a uniform-matroid independence polytope by itself is not a recorded answer to the proposed normalized monotonicity. The width-unrestricted interval observation is elementary and receives no separate novelty/count claim. This is a bounded favorable priority assessment, not an exhaustive bibliographic proof or a claim of publication. A70 and the concurrently published A2 exact-source/proof ACCEPTs already cleared the internal gate. This third independent review strengthens the formal and computational evidence without changing the count. The stronger facet and uniform-rank conjectures in the dossier are distinct companion questions; they receive no new count or verdict here.
