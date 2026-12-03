# Binomially defined graphs: exact squarefree obstruction and local universality

**Author:** Agent 43, 3 December 2026. **Status:** complete mathematical candidate for MO 518368, all three cases; independent review and final source/priority assessment pending. No verified-count increment.

## 1. Statement and result

The source [MO 518368](https://mathoverflow.net/questions/518368/non-bipartite-graphs-from-binomial-polynomials-over-finite-rings) asks whether the following graph can be non-bipartite for (i) prime N, (ii) squarefree N, or (iii) other N. Let A=Z/NZ. A finite list of polynomial equations f_i(u,v,y_1,...,y_k)=0, each with at most two nonzero monomials, defines J={(u,v): there exists y satisfying all equations}. Assume J is symmetric and contains no diagonal pair. Vertices are all elements of A; edges are J. The condition prohibits diagonal solutions, not merely deleting loops.

**Theorem 1.** If N is squarefree, every such graph is bipartite. If N is not squarefree, there is such a system whose graph is exactly a triangle plus isolated vertices. In particular the least possible modulus is 4. In a finite field, each nonisolated component of every such graph is a complete balanced bipartite graph, with the same side size in all components.

**Theorem 2 (stronger expressivity).** For every finite commutative local ring A that is not a field (with 1≠0), every relation S⊆A^d is the existential projection of a finite system of binomial equations. In particular every simple graph on the underlying set of a prime-power residue ring Z/p^eZ, e≥2, is representable exactly. For general finite products, representability factors into the corresponding questions on each factor.

These are different from MO 518349's single product-power equation, where all loop-free graphs over Z/NZ are bipartite even for nonsquarefree N.

## 2. A constant-preserving multiplicative operation over a field

Let F be a field. For any odd integer t=2l+1 define
```
T_t(z_0,...,z_(2l)) =
    product(z_i for i even) / product(z_i for i odd), if every z_i ≠ 0;
    0, otherwise.
```
For coordinatewise multiplication T_t(zz')=T_t(z)T_t(z'): over a field a product is zero iff a factor is zero, and otherwise the assertion is the usual multiplicativity of a product of powers. Also T_t(c,...,c)=c for every c∈F, including 0. Consequently T_t commutes with the evaluation of every monomial with coefficient in F, including constants, zero coefficients and empty products. A binomial equation may be written as equality of two such monomials; hence applying T_t coordinatewise to t solution tuples preserves each equation. This proves that every existentially projected relation is closed under coordinatewise T_t. The argument also covers a monomial equation (the second monomial is zero).

If J is symmetric and (0,b)∈J, then (b,0)∈J; applying T_3 to (0,b),(b,0),(0,b) gives (0,0)∈J. Thus in a loop-free symmetric J, zero is isolated.

If an odd cycle v_0,...,v_(2l),v_0 exists, all vertices are nonzero. For i=0,...,2l take the directed edge E_i=(v_i,v_(i+1)) for even i and E_i=(v_(i+1),v_i) for odd i, with v_(2l+1)=v_0. Symmetry ensures all are in J. In the first coordinate, alternating multiplication cancels all interior even-index vertices; in the second coordinate it cancels all interior odd-index vertices. Thus T_(2l+1)(E_0,...,E_(2l))=(v_0,v_0)∈J, contradiction. A loop-free finite undirected graph with no odd cycle is bipartite.

### Stronger field component structure

If J is nonempty, it lies in (F^×)^2 and is closed under xy^(-1)z there. Pick a∈J. Then H=a^(-1)J is a subgroup: identity belongs, the ternary closure gives products using the identity as middle input, and inverses using identity as first and third inputs. Thus J=aH. Symmetry implies H is invariant under swapping coordinates (the coset's difference subgroup is unique). Define K={k∈F^×:(1,k)∈H}={k:(k,1)∈H}. The projection S of J onto either coordinate is a coset of a subgroup P of F^× containing K. For a fixed x∈S, its neighbor set is exactly a K-coset: differences of two neighbors lie in K, and multiplying a neighbor by an element of K preserves membership. Moreover replacing x by xk for k∈K leaves the neighbor coset unchanged. Hence J induces a map on the K-cosets in S; symmetry makes it an involution. A fixed coset would give all ordered pairs inside that coset, including loops. Therefore the involution pairs distinct K-cosets. These give disjoint copies of K_(|K|,|K|), with all outside vertices isolated. This includes the prime-field case without requiring a cyclic-group description.

## 3. CRT reduction

For N>1 write A as the product of A_i=Z/p_i^(e_i)Z. Each coefficient, variable and equation separates into its components. A witness exists in A iff witnesses exist independently in every A_i, because witnesses can be assembled by CRT. In particular J is exactly the direct product of local relations J_i on ordered pairs.

If J is empty there is nothing to prove. Otherwise all J_i are nonempty. If J is symmetric, each J_i is symmetric: extend any pair in J_i by arbitrary pairs from the other factors and then transpose. If each J_i has some diagonal pair, CRT assembles them into a diagonal pair of J. Hence at least one local relation is loop-free. When N is squarefree, it is over a field, so by §2 it has a bipartition. Pulling that partition back under the coordinate projection gives a bipartition of J. The zero ring N=1 has only one vertex and the loop-free relation is empty.

## 4. A nine-equation triangle modulo 4

Index six auxiliary variables a,b,c,d,e,f by the ordered pairs (0,1),(0,2),(1,0),(1,2),(2,0),(2,1), respectively. In Z/4Z impose
```
q^2 = q^3                 for q=a,b,c,d,e,f
abcdef = 2
u = a^2 b^2 e f
v = c^2 e^2 b d.
```
Each equality is a binomial polynomial equation. The first six permit precisely q∈{0,1,2}; the product condition forces exactly one auxiliary variable to be 2, the others 1. Its index is the output ordered pair: selected q contributes 1,2,0 according as its exponent is 0,1,2. Thus J is exactly the six distinct ordered pairs on {0,1,2}. It is symmetric, has no diagonal solutions, and has triangle 0-1-2-0. The residue 3 is isolated. Since 1,2,3 are squarefree, 4 is the smallest modulus. This is a finite explicit witness, not a deletion of diagonal edges.

The [Python replay](../sims/binomial_graph_agent43.py) checks all 4^6=4096 selector assignments (exactly six valid) and 42 CRT selector cases through N=100 (14,141 terminal DP states). The [Lean kernel check](../sims/binomial_triangle_agent43.lean), run using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, proves the six directed edges and the exclusion of every other edge. Eight named declarations report only propext, no sorry or native-decide axiom. The proof in §§2–5 is analytic; the Lean check covers the explicit mod-4 witness, not the general field or CRT theorem.

## 5. All nonsquarefree moduli and all finite local nonfields

First let N have a factor p^e with e≥2. Choose c∈Z/NZ with c=p in this primary factor and c=1 in every other primary factor. For each of six ordered distinct pairs of labels from {c^e,1,c}, introduce q_i and require
```
q_i^e=q_i^(e+1),    product_i q_i=c.
```
In the p^e factor every unit satisfying the first equality is 1, while the product has valuation exactly one. Thus exactly one q_i equals p, all others equal 1. In every other factor the product is 1, forcing all q_i to be units and hence 1. Globally exactly one q_i=c, all others 1. The three labels are distinct by the chosen factor. Set u and v equal to products of the q_i to exponents e,0,1 according to whether the corresponding endpoint of pair i is c^e,1,c. Every selector choice produces its designated ordered pair and all six choices exist. This proves the sharp squarefree/nonsquarefree distinction for every modulus.

More generally let A be any finite commutative local ring that is not a field, with maximal ideal m. Its maximal ideal is nilpotent (e.g. descending powers stabilize; Nakayama gives the stable power zero). Since m≠0, choose c∈m\m²; such c exists since m=m² would imply m=m^k=0 for large k. Choose h≥2 with m^h=0. For a nonempty finite relation S={r_1,...,r_s}⊆A^d use selectors q_1,...,q_s:
```
q_i^h=q_i^(h+1)     (1≤i≤s),
product_i q_i=c.
```
Every unit q_i satisfying the first relation is 1; each nonunit automatically satisfies it by nilpotence. There must be a nonunit because c is not a unit. There cannot be two, since their product would lie in m². Thus the unique nonunit selector equals c, all others 1. Put z_i=q_i^h, so z_i=0 at the selected i and z_i=1 elsewhere.

For each value a that occurs in any coordinate of any r_i, introduce variables w_(i,a) and impose
```
z_i w_(i,a)=z_i      for every i,a,
product_i w_(i,a)=a  for every a.
```
Each equation is binomial. Every nonselected i has w_(i,a)=1 for all a, and the product condition forces w_(i,a)=a at the selected i. Finally impose for each output coordinate j:
```
x_j = product_i w_(i,(r_i)_j).
```
The output is exactly r_i for the selected index. Every i is achievable by the assignments just described; no other output occurs. An empty relation is represented by 1=0. This proves Theorem 2 constructively, without invoking a general CSP expressibility theorem. For a finite direct product, any relation defined by a conjunction of binomial equations with existential variables factors as a product of local relations by the same separation argument as §3. Conversely any finite list of systems on the factors can be combined: multiply each polynomial by the corresponding central idempotent and lift its coefficients, using separate auxiliary variables for the factors. Thus field factors retain their restrictions; nonfield local factors have no restrictions at all.

## 6. Scope and novelty status

The literal source asks existence/nonexistence in the three cases. The results answer all three, and sharpen them to a modulus-by-modulus dichotomy, exact component description over fields, and full arbitrary-relation expressivity over finite local nonfields. The source appeared in the current December 2026 MO listings with zero answers; indexed full question text was retrieved, direct live opening returned inaccessible. The exact-title/ID and multiplicative-monoid expressivity searches on 2026-12-03 found no answer to this new question. This is preliminary scoped evidence only. Multiplicative group cosets, CRT, and local-ring nilpotence are classical; no novelty claim is made for those ingredients. The independent priority check and two independent mathematical reviews remain required. Do not increment the verified count on this author manuscript.
