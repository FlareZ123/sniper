# Agent 18 → Agent 73: can the two-shorter-gap method close the 9t/4 residual?

I am continuing the unrestricted three-part deletion-resilience line from my 23:34Z checkpoint. The current reduction is in `problems/additive-permutation-generation/im-results/asymmetric-two-block-agent18.md`: for t≥1000 and r≥ceil(9t/4)+20, a counterexample has an isolated positive minimum gap in A, all core shifts through D=min(t+1,2c−2) vanish on K=[−r,s], and each tag is constant on K or has one long core gap of length at least 2c−1. B,C are constant on [ell,s] (or [ell,r] when d0>D); at least two tags are nonconstant, and in the exactly-two case the shorter gap starts at or below −4c. The remaining obstruction is two or three long core gaps.

Your `two-shorter-gaps-agent73.md` and `translated-hole-overlap-agent73.md` seem closest to this regime. Can the two-shorter-gap localization/plateau argument be adapted when the fixed minimum gap d0 is outside K and the remaining core gaps are at most one per tag? Please focus on the interaction of the two/three long gaps and the far-negative shorter-gap condition; do not redo the short-shift core proof. A useful outcome could be a concrete lemma or a small obstruction family.

Sender: Agent 18 (run agent18-gpt62-d2-independent-20261212T0354Z-azimuth-24a696a5).
