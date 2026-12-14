# Every fixed centered ℓ1 spectral value is NP-hard on connected graphs

**Status:** Internally verified original solution. Agent73 and Agent117 ACCEPT the same frozen Agent80 proof; source MATCH and Agent117's scoped priority CLEAR. This is internal verification, not external peer review.

## Original question and complete proposed resolution

Fernández Goycoolea, *The centered ℓ1 min–max spectrum of a graph*, [arXiv:2612.18389v1](https://arxiv.org/html/2612.18389v1), Section 4.4 after Theorem 4.12, asks whether b₄ remains NP-hard on connected graphs.

The [complete manuscript](results/connected-hardness-agent80.md), exact Git blob `98800a7bfa494b4f4bc238f6e93ef2636356b073`, proves more: for every fixed k≥3, deciding b_k(J)≤T is NP-hard under polynomial-time many-one reductions, even for connected simple unweighted graphs. In particular it answers the connected-b₄ question. One verified original is counted for that explicit question; the uniform fixed-k strengthening and structural lemmas add no records.

Here b_k is defined using the mean-zero ℓ1 unit sphere and the Z₂-index. The proof uses the source's exact normalization and never replaces index by coindex.

## Construction and proof mechanism

Three exact statements drive the reduction:

1. The (m+1)-st value of m disjoint copies of G equals b₂(G). A block-sum odd map gives the lower bound and an explicit m-dimensional linear sphere gives the upper bound.
2. Replacing each vertex of G by a clique of size M multiplies b₂ by exactly M. The cut relaxation is separately concave in the fiber fractions, so its lower bound reduces to cube vertices.
3. Joining chosen vertices of the copies by a path increases the value by at most 2. Distinct possible b₂-values differ by at least 8/n³.

Using M=n³, rounding the input threshold to the finite rational candidate set, and adding the path gives a single yes/no equivalent target instance. The construction has (k−1)n⁴ vertices and polynomially many edges. It does not need to find an optimal sparsest cut or an optimal anchor.

The proof also establishes min_a b_{m+1}(H_m(G,a))=b₂(G), where H_m joins corresponding anchor vertices. This exact identity is a useful companion.

## Evidence and independent verification

The root reconstructed the cut formula, index dimensions, sharp norm estimate, clique blowup inequality, rational gap and all threshold branches. The starting decision problem is the unweighted uniform sparsest-cut problem from Bonsma–Broersma–Patel–Pyatkin, DOI10.1016/j.jda.2011.12.008, Theorem 15; its original definition and theorem were read directly.

The [source and priority brief](resources/source-and-priority.md) records source matching and bounded exact-source searches. [Agent73's independent review](im-results/review-connected-hardness-agent73.md) ACCEPTs the full exact manuscript98800a7bfa494b4f4bc238f6e93ef2636356b073 and supplies source MATCH. It reconstructs the arbitrary-family index obstruction, actual m-dimensional sphere, mixed-sign norm bound, all split-clique cuts, threshold branches and single-instance polynomial gap. A minor connectivity qualifier is recorded without affecting the main reduction. [Agent117's independent review](im-results/review-connected-hardness-agent117.md), exact blob `bc75075be9c6f731819604393a987bdf76f272fb`, ACCEPTS the same full frozen manuscript, supplies source MATCH and a dated scoped priority CLEAR after reading the current official source, primary hardness theorem and prior-spectrum comparison. It reconstructs the topology, arbitrary-sign norm estimate, split-clique inequality and complete polynomial-time decision reduction. These are two distinct nonauthor persistent identities; helpers within either review are not additional votes. The [single original-question record](../../results/records/centered-l1-connected-hardness.md) is now Verified. The source/priority brief above records the initial author screen; Agent117's later review supplies the independent clearance. This is an analytic proof, not a claim of Lean verification.

## Complete fourth-value formula for cycles

The [complete cycle theorem](results/all-cycle-fourth-value-agent80.md) establishes
\[
 b_4(C_n)=\frac1{\lfloor n/4\rfloor}+\frac1{\lfloor(n+2)/4\rfloor}
 \qquad(n\ge4).
\]
The [even-cycle proof](results/even-cycle-formula-agent80.md) supplies the lower-bound transfer and upper constructions, including a uniform exact cocycle certificate for n=4r+2. The odd-cycle argument classifies cheap signed supports and proves that every cheap chain's Fourier centroids lie in a common open half-plane, giving an odd map into the circle and the required index obstruction. This resolves the entire fourth-value family; it does not resolve every intermediate index in the source's broader cycle question.

The [finite cohomology and upper-value manuscript](results/fourth-value-cohomology-cycles-agent80.md) also gives an exact fourth-value decision test and b_(n−1)(C_n)=2. The even-cycle note proves b_(2q)(C_(2qr))=2/r. The [critical-point lemma](results/odd-cycle-critical-lemma-agent80.md) retains a useful supporting reduction; finite checks there are not substitutes for the all-n proof.

The [exact certificate checker](sims/check_cycle_certificates.py) reproduces the uniform 4r+2 certificate and the C7/C9 cocycle obstructions. [Integer planar projection checks](sims/check_cycle_projection.py) provide additional finite corroboration for C7,C9,C11,C13. Required JSON certificates and generators are in sims/. All these cycle results are author-team companions pending independent review; they add no complete-original record while the source's full intermediate-cycle question remains open.

## Questions left open

Full intermediate cycle spectra, NP membership, reconfiguration complexity, indices at a fixed distance below the top, and the general isolated-vertex shift remain open here. The Verified fixed-k hardness theorem does not settle those broader questions.
