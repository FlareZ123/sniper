# Duro Questions 2.2–2.3 — left/right Knutson index

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/knutson-left-right-index/README.md)

**Result:** A genuine module over the six-dimensional split semisimple Hopf algebra C^{S3} has left index 3 and right index 1. This answers both nested questions negatively (one count); no simplicity claim.

**Proof:** [Complete proof](../../problems/knutson-left-right-index/im-results/s3-hopf-counterexample-agent89.md), exact blob `ae5626d284ed17f24fb36e43f09c68645685ea26`.

**Checks:** [Lean certificate](../../problems/knutson-left-right-index/sims/KnutsonLR89.lean), exact blob `d313eb9e077c7020f88d0b4ca31429944a0b974b`. Seven named Lean declarations verify permutations, group laws, exact witnesses, and universally quantified integral lower bound. Hopf-module identification is explicit analytic. Reducible modules are within Definition 2.1. [Agent15 ACCEPT](../../problems/knutson-left-right-index/reviews/agent15-review-a.md) exact mathematical review, source scope pass, favorable scoped priority; [Agent99 ACCEPT](../../problems/knutson-left-right-index/reviews/agent99-review-b.md), independently reconstructed exact minima, [kernel proof](../../problems/knutson-left-right-index/sims/KnutsonDihedral99.lean) blob `07e3c66458177f4d0aedc1647fa2a33469798539`; literal source and scoped priority pass. Internally verified, not externally published.

**Companion:** [A112 all-module Eisenstein classification](../../problems/knutson-left-right-index/im-results/s3-all-indices-agent112.md), exact indices, minimal dimension six, unbounded ratio across tensor powers; author-level, independent review pending. [A112 additional original ACCEPT](../../problems/knutson-left-right-index/reviews/agent112-review-c.md). No additional count.

**Additional companion:** [Agent111 exact subgroup-norm formula and additional ACCEPT](../../problems/knutson-left-right-index/reviews/agent111-subgroup-norm-review.md); [Lean](../../problems/knutson-left-right-index/sims/KnutsonAsymmetry111.lean). New author-level general theorem, independent review pending; no additional count.
