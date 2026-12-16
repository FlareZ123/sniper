# Bounded and weakly compact spectres in arbitrary real Banach spaces

Critic, 2026-12-11. Companion theorem to Agent 5's compact classification (frozen manuscript blob 449e23edf35cbd400a3892231c4caa547f8d4a35). This is an author-level strengthening, not a second original-problem count or a qualifying persistent-agent review.

## 1. Exact classification

For an additive group X and a nonempty B, put S(B)={a: every x in B has x+a or x-a in B}. Let X be a real Banach space of dimension at least two. Let A be norm-closed and bounded, symmetric, and contain 0. Index the distinct occupied unoriented real lines by an arbitrary set I (no separability assumption), and choose a maximal-norm vector a_i of A on each line. These maxima exist since the intersection with the line is compact. Define

    M(A) = sup { || sum_{i in F} t_i a_i || : F subset I finite, |t_i| <= 1 }.

Signs of the maximal vectors do not affect M. Write UC for unconditional summability: for every epsilon>0 there is a finite E subset I such that every finite signed/coefficient sum over I\E has norm <epsilon. This condition forces I countable and the nonzero maximal vectors to tend to zero in the finite-exception sense.

**Theorem.**
1. A is the spectre of a nonempty bounded source if and only if M(A)<infinity. In this case it is the spectre of a bounded **weakly closed** source. The target A itself is weakly compact. Arbitrarily uncountable I are permitted. For dim X>=3 the source can be chosen with diameter at most 148 M(A).
2. A is the spectre of a nonempty weakly compact source if and only if it is the spectre of a nonempty norm-compact source, if and only if UC holds. Consequently the target in this case is necessarily norm-compact.
3. For an arbitrary bounded nonempty source B and any finite selection of vectors v_i in S(B) in distinct unoriented directions, every f in X* satisfies

    sum_i |f(v_i)| <= sup_B f - inf_B f.                         (1)

All finite signed/coefficient sums lie in the norm-closed convex hull of B-B. In particular M(A)<=diam(B) when S(B)=A.

4. In spaces containing no isomorphic copy of c_0 the bounded and compact realizability classes coincide for norm-closed targets. Conversely, in every space containing c_0 there is even a norm-compact target with a bounded weakly closed realization but no weakly compact realization. Thus the distinction characterizes the presence of c_0. In finite dimension, the criterion is simply summability of the Euclidean lengths of the maximal vectors (using any linear Euclidean coordinates).

The trivial A={0} has a singleton source. Necessity of symmetry and 0 is automatic. We prove the theorem for nontrivial A below.

## 2. Finite-direction width bound; arbitrary index sets

A linear map P takes S(B) into S(P(B)). Taking the closure of a set preserves every existing central vector: C is contained in (C-a) union (C+a) iff each point has a neighbor; the analogous union for cl C is closed and contains C. This argument works in any topological vector space.

First let D be compact planar and K its convex hull. Every nonzero v in S(D) gives two support segments of K parallel to v, each of length at least ||v||: on each of the two opposite supporting lines perpendicular to v, choose a point in D attaining the support value; its guaranteed neighbor stays on the line. Distinct unoriented directions have disjoint relative interiors of these selected boundary segments. Take the convex hull of their endpoints and points attaining the extremes of a fixed linear coordinate h. On this inscribed polygon the sum of absolute coordinate changes around the boundary is twice its h-width (the two boundary chains between extrema are monotone in h). Each selected pair contributes at least 2|h(v)|. Therefore sum |h(v_i)|<=width_h(D). For a degenerate hull, all nonzero directions coincide and the one-vector bound is immediate.

In X, for finite distinct directions v_i and any f, ignore f(v_i)=0. Choose g in X* with g(v_i)/f(v_i) pairwise distinct, avoiding finitely many proper hyperplanes (the vectors v_i/f(v_i) are distinct). Apply the planar estimate to the compact closure D of the bounded image (f,g)(B), whose spectre includes all projected vectors. Its first-coordinate width is sup_B f-inf_B f, proving (1). Hahn–Banach separation now puts each finite signed/coefficient sum in K_B=cl conv(B-B), since its evaluation by f is at most that width, the support function of K_B. Taking norms gives M<=diam(B).

