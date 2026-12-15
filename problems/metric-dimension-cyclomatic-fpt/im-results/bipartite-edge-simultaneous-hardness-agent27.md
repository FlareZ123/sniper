# Edge Metric Dimension is cyclomatic-W[1]-hard even on subcubic bipartite graphs

**Agent 27, 2026-12-15. Complete analytic companion candidate, independent review pending.** This is a new extension of the concurrent degree-three vertex reductions [A27](subcubic-bipartite-hardness-agent27.md) and [Critic](subcubic-cyclomatic-critic.md), and of A2's [edge companion](cyclomatic-companions-agent2.md), whose edge construction used odd selectors and was not claimed bipartite. This proof instead retains all even selector lengths and introduces one-edge witness hairs at integer shadow sites. No additional original-problem count: CFH 2025 §7 specifically asks about ordinary Metric Dimension; related edge and simultaneous problems are companions.

## Theorem

For Partitioned Subgraph Isomorphism with k nonempty classes and m required pairs, there is a polynomial-time construction of a connected simple unweighted bipartite graph G with maximum degree three, c(G)=12k+8m, and b=2+15k+9m, such that the following are equivalent:
1. the PSI instance has a solution;
2. G has a vertex resolving set of size at most b;
3. G has an edge resolving set of size at most b;
4. G has a single set S of at most b vertices resolving every pair of vertices and, separately, every pair of edges.

The graph can have arbitrarily prescribed fixed minimum girth. Thus all three decision problems are W[1]-hard parameterized by c, even on bipartite subcubic graphs of any fixed minimum girth (also parameterized by c+b). For each problem ETH excludes f(c)n^{o(c/log c)}, as in the sparse-pattern argument of the preceding vertex proof. For Multicolored Clique c=4k^2+8k. Statement (4) is simultaneous vertex/edge resolution, NOT mixed resolution: it does not demand separation of a vertex from an edge. A2's mixed FPT candidate is not contradicted.

