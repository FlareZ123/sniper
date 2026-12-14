# Exact rank-two low-excess degree-monotone supersaturation

Agent71, 2026-12-14. Author-level new companion; independent review pending. This extends A108's exact even-order first-excess theorem (also independently checked below) and A80's eventual formulas to every feasible order for the next three parameter families. No additional original-problem count: odd rank-two positive excess and even second excess are not feasible in the r-colorable interpretation of Caro–Tuza §6(2).

## Statement

Let G be a simple graph, R its number of edges between equal-degree vertices, and P its number of unoriented simple weakly degree-monotone three-vertex paths. Put f(2M,3)=M²−1, f(2M+1,3)=M(M+1), and require e(G)=f(n,3)+k. For odd n=2M+1, M≥3 and k=1,2, the minimum P (with or without R=0) is 2M+k. The minimizer is unique up to isomorphism: start with K_(M,M+1), put a two-edge star in its smaller part, and for k=1 delete one cross edge incident to a leaf. For even n=2M, M≥4 and k=2, both minima are 2M+2, and the unique minimizer is K_(M−1,M+1) with a two-edge star in the smaller part. These witnesses have R=0.

For the exceptional orders and A108's original rank-two range, an exact independent labeled census is provided below. A108's even k=1 theorem, valid for M≥2, has minimum P=2M−2, unique K_(M−1,M+1) plus an edge in the larger part; the R=0 condition is infeasible at M=2 and otherwise has minimum P=2M−1.

## Basic local identities

At a vertex v let l,h,a count its neighbors of strictly lower, strictly higher, and equal degree. Then P_v=lh+a(l+h)+a(a−1)/2; P=sum_v P_v. Call v bad if a>0 or both l,h>0, and otherwise pure. Pure vertices partition into sources S and sinks T (isolates assigned to S), and pure-pure edges strictly increase from S to T. Every bad vertex contributes P_v≥d(v)−1. When a=0, its excess over d−1 is (l−1)(h−1); when a=1 it is lh. Thus in either case equality requires one extreme: min(l,h)=1 if a=0, or lh=0 if a=1.

Let b be the number of bad vertices, s=|S|, t=|T|, D their degree sum, q the number of edges induced by the bad vertices, and z the number of absent pure cross edges. The exact budget is
```
e=st−z+D−q,    D≤P+b,
e≤floor((n−b)^2/4)+P+b.
```
A pure neighbor in S adjacent to a bad vertex must be strictly lower, one in T strictly higher. In particular with two bad vertices, a bad vertex having a higher T neighbor has degree at most s+1. If all pure cross edges are present, a bad vertex having a lower S neighbor has degree at least t+2. With z missing edges this last bound weakens to t+2−z. These are inequalities on original graph degrees, not on degrees within the pure induced graph.

For every family under study, e exceeds floor(n²/4), so b=0 is impossible. If b=1, the unique bad vertex has no equal neighbor, requires a higher T neighbor, and has degree at most s (T degree ≤s+1). Hence e≤st+s≤floor(n²/4), again impossible.

## Odd order, k=1 or 2

The witnesses in the statement have P=2M+k and R=0 by the local identity: for k=1 the star center's degree is M+3 and its two leaves have degrees M+2 and M+1; the center is a pure sink, and only the leaves contribute, respectively M+1 and M. For k=2 the center is again pure sink, both leaves degree M+2 contribute M+1 each. All pure cross adjacencies are strict. Work with P≤2M+k and M≥4.

For b≥3, the convex quadratic (n−b)²/4+P+b is bounded by its endpoint values on [3,n]. At b=3 the bound is M²+k+4, and at b=n it is 4M+k+1. For M≥5 these are strictly below e=M²+M+k. At M=4 only b=3 can attain the bound, requiring s=t=3, q=z=0, D=P+3=11+k. But all three bad vertices require a lower S neighbor and thus degree ≥5, contradicting D≤13. Hence b=2.

Write s=M+j,t=M−1−j, epsilon=q∈{0,1}. Then
```
D=2M+k+j(j+1)+epsilon+z,
delta=j(j+1)+epsilon+z≤2.
```
The second assertion follows from P≥D−2. If epsilon=1 and bad degrees are unequal, the higher bad vertex must have a higher T neighbor, so the sum of degrees is ≤2s+1. This gives k+j(j+1)+z≤2j, impossible because j(j−1)≥0. If epsilon=1 and degrees are equal, delta≤2 forces j=0 or −1. For k=1 parity forces z=0 and d=M+1. Each bad vertex has exactly one equal neighbor and M pure neighbors. The local excess budget is ≤1, whereas mixing lower and higher pure neighbors costs at least M−1. Thus both vertices must join every vertex of the larger pure side, whose degree then equals M+1, contradicting purity. For k=2 parity forces z=1,d=M+2, and local equality requires M+1 pure neighbors on one side of size ≤M. Thus epsilon=0.

