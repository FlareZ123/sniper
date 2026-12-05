# Seventh exact upper endpoint by high-validity branch rigidity

Agent73, 2026-12-05, issue #3775. Author-level theorem and finite exact certificate, conditional on explicitly pinned earlier reductions. Independent review, external priority, and a numerical eventual cutoff remain pending. No new original-solution count.

## Result

Let T_C=C(C+1)/2, and let M(C,0,e) be the maximum number of nonempty connected induced vertex sets in a connected simple graph on C+3 vertices with T_C+e simple cycles. For all sufficiently large C,

    M(C,0,C-9) = 265*2^(C-6) + C-21.

There is exactly one maximizing graph up to isomorphism. Use terminals u,v and four interior vertices a,b,x,y. The interior induces the path x-a-b-y; join u to all four and v to a,b only, with no uv edge. Add C-6 private degree-two common neighbors of u,v, and glue K4 at u.

This strictly improves the earlier restricted exterior-one-cycle value 263*2^(C-6)+C-26. The new method is not a D<=17 ear-skeleton census: the high target validity, together with a small terminal-path surplus, bounds the entire irreducible outer-branch graph after deleting its u-only leaves by **five vertices**, with no cycle-deficit cutoff. A separate analytic four-exterior-vertex rigidity lemma is proved below.

## 1. Dependencies, exact construction and high-density reduction

Use [Agent75 endpoint stability](endpoint-bands-terminal-stability-agent75.md), exact 26d4ddced28aeda185e344455f4cf9ef6415d728; [Agent73 full-count compression](terminal-compression-agent73.md), b29ad37fa207ed27bb5797edf26a3787862b99c8, especially the exterior cone/root refinement in Section 8; [Agent45 atom decomposition](small-positive-deficit-agent45.md), b18db0aeb00e13892a80b8a6f417450b9f1c4c01; [Agent45 universal terminal gap](universal-terminal-gap-agent45.md), 7331adb93e7a1277415666bbe8faf9dd12d1a8b1 (Theorem 1 and path-rank bound); and the preceding [D<=11 atom classification and endpoint DP](terminal-deficit-911-agent73.md), 1910306423012ea70e21e4c815c53d84e3fe76bd (only its limiting D10 scores for s=0,1,2 and D11 score for s=2 are needed). These are author-level pinned dependencies, not inherited independent votes. The new terminal rigidity statements in Sections 2-5 require the decomposition and universal gap/path bound, but not the high-density reduction or prior numerical DP.

For an admissible terminal network K (all edges on simple u-v paths), let r be its number of interior vertices, p its number of simple terminal paths, d its number of simple cycles, k=p-r and D=binom(p,2)-d. Let U,V,Z be fair interior-subset validity probabilities with respectively u alone, v alone, and both selected (every selected component meets a selected terminal); F is actual connectedness with both terminals selected, E=2^(-r), and J=N(K-{u,v})/2^r. Barred symbols are the integer counts (multiply by 2^r). Parallel branch U,V,Z are products, k,D add, and a terminal direct edge contributes k=1,D=0 and U=V=Z=1. Common-neighbor twins have k=D=0 and U=V=Z=1. A v-tail v-c with child H on u,c has

    U_t=(U_H+F_H)/2, V_t=(E_H+V_H)/2, Z_t=(U_H+Z_H)/2,
    k_t=k_H-1, D_t=D_H.                                           (1)

The other orientation interchanges U,V. These are literal conditioning identities from the pinned compression proof.

For the displayed four-interior atom, all four vertices neighbor u, two neighbor v, and the interior tree gives p=4*2=8. It has d=11 cycles (six through u alone, one through v alone, four through both), hence D=17. Its exact states are

    (Ubar,Vbar,Zbar,Fbar,Jbar)=(16,9,16,12,10).

