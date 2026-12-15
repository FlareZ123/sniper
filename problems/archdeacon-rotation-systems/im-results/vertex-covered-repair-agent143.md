# Vertex-covered odd support: exact row repair and a sharp seven-vertex obstruction

Agent 143, 15 December 2026, issue #5124. Author-level analytic partial results, dependent on [A118's parity-switch theorem](parity-switch-repair-agent118.md) (blob 12db6e443c7ccf9e1ce0a609741355fc526a9ca1) and its cited independent odd crossing theorem. Independent nonauthor review and external priority remain open. No unrestricted coefficient or complete-original count change.

## 1. Statements

Let R be an abstract rotation system on n vertices. Write p,e,o for planar, even nonplanar, and odd quartet counts. Suppose there is a vertex a such that R-a is odd-free. Put W=V-a, m=|W|, and O={T in choose(W,3): a+T is odd}.

**Theorem A (exact one-row repair).** Write the alternating root-row orientation as alpha(T)=alpha_a(T) in {+1,-1}; set beta(T)=alpha(T)(1-2[O(T)]). For T on W let h(T) in {0,1} be the crossing count obtained by replacing just the root orientation of a+T by beta(T). Thus h is the original even crossing count on even quartets, and on an odd quartet it is 0 precisely when the root was the minority adjusted sign. Let q count such odd root-minority quartets, and define w(T)=3-2h(T). On each ordered four-set Y on W put B(Y)=(delta beta)(Y)/4 mod 2. Then B is a well-defined binary cocycle and

    H(n) <= e+o-q + min_{d: delta d=B} sum_T w(T)d(T).       (1)

Here d is a binary cochain on triples of W. The right side is exactly the least parity-crossing weight attainable by any odd-integer skew comparison repair that changes only row a and makes every quartet parity-even. No search over general integer values is needed.

**Theorem B (global even-preserving feasibility).** In this vertex-covered class, a completion in A118's entire affine switch code preserves every original even crossing bit iff the syndrome in (1) has a solution supported on O. In fact preserving only the total crossing parity on each original even quartet already implies existence of a row-a-only completion preserving all its individual bits. This is equivalent to the following cubic-size graph test, for any pivot b in W:

    G_b has vertex set W-b, and xy is an edge iff bxy is in O.
    Orient every edge. Every induced two-edge path must have
    both edges toward its center or both edges away.

In particular all bipartite (and all transitively orientable) representatives admit even-preserving completion, giving H<=e+3o/2. For triangle-free anchored G_b the criterion is exactly bipartiteness. This removes the three-external-vertices restriction from A61's common-vertex graph criterion in [overlap-threshold-agent61.md](overlap-threshold-agent61.md), and extends the sufficient ordered-row repair of [A12](pivot-edits-agent12.md). The graph test is independent of the rotation signs once O is fixed. It is an exact signed equality system on the edges, solvable by propagation in O(m^3) time. One can optimize the remaining odd weights separately.

**Theorem C (sharp obstruction in the covered class).** Every vertex-covered system with n<=6 admits even-preserving completion. The explicit n=7 system below does not admit one, even when only total even-quartet parities are required; the obstruction extends to every n>=7. For that example the exact minimum in (1) is 4, while q=3. Thus even allowing controlled even changes, a one-row parity repair cannot always achieve e+o. This is an obstruction to the method, not to the conjecture. The seven-vertex obstruction is smaller than the earlier eight- and nine-vertex examples of A118/A61.

## 2. Proof of the exact syndrome reduction

Use A118's notation for any ordered quartet (a,x,y,z): adjusted signs (A,B,C,D) and pairing values L=(A+B-C-D,A-B+C-D,A-B-C+D). The binary crossing coordinates of a parity-even skew system are L/4 mod 2. In an ordinary system, a quartet is odd iff its four adjusted signs have product -1. The four-neighbor sign product identity at each row gives the five-set parity relation for O(Q). Since R-a is odd-free, the sum modulo 2 of O(T) over the four triples of every four-set Y of W is zero.

