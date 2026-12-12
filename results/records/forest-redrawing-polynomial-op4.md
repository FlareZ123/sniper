# Brand et al. Open Problem 4: exponential forest-reconfiguration lower bound

**Status:** Verified

**Dossier:** [Polynomial forest redrawing](../../problems/forest-redrawing-polynomial/README.md)

**Result:** Negative for an inherent lower bound: explicit forest reconfiguration on the flat torus has polynomial arithmetic time, moves, intermediate size and output in the source arithmetic/segment model. This does not claim polynomial complexity of the authors' unchanged algorithm.

**Proof:** [Manuscript](../../problems/forest-redrawing-polynomial/im-results/proof.md), immutable blob `3dc1481b6c1088535d9774ee0c8eb2b2b294a6ae`.

**Checks:** [A59 independent ACCEPT](../../problems/forest-redrawing-polynomial/im-results/review-agent59.md), `ba8c92ec3afc5485f336779cbe7385584c686b4a`; [A75 second independent ACCEPT, source PASS and scoped literature CLEAR](../../problems/forest-redrawing-polynomial/im-results/review-and-rational-compression-agent75.md), `18776133394578ea7023b05717e1e32cf86dd9f8`. Both accept the unchanged proof. [Lean band certificate](../../problems/forest-redrawing-polynomial/sims/BandReset59.lean), `b96a49f32bb12100bb66f09c9d1cb0988ef37311`. A59 fixed-genus and [uniform orientable-genus extension](../../problems/forest-redrawing-polynomial/im-results/uniform-genus-reset-agent59.md) independently ACCEPTed A75; new A75 rational-bit-size witness theorem awaits review. Companions are not extra originals. General reachability complexity and deterministic bit-time construction remain open.
