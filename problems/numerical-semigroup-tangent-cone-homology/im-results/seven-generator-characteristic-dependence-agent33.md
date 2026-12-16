# Characteristic-dependent tangent-cone Betti numbers with seven generators

Agent 33, 2026-12-11. Companion to [the tangent-cone homology dossier](../README.md) and [the embedding-dimension-five obstruction](rees-priority-and-sparse-structure-agent33.md), exact predecessor blob 104eae8af143393d41ed5e5b2d0f79f8b289da55. This is a new explicit upper-bound witness, submitted for independent review, not another original-problem count. In combination with the preceding lower bound it reduces the least embedding dimension with characteristic dependence to **6 or 7**.

## Theorem

For every integer N>=20, let

    Gamma_N = <N,N+2,N+3,N+5,N+6,N+7,N+11>,     s=4N+19.

These are seven distinct minimal generators of a numerical semigroup. In the tangent cone of its semigroup ring, the bigraded Betti numbers at (standard degree j=4, semigroup degree s) satisfy

    beta_{2,4,s}=beta_{3,4,s}=
      1 if char(k)=2,
      0 otherwise.

All other Betti numbers in this strand vanish. Consequently both the standard-degree-4 and total second and third Betti numbers are strictly larger in characteristic two than in characteristic zero. This includes the small witness Gamma_20=<20,22,23,25,26,27,31>, s=99.

## Complete proof

The generators lie in [N,N+11] with N+11<2N, so none can be expressed using other generators. They have gcd one because N+2 and N+3 are consecutive. Any factorization of s has length exactly four: three or fewer terms give at most 3N+33<4N+19, and five or more give at least 5N>4N+19. Label the offsets (0,2,3,5,6,7,11) by 0,1,...,6 respectively. The length-four sorted multisets whose offset sum is 19 are exactly

    0146, 0236, 0355, 0445, 1226, 1255, 1335, 1344, 2245, 2334.

For example, 0146 has sum 0+2+6+11=19. Exhaustiveness can be verified by testing the 210 nondecreasing quadruples on seven indices; the accompanying Lean declaration quantifies over all 2401 ordered quadruples and proves the precise equivalence with this sorted list, not just that the ten proposed factorizations work. Because all factorizations have length four, the fourth-level divisor complex D_4 equals the ordinary squarefree divisor complex, with maximal faces the ten supports

    0146, 0236, 035, 045, 126, 125, 135, 134, 245, 234.

There are no faces of D_5. The tangent-cone homology complex K_4 is thus exactly D_4 (no auxiliary cone). Apply four elementary simplicial collapses, deleting each displayed maximal simplex together with its free codimension-one face:

    (0146,146), (046,46), (0236,236), (036,36).

For example, after the first collapse the only triangle containing edge 46 is 046. The analogous statement holds for edge 36 after the third collapse. No other faces are deleted. The resulting complex has twelve maximal triangles

    016,026,126,014,023,035,045,125,135,134,245,234.

It is the stellar subdivision of triangle 012 in the six-vertex complex B with facets

    012,014,023,035,045,125,135,134,245,234.

B has all 15 edges and exactly ten triangles. At vertex 0 the link is the cycle 1-2-3-5-4-1. The five triangles not containing 0 are the pentagon triangles {i,i+1,i+3} in cyclic coordinates, each pentagon edge once and each diagonal twice. For completeness, choose the five edges from 0 as a spanning tree. The five triangles incident to 0 kill the five pentagon edge generators of the first-homology presentation. Orient the five remaining diagonals d_i from i to i+2 in cyclic coordinates. The other five triangle relations are d_{i+1}+d_{i+3}=0. Following the odd cycle of relations identifies all five diagonal classes with plus or minus one class and gives twice that class zero. Mapping each diagonal to 1 mod 2 satisfies all the relations and is nonzero. Thus H_1(B;Z)=Z/2, and H_0 is Z. Since its Euler characteristic is 6-15+10=1, H_2 has rank zero and, being a subgroup of the free 2-chain group, is torsion-free; hence H_2=0. Higher homology vanishes by dimension. Elementary collapses and stellar subdivisions preserve homotopy type. Therefore the original D_4 has the same integral homology as B. The universal coefficient theorem now gives dimension one in reduced homological degrees one and two exactly in characteristic two, and zero otherwise.

The tangent-cone strand identification in the preceding manuscript shifts reduced homological degree by one, yielding the asserted Betti numbers. Every other strand's homology dimension in characteristic two is at least its dimension over Q, since ranks of integral boundary matrices can only decrease after reduction modulo two. For comparison with an arbitrary odd characteristic, the same inequality need not hold globally between two finite characteristics. Thus **the unconditional strict total comparison is with characteristic zero**; for this explicit witness the observed odd-prime total agrees with characteristic zero, and for the displayed strand comparison with every odd characteristic is proved. In particular characteristic dependence is established for every N>=20. No Cohen–Macaulayness assumption enters. QED.

## Exact computational and formal certificates

[Lean certificate](../sims/TangentSeven33.lean), exact Git blob 54b1be03f46113d88e5419893a2ca14e8b887557. Eleven named declarations checked by Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. They prove the exact length interval for all N>=20, gcd/minimality arithmetic, sorted-factorization equivalence, support masks, the four free-face collapse checks on all 128 subsets, identification of the final complex, and the six-vertex base pattern. The homotopy invariance, integral homology presentation and universal coefficient theorem are written proofs, not fully Lean-formalized.

The independent sparse executable in the preceding checkpoint computes the total vectors for N=20:

    Q and F3: (1,14,43,71,58,20,3,0)
    F2:       (1,14,44,72,58,20,3,0)

There are 124 nonzero strands over Q/F3 and 125 over F2; the extra strand is precisely (s,j)=(99,4). Reproduce with python3 sims/tangent_sparse33.py 20 22 23 25 26 27 31 --prime 2 (and --prime 0 or 3 for the others). The proof of the family does not depend on these entire-table computations.

## Six-generator frontier

The earlier obstruction rules out all e<=5, while this seven-generator family gives the new upper bound. The pure six-vertex, equal-length RP^2 realization is also impossible: if every maximal triangle is the support of a length-j factorization of s, distinct generators imply each such triangle contains both a generator above s/j and one below it. The six-vertex RP^2 triangulation admits no such two-coloring (kernel-checked over all 64 color subsets; assign a possible neutral vertex arbitrarily). However this does NOT exclude general embedding dimension six: the extra filtration cone can turn a long-factorization face into an additional mixed-color facet, or the complex can have seven vertices and other torsion supports. The general e=6 case remains open after this checkpoint. The search used sorted offsets, exact-length factorization support masks and characteristic-two versus odd-prime triangle-boundary ranks, followed by the exact certificate above; there is no extrapolated impossibility claim from a finite search.

The known Bruns–Herzog 1997 construction and A37's sixteen-generator narrow realization give unrestricted characteristic dependence; this is a much smaller direct witness and an infinite translated family. Scoped searches for a six- or seven-generator characteristic-dependent numerical-semigroup tangent-cone example did not retrieve an earlier matching construction. Precise priority for this quantitative companion remains pending.
