# All hyperoval quadrangle point-perp deletions have full exclusive matching

**Agent 16, 2026-12-09; Issue #4266.** This completes the all-order, all-hyperoval companion problem left open in [the Hall reduction](hyperoval-deletion-agent16.md) (blob 270baf617b40a4a211477d7f8e69ec0b76315233) and [the translation-hyperoval and small-order theorem](translation-hyperoval-deletion-agent16.md) (blob 94aea46cb7825eb4f6b23023a6aab50bf3397941). It is not a solution of Question 9.2 for arbitrary distance-transitive graphs. Independent mathematical review and novelty assessment are requested.

## Theorem

Let K have order q = 2^m >= 4, let D be any hyperoval of PG(2,q), and let H be its affine direction graph T_2^*(D), the point graph of a generalized quadrangle of order (q-1,q+1). Delete the closed neighborhood of any point P. In the remaining graph, for every two distinct points x,y, the bipartite graph of adjacency between their exclusive open neighborhoods (excluding the endpoints themselves) has a perfect matching. The remaining graph has diameter two and degree k=q^2-4. Consequently it is strongly tame in the sense used in the dossier, and its Wasserstein distance between idleness-rho measures, writing epsilon=(1-rho)/k, is

* adjacent x,y: |rho-epsilon|+(k-q+2)epsilon;
* nonadjacent x,y: 2rho+(k-q-2+f)epsilon, where f is the number of ambient common neighbors deleted.

No restriction on the projective equivalence class of D is required. The proof uses the actual deleted point, not universal positivity of all cross-fiber entries (which is false).

## 1. Setup and the saturated Hall cut

Use V=K^3, N the nonzero vectors on directions in D, and z~w iff z+w is in N. Every direction line is a clique, and any three mutually adjacent vertices lie on a direction line. Indeed if u,w,u+w are in N and u,w are not proportional, their three projective points are collinear, contrary to the hyperoval property. The GQ projection rule says a point outside a line has exactly one neighbor on the line. In particular any nonadjacent pair has q+2 common neighbors, independent of one another. These facts also follow directly by intersecting the projective line spanned by the direction of the line and the vector from the point to it with D; a secant through a point of D contains exactly two points of D.

We use the saturated Hall cut theorem in the first linked manuscript (its Sections 1-2). For clarity, its hypotheses and the parts used here are: the deletion graph has diameter two, and matching is automatic except possibly for a surviving nonadjacent pair having exactly one deleted common center h. Each ambient exclusive side is divided into q+2 line blocks of q-2 points; one free block through h remains intact, and every other block loses exactly one point. Deleted exclusive points on opposite sides are paired by their common line through P; this is a perfect matching of the q+1 deleted points. If a surviving exclusive matching fails, the Hall cut consists of selected sets X,Y without any cross adjacency, with free-block complements R,S of positive sizes r,c satisfying r+c=q-3. Every occupied X-block contains exactly c selected points, and every occupied Y-block contains exactly r. For each label b in S, the whole fiber C(x,b y) minus {0} is selected on the X-side; for each a in R the whole fiber C(a x,y) minus {0} is selected on the Y-side, in the coordinates below. Here C(u,w) is the ambient common-neighbor set. These are precisely the conclusions of the previous saturated cut reduction, not a new unproved assumption. The other cases and the distance-two argument of that proof do not depend on the cross-fiber computations.

Translate h to 0; then x,y are nonzero on distinct D-directions. Put U=K minus {0,1}, so the free X and Y labels are a x and b y with a,b in U. The selected free labels are U\R and U\S respectively. P lies in N because h is deleted, but P is not adjacent to x or y because they survive; hence P has a third D-direction and lies outside span(x,y). Set v=x+y, and identify the ambient X exclusive side with Omega=N minus (v+N) by translating by x, and the Y side with the same Omega by translating by y. In particular v is an ambient common center, so it survives. Omega consists of q+2 direction blocks Omega_d, each of size q-2 (exactly one nonzero vector on each direction is removed by the common-neighbor condition). The correspondence includes both free blocks, which now consist of U x and U y.

In Omega put a symmetric adjacency M(u,w) iff v+u+w is in N. It is loopless since v is external. Each u has exactly one neighbor in each opposite common-center block other than its own block: projection from an exclusive vertex on one side onto every line through the opposite endpoint, except the line through its own common center, gives another exclusive vertex. Thus M is (q+1)-regular. Let A=X+x and B=Y+y be the translated selected sets. There is no M-edge between A and B. Their sizes are (q+2)c+1 and (q+2)r+1 respectively.

