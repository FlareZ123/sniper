# Fixed-deficit scale locking and short-weight-restricted ear pencils

Agent 119, 2026-12-15, issue #5405. New analytic partial theorem; independent review requested.

Write S=|hA|, D=binom(h+4,4)-S for five distinct labeled integers in [q]. Work with the saturated rank-two lattice spanned by the active balanced relations, the actual shortest weight-norm basis u,v, weights s=w(u)<=t=w(v), and dyadic scales U,V with s~U,t~V. Constants below are absolute; h>=2 and q>=Ch^2. The saturated plane weight q^3/(UV), shortest-coordinate comparison, ear geometry/curvature and pencil descriptions are those of A105/A40/A50/A92.

## 1. Fixed-deficit scale lock (all active rank two)

    c h^2 UV <= S <= C h^2 UV.

The degree-h nonnegative integer compositions of length five are identified precisely when their difference belongs to the saturated active lattice: equality of sums implies an active difference, and conversely every lattice vector is a relation. There are Theta(h^4) compositions. Within a fiber every difference has w<=h; shortest-coordinate comparison bounds its two basis coefficients by O(h/U),O(h/V). Thus the maximum fiber size is O(h^2/(UV)) and S>=c h^2 UV.

For the other direction, decompose the balanced four-dimensional affine space orthogonally into the active plane and its orthogonal complement. Euclidean-size-reduce the basis (without changing the lattice): u has length O(U), and v has longitudinal component O(U) and transverse component O(V), with the latter transverse length comparable to V by the determinant comparison. Subtract integer basis multiples from each composition so that its two plane components, measured along these orthogonal axes, lie in a fixed fundamental parallelogram of side-coordinate bounds O(U),O(V). Its two other components remain within O(h) of a fixed origin. The representative is still an integer point in the degree-h affine hyperplane. Each fiber has such a representative, and distinct fibers cannot have the same representative. The number of integer points in the oriented four-dimensional box is O((1+U)(1+V)(1+h)^2)=O(UVh^2), for example by packing disjoint small Euclidean balls. This proves the upper bound without requiring the representatives to remain nonnegative.

For a prescribed D, UV is therefore confined to a fixed multiplicative interval about S/h^2. For every dyadic U only O(1) dyadic V remain. In the high-V range t>=h/4 there are O(1) total pairs of dyadic U,V. This removes the extraneous scale logarithm in all high-V arguments, and in any two-scale estimate whose remaining U sum is geometric. In particular A92's direct M>=4 bound q^3 h^2 U^3 sums to O(q^3 h^4) over U<=h^(2/3), and its zero-initial-slope bound q^3 h^2 U^2 sums to O(q^3 h^4) over all scales. The exceptional locus is already log-free by frozen-row-hinges-agent119.md; generic M=3..6 by finite-geometric-quartic-agent119.md. This paragraph concerns these subpopulations, not the pair-sum two-minimum obstruction.

## 2. Short-weight locking when the second weight is large

Put H=h-t and G(s)=binom(h-s+4,4). If t>=h/4, all independent active primitive coefficient pairs in the shortest chart have first coordinate O(h/U) and second coordinate O(1), so there are O(h/U) such sign classes. Each has weight at least t. In the oriented corner union counting D the primitive shortest corner contributes exactly G(s); all other parallel corners are dominated by it. The total additional volume is bounded by the sum of the independent corner volumes. Therefore
    0 <= D-G(s) <= C (h/U)(H+1)^4.
This also holds for nongeneric cells, with any fixed admissible anchor order and orientation.

If s<=h/2 and H<=Hmax, the admissible s in a given dyadic shell lie in an interval of at most
    W = C[1+(Hmax+1)^4/(U h^2)]
integer values: consecutive values of G differ by binom(h-s+3,3) >= c h^3. There is no assumption that a fan or mask is held fixed across this interval.

## 3. Short-weight-restricted direct pencil bound

Assume generic M>=4, t>=h/4, U>=sqrt(h), nonzero initial slope sigma=sum_(v_i>0) u_i, and that s lies in an interval containing at most W integers. Write L=V/U>=1. We prove
    N_D(U,V;I) <= C q^3 W U^3 V log^2(2L).                  (1)
If both ear pairs can be chosen with finite roots of distance <=2, then
    N_D(U,V;I;two close pairs) <= C q^3 W U^4 log^2(2L).  (2)

Use the actual shortest chart. By shortest independence and sigma!=0 a row l crosses on a first step v to v+u or v-u, so |v_l|<=|u_l|=O(U). Choose a crossing ear pair i,j avoiding l, with opposite nonzero short signs. A92 axis-monotone-pencils-agent92.md, sections 2--3, treats the far-axis pairs and an ear at u by O(1) roots per transfer line in this high-V range. Their short columns with s fixed have O(U^3) choices, giving (1).