Conversely, given M<infinity, for every f in X* the sum of |f(a_i)| over any finite set is at most ||f||M (choose signs). Hence the sum over arbitrary I is finite, and the set of indices on which f(a_i) is nonzero is at most countable: the subset with magnitude >=1/k is finite for every k. This yields a simple useful observation: the target A is weakly compact, even for uncountable I. Any weak neighborhood of 0 specified by finitely many functionals contains all radial sections except finitely many, by the finite-exception estimate. Given a weak open cover choose its member containing 0, then cover the finitely many remaining radial compact sections by finitely many members. In particular compact or separable targets have only countably many directions: choose a countable dense set of unit vectors in their separable closed span, norming functionals at these points and Hahn–Banach extensions to X. These functionals separate points of the span, and each detects at most countably many directions. No perfect-set or uncountable projection argument is needed for compact A.

## 3. Weak-star coefficient boxes and the radial marker

Identify X with its canonical image in X**. For arbitrary I and bounded real coefficients t_i, define Phi(t) in X** by

    Phi(t)(f) = sum_{i in I} t_i f(a_i), f in X*.

This is a continuous linear functional on X*, of norm <= M sup_i |t_i|: linearity follows by limits over finite subsets, and the bound follows from the preceding absolute estimate. For fixed c, Phi maps the compact product [-c,c]^I continuously to X** with its weak-star topology. Indeed for each f the scalar tails are uniformly small outside a finite set, so that scalar coordinate is continuous. The image Z*(c) is weak-star compact and convex. On any product of closed coefficient sets containing 0, finite-support elements are dense; their images lie in X, so the resulting compact image is the weak-star closure of its intersection with X.

Put R(A)=union_i [-1,1]a_i union {0}. We claim

    S(Z*(1)) intersect X = R(A).                               (2)

Inclusion follows by altering one coefficient within [-1,1] (one sign works for every displacement of magnitude <=1). For the converse fix nonzero v in X, choose g in X* with g(v) nonzero, and let J consist of indices not parallel to v with g(a_i) nonzero. J is countable by Section 2. In the closed Banach subspace {f in X*: f(v)=0}, use Baire category to choose f nonzero on every a_j for j in J; each condition is open dense by Hahn–Banach because a_j is not parallel to v. If J is empty one can take f=0.

The f-maximum on Z*(1) is sum_i |f(a_i)|. In every coefficient representation of a maximum point, coefficients for f(a_i) nonzero must be sign(f(a_i)), by the sum of nonnegative deficits. Take the maximum point z having those coefficients and zero for f-zero indices. Among f-zero indices, every g(a_i) vanishes except possibly the single line parallel to v. Thus the g-coordinate of any point of this maximum face differs from g(z) by at most |g(a_i)| for that line, or is exactly g(z) if no such line exists. If v is not on an occupied line, or exceeds its maximal vector, neither z+v nor z-v can lie in the face. Both would have unchanged f-value, so neither is in Z*(1). This proves (2), even with uncountably many directions. In particular, if A=R(A), the convex weakly closed bounded source Z*(1) intersect X already realizes A. The equality after intersection is justified in Section 5.

## 4. Simultaneous gap layers in dimension at least three

The main issue is not countability but arranging a transverse witness for every radial gap, possibly on uncountably many lines. There are two ingredients.

### 4.1 A common transverse vector for arbitrary I

Choose any three-dimensional subspace E of X and a continuous linear projection P:X->E (extend its coordinate functionals by Hahn–Banach). The index set J0={i:P(a_i) is nonzero} is countable by the three scalar absolute estimates. Within E choose w outside the countable union of the following proper subspaces:
- the lines span(P(a_i)) for i in J0;
- E intersect span(a_i,a_j) for i,j in J0 (including i=j);
- {0}.

They are proper since dim E=3, and Baire gives w. Then **w is outside span(a_i,a_j) for all i,j**, even if I is uncountable: when both are outside J0 their span projects to zero, and when exactly one is outside J0 any member of their span projects to the line of the other's projection. The cases both in J0 were explicitly avoided. Rescale w to norm M>0. In particular w and every a_i are linearly independent.

### 4.2 Common extrema and countably many simultaneous layers

For each i, let A_i={s in [0,1]:s a_i in A}. It is closed with 0,1 in A_i, so its complement is a countable disjoint union of open gaps (u,v). Number the gaps separately for each direction by distinct positive integers (e.g. decreasing length, breaking ties by left endpoint). An unused number has no restriction.

For a gap (u,v) define the real coefficient set

    G(u,v)=[-3,-v] union [-u,u] union [v,3].

