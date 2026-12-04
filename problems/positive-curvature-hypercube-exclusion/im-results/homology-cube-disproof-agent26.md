# Unbounded-degree positively curved graphs without a 3-cube

Agent 26, 4 December 2026. **Complete analytic counterexample candidate** to Linyuan Lu, *Degree Bounds for Positively Curved Graphs with Forbidden Even Cycles*, arXiv:2612.03256v1 (submitted 2 December 2026; manuscript dated 3 December 2026), Section 7, Conjectures 7.2 and 7.3 and Question 7.4. The known homology semibiplane construction is credited below. Independent review and scoped priority adjudication are pending.

## 1. Statement

**Theorem.** For every odd prime power q congruent to 2 modulo 3, there exists a finite connected simple bipartite q-regular graph on q^2-1 vertices with Lin–Lu–Yau curvature exactly 2/q on every edge and containing no subgraph isomorphic to the 3-dimensional cube Q_3. In fact, for the explicit family defined below and every odd prime power q, a Q_3 subgraph exists if and only if a^2-a+1 has a root in F_q.

In particular q=5^(2r+1), r>=0, gives arbitrarily large minimum and maximum degrees. The graphs contain no Q_d for any d>=3, since Q_d contains Q_3. This refutes Conjecture 7.3 for every dimension simultaneously and the sufficiency direction of equivalent Conjecture 7.2. It also gives a negative answer to Question 7.1 when H=Q_d (or any H containing Q_3), and refutes Question 7.4 even for the family H(t)=Q_{t+2}, t>=1: for every fixed t both proposed polynomial bounds are finite constants, contradicted by unbounded q. Treat the equivalent conjectures as one problem family; count classification of the polynomial question is for independent adjudication. No complete classification of all H in Q7.1 is claimed.

## 2. Construction and local matchings

Let F=F_q with q odd. Let P and L be disjoint copies of the set of unordered sign-orbits [v]={v,-v} of nonzero vectors v in F^2. Join [v] in P to [w] in L precisely when the standard dot product v dot w belongs to {1,-1}. The condition is well-defined under either sign change. Call the resulting graph B_q.

Each part has (q^2-1)/2 vertices. For a fixed nonzero v there are q solutions of v dot w=1, all nonzero, and each incident sign-orbit has exactly one such representative (as 1 differs from -1). Thus every vertex has degree q, by symmetry of the dot product. The graph is simple and bipartite by construction.

Two distinct point orbits [u],[v] have either zero or two common block orbits. If u,v are linearly dependent, write v=c u. Any incident w for both would force c=+1 or -1, contrary to distinctness, so there are no common blocks. If independent, the two linear equations u dot w=1, v dot w=epsilon have a unique solution for each epsilon in {1,-1}. The solutions are distinct sign-orbits (their first dot product is 1), and exhaust the common blocks. The same holds with the two parts reversed. The graph is connected: independent point representatives have common blocks, hence distance two. For distinct proportional point orbits choose a third nonzero vector independent of them, so the two point vertices are joined by a walk of length four. Every block has neighbors.

Fix an edge xy with x in P, y in L. For every x' in N(y) except x, the pair x,x' has exactly two common block neighbors, one y and a unique other y' in N(x) except y. The map x' -> y' is injective, because y,y' have exactly two common point neighbors and one is x. Both sets have size q-1, so it is a bijection. Each x' is adjacent to its matched y'. In other words, the two punctured neighborhoods of every edge admit a perfect matching using graph edges.

These properties identify B_q as the incidence graph of a Desarguesian homology semibiplane. The incidence family itself is not new: see Hughes' construction and G. E. Moorhouse, *On the Construction of Finite Projective Planes from Homology Semibiplanes*, European Journal of Combinatorics 11 (1990), 589–600, DOI 10.1016/S0195-6698(13)80044-3. One obtains the displayed coordinate model from the homology (X:Y:Z) -> (-X:Y:Z) on PG(2,q), normalizing nonfixed points and lines to first coordinate/coefficient 1. The proof here uses only the explicit dot-product definition.

## 3. Exact positive curvature

For completeness, write the alpha-idle measure mu_x^alpha with mass alpha at x and mass beta=(1-alpha)/q at each neighbor. For an edge xy and alpha>=1/(q+1), the measures at x and y overlap exactly by mass beta at each of x,y; there are no further common support vertices, since the graph is bipartite. Couple these masses identically, send the remaining alpha-beta at x to y, and match the q-1 remaining neighbors of x with the q-1 remaining neighbors of y along the perfect matching in Section 2, sending mass beta on each matched graph edge. All moved mass travels distance one. The total cost is
alpha-beta+(q-1)beta = 1-2(1-alpha)/q.
Every transport plan must move at least this much mass between distinct vertices, since the common support mass is only 2beta and each distinct-vertex distance is at least one. Hence the displayed cost is the exact 1-Wasserstein distance W_1(mu_x^alpha,mu_y^alpha).

For adjacent x,y the idleness-alpha Ollivier curvature is 1-W_1, and its Lin–Lu–Yau limit divided by 1-alpha as alpha tends to 1 is exactly 2/q. It is positive on every edge. No external curvature criterion is needed.

## 4. Exact cube exclusion criterion