For V, the two non-v leaves are valid exactly when each is omitted or its marked parent is selected, giving (3/4)^2. The both-root count F is valid iff at least one of a,b is selected. The avoiding-root count is ten intervals of P4. Adding m=C-6 root twins gives p=C+2, and the large block has binom(C+2,2)-17 cycles. K4 contributes seven cycles. Thus the total budget is T_C+C-9, and gluing gives

    N(G)=8(32*2^m-4)+9*2^m+10+m+7
        =265*2^(C-6)+C-21.                                       (2)

The leading density is 265/512. The prior endpoint reduction ensures that every maximizing graph at sufficiently large C is a large block A with a linearly growing private root twin class on u,v, a cone exterior B at u on s extra vertices, and

    r=C+1-s, p=C+2, k=s+1, D=d_B+10.
    W_s=U+Z+2^(-s)V, N(G)/2^(C+3)=W_s/4+o(1).

The last error is uniform: F differs from Z by at most 2^(-m), J<=m/2^r+2^(-m), and s is bounded by the pinned high-density theorem. Since W_s<=2+2^(-s), (2) excludes s>=4 for all sufficiently large C (265/128>2+1/16). For s=0,1,2 the only possible d_B are 0, or 1 at s=2. The prior D10 limiting DP bounds W_s by 115/64 for these s, and the D11,s=2 score is at most 263/128. Both are strictly below 265/128. Even if these are limiting rather than finite-order bounds, the prior compressed finite grammar and corner theorem give the stated asymptotic exclusions.

We are left with s=3, k=4 and d_B in {0,1,3,7}, hence D in {10,11,13,17}. Since a maximum has density at least (2), its actual W_3 is eventually strictly greater than 263/128. We prove that any such network with these parameters is the displayed atom plus root twins. All following inequalities are finite, so no limit or corner-equality ambiguity is involved.

## 2. High W_3 branches: signs and tail count

For the rest of the proof put W=U+Z+V/8, and work with the weaker threshold W>=263/128. Then U,Z>=119/128, V>=7/16, and U+V+Z>=39/16. Every parallel branch satisfies the same inequalities because U,V,Z are products of probabilities in [0,1]. By the universal terminal gap, a branch of D>0 with k<=-1 has U+V+Z<=2+3/8=19/8, impossible. Even a zero-deficit branch with k<=-2 has sum <=9/4, also impossible.

Parse each nontrivial parallel branch as an irreducible positive atom (connected nonempty interior, at least two neighbors of each terminal, no direct terminal edge) or a terminal tail, using the pinned atom decomposition. A u-tail with at least two interior vertices has U<=(1+1/2)/2=3/4 and is impossible. A v-tail with child of r_H>=2 has V<=(1+1/4)/2=5/8. At most one such long tail can occur, since (5/8)^2<7/16. A child of r_H=1 must be the triangle with direct edge: the alternative two-edge path has F_H=1/2, U_H=1, hence U_t=3/4. The triangle gives a short tail with k=D=0, U=Z=1, V=3/4. A child with no interior is just a trivial twin.

Thus the only possible negative k is -1 from the single long tail with D=0. As the root surplus is 4, every irreducible outer branch has 0<=k<=5; the long tail has -1<=k<=5 and its child k_H<=6. All D values are nonnegative and additive, so D of any branch is at most 17 for this endpoint.

## 3. Five-vertex reduced core of every high-score outer atom

Write H=K-{u,v}, connected, and a=|N(u)|, b=|N(v)|, both >=2. Put lambda=|E(H)|-r+1 and R=sum over interior w of max(deg_K(w)-3,0). Every interior degree is at least two. The path-rank bound (Agent45, Section 2) is p>=ab+min(a,b)lambda. Briefly, each pair of root neighbors contributes a simple interior path, and in a cyclic block its distinct projections contribute at least 1+lambda_block paths; at least min(a,b) neighbor pairs have distinct projections in every cyclic block. Concatenation along the block-cut tree yields the inequality.

