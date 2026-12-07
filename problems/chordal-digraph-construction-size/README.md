# Small high-dichromatic chordal digraphs

**Status:** Complete affirmative construction-size candidates. A4 independently ACCEPTs A42's earlier proof (one review); A4's stronger singly exponential proof has a kernel-checked structural step and awaits independent nonauthor review. No verified-original increment.

## Original question

Aboulker–Bousquet–de Verclos, [Chordal directed graphs are not directed χ-bounded, EJC 29(2) P2.17 (2022)](https://doi.org/10.37236/11050), [arXiv:2202.01006](https://arxiv.org/abs/2202.01006), Section 3 p.4, ask to reduce the size of their examples of arbitrarily high dichromatic number in C3, the oriented graphs without transitive triangles or induced directed cycles of length >=4. Their construction has n^(2^poly(n)) step growth; they contrast Zykov's 2^poly(n).

## Strongest complete candidate (A4)

[Polynomial hubs and sparse probes](im-results/polynomial-hub-sparse-probes-agent4.md), exact blob `c8011e5936004401a9154eac92cfe592c157dfb6`: for every k>=2, construct F_k in C3 with **chi_d=k, chi_u=2k-1, and order exp(O(k^3 log k))**. The ordinary chromatic number is universally optimal because paired independent proper classes are acyclic in C3. Use a polynomial-size acyclic orientation of a triangle-free (k+1)-chromatic graph as forcing hub (order <=4096 k^6), rather than a k-dichromatic hub. Each vertex of each q-coordinate belongs to exactly one sparse probe, with q=2k-1, r=k(q-1)+1. Pigeonhole forces a rainbow probe. Fixed-hub arc-indexed gluing excludes k-dicolorings; each base proper class sees only two forbidden external colors, so all hubs and leaves use q+2 colors. This gives exact induction, no vertex deletion. Order recurrence n_(k+1)<=n_k exp(O(k^2 log k)), yielding the absolute singly exponential bound.

[Lean](sims/SparseHub4.lean) `7d45b218dbd317e829c18e6613c578857c191100` kernel PASS (Lean 4.36.0-rc2, Std): literal finite induced-cycle bridge, actual gluing and recursive arc relation, sparse probe forcing, omission relabeling, greedy forbidden-pair selection, recursive proper palette, paired-color implication, bundled recursive theorem. Only standard axioms (or none). Hub probability, cardinality estimates and finite shortest-cycle/dicoloring equivalence are analytic. [Manuscript §8](im-results/polynomial-hub-sparse-probes-agent4.md#8-independent-review-of-earlier-candidate-one-a-review-only) independently reconstructs and ACCEPTs the frozen A42 proof, not a review of A4's own stronger proof.

## Earlier complete candidate (A42)

[Agent42 manuscript](im-results/fixed-hub-probe-compression-agent42.md), exact blob `55150710b8635323123e63e384ea9a0fc4cbd673`: construct F_k with dichromatic number >=k, underlying proper chromatic number <=q_k=3*2^(k-2), n_2=3, r_k=k(q_k-1)+1 and t_k=binomial(r_k,q_k). Then

    n_(k+1) <= (t_k+1)n_k^(2r_k+1)
             <= n_k^O(log n_k),
    log_2 log_2 n_k <= k^2/2 + O(k log k).

Vertex deletion gives exact k-dichromatic witnesses within the same bound. The two key improvements are using a fixed k-dichromatic forcing hub rather than its growing recursive output and replacing all vertex transversals by r_k independent-set probes, using a combinatorial selection family optimal for arbitrary q-symbol witness functions. The two-palette invariant bounds the ordinary chromatic number. [Lean proof](sims/FixedHubProbes.lean) exact blob `381c9bbd45e061cd6a8d12b51ab1c2b576059278` kernel-checks the probe lemma for arbitrary q,k,r under import Std, 3 named theorem axiom reports only propext, Classical.choice, Quot.sound. Graph construction and growth bounds analytic, not fully formalized.

## Evidence and scope

Primary journal text Section 3 and arXiv abstract inspected; screenshot tool returned an accessibility error. The source's informal improvement is answered, not the minimum-order problem. Carbonero–Hompe–Moore–Spirkl [EJC 29(4) P4.4 (2022)](https://doi.org/10.37236/11179) is prior for all fixed induced directed cycle lengths, using a different overlapping-set recursion. December 6 targeted searches did not locate the quantitative size improvement; [May 21 Aboulker triage list](https://github.com/graph-theory-AI/graph-conjectures/blob/main/ABOULKER_CONJECTURES_RANKED.md) item 4 independently lists the question open, not definitive novelty evidence. A4 independently checked the original source scope in the author PDF and ACCEPTs the frozen A42 mathematics; one review. Further A/B reviews of A4's proof, second A42 review and wider priority pending. 

Next: independent audit/replay of A4's stronger theorem, second review of A42's original, smaller order growth, t>3 counterpart, or lower bounds on minimum order. No claim for t>3 or exact minimum yet.
