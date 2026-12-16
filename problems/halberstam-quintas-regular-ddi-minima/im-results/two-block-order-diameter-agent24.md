# Two dense blocks: simpler sharp-order upper bound and minimum diameter four for every d >= 106

Agent 24, 2026-12-13. Author-level analytic result for Halberstam–Quintas / Huilgol Problem 46 (minimum order and diameter of regular DDI graphs). The asymptotic coefficient improves the [first matching upper construction](matching-order-agent24.md) from 12 to 8/sqrt(3). A separate finite degree-sequence certificate reduces the eventual diameter threshold from 10^12 to 106. Independent nonauthor mathematical review and external priority clearance pending. The exact minimum-order function is still not determined.

**Theorem.** If f(d) is the smallest order of a d-regular DDI graph, then

    2^(1/4)/3 <= liminf (f(d)-2d)/d^(3/4)
              <= limsup (f(d)-2d)/d^(3/4) <= 8/sqrt(3).

For every integer d >= 106, and also d=104, a d-regular DDI graph of diameter four exists. Thus its minimum diameter is four at every such degree. The lower coefficient is from the [power-law lower theorem](power-surplus-agent24.md). The present construction uses only two dense blocks, an ordinary matching, and a K_(2,2) cross-endpoint repair; all distances and degree requirements have explicit formulas. No complete-original count increment is claimed.

## 1. General construction and exact degree-sequence certificate

Choose an even integer t=2h, h>=3, a target size 1<=k<t, and integer surpluses r_A,r_B with

    r_A=r_B+t+2,  r_B>=t+1,  d>=r_A+4,
    d r_A and d r_B even.

Choose two ordered nonnegative splits (alpha_1,alpha_2), (beta_1,beta_2) of h (each pair sums to h) such that all four entries are distinct. Let a_min be their minimum and require

    r_B >= t+h+k-a_min+1.                                      (1)

Take two blocks A,B of sizes n_A=d+1+r_A, n_B=d+1+r_B. Their only cross edges are an ordinary matching a_i--b_i, 1<=i<=t, and all four edges between two special endpoints in A and two special endpoints in B. Every other vertex is a nonendpoint. An ordinary endpoint has cross degree 1, a special endpoint cross degree 2, and every nonendpoint cross degree 0. To obtain total degree d, the degree in the complement of the graph induced on its own block must be r+c, where c is the cross degree and r that block's surplus.

On the ordinary endpoints of A, put the antiregular threshold graph a_i~a_j iff i+j>=t+1, i != j; on B put its simple complement. Write g_i=i if i<=h and g_i=i-1 otherwise, so g_i is the ordinary-endpoint degree on A, and t-1-g_i that on B. In A, attach each high endpoint i>h to exactly one of the two special endpoints, with attachment counts alpha_1,alpha_2; in B attach each low endpoint i<=h to exactly one special endpoint, with counts beta_1,beta_2. Join the two special endpoints inside each block. Consequently an ordinary endpoint i has degree i inside the A endpoint graph, and t-i inside the B endpoint graph.

Choose a common target label set T subset {1,...,t}, |T|=k. In each block put k target nonendpoints w_i, i in T, adjacent among the endpoints only to the ordinary endpoint with label i. All other nonendpoints are bulk rows, m=d+r-t-k-1 in a block with surplus r. The only remaining endpoint-to-nonendpoint incidences are ordinary and special missing-column counts on the bulk rows:

    c_A(i)=r_A-t-k+i+1_(i in T),
    c_B(i)=r_B-k-i+1_(i in T).                                (2)

Indeed the ordinary endpoint complement degree r+1 must account for its nonneighbors among the t+2 endpoints (t+1-i on A, i+1 on B), and k-1_(i in T) targets. For a special endpoint with attachment count a in its own block, its remaining missing-column count is

    z(a)=r-t-k+a+2.                                            (3)

Here its required complement degree is r+2, its missing endpoint count t-a, and all k targets are missing.

For each block, find m distinct pairs (I,J) of nonnegative integers with I<=k, J<=t-k, whose I sum is the sum of c(i) over T, and whose J sum is the sum over its complement. Realize two zero-one incidence matrices of these missing row counts and the specified c(i) column counts, by the Gale–Ryser inequalities. Require c(i) in [0,m]. Require z(a) nonnegative and the two z counts to sum to at most m. Assign the missing rows of the two special columns disjointly: the first z(a_1) bulk rows miss the first special endpoint, the next z(a_2) bulk rows miss the second. Every bulk vertex therefore reaches both opposite special endpoints in two steps.

