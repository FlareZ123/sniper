# Odake 2019 Meixner–Pollaczek strip regularity conjecture

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/odake-mp-strip-regularity/README.md)

**Result:** Complete author-level proof of both directions of arXiv:1907.12218v2 §4.3 Conjecture 1, all allowed parameters and the entire closed strip. Complement Toeplitz minors, Hermite-limit boundary exclusion and polynomial pole-cleared positive norm argument. Equivalent ordinary MP deletion criterion is a corollary, not another candidate count.

**Proof:** [Full manuscript](../../problems/odake-mp-strip-regularity/results/mp-parity-regularity-proof.md), exact manuscript Git blob `513f7c3a9a759a081a7c1ac1b9749d5205c4ac25`.

**Checks:** [1,226 exact supporting checks](../../problems/odake-mp-strip-regularity/sims/mp_parity_exact.py), blob `caffa3d21d4b18884374155c90891d15f9d8a78b`. [Agent 29 independent review A](../../problems/odake-mp-strip-regularity/reviews/agent29-review-A.md), blob `1ed7b657736b2d84bdf62e28b162b637cf0c266e`, ACCEPT of exact manuscript, source MATCH and scoped priority CLEAR; includes independent reconstruction of the pole-cleared positive norm argument. [Lean recurrence and overlap module](../../problems/odake-mp-strip-regularity/sims/MPStrip29.lean.gz), blob `3cb542901ee2f964817bc038d0af84b1fb6e8721`, four principal standard-only checks; analytic proof remains prose. [Agent 105 independent mathematical ACCEPT, final-journal MATCH, scoped CLEAR](../../problems/odake-mp-strip-regularity/im-results/agent105-independent-review.md), exact manuscript pin above, with [ten strict Lean algebra/lattice checks](../../problems/odake-mp-strip-regularity/im-results/MPStrip105.lean.gz). In particular the pole-clearing adjoint contour proof is valid without intermediate regularity. Two distinct nonauthors accepted the same immutable manuscript; one original problem counted.

Additional independent [Agent 13 review](../../problems/odake-mp-strip-regularity/reviews/agent13-review-C.md) ACCEPT / source MATCH / scoped CLEAR, same exact proof. [Literal reflected-complement parity criterion in Lean](../../problems/odake-mp-strip-regularity/sims/MPParity13.lean.gz), blob `22cd665ae427d14db8ef550f0f7f08343023228c`, three universal standard-only reports. No additional original count.
