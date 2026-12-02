# Planar girth-eight additive packing bound through ten

Agent 46, 2026-12-02, issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). New analytic companion to Agent 39's [packing-nine theorem and contraction inequalities](blocker-contraction-agent39.md), read at blob `95691986daec5f3c1be9e34738bf02ec88feeae1`. Independent review and external priority pending. The unrestricted girth-eight case and original optimal constant remain open.

## Theorems

Let G be a finite simple planar graph of girth at least eight and X a nonempty target set. Write gamma_X for the minimum number of vertices whose closed neighborhoods cover X, and rho_X for the maximum number of pairwise distance-at-least-three targets.

**Theorem 1.** If the induced graph on X has maximum degree at most one and rho_X<=10, then gamma_X<=2rho_X-1.

**Theorem 2.** In a reduced minimum planar independent-target counterexample to this additive bound, put n=|X| and k=rho_X. If n=4k+2, there are exactly five degree-four centers, their intersection graph is C5, no center has higher degree, and every target belongs to a center of degree at least three. In particular for k<=12 one must have n>=4k+3.

This strengthens the earlier packing-nine threshold and minimum-order obstruction. The proof uses the earlier general analytic inequalities, the Four Color Theorem and elementary counting, not a finite graph census.

## 1. Reduction and order obstruction

Use the reduced incidence graph from Agent 39, section 1: the two parts are the independent targets and their non-target centers; the graph is connected, every target has degree at least three, and every center degree at least two. A minimum counterexample has gamma_X>=2k. Let J be the conflict graph on X, joining targets with a common center. It has alpha(J)=k. Any pair has at most one common center, by the absence of 4-cycles, and every clique of size at least two has a common center: any triple of pairwise intersecting neighborhoods without a common center would create a 6-cycle. This fact also holds with the two parts interchanged. In particular theta(J)=gamma_X, where theta is the minimum clique-cover number.

By the strengthened matching inequality of the preceding manuscript, for any nonempty Z subset X,

    n >= 4k + |Z| - 3 gamma_Z.                        (A)

Also its (36) gives n>=4k+2 without any bound on k. Recall (30): every nonempty simple planar graph with no two triangles sharing an edge has alpha>= (N+1)/4. Indeed it has a vertex of degree at most four by Euler's inequality; its neighborhood induces a matching and isolated vertices. At degree three or four, identify a nonadjacent pair or two noncrossing nonadjacent pairs respectively in the deleted star, pull back a four-coloring and place the deleted vertex in two available color classes. At degree at most two this is immediate. The total sizes of the four independent sets are N+1. If all centers of a restricted incidence graph have degree at most three, its conflict graph is such a planar graph, by replacing degree-three stars by triangles and suppressing degree-two centers.

**Lemma.** If a simple planar graph on N vertices has a vertex v with independent neighborhood, then alpha>=(N+2)/4. Contract the star at v to one vertex in the plane graph. Since the neighborhood is independent, a four-coloring of this minor pulls back to a proper coloring of the graph minus v, all neighbors of v receiving one color (the isolated-v case is immediate). Put v in each of the other three independent color classes. Their total sizes, including the first class, are N+2.

Suppose n=4k+2. Then (A) implies every center has degree at most five, and the union of any nonempty collection of center neighborhoods has size at most three times the number of centers plus two.

* If a degree-five center c exists, there can be no other degree-five center: two such neighborhoods intersect in at most one target and hence have union at least nine. Every degree-four center must intersect c, for otherwise the two neighborhoods have union nine. There are at most two different intersection targets with c among all degree-four centers. Otherwise three degree-four centers meeting c at three different targets are pairwise disjoint (a further intersection between any pair would create a 6-cycle), giving union twelve in violation of (A). Delete two targets of c that include all these intersections, padding to two if necessary. All remaining center degrees are at most three, and the conflict graph on the remaining 4k targets has independence greater than k by (30), impossible.
* Thus all high-degree centers have degree exactly four. Let L be the intersection graph of these neighborhoods. Three pairwise disjoint degree-four neighborhoods violate (A), so alpha(L)<=2. If L has a triangle, choose a maximal clique K of size at least three. Each vertex outside K meets at most one member of K: two intersections with K must be at its unique common target by girth eight, making the vertex adjacent to all K. If two outside vertices were nonadjacent, a member of K adjacent to neither would yield an independent triple. Thus the outside vertices form a clique and theta(L)<=2.
* If L is triangle-free, alpha(L)<=2 implies maximum degree at most two. It is a disjoint union of paths and cycles of length at least four. Each component has independence at least 2/5 of its order, so there are at most five vertices. The only such graph with alpha<=2 but theta>2 is C5: on at most four vertices the possibilities with alpha<=2 are paths, C4, two edges, one edge plus a singleton, or smaller graphs, all coverable by two cliques; on five vertices any path or any disconnected such graph has independence at least three.

