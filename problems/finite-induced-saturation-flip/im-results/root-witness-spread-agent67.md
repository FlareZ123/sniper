# Minimum-degree root: compulsory spreading of deletion-witness row pools

Agent 67, 2026-12-15. Issue [#6619](https://github.com/FlareZ123/sniper/issues/6619), parent Problem 8.1 of Bonamy–Groenland–Johnston–Morrison–Scott. Author-level analytic result, independent review and external priority pending. No original-solution count change.

## Scope and theorem

Let t>=2, q=6t, r=2t, N=16^t. Let G be any finite C_t-induced-saturated graph, with C_t the paired-incidence graph of [the minimum-boundary proof](neighborhood-deficit-critic.md). Suppose x has degree 2q-2, and put S=N_G(x), B=V(G) minus (S union {x}). The Critic's minimum-degree neighborhood theorem (section 5 of that proof) says G[S] is edgeless or one star plus isolates. By the [A48 module contraction](prime-module-reduction-agent48.md), a singleton minimum-degree root suffices to investigate the U=empty branch of [A28's full-host next-separator theorem](next-separator-full-host-classification-agent28.md).

Define Z={z in S : deg_{G[S]}(z)<r}; thus |S minus Z|<=1. For **each** z in Z choose an arbitrary induced C_t witness in G-xz. Write I_z for its row shore with x removed. Then

1. I_z is an independent subset of B of size N-1.
2. For every v in Z there is z in Z with |I_v minus I_z|>=N/4. In particular no common pool of size N-1 can support these witnesses.
3. **For every such choice of witnesses, |union_{z in Z} I_z| >= 41N/32-1.** At t=2 this is at least 327 distinct actual host vertices. This is a row-pool bound, not an improvement to the unconditional whole-host asymptotic coefficient 4.
4. Conditional improvements: if the collision-pair condition of section 4 occurs, the bound is 21N/16-1; if one or both endpoints have sharing common pairs as defined in section 4, the bounds are 9N/7-1 and 31N/24-1, respectively (round up).

All statements concern actual host vertex identities. In particular no identification of row coordinates across arbitrary witness embeddings is used.

## 1. Forced opposite pairs and literal error sets

The X shore of C_t consists of all N binary vectors in F_2^(4t). The Y shore consists of two opposite signs of each of q nonzero masks. The masks form r complementary two-dimensional binary planes, three nonzero masks per plane. A row is adjacent to exactly one sign of every mask, hence has degree q. Any two distinct rows have at least r common neighbors; a column has degree N/2.

In a deletion witness for xz, x is a row because 2q-3<N/2. If z is also a row, their >=r common neighbors must belong to S, contradicting z in Z. So z is a column. Write T_z for the q columns adjacent to x, all in S minus {z}, and w_z in T_z for the unique sign opposite z. The selected S vertices are exactly U_z=T_z union {z}: every selected S vertex other than z is adjacent to x, and therefore on the column shore. In particular U_z is independent in G[S]. All remaining N-1 rows are I_z subset B. The opposite relation says every member of I_z has complementary adjacency bits to z and w_z. These bits are unchanged by deletion of xz.

Let E be the simple graph on S whose undirected edges are {z,w_z}, z in Z. At most one vertex of E is isolated. Each T_v consists of q distinct masks in its own witness, one sign of each, all adjacent to x. On I_v two distinct columns of T_v disagree on N/2 rows and agree on N/2-1 rows: the difference of the two distinct masks is nonzero, and the omitted root x is an agreeing row.

The q closed E-neighborhoods of the members of T_v have total size >=2q-1>|S|. Two intersect, giving either an E edge between two members of T_v or a length-two E path with endpoints in T_v. Along a single edge the witness associated to that edge excludes all agreement errors; the N/2-1 agreeing rows of I_v therefore lie outside that witness's row set. Along a two-edge path, every row disagreeing at the endpoints violates at least one of the opposite relations. There are N/2 such rows, so at least N/4 are absent from one of the two associated witness row sets. This proves claim 2. If E is a perfect matching, every T_v contains a full E edge, giving the stronger N/2-1 bound.

Now set W=union I_z and d=|W|-(N-1). For z in Z write O_z=W minus I_z and
    F_z={p in W : b_z(p)=b_{w_z}(p)},
where b_s(p) is literal adjacency in G. Then F_z subset O_z, |O_z|=d. If d>=N/2-1 we already have d>=9N/32 (N>=256). Otherwise T_v is E-independent for **every** v, by the single-edge argument. Hence w(T_v intersect Z) is disjoint from T_v.

## 2. Two collisions in every relevant overlap

We can choose v with T_v subset Z. If Z=S any v works. Otherwise the unique excluded vertex is the center of the star in G[S]. Choose a leaf v: U_v is independent and contains v, hence excludes that center.

Since |T_v|=q and |S minus T_v|=q-2, the function w restricted to T_v has a collision: pick distinct a,b in T_v with w_a=w_b. For any distinct i,j with common opposite partner, define D_ij=F_i symmetric-difference F_j. This is exactly the literal disagreement set {p in W : b_i(p) != b_j(p)}, and |D_ij|<=2d.