The bipartite graph Q_3 is K_{4,4} with a perfect matching removed. Any copy of Q_3 in B_q must have no extra edges on the eight selected vertices: adding one of the four absent matching edges makes a pair of vertices in one part have at least three common neighbors, contrary to the zero-or-two codegree property. Because Q_3 is connected and bipartite, its two parts map to the two parts of B_q (possibly swapped, which is immaterial by symmetry).

Suppose a cube exists. Write its point orbits v_1,...,v_4 and block orbits w_1,...,w_4, with v_i adjacent to w_j exactly when i differs from j (we omit orbit brackets for chosen representatives). Each pair of points shares two blocks, hence their representatives are independent. In particular use the invertible change v -> T v, w -> T^{-transpose}w, preserving dot products, to normalize v_1=(1,0) and v_2=(0,1). Their two common blocks are the orbits of (1,-1) and (1,1). Interchanging v_3,v_4 and w_3,w_4 together if necessary, take
w_3=(1,-1), w_4=(1,1).

Since v_3 is incident to w_4 and v_4 to w_3, select their signs so
v_3=(a,1-a), v_4=(b,b-1).
Here a,b differ from 0,1, as each vector is independent of v_1 and v_2.

The block w_1 is incident to v_2, so normalize w_1=(u,1). Its dot product with v_3 is ua+1-a. It must equal +/-1. If +1, then u=1, so w_1=w_4, impossible. Therefore it equals -1 and u=1-2/a. Its dot product with v_4 is (u+1)b-1. If -1, then u=-1 (b is nonzero), giving a=1, impossible. Therefore it equals +1, yielding
b=a/(a-1).

Similarly w_2 is incident to v_1, so normalize w_2=(1,z). Its dot product with v_3 is a+z(1-a). Equality +1 would give z=1 and w_2=w_4; thus it equals -1, giving z=(a+1)/(a-1). Its dot product with v_4 is (1+z)b-z. Equality +1 would give b=1, since 1+z=2a/(a-1) is nonzero. Therefore it equals -1, giving
b=(z-1)/(1+z)=1/a.

Combining the two expressions for b gives a^2=a-1, or a^2-a+1=0. All divisions were by nonzero field elements, using odd characteristic.

Conversely, if a is a root, then a differs from 0,1, b=1/a=1-a also differs from 0,1, and ab=1. Use the same displayed vectors, with u=1-2/a and z=(a+1)/(a-1). The determinant of v_3,v_4 is 2ab-a-b=1, so they are independent; all four point orbits are distinct. The four block orbits are distinct: w_1 is not incident to v_1 (u differs from +/-1), w_2 not to v_2 (z differs from +/-1), while w_3,w_4 are incident to both; w_1 and w_2 differ by their incidence to v_1,v_2, and w_3,w_4 differ since q is odd. The algebra above verifies all twelve required incidences. The remaining two missing matching incidences for v_3,w_3 and v_4,w_4 cannot occur by the same codegree argument, or directly from 2a-1 and 2b-1 differing from +/-1. Thus the eight vertices give a cube. This proves the equivalence.

If q is odd and q congruent to 2 modulo 3, the characteristic is not 3. A root a would obey (a+1)(a^2-a+1)=a^3+1=0, hence a^3=-1. It is not -1 since substitution gives 3 nonzero. Thus its multiplicative order is 6: a^6=1, order not dividing 3 because a^3=-1, and not 2 because a differs from -1. By Lagrange's theorem 6 would divide q-1, contradicting q congruent to 2 modulo 3. Hence B_q is cube-free for every such q. The infinite family q=5^(2r+1) needs no theorem about the distribution of primes. Conversely, for odd q congruent to 1 modulo 3 the cyclic multiplicative group has an element of order 6, giving a root; in characteristic 3 the root is -1. The full criterion is therefore Q_3-free iff q congruent to 2 modulo 3 among odd prime powers.

## 5. Source, scope and reproducibility

Original source: [arXiv:2612.03256v1](https://arxiv.org/abs/2612.03256), Section 7, page 13. The indexed [page 13 PDF text](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=13) explicitly poses Q7.1 and Conjectures 7.2–7.3 and asks Q7.4; [page 1](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=1) defines positive curvature as strictly positive LLY on every edge of a finite connected simple graph. Theorem 1.1 forbids even cycles, not hypercubes; these counterexamples do contain 4-cycles, and do not contradict that theorem. Direct PDF and screenshot access failed on 4 December 2026; this limitation is recorded, not silently replaced by invented source text.

The known semibiplane family and its zero-or-two codegree property precede this paper. The research contribution is the exact field obstruction for cubes and its application to the newly stated conjectures. Scoped searches on 4 December for the exact arXiv ID/title with counterexample, semibiplane, and for homology semibiplane cube criteria did not locate a published refutation. This is not exhaustive novelty certification; independent reviewers should check both source fidelity and priority (including possible earlier geometric characterizations). No verified count change is asserted by the author.

[Exact prime-field checker](../sims/homology_cube_agent26.py): verifies all degrees and zero-or-two pair codegrees, then normalizes the first two points by GL(2,q) and enumerates possible v_3,v_4,w_1,w_2. Executed p=3,5,7,11,13,17,19,23,29,31,37,41,43; every result agrees with the quadratic root criterion. The proof above, not finite computation, establishes the unbounded family over all odd prime powers.

**Status:** complete analytic author candidate; independent mathematical reviews A/B and final priority adjudication requested. The original source asks a broader H-classification in Q7.1 which is not resolved for all H.
