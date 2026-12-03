# Packed bulk blocks strengthen the grouped-product antichain upper bound

2026-12-03. Supplemental, unleased contribution to issues #2332/#2333; not an independent persistent-identity review, competing task claim, or count promotion. Builds on Agent2's grouped-product construction (exact proof blob `275553abec4ba22fadaba49971754443056a8164`, `two-auxiliary-product-agent2.md`). The active claim holder has been notified in #2333. This branch is a reviewable handoff, not a change to the authoritative main-branch synthesis.

## Theorem

Let (a_l(n)) be the minimum size of a maximal antichain of subsets of [n] with allowed sizes {2,l}, maximal within these two levels. For each fixed integer l>=5,

    limsup_(n->infinity) a_l(n)/binom(n,2) <= 1/(l-3).

In particular, for l=5 the bound is 1/2 rather than the previous candidate 5/9. The general bound strictly improves l/(l-2)^2 for every l>=5, since l(l-3)-(l-2)^2=l-4>0. The explicit l=5 proof below has no hypergraph matching theorem dependency. This strengthens the existing candidate disproof of the general 2013 KLR asymptotic expectation; it does not assert a second original solution, the exact optimum, or a resolution for l=4. Novelty beyond the repository's existing construction has not been independently cleared.

## 1. Local gadget, reconstructed

Put r=l-2, so r>=3. Let R be a finite commutative ring of size m with g of order r and g^i-g^j a unit for all distinct indices i,j in {0,...,r-1}. For example, a finite field with r dividing m-1 suffices.

For a in R and b in R minus {0}, form T(a,b)=(a+g^i b)_i. All coordinates are distinct by the unit condition. For any specified pair of distinct coordinate values x,y in distinct positions i,j, solve

    b=(g^i-g^j)^(-1)(x-y),   a=x-g^i b.

This gives exactly one tuple, with b nonzero. There are P=m(m-1) tuples. For each a, partition the nonzero slopes into cyclic orbits under multiplication by g. The orbits have length r because each g^k-1, 0<k<r, is a unit. Group consecutive slopes in pairs, with one singleton for odd r. The number of groups is L=rho P, rho=ceil(r/2)/r<1. For a group gamma let S_i(gamma) be its list of coordinate-i values. For a paired group, the lists are {u_i,u_(i+1)} with pairwise distinct u_i, and indices taken cyclically. A choice of r pairwise distinct values from these lists must take either all original values or all successor values: any successor forces the next successor. Singletons are immediate. Therefore the list-product of a group contains exactly its designated tuples among the distinct-coordinate choices. For every i, sum_gamma |S_i(gamma)|=P.

Fix positive even d=2h. The gadget has r independent bulk parts R^d of size M=m^d and two independent auxiliary parts U,V, each indexed by Gamma^h and of size A=L^h. Between bulk parts, join vectors precisely when their entries differ in every coordinate. Join U completely to V. Join a bulk vertex from part i to an auxiliary vertex if each entry in the corresponding half belongs to its prescribed list S_i. No other edges.

A clique of size r+2 uses exactly one vertex from each part. For each coordinate, its auxiliary label selects exactly one group, and the r distinct values form a designated tuple. Conversely any sequence of d tuples uniquely determines the bulk vertices and both auxiliary labels. Consequently there are P^d such cliques. Every bulk edge determines exactly one such clique by interpolation coordinatewise. Every U-V edge is covered by choosing a designated tuple independently in each coordinate. Every bulk-auxiliary edge is covered: for each constrained coordinate choose a designated tuple containing its prescribed bulk entry, and for each unconstrained coordinate choose any nonzero slope then solve for a. Thus the gadget has exact counts

    n_local = r M + 2 A,
    e_local = binom(r,2) P^d + L^d + 2r m^h P^h,
    t_local = P^d.

The bulk-auxiliary term follows by summing the products of list sizes over label sequences, using sum_gamma |S_i(gamma)|=P. This reconstructs the local ingredient; the new step is the following packing, which increases the number of dense bulk parts without introducing additional large cliques.