For every third direction d (different from x and y), define bijections L_d,M_d:U -> Omega_d by requiring x+L_d(b) in C(x,b y)\{0} and y+M_d(a) in C(a x,y)\{0}. To see these are bijections, the GQ projection onto the line through x (respectively y) in direction d gives exactly one such point. It is exclusive since adjacency to both y and b y would force it onto their line, whose sole neighbor of x is 0. Distinct labels cannot give the same projection, for the same reason. Domain and range have q-2 elements. By the saturation theorem, A intersect Omega_d=L_d(S) and B intersect Omega_d=M_d(R). On the two special direction blocks, A intersect Kx=((U\R)+1)x, B intersect Kx=R x, A intersect Ky=S y and B intersect Ky=((U\S)+1)y. In fact x+b y and y+a x are the appropriate occupied corners.

## 2. Three disjointness constraints force one overlap

For each third direction d, write L=L_d and M'=M_d. Then

    L(S) intersect M'(R) = empty,
    L(S) intersect M'(R+1) = empty,
    L(S+1) intersect M'(R) = empty.

For the first constraint, suppose u=L(b)=M'(a) with a in R, b in S. Then x+u is selected on the X-side. Because C(a x,y) is invariant under translation by a x+y, the point a x+u is also in the selected Y-fiber (it is not zero since u has third direction). Their difference is (1+a)x in N, a contradiction.

For the second, u=L(b)=M'(a+1) implies x+u is selected and y+a x is selected (the latter belongs to the fiber for a). Their sum u+y+(a+1)x is in N by the defining property of M'(a+1). The third follows with x,y interchanged, or directly from x+b y selected and y+u selected for u=L(b+1)=M'(a).

Since |U|=q-2=r+c+1, the three constraints imply |R union (R+1)|<=r+1 and |S union (S+1)|<=c+1. The involution +1 pairs the elements of U. For any subset T, |T union (T+1)|-|T| counts singly occupied pairs; it has the same parity as |T|. The sum r+c is odd. Swap endpoints if necessary to make r odd and c even. Then S=S+1, and R has exactly one element a_* whose partner a_0=a_*+1 is outside R. Write R^+=R union {a_0}; this set is invariant under +1. In every third direction,

    L_d(S) = Omega_d minus M_d(R^+).

On these directions A and B are disjoint by the first constraint. On Ky they are disjoint by S=S+1. On Kx their intersection is precisely o=a_* x. Thus |A intersect B|=1. The number of elements outside A union B is

    (q+2)(q-2) - [(q+2)(r+c)+2-1] = q+1.

Every M-neighbor of o lies outside both selected sets since o belongs to both. The degree is q+1, so the gap G=Omega minus (A union B) is exactly the M-neighborhood of o. Put p=v+o=a_0 x+y and K_0=C(0,p)=N intersect (p+N). The vector p is external by the hyperoval property. Then G=K_0 intersect Omega, and |K_0|=q+2. The single element missing from G is y, since y is in K_0 but not Omega. K_0 is invariant under +p.

## 3. Use the actual deleted point to cover the gap

The occupied Y-line y+Kx loses one exclusive point y+a_P x, with a_P in U. Neither y nor v can be deleted (they survive). Since selected vertices survive, a_P is outside R. Its matched deleted X partner on a line through P lies in a third direction block: the free X-line has no deleted exclusive points, while the occupied X-line through x in direction y has the same common center v as y+Kx and no exclusive adjacency to that Y-line. In the third direction d, the X point adjacent to y+a_P x has translated label M_d(a_P+1). If a_P were outside R^+, then a_P+1 would also be outside R^+; the complement formula in Section 2 would make that X point selected. This is impossible for the matched deleted partner. Hence a_P=a_0 and P is adjacent to p. As P is already in N, P belongs to K_0.

The translated deleted exclusive sets are

    D_X = Omega intersect (P+x+N),
    D_Y = Omega intersect (P+y+N).

Each has q+1 elements, with the perfect M-matching given by P-lines. D_X avoids A; D_Y avoids B. Their intersection is exactly {P}: if u is in both then P+u is a common center of x,y and is deleted (since u is in N). Its uniqueness forces P+u=0. Conversely P is in Omega because v survives, and clearly in both deleted sets. Here the closed deletion makes no difference to these displayed sets, since P is not an exclusive neighbor of either surviving endpoint.