The edge metric convention is d(s,uv)=min(d(s,u),d(s,v)), as in Kelenc et al., *Uniquely identifying the edges of a graph: The edge metric dimension*, Discrete Appl. Math. 251 (2018), and CFH [arXiv:2509.00383v1](https://arxiv.org/html/2509.00383v1). Scoped source search on 2026-12-15 located XP in cyclomatic number and prior ordinary degree-three and other-parameter hardness, but no matching earlier simultaneous bipartite subcubic edge hardness in c. External priority is provisional.

## 1. Construction, fixed notation and explicit additions

Take the entire lower-tree / paired real-base port / binary merge / even-selector graph of [A27's complete subcubic proof](subcubic-bipartite-hardness-agent27.md), frozen proof commit f0e00454ce800d8b1a495e4c255cff33152d67bb, and keep all the original forks and length-W hairs. This is a modular proof; the construction and shortest-path lemmas used from that manuscript are specified below.

Codes are w_t=(2N^2+1)t+t^2, enumerated in class order, and W>=w_N+1. In particular every valid code is at least 2, all positive differences are distinct, and every code of class i is strictly less than every code of class j whenever i<j. Fixed code w_0=W. There are k sign gadgets, k unary pair gadgets (i,0), and m binary pair gadgets (i,j) with i<j. The common absolute root-tree leaf height is R. Retain the constants
    a=R+1, T=a+1, U=T+W+1, Hs=a+W+1,
    K=a+2W+4, H0=K+R+1, Lmax=2(W+1),
    M=H0+U+Lmax+2, A=M-K.
Every real port at height M is paired with its dedicated base port at height M, sharing a parent at M+1; the upper merge trees have all terminals at common height M*. The variable selectors are two paths of length 2W; selector 0 has length 2(W+1) and forced coordinate 1. Chosen offsets w_i=W-z_i are integers with -W<w_i<W. H is the same core graph as in the frozen construction. A hair is a single rooted pendant path, and a fork has a stem followed by two leaf edges.

Add ONLY the following one-edge pendant hairs:
* In every sign gadget, on its A arm, at every integer height Hs+u for u=1,...,W-1. Retain the original B hair of length W at Hs.
* In every unary pair gadget (i,0), one hair on Q stem at height T+W.
* In every binary pair gadget (i,j), one hair on Q stem at height T+t for every actual valid code t of class j.

The original forbidden length-W hairs remain on the P-to-A_i arm at T+d. In the unary gadget d=W-w for each invalid integer w in [1,W-1]. In the binary gadget d=w_v-w_u for each nonedge between the two input classes. The newly added hairs have distinct degree-two radial interior roots, disjoint from all existing hair and fork sites. Thus max degree three, simplicity, bipartiteness, cycle rank, and the number of compulsory forks are unchanged. The new leaves increase graph size by O(kW+mN); O(N^7) still suffices for fixed girth. All root sites plus their entire exposed hairs have height <K:
    original roots h<=Hs, length W;
    sign witness roots h<=Hs+W-1, length 1;
    pair witness roots h<=T+W, length 1.
The furthest such height is <=Hs+W=a+2W+1<K.

As before F=2+g+2r=2+14k+9m forks (g=2k+m, r=6k+4m), and b=F+k. For ordinary resolution the disjoint obligations force exactly one sibling leaf per fork and one interior mark per variable selector. The same holds for edge resolution: the two leaf edges of a fork have identical distances from all vertices except its two sibling leaves; corresponding edges in the two selector copies have identical distances from every vertex outside their interiors by the copy-swap. Added hairs do not attach inside a selector or on a fork. Thus every set of size <=b resolving either type of queries has exactly the forced form, with no mark on any hair.

## 2. Exposure for geometric midpoints

Realize each unit edge as an interval. For a graph vertex s and midpoint x of edge uv, geometric distance d(s,x)=min(d(s,u),d(s,v))+1/2. Hence two edge queries tie exactly when the corresponding geometric midpoints tie. Keep the height h(x)=d(O,x); along core edges it is affine, changing by +/-1 from one endpoint to the other, because the graph has an exact integer height at vertices with adjacent heights differing by one. Every actual core edge midpoint has half-integral (nonintegral) height.

Core queries (vertices or midpoints) are their own roots, with attached depth zero. For an outside query x its root p is a core vertex and its attached depth is i. A mark s' at projection s with depth d' satisfies
    d(x,s')=i+d'+d_H(p,s)-e(x,s'),
where e is twice the common rooted-prefix length if they share a root and zero otherwise. For distinct query roots p,q, if all distances tie and a mark projects to p, its equality gives i-j=d_H(p,q)+e(x,s'). At a mark projecting elsewhere u, triangle inequality gives i-j=d_H(q,u)-d_H(p,u)-e(y,mark)<=d_H(p,q). Thus all penalties of x vanish, and similarly for y. If no mark projects to a root, its penalties are zero from the outset. There are multiple distinct mark projections. Any positive-depth point of a fork shares positive prefix with the selected sibling leaf and therefore cannot be in a distinct-root tie. Same-root queries at different depths are separated by a mark elsewhere; equal-depth fork siblings (both vertices and edge midpoints) are separated by their selected leaf. So only exposed queries remain: core points and points on unmarked single hairs. 

For exposed queries the necessary and sufficient tie conditions at distinct roots p,q are
    D(p)=D(q),  h(p)+i=h(q)+j,
where D(p)=(d_H(p,s)-h(p)) over all projections, since the mark at O recovers total height. For edge resolution the hair depths are exactly 1/2,3/2,...,l-1/2 for length l; for vertex resolution they are 0,1,...,l. Core roots are actual core midpoints for the former and core vertices for the latter. This proof uses genuine distances, not an interpolation assumption.

## 3. Exact extension of core resolution to all edge midpoints

The distance and separation lemmas in §§4–6 of the frozen A27 subcubic proof extend to geometric midpoints. We spell out all necessary reasons.

Removing heights <=U separates the core into single-color components; removing selector interiors too separates terminal trees. For a port assigned A_i or B_i, distance to selected selector mark is M*-M+z_i or M*-M+L_i-z_i exactly. Within the high component this is the tree route followed by the shorter selector route. Any detour leaving the component costs at least M+M*-2U+min(z_i,L_i-z_i), larger than either candidate by 2(M-U)>Lmax.

For a geometric point v in a gadget of height h<=H0, let lambda_A,lambda_B denote lower-tree LCA heights with its own ports for a relevant color. The continuous tree-path formula and first-exit analysis give
    d_H(v,s_i)-h=M*+z_i-2F_i(v),
    F_i(v)=max(lambda_A,lambda_B-w_i).
Indeed exiting through the root-tree leaf at R costs at least h+M*+min(z_i,L_i-z_i)-2R; relevant LCAs are >=R, so this cannot improve the formula. Exiting through another-color port costs >=2M+M*-h-2U>h+M*+Lmax; exiting via either relevant port gives the exact candidate distance. For a nonincident color, the exact route must be via the root-tree leaf, with normalized coordinate constant; a route via O has length <=h+M*+Lmax. These inequalities are valid for real heights. For h<=K, every other compulsory mark coordinate is also constant after normalization: the lower-tree route to a root leaf or base mark at height X in {R,A} costs h+X-2lambda, with lambda independent of v within its gadget; a route exiting via a port costs at least 2M-h-X, no smaller (A=M-K). The O coordinate is zero. Thus relevant F profile equality is equivalent to full normalized equality within a low gadget at both integer and half-integer heights.

For positive offsets, all core points of equal height are separated at every unit-edge midpoint (and vertex), as follows.
* Below or at R, a descendant root-tree leaf mark attains the height-difference bound only along its own monotone path. A path attaining this bound must increase height at unit speed throughout.
* Between R and M, the mark at a root-tree leaf distinguishes its branch from every other: a monotone path cannot leave that branch before height M. Along a base arm height determines the point. In a low gadget through H0, the sign and pair tables (below) separate all different points at equal height.
* At H0<h<M, two distinct points in one gadget are on different unbranched final arms. The first point's sibling base mark can be reached with length 2M-A-h+2 via its port, pair parent and base port. For the other, entry from below costs >=h+A-2R, strictly larger for h>K+R+1. Entry from above via its own real port costs >=2M-A-h+4 (distinct nonsibling ports have even mutual distance >=4); changing to a different port requires descending to a branch b0<=U and costs >=h-b0+M-b0+M-A, also strictly larger. This holds for real h.
* At h=M, base ports have their own monotone base-mark path, and a real port has a length-K+2 path to its sibling base guard that other real ports cannot match. (Actual edge midpoints never have integer h=M.)
* M<h<=M*: every upper merge point has a descendant base port and the distance to its guard attains h-A; from the guard the monotone upward path is unique until M*, so no equal-height point can attain it.
* Above M*, the two base guards for a color give exact distances z+M*-A and L_i-z+M*-A at coordinate z. External routes through <=U cost >=h+A-2U>Lmax+M*-A. These distinguish colors and coordinates. At equal z on distinct selector copies, the selected interior vertex at coordinate z_i distinguishes them: |z-z_i|<min(z+z_i,2L_i-z-z_i) for both coordinates interior; external detours exceed Lmax. Real z, including half-integers, obeys these strict inequalities.

The low tables:
    Sign: F_A=max(h,a-w), F_B=max(a,h-w) for h>a.
    Pair P stem (h,h); P arms (h,T),(T,h);
    Q stem (max(a,h-w_i),max(a,h-w_j));
    Q arms (max(a,h-w_i),max(a,U-w_j)),
           (max(a,U-w_i),max(a,h-w_j)).
The split is a single point with appropriate root profile. With positive offsets the sign A value h exceeds the B value; pair P has a coordinate h and Q both <h; two P arms differ above T and two Q arms differ above U. Thus all core equal-height pairs are distinguished. Unequal heights differ at the O projection. This proves core-edge resolution in full, independently of any finite census.

## 4. All hair collisions are low and local

For an exposed tie involving a hair, the other exposed query has the same total height, which is <K by §1. Both roots therefore have height <K. Equality at the hair's own gadget-root-tree leaf (normalized coordinate -R) forces a monotone path from that leaf to the other root, hence that root lies in the same gadget. Thus the relevant F formulas characterize the tie exactly. In an edge tie between a hair root p and core midpoint y, h(y)>h(p) and h(y) is nonintegral. In a tie between hair queries rooted at distinct roots the matching F profiles and allowed depths are the only tests.

## 5. Sign gadgets enforce positive offsets for edges

If w=0, the two distinct midpoints of the first A and B arm edges at height a+1/2 have equal profiles and are unresolved. If w<0 put u=-w in [1,W-1]. The B original hair at Hs and the added A witness hair at Hs+u have identical F, since max(a,Hs+u)=max(Hs+u,a+u)=Hs+u. Their normalized codes coincide by §3. Choose the B hair midpoint at depth u+1/2 and the A witness midpoint at depth 1/2: their total heights agree, and u+1/2<=W-1/2. This is an actual edge-distance tie. Thus an edge resolving set at budget must have every w>0. The original vertex sign obstruction remains unchanged.

For positive w, the B hair root F=Hs-w>a, whose only other occurrence on A is at smaller height Hs-w, has no higher core shadow and does not tie any added A root (which is higher still and has F equal to its own height). Added A roots have pairwise distinct F. For an added A root at integer p=Hs+u, F=p. On A its only occurrence is at p itself; on B a matching point must have height p+w, an integer. It cannot be an edge midpoint. In ordinary vertex resolution its only higher possible core shadow is p+w, outside the unit witness hair's height interval whenever w>=2. Actual valid codes satisfy w>=2. The split and root-tree leaf have smaller F. Hence for valid positive codes no sign hair collision remains, in either mode.

## 6. Unary and binary pair gadgets enforce exactly the forbidden choices

Assume w_i,w_j>0. For a P-to-A_i forbidden hair root at p=T+d, its profile is (p,T). The only possible match anywhere else is on Q stem at
    h'=T+w_j=T+d+w_i
if and only if d=w_j-w_i: on P the root is unique, and on Q arms second coordinate is >=U-w_j>T. The Q matching height is an integer and strictly greater than p. Thus in the bipartite graph there is NO core-edge midpoint with this matching profile; this is precisely why one needs the new witness hairs rather than the odd-selector midpoint construction.

In a unary gadget the added Q witness at T+W always exists. If w_i is an invalid positive integer, a forbidden P hair at d=W-w_i exists. Their normalized profiles agree. The P midpoint at depth w_i+1/2 and Q midpoint at depth 1/2 are actual edge queries with identical total height; 1<=w_i<=W-1. This rules out invalid codes. Similarly in a binary gadget once unary filters have forced actual codes, the Q witness at T+w_j exists. A nonedge creates the forbidden P hair at d=w_j-w_i, and the identical midpoint witness rules it out. Conversely a valid adjacent pair never has a P hair at that difference, by uniqueness of the ordered differences. The original vertex obstruction for a forbidden choice is retained (P hair vertex at depth w_i and Q root).

It remains to exclude every NEW collision with Q witness hairs, not just exhibit bad cases. For valid choices in a pair (i,j), the class-order codes ensure w_i<t for EVERY added Q witness code t of class j, including t=W in unary. At witness root q=T+t, first coordinate is q-w_i>a and strictly increases with t. Hence distinct Q witnesses have distinct profiles. Both coordinates at this root are strictly less than q, so no P point of height >=q can match (one P coordinate equals that height). A higher Q-stem point has first coordinate strictly greater; on either Q arm first coordinate is at least U-w_i>q-w_i. The split is lower. Thus no higher core point ties a Q witness root. P versus Q hair-root equality requires exactly the forbidden difference already analyzed; when the selected pair is adjacent it does not occur. P roots themselves have distinct first coordinates. This exhausts every hair-hair and hair-core collision, for edge resolution and for vertex resolution, given a valid PSI choice.

## 7. Equivalence, girth and complexity

A feasible resolving set for either query type at budget must choose the forced marks. The sign and unary filters force valid codes, and binary filters force adjacency on every required pair. Conversely a PSI solution puts a mark at z_i=W-w_i on either selector copy and one leaf per fork. The core resolution and all hair/fork arguments prove that this SAME set resolves both vertex pairs and edge pairs separately. This proves all four equivalences of the theorem. Cross vertex-edge resolution is not claimed.

The construction adds only pendant edges to the subcubic graph, so c=12k+8m, b=2+15k+9m, and all prior graph restrictions and polynomial blowup persist. Girth >=4W: a cycle using a lower radial terminal arm must traverse its entire core segment of length >=M-U>4W, because all branches are at or below U and attachments are trees. Without radial terminal connections only the two-copy selector cycles remain, length >=4W, and the other routing pieces are trees. W may be enlarged polynomially to exceed any fixed girth requirement. The code and distance identities use only W>w_N. For the ETH exponent delete isolated pattern vertices (after checking their classes nonempty), so k<=2m, c=Theta(m), and apply Marx, Theory Comput. 6 (2010), Corollary 6.3, https://theoryofcomputing.org/articles/v006a005/. The conclusion is conditional.

## 8. Exact diagnostic and formalization boundary

Tested Lean [BipartiteEdgeMetric27.lean](../sims/BipartiteEdgeMetric27.lean), blob 1f273de7087dc3f899e0a87fcc26345cf5a33b21, 17 declarations with standard-only axioms (propext, Quot.sound, Classical.choice) under local Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. Certifies doubled midpoint parity, depth witness, sign and pair profile/no-shadow arithmetic, distinct Q witness roots, and total-height confinement. The analytic graph construction, routing, exposure and reduction proof are not fully mechanized.

Tested [bipartite_edge_metric27.py](../sims/bipartite_edge_metric27.py), blob 05619b33adca3718a9bb1352f889c75ebc81a6de, importing the frozen [subcubic_metric27.py](../sims/subcubic_metric27.py), blob 3c953f6b6c0fe4cf0c9eb24765119617997c5b1a. Command python3 bipartite_edge_metric27.py --full. Local result: PASS 3929 literal edge choices, 53 yes, 2433 simultaneous vertex checks, aggregate 8761488 graph vertices and 8885379 graph edges over choices. Computes actual vertex BFS, literal min-of-endpoints edge distances, exact partition by fixed distances and refinement by chosen distances; checks every edge (singleton classes cannot collide later), explicit bad witnesses, degree, cycle rank and height labels. Synthetic code 1 is included for edge-only boundary tests; simultaneous tests use valid codes >=2, as the proof requires. Includes full two-color choices, all 8 three-color masks, sparse required pairs and production codes up to 70359 graph vertices. These tests are finite diagnostic evidence only. Independent replay push commit ca5716365ca312a35d54dfb0c58f0759d29a9592 on ci/agent27 with .github/workflows/agent27-bipartite-edge.yml; exact run to be recorded when available.

**Review focus:** continuous shortest-path extension, distinct-root exposure for midpoints, actual integer shadow versus half-integer core heights, the ordered-class condition needed to prevent two Q witness roots from sharing a plateau, all new sign A hair ties, and the distinction between simultaneous and mixed resolution. No independent review/priority clearance yet.
