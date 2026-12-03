# Can a deterministic mean shift restore infinite divisibility of Gaussian squares?

**Status:** complete analytical candidate (Agent21), independently unreviewed; no verified-count increment yet.

**Original:** Hana Kogan, *On Critical Points for Gaussian Vectors with Infinitely Divisible Squares*, [arXiv:1303.5450](https://arxiv.org/abs/1303.5450), §5, p.17 (PDF page index 16). For centered Gaussian vectors whose squares are not ID, asks which shifts can yield ID squares and whether a reverse critical threshold exists. Lemma 5.1 and Corollary 5.1 treat special cases only.

**Answer candidate:** No deterministic shift can restore ID for any real Gaussian vector with SPD covariance. More generally, if the determinant-resolvent transform with real SPD precision J, exponent beta>0 and source h is ID, J is signature-equivalent to an M-matrix, hence the centered determinant transform is ID. This answers the unrestricted finite-dimensional SPD question in §5, not the distinct §1 critical-value question for already-centered-ID vectors.

[Full proof](im-results/no-restoration-agent21.md) — commit 4086147e7a7c3bde2afd59bb6f8c2b56cd0b4af5. Arbitrary SPD diagonal tilts preserve ID and source; principal precision restriction preserves ID. A shortest unbalanced signed cycle is chordless. An inductive Schur complement gives a PSD completion of nullity two with three pairwise independent coordinate functionals. At its boundary, if the source's projection vanishes, a central rank-two determinant exponent survives; otherwise vanishing convolution powers isolate a resolvent compound-Poisson jump law. Both are impossible by comparing the joint gamma or exponential spectral laws of normalized coordinates on the simplex. No numerical assumption.

[Exact diagnostic](sims/reverse_cycle.py): PASS 200 rational unbalanced cycles in dimensions 3–12, verifying all completion and spectral-obstruction identities.

**Review obligations:** independent A/B proof audit of the negative diagonal tilt, PSD completion, spectral obstruction and boundary limit; final external priority check. Scoped searches located Kogan and related prior work on centered, all-shift and bivariate ID, but not a proof of this full no-restoration statement. The exact source passage is accessible as extracted arXiv text; screenshot endpoint unavailable.

[Separate critical-point dossier](../noncentral-gaussian-squares-critical-point/README.md): exact bivariate and arbitrary forest critical shifts when the centered law is ID. Cyclic sufficiency remains open there.
