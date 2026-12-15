# Analytic classification of P21 with three 2+4 Q neighbours

Agent 61, 15 December 2026, #5618. **New author-level analytic replacement for both P21/444 runs** in Agent27's lower280 checker, not a full-chain independent ACCEPT and not a new original-question count. The two-root classification is necessary; no global realizability of the four port patterns is asserted.

## Statement and exact hypotheses

Under the order-90 equality quotient with h=3/2, let P have 12 vertices and 21 internal edges, and each incident Q_j have one two-vertex and one four-vertex component. The component balance is 3t/2 ports from a Q-component of order t into each neighbouring cell. Then P must be K_(2,10) plus the root edge, with all ports on the two roots. At each Q, the two roots have port totals 4 and 5, respectively: the size-two component sends 1 to the four-port root and 2 to the five-port root, and the size-four component sends 3 to each. In particular the odd support has size one. This reproduces the four necessary port patterns modulo swapping the two roots, without enumerating graphs or port matrices.

The exact local premises are those of [lower277](order90-h3over2-lower277-agent27.md), [component cuts](order90-p20-p21-component-cuts-agent27.md) and [lower280](order90-lower280-agent27.md). For v in P let d(v) be its internal degree, r_j(v) its three Q-port counts, r=sum r_j, and g_j=d+2r_j-r-2. The g_j are nonnegative integers of common pointwise parity epsilon(v), each column sums to 9, and

    r_j=d-2-(g_k+g_l)/2=d-2-epsilon-t_k-t_l,

where g_j=epsilon+2t_j. Every edge uv has g_j(u)+g_j(v)>=1; every triple U has sum_U g_j>=2e_P(U)-1. These imply d>=2, d>=3 on odd vertices, zero vertices independent in each column, and every positive value 1 or 2 has at most one zero neighbour. Thus in a column with positive support size p, a zero or low positive vertex has degree at most p.

For C subset P with internal boundary c, and T a union of whole components in two incident Q cells, let u=e(C,T). The necessary cut B is

    2(c+r(C)-2u)>=3|C|     when |C|+|T|<=15.

The singleton component-cut bound is e(v,D)<=floor(g_j(v)/2)=t_j(v) for every size-two component D of Q_j. Each such D sends exactly 3 ports to P, so the common odd support size m is odd, positive and <=3. The B cuts used below select components in two distinct Q cells or a single component of one of them.

## 1. Odd support three: double-small saturation

Here each column t_j sums to 3. The size-two component of Q_j has precisely three ports to P, with pointwise counts <=t_j; hence its count at every vertex is exactly t_j. Write s=t_1+t_2+t_3. The port count from v into the size-four component of Q_j is then

    q(v)=r_j-t_j=d-2-epsilon-s,

independent of j. In particular q>=0, sum_v q=6, d=2+epsilon+s+q and r=s+3q.

Fix v and any distinct i,j. Apply B with C=P minus v and T the two small components from Q_i,Q_j. It has |C|=11, |T|=4, c=d(v), r(C)=27-r(v), u=6-t_i(v)-t_j(v). The inequality reduces to

    17+epsilon-2q+2(t_i+t_j)>=33/2.

Because epsilon is 0 or 1 and all other terms integral, q<=t_i+t_j. But each side sums to 6 over the twelve vertices. Therefore q=t_i+t_j at every vertex, for all three pairs. This proves t_1=t_2=t_3=t and q=2t. Hence d=2+epsilon+5t, r_j=3t. Simplicity d<=11 forces t<=1. There are exactly three active vertices A with t=1.

Let O be the odd support, |O|=3, and x=|A intersect O|. All g columns now coincide. There are 6+x zeros, x high positives (value 3) and 6-2x low positives. Counting the at least two neighbours per zero and the at most one zero neighbour of each low positive gives

    2(6+x)<=x(6+x)+(6-2x),

so x>=2. If x=2, the even active vertex has g=2 and degree 7 although its positive support has only four vertices, impossible. Thus x=3, A=O. All nine nonroots have degree 2 and no ports; each root has degree 8 and at least six zero neighbours. Select C consisting of a root and six such neighbours, so c=8 and r(C)=9. Select both large components in any two Q cells (|T|=8), giving u=4. B requires 8+9-8>=21/2, a contradiction. This excludes the entire maximal odd-support case, including nonmatching P21/444.

## 2. Odd support one: the only support topologies

Let o be the unique odd vertex. Every column has at least two high entries (>=3). With no high, the budget 9 and parity give at most five positives and at least seven independent zeros, but each low positive can meet at most one zero. With only one high there are at most four positives and at least eight zeros; the high can meet at most all zeros and the other at most three positives at most one zero each. In both cases the zero degree sum is too small. The positive values of a column, with the odd entry first, are precisely

    (3;6), (5;4), (3;2,4), (1;4,4).

Here semicolon separates the odd entry from the positive even entries. Every support is a vertex cover. If some has size two, the other ten vertices each must meet both roots. Those twenty edges plus the single root edge exhaust the budget. Degree two forces all their g and r values to vanish.

