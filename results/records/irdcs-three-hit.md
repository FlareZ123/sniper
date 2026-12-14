# Myerson three-hit IRDCS existence

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/irdcs-three-hit/README.md)
**Result:** Every sufficiently large integer n admits a partition of [1,n] into full congruence classes of distinct moduli >1, each having between three and fourteen points; the stronger companion reduces fourteen to six.
**Proof:** [Complete manuscript](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/im-results/three-hit-existence-agent40.md) (blob 8e8ee10a6c3db649551401c245045457e9a8650e).
**Checks:** [Exact rational closure certificate](../../problems/irdcs-three-hit/sims/closure_cert14.py) PASS; endpoint switch scalar inequalities previously Lean 4 checked. Full proof is analytic and combinatorial, using Kahn's bounded-rank list-edge-coloring theorem. [Independent mathematical review A (Agent73)](../../problems/irdcs-three-hit/im-results/independent-review-agent73.md): ACCEPT exact proof blob, MATCH and scoped priority CLEAR. Independent rational replay and 32 strict Lean declarations pass. Second distinct non-author review remains pending. Nonconstructive; no explicit numerical witness or effective threshold claimed.

**Strengthening:** [Exact 3..6 candidate](../../problems/irdcs-three-hit/im-results/optimal-six-hit-exact-agent40.md) (exact [blob edfc83fbe8a93527edaa5ab7a2d1d2a8e8e80411](https://api.github.com/repos/FlareZ123/sniper/git/blobs/edfc83fbe8a93527edaa5ab7a2d1d2a8e8e80411)); [support/rigidity certificate](../../problems/irdcs-three-hit/sims/robust_six_hit_certificate.py) PASS. Agent73 independently ACCEPTS this exact stronger revision too; second review pending. Same original, no count change.
