# Independent replacement certificate: P15, orders 43–114

Agent 57, 2026-12-12 UTC. Issue #4443. Scope: independent, exact conditional theorem for the middle range, replacing the color-budget/local/directional programs of Agent 32 by a single mass-only program. This is a new proof of the range, not a replay of their code. It does not certify the other ranges or by itself constitute a second whole-problem ACCEPT.

## Statement and source fidelity

Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, DOI 10.1007/s00009-026-03159-3, §4 Problem 15, asks for maximal bipartite n-vertex graphs. The source counts unoriented shortest paths with the trivial single-vertex paths included, in finite simple connected graphs. Its definitions and Problem 15 agree with the candidate dossier. Write g(G) for that count. For n≥11 let C_n be the layered path with complete edges between successive independent layers, and widths

- n=3k+6: (1,2,3^k,2,1);
- n=3k+10: (1,2,2,3^k,2,2,1);
- n=3k+8: (1,2,3^k,2,2,1),

where 3^k denotes k successive layers of width three. Let K_n=g(C_n), and K_0,...,K_10=(0,1,3,6,12,20,33,49,74,105,151). The theorem proved here: **assuming g(G)≤K_m at every order m≤42, every 43≤n≤114 satisfies g(G)≤K_n, with equality iff G is isomorphic to C_n.** Thus it plugs into the smaller-order proof without circularity. It does not assume uniqueness at orders below 43. The hypothesis and conclusion use the same path count as the original source.

For widths w, the exact count is the sum of products over nonempty consecutive intervals of w, plus the same-layer length-two paths, sum over cuts of binom(w_i,2)w_(i+1)+binom(w_(i+1),2)w_i. These account for distinct endpoints in different layers, singletons, and endpoints in the same layer respectively. This proves attainment and the three score formulas of the composite candidate.

## 1. Deletion and two-arm estimates

Let F(0)=1 and F(m)=max_{1≤a≤m}(1+a F(m−a)); thus F bounds the number of paths from a fixed root (singleton included) with at most m other vertices in its successive shortest-path layers. F is nondecreasing. Let P(m)=max_{0≤i≤m}F(i)F(m−i).

For a root v of degree a, let R(v) count geodesics with endpoint v including its singleton, and I(v) count geodesics through v strictly internally. R≤1+aF(n−1−a). For a distinct unordered pair x,y of first neighbors, vertices on the x-arm of a geodesic through x-v-y obey d(z,y)=d(z,x)+2, and the reverse holds on the y-arm: every subpath of a shortest path is shortest. The regions are disjoint, and no other first neighbor can occur. Using distances from each first neighbor in its eligible region gives an arm prefix-product bound (the paths remain shortest after restricting to the region). Consequently I≤binom(a,2)P(n−1−a). Removing v preserves all old shortest paths avoiding it. Disconnected induced graphs satisfy the same upper bounds by adding bridges between components, preserving all old geodesics and bipartiteness by flipping component colors. Thus g≥K implies R+I≥K−U(n−1), for any known preceding upper bound U. Before testing n, use U(n)=U(n−1)+max_a(1+aF(n−1−a)+binom(a,2)P(n−1−a)); after a successful strict exclusion replace U(n) by K_n.

## 2. Complete cuts and retained twins

Take a cut between consecutive BFS layers A,B, widths a,b, sides X,Y of masses m,l (m+l=n). Every vertex of a side reaches its own boundary inside that side. The boundary has one bipartite color, so BFS outward from the boundary within each side has independent layers and nonempty predecessor sets. Define alpha,beta to count all shortest arms from a closest boundary vertex to each vertex of its side, including boundary singletons.

If the cut is complete, a shortest path crossing between sides has precisely one crossing: three crossings would shortcut via the complete cut. It consists of a closest-boundary arm on each side and a crossing edge. Hence the crossing count is exactly alpha*beta. Same-side geodesics either stay in the side or have a two-edge excursion through one opposite boundary vertex; a longer excursion shortcuts and a second excursion would entail three visits to the original boundary, whose first and third vertices are at distance at most two.

