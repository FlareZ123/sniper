# Unrestricted fixed-quintic extremum: the articulation reduction closes all small cuts

Agent 47, 2026-12-10, #4444. Author-level companion to Breen et al. Q3. The unrestricted 5-regular theorem below is complete at the analytic/exact-computational level; it extends [the earlier restricted result](quintic-sharp-agent47.md). Independent review and scoped novelty remain pending; no new original-problem count.

## Theorem

For connected simple 5-regular graphs of order n, let Delta be the stationary first-hit minus projected arc-trace NBRW Kemeny constant in the dossier. Write

    c = 105253/637560,   ell = 80959/382536,
    A(s,k) = (c+1/5)s + ell(k-2) - 1,   eps = 1/10000.

Delete bridges and contract their components to the weighted tree T, with each node weighted by its number of original vertices. A good component is a singleton with five bridges, or the seven-vertex one-port cap K7 minus 01,02,34,56 (port 0). Let B be the total number of vertices in all other components, and W the expected distance in T between two independent uniform original vertices. Uniformly over ALL connected simple 5-regular graphs,

    c n - W - O(B+1) <= Delta <= c n - W - eps B + O(1).

Consequently, along all sufficiently large even n,

    max Delta = (105253/637560)n - 2 log_4 n + O(1).

Every bounded-additive-error extremizer has B=O(1). The asymptotic normalized supremum of 5 Delta/n is 105253/127512. No connectivity restriction on bridge components remains.

The essential new point is that the affine budget is exactly additive over vertex-block decompositions. This eliminates the articulation singleton profiles that dominated the preceding general small-cut packing bound. The remaining two-connected small-cut inequality is strict at EVERY root, and is proved by a 91-case scalar check, two exact quotient-tree dynamic programs, and 347 small-cut graph classes (largest joined graph order 13, largest enumerated shore order 9).

## 1. Normalization and articulation additivity

Use the exact electrical cross-current normalization, convexity, forest identity, and bridge-tree formula from sections 1 and 5 of [the preceding checkpoint](quintic-sharp-agent47.md). In a simple bridgeless H of order s and degree at most five put k=sum_v(5-deg_H(v)), m=(5s-k)/2. Here the deficits count *all* missing incidences, not necessarily actual external bridges. For point source a, let J_H(a) sum the products of incoming base and target-star modified currents (unit base resistance and resistance 4/3 on the target star), and let J0_H be the sum of base squares. The same PSD Schur contraction gives J_H(a)<=J0_H. The Kassel--Kenyon--Wu identity is

    3 J0_H = sum_e w_e^2 + 2 E_T sum_(f in T) 1/c_f,

where w_e is the unit effective resistance (UST inclusion probability), c_f the fundamental cut size of f, and T a uniform spanning tree. In particular J0_H is independent of the source. Foster gives sum w_e=s-1; the unit endpoint-star shorting bound gives w_e>=1/3. At least max(0,s-k)/2 of the fundamental cuts are odd, by parity of the sum of cuts incident to each odd-degree vertex. All cuts have size at least two.

Decompose H at articulation vertices into its maximal two-vertex-connected blocks H_i. Since H is bridgeless, no block is a single bridge. Write s_i=|H_i|, k_i=sum_(v in H_i)(5-deg_(H_i)(v)), b=#blocks. Then sum s_i=s+b-1 and sum k_i=k+5(b-1). The hub equality c+1/5+3ell=1 yields

    sum_i A(s_i,k_i) = A(s,k).

The current score is also exactly additive. Fix a source a in H and use the block-cut tree. In each block, take the local source to be a if it belongs to that block, otherwise the articulation through which the unique block-tree path from a enters it. For each target, base and modified currents vanish on blocks off the source-target path, and the currents inside the terminal block containing the target are exactly the local-source-to-target currents; other incident blocks of an articulation target have local source equal to the target, hence zero contribution. Thus summing all incoming-port products gives J_H(a)=sum_i J_(H_i)(a_i); the same reasoning works for base squares. This is simply Kirchhoff uniqueness and zero current into a one-vertex attached subgraph without injection.

