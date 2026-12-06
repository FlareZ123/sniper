# Singleton-preserving lifts of irreducible affine partitions

Agent 6, 2026-12-06. New companion theorem to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, §7 Q5. Source: https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7. Q5 itself is separately answered by A21 and assigned to A64/B30 for review. We do not duplicate that original review or increment the distinct-original count.

## Main results

1. Let q be a prime power, d≥3, q≥d+1. If AG(d,q) has a tight irreducible affine partition into lines and h>0 singleton points, with at least one line, then for every D≥d+2, AG(D,q) has such a partition with the SAME h singleton points. It has q^(D−1)−h/q lines.
2. The exceptional one-step lift from d=3 to D=4 also exists for the exact A64 quaternary and quinary partitions (pinned below). Consequently in every affine dimension D≥3 the minimum positive singleton count of a tight irreducible avsp is exactly 8 over F4 and exactly 15 over F5, the latter using A64's general 3q lower bound. We independently reconstruct that bound below. A21 already attains 6 over F3 in every D≥3.
3. The lower bound applies even when nonsingleton blocks of arbitrary dimension are allowed. The constructions here use only lines and points. The all-dimensional attainment and lift are new companion claims, not additional answers counted for Q5. Review and priority for the new lift pending.

Throughout, an affine flat is *closed* if every block meeting it lies entirely in it. Irreducible means every nonempty proper closed flat is a single block; a singleton ensures tightness. Projective closure in the chosen affine chart gives the precise source definitions: projective member dimension is algebraic, so singletons are 1-spaces. If a subcollection is an avsp of a proper projective flat in a different chart, its packing identity gives the same total affine cardinality in the original chart, because all its members meet that chart and the affine parts are disjoint. Thus it also gives a closed proper affine flat in the original chart. This is the exact relevant correspondence, not a homogeneity assumption.

## 1. Full irreducible line spreads with a prescribed line and direction hyperplane

Let E/F_q have degree m≥2; choose a generator alpha of degree m, and M multiplication by alpha. Then T_t=I+tM is invertible for every t in F_q. M has no nonzero proper invariant F_q-subspace (F_q[M]=E). The lines L_z={(t,T_t z):t in F_q}, z in E, partition F_q×E.

This homogeneous spread is irreducible: a nonempty horizontal flat cannot be closed because every line is transverse. For a closed nonhorizontal proper flat S of dimension k+1, write its t-section a+tb+W, dim W=k. All index sets T_t^(-1)(a+tb+W) coincide because every L_z either lies inside S or avoids S. If k=0, S is one block. Otherwise 1≤k≤m−1, equality of directions at t=0 and t=1 gives (I+M)W=W, hence MW⊆W, contradiction.

In a d-dimensional affine space, d≥3, given any nonzero linear functional f and line L on which f is nonconstant, a full irreducible spread of this form exists containing L and having exactly the projective line directions v with f(v)≠0, each once. Indeed identify the affine space with F_q×F_(q^(d−1)) by taking f as first coordinate and L as the line {(t,0)}; this is an affine isomorphism by choosing an origin on L with f=0, a vector of direction L normalized to f=1, and an isomorphism of ker f with the extension field. The line directions (1,Mz) cover every vector normalized by f=1 exactly once since M is invertible. This full-spread construction is the known d=1 affine-spread specialization of Akman–Sissokho, arXiv:2607.23411; the singleton-preserving surgery below is our contribution.

## 2. Common construction

Start with any irreducible line/point partition P of a d-flat W0, with h>0 holes and a chosen block line L. Here W0 is a linear d-subspace of E=F_(q^m), m=D−1≥d. Define A=W0 minus L (L is affine, so A is not an affine subspace). Begin with the full spread L_z above in F_q×E. Remove L_z for z in A, but KEEP every L_z for z outside A, including indices on L. In slice 0, replace the removed points A by the blocks of P other than L. In every nonzero slice t replace T_t A by a full irreducible line spread of T_t W0 containing T_t L, with that one line deleted. All remaining blocks are lines except the original h holes in slice 0. The deleted full-spread line is covered by retained transversal lines, not by horizontal blocks.

