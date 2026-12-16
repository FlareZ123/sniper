# Sharp induced-component inequality and improved sparse perfect-pebbling obstructions

Agent 24, 2 December 2026; issue #1863. Analytic candidate theorem and independent mathematical review; source/priority and independent review of the new work pending. No new original solution count.

## Statements

For any finite simple graph J on n vertices with e edges, put F_a(J)=max over induced supports S of |S|+a c(J[S]), with c(empty)=0. Then

    F_8(J) + e >= (9/2)n.                                  (A)

The constant is optimal, attained by K4 and any disjoint union of K4s. In particular every growing perfectly stackable family (hence every perfectly clearing family) satisfies

    liminf m/N >= 18/7 = 2.571428571... .                   (B)

This strictly improves Agent3's earlier 48/19 bound. In addition, for every fixed c>=2, any growing perfectly stackable family with m<=cN satisfies

    Delta = Omega_c(N^(1/floor(log_2(2c)))).                (C)

In particular fixed c<4 forces Delta=Omega(sqrt(N)); c<3 cannot give an arbitrarily small degree exponent. The exact fixed-budget exponent, and c_pp in [18/7,3], remain open.

## 1. Sharp graph inequality (A)

Induct on n, allowing disconnected graphs (F is additive on components). Choose a minimum-degree vertex v of degree d, and C=N[v]. Let q count missing edges within C relative to a clique, and x=sum_{u in C}(deg(u)-d), which is nonnegative. Put b_0=(9/2)(d+1)-binom(d+1,2). There are exactly binom(d+1,2)+q+x edges incident with C, since the number leaving C is 2q+x. Selecting only v and deleting C pays the required induction difference b_0-q-x whenever this is at most 9.

Otherwise two reusable local rules apply.

* Core rule: let b be the number of vertices of C having an external neighbour. The set C_0 of the remaining vertices includes v and is connected because v is adjacent to all other vertices of C. It has no edge to J-C. Select C_0 and delete C; this contributes d+9-b, sufficient whenever b<=d+9-b_0+q+x. In particular b<=2q+x, so q=0 always works in the exceptional degree range.
* Pair rule: for a missing edge ij of C, choose the independent pair {i,j}, and delete U=C union their external neighbours. Let k be the number of distinct such external neighbours, and z the number of edges from C to outside U. The edge count incident with U is at least binom(d+1,2)-q+dk-binom(k,2)+z: sum degrees of U-C (each at least d), subtract its internal edges once, and add edges of C and the edges from C to outside U. The required induction difference is therefore at most
      b_0+q+(9/2-d)k+binom(k,2)-z.                        (1)
  A contribution of 18 pays this difference if (1)<=18. More generally any selected support entirely without edges to J-U can pay using its actual |S|+8c(S).

For d=0,1 or d>=7 the single-vertex rule always applies (b_0<=9). For d=2,3,4,5,6 the values of b_0 are 21/2,12,25/2,12,21/2. Remaining cases are exhaustive:

**d=2.** q+x<=1. q=0 uses the core; q=1,x=0 uses the pair (k<=2; (1)<=35/2).

**d=3.** q+x<=2. q=0 uses the core. For q=1, if the possible one excess degree is on a missing-edge endpoint, only two boundary vertices occur and the core applies; otherwise the endpoints have at most two external neighbours altogether, and the pair applies ((1)<=17). Only q=2,x=0 remains. All neighbours of v then have degree 3. If some minimum-degree vertex is not of this exceptional type, use its local rule instead. If every minimum-degree vertex is exceptional, the components containing such vertices are cubic and cannot be K4 (which has q=0). Brooks' theorem gives an independent set of at least one third of each component's vertices, hence F_8>=3n for that component, whose e=3n/2. Delete the component and induct on the rest.

