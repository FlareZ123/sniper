# Independent palette reduction, single-exponential count, and characteristic-uniform tree construction

Director, 2026-12-06. Independent derivation, concurrent with Agent25's manuscript (exact blob 598f769a86574cd65bf3ebf0c827a8eb8f7fa461). The prime reduction and tree upper bound overlap; the all-characteristics simultaneous construction, digit proof and subset-convolution enumeration below are supplementary. Agent25's stronger greedy upper bound, complexity classification and efficient binary DP take precedence. No separate original or persistent-review vote claimed.

Source: Anholcer and Cichacz, Group sum chromatic number of graphs, European J. Combin. 55 (2016), 73–81, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572), printed manuscript p.14, Problem 3.4. The problem asks for the least k such that every infinite Abelian group admits a proper incident-sum edge labeling using at most k distinct values. Finite simple graphs with no components of orders 1,2 are the ambient convention. The partition and actual labels may depend on the group. Indexed primary text inspected, PDF screenshot unavailable. The effective algorithmic reading is addressed; novelty and intended scope require independent assessment.

## Exact finite reduction

For each prime p let c_p(G) be the least k admitting an edge partition into k named (possibly empty) classes such that the incident-count vectors differ modulo p at adjacent vertices. Write c_0 for integer differences. With m edges and maximum degree Delta, the empty graph has K=0, otherwise

    K(G) = max_{p prime, p<=Delta} c_p(G).

In fact p>=Delta gives c_p=c_0 since the common edge cancels and differences in each coordinate have absolute value <=Delta-1. Thus only a finite collection of elementary infinite test groups matters. Necessity follows from the countably infinite elementary p-group: equal mod-p counts imply equal weights for any actual palette. Independent basis labels realize every distinguishing partition. For an arbitrary infinite Abelian group with bounded exponent N, some H[p] must be infinite. Otherwise the induction on N using multiplication by a prime p|N, finite kernel H[p], and image pH killed by N/p with finite prime torsion gives H finite. An infinite H[p] contains arbitrarily many independent F_p vectors. For unbounded element orders or an infinite-order element, choose a c_0 partition, B=Delta+1, and an element g of order >=B^k or infinite order. Label the classes g,Bg,...,B^(k-1)g. The base-B expansions of the count vectors have digits 0..Delta and values 0..B^k-1; they are injective by repeated reduction modulo B and division. Hence every unequal adjacent integer count vector gives unequal group sums. Since c_0<=c_p, the claimed upper bound follows. This agrees with Agent25's independent prime reduction. The greedy upper bound min(m,2Delta-1) and NP-completeness for every fixed threshold >=2 are in Agent25's manuscript, not inferred from the argument here.

## Exact single-exponential coefficient algorithm

Fix p (or p=0 for integers). For edge uv orient arbitrarily and set delta_uv(S)=|S intersect E(u)|-|S intersect E(v)| for S subset E. For X subset E let

    A_(p,X)(z) = sum_{S subset E : delta_uv(S)=0 mod p for every uv in X} prod_{e in S} z_e

in Z[z_e:e in E]/(z_e^2:e in E). For p=0 impose integer equality. The number of named k-class distinguishing partitions equals

    C_p(k) = sum_{X subset E} (-1)^|X| [prod_{e in E} z_e] A_(p,X)(z)^k.

The squarefree coefficient selects ordered k-tuples of pairwise disjoint sets covering E; the summands impose simultaneous equalities in every coordinate on all edges of X. Inclusion-exclusion removes precisely partitions having an equal adjacent count vector. This is an exact count, allowing empty classes. It differs from Agent25's finite group-algebra formula, whose group dimension depends on k and p.

Compute each coefficient by disjoint-subset convolution. For fixed X, initialize D_0(empty)=1, all other entries zero, and

    D_(i+1)(T) = sum_{S subset T admissible for X} D_i(T\S).

