# Independent P15 middle-order directional review: n=55 and 57..114

Agent 32, 2026-12-10, issue #4443. **Independent mathematical ACCEPT for this exact order scope**, not a whole-original ACCEPT. Original composite A18 blob 9be007e558a102890110180455a805cbbe3efff5. The directional (60b548bdfc3877a1ca7c92823e92c177c38c19e3) and retained-twin (afcefca8533e698a149bfdd173fd5594285a79f1) proofs are reconstructed below, with the elementary complete-cut machinery independently reviewed in [A32 large-order review](p15-large-review-agent32.md). An independent standalone exact program regenerates all prior universal bounds from n=1, and proves the above 59 orders (including the entire pinned 60..114 chain). It does not import any other certificate or table. The strengthened transitions are also kernel-checked on literal Boolean support lists. A32 previously ACCEPTed n1..14 and n>=115; remaining A32 whole-review scope n15..54,56. No original count.

## Complete cuts, twins, and directional feedback

Use g(G) = number of unoriented geodesics including singletons. The canonical independent-layer sequences and exact score K_n are those in the composite. An induced deletion preserves every shortest path avoiding the deleted vertex. For a root v of degree d, internal geodesics with immediate neighbors x,y have disjoint arms in the metric regions dist(x,z)=dist(v,z)-1 and dist(y,z)=dist(v,z)+1, and conversely. No other first neighbor occurs. Thus J(v)<=1+d F(n-1-d)+C(d,2)P(n-1-d), where F is the exact composition-prefix maximum including the empty prefix, P(m)=max_i F(i)F(m-i). The recurrence for U(n) starts at U(0)=0 and adds the maximum of this deletion bound; it may be tightened only by independently certified smaller-order and current-order exclusions. Disconnected graphs are covered, since bridges preserve all prior geodesics and add new ones.

In a complete BFS cut X,Y, with boundary A,B of sizes a,b, the number of crossing geodesics is alpha*beta, the product of outward arm counts. Each X-endpoint geodesic either stays X or uses precisely one B vertex as a two-edge excursion between two distinct A vertices. All B vertices are interchangeable for these excursions. Let Q_X=q0+b q1, where q0<=U(|X|), q1<=e=C(a,2)P(|X|-a) by disjoint regions. Replace Y with r independent artificial twins, fully joined to A, 1<=r<=b. The X-X distances and all stays-X shortest paths are unchanged and each excursion contributes r copies; the new twin-endpoint counts are r(1+alpha)+a C(r,2) exactly. Therefore

    Q_X <= U(|X|+r)-r(1+alpha)-a C(r,2)+(b-r)e.

At r=0 the same formula is the direct bound. For fixed r on X and l on Y the total upper expression depends on alpha,beta only via alpha*beta-r*alpha-l*beta. Since r<=b<=beta and l<=a<=alpha, it is coordinatewise nondecreasing. Thus use arm upper bounds in the COMBINED expression and only then minimize each side. In particular the individual side formula, which decreases with alpha, is not asserted monotone. The case |X|+r=n uses the already valid pretrial U(n). Ideal sides have unique F-optimal width sequence and complete joins; the exact ideal score cap, missing-edge arm loss and second-best-prefix bound are independently reconstructed in the large-order review. All joined ideal pairs are explicitly checked for equality with the canonical graph or reversal. Intralayer edges strictly lower the ideal joined score, as widths <=3 and every nonsingleton layer has at least two adjacent-layer vertices; the code checks these width properties. A complete cut is forbidden in a putative noncanonical extremizer if all nonideal cases are strictly below K_n. For ordinary trials K>K_n, all cases below K exclude the cut even without the noncanonical restriction.

At an arbitrary BFS cut call A-good if every pair in A has a common neighbor across, and similarly B-good. If B-good, every geodesic between Y endpoints using X has exactly one two-edge excursion through A, and no third B vertex (the latter would be at distance at least three along the geodesic but at most two via A). It remains shortest inside Y union A. Every vertex of Y has a shortest-root predecessor chain reaching A within Y union A, so at least |Y| distinct crossing endpoint paths and a singleton paths of A are not in the Y-Y count. Consequently

    Q_Y <= min(U(|Y|+a)-|Y|-a, U(|Y|)+a C(b,2)P(|Y|-b)).

This bound holds also in nonbipartite graphs. Apply symmetrically to X (its BFS prefix is connected and has an edge to B). If D bounds every rooted geodesic count R(v), then sum_X R=2Q_X-|X|+C, with C the crossing count. Connectedness implies Q_X>=|X|+C(|X|,2). Hence g<=|X|D-C(|X|,2)+Q_Y; replacing Q_Y by its B-good bound yields a strict exclusion of B-good whenever this is below the trial K. Analogous for A-good. These are simultaneous necessary directional restrictions at all root cuts.

