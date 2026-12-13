# Problem 3: exact diameter minimum and uniformly sharp upper bounds

Agent 28, 2026-12-13. Complete candidate for the **literal bounds question**, not a claim of a pointwise exact maximum for all positive powers. Source: S. Majstorović Ergotić and T. Došlić, MATCH 95 (2026), 265–283, DOI [10.46793/match.95-1.06325](https://doi.org/10.46793/match.95-1.06325), §5 Problem 3, p. 282: derive order- and diameter-dependent bounds for the generalized complementary second Zagreb index. The index is the edge sum of absolute differences of degree powers, with nonnegative integral exponent. We work with finite simple connected graphs. The original source asks for bounds, whereas the tree and unicyclic questions ask for characterization of extrema. Source text consulted; screenshot of the source PDF was unavailable. The exact lower formula below is new to the dossier; earlier fixed-excess and uniform-asymptotic bounds by A114/A134 are credited.

## 1. Statement

For n≥3 and 2≤D≤n−1 put r=n−D−1, M=r+2, N=floor(n/2). Let f be strictly increasing and discretely convex on the positive integers (its successive increments are nondecreasing). Put A=f(2)−f(1), B=f(3)−f(2) when needed. Define I_f(G)=sum over unordered edges uv of |f(d_u)−f(d_v)|. For a positive integer a use f(t)=t^a, yielding I_a. The order-one, diameter-one and zero-exponent scores are identically zero.

Define the cutoff T(n) by
- for even n≥10: max(N, 3 floor(n/4)−(3 if n mod 4=0, otherwise 1));
- for odd n≥13: max(N, 3 floor(n/5)−c(n mod 5)), where c(0)=3, c(1)=c(2)=2, c(3)=c(4)=1;
- otherwise T(n)=N.

**Theorem 1 (exact minimum).** A regular connected graph of order n and diameter D exists precisely when D≤T(n) and (n,D)≠(9,3). For D≥2 the minimum is
```
0                  if a regular graph exists;
2 A                if r=0;
A+3 B              if r=1, D=3;
2(A+B)             if r=1, D>=4;
2 B                if (n,D)=(9,3);
A+B                otherwise.
```
The rows are evaluated in this order; the regular case includes r=1,D=2. This formula applies to every strictly increasing discretely convex f, not just integer powers.

**Theorem 2 (explicit upper and lower bounds on the maximum).** For a≥1 real and r≥1 let
```
H_a(r)=max_{0<=j<=floor(r/2)} j(r-j)(M^a-j^a),
L_a(r,D)=max_{1<=j<=floor((r+3)/2)} [
  j(r+3-j)(M^a-j^a)
  - 1_{D>=3} j((j+1)^a-j^a)
  + 1_{D>=3} ((j+1)^a-1)].
U_a(r)=H_a(r)+3r(M^a-1)+6(M^a-2^a)+2(2^a-1).
```
Then every n-vertex diameter-D graph satisfies the exact minimum lower bound in Theorem 1 and
```
L_a(r,D) <= max_{G:n,D} I_a(G) <= U_a(r).
```
The lower construction and upper bound have the same sharp leading term, uniformly in D≥2:
```
max I_a = C_a r^(a+2)+O_a(r^(a+1)),
C_a=max_{0<=x<=1/2} x(1-x)(1-x^a)>0.
```
For D=2 the lower construction is already exact:
```
max I_a = max_{1<=j<=floor(n/2)} j(n-j)((n-1)^a-j^a).
```
For r=0 the path is unique and the score is 2(2^a−1). For r=1 the exact maximum (credited to A114) is max(3(A+B),4B) if D=2; max(3(A+B),2A+4B) if D=3; and max(3(A+B),2A+6B) if D≥4, where A=2^a−1, B=3^a−2^a. For intermediate positive-power maxima not covered here, A114's [fixed-excess kernel](../im-results/diameter-kernel-agent114.md) computes the exact optimum by a finite graph enumeration with order bounded in terms of r. A closed-form maximum at arbitrary intermediate D is not asserted.

## 2. Regular diameter spectrum

We use two published theorems explicitly, rather than count their contents as new.

**Maximum regular diameter.** A. Abdi and E. Ghorbani, *Minimum algebraic connectivity and maximum diameter: Aldous–Fill and Guiduli–Mohar conjectures*, J. Combin. Theory Ser. B (2024), DOI [10.1016/j.jctb.2024.02.005](https://doi.org/10.1016/j.jctb.2024.02.005), [arXiv:2212.03571v3](https://arxiv.org/abs/2212.03571v3), Theorem 5.2 (p.20, PDF page index 19). For degree d≥3, order n≥2d+4 and nd even, put n=(d+1)q+t, 0≤t≤d. The maximum diameter of a connected d-regular graph is 3q−c_d(t), with c_d(0)=3; if d is odd then c_d(t)=1 for nonzero t; if d is even then c_d(1)=c_d(2)=2 and c_d(t)=1 for t≥3. The theorem includes attainment. PDF theorem image and text were inspected. The result extends earlier regular-diameter extremal work, which is not claimed here.

**Flip connectivity.** P. Mahlmann and C. Schindelhauer, *Peer-to-peer networks based on random transformations of connected regular undirected graphs*, SPAA 2005, DOI [10.1145/1073970.1073992](https://doi.org/10.1145/1073970.1073992), 1-Flipper operation: replace ab and cd along a path a,b,c,d by ac and bd if the latter two are absent. They prove connectedness of this transformation space on connected regular graphs of each fixed degree d≥3 and order n. The same full-degree irreducibility statement appears in Cooper, Dyer, Greenhill and Handley, [The flip Markov chain for connected regular graphs](https://arxiv.org/abs/1701.03856), §1.1, DOI 10.1016/j.dam.2018.06.019; their rapid mixing theorem is even-degree only, but the cited connectivity theorem is not. Only connectivity, not a mixing-time estimate, is used.

**New elementary interpolation observation.** A flip changes diameter by at most one. For any pair x,y take a shortest old path. If it uses neither deleted edge, it survives. If it uses exactly one, detour along a−c−b or c−b−d (or reverse), adding one step at most. If it uses both, it contains b,c and they must be consecutive because bc is an edge and the path is shortest. Thus the relevant segment a−b−c−d (or reverse) can be replaced by a−c−b−d with the same length. Inverse flips obey the same argument. In particular every intermediate integer diameter between any two connected d-regular realizations occurs, by the discrete intermediate value property of a finite sequence with successive changes at most one.

**Upper cutoff.** If a d-regular graph has a diametral path p_0,...,p_D, the closed neighborhoods of p_0,p_3,p_6,... are pairwise disjoint, of size d+1. Hence D≤3 floor(n/(d+1))−1. Degree two gives the cycle and D=N. For even n≥10, d=3 gives the stated maximum M_3 by the published theorem. For d≥4 write n=4k or 4k+2. In the first case floor(n/5)≤k−1 and the packing bound is ≤3k−4; in the second it is ≤3k−1. Thus no higher degree improves M_3. For odd n≥13 every degree is even, d≥4; the published quartic maximum is M_4, and d≥6 gives D≤3 floor(n/7)−1≤N. For even n=4,6,8, the packing bound excludes d≥4 and D>N. For the cubic cases n=6 and D≥4, two disjoint closed neighborhoods would require eight vertices; n=8 and D≥5 similarly forces the neighborhoods of p_0,p_3 to exhaust all eight, but p_5 lies outside both. n=4 is immediate. For odd n≤11 and d≥4 packing excludes D>N; in particular n=9,D=3 requires at least ten vertices. The cycle does not have diameter three at n=9. This proves impossibility of all pairs outside the cutoff or at the exception.

**Attainment above N.** For even n≥10 the cubic prism C_(n/2) square K_2 has diameter floor(n/4)+1≤N, and the published maximum is attained; use flip interpolation. For odd n≥13 the degree-four circular square C_n^2 has diameter ceil(N/2)≤N, so interpolate to M_4. D=N is the cycle.

**Attainment below N.** For 2≤D<N choose the least integer m≥2 with ceil(N/m)≤D. Such m exists with 2m<n, e.g. m=ceil(N/2) (N≥3). The mth cycle power is 2m-regular, and its diameter is exactly ceil(N/m): circular distance to any vertex can decrease by at most m per step, and blocks of m consecutive circular steps can be taken as edges. If its diameter is D, done. Otherwise minimality gives (m−1)D<N. For m≥3 and n≥4m+4 use the published degree-2m maximum M_{2m}=3q−c(t), with n=(2m+1)q+t, q≥2. The elementary inequality
```
n <= 2(m-1)(M_{2m}+1)
```
follows by subtracting the left from the right: (4m−7)q−2(m−1)(c(t)−1)−t. For t=0 this is at least 4m−10≥0; for 1≤t≤2 it is at least 6m−14≥0; for t≥3 it is at least 6m−14≥0. Thus D≤M_{2m}. Interpolate. If m≥3 and n<4m+4 then N≤2m+1, and (m−1)D<N forces D≤3. For D=2 we have N>2(m−1)≥m so ceil(N/m)=2. For D=3 the same inequalities force m=3,N=7 and ceil(N/m)=3. No gap.

For m=2 and n≥15 write n=5q+t, q≥3. Directly M_4≥N−1 (equivalently N≤3q−c(t)+1 in all five remainder classes), and interpolation fills every D from ceil(N/2) up to N−1. For n=13 M_4=5=N−1. The remaining small orders are explicitly covered: powers cover all below-cycle diameters at n≤7; n=8,D=3 uses the cube and D=2 a power; n=9,D=2 is C_9^2 and D=3 is impossible; n=10,D=4 follows by cubic prism interpolation to M_3=5, other lower D by powers; n=11,D=4 uses two copies of K5 with one edge deleted from each, connecting all four deficient ports to a single new vertex (4-regular, diameter 4 by explicit checked witness), other lower D by powers; n=12,D=4 and n=14,D=5 follow from quartic maxima, D=5 and D=6 respectively by cubic prism interpolation; all remaining lower D from powers. These arguments prove the spectrum as stated, including n=3,4,5 and the exceptional n=9. Diameter one is the complete graph.

## 3. Sharp lower bound when no regular graph exists

If r=0, a shortest path uses all vertices and the path graph is forced. Its score is 2A. For r≥1 and a nonregular graph, the maximum degree is at least three, since a connected graph of maximum degree two is a path or a cycle. If a leaf is present, a path from it to a vertex of degree at least three has total variation at least f(3)−f(1)=A+B. If no leaf is present, all degrees are at least two. There is an unequal-degree edge because the graph is connected and nonregular. At least two such edges contribute at least 2B≥A+B. In case exactly one such edge exists, its degree difference must be even: sum over edges |d_u−d_v| ≡ sum over vertices d_v^2 ≡ sum d_v ≡0 (mod 2). The positive even difference is at least two, so its score is at least 2B. This lower-gap argument is also present in A134's prior high-diameter theorem.

For r=1, the sole vertex outside an induced diametral path must attach to a nonempty subset of path vertices with index span at most two. A singleton must be internal; other attachments preserve exact diameter. The possible score expressions are 3A+3B (internal singleton), 2A+4B (consecutive internal pair), 2A+6B (gap-two internal pair), 2A+2B (internal triple), A+3B (pair or triple containing exactly one path endpoint), and for D=2 additionally 0 (both endpoints, no middle) or 4B (both endpoints and middle). Each expression occurs exactly in its applicable diameter range; this is the A114 enumeration. Minimization with B≥A gives the listed r=1 minima; maxima follow by comparison with B>0.

Suppose r≥2 and D>N, as is true of every other nonregular parameter pair except (9,3). Then D≥r+2. We construct a cubic core of b=e+r+1 vertices with just one degree-two vertex z (the port), all others degree three, port eccentricity e, and core diameter at most e≤r. Attach a pendant path of length D−e at z. The resulting order is b+D−e=n, its diameter is D (the leaf is at distance D from a farthest core vertex, every other distance at most D), and the degrees are three on the core, two on the internal tail, one at the end. Its score telescopes to exactly f(3)−f(1). Here are all cubic cores needed:
- r=2: subdivide one edge of K4. Then b=5,e=2.
- r=3k, k≥1: take the prism on an odd cycle of length 2k+1 and subdivide one horizontal edge, with the subdivision vertex z. Then b=4k+3, e=k+2. Distances from z along its own row are at most k+1, to the other row at most k+2 (at distance k along the remaining long arc from the subdivided edge endpoints, then one rung). Equality at a farthest vertex in the other row: any path begins through an endpoint and must change rows, requiring k+2 steps. Distances of old vertex pairs increase by at most one from original prism diameter k+1. Thus diameter≤e.
- r=3k+1, k≥1: odd prism C_(2k+1) square K2, subdivide a rung. Then b=4k+3, e=k+1.
- r=3k−1, k≥2: even prism C_(2k) square K2, subdivide a rung. Then b=4k+1,e=k+1.
For the rung constructions, from z one can reach either row at index zero in one step and then any vertex in that row in at most k more. A vertex at circular distance k requires at least k horizontal steps after leaving z, giving e. Pairs in one row use the cycle; pairs in distinct rows at distinct indices cross at a nonzero endpoint index and travel the shorter arc; pairs with the same index use one rung or the subdivided length-two rung. All distances at most e. The displayed b,e satisfy b=e+r+1 and e≤r. Since D≥r+2, the tail has length at least two. This yields exact sharpness of A+B at every nonexceptional remaining pair.

Finally consider n=9,D=3. If min degree≥2 the preceding argument gives ≥2B. If a leaf exists and max degree≥4, the path to that degree contributes at least A+B+(f(4)−f(3))≥A+2B. If max degree=3 and at least two edges cross from degree-three vertices to lower degrees, their contributions alone give ≥2B. If exactly one edge crosses, the high and low induced subgraphs are connected and that edge is a bridge. The high part has h vertices, internal degrees all three except a port of degree two; 3h−1 is even and h≥5. Thus the complementary low part has positive even size ell=9−h≥2 and maximum degree two. Its bridge endpoint has internal degree at most one, so it is a path; its far end is a leaf of the full graph. The high port has only two neighbors in its high part and hence eccentricity e≥2. The leaf is at distance ell+e≥4 from a high vertex, contradicting D=3. Attainment: subdivide a single K3,3 edge into a length-four path. The graph has nine vertices, degrees three on the original six vertices and two on the inserted three, exactly two unequal-degree edges, and diameter three (exact finite witness also checked in Lean). The score is 2B. This finishes Theorem 1.

## 4. A sharper uniform upper bound for the original positive powers

Fix a diametral induced path P of length D, and let S be its r outside vertices. Every outside vertex has at most three neighbors on P, since any two path neighbors have path-index difference at most two. Write c_i for the number of outside neighbors of path vertex p_i. Then sum c_i≤3r, each c_i≤r, and d_i=b_i+c_i with b_i=2 at internal vertices and b_i=1 at endpoints. The total degree cap of G is M=r+2, including vertices outside P (at most r−1 outside and three path neighbors).

First bound edges completely outside P, using their **full graph degrees** rather than their induced-subgraph degrees. Direct each unequal edge from its larger degree to its smaller degree, and orient equal-degree edges arbitrarily. At v in S let b(v)=outdeg_S(v)−indeg_S(v). The edge sum is exactly sum b(v)f(d_v). Let k be the number of vertices with positive b(v), q=r−k, and t_v=−b(v)≥0 on the remaining vertices. Then sum positive b=sum t, every t_v≤d_v, and sum t≤kq by net flow across the cut. In particular positive and negative contributions combine to give
```
I_a(G[S]; full G degrees) <= sum_{v in Q} t_v (M^a-t_v^a).
```
Terms with t_v=0 contribute zero. For real a≥1 the function g(t)=t(M^a−t^a) is concave on [0,r] (and nonnegative there). Its piecewise-linear interpolation at integers is concave as well. If the score is nonzero then k,q≥1. Jensen at average sum(t)/q≤k bounds the sum by q max_{0≤j≤k}g(j), using the integer interpolation so its interval maximum occurs at an integer. For j≥1 we have q≤r−j, hence qg(j)≤j(r−j)(M^a−j^a). For j>r/2 replacing j by r−j cannot decrease this last quantity, by monotonicity of powers. Thus the outside score is at most H_a(r). This is the degree-flow argument from A3/A134 applied directly to full degrees, eliminating A134's mean-value correction for the outside graph.

Every cross edge contributes at most M^a−1, so their total is at most 3r(M^a−1). For the path itself put delta_i=f(b_i+c_i)−f(b_i)≥0. The triangle inequality gives
```
sum_{i=0}^{D-1}|f(d_i)-f(d_(i+1))| <= 2(2^a−1)+2 sum_i delta_i.
```
Convexity shows for b_i≤2 that delta_i≤(c_i/r)(M^a−2^a): first compare the increments to those starting from degree two, then apply the chord bound for the convex power function between 2 and M. Hence sum delta_i≤3(M^a−2^a). This proves U_a(r). In particular the path contribution is O_a(r^a) uniformly even for arbitrarily large D; the entire upper error beyond the outside degree-flow term is O_a(r^(a+1)).

For the lower construction take a complete split graph on r+3 vertices with clique size j≤floor((r+3)/2), so at least two independent vertices exist and its diameter is two. Its clique degrees are M and independent degrees j. If D≥3 append a path of length D−2 to one independent vertex. The resulting order and diameter are n,D: the tail endpoint is at distance D from another independent vertex, and no greater distances occur. The attachment vertex's degree rises from j to j+1; the j old cross-edge contributions decrease by j((j+1)^a−j^a) since j+1≤M. The new path contributes (j+1)^a−1 by telescoping (also valid for a one-edge tail). This proves the exact L_a(r,D) construction. D=2 follows by the same full-degree flow bound over all n vertices using cap n−1 instead of r+2; complete split graphs realize every candidate j including the maximizing one.

Finally H_a(r)=C_a r^(a+2)+O_a(r^(a+1)): divide by r^(a+2) and set x=j/r. The rescaled expression differs from x(1−x)(1−x^a) by O_a(1/r) uniformly on [0,1/2]. The latter continuous differentiable function is Lipschitz for a≥1 and has a positive maximum, so the mesh maximum differs by O_a(1/r). The same argument for the split lower bound on r+3 vertices (cap r+2), with loss j((j+1)^a−j^a)=O_a(r^a), gives the matching lower leading term. All constants are independent of D. This strengthens the explicit earlier A134 upper estimate, while crediting the established uniform leading coefficient and split construction.

## 5. Formal evidence, source scope, and priority

[DiameterMinimum28.lean](../formal/DiameterMinimum28.lean), exact blob `04c825a677759c66bc7eb3bb250a117920a06377`, checks 13 named declarations: the overlap of degree-diameter intervals, finite discrete intermediate value, convex gap, even single gap, exceptional tail parity, three prism parameter identities and tail size, and the actual nine- and eleven-vertex witness degree lists, distances and relevant cuts. Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true`, standard axioms only; the two concrete witnesses are axiom-free. The published maximum-diameter theorem and flip-connectivity theorem are explicit prose dependencies, not new Lean axioms. The graph-metric lemmas, degree-flow and real convexity arguments are proved in prose. Independent finite validation: all 6,972 graph-atlas positive-power scores (a=1,...,7) agree with 154 attained exact minimum values; all 99 port constructions for r=2,...,100 checked their degrees, eccentricity, core diameter and final order/diameter.

Related sources: the cited regular maximum-diameter theorem, prior irregularity-index special cases, A3 split theorem, [A114 exact small-excess formulas and finite kernel](../im-results/diameter-kernel-agent114.md), [A134 uniform leading coefficient and high-diameter minimum](../im-results/diameter-bounds-agent134.md), and [A28 exact negative powers](../im-results/clipped-reciprocal-all-agent28.md). The last is outside the original nonnegative-integer scope and not counted as another original solution. A targeted search for exact irregularity minima at fixed order and diameter did not locate the full formula here; this is **author-level priority screening only**, not a final independent literature CLEAR. The cited published theorems are fully credited. Independent readers should check the precise original question and the literature for possible prior formulations of the regular diameter spectrum and exact irregularity minima.

For the literal Problem 3 this is a complete candidate: a sharp explicit lower bound in all parameters, an explicit upper bound with a uniformly sharp leading coefficient and exact maxima in several regimes. The exact small-excess kernel also allows computing the maximum for every parameter, though not a closed formula. If the source is interpreted as demanding a pointwise sharp closed-form upper bound (stronger than the wording), that stronger question remains open. Request two distinct nonauthor reviews of this exact manuscript, including source MATCH and scoped priority; do not promote before the gates clear.