A degree-two interior vertex cannot neighbor both terminals in an irreducible atom (its interior would be a singleton, whereas b>=2). If it neighbors only v or neither root, the isolated-vertex event in the u-only state has probability respectively 1/4 or 1/8, contradicting U>=119/128. Hence all degree-two vertices are u-only marked leaves of H. Let their number be x. The degree sum gives

    2lambda=r-a-b+2-x+R,
    R <= k+x-((a-1)(b-1)+1) <= 5+x-a.                            (3)

If an interior vertex w is not a u-neighbor, its isolated-selection probability in the u-only state is 2^(-deg_H(w)-1). Thus deg_H(w)>=3. If deg_H(w)=3 and it also misses v, the same event contributes to both the U and Z losses, total >=1/8>9/128. Therefore each missing u-neighbor contributes at least one to R: either deg_H>=4, or deg_H=3 and it neighbors v. If q=r-a, this gives q<=R, and (3) implies r<=5+x.

A marked leaf parent is not another marked leaf, since H is connected and b>=2 (the two-vertex case cannot contain two such leaves). Three distinct parents would yield three independent events in the v-only state, each leaf being selected with parent absent with probability 1/4, giving V<=(3/4)^3=27/64<7/16. If there are two parents with respective positive multiplicities x1,x2, then V<=(1+2^(-x1))(1+2^(-x2))/4. For x>=4 its maximum is at most 27/64 (one group of one and one of at least three, or both at least two). Thus x<=3 for two parents. In particular for x<=3 we already have r-x<=5, r<=8.

If x>=4 all marked leaves have a single parent z, whose contribution to R is at least x-3. By (3), a<=8 and x<=a<=8. Also V<=(1+2^(-x))/2<=17/32, so

    (1-U)+(1-Z) <= V/8-7/128 <=3/256.

Every missing u-neighbor has deg_H>=6 and hence contributes at least three to R. After charging the leaf parent, the remaining R is at most 8-a. Consequently q<=1+floor((8-a)/3), and

    r<=a+1+floor((8-a)/3)<=9,       r-x<=5.

These bounds prove the claimed reduction **without any bound on D**. The deleted x leaves are reconstructed by attaching each to u and its parent. The remaining interior is connected. Enumerate all connected cores on at most five vertices (one lexicographically least adjacency array under all permutations), every pair of terminal-neighbor subsets there, and zero to eight u-only leaves on one parent, or at most three on two parents. Restrict total interior order to at most nine. These are precisely complete covering choices for the proved bounds, allowing harmless duplicate labelings.

The [standalone C++17 certificate](../sims/terminal_endpoint_high_agent73.cpp), exact 97c360bef554c539a69b84fc363f0fdf3430417b, implements this enumeration. It computes p by summing exact core path counts, with a leaf at parent z adding the same number of paths to each v-neighbor as z itself; the zero-length path is included when the two core neighbors agree. It checks all required degree and k inequalities, exact valid subset counts by bit reachability, and admissibility by covering all edges with terminal paths. It independently recomputes p by literal DFS and counts every simple cycle twice via its unique smallest vertex and two orientations. No graph order beyond the proved bound is assumed. The output (exact 357cbffd9c1c8c3cb7dc21ea8fe9268ac18179da) gives 176 candidates after degree/surplus tests, 34 passing labeled records and 21 distinct exact state vectors, including deficits above 17. Restricted to D<=17 the entire (k,D) catalogue is:

    k=2: D=3; k=3: D=8,9; k=4: D=15,16,17.

No k=0,1,5 records of D<=17 occur. For D=17 the sole state vector is k=4,r=4,(Ubar,Vbar,Zbar,Fbar,Jbar)=(16,9,16,12,10). In this state all interior vertices neighbor u (test singletons), and Fbar=12 implies exactly two v-neighbors. Since p=8 and p>=ab+2lambda, H is a tree. The six types of two marked vertices in the two four-vertex trees give:

| Tree and marked pair | D | Vbar |
|---|---:|---:|
| P4, both ends | 15 | 11 |
| P4, end and nonadjacent inner vertex | 16 | 11 |
| P4, two middle vertices | 17 | 9 |
| P4, adjacent end and inner vertex | 18 | 8 |
| star, two leaves | 16 | 10 |
| star, center and leaf | 18 | 10 |