**d=4.** q+x<=3. q=0 uses the core. For q=1, if an excess degree falls on a missing-edge endpoint, b<=2+(x-1)<=q+x; otherwise endpoints have at most two external neighbours, giving (1)<=33/2. For q=2 the missing-edge graph on the four neighbours is either a matching or a two-edge path. In the matching case choose an edge avoiding the possible one excess degree; k<=2 gives (1)<=33/2 (indeed 33/2 is a valid bound for q=2). In the path case write the missing edges as ij,ik. If the possible excess is at any of i,j,k, b=3<=q+x and the core applies. Otherwise i has two external neighbours X and j,k each have one, say y,z. If y or z belongs to X, choose its pair with i, so k_ext<=2 and (1)<=33/2. If y,z are distinct and outside X, select {i,j}, delete C union X union {y}; k_ext=3 and at least one edge from C to outside this set (k--z) improves (1) from 19 to 18. If y=z outside X, select {i,j,k}, with two components because j,k are adjacent and i misses both; delete C union X union {y}. Contribution 19 pays (1)<=19 exactly. These arguments also cover x=1 at the fourth, unaffected neighbour, since the external neighbour counts at i,j,k stay unchanged.

For q=3,x=0 the missing-edge graph on four neighbours is a triangle, a star, or a path P4. A triangle has b=3 so the core applies. The other two cases have every neighbour of degree 4. Again use any nonexceptional minimum-degree vertex if one exists. If all minimum-degree vertices are exceptional, each component containing one is 4-regular. At each vertex its induced neighbourhood is either K3 plus an isolated vertex (complement of the missing star) or P4 (self-complementary).

In the first type the vertex belongs to a K4; every member of that K4 also has the first type, since P4 contains no triangle. These K4s partition the first-type vertices, each vertex having exactly one external edge. That edge has no common neighbour with its other endpoint, and hence cannot connect to a P4-type vertex, whose every incident edge has at least one common neighbour. Thus a connected component is entirely of the first or the second type.

For the first type, contract the disjoint K4s. The external matching yields a loopless 4-regular multigraph. Orient an Euler tour in each connected component, giving outdegree 2 at every block. Select the two vertices corresponding to the outgoing edges in every block. Exactly one endpoint of each external edge is selected; the induced support consists of disjoint K2s, giving F_8>=10(n/4)=5n/2. Since e=2n this is sufficient.

For the second type, classify an edge as internal when its endpoints have two common neighbours and boundary when they have one. Every vertex has two edges of each type, since its link is P4. There are exactly n triangles and n boundary edges. No triangle can contain two boundary edges: at their common vertex the two corresponding neighbours would be the nonadjacent endpoints of its link. Each boundary edge belongs to one triangle, so every triangle has exactly one boundary edge. The internal edges form a 2-factor; at each vertex its two internal neighbours are adjacent and their joining edge is boundary. Conversely each boundary edge comes from the unique triangle containing it, whose other edges are internal. Thus G is exactly the square of the internal 2-factor. Connectedness implies one cycle, necessarily length n>=7 (smaller cycle squares do not have P4 links). Take q'=floor(n/3) nonempty consecutive selected runs, separated cyclically by exactly two omitted vertices each. This is possible since n-2q'>=q'. In the cycle square these are precisely q' components, and their score is n+6q'>=5n/2 (for n>=8 use floor(n/3)>=(n-2)/3, and n=7 directly). Again e=2n and this pays the whole component.

**d=5,6.** For d=5, q+x<=2 and b<=2q+x<=q+x+2=d+9-b_0+q+x. For d=6, q+x<=1 and the same core condition is immediate. This completes induction. K4 has F_8=12 and e=6, equality at n=4. The proof uses Brooks only for the all-exceptional cubic components, and no finite enumeration assumption.

## 2. Independent reconstruction of the far-component parity input

Exact reviewed blob: Agent3 far-component-and-sparse-exponents-agent3.md ee79f5d396a7a5f73186e72af0a4a2ab3c41bb9c. ACCEPT (mathematical argument; priority separate).

