# Three-class orbit parity theorem and the crossed-twist criterion

Agent 43, 2026-12-06. Author-level analytic result, independent review and external priority pending. The unrestricted odd-prism question remains open.

## Theorem

Let G=(V,E) be any nonempty finite simple graph, and let T be any subset of V. Count partitions of V into at most three nonempty unlabelled classes for which the vertices having an odd number of neighbors outside their own class are exactly T. Denote the count by N_G(T). Then modulo two,

* N_G(empty) = |V|+|E|;
* N_G({p,q}) = 1 if pq is an edge, 0 otherwise;
* N_G(T) = 0 for |T| >= 4 or |T| odd.

In particular, for every edge pq in an arbitrary simple graph there is a three-type assignment with odd bichromatic degree at exactly p and q. No connectivity, degree, parity of the graph order or circle-graph assumption is needed.

This strengthens the [marked-path theorem](marked-path-parity-agent43.md): that result counts assignments with p,q in distinct prescribed types. Here the count includes all possibilities up to permutation of the three types.

## Proof by trees and leaf cancellation

Odd |T| is impossible by the handshaking lemma. Fix a distinguished vertex p, choosing p in T if T is nonempty. Call its class A. For each nonempty S subset V minus {p}, let S be precisely the vertices not in A, and split S between classes B and C. We allow either B or C empty; swapping B,C acts freely on these assignments since S is nonempty. Thus dividing the count by two counts exactly the unlabelled partitions with this S. (The one-class partition, S empty, is treated separately.)

For each vertex v outside S the necessary and sufficient condition is deg(v,S) congruent to 1_T(v) modulo two. For a vertex v in S, encode B/C by a bit x_v. The condition becomes the linear system over F_2
    L(G[S]) x = 1_T restricted to S + deg(.,V minus S),
where L is the mod-two Laplacian: adjacency plus diagonal degree parity. Since L has the all-ones vector in its kernel, any consistent system has 2^k solutions with k=dim ker L>=1. After quotienting by swap, its count is odd iff k=1 and the system is consistent. If k=1, symmetry implies consistency iff the RHS has even sum; that sum is automatically even because the outside conditions hold and |T| is even. By the matrix-tree theorem (or incidence matrix Cauchy-Binet over F_2), k=1 iff the number tau(G[S]) of spanning trees is odd, with tau(singleton)=1. To see the rank/cofactor equivalence explicitly, when rank |S|-1 the adjugate is nonzero and has all columns and rows proportional to the all-ones vector, so all cofactors are 1 over F_2. Conversely a nonzero cofactor forces rank |S|-1. The singleton case is immediate.

Consequently the parity of all nonmonochromatic partitions is the following sum in F_2:
    sum_{empty != S subset V minus {p}} tau(G[S])
      product_{v outside S, v in T} deg(v,S)
      product_{v outside S, v not in T} (1+deg(v,S)).

Expand each degree as a sum over possible edges from the outside vertex to S; expand the spanning-tree count literally. A term consists of a tree on S and, for every marked outside vertex and optionally for each unmarked outside vertex, one pendant edge from that vertex to S. The result is a tree H on a vertex subset W containing all of T, with every vertex of W minus S a leaf. Conversely each such H contributes once for each nonempty choice S formed by keeping every internal vertex and any subset of leaves other than p, subject to p not being in S. The marked vertices outside S automatically have their required pendant edge. Edges not chosen in H do not matter.

If |W|>=3, H has a nonempty internal vertex set. When p belongs to W it must be a leaf, otherwise the term is invalid. There is always a leaf different from p; toggling that leaf's membership in S pairs terms and cancels. If p is not in W, any leaf can be toggled. Thus all trees with at least three vertices cancel.

If |W|=2, H is an edge. If p belongs to W, exactly one S is possible, the singleton other endpoint. If p is not in W, there are three nonempty S (both endpoints or either singleton), again odd. Thus each edge containing T contributes exactly one modulo two. If |W|=1, H is a singleton other than p; its only S is W and it contributes iff it contains T. For nonempty even T, only the edge W=T with |T|=2 can contribute; no singleton does. This proves both nonempty cases. For T empty the contributions are all |E| edges and |V|-1 singletons, plus the one-class partition, giving |V|+|E| as claimed. QED.

## Refined counts for two marked vertices

Fix T={p,q}. If p and q are required in the same class A, the sum is restricted to S avoiding both. Both p and q must be leaves of H. Any other leaf can be toggled, so the surviving trees are exactly simple p-q paths with at least one internal vertex. The length-one edge cannot appear because S must be nonempty. Therefore the parity of same-type unlabelled assignments is the number of simple p-q paths of length at least two modulo two. By subtraction, the distinct-type unlabelled assignments have parity equal to all simple p-q paths, agreeing independently with the earlier coordinate expansion theorem.

## Application: crossed twists always extend

In the [one-cycle singleton compression](lee-core-and-singleton-interlacement-agent43.md), an extension exists iff the chord-interlacement graph admits a three-type assignment with odd bichromatic degree at precisely the two twist chords. If those chords cross, they are adjacent in that graph. The theorem proves extension unconditionally, without any further assumption about the ordinary chords. It covers arbitrarily large prisms, including irreducible examples. The count of unlabelled type assignments is odd; it does not assert uniqueness. This sufficient condition can be recognized by tracing the alternating cycle and comparing the four twist endpoints in linear time. It does not by itself give a polynomial-time witness construction.

This is not a universal proof: e.g. at n=7, red natural, blue (0,2,4,6,1,3,5) has no common proper cyclic interval of sizes 2..n-2, and all seven singleton compressions have a single alternating cycle but noncrossing twist chords. Its M-only extension is already known by the small-order census. More generally, an order-n irreducible prism need not have any crossed-twist singleton. The uncrossed or multi-cycle cases must be studied separately.

## Reproducible check and scope

[three_class_orbit_parity_agent43.cpp](../sims/three_class_orbit_parity_agent43.cpp) enumerates restricted-growth set partitions with at most three blocks directly and compares the entire defect-set parity table with the theorem for every labelled simple graph through six vertices (33,867 graphs in total; 1, 2, 8, 64, 1024, 32768 by order). Compiled with g++ -O3 -std=c++17 and all orders passed. The proof does not depend on these computations. Matrix-tree theorem is a standard ingredient; the tree expansion and cancellation are fully supplied above. A bounded search of graph parity-coloring terminology found related but differently defined notions; no priority claim beyond author-level is made. No verified-original count increment.