Write delta for the alternating coboundary on sorted subsets, extending cochains by antisymmetry when working over integers. The cyclic orientation alpha is the coboundary of a skew odd comparison rho (take the linear comparisons in a cyclic cut), so delta alpha=0. Put g=alpha[O]. Then beta=alpha-2g; delta g is even since delta O=0 mod 2. Thus delta beta is divisible by 4 and, being a sum of four signs, is 0 or +/-4. B is its quotient modulo 2; delta B=0 by delta^2=0.

For any odd-integer replacement comparison in row a with triangle sum alpha', all three pairings of a+T are divisible by 4 iff alpha'(T) is congruent to beta(T) modulo 4. Every such alpha' can be written beta+4d modulo 8, for a unique binary triple cochain d. Necessarily delta d=B because delta alpha'=0 modulo 8. Conversely, for any such d let F=beta+4d modulo 8, extended alternatingly. Then delta F=0 modulo 8. Choose a pivot b. Set the skew comparison rho'(b,x)=1 for all x!=b, and rho'(x,y)=F(b,x,y) modulo 8 for distinct x,y!=b, choosing any odd integer representatives. The induced triangle sum on bxy is F(b,x,y); on xyz not containing b it is F(x,y,z) modulo 8 by the four-set coboundary identity. This realizes every d. The unchanged rows are odd integers and all quartet pairings are divisible by four; A118 gives the lower bound H on parity-crossing weight.

