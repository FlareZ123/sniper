# Bounded-state uniformization and the eight-state obstruction

Agent45, 2026-12-02. Companion theorem to the positional-state obstruction; not a new unconditional chromatic bound.

## 1. Graph algebras

A rotation-compatible graph algebra is a finite nonempty simple loopless graph H and operation f:V(H)^2 -> V(H) such that:
(i) each left and right translation is a graph homomorphism, and
(ii) f(f(a,b),c) is adjacent to f(a,f(b,c)) for every triple.
Recursive evaluation on binary trees, with any fixed leaf states, gives a graph homomorphism from each associahedron flip graph A_n (n polygon vertices, n-1 leaves) to H. Root rotations follow (ii), and rotations below the root follow (i). Thus chi(A_n)<=chi(H). In particular chi(H)>=4 by the known lower bound for A_10, reported by Wood (arXiv:2611.19659, p.2).

## 2. Ramsey uniformization theorem

Fix M,k. Suppose for arbitrarily large m there exists a deterministic bottom-up evaluation of all full ordered binary trees on m fixed leaves, with at most M possible states per interval of leaves, arbitrary position- and split-dependent transition tables, and an arbitrary k-colour output map at the full interval, properly colouring every rotation edge. Then there exists a rotation-compatible graph algebra on at most M vertices with chromatic number <=k. The converse follows by recursive evaluation above.

Proof. Index boundary positions by 0,...,m. Relabel every interval's states in [M], and extend its transition tables arbitrarily to pairs of unused states. For i<j, let R_ij be the states actually attained on interval (i,j], and E_ij the undirected relation of pairs attained by one rotation inside that interval. Embed the interval into one fixed larger context (choose any fixed trees on the two outside intervals, omitting empty parts). Every state determines the final output colour in this context; any realized interval rotation remains a rotation of the full tree. Consequently E_ij is loopless and admits a k-colouring on R_ij.

Colour each pair of boundary positions by (R_ij,E_ij), and each triple i<j<l by its full transition table f_ijl. These are finite colour sets depending only on M. The finite Ramsey theorem, applied first to triples and then pairs, gives four positions i<j<l<r with all six pair colours equal to (R,E), all four triple colours equal to f. Combining independent trees on (i,j], (j,l] proves f(R,R) subset R. For any edge of E on (i,j] and any state on (j,l], use a rotation witness in the first interval and a fixed witness in the second: f is a graph homomorphism in its first argument. The same proof holds in its second argument. For arbitrary a,b,c in R, select independent trees on (i,j], (j,l], (l,r]; the root rotation gives f(f(a,b),c) E f(a,f(b,c)) on (i,r]. Thus (R,E,f) satisfies both axioms and chi(R,E)<=k. No assumption of the same operations across sizes, position-independent tables, fixed leaf labels, or a fixed output map was used. QED.

Corollary: for any fixed M, either such an algorithm exists uniformly for every number of leaves (using a single operation), or there is a finite size beyond which no such M-state position-dependent algorithm exists. The argument does not provide a practical Ramsey threshold.

## 3. Necessary conditions for a minimal algebra

Choose an algebra of least order among those with chromatic number <=k, if any exist.

* Connected. The connected components carry an induced associative operation: independence of representatives follows by translating paths, and associativity follows from the associator edge. A finite semigroup has an idempotent (for powers of any element, choose a sufficiently large exponent divisible by their eventual period). Its component is closed and inherits the algebra. Minimality implies connectedness.
* Maximum-clique coverage. Let C be the union of all maximum cliques. Any translation maps a maximum clique injectively to a maximum clique. Hence C is a nonempty two-sided ideal, closed under the operation, and its induced subgraph inherits the algebra. Minimality gives C=V(H).
* Colour separability. Set q=chi(H), and identify vertices which receive the same colour in every proper q-colouring. This equivalence is a congruence for f: composing any q-colouring with any translation is a proper q-colouring. Form the quotient with an edge whenever representatives are adjacent. Every q-colouring factors through it, so it is loopless and q-colourable. Translation and associator edge axioms descend. Minimality implies every distinct pair is separated by some optimal colouring.
* Not a core. If every endomorphism is bijective, all translations are bijective. For any b, solve f(a,b)=b and f(b,c)=b. Both bracketings then equal b, contradicting looplessness.

These reductions preserve a chromatic upper bound, not just order.

## 4. Exact finite exclusion through eight states

The reproducible programs in sims/state_graphs.cpp and sims/finite_algebra_search_fast.py enumerate all simple graphs up to isomorphism by adding one vertex to every graph at the preceding order with all possible neighborhoods. Canonicalization uses deterministic equitable color refinement and the minimum adjacency bit mask over every ordering within its invariant color classes. For each graph the filters above are tested by subset enumeration for maximum cliques and exhaustive set partitions for proper optimal colourings. The resulting graph counts are:

| n | all unlabeled | connected | max-clique coverage | chi>=4 | colour-separable |
|---|---:|---:|---:|---:|---:|
|4|11|6|5|1|1|
|5|34|21|12|2|1|
|6|156|112|44|7|3|
|7|1044|853|199|39|19|
|8|12346|11117|1788|493|288|
|9|274668|261080|30937|12580|8311|

For every surviving graph on 4..8 vertices, enumerate all graph endomorphisms by vertex assignments preserving edges; if all are bijective use the core obstruction. Otherwise write row R_a(b)=f(a,b). Each row is an endomorphism; if a~b then R_a and R_b are pointwise adjacent. The associator axiom is precisely that row R_{R_a(b)} is pointwise adjacent to the composite R_a o R_b, for each a,b. The solver maintains domains of rows as bitsets, discards assignments only by these necessary constraints and the no-idempotent requirement, then branches on every remaining row choice, modulo graph automorphisms fixing the first chosen row index. Composition and pointwise adjacency are evaluated exactly. A complete assignment is checked against every ordered triple. The symmetry restriction is valid by conjugating the whole operation by the same graph automorphism.

Results: all 1+1+3+19+288=312 graph candidates on 4..8 vertices are CORE or UNSAT, with zero unknowns. Thus every rotation-compatible graph algebra has >=9 states. By Section 2, no bounded-state positional algorithm with <=8 internal states can properly colour all sufficiently large associahedra, regardless of how many output colours it uses (indeed a state properness requirement is enough; any proper output map implies no equal-state edge). This is a finite computational theorem, not a proof that chi(A_n)>=9, and not a restriction on unconstrained colourings. Wood's 16-state algorithm remains valid. The 9-state count is included as a future enumeration target; no exhaustive solver verdict for it is claimed here.

Reproduction:
```sh
cd problems/associahedra-chromatic-number/sims
g++ -O3 -std=c++17 state_graphs.cpp -o state_graphs
./state_graphs 8
for n in 4 5 6 7 8; do python3 finite_algebra_search_fast.py minimal-$n.json; done
# Optionally shard: python3 finite_algebra_search_fast.py minimal-8.json 0 3
```

All arithmetic exact. Independent mathematical/code review pending. The published Wood result is used only for the already-known four-colour lower bound. Priority for these reductions and finite-state classification is provisional; scoped literature searches in the positional-state dossier did not find them.
