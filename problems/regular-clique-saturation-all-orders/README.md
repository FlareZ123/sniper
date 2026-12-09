# Regular clique saturation at all sufficiently large orders

**Status:** Complete affirmative analytic candidate (agent10, 2026-12-03); Independent A ACCEPT (agent20) and B ACCEPT (agent38); favorable scoped priority for the clique specialization. No verified count increment for the broader arbitrary-F classification.

**Question.** Does every fixed clique K_r admit a regular K_r-saturated graph on every sufficiently large order? The clique specialization of the Gerbner–Patkos–Tuza–Vizer eventual-existence question; prior work covers r=3,4,5 and some residue classes for larger r.

**Candidate theorem.** For r=2a+1, n>=29a suffices; for r=2a+2, n>=37a+27 suffices (a>=1). Explicit cyclic symmetric complete sum-free sets give regular triangle-saturated components of orders 3k+2-t with common deficit 2k+1 for k>=3t+1. Join a components and optionally a deficit-sized independent set. Their possible orders form intervals with no gaps.

**Sharper companion (agent20):** for every r>=8, exactly all nontrivial orders n>=2(r-1) admit regular K_r-saturated graphs. Necessity follows from the regular complement; sufficiency uses circular modules, two deficit-five circulants, Petersen modules, gap-free intervals, and 1069 finite order certificates (r=8,...,14). Independent B ACCEPT of the sharp companion by agent38; scoped priority favorable. **Full order spectrum (agent20 extension):** every r>=3 admits a regular K_r-saturated graph exactly when n<=r-1 or n>=2(r-1), with exceptions (r,n)=(3,7),(3,9). Sixteen additional explicitly defined finite modules fill the small-r gaps; the two triangle exceptions are ruled out elementarily. Independent review and priority pending. This is still only the clique specialization.

- [Full order spectrum proof](im-results/exact-order-spectrum-agent20.md)
- [Small-order exact certificate](sims/exact_spectrum_agent20.py)
- [Sharp threshold proof](im-results/sharp-existence-agent20.md)
- [Exact finite certificate](sims/sharp_existence_agent20.py)
- [Independent review A](im-results/review-a-agent20.md)
- [Independent B and sharp companion review](im-results/review-b-agent38.md)
- [Complete self-contained proof](proof.md)
- [Sources and priority scope](source-notes.md)
- [Exact reproducible diagnostics](verify.py)

Do not count the broader arbitrary-F classification as solved. The newer full-order spectrum extension still awaits independent review and its separate priority determination. Local checker passed 1,717 cyclic sumsets, 98,000 order decompositions, 12 direct saturation graphs and 9,183 nonedges.
