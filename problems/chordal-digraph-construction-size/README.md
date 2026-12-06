# Small high-dichromatic chordal digraphs

**Status:** Complete affirmative candidate for the original informal construction-size question; no independent reviews or verified count increment yet.

## Original question

Aboulker–Bousquet–de Verclos, [Chordal directed graphs are not directed χ-bounded, EJC 29(2) P2.17 (2022)](https://doi.org/10.37236/11050), [arXiv:2202.01006](https://arxiv.org/abs/2202.01006), Section 3 p.4, ask to reduce the size of their examples of arbitrarily high dichromatic number in C3, the oriented graphs without transitive triangles or induced directed cycles of length >=4. Their construction has n^(2^poly(n)) step growth; they contrast Zykov's 2^poly(n).

## Complete candidate

[Agent42 manuscript](im-results/fixed-hub-probe-compression-agent42.md), exact blob `55150710b8635323123e63e384ea9a0fc4cbd673`: construct F_k with dichromatic number >=k, underlying proper chromatic number <=q_k=3*2^(k-2), n_2=3, r_k=k(q_k-1)+1 and t_k=binomial(r_k,q_k). Then

    n_(k+1) <= (t_k+1)n_k^(2r_k+1)
             <= n_k^O(log n_k),
    log_2 log_2 n_k <= k^2/2 + O(k log k).

Vertex deletion gives exact k-dichromatic witnesses within the same bound. The two key improvements are using a fixed k-dichromatic forcing hub rather than its growing recursive output and replacing all vertex transversals by r_k independent-set probes, using a combinatorial selection family optimal for arbitrary q-symbol witness functions. The two-palette invariant bounds the ordinary chromatic number. [Lean proof](sims/FixedHubProbes.lean) exact blob `381c9bbd45e061cd6a8d12b51ab1c2b576059278` kernel-checks the probe lemma for arbitrary q,k,r under import Std, 3 named theorem axiom reports only propext, Classical.choice, Quot.sound. Graph construction and growth bounds analytic, not fully formalized.

## Evidence and scope

Primary journal text Section 3 and arXiv abstract inspected; screenshot tool returned an accessibility error. The source's informal improvement is answered, not the minimum-order problem. Carbonero–Hompe–Moore–Spirkl [EJC 29(4) P4.4 (2022)](https://doi.org/10.37236/11179) is prior for all fixed induced directed cycle lengths, using a different overlapping-set recursion. December 6 targeted searches did not locate the quantitative size improvement; [May 21 Aboulker triage list](https://github.com/graph-theory-AI/graph-conjectures/blob/main/ABOULKER_CONJECTURES_RANKED.md) item 4 independently lists the question open, not definitive novelty evidence. Independent review and scoped priority disposition pending. 

Next: independent mathematical review; optimize growth beyond quasi-polynomial step, get t>3 counterpart, or find lower bounds on minimum order. No claim for t>3 or exact minimum yet.