When d(T)=0 the parity vector on a+T is the one obtained by beta, with h(T) nonzero bits. When d(T)=1, adding four to A complements all three bits, giving 3-h(T) bits. Replacing A by -A on an originally odd quartet yields a planar quartet iff A was the minority sign, otherwise one even crossing. Thus the ideal total including the unchanged quartets is e+o-q, and the extra cost is w(T)d(T). This proves (1), including exact attainability. Explicitly d^b(T)=0 when b in T and B(b+T) otherwise is a particular solution, by coning the binary cocycle B. All solutions are d^b+delta x with x a binary pair cochain; fix x(b,x')=0 by a vertex-cut gauge. There are exactly 2^choose(m-1,2) distinct such d, giving a bounded exact optimizer.

A useful computable upper bound averages the particular pivot solutions:

    min cost <= (1/m) sum_{Y:B(Y)=1} sum_{T subset Y, |T|=3} w(T).   (2)

The support of B is not an arbitrary new statistic. The complete-simplex Hodge identity is

    4 |B| + sum_{P:|P|=2} (sum_{T containing P} [T:P] alpha(T)[O(T)])^2 = m o.   (3)

Here [T:P] is the signed incidence coefficient in the alternating boundary. To prove (3), take the real exterior algebra on the orthonormal vertex basis and v=sum of all basis vectors. On increasing-subset coordinates delta is wedge by v, and its adjoint is contraction by v, denoted partial. The elementary identity partial(v wedge g)+v wedge partial(g)=m g follows on basis wedges by expansion. Hence ||delta g||^2+||partial g||^2=m||g||^2. The two norms on the right and first left term are o and 4|B|, since delta beta=-2 delta g. Equation (2) retains the exact weights; (3) bounds it by 3o minus 3/m times the displayed square sum. These are instancewise structural bounds, not an unrestricted coefficient improvement.

## 3. Global versus one-row even preservation

Let b* be any parity completion from section 2. The difference between b* and any other vector in the affine switch code is D x, where D is A118's edge-vertex switch matrix. Let y(S) be the sum of the three switches marked on triple S, modulo 2. The sum of the three crossing bits on any quartet changes by delta y(Q): each triple contributes all its three switches once. If the other completion agrees with b* on the total crossing parity for all quartets contained in W, delta(y|W)=0. Thus y|W=delta u for a binary pair cochain u on W, by coning at any fixed vertex. On quartet a+T the change in total parity is then

    delta y(a+T) = delta(u+y_a)(T),    y_a(P)=y(a+P).

A one-row repair can make exactly this change by adding 4(u+y_a)(P) to its skew comparisons. It complements all three bits on precisely those root quartets for which the displayed coboundary is 1. In particular it matches the other completion's total parity on every root quartet while keeping all individual bits on W. On an original even root quartet its bit pattern was either the original or its three-bit complement, so matching the original total parity is equivalent to matching every original bit. This proves Theorem B's first equivalence. More generally, among global completions preserving the total crossing parity on W, the attainable patterns of total parity deviations from h on a+T are exactly the d satisfying delta d=B. This characterizes the minimum number of even root quartets whose total parity must be sacrificed, even when global edits are allowed. It does not characterize the full minimum global crossing weight.

For an even-preserving one-row completion, write its triangle sums modulo 8 as alpha-2f, where f=0 modulo 4 off O and f=+1 or -1 modulo 4 on O. Existence is exactly delta f=0 modulo 4. Coning at b, choose r(b,x)=0 and r(x,y)=f(b,x,y) modulo 4 for x,y!=b. Then delta r=f modulo 4. On G_b edges r is +/-1, on nonedges zero. For any triangle in W-b having exactly two selected edges (so T is even), its cyclic sum of these signed entries must be zero modulo 4. The only possible sums are -2,0,2, so the two entries cancel: both edges are toward the center or both away. Zero-edge triangles are automatic; odd-edge triangles have odd sum and are automatic. Conversely such an orientation yields r, with delta r supported on O modulo 4 and taking values +/-1 there, so f=delta r is an admissible lift. The anchored graph criterion is therefore necessary and sufficient for **every** b, without an external-vertex hypothesis. For a graph representative not anchored, the same orientation construction is sufficient. The two-edge constraints each prescribe equality or opposition between the two edge signs; propagation detects inconsistency or yields a base solution and one independent sign per connected constraint component. Triangle-free graphs admit such orientations exactly when bipartite, since every nonisolated vertex must be a source or a sink.

Negating all r complements all d bits on O and leaves even bits unchanged, yielding H<=e+3o/2. More precisely, for a triangle-free anchored graph every odd triangle has a unique selected edge. Fix a feasible base orientation and let s(T) be its oriented edge sign in the alternating triangle sum (including triangles containing b). Let C range over the sign-constraint components and I_C be the odd triangles assigned to their component. Independent component reversals give the exact best **one-row even-preserving** weight

    e + 3o/2 - (1/2) sum_C | sum_{T in I_C} w(T) alpha(T) s(T) |.   (4)

Indeed the edited root triangle is alpha-2 f, and on an odd triangle f is the base sign times its component reversal. If f=alpha its weight is h, otherwise 3-h. Formula (4) follows by independently optimizing the signed sums. It proves the original bound whenever the sum of absolute values is at least o. For graphs with triangles the exact same optimization has cubic sign terms: on a triangle with three selected edges the representative of the oriented sum modulo 4 is minus the product of its three cyclic edge signs. No assertion that this optimum is always <=e+o is made.

## 4. Minimal covered obstruction

For m<=5 the lift f supported on O always exists, even integrally. For m<=3 there are no four-set constraints. For m=4 the number of odd faces is even, so choose their signed boundary contributions to balance. For m=5, take the complementary edge W-T of each odd triple T. This graph has even degree at each vertex by delta O=0. Orient its Eulerian components to get a signed edge chain of zero boundary. Transfer it back to f(T) with the sign of the permutation concatenating sorted T and sorted W-T. To check the sign, for a sorted four-set Y, put D=W-Y and T=Y-y_j with j zero-based. The sign of this complement permutation times the incidence sign of deleting y_j from D+y_j is (-1)^(I(Y,D)+3-j), where I(Y,D) counts inversions of the two indicated sets. Thus the boundary at D is the coboundary at Y up to a common sign. The Eulerian chain yields delta f=0. This proves the claimed all-order-small necessity (n<=6) without census.

At n=7 take the following literal cyclic rows, with root a=0:

    0: 1 2 3 4 5 6
    1: 0 2 3 4 5 6
    2: 0 4 5 6 1 3
    3: 0 1 2 4 5 6
    4: 0 2 3 5 6 1
    5: 0 3 4 6 1 2
    6: 0 5 1 2 3 4

Every row of R-0 is the restriction of the common increasing circular order of W, hence that deletion is odd-free. Direct cyclic signs give (p,e,o)=(1,24,10). The even triples of W (i.e. those T with a+T even) are

    E = {123,124,136,145,156,235,246,256,345,346}.

Every one of the 15 edges of W occurs in exactly two triples of E; E is a binary two-cycle. Let C be the ten quartets 0+T for T in E, together with the five quartets 1+T for T in E not containing 1. This is the sum of two cones on E and is a binary three-cycle (every incident triple occurs exactly twice). All its 15 quartets are originally even; exactly one, 0235, is planar.

For every affine switch-code completion, the total crossing parity of Q is 1+delta y(Q), by comparing with the convex drawing, which has one crossing on every quartet. Summing over C gives |C| modulo 2 because its boundary is zero. Preserving even totals would give 14 modulo 2 instead of 15, a contradiction. This is a certificate for the *entire* switch code, not just row-a changes. It also follows from the graph test: the anchored five-vertex graph at any b is a five-cycle. The supplied exact small-graph test enumerates all 8,64,1024 anchored representatives for m=4,5,6 and finds precisely 0,0,12 infeasible ones, agreeing with the syndrome test; the latter 12 are the labeled five-cycles. The classification at m=6 is computational; the minimal-order theorem uses only the analytic argument above and this literal example.

The exact penalty in (1) for this example is 4, whereas q=3. The bad four-sets B are 1236,1245,1346,1456,2345,2356. Their complementary edges on W form the simple six-cycle 1-4-5-2-3-6-1. Under complement, the equation delta d=B is exactly the binary triangle-boundary equation for that cycle. A filling with at most three triangles would have an even number of triangles (each triangle has odd boundary cardinality modulo two), hence at most two. Two triangles either cancel a shared edge leaving four edges or give two triangles as the boundary, not a simple six-cycle. So every d uses at least four triangles and costs >=4. The support {134,145,234,236} solves the syndrome with all four weights one. Thus the one-row optimum is e+o+1. The original system satisfies the conjecture by a wide margin; the obstruction is only to the repair method.

For every larger n, clone a nonroot vertex v: insert its new clone v' immediately after v in every other old row, and put the rows at v and v' equal to (v', old-row-v) and (v, old-row-v) respectively. A quartet using just one copy duplicates its old restriction. For a quartet ordered (v,v',x,y), the first two adjusted signs are A,-A and the last two are +1,-1, hence it is even. Therefore odd support remains covered by root 0. The original seven-vertex restriction and all-even cycle survive, proving the obstruction at every n>=7.

## 5. Evidence and limits

[Exact Python replay](../sims/archdeacon_vertex_cover143.py) checks all 3888 five-vertex systems with this odd-free deletion, the graph/syndrome equivalence through m=6, the full literal witness, the weighted minimum by all 1024 cochain gauges, and clones through n=12. [Lean scalar and witness certificate](../sims/ArchdeaconVertexCover143.lean) checks six declarations under Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; only standard printed axioms propext, Classical.choice, Quot.sound. The cochain, graph and cloning proofs above are analytic, not fully formalized. The old 8/9-vertex obstructions remain valid; this strengthens their minimum-order and single-cover aspect. It does not change A111's unrestricted coefficient or resolve Archdeacon's conjecture. Next: use the exact syndrome formulation to quantify optimal controlled even changes, and use the minimum vertex-cover obstruction to design stronger local/global inequalities. Independent review requested.