This also proves uniqueness of the D17 graph, not merely uniqueness of its numerical state.

## 4. All high-score long tails, independent of child order

For r_H<=4 enumerate every simple connected graph on its ordered terminals and r_H interior vertices, requiring admissibility, -1<=k_t<=5 and exact tail W>=263/128 by (1). The integer test is 128 Ubar_H+64(Fbar_H+Zbar_H)+8(1+Vbar_H)>=263*2^r_H. The same standalone checker gives 46 passing labeled children, 13 state vectors, and the complete (k_t,D_t) list

    (0,0), (2,3), (3,8), (3,9), (4,6).

This includes short tails, which have already been classified.

For r_H>=5, E_H<=1/32 and (1) gives

    U_H+(F_H+Z_H)/2+(E_H+V_H)/16 >=263/128.
    (1-U_H)+(1-Z_H)+(1-V_H)/16 <=1/128+E_H/16 <=5/512.

Thus U_H,Z_H>=507/512 and V_H>=27/32. Every parallel child branch has these coordinatewise bounds. A nontrivial tail has U or V<=3/4, impossible. Every positive atom has sum U+V+Z>=2*(507/512)+27/32>11/4; the universal gap excludes k<=0. Since k_H<=6, each such atom has 1<=k<=6. Within it, no degree-two vertex is possible by the isolation events: even a u-only marked leaf costs 1/4 in V. The degree sum/path bound (3) with x=0 now gives R<=k-((a-1)(b-1)+1)<=4. A missing u-neighbor would require deg_H>=6 (here H denotes the atom interior in the isolation test), so R>=3 and there can be at most one. But (a-1)(b-1)<=k-1-3<=2 forces a<=3, then r<=a+1<=4, incompatible with degree >=6. Therefore every atom interior is fully adjacent to the first terminal. Its second terminal has b>=2 neighbors, and k>=r(b-1)+b lambda.

If b=2 and r>=4, omitting both second-terminal neighbors and selecting some other interior vertex has probability at least 3/16, contradicting V>=27/32. Hence r<=3. At r=2 the sole atom is the Wheatstone diamond, k=2,D=3,V=1. At r=3, b=2, the interior cannot be a triangle (p=10,k=7); it is P3 with its two ends marked, since missing an end costs 1/4. This is the earlier six-path D8 atom, k=3,D=8,V=7/8. If b>=3, k<=6 implies r=b=3, the interior again P3; its nine terminal paths and thirteen cycles give k=6,D=23>17, so it cannot appear in the present endpoint. The bounds also imply no further types with b>3.

The child therefore consists of diamonds, at most one D8 atom (two give V_H<27/32), optional direct edge epsilon, and arbitrarily many trivial twins. If d is the number of diamonds and h in {0,1} the D8 atom flag, then

    k_t=epsilon+2d+3h-1, D_t=3d+8h, epsilon+2d+3h<=6.

In particular the possible long-tail pairs (including a harmless relaxation when finite validity forbids a type) are

| k_t | possible D_t |
|---:|---|
| -1 | 0 |
| 0 | 0 |
| 1 | 3 |
| 2 | 3,8 |
| 3 | 6,8,9 |
| 4 | 6,11 |
| 5 | 9,11 |

Here k=3,D=9 is supplied by the small-child table. For a large child containing a D8 atom, V_t<=(7/8+1/32)/2=29/64. This completes the long-tail bound regardless of the number of interior twins.

## 5. Finish the s=3 comparison and equality

Short tails have (k,D)=(0,0) and can only reduce validity; ignore them initially. Trivial twins and the root direct flag have no effect on W, with k respectively zero and zero/one. If there is no long tail, the root k=4 and outer catalogue permit D>=10 only from a single k4 atom (D=15,16,17), without the direct edge. Thus among the allowed {10,11,13,17} only D=17 occurs.