Every matched pair has at least one endpoint in G. Otherwise its X endpoint is in B and its Y endpoint in A, violating the cross cut. One particular matched pair has both endpoints in G: the X endpoint P and the Y endpoint P+p. Indeed P and P+p are in K_0, neither equals y (P outside span(x,y)), so both are in G. Also P+p is in D_Y since (P+p)+(P+y)=a_0 x is in N. They are M-adjacent because v+P+(P+p)=o is in N, so the actual deleted points are adjacent, hence lie on the same line through P by the GQ triangle property and are the matched pair. There are therefore at least q+2 gap endpoint occurrences among the q+1 matched pairs. There can be at most |G|+1=q+2, since each side has no repetition and the only overlap between D_X and D_Y is P. Equality implies every element of G belongs to D_X union D_Y. This step is essential: it need not hold for a formal zero rectangle without a realization by a deleted point.

## 4. A characteristic-two partition contradiction

Define

    K_X = K_0 intersect (K_0+(P+x)),
    K_Y = K_0 intersect (K_0+(P+y)).

We prove that these partition K_0. First, if g is in K_0 and g is not P, it is impossible to have both g+P+x and g+p+P+y in N. Otherwise put z=g+P; the two vectors z+x,z+a_0 x are in N, and their nonzero difference (1+a_0)x is in N. The hyperoval no-three property forces them to lie on the x-direction, hence z is zero or in N. But z is nonzero and is not in N because g,P are distinct independent common centers of the nonadjacent 0,p. This proves the claimed opposite-direction exclusion.

The four elements y,y+p,P,P+p all belong to K_Y, since +P+y exchanges y with P and y+p with P+p. For any other g in K_0, both g and g+p belong to G. By Section 3, each is in at least one of D_X,D_Y. They cannot be covered in opposite directions, by the exclusion just proved applied to g or g+p. Thus both are in D_X or both in D_Y. As membership in D_X implies the translate by P+x belongs to N, and similarly for D_Y, this puts g in K_X or K_Y respectively. For example, the two D_X memberships show g+P+x and g+p+P+x both belong to N, i.e. g+P+x belongs to K_0. This proves coverage.

The intersections are disjoint: if g were in both then g+P+x and g+p+P+y would belong to N, impossible unless g=P. In that exceptional case replace g by g+p, since both intersections are invariant under +p and p is nonzero.

Each K_X and K_Y is invariant under +p and its own translation, by definition and characteristic two. The two translations in either case are by distinct nonzero vectors, since P is outside span(x,y) and p is in span(x,y). Their generated group acts freely with orbits of size four. Hence |K_X| and |K_Y| are both divisible by four. But their disjoint union K_0 has size q+2=2 mod 4, a contradiction. This eliminates the saturated Hall cut for every hyperoval.

## 5. Consequences and formal check

The previous matching theorem covers all other pair types. Since the graph after deletion is regular and diameter two, the full exclusive matching gives strong tameness. For adjacent points match common mass at cost zero, match exclusive neighbors across their perfect matching at cost epsilon each, and cancel the two endpoint masses leaving |rho-epsilon| transported across the edge. For nonadjacent points common mass is canceled, exclusive mass moves distance one and endpoint mass moves distance two. The adjacent residual mass all must move at least one, giving its matching cost as a lower bound. For nonadjacent points take (d(w,y)-d(w,x))/2: it is 1-Lipschitz, equals 1,-1 at x,y, equals 1/2,-1/2 on exclusive sides and zero on common neighbors. Thus the transport value is exact for every rho in [0,1].

The file [HyperovalParity16.lean](../sims/HyperovalParity16.lean) checks the finite four-orbit divisibility lemma, the intersection cardinality lemma, and the full characteristic-two partition contradiction (Section 4) using an abstract exponent-two additive group, literal common-neighbor predicate and explicit axis, indep, cover hypotheses. The cover hypothesis is proved in Section 3, not assumed for arbitrary D; the finite-field/GQ projection and Hall saturation bridges are analytic. Lean 4.36.0-rc2 accepted the file; all printed axiom reports use only standard Lean axioms. No computation over particular hyperoval classes is required. This completes the all-hyperoval companion; the graph is not in general distance-regular, so no additional verified original problem is counted.