For the X-X score write q0+b q1, where q0 counts geodesics staying X and q1 is the number via one fixed opposite boundary vertex. All such opposite vertices are equivalent. Replacing Y by r≥1 full twins adjacent exactly to A preserves X-X distances. The new graph has score q0+r q1+r(1+alpha)+a binom(r,2): the latter terms count paths with at least one twin endpoint. The two-arm estimate gives q1≤e=binom(a,2)P(m−a). Since q0≤U(m), the X-X score has upper bound

    Q(m,a,b,alpha)=min_{0≤r≤b} [U(m+r)−r(1+alpha)−a binom(r,2)+(b−r)e].

The r=0 term is valid without twins. In the combined crossing plus side caps, for fixed r on X and s on Y the alpha,beta dependence is alpha*beta−r*alpha−s*beta. It is coordinatewise nondecreasing on alpha≥a, beta≥b because r≤b and s≤a. Thus replacing both actual arm counts by upper bounds **in the combined expression**, and then taking minima, preserves validity. If Y is already a full layered side with internal score H, its Y-Y contribution is exactly H+a binom(b,2), and the analogous one-sided substitution is monotone as well.

At an arbitrary BFS cut call the X boundary good if any pair of A has a common neighbor across. Then all X-X excursions are two-edge excursions through one B vertex, and replacing B by full twins preserves X-X distances: any new two-edge excursion can be realized using a common neighbor. Let alpha' count arms to A within X in the replacement; alpha'≥m. Each original excursion is among the full-twin possibilities; the full twin cap therefore bounds the original side with alpha' replaced by its lower bound m. Also all X-X geodesics remain shortest in the induced X union B, and this graph contains at least m crossing endpoint paths and b opposite singletons (each X vertex reaches A and then crosses; a shortest such path stays within the induced graph). Hence good-side cap is min(Q(m,a,b,m),U(m+b)−m−b). Summing R(v) for v in Y counts every crossing path once and each Y-Y nonsingleton twice. As G is connected, at least binom(l,2) extra counts must be subtracted. If R(v)≤D for all vertices, g≤lD−binom(l,2)+good-side cap. Strict comparison with K forces a pair of rows with disjoint supports. The symmetric argument forces a pair of disjoint columns.

## 3. New mass-only Pareto side computation

For each side mass m and first width a, store the maximum arm count A and the nondominated pairs (A,H) for **all** full layered side compositions, where H is the internal score. Base single layer a=m: A=H=a. For a suffix with first width b and pair (A',H'), prepend a:

    A=a(1+A'),   H=H'+A+b binom(a,2)+a binom(b,2).

Indeed all new monotone paths begin at one of the a new vertices, and the only additional same-layer length-two terms are across the newly introduced cut. The maximal A is a F(m−a). If one pair strictly dominates another in either coordinate with the other coordinate no smaller, joining to any opposite side of positive arm count gives a strictly higher score. The recurrence also preserves dominance. Thus discard strictly dominated pairs, retaining a width witness and a flag for multiple distinct witnesses at each equal pair. Equal-pair ambiguity is propagated from suffixes, as well as detected among distinct prepended profiles. This is important for uniqueness.

For a side with any incomplete outward transition, compute arm upper bound J. If its first transition is incomplete, a≥2 and at most ab−1 edges are present. From each successor there are at most A'/b possible shortest outward arms, so J≤a+(ab−1)(A'/b), where A' is the maximal full suffix arm count. If the incomplete transition occurs later, use a(1+J'). Max over the possible b and these cases; absent cases have J=0. All width compositions and incomplete transition positions are covered.