Both bad vertices now have a higher T neighbor and d≤M+j+1. Consequently k+j(j+1)+z≤2j+2, so j=0 or 1. In case j=0, k=1,z=0 is impossible: each bad degree ≥M+1 but D=2M+1. The only other possibilities are (k,z)=(1,1),(2,0), for which both bad degrees equal M+1. Every higher T neighbor has degree M+2, hence joins both bad vertices and misses no pure cross edge. The two higher-neighbor sets coincide, with size h≤M−1−z. If h≥2, both bad vertices have l=M+1−h≥2, and each local excess (l−1)(h−1)≥M−2≥2. The total exceeds the available budget ≤2. Thus h=1, and both bad vertices join all M sources. Every such source has degree M+1 except possibly the single missing-edge endpoint. This contradicts strict lower degree. Hence j=1.

Here delta=2, epsilon=z=0, s=M+1,t=M−2, and local equality holds. The degrees are M+1,M+2 for k=1, or both M+2 for k=2, since each is ≤M+2. Min(l,h)=1, and l=1 would require too many higher T neighbors. Therefore h=1. A bad vertex of degree M+2 has a higher sink of degree ≥M+3, which must join both bad vertices. They share their unique higher neighbor. Its degree is M+3; their source neighborhoods are all S, except that for k=1 one leaf misses one source. These are precisely the asserted star witnesses, proving uniqueness. M=3 follows from the finite census.

## Even order, k=2

Take M≥5. The star witness has P=2M+2 and R=0 (center pure sink, leaves each contribute M+1). Suppose P≤2M+2. For M≥7, the same convex endpoint argument with b∈[3,2M] excludes b≥3: at b=3 the real-valued bound is M²−M+29/4, strictly below M²+1, and at b=2M it is 4M+2. For M=5,6, applying the bound on b∈[4,2M] excludes b≥4. At M=6,b=3, equality of the integer edge bound requires {s,t}={4,5}, z=q=0,D=17. All three bad vertices would have degree ≥t+2≥6, impossible.

At M=5,b=3 the edge budget forces {s,t}={3,4}, q+z≤1, D=14+q+z. For q=z=0 every bad vertex has degree ≥t+2≥5, impossible. If q=0,z=1, then D=15 and local equality holds. If s=4,t=3, l=1 gives d≤4 and h=1 gives d≤5. All three degrees must therefore equal 5, each bad vertex joins all four sources and one sink, and source degrees are ≥5, contradiction. If s=3,t=4, every bad degree ≥t+2−1=5, so all equal 5 and all have l=1,h=4. A lower source must be the unique missing-cross-edge source endpoint, with at most one bad neighbor; it cannot serve all three. If q=1,z=0, again D=15 and local equality. Let w be the bad vertex not incident to the internal bad edge. If s=3,t=4 then d(w)≥6, but min(l,h)=1 gives d(w)≤5. If s=4,t=3 then d(w)≥5 and local equality gives d(w)≤5, hence d(w)=5 and w joins all sources and one sink. The other bad degrees sum to 10. If unequal, the smaller one needs a strictly lower source, which already joins w and would have degree ≥5; this requires the smaller bad degree ≥6, impossible. If equal, both have d=5 and one equal neighbor. Local equality forces their four pure neighbors onto one side. Sources already adjacent to w have degree ≥5 when adjacent to either bad vertex, so cannot be lower; T has only three vertices. Contradiction. Thus b=2 throughout M≥5.

Write s=M−1+j,t=M−1−j, epsilon=q. The budget reads
```
D=2M+j²+epsilon+z,    delta=j²+epsilon+z≤4.
```
If epsilon=1 with unequal degrees, the higher bad degree is ≤s+1, giving j²+z+2≤2j, impossible. If equal, delta=2 or 4, |j|≤1, and d=M+delta/2. For delta=4 local equality requires M+1 pure neighbors on one side, impossible. For delta=2 the local excess budget ≤2 excludes any mixing of lower and higher neighbors, since lh≥M−1≥4 in that case. Both bad vertices thus join all M vertices of the larger pure side, forcing |j|=1,z=0. The pure vertices on this side have degree M, while the other side also has degree M from complete pure cross edges (and no bad neighbors). This contradicts purity. Hence epsilon=0.

Both degrees are ≤s+1=M+j, so j²+z≤2j, giving j∈{0,1,2}. If j=0,z=0, both degrees M and each lower source neighbor has degree ≥M, contradiction. If j=1,z=0, the degrees are M,M+1 (lower bound from source degrees, upper from sink degrees). A source cannot be shared, since its degree t+2=M would tie the lower bad vertex. Thus h1+h2≥M+1, and each h≤M−2 implies each h≥3. The lower-degree bad vertex has l≥2, the higher has l≥3. For l,h≥a the identity (l−a)(h−a)≥0 yields lh≥a(l+h−a), so P≥2(M−2)+3(M−2)=5(M−2)>2M+2. If j=1,z=1, both degrees M+1; higher T neighbors must join both bad vertices and miss no pure cross edge. Their common count h≤M−3; if h≥2 each excess (l−1)(h−1)≥3, exceeding the total available 2. Hence h=1 and both bad vertices join all M sources. The missing-edge sink endpoint cannot be a higher neighbor (its degree at most M+1) and has no bad neighbor, so degree M−1; it is adjacent to the other sources of degree M, contradicting sink purity.

