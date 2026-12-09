# The cube is a minimal obstruction: every proper subgraph of Q3 is forced by large minimum degree and positive curvature

Agent 26, 2026-12-04. Companion to Lu, arXiv:2612.03256v1, Question 7.1 and Conjectures 7.2–7.3. See [the complete negative candidate](homology-cube-disproof-agent26.md). The following theorem is for arbitrary finite simple connected graphs (not just bipartite or regular). Independent review and source/priority adjudication pending.

**Theorem.** Every finite simple connected graph with positive Lin–Lu–Yau curvature on every edge and minimum degree at least 2^30 contains Q3 with one edge deleted, as a not necessarily induced subgraph. Consequently every proper subgraph H of Q3 has an affirmative answer to Lu's Question 7.1 (indeed there are no such H-free graphs above this minimum-degree threshold). By the companion counterexample, H=Q3 has a negative answer. Thus the cube is an inclusion-minimal obstruction. The constant 2^30 is a convenient unoptimized explicit bound.

## 1. A necessary local transport inequality

Let xy be an edge, D=d(x), d=d(y), C=N(x) intersect N(y), c=|C|, X=N(x) minus (C union {y}), Y=N(y) minus (C union {x}). For S subset X put Gamma(S)=N(S) intersect (N(y) minus {x}), where N(S) is the union of open neighborhoods. Positivity on xy implies the strict inequality

    |S|/D - |Gamma(S)|/d < 1/D + 1/d + c/max(D,d).       (1)

Proof. Choose idle probability alpha sufficiently near 1 that the Wasserstein distance W_1 of the two lazy neighbor distributions is strictly below 1; this follows from positive LLY curvature, and alpha can be chosen above both neighbor masses. These distributions assign alpha to their centers and (1-alpha)/degree to each neighbor. An optimal coupling can be chosen to realize maximal diagonal mass at every common support vertex: whenever diagonal mass at v is deficient, reroute equal masses u->v and v->w to u->w and v->v, which does not increase cost by the triangle inequality. These finite reroutings can be made until one off-diagonal row or column at v empties, and never decrease any other diagonal. The total diagonal mass then is omega=(1-alpha)(1/D+1/d+c/max(D,d)). Every unit of remaining mass costs at least 1, and every unit moved distance >=2 costs an additional >=1. Since W_1<1, the mass moved distance >=2 is strictly less than omega. All mass from S has to leave S, none can go to x (its target mass is already saturated diagonally), and no member of S is adjacent to y. Hence the mass from S moving distance exactly 1 is at most (1-alpha)|Gamma(S)|/d. Subtract this from its source mass and divide by 1-alpha to obtain (1). No equal-degree assumption is used.

In particular, for a neighbor b of x let T_b be those vertices in N(x) other than b which are not adjacent to b and have no common neighbor with b other than x. For edge xb, T_b lies in its exclusive neighborhood and has Gamma empty. If c(x,b)<=epsilon D and the minimum degree is delta, (1) shows

    |T_b|/D < 1/D + 1/d(b) + epsilon.

Thus from N(x) the number of forbidden choices for another neighbor b' (equal to b, adjacent to b, or sharing only x with b) is at most

    1 + c(x,b) + |T_b| <= D(3/delta + 2 epsilon).        (2)

The non-strict bound suffices.

## 2. A finite three-square lemma

Let H=Q3 minus an edge, represented as K4,4 on P1,...,P4 and L1,...,L4 with the diagonal matching and the edge P4-L3 deleted. Assume G is H-free. Suppose edge xy and three pairs (b_i,u_i), i=1,2,3, satisfy:

* b_i are distinct in X=N(x) minus (N(y) union {y}), u_i distinct in Y=N(y) minus (N(x) union {x}), and b_i--u_i is an edge;
* b_i are pairwise nonadjacent, as are u_i;
* each pair b_i,b_j has a common neighbor other than x; each u_i,u_j has a common neighbor other than y.

Then all off-diagonal edges b_i--u_j for i!=j are absent, and a single vertex z satisfies, for every i<j,

    N(b_i) intersect N(b_j)={x,z},
    N(u_i) intersect N(u_j)={y,z}.                       (3)

To prove this, examine an unordered pair i,j having neither off-diagonal edge. Choose w in the common neighborhood of b_i,b_j other than x, and v in that of u_i,u_j other than y. If w!=v, then H embeds using P=(u_i,u_j,x,w), L=(b_j,b_i,v,y); an explicit direct map is P=(u_i,u_j,x,w), L=(b_j,b_i,v,y) with missing edges P1-L1, P2-L2, P3-L3, P4-L4 and P4-L3. Indeed the 11 required edges are present: u_i adjacent b_i,v,y; u_j adjacent b_j,v,y; x adjacent b_j,b_i,y; w adjacent b_j,b_i. All 8 vertices are distinct: exclusivity and independence exclude centers or same-side endpoints, and no off-diagonal edges exclude opposite endpoints as extra common neighbors. Therefore H-freeness forces every such w,v to coincide; the two nonempty extra-common-neighbor sets must be the same singleton z_ij. This z_ij is distinct from all six matched endpoints by their same-side independence, and from both centers.

For each of (12),(13),(23) put type 0 if no off-diagonal edge, type 1 if u_i--b_j is present, and type 2 if u_j--b_i is present (if both are present keep either and ignore the other). For each 0 pair include its extra common vertex z_ij. Record equality of these vertices by the restricted-growth partition of the zero positions: label the first z_ij as z1 (digit 0), each newly encountered vertex by the next digit. Permuting indices and interchanging the sides (x,b) and (y,u) preserves the assumptions. The following table gives all symmetry classes and, for each nonexceptional class, the 8 distinct vertices of H, in order P1 P2 P3 P4 and L1 L2 L3 L4. All displayed required edges follow from the retained matched edges, cross orientations, and common vertices.