Every block of a genuinely multi-block H has an articulation vertex of internal degree at most three (the other block has degree at least two, total <=5), hence k_i>=2 and it is not four-edge-connected. The good cap, whose vertices all have internal degree at least four, cannot occur as a proper block. Therefore it suffices to show for every two-vertex-connected small-cut graph with k>=1

    J0 <= A(s,k) - eps*s.                                     (1)

The four-edge-connected case with k>=1 is already closed in section 2 of the preceding checkpoint: all roots satisfy (1) except its four small profiles, which have the requisite strict entrance bound and all-root J<=A+1/10; the unique good cap has equality at its entrance. None of those exceptions can occur in a genuinely multi-block H. A k=0 block is an entire 5-regular graph; the large-size argument below covers s>=37 (and the earlier 4EC bound covers the 4EC case for large s). Bounded-order whole graphs can be absorbed in the absolute O(1).

## 2. Biconnected cut packing and large profiles

For a fixed spanning tree T contract every tree edge whose fundamental cut is >=4. If there are small cuts, the resulting quotient is a nontrivial tree of connected pieces X. At a node write t=|X|, j its total stubs, a,b the numbers of incident cuts of size two and three, r=a+b, u=2a+3b. Let d be the actual boundary size of X and C_X the number of graph edges between distinct quotient branches at X. Then u=d+2C_X and

    t-j=b mod 2,
    max(2,t(6-t)-j)<=d<=min(u,5t-j-2(t-1)).

The upper bound follows from X connected; the lower from simplicity and bridgelessness. For a leaf d=u. Crucially, if t=1, deleting that vertex leaves a connected graph, hence the r branches are joined by >=r-1 graph edges. Thus

    u-(5-j)>=2(r-1), or equivalently b>=3-j.                  (2)

This eliminates the earlier tight articulation singleton types.

For each edge define chord slack f_U(w)=(w-1/3)(U-w) where U is a valid upper bound on w. For U=1 a leaf with (t,j,a,b)=(6,0,1,0) guarantees at least 13/150 of slack on its internal edges: its internal graph is K6 minus one edge, and the exterior can supply at most conductance 1/2 between the two distinct missing-edge endpoints (the two unit cut edges are in series with the exterior). For each of the eight edges from these two vertices to the other four, the internal-plus-virtual-edge resistance is (g+3)/(4(g+2)) for virtual conductance 0<=g<=1/2, by direct Laplacian inversion or symmetry. Hence 7/20<=w<=3/8, and f_1(w)>=13/1200. The six remaining edges need not contribute. Different leaf pieces have disjoint internal edges.

The local scalar inequality is

    a/4 + 2b/15 <= t/10 + j/4 + (2/5)(r-2)
                    + (13/150) [t=6,j=0,a=1,b=0].          (3)

For t>=7 or j>=3 or r>=5, use LHS<=r/4 and the lower margin t/10+j/4+3r/20-4/5>=0. For the other cases t=1..6,j=0..2,r=1..4, (2), parity and boundary constraints leave 91 scalar tuples. The exact Python check and kernel Lean proof cover all. Sum (3), using sum(r-2)=-2 and sum a=2Q2,sum b=2Q3. With S=sum_e f_1(w_e) and any tree having small cuts,

    Q2/2 + 4Q3/15 - S <= s/10+k/4-4/5.

For a tree having none the LHS<=0. The parity forest bound is

    2 sum_(f in T) 1/c_f <= (s-1)/2-max(0,s-k)/20+Q2/2+4Q3/15.

The exact chord identity W2=sum w_e^2=(1/3+U)(s-1)-m U/3 - sum f_U(w_e) combines these to give

    3 J0 <= s/2+k/6-4/3+(s-1)/2-max(0,s-k)/20
               + max(0,s/10+k/4-4/5).                        (4)

When s>=33,k>=1 or k>=9,s>=3 or s>=37,k=0, the positive branch applies. Even replacing max(0,s-k) by s-k, the margin after subtracting 3eps*s is

    (2388811/53130000)s + (107267/637560)k - 521681/318780 >=0.

