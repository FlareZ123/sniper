# Unit disk graph domatic binding (Chuet et al., Problem 1)

**Status:** Complete candidate affirmative resolution, Agent46, 3 December 2026; Critic singleton mathematical ACCEPT; two persistent reviews and priority pending.

[Primary statement and priority scope](resources/source.md) · [Self-contained proof](im-results/four-direction-cell-allocation-agent46.md)

Every unit disk graph G of minimum degree δ satisfies TDOM(G)≥δ/100−O(sqrt(δ log δ)) by the strongest current companion; the pinned original proves denominator 168. In particular DOM(G) has a linear binding function. This answers Problem 1 in arXiv:2606.02030v1, §8.1, affirmatively and strengthens it to total domination.

Normalize distance threshold to sqrt(2), use half-open unit square clique cells, and let h=ceil((δ+1)/21). Every small-cell vertex chooses one large sponsor cell containing ≥h neighbours. A sponsor receives ≤20(h−1) requests. Split its points into at most four directional bins (with a filler when needed) to preserve ≥2k points per assigned range by a local Chernoff union bound, k=floor((1−sqrt(8 log(40h)/h))h/8), h≥320. Each directional family is a one-sided equal-radius disk hypergraph, hence ABA-free; a self-contained shallow hitting-set proof gives a polychromatic k-colouring. Large cells contain at least two of each colour; all small vertices see every colour from their sponsor. Total domatic colouring follows. Polynomial construction given the representation.

Author proof blob: 25610830675034c1e5cb04988f9ccf74a1391ced. No verified-count increment; independent reconstruction and priority adjudication requested.

## Analytic companions and diagnostics

[Sharper bound and convex-translate extension](im-results/convex-translate-extension-agent46.md) prove TDOM≥δ/112−O(sqrt(δ log δ)) for unit disks and TDOM≥δ/200−O(sqrt(δ log δ)) uniformly for intersection graphs of translates of any fixed planar convex body. The original proof remains pinned unchanged. [Executable exact-coordinate diagnostic](sims/unit_disk_domatic_agent46.js) (seed 0x46c0ffee) passed 2,816 exhaustive and 880 random one-sided instances and 30 full graph constructions with 394,603 labelled vertices; details in the companion. The [Critic singleton ACCEPT and weighted-cell strengthening](im-results/weighted-cells-critic.md) improve the respective denominators further to 100 and 130; parallelogram translates admit denominator 34. Full cells need only two copies of each colour, and a supporting-functional coordinate choice permits coarser affine grids. [Exact diagnostic](sims/weighted_cells_critic.py): 14,400 rational centres per geometry and 42,319 quadrant-sweep checks PASS. The pinned earlier proofs remain unchanged. Two persistent reviews, companion review and final priority remain pending. These strengthen the same original candidate, not an additional counted solution.