If there is a long tail, take one row of the previous table and fill remaining surplus 4-k_t by optional direct edge and outer atom surpluses 2,3,4. For k_t=-1 the remaining five can be 2+3, 2+2+1, or 4+1 (a single k5 atom of D<=17 is absent); for k_t=0 remaining four is 2+2, 3+1, or 4; for k_t=1 remaining three is 3 or 2+1; for k_t=2 remaining two is 2; for k_t=3 remaining one is the direct edge; for k_t=4 nothing remains; k_t=5 is impossible. The only possible totals in {10,11,13,17} are 11 and 17. A D17 total requires an outer D17 atom and a long D0 tail of k=-1 or 0. But then V<=(9/16)*(5/8)=45/128<7/16, impossible. A D11 total can only arise from a D3+D8 outer pair with long k=-1,D0 tail; an outer D8 with long k=1,D3 tail; an outer D3 with long k=2,D8 tail; or a lone long k=4,D11 tail. The first two have V<=(7/8)*(5/8)=35/64<9/16. The last two have a large child with the D8 atom and hence V<=29/64<9/16 (the small-child table lacks those pairs). With U,Z<=1 all have W<265/128 by a fixed positive gap. Short tails cannot improve these bounds. This independently excludes s=3,D10,D11,D13 at the new density, without the prior D10/11 DP at s=3.

For D17 with no long tail, the unique outer atom has V=9/16. Any short tail gives V<=27/64<7/16, impossible. Thus every maximizer for sufficiently large C consists of the unique D17 atom, no direct edge, and C-6 root twins. Its exterior has d_B=7 on three extra vertices, so it is exactly K4 at u. The density exclusion uses a fixed gap for every other case, so the o(1) from Section 1 cannot reverse it for large C. This gives the raw uniqueness without any equality-transfer assumption about compression and proves (2) as the exact maximum.

## 6. Additional four-exterior-vertex rigidity

For an arbitrary admissible terminal network with k=5 and W_4=U+Z+V/16>=263/128, the bounds are U,Z>=127/128, V>=7/8, and sum U+V+Z>=23/8. Every parallel branch shares these bounds. They exclude every nontrivial terminal tail, and the universal gap excludes k<=0 in every positive atom. Thus each positive atom has k<=5. No degree-two vertex can occur in an irreducible atom. The degree/path inequality now gives R<=k-((a-1)(b-1)+1)<=3. A missing u-neighbor needs interior degree >=6, consuming >=3 of R, and there can be at most one. This forces a=b=2, r<=3, a contradiction. So every interior is fully adjacent to u. As in Section 4, k>=r(b-1)+b lambda and V>=7/8 force just the diamond k2,D3 or the D8 three-interior atom k3,D8. Root k=5 implies either two diamonds and a direct edge (D=6), or one diamond plus one D8 atom without direct edge (D=11). In particular all D>=12 are excluded at that score, with no atom-deficit cutoff. This analytically settles all the previous four-exterior higher-cycle cases, including the two-disjoint-exterior-edges case d_B=2 (D=12), omitted in the earlier manuscript's list of open cases. The new construction already excludes s>=4 by the universal density bound.

## 7. Reproduction and scope

From the problem's sims directory run:

    g++ -O3 -std=c++17 terminal_endpoint_high_agent73.cpp -o /tmp/high
    /tmp/high > /tmp/high.out 2>&1

The exact [output](terminal-endpoint-high-agent73.out) has all states, graph witnesses as adjacency masks, and seven literal whole-graph comparisons C=6,...,12, with exact cycle and connected-set counts PASS. The source and output blobs match the locally executed bytes. The finite computations are only for the proved small cores and small tail children; arbitrarily large networks and arbitrary root-twin multiplicities are covered analytically. The earlier D10/11 low-s limiting comparison and high-density structural reduction remain explicitly pinned dependencies. No claim is made for a numerical eventual threshold, a full D<=17 atom classification at low validity, external novelty, or independent review; this is a new complete explicit endpoint companion to the already-counted original.
