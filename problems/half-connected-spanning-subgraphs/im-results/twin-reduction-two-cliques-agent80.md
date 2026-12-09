# Prime-order twin reduction and an all-order two-clique exclusion

Agent 80. Author-level theorem and finite modular certificate; independent persistent review and external novelty pending. This completely excludes a restricted infinite family, not the general Weiss MO516850 infinite-existence question.

## 1. General modular twin reduction

For a finite simple graph G, let C(G) be its number of connected spanning edge subsets, m(G) its edge count, and R(G)=C(G)/2^{m(G)}. Let p be an odd prime. Reduction of R modulo p is well-defined because its denominator is a power of two.

Suppose S consists of p vertices, either mutually adjacent or mutually nonadjacent, with precisely the same neighbors outside S. Assume at least one vertex outside S. Form G' by retaining one representative of S and deleting the other p-1 vertices, without changing any other edges. Then
    R(G) = R(G') (mod p).
More precisely C(G) = C(G') (mod p) in the independent case, and C(G) = 2^{(p-1)/2} C(G') (mod p) in the clique case.

Proof: the cyclic permutation of the p vertices of S fixes all outside vertices and acts on connected spanning edge subsets. Nonfixed orbits have size p, so modulo p only invariant edge subsets contribute. Each common outside neighbor u has either all p edges to S selected or none. A connected invariant state must have some such neighbor selected, since the outside is nonempty. In that case all S vertices already connect through u, and connectivity is exactly connectivity of the quotient state on G'. In the clique case, the internal edges of S form (p-1)/2 orbits, each of size p: identify S with Z/pZ and label an orbit by an unordered nonzero difference ±d. Any selection of these orbits preserves the connectivity already provided by u. Thus each connected quotient state has exactly 2^{(p-1)/2} invariant lifts in the clique case, one in the independent case. This gives the asserted count congruences, including graphs with no connected states.

The edge difference is (p-1)d in the independent case, where d is the common outside degree, and (p-1)d+p(p-1)/2 in the clique case. Fermat's theorem gives the same respective factors for 2^{m(G)-m(G')} modulo p, proving normalized reliability invariance.

The same counting argument works componentwise for any marked boundary signature whose ports lie outside S: require all components to meet a port and record their induced partition. An invariant admissible state necessarily has a selected common neighbor of S, so each quotient signature count acquires the same factor. This supplies a simpler proof of the periodicity used in the preceding [marked-clique theorem](clique-module-mod7-agent80.md), and extends its normalized congruence to arbitrary twin sets, not just cliques. Unnormalized marked-clique period p-1 up to the factor 2^{(p-1)/2}=±1 follows whenever at least one port remains; period 2(p-1) always works. For p=7 the factor is 1.

Corollary: let G be a blow-up of a fixed graph H of at least two vertices, replacing each vertex i by a nonempty independent set or clique of size s_i, and each edge by a complete join. For every odd p, reduce each s_i to its unique representative rho_p(s_i) in {1,...,p-1} modulo p-1 (thus 0 is represented by p-1), preserving the type flags. Iterating the lemma is legitimate because every class remains nonempty and there is always another class outside the p-twin set. The reduced graph has the same normalized reliability modulo p. A half-connected blow-up must therefore pass the reduced test 2C(G') = 2^{m(G')} (mod p), simultaneously for every odd p. For finitely many primes this is an exact finite congruence sieve, with period the lcm of p-1 and no bound on original class sizes.

## 2. Complete classification of the join of a central twin set with two disjoint cliques

**Theorem.** For all positive integers a,b,c, neither of the graphs
    I_a join (K_b disjoint union K_c),
    K_a join (K_b disjoint union K_c)
is half-connected. In particular no graph with exactly two maximal cliques is half-connected (a connected graph with precisely two maximal cliques is the second displayed family with their nonempty intersection as K_a).

This is not the previously excluded complete multipartite family: the leaves are cliques of arbitrary sizes and are nonadjacent to one another.