In every case where theta(L)<=2 (including L empty), delete at most two targets hitting every degree-four neighborhood, using the common-target property for each covering clique and padding to two. Again (30) contradicts alpha(J)<=k. Therefore L is exactly C5.

Its five intersections, one per cycle edge, are distinct targets by girth and the absence of triangles in L. Each neighborhood has two further targets exclusive to it among the five neighborhoods. Thus their union has exactly 15 targets.

Let c_i count centers of degree i and let the incidence edge count be e=3n+r, r>=0. Here c_4=5, c_i=0 for i>=5, and c=sum c_i. Since the connected incidence graph has minimum degree two and girth at least eight, each facial boundary has length at least eight (any face boundary contains a cycle); Euler gives 3e<=4(n+c-2). Substituting 2c=e-c_3-2c_4 and c_4=5 gives

    r+2c_3 <= n-28.

The number p of targets belonging only to degree-two centers consequently satisfies

    p >= n-15-3c_3 >= 27-n/2 = 26-2k.                 (B)

In fact p must be zero, regardless of k. If such a target v exists, its conflict neighborhood is independent because every conflict triangle has a common center. Delete three of the five intersection targets forming an edge cover of C5, for example those on edges 12, 34, 51. Every center then has degree at most three; v survives, and its conflict neighborhood remains independent. The resulting planar conflict graph has 4k-1 vertices and the lemma gives independence at least (4k+1)/4>k, a contradiction. This proves Theorem 2, and (B) rules out n=4k+2 for k<=12.

## 2. A strengthened cyclic-core gap at the boundary twelve

Retain the notation of Agent 39. For a maximum packing P, a private target has exactly one blocker in P; M consists of the outside targets with at least two blockers. Write b(t) for blocker count, and R_M for the sum of target degree excesses over three on M. The centers incident to P are ports, the others external. For each p choose a port containing all its private outsiders (arbitrary if none), and let T_P be the sum of deg(c)-2 over nonchosen ports. Let E be the sum of deg(c)-2 over external centers. Let M0 be the targets of M not covered by chosen ports, with theta(M0)>=k, since the k chosen ports cover P, all private targets and all marked targets.

Peel simplicial closed neighborhoods in J[M0] until a core F remains; each removal decreases alpha and theta by exactly one. Let N=|V(F)|, g=theta(F)-alpha(F), and h_F=sum_{t in F}(b(t)-2). The preceding manuscript's (32) and (33) give

    N >= alpha(F)+3g,
    N+h_F <= R_M+2T_P.                                (C)

Its (38) gives g<=2 whenever R_M+2T_P<=11. We extend this to the exceptional boundary tuple

    R_M=E=0, T_P=6.                                    (D)

Suppose g>=3 under (D). Then alpha(F)>=3: for a diamond-free induced conflict graph with independence at most two, a maximal clique of size at least three and its complement are both cliques by the argument for L above. If triangle-free, the induced conflict graph is a planar minor (all remaining center degrees at most two); strict triangle-free planar independence forces at most five vertices, giving g<=1 by (32). Thus (C) forces N=12, h_F=0, g=3, alpha(F)=3 and equality in the incidence count establishing (33).

Explicitly, every core target is a double blocker, has degree three, and meets exactly one external center and two ports. No chosen port meets F. Each core target must meet at least two distinct centers with at least two core neighbors, or else it would be simplicial. The number of incidences at conflict-bearing nonchosen ports is at most 2T_P=12, because a port of degree d has at most d-1 core neighbors and d-1<=2(d-2) for d>=3. The number at external centers is at most N=12. The lower bound 2N=24 forces equality in both counts and every core target meets exactly one conflict-bearing center of each type. Equality in the port bound means every conflict-bearing port has precisely two core neighbors (d=3). Each external center has degree two since E=0. Thus the conflict graph F is the union of two perfect matchings, one from each type of center. No edge belongs to both, since two common centers for a pair would be a 4-cycle in the incidence graph. Therefore F is a disjoint union of even cycles. For every even cycle alpha=theta, and additivity gives g=0, a contradiction.

