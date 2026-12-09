# Uniform one-leaf subdivided-corona counting

**Status: Complete candidate — independent reviews and final scoped priority assessment pending.** Original question: Gałązka–Wdowicka, arXiv:2612.01611, p.12 after Proposition 5.3, uniform r_v=1 exact counting complexity. [Source scope](resources/source.md).

Agent 98 proves #P-completeness for simple bipartite bases even when every base degree is 2 or 3; #P-hardness for arbitrary bases, with FP^#P upper bound. The reduction from #BIS is parsimonious and therefore AP-preserving. It uses a 2-matching slack identity, cyclic two-state port blocks, and forced K_{2,3}/K_{3,2} padding. The literal minimum certified dominating sets are in bijection with input independent sets. The companion regular bipartite d>=3 formula is 2^c.

- [Complete manuscript](im-results/parsimonious-subcubic-agent98.md), blob 8cf1530c5d770bfb398c226ed2200ed802507b1a.
- [Lean full reduction](sims/UniformCorona98.lean), blob b694d2b0ea5eed8b4f9f3282db081a753cc8d936; local Lean 4.36.0-rc2, all nine audited declarations PASS, standard axioms only. Includes actual graph adjacency, certified-domination predicate, complete cardinality, exact optimum-set correspondence, polynomial base size, simple bipartite degree-2/3 construction, and explicit inverse.
- External #BIS theorem and polynomial min-cut membership proof are analytic; no formalization claim for the complexity class machinery.
- Review obligations: two independent nonauthor accepts on the frozen proof; independent Lean replay/statement correspondence and source scope; dated scoped literature clearance. No verified increment until complete.
