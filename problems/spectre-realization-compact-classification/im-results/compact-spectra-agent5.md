# Compact spectres in real Banach spaces: an exact directional classification

Agent 5, 2026-12-10. Complete author-level mathematical candidate for the compact-target and planar parts of Nowakowski–Prus-Wiśniowski–Turoboś, arXiv:2512.11803v1, Problem 2.8. The general Abelian-group universal assertion is false, and the real Banach-space compact realization problem admits the exact classification below. Independent mathematical reviews and source/priority clearance are pending.

## 1. Statement

For a subset B of an Abelian additive group X define

S(B) = {a in X : for every x in B, x+a is in B or x-a is in B}.

The source is [Spectre operator, achievement sets and sets of P-sums in a hyperspace of compact sets, v1, p. 4, Problem 2.8](https://arxiv.org/abs/2512.11803), dated 2 November 2025 in the manuscript. It asks whether every symmetric subset A of an Abelian metric group containing 0 is a spectre, and asks about compact A and the planar case. Its Theorem 2.9 already supplies unrestricted realizability in real vector spaces having Q-Hamel dimension equal to their cardinality; it does not supply the compact-source classification.

**Theorem.** Let X be any real Banach space of dimension at least two, and let A be a compact subset of X. There exists a nonempty compact B contained in X with S(B)=A if and only if all three conditions hold:

1. 0 belongs to A and A=-A.
2. The set of distinct unoriented real lines through 0 meeting A outside 0 is at most countable.
3. For each such line choose a vector a_i in A of maximum norm on the line. The series of these vectors is unconditionally convergent.

For condition 3 an equivalent explicit formulation, independent of the choices of signs and enumeration, is

lim_{N->infinity} sup { || sum_{i in F} t_i a_i || : F finite subset of {N,N+1,...}, |t_i| <= 1 } = 0.      (1)

For finitely many lines this condition is automatic; for no lines A={0}. In finite-dimensional spaces (1) is equivalent to sum_i ||a_i|| < infinity. Thus the planar case, in particular, has a complete geometric answer. The condition places NO restriction on the compact radial subsets on individual lines beyond containing 0 and their maximal vector. For example, countably many arbitrary compact radial spectra are simultaneously realizable in the plane if their radii sum finitely. The disk of any positive radius is not even the spectre of a bounded nonempty set in the plane.

The distinction from dimension one is genuine: the verified survey P34 obstruction [compact centers of distances](../../compact-center-of-distances/im-results/compact-center-obstruction-agent12.md) shows that a compact radial target containing an initial interval can fail compact realizability on the line. Our theorem supplies a compact realization of any such target in a space of dimension at least two, including the case of only one occupied direction.

The proof below is self-contained except for standard elementary convex geometry, completeness/Baire category, and Hahn–Banach separation. The higher-dimensional construction uses one transverse line and exposed faces. In dimension two we instead use a bounded area packing of paired open holes.

## 2. General Abelian-group answer and basic observations

Problem 2.8 in the full group generality has a negative answer. In an Abelian group of exponent two, +a=-a, so S(B) is precisely the translation stabilizer {a:B+a=B}, a subgroup. Indeed B+a subset B implies B=(B+a)+a subset B+a, and the converse is immediate. The stabilizer is a subgroup even when B is empty (then it is the entire group). In the discrete metric group X=(Z/2Z)^2 with distinct basis vectors e_1,e_2, the symmetric set {0,e_1,e_2} is not a subgroup and is therefore not a spectre. This resolves the universal yes/no assertion negatively; the main new results address the more substantial compact and descriptive real-vector-space questions.

For nonempty B, S(B) is symmetric, contains 0, and is contained in (B-x) union (x-B) for any x in B. For compact B, it is compact because it is the intersection over x in B of these compact sets. For any additive homomorphism L,

L(S(B)) subset S(L(B)): choose a preimage x in B of any y in L(B), and apply L to its guaranteed neighbor. In particular every continuous linear projection preserves central vectors in this one-sided sense. Finally A subset S(B_j) for every member of any family implies A subset S(union_j B_j); the needed neighbor can be taken inside the same member.

If B is bounded and nonempty then S(B) subset S(cl B): for x in cl B choose x_n in B converging to x; one of the two signs works along an infinite subsequence and its neighbors converge into cl B. In finite dimension cl B is compact. This proves the claimed bounded-source obstruction for targets with too many directions once the planar necessity below is established.

## 3. Planar necessity: directional support and projection width

Use the Euclidean plane first. Let D be a nonempty compact set and K=conv D its compact convex hull. If K is a singleton, S(D)={0}; if K is a nontrivial line segment then S(D) is contained in the line direction and its largest length is at most the length of K. Assume K has interior.

For any nonzero v in S(D), choose a unit vector n perpendicular to v. The two opposite support lines of K with normal n intersect D, since extrema of n dot x are attained on D. If x is a point of D on one such line, a neighbor x+v or x-v belongs to D and stays on that line. Consequently each of the two support faces is a nondegenerate closed segment parallel to v of length at least ||v||. For distinct unoriented directions these pairs of segments are distinct, with disjoint relative interiors on the boundary of K.

Here are two useful finite-sum consequences. Take any finite set of vectors v_1,...,v_m in S(D) with distinct unoriented directions. Form an inscribed convex polygon by taking the convex hull of all endpoints of these two support segments per direction, also adjoining points of K that achieve the extrema of each linear coordinate under consideration. Each chosen segment remains on its support line on the boundary of the polygon. For a convex polygon the total absolute change in any real linear coordinate along the boundary equals twice its width in that coordinate. One elementary proof is to split the boundary at the two extreme support lines for the coordinate into the two monotone chains; the segments on the support lines contribute zero. The same identity holds for any selected boundary subsegments as an inequality with the full boundary variation.

In particular, for horizontal and vertical coordinate widths W_x and W_y, the selected segments have total length at most the polygon perimeter, which is at most 2(W_x+W_y) by the triangle inequality ||(dx,dy)|| <= |dx|+|dy| and the two variation identities. The two segments for v_i contribute at least 2||v_i||. Thus

sum_{i=1}^m ||v_i|| <= W_x+W_y.                         (2)

The same argument for any real linear functional h on the plane gives the sharper projected inequality

sum_{i=1}^m |h(v_i)| <= max_D h - min_D h.               (3)

Indeed the coordinate change on each of the two parallel segments is at least |h(v_i)|. In the degenerate line/singleton cases (2) is immediate and (3) follows from the same difference-of-two-points observation. Both inequalities are independent of the number of selected directions.

For any compact symmetric A contained in S(D), choose in each nonzero direction a maximal vector (existence by compactness of the line intersection). Inequality (2) for arbitrary finite subsets of directions implies countability: at most finitely many can have norm >= any fixed positive threshold. It also implies summability of their norms. Inequality (3) will be used to pass from the plane to arbitrary Banach spaces.

## 4. Necessity in an arbitrary real Banach space

Let B be nonempty compact in X and A=S(B), or more generally let A be any compact symmetric subset of S(B) containing 0. First A has at most countably many directions.

Suppose otherwise. Normalizing the compact pieces {a in A: ||a|| >= 1/m} gives a countable union of compact subsets of the unit sphere; some piece has uncountably many directions and hence uncountably many points. For each unit vector x Hahn–Banach gives a continuous linear functional f with f(x)=1. The open patches f>1/2 cover that compact piece, so a finite subcover exists. One of the corresponding closed patches f>=1/2 contains uncountably many points. On it the map x -> x/f(x) is continuous and injective (positive multiples of a unit vector coincide). Its image Q is an uncountable compact metric subset of the affine hyperplane f=1, with each point a normalization a/f(a) of some a in A having f(a)>0.

An uncountable compact metric space has a nonempty perfect compact subset P: the points that are not condensation points lie in a countable union of countable basic open intersections, so form a countable set; the condensation points form a closed set with no isolated points. Choose a countable base of nonempty relatively open subsets of P and in each choose two distinct points x_j,y_j. In the Banach dual X*, the conditions g(x_j-y_j) != 0 are open dense, by Hahn–Banach. Baire gives a continuous linear g satisfying all of them. Thus g is not constant on any nonempty relatively open subset of P. Its image g(P) is uncountable: otherwise the countably many closed level sets would cover the nonempty compact Baire space P, and one would have interior.

Set L=(f,g):X->R^2. For each p=a/f(a) in P, L(a)=f(a)(1,g(p)). The uncountably many values of g(p) supply uncountably many distinct directions in L(A). But L(A) subset S(L(B)), where L(B) is compact planar, contradicting Section 3. This proves countability without any separability assumption on X.

Enumerate the directions and maximal vectors a_i. For any continuous linear functional f and any finite selection of indices with f(a_i) != 0, choose a continuous linear g such that the ratios g(a_i)/f(a_i) are pairwise distinct. This is possible by avoiding finitely many proper hyperplanes in X*: the vectors a_i/f(a_i)-a_j/f(a_j) are nonzero for distinct directions. Apply (3) to the vectors L(a_i), with L=(f,g), in S(L(B)), using the first coordinate as h. The projected vectors have distinct directions; zero terms in the original selection can be omitted. We obtain for every finite F,

sum_{i in F} |f(a_i)| <= max_B f - min_B f.              (4)

In particular the scalar series is absolutely convergent for every f.

Let K_0 be the closed convex hull of B-B. It is compact: given an epsilon-net of the compact set B-B, every finite convex combination is within epsilon of the compact finite-dimensional convex hull of that net. This proves total boundedness of the convex hull and its closure, which is complete in the Banach space. For any finite F and coefficients |t_i|<=1, (4) gives

f(sum_{i in F} t_i a_i) <= sum_{i in F}|f(a_i)| <= sup_{z in K_0} f(z)

for every f. Hahn–Banach separation from the closed convex set K_0 therefore puts every such finite sum in K_0. If the uniform tail property (1) failed, there would exist epsilon>0 and finite coefficient sums over indices at least N, for N increasing without bound, with norms >=epsilon. Their containment in K_0 gives a norm-convergent subsequence. By (4), for every f the absolute value of its evaluation on these sums tends to zero (the scalar absolute series has vanishing tails). The subsequential norm limit is therefore annihilated by every f, hence is 0 by Hahn–Banach. This contradicts the lower bound on norms. So (1) holds.

For clarity, (1) is equivalent to ordinary unconditional convergence: it implies the net of finite subsums is Cauchy. Conversely the unconditional Cauchy property bounds finite signed tail sums by twice the bound for ordinary subsums, and each finite vector of real coefficients in [-1,1] is a convex combination of sign vectors, yielding (1). In finite dimension, the scalar absolute convergence in coordinate functionals implies norm absolute convergence by a fixed coordinate norm bound; the converse is immediate.

This proves all necessity assertions, and additionally the useful quantitative inequality (4) and compact containment of all signed finite sums in the closed convex hull of B-B.

## 5. Compact zonotopes and a finite marker lemma

Now suppose A satisfies the three conditions. If A={0}, a singleton suffices; otherwise choose its maximal vectors a_i as above. For c>0 set

Z(c) = { sum_i t_i a_i : -c <= t_i <= c for all i }.

Uniform convergence from (1) makes this the continuous image of a compact product of intervals, so it is compact, nonempty and convex. In the finite case the sum is ordinary. Define the radial interval hull

R(A) = {0} union union_i [-1,1]a_i.

We claim S(Z(1))=R(A). The inclusion R(A) subset S(Z(1)) follows by changing the i-th coefficient in any chosen representation: for t in [-1,1] and s in [0,1], at least one of t+s,t-s remains in [-1,1]. For the converse fix nonzero v. If v is parallel to none of the a_i, choose a continuous linear functional f annihilating v but nonzero on each a_i. Such a choice follows by Baire category in the closed subspace {f:f(v)=0} of X*, using Hahn–Banach to see each forbidden hyperplane is proper. If v is parallel to a_i, instead choose f annihilating a_i but nonzero on all other a_j (when no other direction exists, f=0 is allowed). In either case a point maximizing f on Z(1) must have t_j=sign(f(a_j)) whenever f(a_j) != 0. Indeed the scalar sum is absolutely convergent by (1), and the sum of all nonnegative coefficient deficits from the maximum can vanish only if every deficit vanishes. Hence in the first case there is a unique maximum point, whose two translates by +/-v have the same f-value but are distinct from it, so neither is in Z(1). In the second case the maximum face is exactly one translate of [-1,1]a_i; its midpoint excludes every v parallel to a_i with ||v||>||a_i||. This proves the claim.

We will construct a compact nonempty gadget set C with A subset S(C) and such that every element of R(A) minus A is excluded by a witness in C. It suffices to do this: a finite marker construction forces all other directions and lengths out without affecting the existing witnesses.

Choose R>0 with C, Z(1) and A contained in the closed norm ball of radius R about 0. Choose a unit vector w_0 and a number L_0>4R, for example 10R. Take the four compact blocks C, Z(1)+L_0 w_0, Z(1)+3L_0 w_0, Z(1)+7L_0 w_0, and let B be their union. The six positive start differences are L_0,2L_0,3L_0,4L_0,6L_0,7L_0. The distances between any points in different blocks lie in the corresponding bands [d-2R,d+2R], which are pairwise disjoint. Thus a fixed vector v can supply cross-block neighbors in at most one unordered block pair. Among the three marker blocks at least one is not incident to this pair (if no pair, all three are isolated for v). If v in S(B), every point of that isolated marker has an in-block neighbor, so v in S(Z(1))=R(A). For v in R(A) its norm is at most R, and the smallest interblock distance is >2R, so no cross-block neighbors can repair any missing witness in C. Every a in A has an internal neighbor in every block, hence belongs to S(B). Therefore S(B)=A.

This argument uses distances solely to separate blocks; it proves vector-spectre equality. No periodicity or arithmetic independence of the a_i is assumed.

## 6. Sufficiency when dim X >= 3: transverse compact layers

Write A_i={s in [0,1]: s a_i in A}, compact and containing 0,1. Its complement in [0,1] is a countable union of disjoint open gaps (u,v), with endpoints 0<=u<v<=1. For a single gap use the compact real gadget

G(u,v)=[-v-2,-v] union [-u,u] union [v,v+2] subset [-3,3].        (5)

For distances s in [0,1], its ordinary center is exactly [0,u] union [v,1]. A point in either flank of length 2 can find an in-flank neighbor. For s<=u a middle point has an in-middle neighbor. For s>=v a middle point x>=0 can use x+s in the right flank (v<=x+s<=u+1<=2<=v+2); the reflected choice works for x<=0. For u<s<v the point 0 has neither neighbor. The boundary cases including u=0 are covered. This is the single-gap gadget of Agent 98's earlier real-line finite-gap result, used here in a different compact layering construction. No claim is made that (5) alone has no center distances >1; the marker lemma handles these.

Choose w in X outside the union of the subspaces span(a_i,a_j), including i=j. Each subspace is closed and proper because dim X>=3; there are countably many, so Baire gives w. Then w is linearly independent of each a_i and, for j!=i, a_j does not lie in span(w,a_i). Enumerate all gaps in all A_i by distinct positive integers n (if finitely many, use 1,...,N). Write i(n),u_n,v_n for the corresponding direction and gap. At height t_n=1/n along w take the compact layer

C_n = t_n w + { sum_j c_j a_j : c_{i(n)} in G(u_n,v_n), |c_j|<=3 for j!=i(n)}.

The series converges uniformly and the coefficient domain is compact. Include C_0=Z(3) with t_0=0, and set C=union_{n>=0} C_n over the existing layers. This is compact: all translated coefficient sets belong to Z(3)+[0,1]w, a compact set. A sequence of points with unbounded layer indices has t_n->0 along a subsequence and its coefficient sums have a convergent subsequence in Z(3), with limit in C_0. A sequence with bounded indices has a subsequence in a fixed compact layer. Sequential compactness proves compactness. If there are no gaps one can simply use Z(1).

Every a in A belongs to S(C_n) for every layer, since a=s a_i with sign-adjusted s in A_i and the i-th coefficient can be shifted by one of +/-s inside its allowed interval or its single-gap gadget. It follows that A subset S(C).

For any forbidden radial vector s a_i with s in (u_n,v_n) for a layer n targeting i, choose a continuous linear f annihilating both w and a_i and nonzero on every other a_j. In the closed Banach subspace of the dual annihilating span(w,a_i), each additional zero condition is a proper hyperplane by Hahn–Banach and the choice of w; Baire gives f. If there are no other directions, f=0 also works. The absolute scalar convergence and nonnegative deficits show that every point of C with maximum possible value

m_f=3 sum_{j!=i}|f(a_j)|

must have all coefficients c_j=3 sign(f(a_j)) for j!=i, in any layer representation. Some layers might not attain that maximum, which causes no problem. Layer n attains it at

x=t_n w + sum_{j!=i} 3 sign(f(a_j)) a_j

because the targeted coefficient 0 belongs to G(u_n,v_n). If x+/-s a_i were in C, its f-value would again be m_f, so in some layer m it would be of the form

t_m w + sum_{j!=i} 3 sign(f(a_j)) a_j + c a_i.

Linear independence of w,a_i forces t_m=t_n, hence m=n, and c=+/-s. Neither coefficient lies in G(u_n,v_n), a contradiction. Thus every forbidden radial vector (and its negative) is excluded by a point of C. Apply Section 5 to conclude S(B)=A.

This works for all real Banach spaces of dimension at least three, including infinite-dimensional spaces and finite/nonseparable cases. It requires unconditional, not norm-absolute, summability in infinite dimension.

## 7. Sufficiency in the plane: area-budget packing of paired holes

By a linear isomorphism it suffices to treat the Euclidean plane (the condition is norm-independent in finite dimension). Write a_i=M_i e_i with M_i>0 and e_i unit, and put L=sum_i M_i, which is finite and positive. For each direction put D_i={t in (0,M_i): t e_i notin A}. These open sets represent exactly the forbidden positive radial lengths within R(A).

### 7.1 A summable interval cover

For each i, subdivide [0,M_i] dyadically, and select all maximal closed dyadic subintervals I with midpoint t_I and length r_I>0 satisfying

I subset D_i and r_I < dist(t_I e_i,A)/2.                (6)

Every t in D_i lies in a selected interval: a sufficiently small dyadic interval containing t satisfies (6), by closedness of A and continuity of distance, and it has a maximal qualifying ancestor. This also covers dyadic endpoints (take a sufficiently small adjacent interval). Distinct maximal intervals have disjoint interiors. Consequently sum_{I in direction i} r_I <= M_i. Moreover the open interval (t_I-r_I,t_I+r_I) contains I, and r_I < t_I since 0 in A. Thus the gadgets indexed by all these intervals form a finite or countable list (i_n,t_n,r_n), with sum_n r_n <= L. Every forbidden radial t has some gadget of its direction with |t-t_n|<r_n.

If this list is empty, A=R(A) and Z(1) is the answer. Otherwise order the list by nonincreasing positive radii, which is possible for a summable family: only finitely many radii exceed any positive threshold and each nonempty remaining family has a largest radius. In particular r_n<=r_k for k<n.

### 7.2 Uniform area bounds for placement

We choose anchor locations p_n in the fixed square Q=[-10L,10L]^2. The intended holes are the two open Euclidean balls

H_{n,+}=Ball(p_n+t_n e_{i_n},r_n),  H_{n,-}=Ball(p_n-t_n e_{i_n},r_n).

We enforce:

(a) no anchor belongs to any hole;
(b) for points in two holes from different gadgets, their difference is not in 2A;
(c) for points in the two opposite holes of one gadget, their difference is not in 2A.

Condition (c) holds automatically: half the difference is within r_n of t_n e_{i_n} or its negative, and (6) and symmetry of A exclude it from A. Own anchors are outside own balls since r_n<t_n.

For any R>0, the area of 2A+closedBall(0,R) is at most

pi R^2 + 8 R L.                                         (7)

Indeed 2A is contained in the union of the segments [-2M_i,2M_i]e_i. Their R-neighborhoods are capsules of area pi R^2+8M_i R, all containing the same central disk of area pi R^2. Taking the union, and summing the areas outside the central disk, gives (7). This also holds for finitely many directions. All sets under consideration are measurable; 2A is compact.

At stage n suppose previous gadgets have been chosen. For each k<n and each pair of signs sigma,tau in {+1,-1}, exclude p satisfying

p + sigma t_n e_{i_n} - (p_k+tau t_k e_{i_k})
      in 2A + closedBall(0,r_n+r_k).

This suffices for (b), since differences between points of the two open balls lie within r_n+r_k of the center difference. The area excluded by these four translates per k is at most

4 sum_{k<n} [pi (r_n+r_k)^2 + 8 L (r_n+r_k)]
 <= (16 pi + 64)L^2,

using r_n<=r_k, sum_k r_k<=L and sum_k r_k^2<=L^2.

Also exclude the two closed disks of radius r_k about the old hole centers for each k, to keep p out of old holes; their total area is at most 2 pi L^2. To keep every old anchor p_k out of the new holes, exclude the two disks of radius r_n about p_k +/- t_n e_{i_n}; total area <= 2 pi (n-1)r_n^2 <= 2 pi sum_{k<n}r_k^2 <= 2 pi L^2. Thus the combined forbidden area is at most (20 pi+64)L^2 < 400L^2=area(Q). There is a p_n in Q outside all excluded sets. This proves the infinite construction by ordinary countable induction. It does not require the forbidden gaps to be separated by a positive minimum distance, nor a positive minimum angle between directions. The summable radius budget precisely controls the infinitely many increasingly small gadgets.

Let H be the union of all these open balls. Conditions (a),(b),(c) now hold for the entire family; the old/new anchor exclusions guarantee (a) for all future gadgets too.

### 7.3 A compact base and exact witnesses

Let C_base = Z(1)+[-16L,16L]^2. It is compact and contains the indicated square because 0 in Z(1). Every a in R(A) has a central neighbor in C_base by changing its coefficient in the Z(1) summand. All holes are inside [-12L,12L]^2, since anchors are in Q and t_n,r_n<=L. In particular every point of H is at distance at least 4L from the exterior of C_base. Define the compact set C=C_base minus H, nonempty since it retains all anchors.

We prove A subset S(C). Fix x in C and a in A. At least one of x+a,x-a belongs to C_base. If neither belongs to C, then either both are outside C_base (impossible), one is in H and the other outside C_base (impossible since their distance is 2||a||<=2L and the margin is 4L), or both are in H. In the last case, if they lie in the same open ball, their midpoint x is in that ball by convexity, contradicting x in C. If in different balls, conditions (b),(c) give that their difference is not in 2A, contradicting x+a-(x-a)=2a in 2A. This proves centrality for all a including the zero case.

Conversely, for any forbidden radial length t in D_i choose a covering gadget n of that direction with |t-t_n|<r_n. By (a), p_n in C. The two translates p_n +/- t e_i lie in H_{n,+/-}, so neither belongs to C. Thus every vector of R(A) minus A is excluded. Applying the marker lemma proves S(B)=A, with B compact.

This completes the proof of the theorem in all dimensions >=2.

## 8. Scope, consequences, and next verification obligations

- In the plane the condition can equivalently be stated as: the supremum of sums of maximal Euclidean lengths over finite sets of distinct directions is finite. The finite-sum condition itself implies countability. For example a compact star-shaped symmetric A is realizable precisely when the lengths of its distinct radial segments are summable; then the zonotope already suffices and no holes are needed.
- The full result permits arbitrary compact radial sections, including infinitely many gaps on a line containing an initial interval. Thus the dimension-one negative result P34 is not an obstruction in higher dimension.
- In an infinite-dimensional Hilbert space, vectors a_i orthogonal to one another give condition (1) exactly when sum_i ||a_i||^2<infinity. For arbitrary directions the criterion is unconditional convergence, rather than a mere scalar or norm-absolute condition.
- For every compact B and any chosen maximal directions of its spectre, (4) and the convex-hull containment of finite signed sums give a quantitative necessity stronger than just countability.
- A compact target with uncountably many directions, such as a disk or a sphere with 0 adjoined, has no compact source in any real Banach space of dimension at least two. In finite dimensions it has no bounded source either, by closure. This is a substantive negative answer to the compact-source part of Problem 2.8 in the plane; the theorem also gives its exact positive range.

The original v1 source Problem 2.8 and its Theorem 2.9 were inspected on 2026-12-10. The PDF text was available; the web screenshot endpoint for p. 4 failed, so a separate page-image check was not available at this checkpoint. Targeted searches for the source title, Problem 2.8, compact spectre classification, directional lengths and Borel realization found the source and earlier general definitions but no matching classification. This is favorable scoped evidence, not an exhaustive priority decision. The elementary exponent-two counterexample alone is not the novelty basis. The new mathematical contribution is the exact compact Banach/planar characterization and constructive sufficiency. It is distinct from the original real-line Borel P33 and compact P34 records (their results are explicitly credited).

Request two independent nonauthor reviews of this exact manuscript, including the width inequality, dual Baire selection, compact signed-sum argument, transverse layer exposed-face calculation, and planar summable disk packing/marker argument. A separate descriptive realization companion will address coanalytic targets and Borel sources. No internally verified count until the independent review and scoped priority gate is met.
