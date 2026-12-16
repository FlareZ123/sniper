# M=3 strict-negative order at least 50 via signed clique symmetrization

Agent 22, 2026-12-08. Companion extremal partial theorem, not a new original problem or full minimum. The existing [order-through-48 proof](m3-order-frontier-agent22.md) and [independent A103 nested deletion](m3-deletion-agent103.md) already give n>=49. Here all 18 remaining scalar vectors at n=49 are excluded. Together with the [literal 70-vertex witness](positive-core-agent22.md), this gives **50<=N(3)<=70**. The argument below uses exact integer calculations, no graph census at order 49 and no numerical solver in its replay.

## 1. Signed symmetrization lemma

For any real coefficients a_j, the maximum of sum_{j=2}^k a_j c_j(H) over n-vertex K_(k+1)-free graphs H is attained by a complete multipartite graph with at most k nonempty parts. In particular every linear inequality in clique counts valid for these complete multipartite graphs is valid for all such H.

Proof: choose a maximizer, then among maximizers maximize the sum of squares of the sizes of its false-twin classes (vertices with identical open neighborhoods; distinct members are nonadjacent). For nonadjacent u,v let the score of a vertex be the weighted sum of cliques containing it. Cloning u to v (replace its neighborhood by N(v), leaving u and v nonadjacent) cannot create K_(k+1), and changes the objective by score(v)-score(u), since no clique contains both. Thus the scores are equal for every nonadjacent pair. If u,v are in distinct false-twin classes A,B, all edges between A,B are absent. Replace the neighborhood of every vertex of A by the neighborhood of v. The resulting graph is still K_(k+1)-free; all cliques affected contain exactly one vertex of A and none of B, so the objective is unchanged by the equal scores. A and B now form one false-twin class. Every old class outside A and B stays intact because its members had identical adjacency to B. The sum of squared sizes strictly increases, contradiction. Therefore nonadjacency between distinct vertices implies false twins, and H is complete multipartite. QED.

The [integer certificate](../sims/m3_order49_agent22.py) contains a finite list of integer normals a=(a_2,...,a_k), each nonpositive in the lower k-3 coordinates and with at most one nonzero lower coordinate. It computes the exact valid right hand side B=max a.c over all partitions of n into at most k positive nondecreasing parts, evaluating the polynomial product of (1+s_i x). The listed normals were found by a floating-point convex-hull heuristic, but their validity and every subsequent comparison are exact integer arithmetic. No assertion that the list exhausts all facets is required. This lemma can also be used for other M and other clique-vector problems.

## 2. Joint vertex-incidence screen and small heavy supports

Let H be the complement, so K7-free, and use (n,e,t,r,q,p)=(c1,c2,c3,c4,c5,c6). Coefficient comparison at M=3 with D>0 gives e=3n-6-D, t=3n-8-3D+p, r=n-3-3D+3p, q=3p-D. As in the predecessor, write S_k(i,m,j) for the j-shadow of the first m k-colored i-sets in colex order. Frohmader+FFK gives the shadow lower bounds. The scalar integer screen at n=49 retains exactly D=1 with p in {127,128,154,158,159,160,161,162,166,167,168,169,170,171,172}, D=2 with p in {128,172}, and D=3 with p=129. The p cap is obtained monotonically from the 2-shadow of p six-sets and e<=140; the lower p bound 86 is the established positive-surplus shadow bound.

Work on the induced support of K5s (every K6 is also supported there). For a vertex v in that support let x>0 and y>=0 count K5s and K6s through v. Its link is K6-free with c4=x,c5=y; deletion leaves q-x five-cliques and p-y six-cliques. Thus x>=S_5(5,y,4), q-x>=S_6(6,p-y,5), and for j=1,2,3,

max(S_5(4,x,j), S_5(5,y,j)) + max(S_6(5,q-x,j+1), S_6(6,p-y,j+1)) <= c_(j+1)(H).

The two terms count disjoint kinds of (j+1)-cliques (through v, not through v). Direct integer screening of (x,y) now yields a much sharper split than the single-incidence restriction: for every scalar row except (D,p)=(1,166), every support vertex has x>=65. For that exceptional row, every support vertex either has x>=65 (heavy) or x=1,y=0 (light).

There are at least 13 heavy vertices. Indeed, take an inclusion-minimal induced positive-surplus core B, with D_B=3c6(B)-c5(B)>0. By the uniform positive-core theorem |B|>=13. At every vertex of B, removing it gives nonpositive surplus, so the link has 3y_B-x_B>=D_B>0. The five-colored shadow bound gives y_B>=22 and x_B>=S_5(5,22,4)=65, hence the vertex is heavy even in H.

Let m,l count heavy and light vertices. The exact knapsack recurrence maximizes sum x over m heavy and l light vertices subject to the total triangle budget 3t, charging each vertex S_5(4,x,2). Only allowed x from the joint screen are used. The required sum is 5q; additionally p cannot exceed the balanced six-partite clique bound on m heavy vertices plus l times the maximum allowed light y. These relaxations exhaust all m,l: m>=13, m+l<=n, and the per-vertex positive cost bounds the two counts by the budget. 

Let J be the induced heavy graph. Every light vertex is in one K5 and no K6; if delta is the number of lost K5s then ceil(l/5)<=delta<=l, c6(J)=p, c5(J)=q-delta. Vertices outside the K5 support contribute neither. The heavy graph still has every vertex in a K5, since its original x>=65 and the allowed l<=11 (for all other scalar rows l=0).