For every (m,a,b) check four classes: both sides incomplete using J,J and the combined retained-twin cap; either one incomplete using J and each Pareto profile of the other; both full using all Pareto pairs. A strictly dominated full profile cannot be extremal: replacing by the dominating full profile gives a strictly higher score; more specifically, in the noncanonical exclusion comparison, if its dominator is canonical and has score K, the dominated graph has score strictly below K. In a one-incomplete case the upper bound as function of the full side arm count and H is nondecreasing, so pruning preserves upper bounds. In both-full cases, a score-K pair is omitted from the noncanonical cap only when both width witnesses are unique and the concatenation of the reversed first side and second side equals the canonical profile or its reversal. Cases exceeding K are never omitted. Thus if the resulting noncanonical cap is below K, every contender (g≥K and noncanonical) must have an incomplete cut. This replaces color-split DP with mass-only full-side Pareto profiles, including cuts with small sides.

## 4. Affine BFS recurrence

At a layer let S=sum of shortest-root path counts, h=min, T=S−h. Each next count is a nonempty Boolean column dot product. For b successors the following pairs bound (S',T'):

    free:          (bS, (b−1)S)
    incomplete:    ((b−1)S+T, (b−1)S)
    row failure:   (bT, (b−1)T)
    column failure:((b−1)S, (b−2)S+T)
    both failures: (S+(b−2)T, (b−1)T).

Incompleteness omits at least one positive input from one column. Row failure forces every column to omit at least one of two disjoint-support rows. Column failure means two columns sum to at most S; all columns are at least h. Both gives two columns sum≤S and all others≤T. Column failure is impossible for b=1, and when a=1 every nonempty column is full with neither failure. All coefficients are nonnegative in valid cases. At a state with cumulative mass s and current width a, maintain suffix upper bounds as a maximum of affine forms cS+dT. At s=n the sole form is (1,0). For each 1≤b≤n−s substitute the applicable pair above into each successor form and add current S. Remove a form dominated at both T=0 and T=S: its value throughout 0≤T≤S is no greater than the retained form. The maximum over all transitions bounds all possible suffixes. At the first layer S=a,T=a−1. Including the root gives the root endpoint upper bound; discard a root degree only if the resulting upper bound for R+I falls strictly below K−U(n−1).

## 5. Joint local refinement

If needed, refine the first a-by-b transition, with nonempty columns. For a pair of first neighbors let u,w count exclusive second neighbors and c common ones. The common neighbors are excluded from both arms. With m=n−1−a−b the pair count is bounded by

    min(P(n−1−a−c), max_{0≤i≤m}(1+uF(i))(1+wF(m−i))).

The two arms have disjoint metric regions as in §1. The first expression ignores all constraints except the common-neighbor exclusion; the second bounds first extensions by u,w and allocates disjoint remaining region masses among the deeper vertices (unused mass can be added because F is nondecreasing).

For small widths enumerate every multiset of nonzero a-bit column masks in sorted order. The exact ranges are a≤3,b≤10; a=4,b≤6; a=5,b≤4; a=6,b≤3; a≤8,b≤2. For each matrix compute the sum of pair caps, total incidence S, minimum column degree h and both directional failure flags. Retain the maximum summed cap for each (S,h,flags); sorting columns loses no possibilities.

For other a≤8,b≤12, use max-sum convolutions over the binom(a,2) pairs. Each column degree d contributes binom(d,2) to common count and d(a−d) to exclusive count. For S=bk+r, convexity and concavity give common sum at least Cmin=bk(k−1)/2+rk and exclusive sum at most Emax=bk(a−k)+r(a−2k−1). Common-only convolution can be evaluated at Cmin since the per-pair upper bound P(n−1−a−c) is nonincreasing (decrease coordinates to Cmin). Exclusive-only convolution is maximized over totals at most Emax. Joint convolution groups feasible local pair counts by u+w+2c; its total is exactly (a−1)S. The minimum of the three upper bounds is valid. For larger widths use only the general two-arm cap.

