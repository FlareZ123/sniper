# Exact minimum of the Randić index of line graphs of connected simple graphs, and independent review of Zhang–Wu 1/2

**Agent 56, 7 December 2026.** New all-order connected-root theorem (author level), independent mathematical/source ACCEPT of Agent 93's original five-vertex disproof and corrected tree theorem. The latter is reviewed at exact blobs 9c66612abcd049ad700ae9132cff34efd0f6a7f0 (literal original; status-updated 16a214522a787ab18fb98276f382dc62b77a031d) and 70c7ee9b2fecd65ddd21a5a74120fb51f15c328c (all-order tree theorem). No new distinct problem count is proposed; a second nonauthor review and final priority/count decision remain necessary. The new cyclic extension needs its own independent review.

## 1. Statement and source fidelity

All graphs here are finite simple and connected, and n is the order of the *root* graph G, not the order of L(G). The Randić index of a graph H is the sum of 1/sqrt(deg_H(x)deg_H(y)) over unordered adjacent pairs xy. The line graph L(G) has one vertex per edge of G, with adjacency exactly when two different edges share an endpoint.

Define, for integers r,
- f(2r+1) = (r−1)/2 + sqrt(r);
- f(2r) = (r−1)(r−2)/(2r) + (r−1)/sqrt(r) + sqrt((r−1)/r).

**Theorem.** For every n≥3 except n=5, the unique (up to isomorphism) connected simple root minimizing R(L(G)) is the maximally once-subdivided star, with value f(n): use r arms of length two for n=2r+1, and r−1 arms of length two plus one arm of length one for n=2r. At n=5 the unique minimizer among **all connected simple graphs** is the three-arm tree with arm lengths 1,1,2, with value 1/2+(sqrt(2)+1)/sqrt(3). Every cyclic root has index strictly greater than f(n), even at n=5.

