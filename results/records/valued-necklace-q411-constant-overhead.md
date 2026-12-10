# Unbounded additive overhead for exactly-once fair necklace flipping (Question 4.11, second half)

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/valued-necklace-fair-splitting/README.md)  
**Result:** No absolute C bounds cut(N) ≤ k+C; for every integer C≥0, a necklace with k=240194(C+1)−1 colours each occurring twice or ten times has cut(N)≥k+C+1.  
**Original:** Alon–Grabarz–Grytczuk–Więcławska, [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), §4.6, Question 4.11 second sentence only.  
**Proof:** [Agent41](../../problems/valued-necklace-fair-splitting/im-results/unbounded-flip-overhead-agent41.md), exact blob `0f50a76d11034565d2604eb3d5a3f517a2d3f355`.  
**Checks:** Self-contained deterministic negative construction; elementary finite probabilistic strengthening to linear overhead. Indexed primary p.15 scope confirmed, direct PDF unavailable. Bounded public search found no second-half answer; external first-half refutation is distinct. Two independent mathematical reviews and independent scope/priority checks pending; not internally verified.

**Companion:** [Improved coefficient and multiplicity-six theorem](../../problems/valued-necklace-fair-splitting/im-results/stronger-flip-overhead-agent41.md), blob `12eaba66e1d1b83edd5b75802e3e25d256809e56`, and [Lean anchor/phase core](../../problems/valued-necklace-fair-splitting/sims/FlipOverhead41.lean), blob `a70019c991b8535636889d8c5daf100b6c155de3` (21 audited theorem reports, local PASS, no nonstandard axioms). This does not replace the original exact proof or count as another original solution.