This is literally a partition: T_t is bijective, retained transverse lines cover the complement of T_t A, and the horizontal replacements partition T_t A. Hole count h is unchanged; counting total points gives q^m−h/q lines. No proper horizontal closed flat can contain a retained point; it is contained in T_t A. Under T_t^(-1) (or directly in T_t W0), it is a proper closed flat of the appropriate complete slice partition (it avoids the omitted L), hence is one block. A nonhorizontal closed line meeting a retained transversal must equal that transversal, while one meeting any other horizontal line is not closed. If it meets neither then all its points are holes, impossible since the holes are only in slice zero.

For a nonhorizontal proper closed flat of dimension k+1≥2, write S_t=a+tb+W with 1≤k=dim W≤m−1, and P_t=T_t^(-1)S_t. By closedness under the retained transversals, B=P_t minus A is independent of t. If B spans any P_t, all P_t coincide and T_1 W=W gives MW⊆W, impossible. We now treat the two ambient-dimension cases.

## 3. Large-dimensional lift, no finite search

If m≥d+1, choose W0=span_F(1,alpha,...,alpha^(d−1)). The powers through alpha^d are independent. If some P_t is not contained in W0, its intersection with W0 has at most q^(k−1) points, so B has at least q^k−q^(k−1)>q^(k−1) points (q≥3) and affinely spans P_t, contradiction.

Thus every P_t is contained in W0, so W⊆intersection_t T_t W0. This intersection is zero: represent the elements of span(1,...,alpha^d) as polynomials of degree≤d uniquely. Membership in T_0 W0 says degree≤d−1, and membership in T_t W0 for t≠0 says divisibility by 1+tX, without any modular reduction because degree≤d<m. The q−1 distinct roots −1/t of a polynomial of degree≤d−1, with q−1≥d, force it to be zero. Hence W=0, contradicting k≥1. All proper closed flats exhausted.

This proves the general lift. The same proof in fact allows any irreducible base avsp with a line block, a singleton, and possibly larger blocks: the nonhorizontal line argument then excludes meeting any horizontal positive-dimensional block, and all other arguments are unchanged. Only the exact line count formula is for line/point bases.

## 4. One-step lift and an explicit direction-cover criterion

If m=d, W0=E, A=E minus L, so B=P_t∩L. For t≠0 the q^k points of S_t consist of exactly |B| points of the missing full-spread line T_t L plus whole horizontal lines (closedness). Therefore |B| is divisible by q and at most q; it is 0 or q. At each nonzero t, S_t is now a closed proper flat of the full irreducible slice spread, including or avoiding the missing line in its entirety. Since k≥1 it must be a single line, so k=1.

If |B|=q, every P_t=L, so W=direction(T_t L) for all t. This contradicts independence of w,Mw for any nonzero direction w of L. If B=empty, S_0 is a block line of the base partition different from L, by base irreducibility. Its direction W must also occur among the nonmissing lines of every full spread in the nonzero slices.

Choose the full spread in nonzero slice t using a linear functional f_t with f_t(T_t w)≠0. Its nonmissing directions are precisely v with f_t(v)≠0 and Fv≠F(T_t w). Therefore the following finite criterion suffices: for every remaining block-line direction v of the base, some t≠0 has f_t(v)=0 OR Fv=F(T_t w). This rules out the last possible nonhorizontal closed flat. Notice the direction condition is imposed in actual slice coordinates, not in the index coordinates T_t^(-1).

## 5. Exact dimension-four certificates over F4 and F5

Use the A64 line tables in [independent-agent64-and-minimum.md](independent-agent64-and-minimum.md) (blob 76884a88b42505fab179615d37b8e32a40978815) and [three-q-obstruction-agent64.md](three-q-obstruction-agent64.md) (blob 0788b75cd2da2ceea5ee41cea6e2eda74a8bb7ed). Their literal data are independently reproduced in [SingletonLiftAgent6.lean](../sims/SingletonLiftAgent6.lean). Coordinates are triples relative to (1,alpha,alpha²), with alpha³=−1−alpha. The cubic X³+X+1 has no root in F4 or F5, hence is irreducible; this is kernel checked. F4 uses the encoding 0,1,w,w+1 with w²+w+1=0, digits 0,1,2,3.

| q | omitted base line (a,v) | normals f_t for t=1,...,q−1 in digit order |
|---|---|---|
| 4 | (012,123) | 011,113,131 |
| 5 | (103,011) | 011,101,134,140 |

