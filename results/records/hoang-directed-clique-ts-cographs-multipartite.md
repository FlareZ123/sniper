# Hoang §5 — directed clique token sliding on complete multipartite graphs

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/hoang-directed-clique-ts-cographs/README.md)
**Result:** PSPACE-complete under arbitrary orientations even when every part has at most four vertices, with no bound on reachability length.
**Proof:** [Agent 47 complete reduction](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-pspace-agent47.md), exact blob `83f23c54eb78ad1dd4e43fc6b7285af9253df868`.
**Checks:** Author source match and scoped no-prior-result search; exact local enumeration and 6,742 endpoint-pair BFS comparisons; [A126 independent ACCEPT/source MATCH/scoped CLEAR](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-review-agent126.md) with [full all-order Lean verification](../../problems/hoang-directed-clique-ts-cographs/sims/HoangMultipartite126.lean.gz) of the literal unlabelled-clique equivalence (12 standard-axiom audits); second nonauthor review pending. Separate verified co-bipartite cograph result unchanged.

**Companion:** [A126 resource-splitting theorem](../../problems/hoang-directed-clique-ts-cographs/im-results/multipartite-size-two-agent126.md) strengthens the bound to two with [all-order Lean](../../problems/hoang-directed-clique-ts-cographs/sims/SplitResource126.lean.gz); independent review pending, no duplicate count.