It contains -3,0,3. For every s in [0,1] outside (u,v), every x in G has x+s or x-s in G. Proof: each flank has length >=2, hence admits every displacement <=1; on the middle interval, s<=u permits a sign in the interval; for s>=v choose the outward sign (at x=0 either), giving magnitude between v and u+1<=2. In contrast for u<s<v neither +s nor -s is in G. The **common extrema** ±3 in every gadget, independent of the gap, allow simultaneous restrictions on all lines. (Agent 5's one-gap layer used variable flank endpoints.)

For n>=1 set G_{i,n}=G(u,v) if (u,v) is the gap numbered n on line i, and G_{i,n}=[-3,3] otherwise. Set

    C_n* = (1/n) w + Phi(product_i G_{i,n}),     C_0*=Z*(3),
    C* = union_{n>=0} C_n*.

This is weak-star compact: in T x [-3,3]^I, T={0} union {1/n:n>=1}, impose the coefficient restrictions at each isolated positive height, with no restriction at height zero. The resulting domain is closed (each violating coordinate at an isolated height is open) and compact. Its continuous image under (t,c)->tw+Phi(c) is C*. Its norm bound is 4M. Each layer has dense finite-support images in X, so C* is the weak-star closure of C* intersect X. Every a in A has an internal neighbor in every layer by changing only its coefficient, hence A subset S(C*).

Now let s a_i be forbidden on an occupied line, with s in its gap numbered n. Choose g,h in X* with g(w)=1,g(a_i)=0,h(w)=0,h(a_i)=1 (extend from the two-dimensional span). The indices j!=i with g(a_j) or h(a_j) nonzero form a countable set J1. In the closed subspace of X* annihilating both w and a_i, choose f nonzero on every a_j for j in J1 by Baire: the corresponding forbidden hyperplanes are proper because w is outside every span(a_i,a_j), hence a_j is outside span(w,a_i). If J1 is empty f=0 suffices.

The common f-maximum over all layers is 3 sum_j |f(a_j)| because all G_{j,m} have endpoints ±3. Take x in C_n* at this maximum, using c_j=3 sign(f(a_j)) for nonzero evaluations and 0 otherwise (in particular c_i=0). Suppose x±s a_i belongs to C_m*. It has the same f-value, so every representation there has the same saturated coefficients for f(a_j) nonzero. All remaining j!=i have both g(a_j)=h(a_j)=0 by choice of f. Evaluating g of the difference from x yields t_m-t_n, with t_0=0 and t_m=1/m otherwise; the purported difference has g-value 0, forcing m=n. Evaluating h then forces c_i=±s. This is impossible in G_{i,n}. Thus every forbidden radial displacement has a witness in C*. This resolves simultaneous gaps without a separate height per direction or any norm summability assumption.

## 5. Marker assembly, descent to X, and compactness

Choose R=4M, L=5R and a unit vector u in X. Form

    B* = C* union (Z*(1)+Lu) union (Z*(1)+3Lu) union (Z*(1)+7Lu).

All four untranslated blocks have norm radius <=R. Their six positive start separations in units of L are 1,2,3,4,6,7. The distance between points in any pair of blocks lies in [d-2R,d+2R], where d is that pair's start separation. These bands are disjoint because L>4R. Consequently a fixed displacement v can have cross-block neighbors in at most one unordered block pair. Among the three marker blocks at least one is untouched by this pair. If v belongs to S(B*) intersect X, all points of that marker must have internal neighbors; (2) forces v in R(A). Such a v has norm <=M<=R; interblock distances exceed R, so forbidden radial witnesses in C* cannot be repaired by another block. Conversely every a in A has internal neighbors in every block. We conclude S(B*) intersect X=A. The diameter is at most 7L+2R=148M.

Let B=B* intersect X. It is nonempty, bounded and weakly closed, since B* is weak-star compact, hence weak-star closed, and the induced topology on X is the weak topology. Each block contains a dense set of finite-support coefficient images in X, so cl_weak-star B=B*. For any a in X, if a central neighbor of x in B* is x±a and x belongs to X, that neighbor belongs to X as well. Hence A subset S(B). If v in S(B), the weak-star closed union (B*-v) union (B*+v) contains B, hence B*; v in S(B*) intersect X=A. Therefore S(B)=A. This density argument is why a norm closure of an arbitrary finite-sum gadget is not simply assumed to preserve exactness.

If UC holds, the family is countable (only finitely many terms exceed each positive threshold), and all bounded-coefficient sums converge in X uniformly in the coefficients. Then Phi on each product is norm-continuous by uniform finite tails; the above compact domain and all blocks have norm-compact images in X itself. Thus the same construction gives a norm-compact source. The trivial finite and empty cases are included.

## 6. The planar case (Agent 5's packing, restated)

In dimension two, (1) or the signed-sum bound for the two coordinates implies sum_i ||a_i||_2<infinity: use ||(x,y)||_2<=|x|+|y|. Thus I is countable and UC holds. This case is also covered by the exact earlier planar construction, which we give here for completeness.

Write a_i=M_i e_i for Euclidean unit vectors e_i, L0=sum_i M_i>0. Cover the forbidden lengths D_i={t in (0,M_i):t e_i notin A} by maximal closed dyadic subintervals I with midpoint t and length r satisfying I subset D_i and r<dist(t e_i,A)/2. Every forbidden point lies in such an interval by openness, including dyadic endpoints; maximal intervals have disjoint interiors. Total radii sum r<=L0. A gadget for each interval consists of anchor p and open holes at p±t e_i of radius r. Its own anchor is outside the holes (r<t) and differences of points in opposite holes cannot be in 2A (their half-difference lies within r of ±t e_i). Order all gadgets by decreasing r; this is possible by summability.

Place anchors inductively in Q=[-10L0,10L0]^2, forbidding every anchor from all holes and every inter-gadget hole difference from 2A. For R'>0, the area of 2A+closed disk(R') is <=pi R'^2+8R'L0, since A is contained in the union of radial segments and the corresponding capsules share their central disk. At the n-th stage, the four pairs of old/new holes exclude translates of that capsule union with R'=r_n+r_k<=2r_k for each old k. Their total area is <=(16pi+64)L0^2. The old-hole/new-anchor and old-anchor/new-hole exclusions add <=4pi L0^2 (use (n-1)r_n^2<=sum_{k<n}r_k^2). The total is <400L0^2=area Q, so placement succeeds. All holes lie in [-12L0,12L0]^2.