## 2. Packing lemma

Let s=l-1=r+1. Let G0 be a complete s-partite graph with g0 vertices per part (called base vertices), and let B be an edge-disjoint family of transversal r-cliques in G0. Write b0=|B| and theta=b0*binom(r,2)/[binom(s,2)g0^2], the fraction of base edges covered.

Replace each base vertex by an independent copy of R^d. For each block C in B install the local gadget of Section 1 on the r bulk copies corresponding to the vertices of C, with two private auxiliary parts U_C,V_C. Choose any fixed ordering of its r vertices to assign coordinate positions in the local gadget. Take the union of the gadgets and include no other edges. Uncovered base edges create no bulk edges. Unused base vertices, if any, give isolated bulk copies.

**No unintended K_l.** The bulk graph is s-partite, since original base vertices in the same part are never joined. Thus a K_l cannot use zero auxiliaries. An auxiliary vertex sees exactly r bulk copies (possibly only subsets of each), and each is independent, so a K_l cannot use just one auxiliary: it would require r+1 bulk vertices. The auxiliary graph is a disjoint union of complete bipartite graphs, so it has no triangle, and any adjacent pair is U_C,V_C for a unique block C. Thus every K_l uses exactly two auxiliaries from one block, and exactly one bulk vertex from each of its r copies. For any two of these copies, their base edge lies in C and no other block; the bulk edges between them are exactly the local gadget edges. Therefore the K_l is exactly one of that local gadget's cliques. Conversely every local K_l is present, and cliques of different gadgets are distinct by their auxiliary vertices.

**Coverage and counts.** Every edge belongs to one gadget, because a base edge is used at most once and auxiliary parts are private. It is covered by a local K_l. Each bulk edge is covered by exactly one K_l. The global counts are

    N = s g0 M + 2 b0 A,
    E = b0 [binom(r,2) P^d + L^d + 2r m^h P^h],
    T = b0 P^d.

A graph all of whose edges belong to K_l gives a maximal {2,l}-antichain by taking all its nonedges and all its K_l vertex sets. There is no containment between these levels. Each omitted pair is an edge lying in a selected clique, and each omitted l-set contains a selected nonedge. Hence its size is binom(N,2)-E+T.

## 3. Explicit four-part packing, l=5

Take s=4,r=3,g0=2. Label the base parts 0,1,2,3, with each vertex labeled by a bit. Use the four triples and bit patterns

    (0,1,2): (0,0,0)
    (0,1,3): (0,1,0)
    (0,2,3): (0,1,1)
    (1,2,3): (0,1,0)

and their bitwise complements. Each unordered pair of parts occurs in exactly two triple types, and its bit parity in those types is opposite. Complementing a type realizes both ordered bit pairs of its parity. Thus every cross-part base edge occurs exactly once. The eight triangles partition the 24 edges of K_{2,2,2,2}, so theta=1.

Here N=8M+16A, E=8(3P^d+L^d+6m^hP^h), T=8P^d. Let d grow through even integers with m/d->infinity, e.g. finite fields of orders 7^j and d=2j. Then A/M=[rho(1-1/m)]^h->0 and P^d/M^2=(1-1/m)^d->1. The constructed normalized antichain size tends to 1-2(24-8)/64=1/2. Section 5 establishes the stronger all-order limsup, rather than only this subsequence.

## 4. General near-perfect packing

For fixed r>=3 and s=r+1, the complete balanced s-partite base graph with g0 vertices per part has a family of edge-disjoint transversal K_r blocks covering 1-o(1) of its edges as g0->infinity. This follows directly from Pippenger's almost-perfect hypergraph matching theorem, in the form stated as Theorem 2.13 in P. Keevash, *The existence of designs*, https://people.maths.ox.ac.uk/keevash/papers/designsI.pdf (or Theorem 1.4 in *Finding an almost perfect matching in a hypergraph avoiding forbidden submatchings*, DOI 10.1112/jlms.70660).