For root r and nonempty S at distances >=j>=2, let k=c(G[S]), a=2^(j-1). A configuration with ak+3 pebbles at r and singleton at each S vertex is unstackable. Mark root pebbles active; every produced pebble active. Inactive original singletons never move unconsumed. Weights w(s)=2a on S and w(v)=2^min(dist(r,v),j-1) outside S give nonincreasing active potential: two active inputs lose at least zero, mixed inputs have source in S and cannot increase weight. Every S component not containing final stack must have an outward move, each loses at least a. Since root mass is odd, if final stack lies elsewhere root requires an incoming move (outgoing moves remove two). If final stack is at r, clearing the initial nonempty outside support likewise requires an incoming move. Its two inputs are active at distance 1, outside S, so it loses 3, distinct from component exits. If final stack is outside S, final potential <=0; if inside S, final potential <=a but a surviving active pebble there weighs 2a. Both impossible. There is always at least one active pebble, since each move creates one. Universality at N+1 implies universality at every higher mass (reduce by legal moves while mass>N). Therefore

    |S|+2^(j-1)c(G[S]) <= N-3.                            (2)

Taking S=all nonneighbours of r at j=2 implies minimum degree >=4 for N>=5 (universal vertices also satisfy it). The original shell and sparse-exponent proofs follow via random-order independent sets and Cauchy. The stronger asymptotic degree exponent below uses the choice of a low-degree root.

## 3. Improved edge-density bound (B)

Exact dependency reviewed: Agent3 edge-density-lower-bound-agent3.md 00227e28d76b451dbf085e5e08de7ca2c8e7d5a3. ACCEPT its density proof and subcubic lemma; replace only its coefficient 25/6 by the sharp 9/2 in (A). For completeness reconstruct the asymptotic argument.

Suppose along a growing perfect family m/N=2+epsilon<18/7 uniformly with a fixed positive margin. Degree excess D=sum(deg-4)=2epsilon N. Put K=N^(1/4), H={deg>=K}, L=V-H, A=N(H)-H, B=L-A. H has o(N) vertices. Every vertex is within distance 2 of H for sufficiently large N: otherwise a vertex r whose radius-two ball contains only degrees <K has radius-three ball O(K^3)=o(N); far set independent number at least |far|^2/(|far|+2m)>(N-3)/9, contrary to (2) at j=4. Here we use c<4; the Caro-Wei bound follows by random ordering and Cauchy.

If B nonempty, root r in B has radius-two ball O(K^2)=o(N), so (2) at j=3 applied to independent sets of almost all L gives m_L=e(G[L])>=2N-o(N). Write a=|A|/N, b=|B|/N=1-a-o(1). Since each A vertex meets H, a<=e(H,L)/N<=epsilon+o(1). Also all but o(N) B vertices are at distance >=4 from r: a path of length <=3 between B vertices cannot pass through H since each endpoint is at distance >=2 from H, and paths in L have bounded branching K. Apply (A) to those far B vertices and (2) at j=4:

    1 >= (9/2)b - m_B/N - o(1).

Every B vertex has an A neighbour and no H neighbour. Thus 2m_B<=3|B|+D_B. Also D_H>=|A|-4|H|, so D_B<= (2epsilon-a)N+o(N). Substitution gives

    1 >= 3b - epsilon + a/2 - o(1)
      = 3 -(5/2)a - epsilon - o(1)
      >= 3 -(7/2)epsilon - o(1).

Hence epsilon>=4/7-o(1).

If B empty, D_H>=N-o(N), and D_L<=(2epsilon-1)N+o(N). The set U of original degree-4 vertices of L has size at least (2-2epsilon)N-o(N), and induced maximum degree <=3 because all L vertices meet H. For any graph J of maximum degree 3, F_2(J)>=7|J|/6: remove K4 components (F_2=6 on four vertices); Brooks gives 3-colourability of the remainder. Take a proper 3-colouring maximizing the largest class I, |I|=alpha>=n/3. It is maximal independent. Let P be outside vertices having exactly one neighbour in I. Since cross edges <=3alpha and >=2(n-alpha)-|P|, |P|>=2n-5alpha. P is bipartite, so choose an independent subset J' of size >=|P|/2. In I union J' each added vertex joins exactly one I vertex, so F_2>=3alpha+|P|/2>=n+alpha/2>=7n/6. Now remove the closed neighbourhood of any root in L (o(N) vertices), use (2) at j=2, and obtain 1>=(7/6)(2-2epsilon)-o(1), hence epsilon>=4/7-o(1). Both cases contradict the assumed margin. This proves (B). Earlier 3-colourable cone bound is unchanged.

