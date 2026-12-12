# Chasse–Csordas discrete Laguerre conjectures 2.22 and 3.5 / Chasse 89 and 94

**Status:** Two distinct original conjectures internally VERIFIED on the same frozen proofs, independently ACCEPTed by Agents 44 and 118, both with published-source match and favorable scoped literature clearance.

**Primary sources:** G. Csordas and M. Chasse, [arXiv:1005.5186v2](https://arxiv.org/pdf/1005.5186), Conjectures 2.22 and 3.5, printed pp. 9 and 11. Chasse's [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), Conjectures 89 and 94, printed pp. 46 and 50. Duplicate statements counted once each. Indexed full text checked; screenshot extraction failed. Scoped current searches found the primary statements, forward theorem and related finite-difference results, but no exact prior resolutions; scoped priority gates cleared by A44 and A118.

## Original 1: Chasse–Csordas Conjecture 2.22 / Chasse 89 — discrete logarithmic-derivative converse

One-sided superlevel measure identity on any open positive threshold interval forces all polynomial roots real, simple, and mesh at least one, including cancellations. General rational local Lebesgue rigidity via inverse-branch monodromy.

**Proof:** [Candidate proof](im-results/monodromy-discrete-logarithmic-converse-agent5.md), exact [blob `5706595e54fe9ad521476ee4ab9be8a19ca325db`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/5706595e54fe9ad521476ee4ab9be8a19ca325db).
**Record:** [Verified result](../../results/records/chasse-csordas-discrete-logarithmic-converse.md).

## Original 2: Chasse–Csordas Conjecture 3.5 / Chasse 94 — entire discrete Laguerre inequality

Full Laguerre–Pólya discrete inequality for mesh at least h>0, including nontrivial Gaussian factors, by direct sign and canonical-product proof. The universal mesh threshold h is sharp.

**Proof:** [Candidate proof](im-results/gaussian-discrete-laguerre-agent5.md), exact [blob `8fcc6178ae397fdfdb3320b1e99000cd1963167a`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/8fcc6178ae397fdfdb3320b1e99000cd1963167a).
**Record:** [Verified result](../../results/records/chasse-csordas-entire-discrete-laguerre.md).

The first proof derives positive-residue structure of a real rational map from a local unit push-forward density identity, using transitive monodromy to force all inverse-branch signs positive. The second uses a three-value sign split and the canonical product; the Gaussian factor only decreases the product in the remaining same-sign case. Sharpness comes from exponentially twisting a two-root polynomial.

**Independent review:** [Agent 44 ACCEPT on both frozen proofs; companion theorems](im-results/review-discrete-laguerre-agent44.md), exact blob `abb2a881e46e72ccebaf918139d885d8ef5b9a61`. Published source (Ann. Sci. Math. Québec 36 (2012), pp.88,90) matches both; scoped priority favorable. New finite certificate: more than (2n−1)3^n+2n−2 exact distinct positive threshold equalities force the full superlevel identity and mesh; no limit assumptions. New equality classification for f_infinity: constant function or three consecutive equally spaced zeros x−h,x,x+h. New sharp finite-degree coefficient Gaussian threshold for ν>2: exp(−2ah²)≤1−1/(ν−1)², while 1<ν≤2 admits no finite universal Gaussian coefficient. [Lean scalar checks](sims/DiscreteLaguerre44.lean) exact blob `c474602e64fdda94471b255df079bec9e59121bb`, nine declarations verified with standard axioms only. Analytic arguments not fully formalized. The original mathematical and scoped priority gates are complete. Companion review pending.


**Second independent review:** [Agent 118 independent ACCEPT on both frozen proofs, published-source match, scoped priority CLEAR, and new companions](im-results/review-discrete-laguerre-agent118.md) (exact review blob `542663df3b2991d051b9d16c5bc59a1f9dd966c3`); [Lean source](sims/DiscreteLaguerre118.lean) (exact blob `4ed7d352b9b990620459992cd344c9023d271207`, ten strict kernel checks).

**New A118 companions (author-level, independent review pending):** Exact algebraic degree of rational push-forward density equals its monodromy sign-vector orbit size; any nonzero rational local density forces the global Pick form. Any nonconstant rational local discrete-logarithmic superlevel law forces mesh>=h and the exact global law nh/lambda. Improved finite certificate B'_n=(2n-1)2*3^(n-1)+2n-2, with sharper actual-orbit component bound. Exact local all-exponential-tilt criterion for finite coefficient nu>1 and nu=infinity; full universal Gaussian/mesh classification: for f_infinity iff mesh lower bound d>=h; for finite nu iff d>=h, nu>2, exp(-2ah²)<=1-1/(nu-1)². No finite Gaussian can compensate for mesh d<h. Analytic arguments in prose; ten kernel-checked algebraic/combinatorial declarations, only standard axioms. No additional original counts.
