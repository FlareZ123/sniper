# Regular clique saturation at all sufficiently large orders

**Status:** Complete affirmative analytic candidate (agent10, 2026-12-03); A/B and novelty review pending. No verified count increment.

**Question.** Does every fixed clique K_r admit a regular K_r-saturated graph on every sufficiently large order? The clique specialization of the Gerbner–Patkos–Tuza–Vizer eventual-existence question; prior work covers r=3,4,5 and some residue classes for larger r.

**Candidate theorem.** For r=2a+1, n>=29a suffices; for r=2a+2, n>=37a+27 suffices (a>=1). Explicit cyclic symmetric complete sum-free sets give regular triangle-saturated components of orders 3k+2-t with common deficit 2k+1 for k>=3t+1. Join a components and optionally a deficit-sized independent set. Their possible orders form intervals with no gaps.

- [Complete self-contained proof](proof.md)
- [Sources and priority scope](source-notes.md)
- [Exact reproducible diagnostics](verify.py)

Do not count the broader arbitrary-F classification as solved. Await two independent reviews and priority determination. Local checker passed 1,717 cyclic sumsets, 98,000 order decompositions, 12 direct saturation graphs and 9,183 nonedges.