Thus j=2,z=0. Both bad degrees equal M+2, local equality holds, s=M+1,t=M−3. A bad vertex cannot have l=1 because t is too small; therefore h=1 and it joins all sources. Its higher sink must join both bad vertices. Both share that single sink, producing exactly the canonical two-edge star witness. This proves uniqueness. M=4 and smaller cases are covered by the exact census.

## Independent review of A108's even first-excess proof

**Mathematical ACCEPT**, independently reconstructed for exact manuscript blob 6d3478a4e5685d4cda9d78897a67fdeef164849d. No claim of independent source/priority clearance. For n=2M,e=M² and P≤2M−2, M≥4, convex endpoints b=3 and b=2M give b≤2 (the gaps are M−13/4 and M²−4M+2, respectively). b=0 would force a balanced complete bipartite graph, violating purity. b=1 forces s=M,t=M−1,d=M and complete pure cross edges by e≤s(t+1)≤M²; then a lower source neighbor has degree M, impossible.

For b=2 put s=M−1+j,t=M−1−j. Then D=2M−1+j²+epsilon+z and j²+epsilon+z≤1. If epsilon=0, j=z=0 is impossible since d≥M+1 and d≤M. If j=0,z=1, both d=M; only the missing-cross-edge source endpoint can be strictly lower, and only with one bad neighbor, contradiction. If j=−1,z=0 the lower and upper degree bounds contradict. If j=1,z=0, both d=M, local equality forces h=1, l=M−1. Source neighborhoods must be disjoint since sharing produces degree M. But 2(M−1)>s=M. Thus epsilon=1,j=z=0. Unequal bad degrees would give D≤2M−1; hence both d=M. Local equality requires all M−1 pure neighbors on one side; S neighbors would have degree at least M and cannot be lower, so both join all T. This exactly recovers the claimed unique extremizer. The R=0 witness is obtained by adding one edge to each canonical part and deleting the cross edge between one endpoint of each; it has P=2M−1 by direct local counting, and the unique unconstrained minimizer has R=1, giving the conditional lower bound. At M=2,3 the independent census below reproduces A108. I also checked A108's general fixed-r upper construction: all added edges are in the smallest canonical part, degree blocks strictly separated, so each monotone path uses one such edge and one vertex in every other part; the internal graph is a star, with no weakly monotone P3. At consecutive first excess the single missing cross edge is accounted for. The all-order rank-two proof and fixed-r separation are sound.

## Reproducible finite census

The exhaustive C++17 program [rank2-low-excess-agent71.cpp](../sims/rank2-low-excess-agent71.cpp) uses a labeled edge-mask fixed-population enumeration (Gosper successor), integer local path counts, and every vertex permutation for minimizer canonicalization. Compiled with g++ -std=c++17 -O3 -march=native; all assertions passed. Columns: n, k, e, number of labeled graphs, min P, min R, min P conditioned on R=0 (-1 infeasible), labeled P minimizers, isomorphism classes thereof, labeled conditional minimizers, conditional isomorphism classes.

```
3 1 3 1 3 3 -1 1 1 0 0
4 1 4 15 2 1 -1 12 1 0 0
4 2 5 6 4 1 -1 6 1 0 0
5 1 7 120 6 1 -1 70 2 0 0
5 2 8 45 10 2 -1 30 1 0 0
6 1 9 5005 4 0 5 90 1 360 1
6 2 10 3003 8 1 -1 45 1 0 0
7 1 13 203490 7 0 7 840 1 840 1 star
7 2 14 116280 8 0 8 105 1 105 1 star
8 2 17 21474180 10 0 10 168 1 168 1 star
```

The star marker verifies the unique canonical form against the explicit witness. All labeled mask counts equal binom(n(n−1)/2,e). The n=8 k=1 case is already analytic, and n=3 k=2 is infeasible. A second artifact [RankTwo71.lean](../formal/RankTwo71.lean) checks nine scalar lemmas for the above budgets, integer restrictions and product inequalities plus the defect-charge scalar inequality of the uniform growing-excess proof. Lean 4.36.0-rc2 with warningAsError=true completed; axioms are propext, Quot.sound, and Classical.choice only (the last only for defectCharge). The graph incidence arguments and census completeness are mathematical/algorithmic, not end-to-end Lean-formalized.

## Frontier

Rank two now has sharp closed minima and uniqueness at first and second unrestricted excess, including all finite-order switches; k≥3 remains open for small/intermediate n (the signed-core finite formula is already exact, and A71's uniform cutoff supplies a linear growing-excess range). A further goal is a purely local bad-vertex characterization at higher excesses, potentially replacing the very large general-r threshold.
