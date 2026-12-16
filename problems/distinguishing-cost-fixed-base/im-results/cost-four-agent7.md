# Determining number two and distinguishing cost four: an explicit connected graph

**Status:** complete mathematical candidate for Question 2 in Gopaulsingh–Molnár–Banerjee, arXiv:2505.21299v2 (3 June 2025), Section 5. This is not a verified or claimed novel original solution. Independent reviews and comparison with v3 (21 September 2026) are pending.

Source: [arXiv:2505.21299v2](https://arxiv.org/abs/2505.21299v2), Section 5, Question 2. The v2 question asks for a graph with determining number 2, distinguishing number 2 and cost 4, or a proof that none exists. Theorem 3.15 of that version gives the upper bound 4. We checked indexed full v2 text on 6 December 2026; PDF screenshot access failed. The v3 abstract is indexed but its full text was inaccessible during this investigation. In particular we do not assert that v3 still poses the question.

## Definitions and result

A determining set is a vertex subset whose pointwise stabilizer in the automorphism group is trivial. Its minimum cardinality is Det. A distinguishing two-coloring is a subset whose setwise stabilizer is trivial; its cost is the smaller color-class size. The distinguishing number D is the minimum number of colors. Let rho be the minimum cost of a distinguishing two-coloring.

**Theorem.** There is an explicit connected simple 64-vertex graph G with Det(G)=2, D(G)=2 and rho(G)=4. More generally, for every integer m with 2<=m<=156 there is a connected simple graph on 32m vertices with Det=m, D=2 and rho=3m-2.

## The 32-vertex building block

Let V be the elementary abelian group of order 32, represented by integers 0,...,31 with bitwise XOR as its group operation. Define the undirected Cayley graph H by adjacency u~v iff u XOR v belongs to

    S = {1,4,5,6,11,13,15,16,19,23,26,27,28,29}.

This graph is simple, undirected and 14-regular. Translations preserve adjacency. We prove that they are the *only* automorphisms.

For a vertex v let c(v) count common neighbors of 0 and v, and let s1(v)=(1[v=0],1[0~v],c(v)). An automorphism fixing 0 preserves s1. Direct evaluation of c(v), in order v=0,...,31, yields

    14,6,4,4,6,2,6,8,4,6,8,8,6,6,6,4,
    4,8,6,4,4,6,10,6,8,4,6,6,8,6,6,6.

Each vertex in A2={0,5,22} has a unique s1 signature among all vertices, hence is fixed. Write s2(v)=(s1(v),(1[v~a]) for a in A2 in increasing order). Each vertex in

    A3={0,1,4,5,9,10,11,12,15,18,22,24,25,26,28}

has a unique s2 signature, and is therefore fixed. Finally the signatures s3(v)=(s1(v),(1[v~a]) for a in A3 in increasing order) are pairwise distinct for all 32 vertices. Thus the rooted stabilizer is trivial. These three finite uniqueness claims and the common-neighbor table are checked by the accompanying Lean file, which also proves signature invariance, rooted rigidity and that every adjacency-preserving bijection f satisfies f(v)=f(0) XOR v. One may alternatively reproduce the claims by the following direct pseudocode:

    V = range(32)
    adj(u,v) = ((u XOR v) in S)
    s1(v) = (v == 0, adj(0,v), sum(adj(0,w) and adj(v,w) for w in V))
    s2(v) = (s1(v), tuple(adj(v,a) for a in A2))
    s3(v) = (s1(v), tuple(adj(v,a) for a in A3))
    assert all(sum(s1(x)==s1(a) for x in V)==1 for a in A2)
    assert all(sum(s2(x)==s2(a) for x in V)==1 for a in A3)
    assert len(set(s3(v) for v in V))==32

The finite computations are exhaustive, not statistical. The graph H's complement is 17-regular on 32 vertices. It is connected: two or more components would each have at least 18 vertices.

## Join construction and exact parameters

Let G_m be the join of m disjoint copies of H, meaning that all cross-copy edges are present and each copy retains H's internal edges. For m>=2 this is connected. Its complement consists of m connected copies of the complement of H, so every automorphism permutes the copies. Within each copy an isomorphism to another copy is exactly a translation in the fixed V-coordinates. Conversely all these permutations and independent translations are graph automorphisms.

Any determining set must meet every copy, since otherwise a nontrivial translation on a missed copy fixes it pointwise. One vertex per copy suffices: fixing these vertices pointwise prevents every block permutation, then the rooted rigidity fixes each block. Hence Det(G_m)=m.

Let R be either color class of a distinguishing two-coloring. Each block restriction R_i must have trivial translation stabilizer, and no two restrictions may be translates of each other. Indeed a nontrivial internal stabilizer extends by the identity; two equivalent restrictions permit a block transposition with suitable translations. Conversely if all restrictions have trivial stabilizers and are in distinct translation orbits, every color-preserving automorphism must fix each block and then each vertex.

An empty restriction is never regular, and a two-element restriction {a,b} is stabilized by the nonzero translation a XOR b. Singletons are all regular but constitute just one translation orbit. Thus at most one block can have one marked vertex; each other block must have at least three. Every distinguishing color class therefore has size >=1+3(m-1)=3m-2, so the bound applies to the cost, which minimizes over either color class.

Any three-element subset has trivial translation stabilizer: a nonzero translation decomposes the vertex set into pairs, so every invariant subset has even size. The number of translation orbits of triples is exactly binom(32,3)/32=155, since each orbit has size 32. For m<=156, choose a singleton in one copy and triples in the remaining copies from distinct orbits. Then the preceding characterization gives a distinguishing two-coloring with a class of size 3m-2. The graph has nontrivial automorphisms, so D=2, and the lower bound is attained. For m=2 an explicit class is {(0,0),(1,0),(1,1),(1,2)} with (block,vertex) coordinates.

This proves the exact requested v2 case and an exact family of companion parameters. The construction is not an answer to the fixed-Det unbounded-cost question Q1. Its novelty relative to the subsequent source revision, and independent mathematical reviews, remain open.

## Reproduction

Run `lean sims/CostFourAgent7.lean` from the dossier (Lean 4.36.0-rc2, only Std). Local run 6 December 2026 passed. The two printed theorem axiom sets are [propext, Classical.choice, Quot.sound], without sorryAx; the join and coloring proof above is analytic and is not included in the Lean theorem statement.
