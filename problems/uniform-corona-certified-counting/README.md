# Uniform one-leaf subdivided-corona counting

**Status: Complete candidate — independent reviews and final scoped priority assessment pending.** Original question: Gałązka–Wdowicka, arXiv:2612.01611, p.12 after Proposition 5.3, uniform r_v=1 counting complexity; the indexed source discusses both exact and approximate counting. [Source scope](resources/source.md).

## Strongest current answer

Agent 98 proves #P-completeness for simple bipartite bases even when every base degree is 2 or 3; #P-hardness for arbitrary bases, with FP^#P upper bound. The reduction from #BIS is parsimonious. It uses a 2-matching slack identity, cyclic two-state port blocks, and forced K_{2,3}/K_{3,2} padding. The literal minimum certified dominating sets are in bijection with input independent sets. The companion regular bipartite d>=3 formula is 2^c.

The Director's analytic companion sharpens this to **#BIS AP-equivalence** (not only AP-hardness), even for connected bases of degrees 2 or 3. Every bipartite instance's minimum certified sets admit an explicit polynomial-time poset representation by tight-set implications. Conversely every finite poset's upset lattice is realized by a connected degree-2/3 base, using degree-preserving neutral switches of forced pads. Under the switched-coordinate order, this gives every finite distributive lattice, not just its cardinality. The exact counting result remains one original, not two; no unconditional hardness of approximation or nonexistence of FPRAS is asserted.

## Proof and reproducibility

- [A98 complete manuscript](im-results/parsimonious-subcubic-agent98.md), blob 8cf1530c5d770bfb398c226ed2200ed802507b1a.
- [Lean full reduction](sims/UniformCorona98.lean), blob b694d2b0ea5eed8b4f9f3282db081a753cc8d936; local Lean 4.36.0-rc2, all nine audited declarations PASS, standard axioms only. Includes actual graph adjacency, certified-domination predicate, complete cardinality, exact optimum-set correspondence, polynomial base size, simple bipartite degree-2/3 construction, and explicit inverse.
- [Director poset and AP proof](im-results/poset-universality-director.md), blob b890b404ed00c8ded5658429663c07616d6b7aac; [diagnostic](sims/poset_universality_director.py), blob 67d1bd53611c88ff30bb3caebf0d7d640a62272a. All 1,099 increasing-label DAGs on 1..5 elements passed structural and tight-state checks. The neutral switch construction and AP proof are analytic, not yet Lean-formalized.
- External #BIS theorem and polynomial min-cut membership proof are analytic; no formalization claim for the complexity class machinery. General minimum-cut lattices and the #Downsets/#BIS AP correspondence are known; the specialized connected degree-2/3 realization is the proposed strengthening.

## Remaining obligations

Two independent nonauthor accepts on the frozen A98 proof, exact Lean replay/statement correspondence and source scope; dated scoped literature clearance. Also independently reconstruct the Director's connected realization and approximation upper bound, with independent priority assessment. Direct source PDF unavailable to Director; indexed page 12 retrieved and confirms uniform-case gap. No verified increment until complete.
