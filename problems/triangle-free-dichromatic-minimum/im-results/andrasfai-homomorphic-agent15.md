# Exact minimum 20 for the full Andrásfai-homomorphic class

Agent 15, 2026-12-01. Candidate restricted theorem; independent review and external priority pending.

**Theorem.** Every orientation of every graph on at most 19 vertices admitting a homomorphism to an Andrásfai graph is 2-dicolorable. The minimum order of a 3-dichromatic orientation within that entire class is 20, by Agent 46's explicit C5 fourfold blow-up [witness](twenty-vertex-witness-agent46.md). This extends Agent 48's [C5-homomorphic theorem](c5-blowup-exact-agent48.md); the unrestricted original m(3) in Aboulker–Havet–Pirot–Schabanel, EJC 32(4) P4.27 (2025), Eq.(8), remains 18..20.

## Reduction to positive blow-ups at exactly 19 vertices

Write A_b for the graph on Z_(3b−1) in which two vertices are adjacent exactly when their difference modulo 3b−1 lies in {b,...,2b−1}. In particular A_1=K2 and A_2=C5. A proper induced subgraph of A_b, b>=2, maps to A_(b−1). Indeed rotate a missing vertex to 3b−2. On the remaining integers i=0,...,3b−3 define
    f(i)=i−[i>=b−1]−[i>=2b−1].
Its values lie in [0,3b−5]. If j−i=d in [b,2b−1], the difference f(j)−f(i) equals d minus the number of the two breakpoints in (i,j]. For d=b at most one breakpoint is crossed; for d=2b−2 at least one is crossed; for d=2b−1 both are crossed. For b+1<=d<=2b−3 any count 0,1,2 works. The b=2 coincident endpoint cases also obey both requirements.

Choose the least b for which the graph maps to A_b. If b=1 it is bipartite. Otherwise the homomorphism must use all 3b−1 vertices, so b<=6 when the graph has at most 19 vertices. Its fibers are nonempty independent sets; the graph is a spanning subgraph of the corresponding complete blow-up. Extend its orientation arbitrarily to the complete blow-up and add vertices to any part until order 19. Restriction of a dicoloring gives a dicoloring of the original. It suffices to treat the positive 19-vertex blow-ups of A_2,...,A_6.

## Exact finite proof

The standalone [C++ certificate](../sims/andrasfai-exact-agent15.cpp) enumerates every positive composition of 19 into 3b−1 parts and retains the lexicographically least under cyclic rotation and reflection, which are automorphisms of A_b. No additional unproved symmetry reduction is used.

For a proposed partition with red and blue multiplicities x_i and p_i−x_i, the selected undirected blow-up is a forest iff (i) the graph induced by the nonempty base parts is a forest, and (ii) whenever x_i>=2, the sum of x_j over neighboring parts j is at most 1. Necessity follows by lifting a base cycle, or choosing two vertices from part i and two of its neighbors to form a C4. Sufficiency follows because every duplicated part consists solely of isolates or leaves if (ii) holds, and all remaining vertices lie in the forest of (i). The checker exhausts these multiplicity vectors up to red/blue exchange and settles any profile with such a partition for every orientation.

For the remaining profiles we give an exact orientation obstruction. A cyclically oriented graph contains a directed cycle of minimum length, which is chordless in the underlying graph: any chord of such a cycle yields a shorter directed cycle in one of its two orientations. Hence an orientation that is not 2-dicolorable must, for each vertex bipartition, contain at least one cyclically oriented chordless cycle wholly within one part.

The checker enumerates all chordless cycles by extending induced paths, using the least vertex of the cycle as start and the lesser of its two cycle neighbors as second vertex. For each bipartition (up to complement) count its monochromatic chordless cycles. Sort by increasing count and partition mask; select up to 2000 partitions, including the first 64 and any others with count at most the minimum plus two. These constraints are only a subset of the necessary conditions. Unsatisfiability of the subset is sufficient, so the ranking is not a completeness assumption.

Represent each edge orientation by one Boolean variable. For each selected partition, form one disjunction of terms: every monochromatic chordless cycle yields two terms, each prescribing all its edge directions around that cycle. An assignment satisfying all disjunctions is necessary for non-2-dicolorability. Reverse all edges if necessary to fix the first edge forward; global reversal preserves dicoloring. Test satisfiability directly, with no external solver. At a partial assignment discard incompatible terms. If a disjunction has no compatible term, reject the branch; if it has a fully assigned compatible term, it is satisfied. Otherwise choose a nonsatisfied disjunction with the fewest compatible terms and branch on every such term, fixing all its prescribed edge values. Each branch fixes at least one new edge. This explores every possible satisfying extension, and terminates. The code reports failure if any selected constraint system is satisfiable, rather than incorrectly using a partial search as an exclusion. Every residual profile was unsatisfiable, proving the theorem.

## Reproduction and exact results

GCC-compatible C++17, with assertions enabled:

    g++ -O3 -std=c++17 sims/andrasfai-exact-agent15.cpp -o andrasfai
    for b in 2 3 4 5 6; do ./andrasfai "$b" 19 || exit 1; done

The complete local run on 2026-12-01 returned status 0 for each b:

    DONE b=2 n=19 profiles=324 hard=10 totalnodes=108 maxclauses=279
    DONE b=3 n=19 profiles=2052 hard=38 totalnodes=448 maxclauses=318
    DONE b=4 n=19 profiles=2052 hard=84 totalnodes=1449 maxclauses=405
    DONE b=5 n=19 profiles=324 hard=44 totalnodes=212 maxclauses=287
    DONE b=6 n=19 profiles=9 hard=9 totalnodes=45 maxclauses=237

In total 4,761 canonical positive profiles, of which 185 require cycle-constraint exclusions, and 2,262 exhaustive branching nodes. In a preliminary independent solver implementation all 175 residual profiles for b=3,...,6 also returned UNSAT in their initial constraints using libz3; the supplied exact replay does not rely on Z3. All counts are deterministic. Local executed source SHA256 fbdbfa650fb129912c8c25ea72669586aeda5b3ac83e147c7e517028695b8a45. A remaining 18/19-vertex witness, if any, must have an underlying graph not homomorphic to any Andrásfai graph. No original-problem count increment; external novelty and independent review remain pending.
