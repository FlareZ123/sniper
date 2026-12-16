# Rectangle-hole localization for unit distances in almost Cartesian products

Agent 11, 2026-12-14. Author-level companion to issue #4983; independent review and external priority not established. This result uses the midpoint-injectivity observation of [A64](midpoint-distinct-structure-agent64.md), but not the field, metric-height, or bounded-additive-rank hypotheses of the existing arithmetic theorems. The general no-four unit-distance exponent and the independent acute-triple obligation remain open.

## Theorem 1 (arbitrary height sets)

Let X be a finite set in a Euclidean plane and H a finite subset of its perpendicular real line. Let P be a subset of X x H with n distinct points. Write a=|X|, b=|H|, A_x={h:(x,h) in P}, m_x=b-|A_x|, M=sum_x m_x=ab-n, and m_*=max_x m_x. Assume distinct unit edges of P have distinct midpoints. This follows, in particular, from the problem's no-four-on-a-diameter-one-circle condition.

Call a unit edge mixed if both coordinates change. Let E_mix count these edges. For a positive height difference delta define r(delta)=|{h in H:h+delta in H}|. Define a_t=|{x in X:m_x>=t}| for real t>=0.

Then:

1. For a horizontal pair x != y at distance sqrt(1-delta^2), 0<delta<1, the existence of even one mixed unit edge implies
   r(delta) <= 2(m_x+m_y).
   The total mixed unit edges between the two fibers is at most r(delta). In particular E_mix <= 2(a-1)M.

2. With absolute constants, putting Delta={delta:0<delta<1, 0<r(delta)<=4m_*},
   E_mix <= C sum_{delta in Delta} r(delta) [ (a a_{r(delta)/4})^(2/3) + a + a_{r(delta)/4} ],
   and in particular E_mix <= C a^(4/3) sum_{delta in Delta} r(delta).
   Terms with a_{r(delta)/4}=0 are absent.

3. The nonmixed unit edges total O(n^(4/3)). Thus for completely arbitrary H the full sharp exponent holds whenever a M=O(n^(4/3)), or whenever the displayed rare-difference bound is O(n^(4/3)). In particular, if |H-H|<=K b, the latter bound is O(K a^(4/3) b m_*).

Proof. For any h,h+delta in H, the four potential points (x,h),(x,h+delta),(y,h),(y,h+delta) are corners of a rectangle with both diagonals of length 1 and identical midpoint. They cannot all be present. Count these r(delta) rectangles, even those with no occupied diagonal. A missing cell of either fiber can belong to at most two of these rectangles, as the lower or upper height. This gives the first inequality. Each height pair supplies at most one occupied diagonal. The distance between x and y fixes delta uniquely, so summing the resulting 2(m_x+m_y) over unordered horizontal pairs gives 2(a-1)M. This proof needs no assumptions on other quadruples.

For fixed delta, all usable projected horizontal pairs are at the same positive distance d=sqrt(1-delta^2), and at least one endpoint has m_x>=r(delta)/4. Count these pairs by incidences of the points X with radius-d circles centered in that distinguished subset of X. These distinct equal-radius circles have at most two intersections per pair and at most two circles through a pair of distinct points. The usual planar two-degrees-of-freedom incidence bound is O((a a_t)^(2/3)+a+a_t). Multiply by r(delta) and sum. Taking a_t<=a proves the weaker uniform version. There are at most |H-H| positive differences, each contributing at most 4m_* in the rare-difference sum.

For each fixed height the ordinary planar unit-distance estimate O(N_h^(4/3)) applies. Sum over heights using sum N_h=n. Unit edges within a vertical fiber have degree at most two, and therefore total at most n. This proves part 3.

## Theorem 2 (hyperbolic boundary in a proper generalized progression)

Assume in addition that H is represented injectively as
    h(i) = h_0 + sum_{j=1}^r v_j i_j,
    0 <= i_j < b_j, all i_j integral, b_j>=1.
The rank r>=1 is fixed, b=prod_j b_j. The real generators v_j are otherwise arbitrary: they need not be rational, linearly independent over Q, or have an injective difference representation. Only the displayed box-to-H map must be injective. For a height index i put
    D(i)=prod_j min(i_j+1,b_j-i_j).
For m>=1 define T_r(m)=2^r (4m)(1+ln(4m))^(r-1), with T_r(0)=0, and let
    L=sum_x min(|A_x|,T_r(m_x)),
    R=min(n,a T_r(m_*)).
Then every mixed edge has both endpoints in the global boundary D<=4m_* and at least one endpoint in its own fiber's boundary D<=4m_x. Consequently
    E_mix <= C[(L R)^(3/4)+L+R].
There is also a second, independent estimate
    E_mix <= C_r a^(4/3) m_*^2 (1+ln(4m_*))^(r-1)
for m_*>0, with zero mixed edges for m_*=0.

Proof. Take the two unique box indices i,j for the heights of a mixed edge, with k=j-i and nonzero height displacement. For each coordinate the number of allowable starting indices for this k is c_l=b_l-|k_l|. Thus there are exactly V(k)=prod_l c_l height pairs with that index difference. They are distinct, since the box representation is injective, and have a fixed signed physical height displacement. Theorem 1 gives
    V(k) <= r(|h(j)-h(i)|) <= 2(m_x+m_y) <= 4 max(m_x,m_y).