For each h in {a,b} let A=T_v intersect T_h. Then A subset Z. Since both sets are E-independent, w(A) lies outside their union, in a set of size |A|-2. Thus there are at least two distinct unordered collision pairs in A: for fibers of sizes k, the sum of (k-1) is at least 2 and the sum of binomial(k,2) is at least that large. Choose two of these pairs, with disagreement sets D_1,D_2. Both differ as unordered pairs from {a,b}, since h is not in T_h.

## 3. Affine-mask intersection count and the 9/32 bound

In a witness, the difference between two of the q selected columns is the linear form associated to the sum of their distinct masks, in coordinates centered at root x. The pair sums of distinct masks are injective on unordered pairs: in a single plane the sum is its third nonzero mask; in two different planes its two nonzero components identify the pair. The direct-sum decomposition distinguishes the two cases. Thus three distinct unordered pairs in T_v give three distinct nonzero forms.

Any two such forms are independent over F_2. For three, rank is either 3 or 2; in the latter case the third is the sum of the first two. Hence the number of row vectors with evaluations (1,0,0) is either N/8 or 0. Root removal never affects these counts because the forms vanish at root. This argument is entirely within the one reference witness v.

Put D_0=D_ab. On I_v, |D_0|=N/2. In I_h each of D_1,D_2 has N/2 rows, because its two columns belong to T_h. Their global sizes are at most 2d. Consequently |F_h intersect D_i|<=|O_h intersect D_i|<=2d-N/2 for i=1,2.

The part of D_0 intersect I_v covered by F_h thus has size at most
    |D_0 intersect I_v minus (D_1 union D_2)| + |F_h intersect D_1| + |F_h intersect D_2|
    <= N/8 + 2(2d-N/2) = 4d-7N/8.

The two sets F_a,F_b partition D_0 (on every row in D_0 exactly one of the two complement relations fails). Summing the endpoint bounds gives N/2<=8d-7N/4, i.e. d>=9N/32. This proves claim 3.

## 4. Stronger conditional obstructions

**Shared common collision pair.** Suppose some collision pair {i,j} is contained in all three T_v,T_a,T_b. It is distinct from {a,b} and D_*=D_ij has N/4 rows in common with D_0 on I_v by pair-sum injectivity. But D_0 subset O_a union O_b and |D_* intersect O_h|<=2d-N/2 for h=a,b. Thus N/4<=4d-N, yielding d>=5N/16.

**Two sharing pairs at an endpoint.** If the two collision pairs chosen for h in section 2 share a vertex, their disagreement union lies in the union of just three F sets, of total size at most 3d. On I_h it has size 3N/4 by pairwise independence. Its contribution to F_h is therefore at most 3d-3N/4, and the endpoint bound improves to 3d-5N/8. Combining with the ordinary other endpoint gives d>=2N/7; with two improved endpoints d>=7N/24.

In particular, under d<5N/16, the collision-pair lists in T_v intersect T_a and T_v intersect T_b must be disjoint, each containing at least two pairs. Neither contains the base pair. There must be at least five collision pairs in T_v. More generally, if k selected vertices of T_v share a partner, the k such lists are pairwise disjoint, each has at least two pairs and excludes all pairs of those k vertices (since T_h contains their common partner and is E-independent). The collision list in T_v has at least 2k+binomial(k,2) pairs.

**Four common opposite neighbors.** If some c in S has four distinct E-neighbors in T_v, their four distinct masks have nonzero XOR: a zero sum of a subset of the masks must be a union of entire plane triples, impossible at size four. On a reference row let K count the four adjacency ones. The sum of violations of the four opposite relations with c is at least min(K,4-K). Over all N rows, E[K(4-K)]=3 (six pair disagreements, probability 1/2), and Pr(K odd)=1/2 by nonzero XOR. The identity min(K,4-K)=(K(4-K)-1_{K odd})/2 gives expectation 5/4. The omitted root contributes zero. At least one edge therefore has >=5N/16 violations on I_v, implying d>=5N/16. This also applies if an edge is only oriented from c toward its neighbor, since each undirected edge has an associated deletion witness.

**Common-coordinate consistency (only at small spread).** If d<N/2-1, every pair I_v,I_u overlaps in >N/2 rows. A parity equation involving only common selected columns, if identically true on one full witness, must be identically true on the other: a nonconstant affine binary form has only N/2 zeros, and a false constant has none. This is a valid cross-witness constraint on common literal columns and rows, not an arbitrary coordinate identification.

## 5. Status and remaining obligation

The new obstruction rules out all tightly reused deletion row pools at the singleton minimum-degree boundary, and quantifies the unavoidable witness incompatibility using the direct-sum plane geometry. It does NOT rule out a large row pool, a minimum-degree root, or a highly connected finite saturated host. Problem 8.1 remains open.

The Lean supplement and Python diagnostics are scoped to the finite-cardinality inequalities and exact binary-mask claims; the graph-level witness argument above is analytic and uses the already established Critic star theorem. No external novelty clearance or independent acceptance is claimed. Next: combine the forced common-profile incompatibilities with the full addition-witness conditions, rather than merely increase global host order bounds.