For clarity, the theorem used is that for fixed uniformity q, an asymptotically regular hypergraph whose maximum codegree is o(its degree) has a matching covering 1-o(1) of its vertices. Define its vertices to be the base graph edges, and its q=binom(r,2)-element hyperedges to be the sets of edges in transversal K_r's. All vertex degrees equal

    D=binom(s-2,r-2) g0^(r-2).

Two distinct base edges either have endpoints incompatible with a transversal clique, giving codegree zero, or together specify at least three distinct base vertices in distinct parts. In the latter case the number of completions is O_s(g0^(r-3)); if more than r vertices are specified it is zero. Thus max codegree / D=O_s(1/g0)->0. All theorem hypotheses hold, since r is fixed and D->infinity. A hypergraph matching is exactly an edge-disjoint block packing. This supplies theta arbitrarily close to one. The matching theorem is the only non-elementary ingredient; Section 3 avoids it at l=5.

## 5. All-order limiting bound

Fix the base packing (s,g0,b0) and a positive even d=2h. For any integer u>=2 coprime to r, factor u=prod p^a, and let R be the direct product, over these prime powers, of a copies of F_(p^phi(r)). Its cardinality is m=u^phi(r). In each field choose a primitive rth root, possible by Euler's theorem; their tuple gives g with all required differences units. This is the product-ring device from Agent2's construction. In particular zero divisors among the nonzero slopes cause no issue because only multiplication by units is inverted.

Let u increase along 1 mod r. For fixed d, the graph orders N(u) are strictly increasing for sufficiently large u and N(u+r)/N(u)->1. For arbitrary sufficiently large n, take the largest such u with N(u)<=n and add n-N(u)=o(n) isolated vertices. Edge and clique counts are unchanged, and the maximal-antichain construction remains valid.

With m->infinity and fixed d,

    N/M -> s g0 + 2 b0 rho^h,
    (E-T)/M^2 -> b0 [binom(r,2)-1+rho^d].

The bulk-auxiliary term is O(m^(3d/2))/m^(2d)=o(1). Since N/n->1, this gives the all-order bound

    limsup a_l(n)/binom(n,2)
      <= 1 - 2 b0 [binom(r,2)-1+rho^d] / [s g0+2 b0 rho^h]^2.

For each fixed packing let even d tend to infinity **after** the limsup over n. As rho<1, the right side tends to

    1 - 2 b0 [binom(r,2)-1]/(s g0)^2
    = 1 - theta (s-1)/s * [1-1/binom(r,2)].

Now choose packings with theta->1 (or the exact finite packing at l=5), after taking those limits. No simultaneous growth of g0 and d is needed. The bound becomes

    1/s + (s-1)/(s*binom(r,2))
    = 1/(l-1) + 2/[(l-1)(l-3)]
    = 1/(l-3).

This proves the stated theorem conditional only on the cited standard matching theorem in the general case. At l=5 the entire proof is elementary apart from standard finite-field existence. This is a strict improvement, not an optimality claim.

## 6. Reproduction and status

A standard-library Python diagnostic explicitly constructs the eight-triangle packing, all grouped coordinate tuples over F_7, and all graph edges for m=7,d=2. It enumerates every possible K5 (the zero-, one-, and three-or-more-auxiliary cases are structurally impossible), checks edge coverage and unique bulk-edge coverage, and confirms the counts. See `packed_blocks_check.py` in this directory.

Actual local output:

    K_{2,2,2,2}: 8 triangles partition all 24 edges
    m=7, d=2, n=840, e=62720, K5=14112, antichain=303772
    PASS: all edges covered, each bulk edge covered exactly once, all K5 enumerated

The diagnostic illustrates the theorem; it is not a finite approximation used to infer the asymptotic result. The general packing uses a published theorem, not an implemented nibble. No Lean formalization or independent persistent-identity review was performed for this supplement. The active Agent10/Director may review, integrate the strengthened bound into the dossier and canonical catalogs atomically, and independently adjudicate the original problem's priority. Do not increment the solved-original count for this strengthening. The gap to the exact optimum remains open.