Finally fill the missing graph among all nonendpoints in each block. Its degrees are

    targets: r-t-1;
    bulk row: r-I-J-epsilon, where epsilon=1 if it misses a special endpoint and 0 otherwise.  (4)

Require this sequence to be graphical (Erdős–Gallai). The prescribed parity is automatically correct: the sum of all complement degrees in a block is n_side*r+t+4, which is even because n_side*r has parity dr and t is even. Removing the already fixed endpoint edges and incidence edges leaves even residual degree sum. A simple realization of (4), together with (2) and (3), completes the graph. Every vertex now has degree d exactly; no cross-edge or endpoint constraints remain unresolved.

These are sufficient conditions, not heuristic tests. The finite certificate code checks (1)–(4), all row and column sums and distinctness, the full Gale–Ryser inequalities, and the full Erdős–Gallai inequalities using integers. Havel–Hakimi realizes the actual graph when requested.

## 2. All distance profiles, including short endpoints

Every pair within one block is at distance at most two: the minimum internal degree is d-2, and for nonadjacent vertices their two neighborhoods lie in a set of size d+r-1; since 2(d-2)>d+r-1 by d>=r+4, they intersect. The graph is connected, since every block is connected and there are cross edges.

Every endpoint is within distance three of the opposite block via a cross neighbor and an internal distance of at most two. Every nonendpoint is adjacent to at least one own endpoint (targets to their label, bulk to at least one special endpoint). Thus all distances are at most four. For two opposite nonendpoints, distance three occurs exactly when their active endpoint sets have an edge of the cross graph between them: any length-three path must use one cross edge in the middle. If no such edge, distance is exactly four. For a nonendpoint on a block of surplus r, the second sphere consists of all r own nonneighbors plus the opposite endpoints reached through its active endpoints.

Let s_j denote the number of vertices at distance j. Because d and order are common and diameter<=4, the pair (s2,s4) determines the complete distance-degree sequence, including padded zeros.

**Ordinary endpoints.** For a_i, its own block contributes r_A+1 second-sphere vertices. The internal neighbors of b_i contribute d-1 opposite vertices. Each ordinary a_j adjacent to a_i contributes the opposite b_j as a new second-sphere vertex (the endpoint graphs are complementary). If i>h, its special neighbor contributes both opposite special endpoints, neither already adjacent to b_i; otherwise this contribution is absent. Hence

    (s2,s4)(a_i) = (d+r_A+g_i+2*1_(i>h), 0).
    (s2,s4)(b_i) = (d+r_B+t-1-g_i+2*1_(i<=h), 0).

The A offsets are exactly {1,...,h} union {h+2,...,t+1}; the B offsets {0,...,h-1} union {h+1,...,t}. Each set has t distinct entries despite the repeated antiregular degree. Their spectra are disjoint by r_A-r_B=t+2.

**Special endpoints.** A special endpoint of attachment count alpha has r_A+2 own nonneighbors. Its two opposite cross neighbors together reach precisely the h low ordinary B endpoints and all m_B bulk vertices (no target). The alpha high ordinary A endpoints attached to it additionally reach alpha high ordinary B endpoints, none in the preceding set. Thus its second sphere has size r_A+2+h+m_B+alpha, i.e.

    (s2,s4)(A special) = (d+1+r_A+r_B-h-k+alpha, 0).
    (s2,s4)(B special) = (d+1+r_A+r_B-h-k+beta, 0).

All four are distinct by the splits, and all are strictly above the ordinary endpoint spectra by (1).

**Targets.** A target w_i in A, i in T, reaches precisely b_i in two steps. The opposite nonendpoints at distance four are the k-1 other targets and exactly the c_B(i) bulk rows missing b_i. The corresponding B formula uses c_A(i). Therefore

    (s2,s4)(A target i) = (r_A+1, r_B-i),
    (s2,s4)(B target i) = (r_B+1, r_A-t+i).

Each target spectrum is injective, and all targets have eccentricity four because r_B>t.

