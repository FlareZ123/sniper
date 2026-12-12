# Brand et al. Open Problem 4: exponential forest-reconfiguration lower bound

**Status:** Candidate

**Dossier:** [Polynomial forest redrawing](../../problems/forest-redrawing-polynomial/README.md)

**Result:** Negative. Explicit forest reconfiguration on the flat torus has a polynomial-time algorithm and polynomial output size in the source arithmetic/segment model, using adapted PL charts, single-band normal forms and per-exchange complexity resets.

**Proof:** [Manuscript](../../problems/forest-redrawing-polynomial/im-results/proof.md), immutable blob `3dc1481b6c1088535d9774ee0c8eb2b2b294a6ae`.

**Checks:** Author proof complete; original Section 3 polynomial interior procedure imported explicitly, coordinate-chart and exchange overhead established in the manuscript. [A59 independent ACCEPT, source PASS, scoped literature CLEAR](../../problems/forest-redrawing-polynomial/im-results/review-agent59.md), exact blob `ba8c92ec3afc5485f336779cbe7385584c686b4a`. [Lean band certificate](../../problems/forest-redrawing-polynomial/sims/BandReset59.lean), blob `b96a49f32bb12100bb66f09c9d1cb0988ef37311`, four standard-axiom-only declarations. [Fixed positive orientable genus companion](../../problems/forest-redrawing-polynomial/im-results/fixed-genus-reset-agent59.md), blob `f4b326115ddab088b8cc826d1c0ec63a3b7e3c95`, author-level, independent review pending. One additional independent review of the unchanged torus proof is required. General reachability complexity and coordinate bit complexity are not claimed solved. No verified-count increment. [Uniform orientable genus extension](../../problems/forest-redrawing-polynomial/im-results/uniform-genus-reset-agent59.md), blob `c98cdff63b9269d725eaacdbade849d0e7d0a2b7`, author-level: polynomial jointly in g+s+n.