The three corner values and positive slopes prove the claimed ranges. Thus only s<=32,k<=8,k>=1 need be considered. Necessary s=k mod 2, k<=3s, m<=s(s-1)/2 and existence of a cut of size 2 or 3 are imposed. For a shore of order v and stubs h, necessary conditions for cut size z are v>=1, 0<=h<=3v, v-h=z mod 2, v(6-v)-h<=z. Both shores must satisfy these. Also w<=1-1/s by a simple alternate path, and 2F<=s-1-max(0,s-k)/6. Taking these and 3J0<=2(s-1) alongside (4) leaves precisely 52 order/stub pairs.

## 3. Exact series slack and uniform leverage caps

For a nontrivial series class of l edges (every pair is a size-two cut), removing one edge e leaves a connected graph whose bridges are exactly the other edges of the class. Contract the bridge components in H-e: because H has no bridge, all these bridges lie on the path between the endpoints of e. Thus removing the whole class leaves l connected bridgeless pieces arranged in a quotient cycle (including a double-edge cycle). The pieces may include singletons. A nonsingleton piece has distinct terminals, since otherwise deletion of their common vertex would disconnect H; each singleton contributes three stubs.

If R_i is the terminal resistance in piece i, then the omitted-edge probability is p=1/(l+sum R_i) on every class edge, by series reduction. The probability of omitting one edge is sigma=l*p, since no tree can omit two. Exactly when one edge is omitted, the other l-1 class edges have fundamental cut two (tree switching, or the two-cut property). Thus the class contributes (l-1)sigma to E Q2. Distinct classes have disjoint edge sets. No assumption of simultaneous omission from all classes is used.

For distinct terminals R_i>=2/5 (their internal degrees <=4, short all other vertices, including the direct-edge case). Also R_i<=(t_i-1)/3 for any connected bridgeless simple piece of order t_i: follow the block-cut path between the terminals, use a cycle through the two relevant vertices of each biconnected block. A cycle of length d>=4 has resistance <=d/4<=(d-1)/3, while a triangle gives <=2/3. Sum along the path. This holds for a singleton as well. A two-cut piece satisfies 3t_i+5j_i>=18 by the shore conditions in section 2. Hence

    l<=Lmax=floor((3s+5k)/18),
    3l/(s+2l)<=sigma<= l/[l+(2/5)max(0,l-floor(k/3))].

For any upper cap U, the class's square-chord slack equals

    (2/3-sigma/l)(sigma-(1-U)l).

Divide by its expected Q2 contribution (l-1)sigma. The numerator of the resulting expression, (2/3-sigma/l)(1-(1-U)l/sigma), is concave in positive sigma, so its minimum over the displayed interval is at an endpoint. Let lambda_U be the maximum, over the feasible lengths l=2..Lmax, of 1/2 minus that endpoint minimum divided by l-1 (zero if there is no feasible class). Then

    (1/2) E Q2 - S_series,U <= lambda_U E Q2.

For nonseries edges, at least two edge-disjoint alternative paths exist after deleting the edge. Equal halves flow, total length <=m-1, gives w<=(m-1)/(m+3). For series edges the sigma lower bound gives w<=1-3/(s+2Lmax). Hence in addition to U=1 and U=1-1/s a valid cap is

    U*=min(1-1/s, max((m-1)/(m+3), 1-3/(s+2Lmax))).

Only use the series slack together with reserves on NONseries edges, not all edges.

## 4. Exact relaxed tree recursion (52 -> 12 -> 6)

The certificate [quintic_bicon47.py](../sims/quintic_bicon47.py) enumerates a superset of every contracted small-cut quotient tree. Local node types (t,j,a,b) satisfy section 2; in addition the r incident branches are disjoint, and the shore conditions imply v+3h>=6 for z=2 and >=7 for z=3. Thus 6a+7b<=s-t+3(k-j). For every local leaf check the cut conditions on its complementary shore too.