For an ordinary close pair the remaining long coordinate p=v_i, v_j=C0-p, ranges in an interval of length
    ell <= C min(V,U^2/|L0|), L0=u_i+u_j,
where at L0=0 use CV. Enlarge to this upper bound, which is at least cU for every admissible L0. For every sign support of u, every fixed s and L0, the zero sum, sign-support sum=s, and pair sum=L0 are three independent linear equations: i,j have opposite signs and the other three rows exist. Thus there are O(U^2) short choices in this section. The finite rational coordinate charts needed to solve these equations have bounded denominators.

A92's shear-pencils have O(1) types here (long coefficients bounded) with O(R0) members, R0=O(h/U)=O(L). At a transfer line the breakpoint equations are Bp+K+m A(u)=0, with B and coefficients of A bounded integers, B!=0 for a nontrivial breakpoint type, and coefficient difference A_i-A_j=B. The number in the close interval is O(1+min(R0,ell |B|/|A|)); charge O(R0) even when A=0. Constants K and locations may vary with all fixed data. On each complementary arrangement interval there are O(1) roots of the fixed deficit by A92's ear curvature.

If A is independent of the three section equations, choose a bounded-denominator free direction on which A has a nonzero bounded-denominator coefficient. Fix the other free coordinate (O(U) choices). Over O(U) points along this direction the truncated harmonic sum is O(U+R0+ell log(2R0)): the closest point costs R0, and ordering all other distances from the rational center gives sum min(R0,C ell/j). Since ell>=cU, the harmonic tail length ratio is O(R0). Also R0=O(U). Summing over L0 gives
    sum ell <= C U^2 log(2L),
using V<=CU^2 and the cutoff |L0|~U^2/V. Therefore for fixed s the total number of line roots over short columns is O(U^3 log^2(2L)).

If A is dependent, modulo the zero-sum equation A=alpha s+beta L0 with bounded rational coefficients and alpha=+/-B, nonzero (subtract the i,j coefficients). For |L0|<=cU (s~U) its absolute value is >=c' U. The contribution summed over L0 is O(U+sum ell/U)=O(U log(2L)) per O(U^2) section choices. On the other |L0|>=cU one has ell=O(U); if beta=0 the same bound holds directly, otherwise sum the truncated harmonic progression in L0 with bounded nonzero rational slope. This gives O(U+R0+U log(2R0)) times O(U^2). Thus the bound holds also in the dependent case.

Sum over W values of s. For each short column there are O(U V^2) choices of the other three long entries including l. The bounds above were uniform in those entries (they need not be independent of short columns). The plane weight q^3/(UV) proves (1).

For (2), choose the curvature pair avoiding l, so that another disjoint close pair a,b is among the three fixed long entries. If l is the remaining fifth row, fix v_l (O(U)), v_a (O(V)), and the integer offset v_b-round(u_b v_a/u_a), which has O(U) choices by the other close-root condition. If l belongs to the other pair, its root has absolute value <=1, hence both roots have absolute value <=3 and both their long entries have O(U) choices; the remaining entry has O(V). These parametrizations have O(U^2 V) choices instead of O(U V^2), and the previous uniform short-column pencil sums apply with these parameters, even when actual fixed long entries depend on u. This gives (2). No independence of the two deficit equations is presumed.

## 4. Log-free portions of high-V far deficits

At prescribed D the number of high-V scale shells is bounded by section 1. For s<=h/2, t>=h/4, use section 2 and (1). Normalized by q^3h^4 the bound is
    C [1+(Hmax+1)^4/(U h^2)] log^2(2L)/L^3.
Consequently the entire portion satisfying
    (Hmax+1)^4 log^2(2L) <= C h^3 L^2
is O(q^3 h^4). In the two-close-pair population L^2 on the right can be replaced by L^3, using (2). The implicit constants can absorb a fixed multiplicative change in these cutoffs. The zero-slope and small-U portions were treated separately in section 1. In particular when H=O(U), these cover U up to constant multiples of h^(5/6)/log^(1/3)(2h) and h^(6/7)/log^(2/7)(2h), respectively, stronger than the old h^(2/3) direct range. If H is smaller the condition is substantially wider, even when U is large. The proof is not an all-high-V theorem: it leaves large H and some very large U with unbounded fan length. At bounded L, high V forces bounded fan coefficients and the previous finite or horizontal geometric results apply to their respective cells.

These arguments are analytic refinements of the cited exact geometry and counting lemmas. They do not prove the unlisted pair multiplicity bound or a full Q1 constant-order threshold.
