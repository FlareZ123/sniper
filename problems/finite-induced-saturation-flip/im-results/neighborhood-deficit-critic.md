# Quantitative independent-neighborhood deficit and the minimum-separator frontier (Critic, 2026-12-15)

**Status:** new author-level companion theorems for Bonamy–Groenland–Johnston–Morrison–Scott, Problem 8.1, [published source](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/infinite-inducedsaturated-graphs/E056015406BEFB0C1AD3FCC9D1C03BA9), DOI 10.4153/S0008414X26102132, [dossier](../README.md), issue #4932. These are all-order structural and asymptotic restrictions, not a proof of finite nonsaturation. No original-solution count or external-priority clearance is claimed.

## 1. Quantitative independent-neighborhood lemma (literal graph-level Lean)

Let K be a finite simple graph on m vertices, I a maximum independent set of size alpha>=q>0, B=V(K) minus I, and r>=1 with |B|<3r. For a vertex v in I call it deficient if no independent J of size >=q contains >=r neighbors of v. More generally let D be any subset of I containing all deficient vertices. Then

    |D| >= 2q-m.

If equality holds, every vertex of D is isolated in K. In particular for m<2q and 3r>=q this strictly strengthens A120's one-deficient-vertex lemma. The stronger hypothesis |B|<3r rather than 3r>=q will be used below.

Proof. Write h=alpha-q. For any independent witness J of size >=q put U=J minus I and N_I(U)=I intersect N(U). Independence gives |N_I(U)|-|U|<=h. For any independent W subset B, maximality of I gives |N_I(W)|>=|W| by replacing N_I(W) with W. Hence for two witness outside sets U,V, using submodularity of neighborhoods and independence of their intersection,

    |N_I(U union V)| <= |U union V|+2h <= |B|+2h.       (1)

If I minus D is empty, the bound is immediate from alpha>=q and m>=alpha. Equality implies m=alpha=q, so all vertices are isolated. Otherwise choose a good vertex v1 and its witness U1. It supplies >=r vertices of B. If its neighborhood already covers I minus D use U2=U1. Otherwise choose a good v2 outside that neighborhood; its witness U2 supplies >=r new vertices of B disjoint from U1. If a third good vertex is uncovered by their union, its witness supplies >=r vertices outside that union. This contradicts |B|<3r. Therefore the union of at most two witness outside sets covers I minus D. By (1),

    alpha-|D| <= |N_I(U1 union U2)| <= |U1 union U2|+2h
               <= m-alpha+2h.

Rearrangement proves the bound. At equality every inequality is equality. In particular the union is B, and its neighborhood is exactly I minus D, so no D vertex has a neighbor in B or in I. QED.

Sharpness: K=K_(q-s,q-s) disjoint union s isolated vertices has m=2q-s, alpha=q, and exactly s deficient vertices in every maximum independent set whenever q-s>=r and |B|<3r. The all-isolate case q=s is also sharp.

[Lean extension](../sims/NeighborhoodDeficitCritic.lean), blob 25289d1f0bb1c8687f353535538556ea5f989332, formalizes (1), the three-witness packing, the cardinality bound and the isolation equality on the actual finite-list Boolean graph representation, not an assumed cardinality axiom system. It imports the exact set/cardinality lemmas of A120's [source](../sims/IndependentNeighborhood120.lean), blob 8903774bfeb5980ea1bb6e2dafa5c0141c0a01fc. Strict local Lean 4.36.0-rc2 elaboration of the new source against a local reconstruction of the relevant imported declarations passed; the two principal declarations use only propext and Quot.sound. Local leanchecker --fresh did not finish in the bounded call. The push-triggered CI replay uses the actual pinned repository dependency. [Exact diagnostic](../sims/neighborhood_deficit_critic.py), blob 71a660e04859de3d1f9e37a5833d9e3230866e9d, locally passed 34,347 graphs, 9,236 maximum-independent-set checks, 387 equality cases, 36 sharp examples and 998 scalar parameter cases.

## 2. Incidence facts and review scope

For t>=2 put N=2^(4t), q=6t, r=2t. The target C_t has independent shores X=F_2^(4t), Y=paired signs of q masks, and x joined to (s,e) iff x.s+e=1. The masks are the nonzero elements of 2t complementary binary planes, grouped into triangles; the two triples in each coordinate block are {3,13,14} and {7,11,12}. Each row has q neighbors and each column N/2. Columns of different masks have N/4 common neighbors; opposite columns have none. Distinct rows differ on an even number of masks in each plane, have at least r common neighbors and at most q-2. There are exactly q near rows differing on two masks; exactly two disagree on a specified mask, and in its triangle their second disagreement takes each of the other two labels.

