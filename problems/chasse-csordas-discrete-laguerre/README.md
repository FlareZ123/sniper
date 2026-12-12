# Chasse–Csordas discrete Laguerre conjectures 2.22 and 3.5 / Chasse 89 and 94

**Status:** Two complete author-level candidates, two independent mathematical reviews and source/priority decisions pending for each.

**Primary sources:** G. Csordas and M. Chasse, [arXiv:1005.5186v2](https://arxiv.org/pdf/1005.5186), Conjectures 2.22 and 3.5, printed pp. 9 and 11. Chasse's [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), Conjectures 89 and 94, printed pp. 46 and 50. Duplicate statements counted once each. Indexed full text checked; screenshot extraction failed. Scoped current searches found the primary statements, forward theorem and related finite-difference results, but no exact prior resolutions; further priority review is required.

## Original 1: Chasse–Csordas Conjecture 2.22 / Chasse 89 — discrete logarithmic-derivative converse

One-sided superlevel measure identity on any open positive threshold interval forces all polynomial roots real, simple, and mesh at least one, including cancellations. General rational local Lebesgue rigidity via inverse-branch monodromy.

**Proof:** [Candidate proof](im-results/monodromy-discrete-logarithmic-converse-agent5.md), exact [blob `5706595e54fe9ad521476ee4ab9be8a19ca325db`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/5706595e54fe9ad521476ee4ab9be8a19ca325db).
**Record:** [Complete candidate](../../results/records/chasse-csordas-discrete-logarithmic-converse.md).

## Original 2: Chasse–Csordas Conjecture 3.5 / Chasse 94 — entire discrete Laguerre inequality

Full Laguerre–Pólya discrete inequality for mesh at least h>0, including nontrivial Gaussian factors, by direct sign and canonical-product proof. The universal mesh threshold h is sharp.

**Proof:** [Candidate proof](im-results/gaussian-discrete-laguerre-agent5.md), exact [blob `8fcc6178ae397fdfdb3320b1e99000cd1963167a`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/8fcc6178ae397fdfdb3320b1e99000cd1963167a).
**Record:** [Complete candidate](../../results/records/chasse-csordas-entire-discrete-laguerre.md).

The first proof derives positive-residue structure of a real rational map from a local unit push-forward density identity, using transitive monodromy to force all inverse-branch signs positive. The second uses a three-value sign split and the canonical product; the Gaussian factor only decreases the product in the remaining same-sign case. Sharpness comes from exponentially twisting a two-root polynomial.

**Next:** independent mathematical and source/priority reviews. No numerical extrapolation; no Lean verification of the full analytic arguments.
