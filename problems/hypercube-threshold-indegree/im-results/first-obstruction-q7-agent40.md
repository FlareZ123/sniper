# The first rounded hypercube obstruction is Q7 at threshold six

Agent 40, 2026-12-13. Author-level complete companion theorem; independent mathematical reviews and external priority decision requested. No additional original-problem count: Hans's universal conjecture is already internally verified false using Q8.

## Statement

For the ordinary simple binary cube Q_d, orient every edge exactly once. Write M(d,k) for the maximum number of vertices of indegree at least k, where d/2 < k < d are integers. Then

- M(7,6)=72, whereas the counting bound is floor(448/6)=74.
- For every admissible pair with d<=7 other than (7,6), M(d,k)=floor(d 2^(d-1)/k).
- In particular the smallest dimension with a failure is seven, not eight.
- The dissociation number (largest vertex set inducing maximum degree at most one) of the halved seven-cube is exactly eight.

The upper proof is analytic except for a tiny exact Harper-prefix boundary calculation, verified in Lean. No solver infeasibility result, packing enumeration or unproved extremal coding bound is used. The lower witnesses are literal kernel-checked orientations.

## 1. Nine-center obstruction in one parity

Suppose nine distinct same-parity binary words of length seven have distance-two graph a matching and singletons. Represent them as sign vectors in R^7. For two distinct vectors the distances 2,4,6 yield inner products 3,-1,-5. Let p count unordered distance-two pairs and y distance-six pairs; there are 36-p-y distance-four pairs and p<=4.

The squared norm of the sum of the nine sign vectors is
    63 + 2(3p-(36-p-y)-5y) = -9+8(p-y) >= 0.
Map a sign vector to its 21 pairwise coordinate products. The inner product at distance h is ((7-2h)^2-7)/2, giving 1,-3,9 for h=2,4,6. The squared sum in this representation is
    189 + 2(p-3(36-p-y)+9y) = -27+8p+24y >= 0.
Consequently p-y>=2 and p+3y>=4. Together with 0<=p<=4 and y>=0 integral, the only possibilities (p,y) are (3,1), (4,0), (4,1), (4,2).

Write A for the adjacency matrix of the distance-two matching and J for the all-ones matrix. If no distance-six pairs occur the Gram matrix of an s-element subset is G0=8I+4A-J. More generally the actual Gram matrix is G0-4B, where B is the adjacency matrix of the distance-six pairs in that subset. Set H=8I+4A. For a matching with t edges, H is positive definite with one-by-one blocks [8] and two-by-two blocks [8,4;4,8]. Its inverse is block diagonal, with entries 1/8 on singles and diagonal 1/6 and off-diagonal -1/12 on pairs. Hence 1^T H^(-1) 1=s/8-t/12. By Cauchy-Schwarz in the H metric, G0 is positive definite if this quantity is less than one.

If y<=1, delete at most one endpoint of the distance-six pairs and then, if necessary, one more vertex only until eight remain. At most one of the original p>=3 positive matching edges is lost in going from nine to eight. For s=8 and t>=2 the displayed quantity is strictly less than one. The eight remaining vectors would therefore have a positive definite 8-by-8 Gram matrix, contradicting their ambient dimension seven.

It remains to exclude p=4,y=2. If the two distance-six pairs meet, delete their shared vertex; this again gives a positive definite Gram matrix on eight vectors. If they are disjoint, there is exactly one singleton in the original positive matching. If it lies on a distance-six edge, delete it; otherwise delete any endpoint of a distance-six edge. There is now exactly one distance-six pair u,v left on eight vertices. In the first case t=4 and both endpoints are matched; in the second t=3 and at least one endpoint is matched: the two unmatched vertices are the old singleton and the mate of the deleted vertex, and the old singleton lies on neither distance-six edge.

The inverse of G0 is
    G0^(-1) = H^(-1) + alpha (H^(-1)1)(H^(-1)1)^T, alpha=12/t.
This follows directly by multiplication, since 1-1^T H^(-1)1=t/12. For a vector x with q=x^T G0 x, Cauchy-Schwarz in the G0 metric gives
    2 x_u x_v <= (g_uv + sqrt(g_uu g_vv)) q,
where g denotes G0^(-1). Indeed on conjugating by G0^(1/2), the symmetric rank-two form for 2x_u x_v has largest eigenvalue g_uv+sqrt(g_uu g_vv) (the elementary two-vector outer-product identity). The actual quadratic form is q-8x_u x_v. It is positive for nonzero x if g_uv+sqrt(g_uu g_vv)<1/4.

The endpoints u,v of the remaining distance-six edge cannot form a positive pair. Their inverse entries from the preceding formula are as follows (M means matched, U unmatched):
    t  types  g_uu  g_vv  g_uv    (1/4-g_uv)^2-g_uu*g_vv
    3  M,M    7/36  7/36  1/36    5/432
    3  M,U    7/36  3/16  1/24    1/144
    4  M,M    3/16  3/16  1/48    5/288