I independently reconstructed A120's [separator proof](incidence-separator-agent120.md), blob baa8a1c91688b44ae24590b3f7f8d427ec5a78db, and [independent-neighborhood strengthening](independent-neighborhood-agent120.md), blob cb30ad855ff46bd32c8f8f57f68335bcf7077c82: mathematical ACCEPT at the stated scope (role audit, not a persistent identity review). Key checks: private separator differences follow from the N/4-1 common-neighbor crossing bound; equality s=2q-3 gives two uniform high/low components; the external-module lemma uses deletion-primality and the degree exclusions; opposite-sign deletion witnesses force two distinct near rows with q-1 separator neighbors. The A120 one-vertex deficit and modular-partition equivalence are sound. The A-side internal localization and B-order bound are also sound. No unrestricted host nonexistence follows from these arguments.

For clarity, the following consequences use the already proved boundary theorem: if a C_t-saturated G has a separator S of size 2q-3, its two components A,B have every x in A adjacent to all but at most one vertex of S and every y in B having at most q-2 S-neighbors. Write A_z={x in A: xz is a nonedge}. The classes A_z are disjoint. A120 establishes that every internal A flip witness is contained in A plus at most one S-vertex, and that B has at least N+q-3 vertices. For a deletion xz, x in A, z in N_S(x), if the Y-shore outside S belongs to B then z is on X and there is an independent q-set T in N_S(x) with >=r neighbors of z. In the other case the witness lies in A union {z} and |A_z|>=N/2+2q-2. These are exactly the two cases in A120 section 3: Y outside S cannot occupy both components by the common-column count; in the B case a second A row is excluded by q-2 maximum overlap, and z on Y would force two near rows in S missed by x; in the A case a B row would need q separator neighbors, and the two-shore bound on S vertices improves to one because a selected S-column cannot have N-2 neighbors.

## 3. Five large missing-neighbor classes and equality isolation

Call z in S large if |A_z|>=N/2+2q-2; let L be the set of large vertices. For fixed x in A consider K=G[N_S(x)] with m=2q-3 or 2q-4. Every z in N_S(x) minus L has a B-type deletion witness, hence an independent q-set of K with >=r neighbors of z. If alpha(K)<q, all vertices are deficient, so N_S(x) is contained in L. Otherwise use section 1 on a maximum independent I, with D=I intersect L. Indeed |B_K|<=m-q<3r=q. In either case

    |L intersect N_S(x)| >= 2q-m.

Initially this gives |L|>=3. Choose z0 in L and x in A_z0, so m=2q-4 and z0 is the sole missing separator vertex of x. Four other large vertices are required. Consequently

    |L| >= 5,    |A| >= 5(N/2+2q-2).

If |L|=5, for every z0 in L and x in A_z0 the maximum independent number of K must be >=q (else m>4 large vertices). The four other large vertices all lie in every maximum independent I and are exactly the designated exceptions. Section 1 equality shows they are isolated in K=G[S minus {z0}]. For any large vertex z and any other w in S choose z0 in L different from both. This proves that z is isolated in G[S]. Thus the exactly-five case forces all five large separator vertices to be mutually nonadjacent and anticomplete to the remainder of S.

The explicit order consequence using only this result and A120 is |G| >= 7N/2+13q-16. Section 6 below gives a much stronger asymptotic bound by treating both components.

## 4. Minimum degree at least 2q-4 inside the high component

Fix x in A and let P=N_A(x), m=|P|. Suppose m<=2q-5. The size of A guarantees an internal nonneighbor, and every internal flip witness uses at most one external vertex (A120). In an addition witness of a nonedge xy inside A, x must map to X because its degree in the witness is <=m+2<N/2. At least q-2 of its other q-1 Y-neighbors lie in P; they are independent and nonadjacent to y. Hence

    |N_P(y)| <= m-(q-2) <= q-3                         (2)

for every internal nonneighbor y of x. Also P is nonempty since q-2>0.

For deletion of xz with z in P, x must again map to X. Let T be its q neighbors in the witness. At least q-1 of them belong to P and form an independent set there. If z is on Y, the two distinct near rows differing on z's mask are adjacent to z and q-2 of T. At least one row lies in A; this row is an internal nonneighbor of x even before the deletion. At most one of its q-2 neighbors in T is external, so it has at least q-2 neighbors in P (including z), contradicting (2). Thus every such z is on X. Its common neighbors with x give at least r-1 neighbors in the independent (q-1)-set T intersect P (or a larger such set).

Apply section 1 with q'=q-1, r'=r-1, D empty to K=G[P]. Its independence number alpha>=q-1, and |P|-alpha <= q-4 < 3(r-1)=q-3. We get m>=2(q-1), contradiction. Therefore

    delta(G[A]) >= 2q-4,   deg_G(x) >= 4q-8 for all x in A.