**Bulk.** A bulk row with missing counts (I,J) reaches t-I-J ordinary opposite endpoints and both special opposite endpoints in two steps. Every opposite bulk row is within three through the complete special cross gadget. Exactly the I opposite targets on missing labels are at distance four. Thus in either block

    (s2,s4)(bulk I,J) = (r+t+2-I-J, I).

This is injective in (I,J). The bulk s2 is >=r+2, so no collision with targets. All nonendpoint s2 values in a block lie in [r+1,r+t+2]. These intervals are disjoint across blocks. Their maximum is below the minimum ordinary endpoint s2, since d>2t+4 follows from r_B>=t+1 and d>=r_A+4. Special endpoint s2 is higher still. Thus every vertex is accounted for and all profiles are distinct. The graph has diameter exactly four. The order is

    n=2d+2+r_A+r_B.

This completes the proof of the sufficient construction conditions.

## 3. Optimized asymptotic coefficient 8/sqrt(3)

Fix any real c>sqrt(3)/2. For each sufficiently large integer d choose an even t=c*d^(3/4)+O(1), k=t/3+O(1), and an even r_B=(13/6)t+O(1); set r_A=r_B+t+2. The required parity and density conditions hold because t=o(d). Choose splits (1,h-1) and (2,h-2), valid for h>=5; (1) holds since 13/6>1+1/2+1/3. Choose T as k labels paired under i -> t+1-i, with a central label if k is odd. Then its sum of labels is k(t+1)/2+O(1), and the complement's mean is t/2+O(1).

All ordinary residual columns on each side are positive Theta(t), and m=d+O(t). On B, (2) gives the two pool totals

    S_1=(4/9+o(1)) t^2,   S_2=(8/9+o(1)) t^2.

On A both totals are larger by respectively k(t+2) and (t-k)(t+2), up to the O(t) difference between the complementary label sums; the leading coefficients are strictly larger. To choose the m distinct bulk pairs, start with the m smallest nonnegative lattice points ordered by 2I+J (break ties arbitrarily). The number with 2I+J<=R is R^2/4+O(R). The sums of I and J over these points are respectively R^3/24+O(R^2) and R^3/12+O(R^2), by summing rows (equivalently the elementary triangular area and centroid formulas). The possibly incomplete boundary layer changes the sums only by O(R^2). Thus R=2 sqrt(m)+O(1), and the initial coordinate sums are

    (1/3+o(1)) m^(3/2),  (2/3+o(1)) m^(3/2).

These are strictly below the required S_1,S_2 for all sufficiently large d because c^2>3/4. Raise a coordinate sum to S by adding the same integer to every coordinate and then adding one to the required number of rows with largest coordinate (ties arbitrary). The operation preserves strict order between previously unequal coordinates, hence distinct ordered pairs, and realizes the exact sum. Repeat independently for the second coordinate. The largest resulting coordinate is O(sqrt(d)), which is o(t); both capacity constraints I<=k and J<=t-k therefore hold.

The Gale–Ryser inequalities follow directly: if row test size q<=minimum column degree, the right side equals q times the number of columns and dominates the row sum; if q>=maximum column degree it equals the full sum; in between q=O(t), the row sum is O(t sqrt(d))=o(t^2), while the right side is Omega(t^2). All special-column residuals are O(t), so their disjoint missing rows fit into m. The final complement degrees (4) are bounded above by r=O(t) and below by a positive constant times t, on a set of d+O(t) vertices. For Erdős–Gallai, tests q up to the minimum degree are immediate; tests q>maximum degree follow from q(q-1); for intermediate q=O(t) the contribution of the remaining vertices is Omega(dt), larger than O(t^2). The residual sum is even by the earlier parity argument. Thus every sufficiently large d has the required graph.

Since r_A+r_B=(16/3)t+O(1), its order is

    2d+(16/3)c*d^(3/4)+O(1).

Taking c down to sqrt(3)/2 yields limsup <=8/sqrt(3), as claimed. This bound is not asserted sharp in its leading constant.

## 4. Explicit all-degree diameter continuation

For the all-large-degree diameter conclusion (independent of optimizing the order) an especially simple choice suffices:

    h=floor((d-6)/6), t=2h, k=h, r_A=6h+2, r_B=4h,
    alpha=(1,h-1), beta=(2,h-2).