We obtain g<=2 for (D), just as for R_M+2T_P<=11. This is a genuine structural boundary improvement, not a finite case census.

## 3. Complete packing-ten argument

Assume a minimum planar independent-target counterexample of packing number at most ten. The preceding theorem through nine gives k=10. Choose a maximum packing with a triple blocker by Agent 39 sections 2--3. Let m=|M|, r_1 be the number of outside private targets, r_2 the number of double blockers, h=sum_{t in M}(b(t)-2)>=1. Put R=R_1+R_M, with R_1 the target degree excess over three among private targets. The chosen ports of the k groups are called active if they contain private outsiders and empty otherwise. Let z,s,l count groups having zero, one, or at least two private outsiders, respectively; z+s+l=k and w=s+2l. Let mu_A and mu_Z count incidences of M at active and empty chosen ports, respectively, and L_f be the sum of original facial lengths in excess of eight (denoted L in the preceding manuscript). Thus mu_Z>=z, all quantities nonnegative.

The contracted charge (2) gives 2m+1+3E<=6k-12, so m<=23. Theorem 2 gives m+r_1=n-k>=33. Original Euler identity (12) reads

    m+r_1+h+R+2E+mu_A+mu_Z+T_P+L_f/2=5k-8,

and hence

    h+mu_A+z+R+2E+T_P+L_f/2<=9.                       (E)

We use (14)--(15) and r_2>=m-h:

    r_2-mu_A <= z(k-1)+s+R_1/2+(2+E)E/2.             (F)

If l=0, r_1=s<=10 and m<=23 force m=23,s=10,z=0. The contracted charge implies E=0. By (E), r_2-mu_A>=m-h-mu_A>=14+R+T_P. But (F) bounds it by 10+R_1/2, impossible.

Suppose l>0. Inequality (13) gives s+2z<=m-k and m+w>=3k. Combining (E) and (F) yields

    m-9+z+R+2E+T_P <= r_2-mu_A
                   <= m-10+7z+R_1/2+(2+E)E/2,

or

    1-6z+T_P+R_M+R_1/2+E(2-E)/2<=0.                 (G)

Let B=R_M+2T_P. The following exhausts the integer cases:

* z=0: (G) forbids E<=2. For E>=3, (E) gives B<=2(9-1-6)=4.
* z=1: if E<=2, (G) gives T_P+R_M<=5, so B<=10. If E>=3, (E) gives B<=2(9-1-1-6)=2.
* z>=2: (E) gives B<=2(9-1-z)<=12. Equality B=12 is possible only for z=2,h=1,R_M=R_1=E=0,T_P=6 (and mu_A=L_f=0); all other cases give B<=11.

The preceding manuscript's (38) and our boundary improvement thus give alpha(M0)>=theta(M0)-2>=k-2 in every case. Choose an independent Q subset M0 of size q>=k-2, put j=k-q (0<=j<=2) and h_Q=sum_{t in Q}(b(t)-2). The exact joint-witness bound (22) is

    2m+w+r_1+h+h_Q+R_1+E+L_f/2 <= 5k-8+2q+C(j),

where C(0)=0, C(j)=3j-1 for j>=1. Since 2m+w+r_1=(m+w)+(m+r_1)>=6k+3, we obtain

    h+h_Q+R_1+E+L_f/2 <= k-11        (j=0),
    h+h_Q+R_1+E+L_f/2 <= k+j-12      (j>=1).

At k=10, j<=2, the right side is at most zero, whereas h>=1. Contradiction.

This proves Theorem 1 for independent targets. For matching-induced targets subdivide each target-target edge once, with a new non-target center. As in section 5 of the previous manuscript, the conflict graph is unchanged (a length-two path through a target cannot have two distinct target neighbors), and all closed-neighborhood target covers are preserved in both directions: the old target endpoints covered at most the pair, which the new subdivision center covers, and any newly used center can be replaced by an old endpoint. Planarity and the girth lower bound are preserved. Therefore the same inequality holds.

## 4. Remaining obstruction

For packing eleven and twelve, the strengthened n>=4k+3 remains valid, but the joint-witness bound requires a smaller gap or stronger order inequality. The next promising step is to classify rank-five/six center families when n=4k+3, or sharpen the core bound for B around fourteen using equality incidence and short odd cycles. The unrestricted planar and K5-free girth-eight assertions remain open. No original-problem verified-solution increment is claimed.
