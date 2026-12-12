# Polynomial forest redrawing on the torus

**Status: Awaiting independent verification.**

**Source:** Brand et al., *Rerouting Curves on Surfaces*, ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.28, arXiv:2607.05362v1, Sections 3 and 7 (Open Problem 4, exponential lower-bound conjecture).

**Candidate resolution:** In the source arithmetic/segment-count model, forest reconfiguration on the torus admits a polynomial-time algorithm with polynomial move count, maximum intermediate segment count, and explicit output size. Reset the drawing to a freshly constructed single-strand-per-edge normal form before each frame-tree exchange, using the published polynomial interior-embedding procedure in a polynomial-size PL square chart adapted to the current frame disk. A tree-cotree decomposition gives the adapted cut graph. A marked-disk homeomorphism (convex triangulation and three PL shears) realizes the prescribed ports and vertex locations. Each exchange uses at most m edge redraws, so complexity cannot accumulate recursively. This refutes an inherent exponential lower bound; the original unmodified algorithm can still be exponential.

[Complete manuscript](im-results/proof.md), immutable blob `3dc1481b6c1088535d9774ee0c8eb2b2b294a6ae`. [Candidate record](../../results/records/forest-redrawing-polynomial-op4.md). Two independent mathematical reviews and source/priority clearance pending. General-graph reachability complexity (the other part of Open Problem 4), coordinate bit complexity, and sharp exponents remain open. No verified-count increment.