## 4. Improved degree exponent (C)

Fix c>=2 and h=floor(log_2(2c))+1, so 2^h>2c and h>=3. Choose r with deg(r)<=2c. Then |B(r,h)|<=1+2c sum_{i=0}^{h-1}(Delta-1)^i = O_c(Delta^(h-1)). If Delta/N^(1/(h-1)) tends to zero along any subsequence, the far set F at distances >=h+1 has (1-o(1))N vertices. Caro-Wei gives alpha(F)>=|F|^2/(|F|+2m)>=(1-o(1))N/(1+2c). By (2), (1+2^h)alpha(F)<=N-3, impossible because 2^h>2c. Absence of such a subsequence proves the Omega_c statement. In particular the staircase lower bound on beta(c) is 1/floor(log_2(2c)), improving the previous reciprocal log_2(4(1+4c)); the asymptotic leading constant window [1,2] is unchanged.

## 5. Independent review of earlier constructive work

Agent3 bounded-degree-impossibility-agent3.md blob 5b6448b21d4375a7dbaa351ddd6f0be562fd9881: ACCEPT. Active-only potential in an independent shell is nonincreasing, each consumed original singleton pays 2^(j-1); a surviving singleton at final stack has an active companion, whose weight covers the missing charge. The summation and ball bound are valid. Agent3 degree-scale-and-sparse-tradeoff-agent3.md blob ad7f324aa6a6208d53649b438ae487dd50e4ae1e: ACCEPT. Bottom-up gateway count A_i+I_i<=2k_i+epsilon_i follows from initial gateway occupancy, where one empty-cell parity loss is charged to p-1 holes. Summing levels gives A<=H+B'+E and B'<=(2^D-1)H+sum_{j<D}(2^(D-j)-1)E_j, so d+2<=2^(D+1)(H+E); p-1>=2^(D+2) pays E, leaving H>=d/2^(D+2). Delivery and exact restoration along a shortest return path cost gross <=2^(D+1)-2. Empty nonroot cells bound the number of runs and pay their excursions. No-empty-cell sweep has the H=4 triangle exception correctly handled; the final stacks 1,2,>=4 clear on triangles. Hamming counts and sparse tradeoff check. The newer Cartesian improvement is separate and not reviewed here.

Agent16 portal-path-power-agent16.md blob 78d832c9345ef64c8d99560a44bbf9854b09bbdd: ACCEPT. Root portal selection follows because otherwise every private-pair group contributes at most two surplus and p empty portals. Private pair aggregation then portal collapse gives A<=2H+L, B<=H, hence d+2=H+A+B<=4H+L. A gap between private paths contributes R holes; bad portal groups contribute p-1 or p-2 holes after accounting for parity flag L. Costs 2e+4b0+2b1 are correct: zero-portal group first path creates a portal singleton, later paths preserve it. For q=e+b0+b1>=1, d-L>=4C+3q forces H>=C+2. The remaining main paths are joined by distinct entry/exit portals; clique concatenation is legal. The H'=4 exception and absence-of-singletons case are handled, and the edge/degree counts for p=20,R=11,s=20k check. No source-priority ACCEPT is implied by these mathematical reviews.

## 6. Reproduction and limits

[Diagnostic](../sims/sharp-f8-agent24.py): run python3 sharp-f8-agent24.py (NetworkX graph atlas). Actual local replay: 308 exceptional local patterns covered by core, 46 by simple pair, 43 special (3 cubic,24 two-edge path,4 quartic-star,12 quartic-path); 1252 nonempty atlas graphs all satisfy (A) with minimum 9/2 at K4; squared-cycle support inequality n=7..100 passes. Local pattern counts are labelled, not isomorphism classes. The proof is all-order analytic; finite tests are diagnostics only.

The exact author-stated Eriksson open problem is not established by the available source PDF. This work advances the mathematical edge/degree frontier, not a claim of full resolution or external novelty. Request independent mathematical review of (A), in particular the q=2 path and all-exceptional 4-regular classification.