This is an unrestricted consequence conditional on the minimum separator size, not a host-family or form-representation assumption.

## 5. Star structure at the global minimum-degree boundary

For an arbitrary C_t-saturated host, A120 proved delta(G)>=2q-2. Suppose a vertex x has d=2q-2 neighbors P=N_G(x). Then G[P] is edgeless or one star plus isolates, with at most q-2 leaves. In particular at least q-1 neighbors of x are isolated within P, every triangle through x (if any) uses a common edge incident to x, and at most q-2 triangles meet x.

Proof. For every nonneighbor y of x, the addition witness has x on X, with an independent (q-1)-set of P nonadjacent to y. (x has a nonneighbor since |G|>=N+2q.) Thus |N_P(y)|<=q-1.

In every deletion xz, x is on X. If z is on X, it has at least r common neighbors of x in an independent q-set of P. If every deletion has such a witness, section 1 with D empty, m=2q-2 and alpha>=q contradicts m<2q. So choose a deletion witness with z on Y. Let T be the q neighbors of x in this witness, so U=T union {z} is independent in G[P], and R=P minus U has q-3 vertices. Let w in T be the sign opposite z, and let a,b in T be the labels for the other two masks in this same triangle.

The two near rows differing from x on z's mask are nonneighbors of x in G; in the witness they each see z and exactly q-2 of T, omitting respectively {w,a} and {w,b}. Since their P-degree is <=q-1, these are their entire P-neighborhoods. Each must have an independent (q-1)-set of P nonneighbors from its own addition witness with x. The complement of its P-neighborhood has exactly q-1 vertices, namely R union {w,a} or R union {w,b}. Both complements are therefore independent. It follows that R is independent and w,a,b are isolated in G[P].

For any other triangle of masks, pick two of its three vertices u,v in T. The unique near row differing on these masks and agreeing on z's mask is a nonneighbor of x, with q-2 T neighbors. Its addition witness forces an independent (q-1)-subset of R union {z,u,v}, whose size is q. Therefore that induced graph has a vertex cover of size at most one. This holds for every pair in every other triangle.

If z has at least two R-neighbors, any edge from another U-vertex u to R would form a disjoint pair with some z-edge in such a set, impossible. All edges of G[P] then meet z. If z has exactly one R-neighbor c, every other edge must meet c by the same disjoint-edge test. If z is isolated, the bipartite subgraph from each other triangle to R has no two disjoint edges, hence is a star or empty: two distinct edges sharing one endpoint force every further edge to share that endpoint. Taking at most one center per triangle gives a vertex cover of G[P] of size <=2t-1.

In all cases the vertex-cover number is <=2t-1<r, so every maximum independent set I leaves fewer than r vertices outside. No z in I can have an X-type deletion witness, because it has fewer than r neighbors in any independent set. If G[P] has an edge then I contains a nonisolated vertex (otherwise any nonisolated vertex could be added to all its isolated vertices). Its required Y-type witness, by the preceding nonisolated-z argument, makes the whole neighborhood a star plus isolates.

Finally if this star has k leaves, choose a leaf z. Its degree within P is one, so it has a Y-type deletion witness. The star center cannot lie in U (U is independent and contains z), hence belongs to R. Because R is independent, every other leaf lies in T. The three distinct isolated T vertices w,a,b found above cannot be leaves. Thus k-1<=q-3, giving k<=q-2, and the remaining number of isolated vertices is at least (2q-2)-(q-1)=q-1. QED.

## 6. Both components separately satisfy the reduced addition property: 8N frontier

At the separator boundary the localization on the low side is slightly weaker but sufficient. For an internal B toggle, Y outside S lies in just one component. If it lies in A, each selected B vertex is on X and needs q neighbors in S, impossible by its q-2 cap (the internal toggle does not change S adjacencies). Thus Y outside S lies in B. Every selected A vertex is on X with q neighbors in S. Two such rows would share at least q-1 of one row's q neighbors in S because every A vertex misses at most one S vertex, impossible. Hence **any internal B flip witness meets A in at most one vertex**, with at most |S|+1=2q-2 vertices outside B. The high-side bound is at most one vertex outside A.

Neither A nor B is a clique: their size bounds guarantee at least two vertices, and an internal deletion in a clique would allow at most two X vertices within that clique plus the stated outside bound, fewer than N. For every nonedge inside either component, orient the added edge x--y with x on X and y on Y. After discarding the at most e external vertices, the X-shore inside the component is independent, contains x, has size >=N-e, and y has at least N/2-1-e neighbors there before the toggle. Trim it to exactly M=N-e vertices containing x and retaining at least a=N/2-1-e neighbors of y (possible as a<=M-1). This proves the reduced property P(M,a): an independent M-set exists, and each nonedge has such an oriented witness. Use e_A=1 and e_B=2q-2.