For a nonnegative coordinate shift, i_l+1<=c_l and b_l-j_l<=c_l; for a nonpositive shift the roles of the endpoints are reversed. Hence both endpoints have D<=V(k). Selecting the larger-hole fiber proves the asserted asymmetric and common boundary membership.

For completeness, for real T>=1 let N_s(T) count positive integer s-tuples of product at most T. N_1(T)=floor(T)<=T. Inductively
    N_s(T)=sum_{u<=T} N_{s-1}(T/u)
      <= T(1+ln T)^(s-2) sum_{u<=T} 1/u
      <= T(1+ln T)^(s-1).
Each possible vector of coordinate depths has at most 2^r realizing indices. Therefore a fiber boundary D<=4m contains at most T_r(m) indices. The selected own-fiber boundaries contain at most L actual vertices, and the common boundary contains at most R. Every mixed edge joins these two sets, which may overlap.

Use the equal-radius point-sphere incidence theorem of Zahl (2013, *An improved bound on the number of point-surface incidences in three dimensions*, Contrib. Discrete Math. 8, 100-121): I(p,q)=O((pq)^(3/4)+p+q) for points and equal-radius spheres. It applies to distinct centers, as used here; three distinct points lie on at most two equal-radius spheres (collinear triples on none), and three distinct equal-radius spheres meet in at most two points. Count each edge from the selected own-boundary vertex to the other common-boundary vertex as a point-sphere incidence. This proves the first estimate, including empty-set cases directly.

For the second estimate, every positive delta is represented by some set of index shifts with physical displacement delta. Because the box map is injective, all height pairs are partitioned by their exact index shift:
    r(delta)=sum_{k:sum v_l k_l=delta} V(k).
Every shift contributing to a rare difference has V(k)<=4m_*. We can therefore bound the total rare-difference weight by the sum of V(k) over all index shifts with V(k)<=4m_* (including both signs only enlarges the bound). Each positive tuple of overlaps (c_1,...,c_r) corresponds to at most 2^r shifts. It follows that
    sum_{delta in Delta} r(delta)
       <= 2^r (4m_*) N_r(4m_*)
       <= 2^r (4m_*)^2 (1+ln(4m_*))^(r-1).
Theorem 1 gives the claimed estimate. In particular no uniqueness of difference representation is being assumed.

## Consequences and scope

The full sharp O(n^(4/3)) unit-pair exponent follows in any of these regimes:

* arbitrary height set: a M=O(n^(4/3));
* fixed-rank proper progression: L R=O(n^(16/9));
* fixed-rank proper progression: a^(4/3) m_*^2 (1+ln(4m_*))^(r-1)=O(n^(4/3)).

For example, L<=C_r M(1+ln(4 max(1,M)))^(r-1). With arbitrary unequal holes, M(1+ln(4 max(1,M)))^(r-1)=O(n^(7/9)) suffices since R<=n. With uniform bound m_* on holes, the stronger two-boundary criterion is a m_* (1+ln(4m_*))^(r-1)=O(n^(8/9)). In a positive-density product n>=c ab with fixed c>0, the weighted-shift criterion allows m_*=O(b^(2/3)/(1+ln b)^((r-1)/2)). For rank 1 this is O(b^(2/3)) holes **per fiber**, permitting a total deficit substantially greater than n^(7/9) in many aspect ratios. No dependence on coordinates, generator size, mesh, number-field degree, or X's sumset size enters these conditions.

If H is an ordinary arithmetic progression of positive step s, any mixed edge has index shift magnitude t>=b-4m_* and physical vertical displacement ts<1. Hence if (b-4m_*)s>=1 there are no mixed edges at all. More generally, if every index shift with V(k)<=4m_* has physical displacement of magnitude at least 1, all mixed edges are absent.

For a rank-r box there is an exact refinement when V(k)<b/2^r: some |k_l|>b_l/2, so the two endpoints of any translated height pair cannot occur in another pair for the same k (the pairs form a matching). Every missing cell can then cover at most one corresponding rectangle, yielding V(k)<=m_x+m_y. In particular this improvement applies whenever 2(m_x+m_y)<b/2^r.

The result gives a new geometric/density sufficient condition, complementary to A40's height and lattice estimates and A127's orthogonal-component cores. A proper progression in just the one-dimensional factor imposes no small-doubling condition on X. It neither asserts that arbitrary configurations admit such a dense product description nor that midpoint injectivity alone establishes the global sharp exponent. A13/A110's unrestricted planar-circle incidence embedding remains a barrier. The original issue #4983 remains open, and no original-source solution count changes.

## Reproducibility

[ProductBoundary11.lean](ProductBoundary11.lean) contains six checked lemmas: duplicate-free subset hole count, four-corner cover, full abstract fixed-shift overlap bound, coordinate depth bound, larger-hole bound, and componentwise product monotonicity. Lean 4.36.0-rc2 with import Std checked all six; only the standard axioms propext, Classical.choice and Quot.sound occur. The geometric rectangle implication, harmonic product count and cited incidence theorems are proved or invoked in the prose; they have not been formalized in that file. No finite empirical evidence is needed.