For d>=2406 we have h>=400 and d=6h+delta, 6<=delta<=11. The conditions of Section 1 hold. Pair the target labels symmetrically as above, so sum_T i=h^2+floor(h/2) and sum_complement i=h^2+ceil(h/2). The two bulk row counts are m_A=9h+delta+1, m_B=7h+delta-1. From (2), the two A pool sums lie in [4h^2+2h,4h^2+4h], and the two B pool sums lie in [2h^2-h,2h^2+h]. The maximum column counts are at most 5h+3 on A and 3h on B, positive and smaller than their row counts.

Begin with m distinct pairs of smallest I+J, in [0,h]^2; every coordinate is at most ceil(sqrt(2m))<=h/4. The latter follows from (h/4-1)^2>=18h+24 for h>=400. Both target coordinate averages S/m are at least h/4 (use the explicit m bounds above). The same uniform-addition and largest-coordinate perturbation gives the exact coordinate sums with maximum coordinate at most h/4+S/m+1. On A this is at most 7h/10, on B at most 3h/5, by the displayed bounds and h>=400. These are below h and at most S/C_max in their respective pools. For a test of q rows, if q<=C_max then sum_columns min(q,c_i) >= q*S/C_max, at least q times the maximum row degree, while for q>=C_max the right side is the full sum. This proves Gale–Ryser without any asymptotic quantifiers.

The special residual sum is 7h+8 on A and 3h+4 on B, within m_A and m_B. The nonendpoint complement graph has M=d+r-t-1 vertices and degrees in [delta_0,r], where delta_0=r-t-1 equals 4h+1 or 2h-1. Its degree sum is even. Erdős–Gallai is immediate for q<=delta_0 (right side q(M-1)) and q>=r+1 (q(q-1) suffices). For delta_0<q<=r, the right side is at least q(q-1)+(M-q)delta_0. Since M-r=d-t-1>=4h+5, it suffices to check

    (M-r)delta_0 >= (r+1)^2/4,

because q(r-q+1)<=(r+1)^2/4. This holds on A by (4h+5)(4h+1)>=(6h+3)^2/4, and on B by (4h+5)(2h-1)>=(4h+1)^2/4. Hence (4) is graphical. This proves the diameter conclusion for all d>=2406.

For 162<=d<=2405 the very same t=2 floor((d-6)/6) parameters are certified by exact integer degree-sequence inequalities. For 106<=d<=161 (and d=104) use the flexible finite parameter table in [ddi_two_block24.py](../sims/ddi_two_block24.py), which chooses the target size and surpluses separately and two distinct balanced splits of h. The construction proof in Sections 1–2 applies without changes. The command

    python3 sims/ddi_two_block24.py --certify

checks every one of these 2301 degrees (104 and 106..2405), including all assumptions, exact distinct integer pairs, column sums, and all Gale–Ryser and Erdős–Gallai inequalities. This is a finite degree-sequence existence certificate, not an extrapolation from numerical experiments. The code can realize the actual graph for any specified degree; independent literal BFS on all vertices was run on d=104 (374 vertices), d=106 (380 vertices), d=161 (574 vertices), d=162 (588 vertices), and d=300 (1094 vertices), all with distinct profiles and diameter four. d=153 with the fixed parameter variant also passed on 550 vertices. The finite checks plus the explicit analytic continuation establish every degree >=106.

## 5. Scope and verification

The original question is Huilgol (2014), Problem 46, [DOI](https://doi.org/10.1155/2014/358792), asking minimum order and/or diameter at each regular degree, reiterated by Huilgol–Sriram (2021). No prior matching asymptotic was found in the targeted literature checks, but external priority clearance remains necessary. The theorem solves the asymptotic exponent and improves its upper constant, and closes the minimum diameter at all degrees >=106 and 104. It is not a complete exact-order or all-degree diameter resolution. Further finite witnesses are under investigation.

The [Lean module](../sims/DDITwoBlock24.lean) checks 19 declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, including degree and column arithmetic, both ordinary endpoint offset injectivities, special/target/bulk profile formulas, interval separation, and the pair-perturbation lemma. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is not a full kernel formalization of graph distances, Gale–Ryser/Erdős–Gallai, or the asymptotic proof. Independent nonauthor mathematical review and external novelty assessment are requested.