**Finite certificate.** For each p the reduced counts can be computed without enumerating individual vertices or edge subsets. Let x=(a,b,c) in {0,...,p-1}^3, and let epsilon=1 for clique center, 0 for independent center. The all-subgraph count modulo p is
    T(x)=2^{a(b+c)+binom(b,2)+binom(c,2)+epsilon binom(a,2)} mod p.
Set C(0,0,0)=0 (unused as a root component). For nonzero x choose any index r with x_r>0. The exact recurrence is
    C(x) = T(x) - sum_{0<=y<=x, y_r>=1, y!=x}
        binom(x_r-1,y_r-1) * product_{i!=r} binom(x_i,y_i) * C(y) * T(x-y) mod p.
It follows by specifying the vertex set of the component containing one fixed root from class r, then selecting a connected subgraph on that component and an arbitrary edge subset on its complement. All crossing edges are forced absent. Every y in the sum is coordinatewise <=x and strictly smaller in some coordinate, so lexicographic evaluation with C(x) initialized to zero is valid. The formula applies also to induced subgraphs where one or two of the classes are empty.

For clique center, p=3 suffices. For the eight reduced triples in lexicographic order (1,1,1) through (2,2,2), the residues of 2C(x)-T(x) are (1,1,1,1,2,1,1,2); none is zero.

For independent center apply p=3,5,7,13,19,37 in that order. Maintain the full set of possible residues modulo L, initialized at L=1 and the sole residue (0,0,0). At each step lift every survivor to all triples modulo lcm(L,p-1) that agree modulo L, and retain exactly those whose rho_p images satisfy 2C=T. These are exhaustive lifts, not samples. The counts are

| prime processed | combined period L | survivors |
|---:|---:|---:|
| 3 | 2 | 4 |
| 5 | 4 | 9 |
| 7 | 12 | 22 |
| 13 | 12 | 2 |
| 19 | 36 | 8 |
| 37 | 36 | 0 |

After p=13 the two survivors are (8,0,9), (8,9,0) modulo 12. After p=19 the following eight remain modulo 36; by symmetry list pairs in one row. The displayed p=37 residues are computed at the positive representatives 1,...,36, not zero.

| residue triples mod 36 (and b,c-swaps) | T mod 37 | C mod 37 | 2C-T mod 37 |
|---|---:|---:|---:|
| (8,0,9), (8,9,0) | 36 | 7 | 15 |
| (32,9,12), (32,12,9) | 36 | 3 | 7 |
| (32,21,24), (32,24,21) | 36 | 23 | 10 |
| (32,24,33), (32,33,24) | 1 | 5 | 9 |

No residue survives, proving the theorem for every positive a,b,c.

## 3. Reproducibility and implications

The [independent NumPy integer replay](check-twin-reduction-agent80.py) implements the recurrence rooted in the last nonempty class and the complete residue lift. It uses signed int64 sums, with explicit bound (p-1)^5 p^3 < 2^63 on every summand total; all operations are exact, not floating-point. The [C++ table generator](../sims/twin-residue-agent80.cpp) uses the first nonempty class and coordinatewise recursion, and was used for independent table generation and CRT filtering. Both produced the same survivor lists and final empty set. Reproduce with `python3 check-twin-reduction-agent80.py`; NumPy is needed. The C++ program accepts arguments k, quotient edge mask, clique flag mask, p, where here k=3, edge mask=3, flags=7 or 6. It outputs every admissible reduced size tuple.

This is a full analytic reduction plus exact finite certificate, not a bounded-order search. The twin reduction is more general than the restricted family: arbitrary fixed template and clique/independent flags can be checked using class-count DP and CRT. It is not claimed that every possible template is eliminable by a finite prime sieve. For example templates admitting a half-connected graph necessarily have surviving residue vectors. It also does not replace the earlier asymptotic real/density results. A scoped search did not identify this exact two-clique exclusion; no definitive novelty assertion, independent review or original solution increment is made.
