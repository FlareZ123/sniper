# General iso-unique zero-forcing recognition

**Status (2026-12-02): active; polynomial exact orbit counting for clique-or-cycle/bounded-block graphs; GI-hardness even on connected chordal graphs of diameter four; unrestricted polynomial question unresolved.** Independent review and scoped priority pending. No new verified-original count.

## Original question

Brešar–Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), article 444, Section 6, Problem 27 asks polynomial-time recognition of three iso-unique classes, including zero forcing; the immediately surrounding text asks extension beyond forests and specifically the chordal restriction. This dossier concerns the zero-forcing clause only. A graph is iso-unique if its minimum zero-forcing sets form a single orbit under graph automorphisms. [Source](resources/source.md). The separate subquadratic forest question has an [internally verified linear-time theorem](../iso-unique-zero-forcing-trees/README.md) with both persistent reviews and scoped priority complete.

## Current complexity bounds

[GI-hardness theorem](im-results/gi-hardness-agent12.md): reduce Graph Isomorphism to recognition on connected chordal graphs of diameter four with certified Z and exactly one or two minimum-set orbits. A P3 endpoint-selector gadget with leaf pairs on all support vertices has minimum sets choosing one leaf per support and one endpoint, and the two endpoint classes merge exactly when the two input graphs are isomorphic. Split incidence encoding gives the chordal restriction. [Diagnostic](sims/gi_hardness_agent12.py) PASS 1,378 atlas pairs and 66 split-encoded pairs. Thus P27's zero-forcing clause even on chordal graphs implies GI in P; not NP-hardness or an unconditional resolution.

## Polynomial algorithms

[Agent12's block-cactus orbit theorem](im-results/block-cactus-orbit-dp-agent12.md): for every fixed b, deterministic polynomial-time exact computation of the zero-forcing number and the number of automorphism orbits of minimum sets on graphs whose blocks are cliques, cycles, or have at most b vertices. Thus all cactus graphs, block graphs, and bounded-block-size graphs have polynomial recognition, including arbitrary forests (not just interior trims). The algorithm uses a seven-triple Boolean fort interface per boundary vertex, a canonical incidence-tree root, commutative multiset orbit recurrences at vertices/cliques, finite Boolean transfer matrices and Burnside for cycle symmetries, and bounded-block automorphism enumeration. It counts only minimum-cost colorings, not fort witnesses; O(n²) DP arithmetic operations for clique-or-cycle graphs, polynomial bit complexity. [Exact diagnostic](sims/block_cactus_orbit_agent12.py) PASS 268 graph-atlas graphs through n=7 and 250 seeded random connected mixed block graphs through n=11; bounded-size arbitrary-block branch proved analytically, not implemented in the diagnostic.

Prior zero-forcing-number algorithms and the fort criterion are credited; counting automorphism orbits is stronger than computing the minimum cardinality. The general and arbitrary chordal recognition problems are not solved. Next: seek NP-hardness beyond GI, or extend the interface to canonical decompositions with separators of size greater than one; seek independent review and priority check.