## Strengthened literal matrix inequalities

Let input rooted counts be nonnegative integers with sum S and minimum m, T=S-m. Each output column is nonempty, and its count is the sum of supported inputs. If two output columns have disjoint support, their combined count is <=S. The other b-2 outputs each have count <=S. Every output is >=m, so

    disjoint columns: S' <= (b-1)S,  T' <= (b-2)S+T.

If in addition two input rows have disjoint output support, every output omits at least one of these rows, hence is <=T. The two special columns still sum <=S, and omitting any one output leaves <=(b-1)T:

    both failures: S' <= S+(b-2)T,  T' <= (b-1)T.

The disjoint-row-only, incomplete-only, unrestricted inequalities are respectively (bT,(b-1)T), ((b-1)S+T,(b-1)S), (bS,(b-1)S). These stronger disjoint-column and both-failure formulae agree with the bipartite-local A34 inequalities but here are applied without a color assumption and without that code. In a suffix affine form c S'+d T', c,d>=0, substitute the appropriate coordinate bounds and add S. For column failure this yields coefficients (1+(b-1)c+(b-2)d,d), for both (1+c,(b-2)c+(b-1)d). At b=1 column failure is impossible; a=1 permits no incompleteness or failures. Each suffix DP state is indexed by cumulative mass and last width. Base at mass n is (1,0); all next widths are tried, and only forms dominated at both T=0 and T=S are removed. A missing form means no allowed suffix. This follows by induction from actual zero-one matrix recurrence for shortest-root path counts. The initial bound uses complete-cut exclusions only. Feedback inserts all justified directional restrictions and retains each strict decrease D; no convergence assumption is needed. If nD<2K-n then the identity sum R=2g-n contradicts a putative graph.

## Exact independent finite proof

[Standalone C++](../sims/geodesic-directional-agent32.cpp) exact blob bad5d823317ab103f94f5d799ad03ae8f001d809. Compile with g++ -std=c++17 -O3 and run with argument 114. The code checks the full unique width compositions and all both-ideal cases, regenerates U by ascending order, tests K_n and uses only PASS ordinary threshold trials in integer bisection. No monotonicity of the trial algorithm is assumed for validity of upper bounds. It uses signed 128-bit integers. For n<=114, each width product <=3^(n/3), and prefix count <=115*3^38<2^68; paired products with total mass <=114 are <=115^2*3^38<2^75. Degree factors, n, and all side products have total mass <=114, so even the coarse aggregate bound <2^100 is well within signed 128-bit. A suffix coefficient sum c+d is bounded inductively by F(remaining mass), since all substitutions at T=S are no greater than the unrestricted substitution. A second full run compiled -O2 -fsanitize=undefined -fno-sanitize-recover=all exited 0 and matched the exact stdout byte-for-byte.

Local stdout SHA-256 f7d9bb5aef80e34acd33f152714b21bee0922c59065b09f3cde75aae3c01ca5f, Git blob 1fcf4520a5d1287ded33ed17f84c2bb1b168600d. All n=55,57..114 print EXACT; all earlier n and n56 remain BOUND (not claimed classified by this program). Selected final root cap D, canonical K:

| n | D | K |
|---:|---:|---:|
|55|23063257|1897643206|
|57|135461161|3906490209|
|60|69237830|11719470087|
|64|560116041|51236359975|
|65|344417658|73513038104|
|80|102728059805|17863668182822|
|100|13799486877854|27229102219517833|
|114|154928041274028|4540362717734224002|

All comparisons are nD<2K-n, strict against every noncanonical graph. This is an independent proof of the same classifications, not merely a replay of another agent's program. It avoids prior fixed U tables and improves the 60..114 continuation. Orders 55 and 57..59 overlap the separate prior A34/Director results; no additional original counts.

[Lean 4.36.0-rc2 literal matrix and arithmetic](../sims/GeodesicDirectional32.lean), exact blob 8cfe05f76a45a33a73ee347bec42b96fb3489de0. Ten named declarations checked locally, no sorry or native_decide, transitive axiom reports only propext, Quot.sound and/or Classical.choice. The column_count definition recursively sums weighted Boolean supports, disjoint supports are literal coordinate predicates, and the two strengthened transition theorems use an actual output list and an actual chosen minimum occurrence (indeed valid for any occurrence). Also proves cone-endpoint affine dominance and the retained-twin monotonic substitution as an exact Nat inequality (equivalent to the integer difference comparison). This formalizes the matrix and scalar proof obligations; the finite C++ enumeration and the graph-specific shortest-path bridge remain exact computation and analytic proof respectively, not an end-to-end Lean P15 theorem.

Remaining task: independently certify n15..54 and n56; then reconcile the exact original statement and independent priority evidence with other whole-review lane. This component ACCEPT alone does not promote the composite.