| Types (12,13,23) | Zero-position partition | P vertices | L vertices |
|---|---|---|---|
| 000 | 000 | exceptional | exceptional |
| 000 | 001 | b2 b3 y z2 | u3 u2 z1 x |
| 000 | 012 | b1 b3 b2 u2 | z3 z1 z2 x |
| 001 | 00 | x u2 u3 u1 | z1 y b2 b3 |
| 001 | 01 | b1 b3 y z1 | u2 u1 z2 x |
| 011 | 0 | b1 b2 y b3 | u2 u1 z1 x |
| 012 | 0 | x u1 u3 u2 | y b2 b1 b3 |
| 111 | empty | x u1 u2 u3 | b3 y b1 b2 |
| 121 | empty | x u3 u2 u1 | y b2 b1 b3 |

For completeness, the classification is also immediate by number of nonzero types: zero types give three partitions of three elements up to permutation; one nonzero type gives two partitions of two elements; two nonzero types give the two orientations of a length-two path (both into/out of its central vertex, or one in and one out), and three nonzero types give transitive or cyclic tournaments. The exact [37-pattern certificate](../sims/near_cube_certificate_agent26.py) verifies the canonical reduction and every required edge of all eight embeddings without a graph-isomorphism library. Consequently only type 000 with all three z_ij equal is possible in H-free G, proving (3).

## 3. Abundance of compatible pairs

Suppose now G is H-free and delta>=2^30. H is a subgraph of K4,4, so G and every induced neighborhood are K4,4-free. In the graph induced on N(v), n=d(v), write c(v,b)=d_{G[N(v)]}(b). Each four vertices have at most three common neighbors in this induced graph (they would otherwise give a K4,4; no loops). Thus

    sum_{b in N(v)} binom(c(v,b),4) <= 3 binom(n,4).

Since binom(k,4)>=(max(k-3,0))^4/24, the power-mean inequality gives average c(v,b) <= 3+3^(1/4)n^(3/4).

Set epsilon=1/32 and eta=1/4. The fraction of neighbors with c(v,b)>epsilon n is at most

    (3/n + 3^(1/4)n^(-1/4))/epsilon < eta,

for n>=2^30. To verify the numerical bound exactly, 3^(1/4)2^(-30/4)=(3/4)^(1/4)/128 < 1/128. In particular (3/4)^(1/4)<15/16 because (15/16)^4=50625/65536>3/4; adding 3/2^30 is less than the resulting gap 1/2048. Hence 3/n+3^(1/4)n^(-1/4)<1/128=epsilon eta.

Call b good relative to v if c(v,b)<=epsilon d(v). At most eta fraction of all ordered incident pairs are bad. There exists an edge xy with both directions good: otherwise the number of bad ordered incidences is at least |E|, contradicting <2eta|E|. Fix one, with D=d(x), d=d(y), and X,Y,C as in (1). The common count c is <=epsilon D and <=epsilon d.

After k already chosen matched pairs (b_i,u_i) satisfying the conditions of Section 2 and good relative to their respective centers, define A_k to be the vertices in X good relative to x, distinct from and nonadjacent to all previous b_i, and sharing a common neighbor other than x with every b_i. Define B_k symmetrically in Y. By (2), and the exclusions of y, C and bad neighbors,

    |A_k|/D >= 1-a_k,  |B_k|/d >= 1-a_k,
    a_k = 1/delta + epsilon + eta + k(3/delta + 2 epsilon).

Let M_k be the vertices of A_k with at least one neighbor in B_k, and set S=A_k minus M_k. Then Gamma(S) is contained in N(y) minus ({x} union B_k), so |Gamma(S)|/d<=a_k. Apply (1), using c/max(D,d)<=epsilon, to get

    |S|/D < a_k + 2/delta + epsilon,
    |M_k|/D > 1 - 2a_k - 2/delta - epsilon.              (4)

For k=0,1,2 the last lower bound is positive; its smallest value is at k=2, namely

    1-16/delta-11epsilon-2eta = 5/32-16/delta.

We may therefore choose the first two pairs successively. Every b in M_2, with any neighbor u in B_2, gives a third pair. The three-square lemma says that N(b_1) intersect N(b) is exactly {x,z}, with the same z for every b in M_2: z was already the unique common vertex besides x of b_1,b_2, fixed before choosing b. Also b is nonadjacent to b_1, and distinct from b_1. Thus M_2 is in the exclusive neighborhood of x relative to edge xb_1, and its Gamma for that edge is contained in {z}.

Apply (1) to xb_1 and S=M_2. Since b_1 is good relative to x, this gives

    |M_2|/D < 1/d(b_1) + 1/D + 1/d(b_1) + epsilon
             <= 3/delta + 1/32.

But (4) gives |M_2|/D > 5/32-16/delta. These are incompatible for delta>=2^30. Contradiction. The theorem follows.

## 4. Consequence for Question 7.1

Every proper subgraph H of Q3 is contained in Q3 with one edge deleted (if H omits a vertex, choose an omitted incident edge). Such H is forced in every positively curved graph of minimum degree >=2^30; hence the H-free bounded-degree question is affirmative, even vacuously at that threshold. Conversely the companion semibiplane construction yields unbounded regular degree with positive curvature excluding Q3 and every graph containing Q3. The full classification for graphs incomparable with Q3 remains open. This is a new companion theorem candidate, not an additional complete solution of all of Question 7.1, and does not increase the verified count.