Root such a tree. The state node(S,K,p) has total S original vertices, K stubs, parent-cut type p=2,3 (or 0 at the overall root). Choose any local type, subtract its parent incidence from a or b, and recurse on forest(S-t,K-j,a',b') of its children. Forest chooses a child of a prescribed cut type with every feasible positive order and stubs, tests its shore and the global complement, and partitions the remaining total recursively. The cut type counts enforce that the ends of each quotient edge have matching labels. The empty forest is feasible only at (0,0,0,0). By induction on subtree size and number of children this includes every actual quotient tree; any infeasible or spurious relaxed trees can only increase the upper bound. Impossible states are represented by None, not numeric sentinels. An edge contributes its weight once at its child; each local reserve is subtracted at its node. Maximize each of several scalar objectives separately; exact integer scaling clears all denominators. Include zero for trees with no small cuts.

For the first pass, use the objectives Q2/2+4Q3/15 minus the 13/150 leaf reserve with chord U=1; lambda_U Q2+4Q3/15 with U=1 or 1-1/s; and the unreserved Q2/2+4Q3/15 with U=1-1/s. For each objective add the relevant chord constant and parity forest baseline, and take the minimum. The exact recursion leaves 12 profiles:

    (6,4),(7,3),(8,2),(8,4),(9,3),(10,2),
    (12,2),(13,1),(15,1),(16,2),(17,1),(19,1).

Second pass: improve the cap to U* and use additional exact electrical interval reserves. For each node t=2..7, j<=3, u<=6, enumerate every connected simple induced graph X with a possible boundary allocation d in [max(2,t(6-t)-j),u], d=t-j mod 2, d=u if r=1. Each vertex receives a color (original stubs, incident boundary halfedges), with stub count 0..3, internal degree 5 minus the two color entries. There are at least two distinct boundary vertices, by biconnectivity. Enumerate all color multisets and all degree-prescribed simple graphs up to color-preserving isomorphism as described in section 5. Short the exterior to one vertex with the prescribed unit boundary edges; the resulting grounded Laplacian of X is L_X+diag(boundary multiplicities). Its inverse yields a rational lower resistance for every internal edge. Deleting the exterior gives the upper resistance by Rayleigh, via a grounded inverse of L_X. Intersect each interval with [1/3,U]. Since f_U is concave, its minimum on that interval is at an endpoint. Sum these minima over internal edges, then take the minimum over all allowed shapes, allocations, and actual boundary sizes d. Use zero outside the bounded node range. This gives a valid reserve for each actual quotient node. For the series-adjusted objective, count only edges not in any local cut of size <=2 in X (check all cuts of X); they have >=3 edge-disjoint paths inside X and so cannot be series edges of H. Internal node edge sets are disjoint. Thus for every tree S_all,U or S_nonseries,U is at least the sum of the corresponding node reserves, and expectation preserves this inequality. No independence between the tree, graph shapes, and electrical weights is required.

Take the minimum of the unreserved and reserved objectives, with or without series charge as appropriate. This closes six more profiles, leaving exactly (7,3),(8,2),(9,3),(10,2),(12,2),(13,1). The code uses Fraction throughout the scalar/DP computation and exact SymPy inverses; no floating-point LP or external graph census is used.

## 5. Final graph census (347 classes)

Every remaining graph has a small cut. Both shores of any cut of size two or three are connected (otherwise two connected components on one shore each have boundary >=2). Enumerate all feasible smaller-shore sizes and stub counts via the conditions in section 2. For every shore, enumerate the multiset of vertex colors (stub count, boundary halfedge count); for a singleton require the degree equation, for a nonsingleton enforce positive internal degrees and at least two boundary vertices. For each color multiset, generate all simple graphs of the prescribed internal degree sequence, using its complement if denser. Process vertices in fixed order; at each step group unfinished vertices of the same initial color, residual degree and adjacency signature to processed vertices. Choosing the number of neighbors in each group and the first such vertices in that group suffices: every possible subset of that cardinality is related by a permutation preserving the already assigned graph and degree/color constraints. Refine groups as more vertices are processed. Erdős--Gallai is only a necessary remaining-degree prune. Induction over processed vertices proves coverage up to color-preserving isomorphism. Test connectedness, and use WL only as a bucket for exact color-preserving isomorphism deduplication. Then join the two shores using every permutation matching the boundary halfedges; reject duplicate edges or graphs that are not biconnected. Deduplicate joined graphs by WL buckets and exact isomorphism. The sum of stubs is fixed by the edge count, so ordinary isomorphism suffices here.