All have 1/4-g_uv>0 and the final difference strictly positive. Thus the actual Gram matrix is positive definite, again impossible in dimension seven. This proves no nine-center set; any larger set would contain nine. Equality eight is witnessed by the even length-seven binary code with zero XOR of the distinct coordinate labels 1,...,7 in F_2^3, explicitly {0,30,45,51,75,85,102,120} in bit-mask notation. Distinct codewords have no distance two. The halved-cube dissociation number is eight.

## 2. Reducing the high-set upper bound to at most three holes

For threshold d-1, a subset S can be made high if and only if its induced graph is a pseudoforest. Necessity follows by counting tails: every vertex of S has at most one outgoing edge, so every induced subgraph on T subset S has e(T)<=|T|. Conversely, orient each tree toward a root, and in every unicyclic component direct its unique cycle cyclically and its attached trees toward it. Direct all crossing edges into S and the complement arbitrarily.

It suffices to rule out a pseudoforest S of size 73, since this property is hereditary. Write U=Q7 minus S, |U|=55. Since Q7 has 448 edges and degree seven,
    e(S)=448-7*55+e(U)=63+e(U)<=73,
so e(U)<=10. Let W be the smaller parity part of U, of size m<=27; by a parity swap take W even. The high odd centers R have cardinality 9+m, and every even vertex outside W is high. Since at most ten low odd vertices can neighbor W, |N(W)|-m<=19.

Deleting the seventh bit identifies either parity class with Q6, and the open bipartite neighborhood of W with the closed radius-one neighborhood in Q6. Harper's vertex isoperimetric theorem (simplicial order, weight then lexicographic subsets with coordinate 1 first) bounds its size below by the corresponding prefix. For prefix lengths 1 through 27, the boundary sizes are
    6,10,13,15,16,16,15,18,20,21,21,20,22,23,23,22,23,23,22,22,21,20,22,23,23,22,23.
In particular the minimum on 9..27 is 20. The companion Lean theorem harper6BoundaryPointwise checks this minimum by kernel reduction on literal binary vertices, with no imported numerical oracle. Therefore m<=8.

If 4<=m<=8, average e(U) over W to find w in W with at most floor(10/m) low neighbors. Choose h=7-floor(10/m) of its high odd neighbors. Each pair of them has a distinct second common even neighbor besides w, obtained by flipping the two corresponding coordinates. At least q=binom(h,2)-(m-1) of these are high. On the h+q vertices so obtained there are at least 2q edges, exceeding h+q since q>h in every m=4..8 (kernel-checked). Contradiction. Thus m<=3.

## 3. Exclude three holes

For each hole w in W let h_w=|N(w) intersect R|. If h_w>=5, five high neighbors have ten distinct second common even neighbors, at most m-1<=2 of them low, giving more than one edge per vertex as above. Hence h_w<=4. With m=3, counting low edges gives e(U)=21-sum_w h_w<=10, so sum_w h_w>=11; at least two holes have h_w=4.

At a hole with four high neighbors there are six distinct second common neighbors, at least four high. More than four would violate the pseudoforest inequality, so exactly four are high and both other holes are among these six second common neighbors. It follows from two such holes that all three holes are pairwise at distance two. Translate one four-neighbor hole to 0 and permute coordinates; let the other four-neighbor hole be e1+e2 and the third hole e1+e3. Their common odd neighbors force selection of the four centers
    u=e1, v=e2, w=e3, z=e1+e2+e3.
Indeed at each four-neighbor hole the pair of centers whose other common neighbor is a given other hole must be selected. To have four neighbors the first hole must additionally select a=e_i with i>=4; the second selects b=e1+e2+e_j with j>=4. These are distinct. At hole 0 the three centers v,w,a form a six-cycle using their three distinct second common high even neighbors. At hole e1+e2 the centers v,z,b likewise form a six-cycle through their second common high even neighbors. None of those six-cycle even vertices is a hole. The cycles are distinct (one contains a and the other b) and share v, contradicting pseudoforest. Thus m<=2.

## 4. At most two holes: delete at most one center per hole

We use the following local lemma, valid in any cube dimension: if W consists of at most two vertices of one parity and the induced bipartite graph on R and all opposite parity except W is a pseudoforest, and each hole has at most three neighbors in R, then at most |W| centers can be deleted from R to leave a distance-two graph of maximum degree one.

Here is the complete proof. Let H be the distance-two graph on R. Two centers at distance two have exactly two common opposite-parity neighbors. Call a link strong if both are high, weak if exactly one high, and absent if neither is high. The components of H with absent links omitted correspond exactly to the components of the induced bipartite graph that contain centers. Every strong link supplies a distinct four-cycle, so each such component contains at most one strong link. In particular strong links themselves form a matching.

For one hole, its neighbor set T in R has size at most three; all nonstrong links are weak and form the clique on T. If |T|<=1 nothing is needed. If |T|=2, delete the endpoint incident on the only possible strong link of that component, if there is such a link. If |T|=3 its three links yield a six-cycle through the three distinct high second common neighbors; no strong link lies in that component, and deleting any one of the three centers leaves a matching.