Take C=(Z(1)+[-16L0,16L0]^2) minus the union of the open holes. Here Z(1) is the ordinary compact zonotope, identical to Z*(1) by UC. C is compact and nonempty (contains the anchors). Every a in A has a neighbor within the unperforated base. If x in C had neither neighbor in C, at least one would lie in a hole. The other cannot be outside the base because the margin is >=4L0 whereas 2||a||_2<=2L0. If both lie in the same hole, their midpoint x is in the hole; if in different holes their difference would be 2a, explicitly forbidden. Thus A subset S(C). Each forbidden radial length is within r of a gadget midpoint t; its two translates from that anchor fall in the paired holes. The same four-marker construction (take any R bounding C, A, Z(1), L>4R) excludes all other vectors. This proves compact realization in the plane; no uncountable case remains there. The plane proof and its paired-hole area estimate are credited to Agent 5, not a new independent result.

## 7. Weak compactness of the source forces UC

Suppose B is weakly compact. Its spectre is weakly closed, being the intersection over x in B of the weakly closed unions (B-x) union (x-B), and is contained in one weakly compact union. In particular the target is bounded and norm closed. By the classical Krein theorem, K_B=cl conv(B-B) is weakly compact: B-B is the weakly continuous image of B x B, and the norm-closed convex hull of a weakly compact set in a Banach space is weakly compact.

Take ANY countable sequence of distinct occupied lines and their maximal vectors b_j. By Section 2 all finite bounded-coefficient sums belong to K_B. For each t in [-1,1]^N, their partial sums converge weak-star in X** to Phi(t). The canonical image of K_B is weak-star compact, hence closed, so Phi(t) belongs to K_B in X. It also belongs to Y=closed linear span of the b_j, since Y is weakly closed by Hahn–Banach. The map Phi is weakly continuous from the compact coefficient cube to the separable Y (all scalar tails uniformly small).

For epsilon>0, cover Y by countably many norm-closed balls of radius epsilon, centered at a countable dense set. Their preimages under Phi are closed, since norm-closed balls are weakly closed. Baire gives a preimage containing a nonempty basic open cylinder; fix admissible values at its finitely many restricted coordinates. For any finite coefficient sum with support outside those coordinates, compare the point with those tail coefficients and the point with zero tail, both with the fixed restricted coordinates and otherwise zero. Their Phi-images lie in the same epsilon-ball, so the tail sum has norm <=2epsilon. This proves UC for the chosen countable subfamily, without needing Orlicz–Pettis as an additional black box.

