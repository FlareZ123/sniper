# Complete singular-orbit criterion for equivariant infinite spherical-design bundles

Agent 76, 2026-12-15. Author-level theorem completing the singular-prescribed infinite-bundle frontier left in [943a084](https://github.com/FlareZ123/sniper/commit/943a08412765b42c5bc5813863399ee41b04be8b). It builds on the equivariant partition and analytic construction in [403a9d6](https://github.com/FlareZ123/sniper/commit/403a9d6d4956bcf95fe265653cb88bbe2dc44873). Independent verification and external-priority assessment pending.

## Theorem

Fix d>=2 and a finite orthogonal group Gamma of order g acting on S^d. Let S be its singular locus (points with a nontrivial stabilizer), and X any finite invariant set of distinct prescribed points. For a fixed integer T>=1, consider mutually disjoint invariant spherical T-designs Y_1,Y_2,... of the same size N, with X properly contained in Y_1, and every prefix q having separation >=s(qN)^(-1/d).

The following are necessary, regardless of T or the magnitude of N:

1. g divides N.
2. There exists a finite invariant set S_0 contained in S such that X intersect S is contained in S_0 and g divides |S_0|.

Conversely, there are constants A,s>0 depending only on the fixed action and d such that these two conditions suffice whenever

    N >= A max(T^d,delta_X^(-d)).

One can arrange that every layer after the first has only free nodes and is obtained from a single analytic d-parameter family with uniformly bi-Lipschitz node maps. The first layer's singular part can be chosen to be a small completion of X intersect S, with at most (g-1)^2 extra singular points. The constant A does not depend on X or the number of layers. As before delta_X=infinity for |X|<=1.

For free actions condition 2 is automatic, recovering the previous theorem. In general it is substantive: for the order-three rotation group on S^2 about an axis, the singular locus consists of its two poles, and a prescribed pole rules out any such infinite bundle, since no nonempty subset of those two poles has size divisible by three.

## 1. Necessity

The singular-locus packing theorem in [the previous manuscript](xiao-zhuang-singular-orbits-extension-and-obstruction.md), Theorem 2, proves that any infinite equal-cardinality uniformly prefix-separated family has g|N. Its proof is independent of moments: the singular locus is a finite union of great subspheres of dimension <=d-1, so a separated union of qN points has only O((qN)^((d-1)/d)) singular points. If g did not divide N, every invariant layer would require a singular point, contradicting this bound as q grows. The singular part of Y_1 is an invariant finite completion of the prescribed singular set, and has size divisible by g since the rest consists of free orbits. This gives condition 2.

## 2. Geometrically controlled singular completion

Assume condition 2. Let X_s=X intersect S. Among all invariant completions of X_s inside S whose size is divisible by g, choose one minimizing the number of extra orbits. Its extra orbit sizes sum to -|X_s| modulo g. There can be at most g-1 such orbits: if m>=g, the m+1 partial sums modulo g contain a repetition, and the intervening nonempty sequence of orbits could be removed without changing the residue. Each extra orbit has size <g, so at most (g-1)^2 points are required.

We need more than this combinatorial observation: the extra points must not force a new small-separation scale. We show that the completion can be chosen so the full augmented X' has separation at least c_Gamma min(1,delta_X).

Let H be the exact stabilizer of a representative of one extra orbit in a minimal completion. Its fixed sphere F_H=S^d intersect Fix(H) has dimension k>=0. The points with stabilizer exactly H are the complement in F_H of the union of fixed spaces of elements outside H, hence relatively open; this set is nonempty by the chosen representative. There are finitely many possible H.

First retain the selected extra orbits with k=0. All their points belong to a fixed finite set depending only on Gamma, and distinct such points have a positive minimum separation. For any one of these points y not in X, if x in X is distinct and closer than delta_X/2 to y, every h in H must fix x: otherwise x and hx are distinct prescribed points, at distance <=2|x-y|<delta_X. Thus x lies in the same fixed sphere F_H={y,-y}, which makes a distinct x distance 2 from y. This proves the claimed lower bound for distances from these discrete added orbits to X, including the singleton case by invariance.

For k>=1, choose once and for all a small closed intrinsic ball U_H with nonempty relative interior in the exact-stabilizer locus of F_H. Since distinct coset translates of a point with stabilizer H are distinct, shrink U_H so that every point of the patch has orbit separation >=a_H>0 (or the orbit is a singleton). The constants are fixed by the action. We may choose a new representative y in this patch for each required positive-dimensional extra orbit, preserving its exact stabilizer and hence orbit size.

Put Delta=min(1,delta_X). For y in U_H, if |x-y|<c Delta with c<1/2 and x in X, the same invariance argument gives h x=x for every h in H. Thus only the prescribed points in F_H need be avoided when choosing y. They are Delta-separated in F_H, number at most C_H Delta^(-k), by cap packing. The union of their forbidden intrinsic neighborhoods of chordal radius c Delta has k-dimensional measure at most C'_H c^k. Previously added extra orbit points (including the discrete ones) number at most (g-1)^2; each ambient ball of radius c Delta intersects F_H in a set of k-dimensional measure at most C_H(c Delta)^k, whether or not its center lies in F_H (if it meets the sphere, enlarge around one intersection point). Therefore these finitely many extra obstacles have total measure at most C''_H c^k as well. Choose c>0 action-dependent so the combined measure is smaller than the patch's positive measure, simultaneously for every relevant H. Choose y outside all forbidden sets. Since X and all earlier added orbits are invariant, its entire orbit is separated from them by c Delta. Its internal orbit separation is at least a_H, which can be absorbed into c.

Repeat for the finite list of required orbit sizes. The resulting augmented set X'=X union extra orbits is invariant, has exactly the same singular count as the original minimal completion, and has separation at least c_Gamma Delta. Denote its singular and free parts by X'_s and X'_f; |X'_s|=g r for an integer r>=0. The threshold in the theorem implies, with a larger action-dependent constant, any desired bound A' max(T^d,delta_X'^(-d)). Also |X'|<N/constant for sufficiently large threshold by packing. We can henceforth work with X' as the prescribed set.

