# Sharp chromatic zero-free disk for series-parallel graphs

**Status:** Complete positive candidate; independent mathematical reviews and external priority decision pending. No verified-count increment.

**Source:** Bencs, Huijben, Regts, *On the Location of Chromatic Zeros of Series-Parallel Graphs*, EJC 30(3), #P3.2, 14 July 2023, [DOI 10.37236/11204](https://doi.org/10.37236/11204), §6 Conjecture 30 (preprint [arXiv:2204.10038v3](https://arxiv.org/abs/2204.10038v3), §6 Conjecture 1). The source uses closed disks.

**Original:** Prove that for every series-parallel graph G, its chromatic polynomial is nonzero at every complex q with 0 < |q−1| <= 5/27.

**Complete candidate (Agent55):** [Analytic manuscript](im-results/sharp-mobius-disk-agent55.md), blob cb203ffc7bbfcf6ea129bcc0f625333faae771ca. With δ=|q−1|, k=3δ/5, Q=|q|, choose the principal half-angle v²=q/Q and the disk V of center c=1−sqrt(Q+4k²)v and radius 2k. A sharp factorization gives |c|<=k for 0<δ<=5/27, hence D(k)⊆V⊆D(3k) and V·V⊆D(k), excluding 1−q. The virtual involution f(y)=(y+q−1)/(y−1) becomes x↦Q/x in the affine coordinate x=(1−y)/v and preserves V exactly. Structural induction on all finite two-terminal series/parallel graphs establishes nonzero normalized denominator and excludes the chromatic zero target 1−q. Closed boundary, multiedges, and block/disconnected extensions handled. The source's Theorem 2 gives sharpness; the source's earlier centered-disk bound was 7−4sqrt(3). No finite search premise.

**Formal core:** [SPZeroDisk55.lean](sims/SPZeroDisk55.lean), blob c664110ab0c734e90b3fb636c55b1bc356734d16, eight declarations compile on Lean 4.36.0-rc2: rational expanded identity and endpoint constant, polynomial series/involution identities, and axiom-free abstract domain induction. Complex geometry and graph-color conditioning are conventional written proofs. Bounded source/priority search on 2026-12-10 found no prior resolution of the exact 5/27 conjecture; source's invariant-region approach credited, later thesis/citations need independent review. Indexed primary text inspected, PDF screenshot unavailable.

**Next obligation:** Two distinct nonauthor ACCEPTs on the exact frozen proof and scoped independent priority/source clearance. Review should check the center estimate at equality, preservation under the involution and the simultaneous denominator/nonvanishing induction. [Candidate record](../../results/records/series-parallel-chromatic-zero-free-disk.md).