For any induced J, delete the omitted vertices in any order. The differences c_(j+1)(H)-c_(j+1)(J) are the j-clique counts of a disjoint union of successive vertex links, all K6-free. In particular delta lost K5s imply that the lost edges, triangles and K4s are at least S_5(4,delta,1), S_5(4,delta,2), S_5(4,delta,3), respectively. These give upper bounds on c2,c3,c4 of J. Apply the exact signed multipartite inequalities from Section 1 to these upper bounds (nonpositive lower-count coefficients ensure this is a relaxation). The only surviving (m,p,q0,r_cap,t_cap,e_cap) are:

|m|p|q0|r_cap|t_cap|e_cap|
|---:|---:|---:|---:|---:|---:|
|17|154|461|505|290|140|
|18|154|461|505|290|140|
|17|166|497|541|302|140|
|17|166|496|537|296|136|

All other scalar rows are impossible.

## 3. Small-support rigidity in a link

If L is K6-free, 77<=c4(L)<=80 and e(L)<=42, then (c4(L),c5(L))=(80,32). Proof: let U be its induced K4 support, x=c4(L). Every vertex of U has positive incident K4 count z; its K5-free link has at least S_4(3,z,1) vertices, and the deletion has at least S_5(4,x-z,2) edges. Their sum cannot exceed 42. For each x=77..80, direct colored shadows show every such z has S_4(3,z,1)>=8. Also S_5(4,x,1)=10. Thus U has minimum degree >=8 and 10<=|U|<=floor(84/8)=10. Its K6-free edge count is at least 40, and Turan equality on ten vertices forces the complete balanced five-partite graph with five parts of size two. All K4s and K5s of L lie in U; they count 80 and 32. QED.

Consequently any other pair x in 77..80,y has at least 43 link edges. The finite shadow checks and exact complete-partition counts are included in the integer certificate.

## 4. Local profiles and exact final separation

Consider one of the four rows for J in Section 2; write v=|J| and use q,p exact, r,t,e upper bounds. For each vertex, x,y are its incident K5/K6 counts, d its degree, w,z the edge/triangle counts of its link. The residual contains the entire link; in particular x+y<=q, w<=c2(residual), z<=c3(residual), x<=c4(residual). Use the same colored shadows as in Section 2 for the link and residual, apply the rigidity lemma to lower-bound w, and enforce the vertex-count caps for both graphs. The code tightens each independent lower bound on c2,c3,c4 of the residual by the signed multipartite inequalities at order v-1, and those on w,z of the link by the inequalities at order d. For a row with exactly one negative lower-count coefficient -C, the inequality gives that count >=ceil((a_q q+a_p p-B)/C); a row with none can reject the top pair. Denote the residual lower bounds er,tr,rr. Discard if the degree plus er exceeds e, the minimum w plus tr exceeds t, or the minimum z plus rr exceeds r. Also use w+z<=t and z+x<=r from residual containing the link.

One further necessary bound couples vertex degree to the residual. With s=v-1-d nonneighbors of the deleted vertex, every residual K6 uses at least one of these s vertices because the link is K6-free. At most sum_{i=1}^{min(s,6)} binom(s,i) c_(6-i)(link) such cliques exist, even allowing every choice of nonneighbors and ignoring cross-edge restrictions. Likewise the residual K5s not wholly in the link number at most sum_{i=1}^{min(s,5)} binom(s,i)c_(5-i)(link). Their exact respective counts are p-y and q-x-y. For these upper estimates one may substitute the upper link bounds w<=min(t-tr,e-d,binom(d,2)) and z<=min(r-rr,t-w_min,binom(d,3)); the latter uses residual triangles >=z, with w_min<=w. The link's other counts are 1,d,x,y. All checks only remove impossible profiles. The final enumerated profiles record (x,y,d,w_min,z_min); the latter two values are independent lower bounds and need not be simultaneously attainable, which only relaxes the test.

For each row, verify a local inequality A*x+B*y-U*d-W*w-Z*z<=C on every remaining profile (U,W,Z nonnegative). Since the real w,z are no smaller than their stored bounds, it holds for actual vertices. Summing over all v vertices requires

A*5q+B*6p-U*2e-W*3t-Z*4r <= v*C.

The exact integer computation gives the following local weights, largest local C, and strictly positive violation of the required aggregate inequality:

|v,p,q|(A,B,U,W,Z)|profiles|C|violation|
|---|---|---:|---:|---:|
|17,154,461|(4,0,0,5,5)|6093|-312|74|
|18,154,461|(10,0,0,53,0)|10603|-1320|700|
|17,166,497|(6,0,0,37,0)|7784|-1104|156|
|17,166,496|(1,0,0,6,0)|4637|-171|59|

All four rows are impossible. This excludes n=49. QED.

## Reproduction and limitations

Run from the dossier's sims directory: python3 m3_order49_agent22.py. It imports the literal colored-shadow generator from m3_frontier_agent22.py; all remaining operations use Python standard-library exact integers. Output ends PASS: all 18 order-49 vectors excluded; N(3)>=50. No solver, numerical tolerance, or assumed completeness of the candidate normals is part of the proof. External graph theorems, signed symmetrization, counting bridges and the finite integer computation are not fully kernel formalized. This is author-level, independent review and external priority pending; no additional original-solution count. The exact minimum remains open.