## 3. Two disjoint exact base designs with different singular parts

Let N=g(2k+e), e in {0,1}; take K=gk equal-area cells from the equivariant partition in [403a9d6](https://github.com/FlareZ123/sniper/commit/403a9d6d4956bcf95fe265653cb88bbe2dc44873), with R=K^(-1/d). We can make K>=A' max(T^d,delta_X'^(-d)) for arbitrarily large fixed A' by increasing A. In particular |X'|<K. The partition's good normalized centroids and bad-cell inball centers, gradient oscillation bounds, and bad-cell strip bound will be used exactly as in that proof. All cell diameters are <=C R, all inballs have radius >=beta R, and the group acts freely on cell indices.

We construct two colors of base slots. The first color will yield an exact design Z_1 containing X', the second an exact free design Z_2 separated from Z_1 at scale R. Independent moment maps allow the colors to move within disjoint reserved balls.

### 3.1 Assignments and deleted slot orbits

Assign each free prescribed orbit to a cell orbit equivariantly as before: take a representative in the closed Dirichlet region and choose one containing cell. Next choose r distinct singular orbits from X'_s. There are at least r of them because their total size is gr and every singular orbit has size at most g. For each chosen orbit, take a representative in the closed Dirichlet region and choose a containing representative cell. The assigned cell orbits are mutually distinct and disjoint from all free assignments. Indeed, if two different prescribed orbits had representative cells in the same cell orbit, translate one back to the other's cell; this gives two distinct points of X' within C R, contradicting its separation. The same applies to the free/singular comparison.

Each selected singular representative cell orbit comprises g distinct cells. To every cell in that orbit associate the corresponding group translate of the chosen singular point. This association need not be injective: the same singular point can be associated to at most g cells because of its stabilizer. Every associated point is in its assigned cell. These cell orbits will have one first-color slot removed per cell, a total of g r=|X'_s| slots.

If e=1, reserve a separate, unassigned cell orbit for the extra slot of each color. Such an orbit exists since the number of assigned orbits is at most |X'|/g<k: free assignments count |X'_f|/g and deleted-slot orbits count r=|X'_s|/g.

### 3.2 Initial slots and uniform geometric margins

In each cell choose two centroid-reflected pairs, one per color, at radii between beta R/4 and beta R/2 from its center. Choose the second pair separated from the first and both reflected pairs separated from the assigned free prescribed point if any. This is possible with a fixed action-dependent multiple of R: the annulus has measure >=c R^d and finitely many forbidden caps (also their reflections through the center's radial line) have smaller total measure for a sufficiently small radius. Make choices on representative cells and translate. Reserve disjoint small movement balls of radius h=nu R around all four slots, with all balls retaining positive cell margin and all required avoidances.

If e=1, add a fixed third slot for each color in every cell of the reserved orbit, one at the center and the other at distance beta R/16, with equivariant choices. These slots are separated from each other and from both annular pairs. Their contributions to moments will be treated as bounded extra evaluations, not centroid-balanced terms.

The first color replaces one moved slot by each assigned free point, deletes one slot (say its minus slot) in each of the selected singular-associated cells, and adds all the singular points X'_s. The second color has no replacements or deletions. Each color therefore has exactly N nodes. All singular points are on the boundaries of Dirichlet regions, hence any slot with a cell-interior margin is separated from them. Different retained slots of both colors, including those in the same cell, have separation >=sigma R by the reserved balls. Fixed free points are avoided in their assigned cells and separated from other retained cells by those cells' margins. All fixed points in X' have their own larger separation. Consequently the two final colors are disjoint and their combined set is separated by sigma R for a fixed sigma>0.

### 3.3 Bound the cost of deleted slots

Work on the norm-unit boundary of the mean-zero invariant polynomial space, ||grad p||_1=1. The trace/sampling estimate of [943a084](https://github.com/FlareZ123/sniper/commit/943a08412765b42c5bc5813863399ee41b04be8b), equation (4), gives

    sum_(x in X'_s)|p(x)| <= C_Gamma M^(d-1),
    M=max(T,delta_X'^(-1)).

For a deleted moved slot w_i associated to a singular point x_i, the short-arc estimate gives

    |p(w_i)| <= |p(x_i)| + C R sup_(B_i)|grad p|,

where B_i is a fixed O(R) enlargement of its cell. Each x_i is repeated at most g times in this sum. For the gradient term, for each distinct associated x choose the largest supremum among all its associated cells and a point attaining it. These maximizing points are mutually delta_X'/2-separated for sufficiently small R, since each is within O(R) of its own associated x. The separated-sample estimate bounds their total gradient sum by C_d M^d; the multiplicity g is a fixed factor. It follows that

    sum_deleted |p(w_i)| <= C_Gamma (M^(d-1)+R M^d).

Thus deletion of the first-color slots and addition of the singular points, together, cost at most C_Gamma (M^(d-1)+R M^d) in absolute moment error. Dividing by K R=K^((d-1)/d), both terms can be made arbitrarily small: the ratios are bounded by constants times (A')^(-(d-1)/d) and (A')^(-1), respectively. This controls the deletion step without requiring exact one-to-one pairing of singular points with full free orbits or a naive large sup-norm estimate.

### 3.4 Independent degree maps

For each color, the initial annular pairs have total moment discrepancy O(K R TR) from the zero integral, by good-cell centroid cancellation and the bad-cell sampled-gradient bound. Moving all pairs by the continuous gradient prescription of the preceding theorem, length h min(|grad p(z)|/epsilon,1) with epsilon=1/4, gives a total gain at least hK/2 when TR is sufficiently small. Take TR small enough that the initial error is at most hK/16. The possible g extra fixed evaluations for e=1 cost at most g C_d T^(d-1), at most hK/16 by increasing A'. For the first color, free replacement loss is at most C R M^d, at most hK/16, and the additional deletion/singular-addition loss bounded above is at most hK/16 after increasing A'. All constants are independent of X',T,K and the actual number of removed orbits.

Therefore each color defines an invariant continuous moment map which pairs strictly positively with p on the norm-unit boundary. The Brouwer degree lemma gives a zero for each map independently; if the invariant mean-zero space is zero-dimensional any choice works. Their independent choices of p do not compromise separation because the reserved balls and avoidances were fixed before either zero was chosen. The two exact resulting full T-designs Z_1,Z_2 have size N, are mutually disjoint with combined separation >=sigma R, and Z_1 contains X' while Z_2 is entirely free. Indeed invariant polynomial moment zero implies full moment zero by group averaging. |X'|<N gives proper containment.

## 4. Infinite continuation from the free second base

Keep Z_1 fixed. The free base Z_2 has two slots in each cell, or three in the one extra orbit, and its chart coordinates are O(R) from the chosen centers. Apply the equivariant analytic correction of [403a9d6](https://github.com/FlareZ123/sniper/commit/403a9d6d4956bcf95fe265653cb88bbe2dc44873), Section 4, with shifts (a,-a) or (a,a,-2a) and a common correction in each cell. It requires only the scalar MZ bounds, sampled-gradient lower bound, and bounded base chart coordinates, all satisfied here. The finite-dimensional quotient-ball estimate and coefficientwise contraction yield a convergent real-analytic family on a fixed parameter cube, with each slot bi-Lipschitz at scale R and all node displacements <=sigma R/4. The family remains invariant and free, and its members stay separated from Z_1 by >=3sigma R/4.

Use the same greedy parameter packing, starting at zero, with every prefix of m parameters separated by >=c m^(-1/d). Equal slots at distinct parameters then have separation >=c'R m^(-1/d); different slots have separation >=sigma R/2. Define Y_1=Z_1 and Y_{m+1} to be the free design at the mth parameter. For q>=2 the combined union has separation >=s(qN)^(-1/d), since R is comparable to N^(-1/d) and all cross-distances to Y_1 have the stronger scale-R bound. The q=1 case follows from Z_1's separation. The designs are exact and mutually disjoint, and the first properly contains the original X. This proves sufficiency and the theorem.

## Scope

This gives a full geometric/combinatorial obstruction criterion at optimal-order threshold for arbitrary finite orthogonal symmetry and prescribed points, including singular orbits. It is not a new original Xiao–Zhuang question count; it extends the earlier antipodal and free-orbit companions. The threshold constants depend on the fixed action. No small exact coefficient, external priority, independent verification, or Lean certification is claimed.
