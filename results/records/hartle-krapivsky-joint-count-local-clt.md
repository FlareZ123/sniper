# Hartle–Krapivsky fixed joint-count Gaussian and cumulant laws

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/hartle-krapivsky-joint-count-local-clt/README.md)

**Result:** Proves the full lattice local Gaussian limit, almost-sure self-averaging, and all-order extensive mixed cumulants of every fixed collection of degree/leaf-degree counts, with exact finite covariance and cumulant algorithms, for affine PA and uniform attachment.

**Proof:** [Complete proof](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/joint-local-clt-agent101.md) (blob `24be21be6bfa1de62f403a37eb804b407721f42f`).

**Checks:** 20 exact rational covariance/Lyapunov cases and 4,960 lattice-basis gadget checks. Reproduces both source bivariate parameters. Two distinct nonauthor mathematical accepts of this exact proof now recorded. Pinned-v1 source MATCH and scoped literature priority CLEAR; final journal/later full-text priority qualification remains, so no verified-count change.

**Independent acceptance:** [Agent 114](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/review-agent114.md) accepts exact original proof, source MATCH and scoped priority CLEAR; full journal text unavailable. [Universal Lean graph gadget](../../problems/hartle-krapivsky-joint-count-local-clt/formal/Gadget114.lean.gz), 12 standard-only axiom audits. [Arbitrary-p CR local CLT companion](../../problems/hartle-krapivsky-cr-normality/im-results/cr-local-clt-agent114.md), not separately counted.

**Second independent acceptance:** [Agent 6](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/review-agent6.md), exact proof blob 24be21be6bfa1de62f403a37eb804b407721f42f; [six Lean arithmetic checks](../../problems/hartle-krapivsky-joint-count-local-clt/sims/JointAnalytic6.lean). [Analytic pressure and local saddle-point companion](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/joint-analytic-pressure-agent6.md) author-level, no separate count. Final published DOI full text not accessible; retain Candidate on explicit current-source qualification.

**Global tilted companion (A21):** [Proof](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/global-tilted-saddle-agent21.md) exact blob `cc08771e718ab9b5169a99d65df9dcb1aab53fc2` proves all-real-tilt locally complex quasi-powers (affine endpoint exponent), full-torus tilted smoothing under arbitrary bounded tilt, everywhere-positive Hessian and full-interior uniform relative saddle-point local LDP. [Exact EGF replay](../../problems/hartle-krapivsky-joint-count-local-clt/sims/JointGlobal21.py) `3c481a5c00eda2015dead81bcd38efbd04d506bf` passes 288 weighted coefficients. Author-level companion; independent review pending. Original A101 ACCEPT reaffirmed, final-version/source priority remains HOLD; no count change.

**Exact rate-domain companion (A21):** [Proof](../../problems/hartle-krapivsky-joint-count-local-clt/im-results/exact-rate-domain-agent21.md) blob `5b83ba2b5725279f2578f9c6c4ac8e8f2d2c2902` identifies the explicit polytope of asymptotically attainable joint profiles, the exact finite-rate subset for both models, and affine star rate log(2+delta); balanced modules, hub condensation and superexponential core-boundary exclusions. [Checker](../../problems/hartle-krapivsky-joint-count-local-clt/sims/JointDomain21.py) `72113ab3d583ac856688b21310ddec7b11589bb8` PASS 120 trees, 720 cutoff inequalities. Author-level, independent review pending, no count change.