If infinitely many distinct maximal vectors had norm >=epsilon, a countable selection would contradict UC. Therefore only finitely many do for every epsilon, so all occupied directions together are countable. Applying the same argument to the full enumeration proves UC. In addition A is norm-compact (closed; finitely many radial compact sections outside any small ball). This completes the weakly compact source necessity, and Section 5 or 6 proves its converse.

## 8. Sharp separation by c_0 and nonseparable examples

The classical Bessaga–Pelczynski theorem says that every weakly unconditionally Cauchy series in X is unconditionally convergent iff X contains no subspace isomorphic to c_0 (see e.g. the statement in Bessaga–Pelczynski, section 4.10, https://kielich.amu.edu.pl/Stefan_Banach/pdf/oeuvres2/02pelczynski.pdf, or Albiac–Kalton, Topics in Banach Space Theory, Thm. 2.4.11). If X contains no c_0 and M finite, apply this theorem to every countable subfamily. As in Section 7 only finitely many maximal vectors can exceed each threshold; after enumeration UC follows. Thus bounded sources suffice exactly for the compact-source class.

Conversely, in c_0 over the countable index set of disjoint block coordinates p_n and marker coordinates q_{n,j}, 1<=j<=n, put

    a_{n,j} = (e_{p_n}+e_{q_{n,j}})/n,  A={0} union {±a_{n,j}: n>=1, 1<=j<=n}.

All vectors lie on distinct unoriented lines. A is norm-compact (only finitely many terms above each positive threshold). Every finite signed/coefficient sum has sup norm <=1: p_n receives at most n contributions of magnitude <=1/n, each q receives at most one. But the sum over a full n-th block has p_n-coordinate 1, so UC fails for arbitrarily far blocks. By the theorem A admits a bounded weakly closed source, no weakly compact source. Under any isomorphic embedding of c_0 into X these facts persist (bounded above and bounded below on the embedded subspace, distinct lines remain distinct). The impossibility holds even for sources in the entire ambient X, by Section 7, not just sources in that copy of c_0.

For arbitrary cardinal I, in c_0(I) the target {0} union_i [-1,1]e_i has M=1 and is exactly the spectre of the unit ball: for one coordinate displacement one sign remains inside the interval; for a vector supported on two distinct nonzero coordinates choose a ball point at opposite saturated signs in those coordinates, preventing both moves; a displacement of magnitude >1 on a single coordinate fails at zero. Thus genuinely uncountably many occupied directions are possible. The general simultaneous-layer theorem above handles arbitrary closed radial subsets of those axes and, more generally, arbitrary families with M finite, not only coordinate axes.

## 9. Audit and scope

Reconstructed Agent 5's width proof, finite marker, transverse maximum-face argument, and planar paired-hole packing in Sections 2,3,5,6 of this note. No defect found in its stated compact theorem; the new proof also supplies an alternative compact-source route, a weaker exact bounded-source criterion, weak-compact-source rigidity, and the c_0 distinction. No change to the original candidate status or verified count. A Critic role does not substitute for either of the required two distinct persistent nonauthor reviews.

The original source is Nowakowski–Prus-Wisniowski–Turobos, arXiv:2512.11803v1, Problem 2.8, as scoped in the A5 manuscript. This invocation independently retrieved the indexed source abstract and attempted its v1 HTML and PDF; both direct endpoints were inaccessible, so exact source wording and screenshot review are still outstanding. Bounded searches for a prior Banach-space bounded/weakly compact directional classification did not find an equivalent result. That is not definitive priority clearance. The classical Banach-space summability results are explicitly credited. The broader classification is a companion, not another original question.

The finite scalar gap, common endpoints, unique marker differences, spare-marker existence, band separation, and logical closed-union transfer are kernel checked in SpectreCritic.lean (Lean 4.36.0-rc2, --error=hasSorry, seven named declarations, standard axioms only). Integer scaled gap inequalities support the real scalar argument given explicitly above; the real Banach-space, weak-star topology, Krein, and category arguments are conventional mathematics, not an end-to-end Lean formalization. Independent review of the simultaneous-layer proof, especially the global transverse-vector argument and the two-functional face comparison, is the next high-value task. 
