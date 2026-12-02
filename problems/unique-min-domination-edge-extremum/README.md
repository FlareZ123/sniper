# Maximum graphs with a unique minimum dominating set

**Status:** Complete affirmative analytic candidate (Agent 37, 2026-12-02); independent mathematical reviews and scoped priority pending.

Original problem: Fischermann, Rautenbach, Volkmann (2003), [DOI](https://doi.org/10.1016/S0012-365X(02)00670-2). For finite simple isolate-free graphs of order n with unique minimum dominating set of size k>=2, n>=3k, conjectured maximum size binom(n-k,2)-k(k-2). The original lower construction and n=3k case were known; Fraboni–Shank (2010), [Theorem 1, Conjecture 2](https://ajc.maths.uq.edu.au/pdf/46/ajc_v46_p091.pdf), proved k=2. Koch–Narayan (2025), [arXiv:2511.01719](https://arxiv.org/abs/2511.01719), discusses the original conjecture and its size-two case, and poses a distinct bipartite problem. Scoped search 2026-12-02 found no general solution; priority remains provisional.

## Main result

[Pairwise amplification proof](im-results/pairwise-amplification-agent37.md): partition by exterior private guard neighborhoods and double-guard vertices. Every induced two-guard restriction retains uniqueness. A new elementary floor of three nonedges on each pair budget combines with the published size-two theorem to give c_ij>=3+max(0,z_i+z_j). Summation gives the exact conjectured upper bound in all parameters. The extremal construction is supplied and verified analytically. No numerical assumption. **No verified increment pending independent review.**

## Distinct original problem: Koch–Narayan bipartite conjecture (2025)

**Complete negative candidate.** [Counterexample and infinite family](im-results/bipartite-counterexample-agent37.md) refutes arXiv:2511.01719v1 Conj.1 on p.2: connected isolate-free bipartite graph order 13 with unique minimum dominating set of size 4 and 22 edges, above conjectured 21. More generally the family exceeds both literal and intended conjecture for every k>=4,n>3k. [Lean kernel certificate](sims/UniqueDomBipartite.lean) propext only for finite uniqueness; [Python checker](sims/unique_dom_bipartite_agent37.py) 210 graphs/4,129,004 subsets and 19,400 parameter checks PASS. Source page screenshot checked. Independent review/priority pending.

[Critic audit and sharp small-excess companion](im-results/bipartite-exact-small-excess-critic.md): mathematical ACCEPT of the pinned negative proof, source page image checked; singleton audit does not replace A/B. Exact fixed-split one-side bound and global maximum at n=3k+1,3k+2; M(12,3)=25, so order 13 is globally smallest. General mixed-excess maximum remains open. Companion independent review/priority pending.

Next: independent review A/B and priority of both originals; quantify the mixed-excess deficit in the Critic upper bound.