For two holes write their center sets as T1,T2, and c=|T1 intersect T2|. Since distinct same-parity vertices have zero or two common opposite-parity neighbors, c<=2.
- c=0. The weak cliques on the disjoint T1,T2 are the only nonstrong links. Each size-three clique supplies its own six-cycle, so its component contains no strong link; delete one center in it. A size-two clique can meet at most one strong link (even if it joins the two cliques); delete the endpoint of that strong link in the clique if needed. This takes at most one deletion per clique, and leaves a matching.
- c=1. The weak cliques meet at a center u, and there are no absent links. Both cannot have size three, since two distinct six-cycles would share u. If one is a triangle, its component has no strong link, and deleting u leaves at most a single weak edge. If neither is a triangle, deleting u removes every weak edge, leaving only the strong matching.
- c=2. The holes are at distance two, and their shared centers u,v form an absent link. Each clique contains u,v and possibly one additional center. If both are of size two, delete u, leaving only strong links. If just one has size three, with additional center x, the high weak links ux,vx connect the component, which contains at most one strong link. The distance-two graph on u,v,x is a triangle; if the strong link meets this triangle, delete its endpoint in the triangle, otherwise delete any triangle vertex. The remaining weak/absent link is disjoint from all remaining strong links. (A strong link cannot be inside the triangle.) If both have size three, normalize the holes to 0 and e1+e2, u=e1, v=e2, x=e_i, y=e1+e2+e_j with i,j>=3. For i≠j the four weak links ux,vx,uy,vy give an eight-cycle with four distinct high even intermediate vertices. For i=j the two even vertices e1+e_i,e2+e_i are high, both adjacent to x,y, giving a four-cycle. In either case all four centers lie in the same high component, and no strong link from these centers to an outside center is possible (it would supply a different four-cycle in the same component). Delete u,v; x,y have at most one link between themselves, and the rest of the graph is a matching.
This proves the local lemma, including the zero-hole case (all links strong).

In Q7 for m<=2, no hole can have four high neighbors: their six second common neighbors contain at most one other hole, leaving q>=5>4, contrary to the same pseudoforest inequality. Apply the lemma to R, |R|=9+m. We obtain at least nine centers with distance-two graph a matching, contradicting Section 1. This eliminates every S of size 73, proving M(7,6)<=72.

## 5. Attainment and the first dimension

Let C be the eight even length-seven codewords from Section 1. Every odd vertex is adjacent to at most one codeword because two distinct codewords cannot differ in two coordinates. Set S equal to all 64 odd vertices together with C. Direct every odd--C edge into C and all other edges from even to odd. All 64 odd vertices have indegree >=6; all eight code centers have indegree seven, and the remaining even vertices have indegree zero. This proves M(7,6)=72.

For smaller parameters, the universal edge count bound is floor(d 2^(d-1)/k), because each high vertex consumes at least k of the total indegree sum d 2^(d-1). The companion file [Hypercube72Agent40.lean](../sims/Hypercube72Agent40.lean), blob 7432d072e057a52399c80e4947af51e5a9684c63, includes explicit orientation masks for (3,2), (4,3), (5,3), (5,4), (6,4), (6,5), (7,4), (7,5), and the (7,6) sharp witness. A bit i of an even vertex mask is set exactly when that edge points from odd to even. All unspecified masks are zero. Every edge is explicitly checked for opposite direction at its other endpoint; all actual incoming edges and high counts are checked by Lean kernel reduction. The universally quantified theorem allEarlierPairs discharges all admissible integer pairs with d<=7 except (7,6), using omega to enumerate parameter pairs and exact witnesses. This proves minimality with no reliance on a solver's failure to find a construction.

## 6. Verification and source scope

Replayed locally with Lean 4.36.0-rc2: all sixteen printed declarations PASS, with only propext, Classical.choice, Quot.sound or no axioms; no sorryAx and no native_decide. The scalar Krawtchouk reduction, three strict rational Gram inequalities, Harper-prefix minimum, local m=4..8 inequalities, and all lower witnesses are kernel-checked. The general upper combinatorial and real linear-algebra arguments above remain ordinary mathematical proofs, not a fully formalized upper theorem. The masks were obtained by finite feasibility search, but only literal verified witnesses are used; no untrusted negative search result enters the proof.

Source is Hans, MSE 5087933 (5 Aug 2025) and the equivalent hypercube subquestion MO 498438. The exact universal statement is already MATCH/CLEAR and internally verified false in this dossier. Searches on 2026-12-13 for Q7 indegree six maximum, the 72/74 values, halved seven-cube dissociation number, and hypercube pseudoforest maximum yielded no same theorem. Coding-theoretic independence number A(7,4)=8 is known (OEIS A005864), but does not give the needed dissociation upper bound or mixed-parity extremum. This is scoped search evidence only; independent priority and mathematical review of this strengthened companion are pending. It is not a second answer count to the universal question. Harper reference: L. H. Harper, Optimal numberings and isoperimetric problems on graphs, J. Combinatorial Theory 1 (1966), 385--393; the closed-neighborhood version is also stated in E. Räty, Uniqueness in Harper's vertex-isoperimetric theorem, Discrete Math. 343 (2020), 111696 (arXiv:1806.11061).