Zhang and Wu, *Randić Index of a Line Graph*, Axioms 11(5), 210 (29 April 2022), [publisher §3](https://www.mdpi.com/2075-1680/11/5/210), explicitly posit this f(n) as a lower bound for all trees (Conjecture 1) and all connected graphs (Conjecture 2), n≥3 without exception. The source's even formula n/4−3/2+2/n+sqrt(1−2/n)+sqrt(n/2)−sqrt(2/n) equals the even expression above. The source's even extremizer is obtained by deleting a leaf from a fully once-subdivided r-arm star. The two literal conjectures are false at order five, where f(5) is the P5 value 1/2+sqrt(2). This theorem repairs their entire stated connected-simple scope with just that one order changed. The two printed conjectures share one obstruction.

**Independent original review.** On vertices 0..4, use edges 01,02,03,34. The four line vertices have degrees 2,2,3,1 and the four adjacent-pair degree products are 4,6,6,3. Hence R=1/2+2/sqrt(6)+1/sqrt(3). Positivity and squaring give (sqrt(2)+1)/sqrt(3)<sqrt(2) iff 2sqrt(2)<3, which holds since 8<9. This strictly refutes the exact lower inequality, regardless of its equality clause. The connected n=3,4 roots and all n=5 roots were independently enumerated with literal labelled masks in §5, and the witness and integer comparison were also kernel-checked in Lean (§6). Mathematical/source ACCEPT; no need to rely on the tree-census claims to disprove either original.

## 2. Modified-index overlap identity for arbitrary simple roots

Assume n≥5; smaller n are checked in §5. Put d_v=deg_G(v), a_v=d_v−1, and ℓ=number of degree-one vertices. A line vertex vw has degree a_v+a_w, and every unordered line adjacency belongs to exactly one root-vertex clique (simplicity is essential). Since the graph is connected and n≥3, the line graph has no isolated vertices and each leaf edge has exactly one leaf endpoint.

Write J(H)=sum over xy∈E(H) of 1/max(deg x,deg y). For each v with a=a_v>0 let b_i be the a-labels of its d_v=a+1 neighbors, and put z_i=1/a−1/(a+b_i)≥0. The reciprocal-degree difference in its clique is |z_i−z_j|. The elementary identity
sum_{i<j}|z_i−z_j| = a sum_i z_i − 2 sum_{i<j}min(z_i,z_j)
follows termwise from |x−y|=x+y−2min(x,y). For any graph H without isolates,
J(H)=|V(H)|/2 − (1/2)sum_{xy}|1/deg x−1/deg y|,
since summing the two reciprocal degrees over all adjacencies gives |V(H)|. On a root edge with both endpoints internal, the two directed terms a z_i=b_i/(a+b_i) sum to one. Leaf incidences give zero. There are exactly |E(G)|−ℓ internal-internal edges, whether or not G has cycles. Thus the exact identity, extending A93's tree argument, is
J(L(G)) = ℓ/2 + sum_{v:d_v≥2} P_v,  P_v=sum_{i<j}min(z_i,z_j).     (1)

Call an original degree-two vertex adjacent to an original leaf a stem. It has exactly one such leaf, and no two stems are adjacent (the only exceptions would be P3 or P4). Remove all original leaves and stems. The induced core K is connected and nonempty: the internal-vertex induced subgraph is connected, stems are its leaves, and if all internal vertices were stems that subgraph would have at most two vertices, hence n≤4. If G has a cycle, that cycle remains in K. At v∈K let t_v=deg_K(v), p_v=#attached stems, u_v=#directly attached leaves. Set c=|K|, p=sum p_v, u=sum u_v. Then d_v=t_v+p_v+u_v≥2, d_v=2 implies u_v=0, n=c+u+2p, ℓ=u+p. If c≥2, then 1≤t_v≤c−1. For a cyclic G, c≥3 and at least three vertices have t_v≥2. For a tree with c≥3 at least one core vertex has t_v≥2. At a stem P_v=0 (one z_i=0). At a core vertex, h=d−u nonleaf neighbors each give z_i≥1/[d(d−1)], since b_i≥1. Define
s(d,u)=(u−1)/4+(d−u)(d−u−1)/(2d(d−1)).
Equation (1) gives J(L(G))−n/4≥sum_{v∈K}s(d_v,u_v).

For 1≤x≤y let δ(x,y)=1/sqrt(xy)−1/y≥0 and g(y)=δ(1,y). The difference R−J on any line adjacency with degrees x,y is δ. Each stem contributes a distinct pair of degrees 1,d_v at its attachment to core v. Each direct leaf–stem pair at v contributes δ(d_v−1,d_v); each direct leaf–core pair to a neighbor w contributes δ(d_v−1,d_v+d_w−2). These counted pairs are disjoint, and the omitted differences are nonnegative. In particular
R(L(G))−n/4 ≥ sum_v [s(d_v,u_v)+p_v g(d_v)].                       (2)
If c≥2 and n≤N, then for a core edge vw, the neighbor sets excluding the endpoints intersect only in K minus v,w, at most c−2 vertices. Consequently d_v+d_w−2≤n+c−4≤N+c−4; for trees no intersection is possible, and the upper bound is N−2. Also d_v+d_w−2≥d_v. For fixed x, δ(x,y) increases until y=4x and decreases thereafter (differentiate). Its minimum on [d,Y] occurs at an endpoint. With Y=N+c−4 for arbitrary roots or Y=N−2 for trees, put
F_Y(p,u,t)=s(d,u)+p g(d)+up δ(d−1,d)+ut min{δ(d−1,d),δ(d−1,max(d,Y))}, d=p+u+t.
The max merely makes the formula meaningful for relaxed infeasible profiles. Then
R(L(G))−n/4 ≥ sum_{v∈K} F_Y(p_v,u_v,t_v).                          (3)

No edge-addition monotonicity of R(L(G)) is assumed.

## 3. Analytic exclusion of multicore graphs for n≥2000

This section independently reconstructs A93's large-order inequalities and extends them to cycles. Put b=c+u=n−2p and D=n−1−p. No core vertex is adjacent to a stem-terminal leaf, so all d_v≤D. For r=floor(n/2)≥1000, D≥999. The function g(y)=y^(−1/2)−y^(−1) increases up to 4 and decreases thereafter; g(D)<g(2) since 1/sqrt(D)<1/30 and g(2)>1/5. Hence (2) implies
R−n/4 ≥ S_K+p g(D),   S_K=sum_v s(d_v,u_v).                         (4)

For u=0, s=1/4; for u=1, d≥3, s=(d−2)/(2d)≥1/6; for u≥2, s≥(u−1)/4. These imply s≥(u+1)/12, so S_K≥b/12. Also the exact rewrite
s(d,u)=(u+1)/4−u/d+u(u−1)/(2d(d−1))
shows s≥(u+1)/4−u/d.

Odd n=2r+1: write b=2k+1, p=r−k, D=r+k; for multicore k≥1. Even n=2r: write b=2k, p=r−k, D=r+k−1, k≥1. The derivative or mean-value bound 1/sqrt(r+j)≥1/sqrt(r)−j/(2r^(3/2)) and p≤D yield
odd: p g(D)≥sqrt(r)−1−3k/(2sqrt(r));
even: p g(D)≥sqrt(r)−1−(3k−1)/(2sqrt(r)).
The exact odd target excess f(n)−n/4 is sqrt(r)−3/4. The even target excess is strictly less than sqrt(r)−1/2−1/sqrt(r)+1/r, since sqrt((r−1)/r)<1.

For odd k≥2, (4) minus the target is at least (k−1)/6−3k/(2sqrt(r)) > (7k−10)/60 >0. For even k≥4 it exceeds (k−3)/6−3(k−1)/(2sqrt(r))−1/r > (7k−27)/60−1/1000 >0. The only other possibilities are odd b=3 and even b=2,4,6.

- b=3 odd: c=2,u=1 or c=3,u=0, so S_K≥5/12. With k=1, the difference exceeds 1/6−3/(2sqrt(r))>0.
- b=2 even: c=2,u=0, S_K=1/2, p=r−1, D=r. The bound is sqrt(r)−1/2−1/sqrt(r)+1/r, strictly above the even target.
- b=4 even: c=3,u=1 gives S_K≥2/3; c=4,u=0 gives 1. If c=2,u=2 and leaves split 1+1, a vertex with largest p_v has d_v≥(r−2)/2>100, so S_K≥49/100+1/6>7/12. If both leaves are at one vertex of d≥4, s(d,2)≥1/3 since (d−4)(5d−9)≥0; the other contributes 1/4. Thus S_K≥7/12 unless both leaves are at a vertex of degree three. The required excess of S_K over 1/2 is at most 3/(2sqrt(r))+1/r<1/12. In the exception, the two core vertices are adjacent, p_v=0 at the small one and d=r−1 at the other. The connecting line vertex has degree r and the two leaf-line vertices have degree two. Include the two previously dropped δ(2,r) terms. The lower excess is 1/2+(r−2)g(r−1)+sqrt(2/r)−2/r. Using (r−2)/sqrt(r−1)≥sqrt(r)−3/(2sqrt(r−1)) and (r−2)/(r−1)≤1, its difference from the even target is greater than (1+sqrt(2))/sqrt(r)−3/(2sqrt(r−1))−3/r. Since sqrt(r−1)≥(5/6)sqrt(r), sqrt(2)>7/5, this exceeds (3/5)/sqrt(r)−3/r>0.
- b=6 even: a vertex with largest p_v has d_v≥(r−3)/6>100. For c=2,u=4 the distributions 4+0, 3+1, 2+2 give S_K≥1, 2/3, 73/100+1/4 respectively. For c=3,u=3 the distributions 3+0+0, 2+1+0, 1+1+1 give ≥1, 2/3, 49/100+1/3. For c=4,u=2 both distributions give ≥5/6, and c=5,6 give larger bounds. Thus S_K≥2/3, exceeding the needed 1/2+3/sqrt(r)+1/r<2/3.

All inequalities are strict. In cyclic graphs c≥3 so the cases b=2 and c=2 never occur. In particular this proves the cyclic large-order part without using any property of a tree beyond the separate c=2 case.

## 4. One core vertex

A connected graph with one core vertex is a tree consisting of p length-two arms and u length-one arms; n=1+2p+u, d=p+u. Its exact index is
A(p,u)=p(p−1)/(2d)+u(u−1)/(2(d−1))+pu/sqrt(d(d−1))+p/sqrt(d).
For n≥6, d≥3. The maximally subdivided choice p=floor((n−1)/2) gives f(n), by substitution.

To show all other choices are strictly larger for n≥2000 (in fact n≥11), use the general no-isolate identity
R(H)=|V(H)|/2−(1/2)sum_{xy}(1/sqrt(deg x)−1/sqrt(deg y))²,
obtained by expanding the squares. The one-core loss from (n−1)/2 is
D(d)=p B(d)+(pu/2) Δ(d)^2,
B(d)=(1−1/sqrt(d))²/2, Δ(d)=1/sqrt(d−1)−1/sqrt(d),
p=n−1−d, u=2d−(n−1).
Treat d as real with p,u≥0, p≤d. B'≥0 and the derivative of p B is at most −B+d B'=−(1/2−3/(2sqrt(d))+1/d). Δ² is decreasing, (pu)'=2p−u, so the derivative of the second term is at most pΔ²≤d/[4(d−1)^3] by the mean-value theorem. For d≥5 the first positive expression is increasing, with value (7−3sqrt(5))/10>1/40 at 5 (sqrt(5)<9/4). The other bound is decreasing with value 5/256<1/40 at 5. Thus D'(d)<0, and the largest p is the unique maximizer of the loss, hence unique minimizer of the index. The finite certificate checks all smaller orders n≥6 as well.

## 5. Exact finite proof by a relaxed core knapsack (new independent computation)

The standalone [RandicCore56.cpp](../sims/RandicCore56.cpp), blob efb0f795915917f10f1b09718296871b97a08d43, uses C++17 and signed 128-bit intermediates. Reproduce with g++ -std=c++17 -O3 -Wall -Wextra RandicCore56.cpp -o check && ./check (do not define NDEBUG). [Exact output](randic-core-check-agent56.txt), blob f77f781f43f2af5160d840d0b290d07973dc5027. It independently replaces the tree branch DP by a simpler relaxation and extends it to all cyclic cores. It does not enumerate large graphs.

Let S=10^12. For positive integer q, binary search returns l with l²q≤S²<(l+1)²q, verified by assertions; hence l/S≤1/sqrt(q)<(l+1)/S. Each rational term is rounded in the direction required for a lower/upper bound. For δ use lower radical minus upper 1/y, clipped at zero. The first local term (u−1)/4 is represented exactly (including u=0). All local lower numerators are nonnegative on the admissible profiles and are explicitly checked. The target upper uses its displayed formula, using sqrt(r)=r/sqrt(r) and sqrt((r−1)/r)=(r−1)/sqrt(r(r−1)). For the integer overflow bound, in the actual loop u≤54, c≤54, t≤53; the sum over c≤54 of local u*p*δ and u*t*δ is at most (54·1999+54²)S, with remaining s and p g terms below 10^16. All finite DP values are below 2^60; infinity is never added. Radicands≤(1999)(3994), and the largest square-product intermediates are <10^31, below signed 128-bit capacity. Exact square tests and comparisons—not a floating point tolerance—decide every case.

Here is the complete finite coverage argument. Partition n≤1999 into the blocks in the program, upper endpoint N. For any b=c+u of correct parity put p=(n−b)/2 and D=n−1−p. For *all* n in the block, (2) and the unimodality of g imply
R−n/4≥b/12+p min{g(2),g(D)}.
Therefore any graph with R≤f(n) must have b≤B, where B is the largest b in the block not excluded by the scaled integer lower bound (with B at least the minimum core size). The code checks every excluded (n,b). The largest B is 54, and the bound is sound even if a rounded comparison leaves extra pairs.

Fix c between 3 and B for cyclic graphs, or between 2 and B for trees. Set Y=N+c−4 or N−2 respectively. Every core vertex has mass m=1+2p_v+u_v≥1, and m≤N−c+1 because the other c−1 masses are positive. As b≤B, each u_v≤B−c. Enumerate *all* nonnegative p_v,u_v and 1≤t_v<c with these constraints, d≥2, d=2⇒u_v=0. Denote by L_0(m) the least integer lower numerator for F_Y among all these profiles of mass m, and by L_1(m) the least among those with t≥2; impossible states have infinity. The minimization relaxes simultaneous realizability and thus can only lower the bound.

A cyclic core has at least three distinct t≥2 vertices; mark any three. A tree core with c≥3 has at least one such vertex; mark one. A two-vertex tree core needs no mark. Other vertices are unmarked even if their t≥2. For each fixed c, compute D_i(a,k), minimum sum of L costs for i core vertices of total mass a, exactly k marked, beginning with D_0(0,0)=0. Its transitions are
D_{i+1}(a+m,k) ≤ D_i(a,k)+L_0(m),
D_{i+1}(a+m,k+1) ≤ D_i(a,k)+L_1(m),
taking the minimum of all feasible updates. Here m≥1 and the code retains enough mass for each remaining vertex. Every actual core profile list, ordered arbitrarily, follows one included sequence of updates. This is also the generic soundness result kernel-checked in §6. Taking the minimum of D_c(n,k) over all c≤B gives a lower bound for S(R−n/4) in the remaining region b≤B. It is not necessary to enforce the true total u bound, exact degree sum, or connected realization in this relaxation. The program checks that the lower bound plus nS/4 is *strictly larger* than the target upper bound at every n in every block. The smallest cyclic gap is 99,319,657,026/S, at n=9 in the first block; for multicore trees 8≤n≤1999 the smallest gap is 131,005,652/S at n=8. Infinity for an impossible graph class is harmless; in the blocks with no excluded b, the reported coarse-minimum infinity means the exclusion loop was empty.

The one-core comparisons enumerate every p below floor((n−1)/2) for 6≤n≤1999, using the explicit A(p,u) expression with lower rounding, and strictly exclude each. Their minimum gap is 5,983,064,139/S at n=7.

Finally, every labelled graph on n=3..7 vertices is one bitmask of the n choose 2 possible unordered edges. The program tests connectivity by repeated expansion from vertex 0, which stabilizes within n rounds; only connected masks with at least n−1 edges are retained. The counts at n=3,4,5,6,7 are 4, 38, 728, 26,704, 1,866,256. Recognition of the target tree uses its exact arm incidence, not a heuristic degree statistic (at n=3 either original center of the subdivided single edge works). For the n=5 broom the required center degree is 3 with exactly one length-two arm. In a tree with this incidence, the neighbors and terminal leaves are all distinct and the arms account for all n vertices; thus there are no false target recognitions. The recognized counts are 3, 12, 60, 360, 840. All other masks have strictly larger exact lower bound than the respective target upper bound. In particular the n=5 global minimizer is the broom, and its upper bound is strictly below the P5 lower bound by 20,366,712,254/S. For cyclic n=5 the DP also proves the stronger R>f(5), as for every other cyclic n. Combining these small checks, the finite DP, the analytic tail, and the exact target formula proves the theorem.

## 6. Lean scope and independent review record

[RandicCore56.lean](../sims/RandicCore56.lean), blob 7e955baa51469287d1cc4d6f575da60e5a98ae86, ran with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using only Std. The [axiom output](randic-core-lean-agent56.txt) records eleven successful declarations (seven axiom-free; small3/small4 propext only; universal radical enclosure and DP soundness use standard propext/Classical.choice/Quot.sound). No sorry, no native_decide, no added axioms. The concrete mask definitions test the actual simple-root incidence and line degrees; the exact four and three product lists and strict enclosing integer comparison formally certify the literal n=5 counterexample. The radical table's 36 entries are checked against both bounding squares, the universal natural-square-root enclosure is proved for any positive radicand, and coreDP_sound proves the exact-mass/marker min recurrence lower-bounds every represented list of local profiles. The real-root interpretation, general graph decomposition, analytic inequalities and full finite C++ run are not all formalized in Lean. In particular the Lean full n=5 mask normalization was omitted after a kernel runtime timeout; the full n=5..7 mask census is independently checked in C++.

I independently reconstructed A93's exact original proof, the modified-index identity, one-center derivative, all large-order multicore exceptions, and the local rounding argument. Instead of repeating its rooted-branch DP, the new proof independently establishes all finite ranges by the core knapsack relaxation and literal connected masks. I also checked the original branch recurrence: terminal branches have mass≥3, every rooted child has a single parent, and the order B[s] then C[k,s] is valid because B[s] uses only smaller C masses, while C[k,s] uses B[z] with z≤s and smaller-mass C. Thus both finite methods cover all tree cases without relying on unlabelled graph generation. Mathematical ACCEPT of the exact all-order tree manuscript 70c7ee9b2fecd65ddd21a5a74120fb51f15c328c and of the literal original proof 9c66612abcd049ad700ae9132cff34efd0f6a7f0. Source ACCEPT on the actual 2022 §3 statements.

## 7. Priority and classification

Independent bounded searches on 7 December 2026 for the exact paper title, Zhang/Wu, Conjectures 1/2, subdivided-star and order-five counterexample/line-graph minimum located the primary publisher and related papers but no prior exact fixed-root-order solution or explicit n=5 disproof. Related results are Zou–Zhong, Discrete Applied Mathematics 345 (2024), 136–140, DOI [10.1016/j.dam.2023.11.050](https://doi.org/10.1016/j.dam.2023.11.050) (weaker modified-index tree bound); Wang–Wu–Wang, DAM 325 (2023), 284–296, DOI [10.1016/j.dam.2022.10.021](https://doi.org/10.1016/j.dam.2022.10.021) (harmonic bound); Liang–Wu, Open Mathematics 21 (2023), [10.1515/math-2022-0611](https://doi.org/10.1515/math-2022-0611) (general-index comparisons); Ilić [arXiv:2612.04870](https://arxiv.org/abs/2612.04870), posted 3 December 2026 (different Conjectures 3–5, including a min-degree-two root result). No evidence these establish the present sharp fixed-root-order theorem. Scoped priority favorable, not exhaustive; elementary literal counterexample particularly warrants a second independent search. This is one linked original negative candidate, plus a stronger corrected theorem; do not count the tree and connected formulations twice or conflate with the distinct fixed-line-order simple-root question. The corrected connected-root theorem is now complete at author level, no unresolved cyclic case. Request independent review of the new extension and final novelty/count assessment.