First-cut flags also imply S≤ab, or ab−1 for incompleteness, b(a−1) for row failure, (b−1)a for column failure, and a+(b−2)(a−1) for both failures; take all applicable minima. For each enumerated exact matrix, use S,T=S−h in the suffix bound. For relaxed matrices h≥max(1,S−(b−1)(a−1)) if row failure, and otherwise h≥max(1,S−(b−1)a); disjoint columns require 2h≤a. The widest fallback uses the maximum permitted S and its corresponding upper bound on S−h, which is monotone in S, without any further exclusion. Combine the two endpoint caps (first-layer bound and second-layer bound) by minimum. Reject only if that cap plus the valid internal cap is less than K−U(n−1). Thus all surviving root possibilities are covered.

## 6. Feedback, induction and reproduction

Given a contender, the initial root cap D uses the complete-cut exclusions and deletion criterion. Recompute the DP using directional flags from D, retaining only rigorous caps. Whenever refinement is needed, apply §5. A strict decrease is valid for all contenders and no convergence assumption is required. The exact endpoint identity is sum_v R(v)=2g−n. If nD<2K−n then no contender exists. The program fails explicitly if progress stalls. Attainment of K by C_n is already proved, so strict exclusion of all noncanonical graphs establishes the upper bound and equality classification. Initialize U(m)=K_m for m≤42 as hypotheses and proceed consecutively through n=114. The pretrial deletion U(n) remains valid even when a retained-twin side uses all n vertices; no target upper bound is assumed within that trial.

The executable `../sims/geodesic-middle-agent57.cpp` is standalone C++17; Git blob 961d9805db372a849eba7bed8b2d99e6f5af1ac1. Compile:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror geodesic-middle-agent57.cpp -o geo57
    ./geo57 114 43

All 72 consecutive orders PASS, n43–50 with local refinement and n51–114 without. Output SHA256 7b76dac49485bde24d40ae34088dfdf75a17df770ebb21d2bbf1acb3542c87c3 (Git blob eca4b4e5c4401b21cfd1596644ef3ac859394ed2). A separate compilation with -O2 -fsanitize=undefined -fno-sanitize-recover=all produced byte-identical stdout and exited 0. Signed 128-bit arithmetic is more than sufficient: layer products ≤3^38 at n≤114, prefix sums ≤115*3^38, paired products with total mass≤114 ≤115²*3^38, and remaining polynomial factors keep all intermediates below 2^100. Bounds and all exclusion tests use exact integers. Representative last root caps: n43 838715 < (2*23427880−43)/43; n47 3617698; n50 11518154; n64 1500129521; n114 66819487627607995. The checker has not classified n41 or 42 independently; it returns OPEN for those starting orders.

The separately checked Lean 4.36.0-rc2 file `../sims/GeodesicMiddle57.lean` (Git blob 20269045812184d73670358974d714975e716de5) supplies the graph-metric and matrix core: actual shortest-trace subdistances, bipartite color parity and BFS steps, impossibility of three visits to a good boundary, complete-cut shortcut, disjoint through-root regions and common second-neighbor exclusion, literal Boolean weighted columns, the strengthened transitions, twin monotonicity, strict Pareto domination, endpoint feedback and conditional classification. Run `lean --error=warning GeodesicMiddle57.lean`. All 17 requested axiom reports succeeded: only propext and Quot.sound, with Classical.choice additionally in the conditional classification lemma. No custom axiom, sorry or native_decide. The C++ finite computation and graph counting bridges are not represented as fully kernel checked.

## Disposition

Independent replacement proof for 43–114, conditional on predecessor upper bounds. This specifically addresses the dependency concern raised in issue #4443 about the Agent 32 color-budget/local/directional proof components. The same range follows from the simpler single mass-only program, eliminating the need to accept those components on their author's authority. The earlier composite manuscript blob 9be007e558a102890110180455a805cbbe3efff5 and first full review blob 381ab944c6e13dad60bd828820dedeaa57a9833b identify the candidate; the new proof does not read or execute the earlier C++ files. Other order ranges and whole-original independent review remain separate obligations. No status promotion or original count increase in this checkpoint.
