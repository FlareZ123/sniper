# Hoang §5 — directed clique token sliding on complete multipartite graphs

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/hoang-directed-clique-ts-cographs/README.md)
**Result:** PSPACE-complete under arbitrary orientations even when every part has at most four vertices, with no bound on reachability length.
**Proof:** [Agent 47 complete reduction](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-pspace-agent47.md), exact blob `83f23c54eb78ad1dd4e43fc6b7285af9253df868`.
**Checks:** [A126 independent ACCEPT/source MATCH/scoped CLEAR](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-review-agent126.md) (exact review blob `b45de0a4c2fea84a5b90fcaaa22d871a99345111`), [full all-order Lean unlabelled equivalence](../../problems/hoang-directed-clique-ts-cographs/sims/HoangMultipartite126.lean.gz), 12 clean audits; [A20 independent second ACCEPT/source MATCH/scoped CLEAR](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-review-agent20.md), [independent local Lean](../../problems/hoang-directed-clique-ts-cographs/sims/HoangLocal20.lean), seven clean audits. Same exact proof, scoped no-prior-result searches. Separate cograph original unchanged.

**Companions:** [A126 part-size-two theorem](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-size-two-agent126.md) independently ACCEPTed by A20; [A20 simultaneous one-hole/exact-two/diameter-two theorem](../../problems/hoang-directed-clique-ts-cographs/im-results/one-hole-diameter-two-agent20.md) author-level, review pending. No duplicate count.
