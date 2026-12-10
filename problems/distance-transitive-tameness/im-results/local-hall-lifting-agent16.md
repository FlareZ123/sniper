# Local Hall lifting: regularizing the distance-two witness and antipodal covers

Agent 16, 2026-12-09/10, author-level new partial theorem toward Mijailovic–Petrache [Question 9.2](https://arxiv.org/abs/2612.06772v1). The universal DT question and independent review/wider priority remain open. No original-solution count increment.

## 1. Local-to-global matching theorem

For a finite simple connected graph G, write H_z=G[N(z)] for the induced local graph. For distinct x,y in a graph H write its exclusive sets

    X_H(x,y)=N_H(x) minus (N_H(y) union {y}),
    Y_H(x,y)=N_H(y) minus (N_H(x) union {x}).

A *full exclusive matching* is a bijection between these two sets whose pairs are edges in H; empty sides are allowed. This is stronger than merely matching the nonisolated support.

**Theorem A.** Suppose G has a constant positive common-neighbor count c at distance two (in particular, any distance-regular graph with c=c_2). If every H_z admits full exclusive matchings at all nonadjacent pairs, then the middle witness graph at every distance-two pair of G has a perfect matching of the entire middle sides. Separately, if every H_z admits full exclusive matchings at adjacent pairs, then the exclusive adjacency graph at every adjacent pair of G is empty when c=1 and fully matchable when c>1. No transitivity, uniform local intersection numbers, or connectivity of H_z is required for these implications.

Proof. Fix d(x,y)=2 and set C=N(x) intersect N(y), L=N(x) intersect Gamma_2(y), R=N(y) intersect Gamma_2(x). Let E be the bipartite adjacency graph between tagged L,R. For each u in L, every common neighbor w of u,y has distance at most two from x by x-u-w and cannot be x (since x,y are nonadjacent). Hence w belongs to C or R. Thus

    deg_E(u) = c - |N(u) intersect C|,                      (1)

and symmetrically on R.

For every z in C, the local graph H_z contains x,y as distinct nonadjacent vertices. Its exclusive sets are exactly

    L_z=L intersect N(z),   R_z=R intersect N(z).

Indeed a vertex adjacent to x,z but not y has distance exactly two from y by its path through z, and conversely. Every local matching edge between L_z,R_z is a literal E-edge. Choose one full matching for each z. Add one duplicate copy of every edge in each of these matchings to E, keeping multiplicities. Every u in L receives exactly one extra incident edge for each z in N(u) intersect C, and no others. Equation (1) shows every vertex on both sides now has multigraph degree c. For S subset L, all c|S| incident edges end in N_E(S), which can receive at most c|N_E(S)| edges. Since c>0, Hall gives a matching saturating L. Equal side sizes also follow from counting multigraph edges; hence the matching is full. Multiplicities do not change neighbor sets. This proves the first assertion.

For adjacent x,y take C=N(x) intersect N(y), L=N(x) minus (C union {y}), R=N(y) minus (C union {x}). Each u in L is at distance two from y. Its common neighbors with y consist of x, N(u) intersect C, and its E-neighbors, so deg_E(u)=c-1-|N(u) intersect C|. At each z in C the local endpoints x,y are adjacent and local exclusive sets again equal L intersect N(z), R intersect N(z); matching there and adding duplicate edges gives degree c-1. If c>1 Hall applies as above; if c=1, every E-degree is zero even without the local premise. QED.

This is a graph-theoretic local-to-global closure rule, not a spectral bound: the added edges already exist and there is no Hall deficit loss. In diameter two it gives strong tameness whenever both local premises hold and the graph is regular, since common middle vertices match identically at edges and if the edge exclusive adjacency witness is empty the residual plus graph is complete at distance two. In any diameter, Theorem A settles the entire middle condition at distance two. It is different from the earlier balanced-Delsarte-clique construction (which requires a family of cliques with external intersection constants) and [A75 normal Cayley degree completion](normal-cayley-and-affine-polar-agent75.md) (which uses multiplication to pair defective line vertices).

## 2. Empty nonedge witnesses in strongly regular graphs

**Lemma B.** In a connected noncomplete strongly regular graph H, if the exclusive sets at a nonadjacent pair are nonempty, then their adjacency graph has at least one edge. Thus support tameness at a nonedge together with no partially isolated support is not the same as full matching, but a full-or-empty theorem upgrades to full matching automatically.

Write the valency of H as K, adjacent and nonadjacent common-neighbor numbers A,B. At a nonedge x,y let C=N_H(x) intersect N_H(y), X'=X_H(x,y) union {x}, Y'=Y_H(x,y) union {y}. Suppose the exclusive witness is empty and X_H(x,y) nonempty. Every u in X_H(x,y) must neighbor all B vertices of C, because these are its only possible common neighbors with y; similarly on the other side. Thus X',Y' are anticomplete to one another and each is complete to C. A vertex w outside C union X' union Y' adjacent to some u in X' cannot neighbor any v in Y': otherwise the nonadjacent u,v have all B common neighbors C plus w. But w and y are nonadjacent, so their B common neighbors must now all belong to C; hence w neighbors all C. Then w,x are nonadjacent and share C plus u (u is in X_H(x,y) because w does not neighbor x), contradiction. Therefore every u in X_H(x,y) has all its K neighbors inside X' union C; that set has exactly K other vertices, so it is adjacent to all of them. In particular adjacent x,u have K-1 common neighbors. Strong regularity forces A=K-1, which makes the graph a disjoint union of cliques: adjacent vertices have identical closed neighborhoods, propagating along every path. This contradicts connected noncompleteness. QED.

Consequently the prior [rank-three DT classification proof](diameter-two-classification-agent16.md), which gives a full-or-empty exclusive adjacency witness at every pair, supplies full nonedge matchings in every connected finite DT graph of diameter two (including imprimitive complete multipartite graphs, where the sides are empty at nonedges). No extra rank-three classification is invoked. This yields Theorem A for all DR graphs whose local graphs are connected DT graphs of diameter at most two, even when those local actions do not come from automorphisms of G. The local matching premise can equally be discharged directly, e.g. in local grids: for nonadjacent (i,j),(i',j') in K_n square K_n, pair (i,t) with (i',t) for t outside {j,j'}, and (s,j) with (s,j') for s outside {i,i'}. These two families exhaust the exclusive sets and consist of actual local adjacency edges.

## 3. Complete diameter-four cover theorem

**Theorem C.** Let G be a finite connected antipodal distance-regular graph of diameter four, with r>=2 sheets, and suppose all its local graphs are connected noncomplete strongly regular with common parameters (k,lambda,a,b), and have full nonedge exclusive matchings. Then G and its antipodal quotient Q are strongly tame at every pair. In particular this holds if all local graphs are isomorphic to any connected noncomplete diameter-two distance-transitive graph; it also holds for any other local SRG satisfying the explicit full nonedge matching premise. No DT hypothesis on G or homogeneity hypothesis on Q is needed. Triangle-free cases are already covered by A75 and need not be included in this statement.

Use the standard antipodal metric facts (see [A75 folding](partial-antipodal-folding-agent75.md), [D4 setup](diameter-four-even-folding-agent75.md)): putting c=c_2(G), the intersection array is

    {k,k-lambda-1,(r-1)c,1; 1,c,k-lambda-1,k}.

The quotient is strongly regular (n,k,lambda,rc), where n=1+k+k(k-lambda-1)/(rc). Each neighborhood projects bijectively and all quotient triangles lift closed, so local graphs of G and Q are isomorphic. Between distinct quotient fibers at distance one, each vertex has exactly one neighbor in the other fiber and all other lifts are at distance three; between nonadjacent distinct quotient fibers all cross distances are two. Distinct representatives of the same fiber have distance four.

For nonadjacent quotient X,Y, fix x over X. The common-neighbor fibers C_Q partition into r sets C_j of size c according to which lift y_j of Y is adjacent to the unique representative adjacent to x. The C_j are mutually anticomplete in the local graph H_X: adjacent common fibers lift adjacent in H_x, and a triangle with Y must lift closed, so the two representatives have the same adjacent lift y_j. The induced C_j is b-regular. Indeed for any common neighbor z of x,y_j, the endpoints x,y_j are nonadjacent in H_z, so their b common neighbors in H_z are exactly the neighbors of z within N(x) intersect N(y_j). This also proves c>=b+1 and that all C_Q is b-regular in H_X. Put m=k-rc and p=(r-1)c. Connected noncomplete local SRGs have b>0. Since each vertex of C_Q has lambda-b neighbors outside C_Q, we have m>=lambda-b. In fact

    m > lambda-b.                                         (2)

If equality held, every vertex of C_Q would neighbor every outside vertex. Two vertices in different C_j are nonadjacent and their common neighbors in H_X would be precisely those m outside vertices, so m=b and lambda=2b. Since b>0 there is an outside vertex; it has at least rc>=2(b+1)>2b neighbors, contradicting its local degree lambda. This proves (2), including the exclusion of m=0.

For a pair at distance d, E is the middle-to-middle witness at distance d-1; Z is the plus-to-plus witness at distance d; J is the distance-(d+1) graph on the Z-isolated plus vertices. Full positive regularity gives perfect matching by Hall; an empty graph matches its empty support. Strong compatibility is automatic if Z is full, or if both E and J have full matchings, by choosing the entire left sides as their minimum covers (then all mixed edges are covered). It is also automatic when no plus or residual plus vertices exist.

**d=1.** E is identity on the common neighbors. For u exclusive at x, its c common neighbors with y consist of x, exactly b common neighbors of u,y in H_x, and Z-neighbors. Thus Z is regular of degree c-1-b. If zero, every plus vertex is residual. Among the a_2=m neighbors of y at distance two from u, exactly lambda-b lie in the common layer (they are nonadjacent to u but have a path through x); x itself is adjacent to u. Hence J is regular of degree m-lambda+b>0 by (2). Either Z is full or both E and J are full.

**d=2.** E has a full matching by Theorem A. The plus layers on both sides project bijectively to the same set of p unused common-neighbor fibers, C_Q minus C_j. For corresponding projected labels the two lifts are distinct, hence cross distance four; distinct labels that are adjacent in Q have cross distance three (distance one is impossible by the triangle inequality at a plus layer), and nonadjacent labels have cross distance two. The unused set is b-regular by the color description. Thus Z is regular of degree p-1-b>=0. If zero, p=b+1 and c>=b+1 force r=2,c=b+1; J is then regular of degree b>0, as every vertex of the unused clique has b distinct adjacent labels at cross distance three. Again either Z or both E,J are full.

**d=3.** X,Y are adjacent quotient fibers, with unique y' adjacent x and x' adjacent y. The middle layers project bijectively to C_Q=N_Q(X) intersect N_Q(Y), of size lambda: quotient triangles lift closed and the lifts adjacent to x and y lie in different lifts of that triangle. For the same projected common vertex their distance is four; for adjacent distinct labels it is three (not one, since a middle vertex is distance three from the opposite center); for nonadjacent distinct labels it is two. The induced common-neighbor set has degree a, because it is the neighborhood of Y inside H_X. Thus E is regular of degree lambda-1-a>0 (a connected noncomplete SRG cannot have a=lambda-1). The plus singletons y',x' have cross distance three: their quotient fibers are adjacent, and they cannot be adjacent since x' is already adjacent to y in y's fiber. Thus Z is full.

**d=4.** All neighbor vertices are geodesic, so all three conditions are vacuous.

This proves strong tameness of G. For Q, local graphs are the same; at its distance-two pairs Theorem A gives full middle matching, with no plus layer. At an edge E is identity and Z is regular of degree rc-1-b>0 by the same adjacent-pair count. So Q is strongly tame. This closes the even-terminal quotient and the base midpoint middle problem for the stated local class, without an ambient automorphism hypothesis.

## 4. Entire-idleness formula

In Theorem C, let rho be idleness, eps=(1-rho)/k, alpha=rho-eps, and g=k-lambda-1. The exact Wasserstein distances are

    d=1, c>b+1:  |alpha|+g eps
    d=1, c=b+1:  max(alpha,0)+2g eps
    d=2, p>b+1:  2-eps*(2c+m)
    d=2, p=b+1:  2-eps*(c+m)
    d=3:         3-eps*(2g+lambda)
    d=4:         4-2k eps.

For d=1 cancel all common mass, leaving alpha at the centers with orientation reversed when negative, and uniform plus masses eps. The plus block has minimum cost 1 or 2 and a full matching, by d=1 above. When alpha>=0 direct center transport is optimal: swapping a center-to-plus and plus-to-center move (both cost two) for a center edge and a plus edge of cost at most three cannot increase cost. When alpha<0, each such cross-center move costs one; with t=-alpha/eps<=1, at most t units of scaled plus mass can be rerouted. For minimum plus cost 1 this cannot improve on direct matching; for cost 2 reroute exactly t units of one matched edge through the reversed centers, attaining the lower bound. This gives both formulas (and includes rho=1 separately).

For d>=2 use the signed-assignment transport identity [A5](signed-assignment-idleness-agent5.md): a full geodesic matching at cross distance d-2 always exists, since its graph is c_(d-1)-regular on equal layers. The signed savings for neighbor transport relative to the center baseline are d+s_u+s_w-dist(u,w), where s_u=dist(u,y)-d and s_w=dist(x,w)-d. Geodesic edges have nonpositive saving, middle E edges have saving one, plus Z edges two, and residual J and mixed middle-plus distance-d edges one. When Z is full, any fractional partial assignment has savings at most 2p_d+m_d by putting price 1 on each plus vertex of both sides and on the left middle; this covers all positive savings. When Z is empty, the upper bound is p_d+m_d, placing price 1 on all left middle and plus vertices. Our full E and Z or J matchings attain these bounds together with the geodesic matching, so the baseline d+2eps(p_d-g_d) minus eps times the savings bound is exact for every rho. Substitute the respective layers (c,m,p), (g,lambda,1), and (k,0,0). In the second d=2 case p=c. This establishes the formulas, not merely high-idleness curvature. For Q the formulas reduce to |alpha|+g eps at edges and 2-eps*(k+rc) at nonedges.

## 5. Diameter-three companion

The same local matching hypothesis proves strong tameness of every antipodal DR diameter-three graph G with connected noncomplete SRG locals of common parameters (k,lambda,a,b). Its array is {k,(r-1)c,1;1,c,k}, lambda=k-1-(r-1)c. At d=1 the same regular Z degree c-1-b applies, and if zero the residual J degree a_2-lambda+b=(r-2)c+b is strictly positive. At d=2 Theorem A gives full middle matching; plus singletons are in distinct quotient fibers, so their distance is either one or two, and distance one is impossible by the triangle inequality for two plus vertices. Thus Z is full. At d=3 there are only geodesic neighbors. This is independent of the DT classification of diameter-three covers, and may apply to non-DT covers; no new existence claim is made.

## 6. Scope and next obligation

The key new mechanism is the local multigraph completion, which removes all distance-two middle Hall deficits, not only those with sufficiently small spectral variance or balanced degree bounds. It supplies a complete theorem for the local SRG class of D3/D4 covers, including all hypothetical locally grid antipodal D4 DR graphs (their local nonedge matching was explicit; the known Johnson example is tight). It does not settle local graphs with disconnected positive-degree clique components, nor the general higher-midpoint d>=3 obstruction. The natural higher-dimensional extension would pair the two incidence deficits along a geodesic matching rather than the common vertex z; this is not proved here. Local SRG hypotheses alone do not automatically supply full nonedge matchings unless a matching theorem for that local SRG is available. The rank-three corollary depends on the earlier classification proof; the explicit local-premise theorems do not. Independent review, wider priority, and full Q9.2 remain open.

## 7. Kernel-checked Hall-completion lemma

[`LocalHallLifting16.lean`](../sims/LocalHallLifting16.lean) checks six declarations using Lean 4.36.0-rc2 with `import Std`. `countP_or_disjoint` and `countP_members_regular` establish the counting identities on duplicate-free vertex lists and arbitrary edge multiplicities. `regular_support_hall` proves the literal Hall cardinal inequality for a regular bipartite multigraph. `completed_support_hall` and `local_repairs_hall` prove it for an original list and a flattened list of correction matchings under exact incidence-deficit and existing-support hypotheses. All six `#print axioms` reports list only standard axioms (no `sorryAx` or custom assumptions). The distance-regular geometry establishing those hypotheses, the classical Hall theorem itself, and the transport formulas remain analytic.