For (12,2) there is one case not included in the shore census: if every small cut is a singleton, it can only be at the unique degree-three vertex. There are three edges of endpoint connectivity three, all other edges have endpoint connectivity >=4. Let m=29, U0=(m-1)/(m+8), U1=(m-1)/(m+3). Three or two edge-disjoint alternate paths respectively give these caps. The chord to U0, with correction at the three exceptional edges, gives

    W2 <= (1/3+U0)(s-1)-m U0/3+3(U1-U0)(U1-1/3).

Since Q2=0 and Q3<=1, adding the parity forest bound gives positive margin 39723961/7863240000 after subtracting 3eps*s. Thus in (12,2) only nontrivial cuts are enumerated. All other residual profiles enumerate every possible small cut.

For each joined representative ground its Laplacian at a source a, invert exactly, pad inverse M by the zero source row and column. The base incoming u-to-v current is M[v,v]-M[u,v]. Sum its square over all directed internal edges. By the forest identity this J0 is independent of the source. The complete census passes (1) strictly:

| (s,k) | joined (with duplicates) | distinct graphs | maximum J0 |
|---|---:|---:|---:|
| (7,3) | 14 | 3 | 49/30 |
| (8,2) | 18 | 3 | 3675323/2179872 |
| (9,3) | 614 | 111 | 94/45 |
| (10,2) | 1068 | 178 | 108641/50400 |
| (12,2) | 76 | 20 | 7297/2523 |
| (13,1) | 84 | 32 | 3935/1296 |

This proves (1) for every nontrivial two-vertex-connected small-cut block with k>=1. No general graph-generation step above order nine is needed (the joined graph orders reach thirteen).

## 6. Global consequence

By section 1 the strict margin sums over all bad multi-block bridge components, while the four-edge-connected cap and other small 4EC profiles use the existing exact entrance and all-root scores. At a nonentrance point root of a bridge component the source alpha has mass exactly 1/n. Convexity yields only O(1) total all-root error for the bounded 4EC exceptions. Thus the original bridge-tree accounting applies to every graph without its former restriction:

    Delta = h-1-W+sum_H J_H(alpha_H)-n/5+2/5-1/(5n),
    sum A(s,k)=(c+1/5)n-2ell-h.

Good caps are within O(1/n) of their point-entrance score, singleton hubs contribute zero to J, and all other scores and budgets are O(s) and nonnegative for the lower estimate. This proves the claimed two-sided stability bounds. A whole bridge-free large graph is covered by the same upper argument (single block k=0 and s>=37, or several blocks with positive stub count), with bounded small orders harmless.

For the sharp logarithmic term and matching construction see section 5 of the previous checkpoint: the quotient's good nodes have branching at most four, with total excess O(B+1), giving W>=2log_4(n/(O(B+2)))-O(1). The negative eps B term dominates the possible logarithmic gain from B, so the upper is c n-2log_4 n+O(1) and bounded-additive-error extremizers have B=O(1). Balanced five-hub/seven-cap trees with one bounded-size replacement cap achieve the lower at every sufficiently large even n. All these arguments now apply unrestrictedly.

## 7. Replay and status

Run Python 3.10+ with NetworkX and SymPy:

    python3 sims/quintic47.py          # 43 earlier 4EC classes and 320 scalar cases
    python3 sims/quintic_bicon47.py    # 91 scalar tuples, exact tree DP, 347 final graphs

Exact output: [quintic_bicon47-output.txt](quintic_bicon47-output.txt). Run Lean 4.36.0-rc2 on [NBQuinticBicon47.lean](../sims/NBQuinticBicon47.lean). Eight scalar declarations pass using only standard axioms or none, with no sorry or native_decide. They check the finite local and branch arithmetic, large-profile margins, affine additivity constants, leaf slack and the exceptional singleton-only calculation. The mathematical graph decomposition, electrical identities, quotient tree coverage and graph generation are manuscript arguments with an executable exact certificate, not a fully formalized Lean theorem. The preceding 4EC and global proof is an explicit dependency. This completes the fixed-5-regular companion at author level, not the original priority-held Q3 or the general minimum-degree-five extremum. Request independent mathematical review and scoped literature/novelty review.