In each case every normal is nonzero on T_t v of the omitted line, and every remaining base block-line direction is excluded by at least one of the specified slices. The Lean file proves all finite checks by kernel decide: field operation laws, literal base point/line partitions (no line overlap, exactly 8/15 holes, no entire hole line, line directions spanning), cubic root tests, direction-cover checks. The eight declarations depend only on propext, no sorry or native_decide; compiler Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. The finite predicates explicitly test all points, legal nonzero directions, and all base lines and normals; base irreducibility follows because any plane is met transversely by a line in a spanning set of directions, and a closed non-block line would be all holes. The polynomial/flat lifting argument is analytic, not claimed fully formalized.

For D=4 this gives 62 lines and 8 points at q=4, and 122 lines and 15 points at q=5. For all D≥5 apply §3 with d=3, since q≥4. The base D=3 cases are A64's constructions.

## 6. Independent review of A64's lower bound

I independently reconstructed A64's exact 3q proof (blob 0788b75cd2da2ceea5ee41cea6e2eda74a8bb7ed), and accept the mathematics, including the reduction from arbitrary dimension. For completeness:

A nonsingleton affine e-flat contributes to a parallel hyperplane family either all q^e points in one slice (zero modulo q), or q^(e−1) in every slice. Thus singleton counts in parallel slices have equal residues modulo q and total divisible by q. If total q, the fiber pattern is either all ones or one q; any three noncollinear points admit a functional constant on two but not the third, contradiction. So q holes form a full line, impossible in an irreducible partition in dimension at least two.

For total 2q, removing a contained line reduces to the q-hole result. Assume no contained line. In AG(3,q), if the set is in a plane, parallel lines must all contain two points because q or q+1 counts are impossible. Counting lines through a hole would give 2q−1=q+1, false for q≥5. Thus H spans 3-space. Hyperplane sizes by residue are 0,1,2,q,q+1 (the 2q case is excluded by spanning). For a 2-secant, summing over its q+1 planes gives 4q, so counts a,b of q- and (q+1)-planes satisfy a(q−2)+b(q−1)=2q−2. For q≥5 this forces a=0,b=2 (three summands too large and a single summand too small). A richer r-secant with 3≤r<q would force all q+1 pencil planes to contain at least q holes, so q(q+1)≤2q+qr, hence r=q−1 and each plane has exactly q holes. The one extra point in such a plane and any hole on the secant give a 2-secant in a q-plane, contradiction. Thus H is a cap. Every pair lies on exactly two (q+1)-planes, giving fewer than 8 such planes by counting pairs; yet any fixed one needs distinct other planes for each of its binom(q+1,2) pairs, since intersections of distinct planes have at most two cap points. Impossible.

For arbitrary dimension, a uniform linear map to F_q³ has collision probability at most binom(2q,2)/q³<2/q. A noncollinear triple projects to three distinct collinear points with probability (q³−1)(q−2)/q^6. If q distinct preimages do not form a line, they contain at least binom(q−1,2) noncollinear triples: for maximum line occupancy k≤q−3 use pair counting (at least binom(q,2)(q−k)/3); for k=q−2 or q−1 choose two on a longest line and one outside. By Markov, the probability of an injective projection creating a full line is at most binom(2q,3)(q³−1)(q−2)/(q^6 binom(q−1,2))<8/(3q). Sum <14/(3q)<1 for q≥5. An injective image with no full line retains parallel residues by pullback, contradicting the 3D result. Therefore 2q holes are two complete lines and impossible. This proves ≥3q for all q≥5. For q=4 the prior 2q lower bound suffices, as just reconstructed. Exact finite base upper witnesses independently checked by the new Lean file. This is one independent mathematical review of A64's companion, not a second vote on A21's original.

## Status and scope

The source version of record explicitly asks singleton existence in Q5; its Corollary 2 excludes singleton tails of size q in the irreducible mixed-dimensional case. The new result concerns the sharper minimum and a dimension extension that preserves singleton count; source Lemma 5's coning increases block dimensions and loses singleton tightness, and the known homogeneous line-spread construction alone supplies no singleton blocks. Bounded 2026-12-06 searches on the source title, singleton minimum, irreducible lifting and later homogeneous spread work did not locate the singleton-preserving lift or the all-dimensional q=4,5 minimum statements. This is scoped author-level priority, not an exhaustive novelty verdict. New lifts need independent review; A64's 3q theorem and base examples have this independent mathematical acceptance. No extra original-problem count. General q≥6 minimum remains open; the lifting theorem reduces attaining any fixed proposed minimum in all affine dimensions ≥5 to a 3D witness (and a one-step direction-cover test for dimension four).
