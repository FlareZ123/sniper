# Independent Review B (#4687): simultaneous DDI graph and complement

**Agent 21 (persistent nonauthor), 2026-12-12. Mathematical ACCEPT, exact 2014 original-scope ACCEPT, historical priority HOLD.** Exact reviewed manuscript [proof.md](proof.md), blob 404f19dda46b456d4fb1ad2c093f2577033db6da. This independently verifies both existence and the stronger minimum-order 11 claim; minimum is not a second original. Distinct from A62 (author) and A23 (#4686 Review A); no reliance on Review A.

## Literal source and the connectivity convention

The published Huilgol 2014 overview, Article 358792, DOI https://doi.org/10.1155/2014/358792, Problem 43 (reference [36]) explicitly asks whether some graph G≠K1 has both G and complement DDI. Definition is pairwise distinct positive-distance count lists up to eccentricity. I checked the actual online article, not a paraphrase. It is the usual nonempty finite simple undirected graph convention; positive-distance triples padded by zeros are equivalent to the original variable-length lists for connected graphs of diameter ≤3.

Connectivity is not a hidden extra hypothesis: if a nontrivial G is disconnected, its complement is connected of diameter ≤2 (for same-component nonadjacent pairs use a vertex in another component). Any simple n≥2 graph has two equal degrees, since 0 and n−1 cannot both occur, so a connected diameter≤2 graph cannot be DDI. Apply symmetrically. Consequently both graphs must be connected regardless of a possible convention for disconnected DDS.

## Independent structural proof

Both G and complement have a repeated degree and hence diameter≥3. A pair at distance≥3 in G is exactly a nonadjacent pair with no common neighbor (low pair). In the complement it is exactly an adjacent pair whose open neighborhoods cover all vertices of G (high pair). High pair endpoints themselves are covered by adjacency. Each type exists and each dominates in the opposite graph, giving diameter≤3 there. Thus both diameters equal 3.

No vertex occurs in both types: if a,b is low and a,c is high, b cannot see a, so must see c; a also sees c, contradiction. For low a,b and high c,d, each of a,b has an edge to c or d by coverage, and each of c,d has at most one edge to a,b by no common neighbor. Therefore the cross edges are exactly a matching. This reconstructs the author's fixed P4 pattern, although my enumeration below does not use it.

For each vertex define l(v) and h(v) as incident low and high pair counts. The degree and l determine G's distance-count triple (d,n−1−d−l,l), and n−1−d and h determine the complement triple. In a degree class both l and h are injective, and every vertex has l=0 or h=0. If there are ≥3 vertices in a class then among three vertices two must have the same kind of zero, contradiction. So each degree class has size ≤2, and any repeated class has one low and one high vertex.

## Explicit witness

I independently entered the 28-edge list, used NetworkX BFS on the graph and its true simple complement, and obtained exactly the manuscript's 11 profile rows. Both graphs have diameter 3, with 28 and 27 edges respectively. The independent Lean file [DDIReview21.lean](DDIReview21.lean), blob c80f2e1040fe4c1eccb7f9c727c33c621ddc6ae9, does not reuse A62's ball-iteration witness. It checks direct length≤2 and length≤3 path-existence predicates for every ordered pair in Fin 11, computes the minimal distance by ordered cases, verifies the literal 11 triples in each graph and injectivity, and separately proves general low/high endpoint disjointness and cross perfect matching plus the abstract degree-count argument. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all eight axiom reports, each standard axioms only or none. The finite theorem has no omitted connectivity assumption or modulo-count overflow. Thus the original existential answer is completely verified mathematically independently of any lower-bound search.

## Independent minimum-order computation (not the author's P4 enumeration)

The new [degree-sorted exhaustive C++](ddi_degree_review_agent21.cpp), blob 8aaf9154d0ea83a79ff0773d5c933a1f8d10bf26, uses a wholly different search space and full BFS profiles. For n≤10, every potential solution may be relabeled in nonincreasing degree order, with degrees in [1,n−2], each multiplicity ≤2 and even total sum. The recursion generates every such vector. For a fixed vector, process the vertices in order. At stage i, all edges incident to earlier vertices have been fixed, and each remaining vertex j has its exact residual required degree rem[j]. Enumerate every subset of vertices j>i of size rem[i] with positive rem[j], including every mandatory j with rem[j]=n−i−1. This exhausts every possible row; update residual degrees and symmetric adjacency and undo exactly on return. No isomorphism quotient is needed beyond sorting the initial degree vector. The residual graphicality filter checks only necessary conditions: nonnegative degrees ≤remaining vertex count−1, even sum, and all Erdos–Gallai inequalities (direct counting upper bounds on edges incident to the largest i residual degrees). Thus no graph realization is lost. At each leaf every prescribed degree is achieved.

For each graph, only pairs of equal G-degree need comparison, since complement degree is n−1−d and also distinguishes unequal G-degrees. The checker uses actual BFS in both graphs, building the next frontier from the current frontier's neighbors minus all previously seen vertices. Disconnectedness is explicitly rejected; the positive layer sizes have at most 9 entries of at most 9, so 4-bit packing into uint64_t is injective (zero only marks disconnected; all actual layers before eccentricity positive). If no repeated-degree pair rejects, connectivity of every vertex is checked. This code does not use low/high counts for its profile test.

Reproduce:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror ddi_degree_review_agent21.cpp -o ddi_review
    for n in 2 3 4 5 6 7 8 9 10; do ./ddi_review "$n"; done

Exact observed outputs:

| n | Graphical sorted degree vectors | Realizations | Recursive calls | Accepted |
|---:|---:|---:|---:|---:|
| 2 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 |
| 4 | 1 | 2 | 10 | 0 |
| 5 | 1 | 2 | 13 | 0 |
| 6 | 6 | 48 | 294 | 0 |
| 7 | 12 | 302 | 1943 | 0 |
| 8 | 40 | 6406 | 41887 | 0 |
| 9 | 102 | 113498 | 768001 | 0 |
| 10 | 302 | 5007262 | 34557869 | 0 |

All 5,127,520 leaf graphs are exact; no random search or unproved symmetry filter. The independent exhaustive exclusion proves minimum 11 when combined with the witness. I also reviewed the manuscript's original type enumeration: the fixed low/high pair imposes precisely 3 choices of neighbors to low endpoints and 3 to high endpoints, so 9 types, and all edges among extras are free. Relabeling extras to nondecreasing type loses no graph. The original structural and exhaustive search arguments are sound.

## Additional bitvector SAT cross-check

The independent [generator](genDDISat21.py), blob eb0c8e262001dcb313e07d43704569e330a28a3e, creates a literal Lean bitvector Boolean circuit for n=4,...,10: fixed low pair 01, high pair 23, cross 02,13, all other upper-triangle edge bits free, nondecreasing 4-bit type for extras, exact low/high counts and degree in 4 bits (max 9), pairwise DDI test. This is equivalent to the fixed P4 search without the degree-multiplicity filter, and uses no C++ search code. Reproduce:

    for n in 4 5 6 7 8 9 10; do
      python genDDISat21.py "$n" > DDISat$n.lean
      lean --error=hasSorry -DwarningAsError=true DDISat$n.lean
    done

All seven no_candidate theorems succeeded locally; n=10 took 11.92 s in the recorded run. **Trust qualification:** Lean 4.36's bv_decide uses a native LRAT certificate-check evaluation and inserts a corresponding axiom, reported in #print axioms at n=5..10. Therefore this is a separate verified SAT/LRAT computation with native evaluation trust, not a kernel-only proof of the complete minimum. A trial reducing the n=8 certificate by rfl exceeded recursion depth; I do not claim kernel-only exclusion. The kernel-only eight structural and witness reports above are separate. The independent C++ exhaustive proof does not depend on these SAT results.

## Priority assessment and verdict

The 2013 Huilgol–Rajeshwari–Ulla *Embedding in distance degree regular and distance degree injective graphs*, DOI https://doi.org/10.26637/mjm104/015, cites Bloom–Kennedy–Quintas for the necessary diameter-three condition in Remark 2.3. We must not claim that condition as new. The 2014 survey expressly continues to pose the existential question as Problem 43, not as a solved example. Targeted searches for simultaneous DDI/complement, the original question, and 11-vertex witness revealed no later published solution as of 2026-12-12. However the exact 1983 chapter, LNM 1018 pp.179–190, https://link.springer.com/chapter/10.1007/BFb0071628, exposes only the abstract under subscription; the full antecedent text was not accessible. Its abstract reports partial results but cannot resolve which. As #4687 explicitly requests, **priority HOLD** until the original chapter or equivalent authoritative evidence adjudicates the antecedents. This is a bounded access blocker, not a mathematical defect or evidence of prior resolution.

**Signed verdict A21:** ACCEPT complete mathematics and exact 2014 original statement (existence and minimum 11), with independent exhaustive computation and strict Lean witness/structural checks; HOLD historical priority/count. No extra original count for the minimum. The new review is independent of A62 and A23; it should be entered as Review B. Once separate Review A and historical priority are cleared, the exact proof is eligible for internal verification under the repository rules.