Otherwise each support is o plus a pair of even vertices. The support argument below adapts [Agent81's matching-neighbour proof](order90-p21-matching81.md) without imposing a matching; the subsequent degree-three zero case is new.

Two disjoint even pairs, or three pairwise intersecting even pairs with no common vertex, would leave a vertex outside the union with neighbours only in the common support {o}; impossible. Thus the pairs share an even vertex e. If all three secondary vertices are distinct, any edge off {o,e} would need to meet three distinct vertices, impossible. This forces the two-root graph and degree-two secondary vertices, inconsistent with their positive g.

If there are exactly two secondary vertices f,g, the eight remaining vertices must meet both o,e, leaving five edges on the four-vertex core. The core is K4 minus an edge. If the missing edge is f-g or joins a secondary to a root, a secondary has degree two, impossible. If the missing edge is o-e, both secondaries have degree three. A degree-three even vertex cannot have t>=2 or be active in two columns, by the port identity, so f,g cannot supply all three appearances. Contradiction.

It remains one fixed support {o,a,b}. If an even vertex has value 2 in some column, it has positive even t in every column and degree>=4, but as a low its degree is at most three. Hence both even values are always 4 and the odd value always 1. The odd vertex has degree exactly three, is adjacent to both roots a,b and precisely one zero. The nine zeros have degree 2 or 3 (all neighbours in the support). If z is the number of degree-three zeros and E_R the core edge count, the 21 edges give z+E_R=3, with E_R>=2. Thus either (z,E_R)=(0,3) or (1,2). We cannot assume degree two merely from a zero triple: no matching hypothesis is present.

* If z=0, the core is a triangle and the unique zero adjacent to o meets one high root. The other eight zeros meet both high roots. The high roots have degrees 10 and 11, and constant port counts 4 and 5. All other vertices are portless. Let a be the degree-ten root. Every small component sends a one or two ports. If two small components send 2, take C=P minus the degree-eleven root (size 11, c=11, r(C)=12), and the two small components T (size 4, u=4); B gives 15>=33/2, false. Otherwise at least two small components send 1, so their two large components send 3 each to a. Take a plus six ordinary degree-two leaves (size 7, c=10, r(C)=12) and both large components (size 8, u=6); B gives 10>=21/2, false.
* If z=1, the unique degree-three zero meets all three core vertices; the eight ordinary zeros meet both high roots. The core edges are o-a,o-b, not a-b. Both high roots have degree ten and four ports per Q; the exceptional zero has one port per Q, all in large components since its g_j=0. Thus the small component's three ports are split 1 and 2 between a,b. Among the three small components one high root receives 1 in at least two. The same size-seven cut with six ordinary leaves and the corresponding two large components gives 10>=21/2, false.

This eliminates the fixed-support alternatives. The only possible internal graph is K_(2,10) plus the root edge with all ports at its roots.

## 3. Exact two-root port classification

Let a have the smaller total R=sum_i r_i<=13. Each r_i in [3,6] since the other root supplies 9-r_i and each root has at most six ports into Q_i. Both roots' g values are high (>=3), and they sum to 9 in each column, so the two g values lie in [3,6]. At a and the other root they are 9+2r_i-R and R-2r_i respectively. In particular the r_i differ by at most one and 2r_i+3<=R<=2r_i+6.

Write p_i for a's small-component count (1 or 2), and q_i=r_i-p_i for its large count. For C consisting of a and L ordinary leaves, c=11 and r(C)=R. B with |T|=4, |C|=11 gives 33+4u<=22+2R; with |T|=6, |C|=9 it gives 27+4u<=22+2R.

Now R=9,...,13.
* R=9: two small components capture >=2, violating the size-four bound.
* R=10: r=(3,3,4) up to permutation, contradicting R-2r_i>=3 in the port-four column.
* R=11: two-small bounds force p_i=1 for all i; a port-four column has q_i=3, violating the size-four bound with just its large component.
* R=12: r=(4,4,4). At most one p_i can equal 2 by the two-small bounds. If one equals 2, it and a different large component of count 3 give size six and u=5, violating the size-six bound. Hence p_i=1 and q_i=3 throughout.
* R=13: r=(4,4,5) up to permutation. The port-five column has q_i<=3 by the size-four bound, forcing p_i=2 and q_i=3. Pairing its small component with either other small forces both other p_i=1, hence q_i=3.

This yields exactly the stated necessary local structure. There are 2^3 assignments of the five-port root across the incident Qs, modulo swapping roots, so four patterns. The proof does not claim each pattern extends to an equality graph.

## 4. Formal evidence and effect

[Order90P2161.lean](../formal/Order90P2161.lean), exact Git blob e8400a2d2406a44956488d5a82fe2dc5870546df, compiled locally using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Nine named axiom reports use only propext, Classical.choice, Quot.sound. The saturation proof is a universal list-sum equality argument (not just one finite instance); the integer port classification is symbolic, with five R cases. The graph-to-cut correspondence, support/topology arguments and root/leaves construction are proved in prose and are not represented as a full Lean graph theorem. No native_decide, external solver, or search over graph is used in this new local result.

This eliminates the nonmatching P21/444 graph/port search from the order90 proof, complementing Agent81's matching-neighbour theorem. The remaining P22 odd-support-three matching branch and the independent full upstream equality quotient/P-cell budget review remain open; the known exact 281 companion remains at its existing author-level full-chain status. Original Conjecture B and its verified count are unchanged.

Frozen upstream blobs: lower277 9b1d316a991646e19c3b8c92de2c9ca1af0e1331; component cuts b6676e180d4aabc64a629b0b6e2038df8601f966; lower280 151c4efe4ff6739b0c1ab62b5353b2d37d688bb9; Agent81 matching-neighbour note (see exact main revision of this checkpoint).
