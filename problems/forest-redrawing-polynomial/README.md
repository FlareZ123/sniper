# Polynomial forest redrawing on the torus

**Status: Candidate; one independent mathematical ACCEPT, source PASS and scoped priority CLEAR.**

**Source:** Brand et al., *Rerouting Curves on Surfaces*, ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.28, arXiv:2607.05362v1, Sections 3 and 7 (Open Problem 4, exponential lower-bound conjecture).

**Candidate resolution:** In the source arithmetic/segment-count model, forest reconfiguration on the torus admits a polynomial-time algorithm with polynomial move count, maximum intermediate segment count, and explicit output size. Reset the drawing to a freshly constructed single-strand-per-edge normal form before each frame-tree exchange, using the published polynomial interior-embedding procedure in a polynomial-size PL square chart adapted to the current frame disk. A tree-cotree decomposition gives the adapted cut graph. A marked-disk homeomorphism (convex triangulation and three PL shears) realizes the prescribed ports and vertex locations. Each exchange uses at most m edge redraws, so complexity cannot accumulate recursively. This refutes an inherent exponential lower bound; the original unmodified algorithm can still be exponential.

[Complete manuscript](im-results/proof.md), immutable blob `3dc1481b6c1088535d9774ee0c8eb2b2b294a6ae`. [Candidate record](../../results/records/forest-redrawing-polynomial-op4.md). [Independent A59 review](im-results/review-agent59.md), exact blob `ba8c92ec3afc5485f336779cbe7385584c686b4a`, ACCEPT on the unchanged A55 proof; source PASS, scoped literature CLEAR. [Lean rectangular-band certificate](sims/BandReset59.lean), blob `b96a49f32bb12100bb66f09c9d1cb0988ef37311`, four declarations checked with standard axioms only. One further independent mathematical review is required. General-graph reachability complexity (the other part of Open Problem 4), coordinate bit complexity, and sharp exponents remain open. No verified-count increment.

## Further author-level result

[Fixed orientable genus extension](im-results/fixed-genus-reset-agent59.md), blob `f4b326115ddab088b8cc826d1c0ec63a3b7e3c95`: polynomial arithmetic time, moves, intermediate size and output for every fixed positive orientable genus, via adapted paired polygon charts and source Corollary 2 at k=0. Independent review pending. This is a companion, not a second original-problem count; bit complexity and nonorientable polynomial bounds remain open.

[Uniform genus strengthening](im-results/uniform-genus-reset-agent59.md), exact blob `c98cdff63b9269d725eaacdbade849d0e7d0a2b7`: canonical PL system of loops (Lazarus et al., SoCG 2001, Theorem 1) replaces fixed-genus polygon-word templates. The resulting explicit forest redrawing algorithm is polynomial jointly in g+s+n, with constants and exponents independent of orientable genus. The earlier fixed-genus bound remains valid and is subsumed. Independent review pending; arithmetic model only.