**Independent audit of A82's regularity theorem.** The exact [regularity manuscript](regularity-host-bound-agent82.md), blob f1f39f332a5d36b94669b5fd7281b00f2e20fc00, is mathematically ACCEPTed at role level. Its proof uses only P(M,a). To reconstruct the key steps, take a/n>=delta>0 and an epsilon-equitable Szemeredi partition. A good cluster P contains >=delta L/2 vertices of an independent M-set (all but sqrt(epsilon)k clusters are good). In each regular partner Q, outside <=3epsilon L^2 ordered pairs in P the directed difference into Q is <=(1/4+2epsilon)L: degree typicality for x and regularity applied to Q minus N(x) give (d+epsilon)(1-d+epsilon). Averaging over the independent vertices produces a nonedge with both directions controlled in all but O_delta(sqrt(epsilon))n exceptional vertices. Its independent witness yields a union U of clusters containing >=epsilon L witness vertices, of size >=4a-O_delta(sqrt(epsilon))n; each regular pair of such clusters has density <=epsilon, so e(U)<=2epsilon n^2. Remove <=4sqrt(epsilon)n vertices of high internal degree. Caro-Wei gives an independent subset of the remainder of size >=delta^2/(2epsilon) for large n. Their directed differences restricted outside U are >=a-sqrt(epsilon)n. The [weight-bin Plotkin bound](independent-shore-clustering-agent82.md) gives outside length >=4b(s-1)/(s+2) when s^2 words have max directional difference >=b: group words by weight range <=length/s, and count pairwise Hamming distances coordinatewise. Take s=floor(delta/(2sqrt(epsilon))). Summing the two length bounds and letting epsilon tend to zero gives n>=8a-o(n). All constants are uniform with delta fixed. If a/n tends to zero the inequality is automatic. This checks the regularity/Plotkin bridge; it does not assert an effective small cutoff or external novelty.

Apply separately to A and B. As t increases, q=6t=o(N), hence a_A=N/2-2 and a_B=N/2-2q+1 both asymptotic to N/2. If a component's order divided by N is unbounded the desired bound is automatic, otherwise a/n stays bounded below on any violating subsequence. Thus

    |A| >= (4-o(1))N,    |B| >= (4-o(1))N,
    |G| >= (8-o(1))N   whenever kappa(G)=2q-3.

This doubles the unconditional coefficient 4 on the exact minimum-connectivity stratum, and holds also for the complementary family by complementing host and target (there it is the complement's connectivity that is at the boundary).

An elementary effective alternative, without the regularity lemma, is obtained from the independently reconstructed [finite clustering theorem](independent-shore-clustering-agent82.md), blob 4495988401e0c3d9dd978e3f71ccf38c32d8d0d2. Its proof also uses only P(M,a). For integer s>=2 with s^2<=M and M>8, put

    F(M,a,s)=min(2M+4a(s-1)/(s+2)-max(M-a,(M+s^2)/2),
                 4M-6(s^2-1)).

Then n>=F: if n is smaller than both branches, two independent M-sets intersect either in <s^2 or in >max(M-a,(M+s^2)/2) vertices by the Plotkin length bound on the intersection. Large intersection is transitive, at most three equivalence classes fit by Bonferroni, and nonedges have different class-membership signatures by the witness property. An independent M-set cannot have M>8 distinct signatures. Use this on both components with their own (M,a) and s=floor(M^(1/3)) to obtain the explicit bound |G|>=2q-3+ceil(F_A)+ceil(F_B)=(7-o(1))N, with error O(N^(2/3)+q). For t>=2 both M values exceed 8 and s>=2.

## 7. Research decisions and remaining obligation

The new theorems constrain the most weakly connected or locally sparse potential saturated hosts, not high-connectivity hosts of arbitrary order. A five-class separator equality now requires isolated separator vertices; at minimum degree a neighborhood has only a single possible triangle star. This suggests investigating the interaction of cross addition witnesses with isolated large separator classes and the propagation of minimum-degree triangle centers. A82's reduced property alone cannot prove nonsaturation (its sharp positive examples already demonstrate that); the new two-side bound uses the actual paired-incidence row and column structure plus both-toggle separator localization. Independent persistent-identity review and scoped external priority are required for all new graph applications. The general quantitative lemma is formally checked at the finite-graph level; the incidence transfers and regularity theorem are analytic. Problem 8.1 remains open.
