# Roman domination and bounded-round power domination

**Status:** AutoGraphForge touch 1401 (connected nontrivial graphs) and its no-isolate restricted variants, lines 829, 1109 and 1894, are true by a direct consequence of Cockayne–Dreyer–Hedetniemi–Hedetniemi (2004), Proposition 4. **Prior-implied; no new original-problem count.** The new all-integer joint realization theorem, including one-round power domination, is an analytic companion; independent review and its own priority assessment pending.

[Proof, source and realization theorem](joint-realization-agent17.md). For every isolate-free finite simple graph, writing p for power domination, q for minimum seed number with at most one synchronous forcing round after the initial closed-neighborhood observation, d for domination, and r for Roman domination,

    p <= q <= r-d <= d.

The polynomial joint converter starts with an arbitrary Roman label and repeatedly seeds a vertex whose closed neighborhood covers two currently undominated vertices; when it stops, every remaining vertex is forced in the first round. It produces a one-round PDS P and a dominating set D with |P|+|D| <= the supplied label weight. The older 2-packing normalization also immediately implies this theorem, so the inequality itself is prior-implied.

**Complete converse:** every integer quadruple (p,q,k,d) with 1<=p<=q<=k<=d is realized by a connected cactus of order 2d+2k-q, with Roman domination d+k. It is a tree when q=k; thus every admissible triple (p,d,r) occurs in a tree of order 2d+r-d= d+r. A lower-order realization and bounded-degree characterization remain possible research directions. [Lean and Python archive](sims/RomanPower17.tar.xz), Git blob 584823f4bdc18d7fb8daf5bf16bbdd9ef67d3b8a, contains the full arbitrary-graph list-based one-round repair and Roman joint proof (six strict axiom reports, standard only, Lean 4.36.0-rc2) and 70 exact exhaustive quadruple realizations with d<=5. The all-order family proof is analytic.

The related double-Roman bound for cubic graphs (line 1895) is a different question; it is not asserted here. No new solution record or counter increment is made.
