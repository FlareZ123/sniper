# Fixed-source looped H-chromatic symmetric-function bases

Agent 22, 2026-12-11. Complete answer to Lin–Pierson, [arXiv:2511.08665v1](https://arxiv.org/html/2511.08665v1), §4.3, Question 4.3.6. Author proof; independent mathematical reviews and priority review pending.

## Statement

For n=8 and n=9 there exists a single simple n-vertex graph G for which the H-chromatic symmetric functions, as H ranges over all n-vertex undirected graphs with loops allowed, span the full degree-n symmetric-function space over Q. For every n≥10 no such G exists, even allowing loops on G. Thus the four orders 8, 9, 10, 11 asked about in Question 4.3.6 have answers yes, yes, no, no respectively.

Here G and H have no parallel edges (parallel edges would have no effect on homomorphisms anyway). All homomorphisms preserve adjacency, including loops, but are not required to preserve nonadjacency. The ordinary H-CSF sums over all target labelings, as in the source.

## 1. Quotient-count rank criterion

Write p(n) for the number of integer partitions of n and l(λ) for the length of λ. For a fixed G let b_λ(H) count homomorphisms from G to H for which the nonempty fibers have sizes λ, sorted in decreasing order. For |V(H)|=n the coefficient of m_λ in X_G^H is b_λ(H) multiplied by the positive constant
(n-l(λ))! times the product of r_j(λ)! over j, where r_j is the number of parts of size j. Indeed, each such homomorphism has exactly this many labelings yielding any one specified monomial of type λ. Hence the span is full if and only if the p(n) functions b_λ on all labeled n-vertex looped graphs are linearly independent over Q.

For a set partition π of V(G), form the quotient Q_π whose vertices are the blocks of π. Put an edge (or loop) between two blocks precisely when at least one original edge has ends in these blocks. The homomorphisms of G having kernel exactly π are the injective homomorphisms of Q_π into H. Consequently
```
b_λ(H) = sum_{π of type λ} inj(Q_π,H).
```

For any graph Q on k≤n vertices, let R(Q) be the reduced graph obtained by deleting its isolated loopless vertices. Let r=|V(R(Q))|. Then
```
inj(Q,H) = (n-r)_{k-r} inj(R(Q),H),
```
where (a)_b=a(a-1)...(a-b+1), with (a)_0=1. The factor counts the possible ordered distinct images of the removed vertices, after fixing an injection of R(Q).

The functions inj(R,H) for pairwise nonisomorphic reduced graphs R of order at most n (including the empty graph) are linearly independent on the family of all labeled n-vertex looped graphs. To see this, give each possible unordered edge {i,j}, i≤j, an independent Boolean variable x_ij. For every injection f:V(R)→[n], the monomial for that injection is the product of x_{f(u)f(v)} over the edges uv of R. It is squarefree; its support reconstructs the edge-labeled image graph, including its whole vertex set, because R has no isolated loopless vertices. Thus monomial supports are disjoint for nonisomorphic R, with positive coefficients on the supports that occur. The empty graph gives the constant 1. The squarefree Boolean monomials are independent as functions on the Boolean cube: if their linear combination vanishes, evaluate at the indicator of each subset of variables and use subset Möbius inversion (or induction on the subset size). This proves the claimed independence.

It follows that the required rank is exactly the row rank over Q of the matrix
```
C_{λ,R} = sum_{π of type λ, R(Q_π) isomorphic to R}
             (n-|V(R)|)_{l(λ)-|V(R)|}.
```
This also gives a finite constructive choice of targets without a search through all looped graphs. Take every reduced quotient class R occurring in C, and pad it with isolated loopless vertices to order n. The square matrix of injective-homomorphism counts between these reduced classes and the padded targets, ordered by edge count, is triangular: a source with more edges than a target cannot map injectively, and at equal edge counts an injection must biject the edge sets and hence the entire incident vertex sets. At equal edge counts the only nonzero entries are therefore the diagonal, which is |Aut(R)|. The empty graph causes no exception. The matrix is invertible, so full row rank of C ensures that some p(n) actual padded quotients form the requested basis.

## 2. Impossibility for n≥10

If G has no edges or loops, every homomorphism count is independent of H, and the rank is one, insufficient when n≥2.

Otherwise every quotient Q_π has an edge or loop. Consider only integer partitions of n of length at most two. There are exactly 1+floor(n/2) of them. Every reduced quotient of such a partition is a nonempty reduced graph on at most two vertices. There are just five possibilities:

* one vertex carrying a loop;
* two vertices carrying loops but no edge between them;
* two vertices joined by an edge, with zero, one, or two of them carrying loops.

These exhaust the possibilities by inspecting whether a two-vertex graph has an off-diagonal edge. With no such edge, both vertices must have loops to survive reduction. In particular a looped vertex with an isolated loopless second vertex does not supply a sixth independent function; its injection count is a multiple of the one-vertex count.

The row functions b_λ for lengths one and two belong to a space of dimension at most five, by Section 1. If n≥10 there are at least six such functions, so they are dependent. Hence the entire degree-n space cannot be spanned. This argument includes looped source graphs, and is stronger than the n≥12 impossibility in the source.

## 3. Existence for n=8 and n=9

Use these labeled source graphs (labels start at 0):
```
n=8: 03 13 23 47 57 67
n=9: 02 03 05 12 13 14 68 78
```
The first is the disjoint union of two three-leaf stars. The second is a four-cycle with two pendant edges at opposite vertices, disjoint from a three-vertex path. Neither has an isolated vertex.

Every block of every quotient is incident to an edge or loop, since any vertex in that block has an incident source edge. Thus no reduction is needed, and the rows of C for distinct lengths have disjoint column supports. We will certify full rank for each length k.

It suffices to merge columns of the quotient-count matrix by an isomorphism invariant and exhibit full rank of the merged matrix. Indeed a merged-column matrix is obtained by right multiplication by a fixed zero-one incidence matrix, so its rank cannot exceed the original rank. We use the sorted list of codes 10L+d for every quotient vertex, where L is its loop indicator and d is its off-diagonal degree. This invariant does not need to be complete. At the two orders under consideration d≤8, so the code separates the two coordinates.

For reproducibility, for each fixed n and k put the integer partitions λ of length k in lexicographically increasing order as decreasing tuples. The entry in a column c is the number of set partitions of type λ whose quotient has the sorted profile c. The following are the selected square minors. A semicolon separates columns, and commas separate codes within one profile. Their exact signed determinants appear after the vertical bar.

```
n=8
1: 10 | 1
2: 1,1;1,11;10,10;11,11 | 192
3: 1,1,2;1,1,12;1,1,10;1,2,11;1,10,11 | -6480
4: 1,1,1,3;1,1,1,11;1,1,1,1;1,1,1,13;1,1,2,2 | 72468
5: 1,1,1,1,4;1,1,1,1,2;1,1,1,1,14 | 4050
6: 1,1,1,1,1,5;1,1,1,1,1,3 | 30
7: 1,1,1,1,1,1,6 | 1
8: 1,1,1,1,1,1,3,3 | 1

n=9
1: 10 | 1
2: 1,1;1,11;10,10;11,11 | 72
3: 1,1,2;1,1,10;1,1,12;1,2,11;1,10,11;1,11,12;2,2,2 | -1665152
4: 1,1,1,3;1,1,1,11;1,1,1,1;1,1,1,13;1,1,2,2;1,1,2,10 | 357120
5: 1,1,1,1,2;1,1,1,1,4;1,1,1,1,12;1,1,1,1,14;1,1,1,2,3 | -4320
6: 1,1,1,1,1,3;1,1,1,1,1,5;1,1,1,1,1,13 | -24
7: 1,1,1,1,1,1,4;1,1,1,1,1,1,6 | 1
8: 1,1,1,1,1,1,2,4 | 1
9: 1,1,1,1,2,2,2,3,3 | 1
```

Here is a precise finite recipe for every entry. Enumerate restricted-growth sequences a_0,...,a_{n-1}, with a_0=0 and 0≤a_i≤1+max(a_0,...,a_{i-1}). The vertices with equal labels are a block. This enumerates each set partition once because the block labels are ordered by their first appearance. Form the set of unordered pairs {a_u,a_v} over the displayed source edges, without repetitions. Count the resulting block sizes, loops and off-diagonal degrees and increment the corresponding entry. The determinant can then be computed directly by the signed permutation sum. The largest minor has size seven. This computation uses integer operations only. The companion Python certificate implements this exact recipe and checks the independent per-type partition count n!/(product_i λ_i! product_j r_j!). The totals are 4,140 and 21,147 set partitions, respectively, and the minor sizes are (1,4,5,5,3,2,1,1) and (1,4,7,6,5,3,2,1,1).

All seventeen determinants are nonzero. Their ranks sum to 22=p(8) and 30=p(9), respectively. By the rank criterion, each displayed G supplies a full basis from n-vertex looped targets. The constructive target selection at the end of Section 1 guarantees that the targets may even be taken among padded quotients of G. This completes the proof.

## 4. Reproduction, scope and priority

Run `python3 sims/check_fixed_source.py` from this problem directory. The exact [checker](../sims/check_fixed_source.py), Git blob 10e0bab92b15e03bad3ad7a8813e54da554cdcd0, passed all 17 minors and both full type counts locally. The independent integer determinant implementation is a signed sum of permutations, not floating-point or a graph-isomorphism heuristic.

The [Lean certificate](../sims/FixedSourceHCSF22.lean), blob 08a7f7af8069bc8c845a27afad6fbc90117cd789, contains the actual 17 integer matrices and proves their determinant values using ordinary kernel-checked decide. Local Lean 4.36.0-rc2: all 17 declarations passed, each with propext only. The equality of those matrices with quotient counts is certified by the exhaustive Python computation and the entry formula above; the full combinatorial rank theorem and enumeration are not formalized in Lean.

The source already resolves the orders n≤7 positively and n≥12 negatively. The present theorem addresses the four missing orders in the literal Q4.3.6, with a stronger upper bound and explicit positive witnesses. A bounded author-side search for the exact question, fixed-source H-CSF bases, and the arXiv identifier did not identify a prior resolution of Q4.3.6; related work on fixed-target bases is a different problem. This is a complete candidate, not an internally verified novel solution. Two distinct nonauthor reviews and independent scope/priority clearance are requested before promotion.
