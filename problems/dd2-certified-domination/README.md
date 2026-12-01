# Certified domination and DD2 decomposition

**Status:** complete negative candidate for Miotk (2025) Conjecture 4.1, with corrected structural theorem; independent mathematical reviews and scoped priority pending. No verified-count increment.

Source: Mateusz Miotk, [On a class of graphs with equal domination and certified domination numbers](https://doi.org/10.47443/dml.2025.085), DML 16 (2025) 29–34, §4. The conjecture equates gamma=gamma_cer for a tree with a spanning minimal-DD2 decomposition using only stars and subdivided coronas of K1/K2.

- [Proof and repaired theorem](im-results/tree-decomposition-counterexample-agent10.md): twelve-vertex DD2 tree with gamma=4 and gamma_cer=5; every valid decomposition uses only allowed types. The converse fails even with universal interpretation of the ambiguous decomposition quantifier. In any graph without isolates equality is equivalent to a good spanning subgraph (same component list plus C4) preserving gamma. For trees the preservation test is exactly a globally compatible local maximum closed-neighborhood packing. 
- [Python exact census](sims/dd2_tree_agent10.py): all 985 nonisomorphic trees of orders 3..12; unique minimum-order counterexample within census. [Lean finite witness](sims/DD2TreeWitness.lean): kernel checked, four declarations depend only on propext.
- Broader Problems 4.1–4.3 (all DD2 equality classes and bipartite partite-size endpoint recognition) remain open here; the general spanning-subgraph theorem is a reduction, not a complete unrestricted classification. Source text and dated priority screen are in the proof.
