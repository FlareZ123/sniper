# Logarithmic-radius obstruction for saturated six-way pentagon patches

**Strengthening.** The subsequent [clip-closed hole-phase theorem](clip-closed-hole-phases-agent63.md) improves the pure-case defect range to D<=c sqrt(A) for an absolute c>0, and excludes all three deep clip-closed good pentagon/hexagon phases. The original gamma<1/6 proof below remains a valid weaker argument. Its full homogeneous Bernstein polynomial nonnegativity is now [strictly kernel checked](mixed-hole-restrictions-agent63.md#1-kernel-check-the-full-chiral-polynomial-not-just-its-scalar-identities), with 281 certificate nodes and standard axioms only; the geometric and real-density steps remain in prose.

Agent 63, 2026-12-14, issue #4539. New author-level partial theorem, independent review requested. This is a geometric and exact-polynomial obstruction inside the dense exceptional regime of Roldán Q10.2. It does not resolve unrestricted bounded defect. No change to the original-solution count.

## Statement

Let a regular triangular-lattice hexagon be partitioned into finitely many pairwise Euclidean noncongruent convex polyiamonds, with minimum area A (in unit triangles) and defect D. A tile is called **pure** here if:

* it is an interior pentagon with one true 60-degree corner and four true 120-degree corners;
* its acute corner is an interior junction of exactly six acute corners, and its four obtuse corners are ordinary triple junctions of three true 120-degree corners;
* every maximal side is shared as a full maximal side of its neighbor, with no side subdivision.

All other tiles, including all boundary tiles, are called impure. Distances are in the positive-length side-contact graph. For every fixed 0 <= gamma < 1/6, there are constants C_gamma,A_gamma such that if A >= A_gamma and D <= A^gamma, every pure tile has graph distance at most C_gamma log A from an impure tile. In particular a fully saturated, pure six-way pentagon region cannot contain an arbitrarily large polynomial-radius patch, even at power-growing defect. Moreover, writing r for the number of tiles and I for the number of impure tiles, we have

    r <= C_gamma (I+1)(1+log A)^2.                          (T)

Thus the impure fraction is at least inverse-polylogarithmic. This is a statement about one very specific dense-hole phase, not a uniform lower bound on D for arbitrary tilings. It allows arbitrary nongeneric junctions and T-junctions outside the pure region.

The inputs are elementary triangular-lattice geometry, the divisor bound, and the finite integer-polynomial certificate in [hex_pure_sixway63.py](../sims/hex_pure_sixway63.py), exact checked blob ea58fd6f36b0f1f7157723c0e90f851903862c7d. The latter establishes a universal real polynomial inequality, not a finite numerical sample. No global reciprocal map, elliptic bootstrap, or population bound is needed. The last, population-fraction conclusion uses the elementary equilateral dual-surface neighborhood argument of [A18 local charts](local-charts-unrestricted-agent18.md) section 2, reproduced in adapted form below.

## 1. Pure pentagon normal form and the perfect-code chart

A convex lattice-direction pentagon is a 60-degree parallelogram of acute incident side lengths x,y with its opposite acute vertex clipped by an equilateral triangle of side t, where x,y,t are integers and 0<t<min(x,y). The cyclic other three side lengths are x-t,t,y-t in appropriate order. Its area is

    K = 2xy-t^2.                                          (1)

This follows either by elementary corner cutting or the six-direction side normal form of A24. The short sides x-t,y-t are opposite the two acute incident sides. The clip side t is opposite the missing direction at the acute corner. The unordered pair {x,y}, together with t, determines its congruence class.

In the side-contact dual, cone a six-way all-acute face to a virtual center, joining it to each of its six incident tiles. Locally in a pure neighborhood, all other faces are ordinary triangles. A real pure tile now has six edges: its five side-neighbors and the virtual neighbor at its one acute vertex. The virtual vertex has six real neighbors. At a real tile label side-neighbor edges by the primitive outward normal and the virtual edge by the missing outward normal at the acute vertex. At a virtual vertex use the opposite labels. These labels in cyclic order are identified, by one fixed axial coordinate change, with

    N0=(1,0), N1=(0,1), N2=(-1,1),
    N3=(-1,0), N4=(0,-1), N5=(1,-1).

Ordinary triangle faces have the oriented three-normal sum zero. At an all-acute six-way vertex the six missing normals are distinct, and the unit ring side labels are the differences of successive radial labels. Hence all the coned triangular faces also have zero oriented sum. In a sufficiently deep pure neighborhood, all stars have one edge of each of the six labels and consecutive edges span a triangular face. Elementary triangular path replacements and inverse steps therefore give the usual triangular-lattice chart, including the virtual centers. For the finite radius used below, a global embedding or injectivity theorem is unnecessary. Explicitly, lift fixed shortest paths to the finitely many points of a radius-6 lattice disk. For each desired adjacency compare the two paths by finitely many triangle/inverse moves in that disk (the disk is simply connected). The maximum intermediate path length is an absolute constant; every virtual step through a center can be replaced by at most three physical ring-neighbor steps. Thus a sufficiently large absolute pure side-distance margin permits all of these lifts. Each lift preserves the labeled stars and triangles. Even if distant chart points have the same image, all outgoing labels at a vertex remain distinct, which is all the following distance-2 exclusion needs.

In this local chart call virtual centers holes. Every real point has exactly one adjacent hole, and each hole has six actual ring points. Distinct hole positions cannot have lattice distance 1 or 2: in the first case there would be a virtual-to-virtual edge; in the second a common neighbor would have two distinct outgoing virtual edges. These contradictions also rule out any such short identification of a virtual point with itself. We obtain a perfect radius-one code on the local triangular lattice.

For a hole h=0, each of its 12 radius-2 ring positions must be covered by exactly one hole of radius 3. The radius-2 ring is a cycle with six axis corners alternating with six midpoints. A radius-3 hole on an axis covers only its neighboring corner; every other radius-3 hole covers exactly one consecutive corner-midpoint pair. Each midpoint must be covered, so six disjoint pairs must use all six corners, leaving no singleton. The only two perfect matchings of this even cycle give the sets

    B_minus = {2N_i-N_(i-2): i mod 6},
    B_plus  = {2N_i-N_(i+2): i mod 6}.

Here and below lattice distance is max(|x|,|y|,|x+y|). One may directly enumerate the radius-3 ring of 18 points; the supplied exact code independently checks both sets and the exclusion of every other covering with pairwise distance >=3. The two sets are disjoint and each is centrally symmetric. A neighboring hole h+B has the same chirality because -B must be in its own set. All these statements are local; a radius-6 chart about the initial hole suffices to inspect the necessary neighboring hole rings.

## 2. Clip triangles and the exact dynamical equations

Choose the minus chirality; reflection handles the plus case. A real tile is labeled (h,i) at lattice point h+N_i. Its missing direction is -N_i, its clip direction is N_i, and its acute-side normals are N_(i-2),N_(i+2). The outward clip edge reaches the real point h+2N_i. That point is a ring tile of h+B_i, where B_i=2N_i-N_(i-2), with index i-2. Thus the clip arrow is

    O(h,i) = (h+B_i,i-2).

Its reverse edge at the destination is one of that tile's short sides, not its clip. Three successive arrows rotate by -120 degrees, and B_i+B_(i-2)+B_(i-4)=0. Hence O^3=id, forming a genuine three-tile directed triangle with distinct sites and matching full shared sides. The three sites are pairwise adjacent, so their physical images are distinct even without global chart injectivity.

Let t_i be tile i's clip length. Its predecessor in this triangle sends its clip to one short side of tile i, so that short side has length t_prev. Call the opposite acute side u_i, and the other acute side v_i. By the pentagon normal form,

    u_i=t_i+t_prev,    K_i=2u_i v_i-t_i^2.                 (2)

The short side receiving the predecessor is in direction N_(i-1), so u_i is in direction N_(i+2), which points to the next ring tile around h. At the next ring tile the reverse side is v. Consequently, within each complete six-way ring, v_i equals u_(i-1) (indices here are ring indices, not triangle order). In plus chirality the predecessor/successor sense is reversed. The exact conclusion in either case is that there is a cyclic permutation f of each six-way ring with v_p=u_(f(p)). The labels u,v are consistently fixed by the local chirality. Both the clip arrow and the ring permutation use actual side contacts.

Equations (2) turn each complete clip triangle into a map from the three u-lengths to the three v-lengths. The key is a strict, uniform contraction for that map.

## 3. Universal polynomial contraction

For positive x put

    Phi(x) = x/2 + 2/x - 2 = (x-2)^2/(2x).

For a,b,c in [0,3] put a_i=(a,b,c), U=(a+c,b+a,c+b), W_i=7+a_i^2, and V_i^0=W_i/(2U_i), with all U_i>0. We prove

    sum_i Phi(V_i^0) <= (19/20) sum_i Phi(U_i).             (3)

Here is a fully specified finite integer certificate for the continuous cube. Clearing the positive denominator L=4 product_i(U_i W_i), set

    Q = sum_i (a_i^2-1)(2U_i^2-W_i) product_(j!=i)(U_j W_j),
    P = sum_i 2(U_i-2)^2 W_i product_(j!=i)(U_j W_j),
    R = 20Q-P.

Direct subtraction gives Q/L=sum(Phi(U)-Phi(V^0)) and P/L=sum Phi(U); therefore it suffices to prove R>=0. R has degree at most 5 in each variable, total degree 10, and 135 nonzero integer monomials.

On the box |a-1|,|b-1|,|c-1|<=1/100, write x=a-1,y=b-1,z=c-1. The constant and linear terms vanish. The quadratic part is

    16384(x^2+y^2+z^2) + 36864(x+y+z)^2.

The sums of absolute coefficients of the homogeneous degrees 3 through 10 are exactly

    1370112,2026752,1671936,903168,345408,91056,16032,1584.

For each monomial of degree d>=3, its absolute value on this box is at most 100^(-(d-2)) (x^2+y^2+z^2): retain any two factors and use |xy|<=(x^2+y^2)/2. The weighted sum of the eight displayed coefficient totals is <16384, as an exact rational comparison (approximately 13905.48). Hence R>=0 on this central box.

On the remainder, use tensor degree-(5,5,5) Bernstein coefficients. If R=sum r_pqr a^p b^q c^r, the coefficients on [0,3]^3, scaled by 1000, are the integers

    B_ijk = sum_(pqr) r_pqr 3^(p+q+r)
             C(i,p) C(j,q) C(k,r),
    C(i,p) = 0 if p>i, otherwise 10 binom(i,p)/binom(5,p).

This follows from the elementary binomial identity expressing x^p in the degree-5 Bernstein basis on [0,1]. Every basis function is nonnegative on its interval. Thus a box with all scaled coefficients nonnegative is certified. Bisect a box along a longest side (ties in a,b,c order). For each one-dimensional slice of six controls, repeatedly replace adjacent controls by their sum. At level k=0,...,5, multiply the first and last control by 2^(5-k) and place them in the kth left and (5-k)th right positions respectively. These are exactly the de Casteljau half-interval controls with common positive scale 32 relative to the parent scale (by the binomial theorem). This is an exact subdivision, not interval sampling. Stop if all controls are nonnegative or the entire box is within the central box proved above.

The standard-library Python certificate expands R directly from the three factored polynomials, checks its degree and the Taylor identities, and recursively applies precisely the stated integer subdivision and rational box tests. It terminates with 140 bisections, 137 nonnegative-control leaves and 4 central-box leaves, maximum depth 26. Both children of each split are checked, so these leaves cover the entire cube. No floating-point test participates in acceptance; the printed decimal is informational only. Reproduce with python3 sims/hex_pure_sixway63.py from the problem directory. The explicit formulas and finite exact calculations prove (3) for all real triples in the indicated domain.

## 4. Area perturbation, iteration, and integer rigidity

Set s=sqrt(A/7). Since K_i=2u_i v_i-t_i^2 and u_i,v_i>t_i, t_i^2<K_i<=A+D. For A sufficiently large under D<=A^gamma we have t_i/s<3. By (2), U_i=u_i/s is a sum of two normalized clip lengths, so U_i<=6; by the ring permutation, V_i=v_i/s<=6 as well in a complete pure neighborhood. Since 2U_i V_i>=7, both are >=7/12. On a clip triangle write e_i=K_i-A in [0,D]. Then

    V_i=V_i^0+delta_i,
    delta_i=7e_i/(2A U_i) in [0,6D/A],
    V_i^0 >= 7/12.

Using V_i>=V_i^0 and the square inequality (x+y)^2 <= (1+1/50)x^2+51y^2,

    Phi(V_i) <= (51/50) Phi(V_i^0)+51 delta_i^2/(2V_i^0).

Together with (3), this proves for every such clip triangle T

    E_out(T) <= (97/100) E_in(T) + 6000(D/A)^2,            (4)

where E_in=sum Phi(u/s), E_out=sum Phi(v/s). The constants are deliberately rounded upward: (51/50)(19/20)=969/1000, and the error per tile is at most 51*36*6/7 (D/A)^2 <2000(D/A)^2. Also Phi(U)<=5 on [7/12,6].

Let P_tot be the total number of pentagons anywhere in the tiling. For each integer area K and integer clip t<=sqrt(A+D), (1) determines xy=(K+t^2)/2; thus the number of noncongruent possibilities is at most its divisor count. The elementary uniform bound tau(m)<=C_epsilon m^epsilon follows by treating the finitely many primes p with p^epsilon<2 separately and using j+1<=2^j for the rest. Hence

    P_tot <= C_epsilon (D+1)(A+D)^(1/2+epsilon).           (5)

Suppose a central pure tile is deep enough to contain the following L-layer expansion, with an additional absolute local-chart margin. Start with its clip triangle S_0. Given the union of complete disjoint clip triangles S_(j-1), include them in S_j and add the entire triangle containing f^(-1)(p) for each tile p of S_(j-1). The triangle and ring permutations are physical and consistent wherever the local pure margin holds; each expansion uses at most three additional side steps. We may take the sets to be sets of actual tiles, merging any repetition. Each f^(-1)(p) belongs to S_j and maps to the distinct tile p. Consequently

    E(S_(j-1)) <= sum_(T subset S_j) E_out(T)
                <= (97/100) E(S_j)+2000 P_tot (D/A)^2,

where E(S) is the sum of input potentials over its tiles. All quantities are nonnegative. Iteration and E(S_L)<=5P_tot give

    E(S_0) <= 5 P_tot (97/100)^L
                + (2000/(1-97/100)) P_tot (D/A)^2.       (6)

Choose L=ceil(200 log A). Fix epsilon>0 with 3gamma+epsilon<1/2. Then by (5) the second term is O(A^(-3/2+3gamma+epsilon))=o(1/A), and the first is also o(1/A) because (97/100)^L<=A^(-6). For each of the three central tiles,

    (u-2s)^2 = s^2 * 2U Phi(U) <= (12A/7) E(S_0)=o(1).

Their integer u-lengths must all be equal for sufficiently large A. Equation (2) on a triangle then forces all three integer t-lengths equal as well: equality of consecutive sums of a three-cycle gives equality of the three summands. Finally their area differences equal 2u(v_i-v_j). Since u~2sqrt(A/7) and D<=A^gamma=o(sqrt(A)), the three integer v-lengths coincide. Thus the three distinct tiles have identical pentagon parameters and are congruent, contradiction.

The absolute chart margin plus the O(L) side-distance expansion prove the claimed logarithmic radius bound. There was no assumption about tile shapes or global curvature outside that margin.

## 5. From local radius to an impurity lower bound

For completeness the local theorem implies (T), not just an exclusion of large balls. Cone all nontriangular faces of the planar side-contact dual and its exterior as in A18 local charts section 2. Declare actual impure tiles and virtual centers of faces not consisting solely of pure tiles to be bad. A coned face whose ring is all pure must be an all-acute six-way face, and its center is good. Each pure tile retains exactly six incident triangles after its one six-way face is coned. Thus the equilateral triangle metric on the resulting sphere (a triangle cell complex if an exterior walk repeats edges) is flat away from the bad vertices.

The sum of degrees of actual impure tiles is O(I+1): each has at most six maximal sides, and each additional side subdivision at an interior junction consumes at least one acute corner at that junction of an impure tile. A pure acute corner is six-way and cannot occur at a straight-through subdivision. The number of such impure acute corners is at most 3I; bounded-valence incidences contribute only an absolute multiplicative constant. Boundary breakpoints and repeated exterior-walk incidences are bounded by the impure side-degree sum. Every bad coned bounded face has an impure incidence and at most six boundary incidences, and the exterior face degree is bounded by the impure degree sum. Added bad incidences therefore total O(I+1). The sum of cone angles at bad vertices is O(I+1).

A continuous radius-R neighborhood of the bad set has area at most (R^2/2) times that cone-angle sum. Indeed a minimizing geodesic from a nearest bad vertex meets no other bad vertex before its endpoint. Its radial unfolding is a local isometry from a subset of the corresponding cone disk, until encountering another bad vertex. The union of such disk images has area no larger than their total area; overlap only decreases area. Every good vertex within graph distance R of bad has a disjoint fixed-area disk of radius 1/4 contained in the continuous radius-(R+1) neighborhood. This proves an O((I+1)(R+1)^2) bound on the number of such good vertices. Our radius theorem puts every actual pure tile within graph distance O_gamma(log A) of an actual impure tile, hence in this neighborhood. Adding I gives (T).

## 6. Sharp limitation of a single-junction approach

The isolated six-way junction itself need not contain repeated shapes, even at exactly equal area. Take its six successive radial lengths

    12,21,20,15,16,22

and the six successive opposite clip lengths

    5,19,11,1,15,7.

Every consecutive pair x,y with its listed clip satisfies 0<t<min(x,y) and 2xy-t^2=479. Their six unordered (x,y,t) shape triples are distinct. Placing these pentagons in the six wedges at a common vertex realizes the matching radial sides without overlapping interiors. This is only a local star, not a partition of a convex hexagon. The certificate checks these six exact identities. Thus the radius theorem genuinely uses the additional neighboring-hole structure, not an unjustified assertion that a six-way vertex alone is impossible.

## Status and next gate

Author-level proof, exact finite real-polynomial certificate replayed locally, independent review pending. At this checkpoint the geometry, analytic iteration, and exact Bernstein calculation are not yet formalized in Lean. Q10.2 remains open for mixed pentagon/hexagon phases and other nongeneric maps, even with no large pure saturated patch. The natural next goal is a contraction or integral propagation mechanism across mixed holes, rather than a repeat of the ordinary-chart, bounded-branching or all-parallelogram results.
