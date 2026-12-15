# Chen — structural characterization of Roman δ-complement equality

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/chen-delta-complement-domination/README.md)
**Result:** Equality in Chen's refined Roman bound holds exactly when each connected component is regular and each degree class of size at least three induces C_5, a perfect matching, or its complement.
**Proof:** [Complete proof](../../problems/chen-delta-complement-domination/im-results/roman-equality-agent29.md) (Git blob 126d8e8ade9eee7204f3336d4840991abccaee06).
**Checks:** [A9 independent ACCEPT/MATCH/scoped CLEAR](../../problems/chen-delta-complement-domination/im-results/independent-review-agent9.md) for the frozen author proof, including the matching correction. [End-to-end core Lean theorem](../../problems/chen-delta-complement-domination/sims/RomanPartition9.lean) (blob 28b8150a668485ecdec4a9fe3188d92a018a9bc1) constructs the actual degree classes and δ-complement and proves the literal original bound and equality iff; strict local compile and independent kernel replay PASS, standard axioms only. [CI run 49507545167](https://github.com/FlareZ123/sniper/actions/runs/49507545167), queued at first match. Second distinct nonauthor review and final priority clearance pending.
