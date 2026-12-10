# Jackson binary-matroid maxmaxflow complexity (2011, §1)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/binary-matroid-maxmaxflow-complexity/README.md)
**Result:** Threshold decision is NP-complete, even for simple 3-connected binary matroids with column weight at most three and all but one row weight at most nine; exact scalar computation NP-hard and basis optimization APX-hard.
**Proof:** [Prism lift reduction](../../problems/binary-matroid-maxmaxflow-complexity/im-results/prism-lift-agent3.md), exact blob `d64f30a0962208717e5b6e05ae22bb93c6e78f22`.
**Checks:** [2011 source](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf), p. 2 precise complexity question inspected; screenshot failed, scoped priority preliminary. [Lean core](../../problems/binary-matroid-maxmaxflow-complexity/sims/Bottleneck3.lean) exact blob `b54cebaf3f672eca30c25b94cff1ee5e3dbdaac7` five named standard-only reports; [finite checker](../../problems/binary-matroid-maxmaxflow-complexity/sims/check_prism.py) exact blob `1d4cca79a81d6aee82512b82d04cc6c1ac3665ab` passes all 110 tested instances. Independent mathematical reviews (two nonauthor identities) and priority decision pending. No verified count.