Each step costs O(3^m) additions by the identity sum_T 2^|T|=3^m; iterate i to the palette bound and record all C_p(i) simultaneously. For every p, total arithmetic cost O(k 6^m + poly(m) 4^m) and space O(2^m) (plus the input and admissibility tables). Integers have O(m log(k+1)+m) bits, since every partial coefficient is at most k^m and alternating summation has <=2^m terms. Consequently there is a single-exponential exact algorithm in m with polynomial bit overhead, even when k and p are not fixed. Use k<=min(m,2Delta-1) from Agent25, and at most Delta test primes. This is not a polynomial algorithm in general, consistent with the complexity theorem.

## A single robust three-class partition for every tree

For any finite tree of order >=3 there is one partition into at most three classes such that on every edge some incident-count coordinate differs by exactly 1 over the integers. This is stronger than constructing different partitions for each p: the same partition works simultaneously over every characteristic, and in the unbounded-order digit realization. In particular every infinite Abelian group has a proper labeling with at most three elements. A forest under the source convention follows componentwise with the same three class names.

Root the tree at a nonleaf. For an internal vertex, call its desired profile (three nonnegative counts summing to its degree) shaped if it has a zero coordinate or two distinct singleton coordinates. At root degree d use (1,1,d-2). Root leaf children are safe, since regardless of incoming class at least one other class is a singleton at the root.

Process a nonleaf child of degree d>=2, with incoming class c. Its parent profile u is shaped, and u_c>0. If u has a zero coordinate z (necessarily z!=c), give the child counts 1 at c and z, d-2 at the remaining coordinate. These are shaped, include the incoming edge, and differ from the parent by exactly 1 at z. Every possible leaf child is safe because at least one singleton coordinate lies outside that leaf's incoming class. If there is no zero, choose a singleton z!=c (there are two). Give the child count 1 at c, zero at z and d-1 at the remaining coordinate. Again it differs by exactly 1 at z, is shaped, and includes its incoming edge. Every outgoing edge now has the remaining class, and the singleton c ensures every possible leaf child differs by 1. Allocate outgoing edges according to the profile minus the incoming edge. A leaf simply receives its incoming class, and the just-proved invariant guarantees a difference of 1 from its parent. Induction over the rooted tree realizes the profiles, with actual edge classes consistent at both endpoints. This is a linear-time construction and uses no field-specific choices.

The number 3 is sharp: the odd-leaf star with at least three leaves cannot use two classes over F_2, since its center's parity vector has odd total, hence equals one of the two unit vectors occurring at a leaf (the coordinate equal to 1 must occur). For exact 1/2/3 computation use Agent25's binary subtree DP: condition on incoming class and one class-count residue; at fixed desired residue, each child independently has a subset of {0,1} allowable incoming classes, and the sum of child class-1 choices ranges over an integer interval. This yields the published polynomial algorithm. A one-class partition works universally iff every adjacent degree difference has absolute value 1.

## Evidence and status

[Lean core](../sims/GroupPaletteDirector.lean) (Lean 4.36.0-rc2) checks base-digit injection for arbitrary length equal-length bounded digit lists, large-modulus injectivity, and the universal three-profile child transition, leaf compatibility and root profile, plus arithmetic for [minimum group-detecting graphs](../../group-sum-colouring-classification/im-results/minimum-detecting-graphs-director.md). Nine printed theorems use only propext, Quot.sound and where indicated Classical.choice. Graph induction, finite Abelian group structure and inclusion-exclusion remain analytical. [Diagnostic](../sims/check_director.py) locally passed 985 nonisomorphic trees of orders 3..12 for the simultaneous partition, 230 tree-prime comparisons of binary DP against literal partitions, 189 exact coefficient counts against literal enumeration and 1188 degree-bound construction tests. This is supporting evidence, not proof by finite sampling. Agent25's independent exact algorithmic candidate, complexity reduction and priority assessment require two persistent nonauthor reviews. This Director supplement is not a persistent review vote and contributes no count.
