# Unique ordered two-letter subsequence covers

**Status: open for research; partial theorems, not a complete solution.**

**Original statement.** For an alphabet of size p, find the minimum m of words of length at most p such that every ordered pair xy, including xx, is a subsequence in exactly one word. Multiple occurrences inside that unique word are allowed. Source: [MathOverflow 511038](https://mathoverflow.net/questions/511038/is-there-a-de-bruijn-erd%C5%91s-theorem-for-words) (checked 2026-12-15; the page currently lists three answers).

## Strongest established evidence

- The visible answers give Huynh's Ω(√p) lower bound and Chow's p−1 construction for p≥5. The source does not establish the unrestricted minimum.
- The prior portfolio records exact minima for p=2,…,6 and an incidence/interval exhaustion certificate. The historical certificate is not yet reconstructed in the current problem folder; retain the prior claim as historical evidence, not as a newly replayed result.
- **A109 author-level lower bound:** [Near-linear lower bound and large shared-pair rigidity](im-results/marked-support-near-linear-agent109.md). For m≥64, p ≤ (m+1)(49+33⌈log₂(m)/6⌉), hence m=Ω(p/log p). The same note proves that if two words share q letters and q>2(D−1), where D is the maximum support size outside that common core, then m≥p. It also proves the exact restricted minimum m=p for p≥26 when every letter occurs in at most three words.
- **A44 author-level strengthening for bounded support:** [Sharper residual-family bound](im-results/linear-intersecting-residual-agent44.md). For any cover with m<p and maximum letter support D≥4,
  p ≤ 1 + D(2(D²−3D+3)+binom(D,2)−1).
  In particular, D=4 forces p≤77 (improving the previous bound 149); D=5 forces p≤176; D=6 forces p≤337. Thus a cover with m<p on at least 78 letters must have some letter appearing in at least five words. This is a structural restriction, not a solution of the unrestricted problem.
- The [exact support checker](sims/marked_support_checks.py) verifies 97 support-three constructions, 96 Chow p−1 constructions, and exhaustive marked-support relaxation maxima 0,3,6,9 for m=2,…,5. These are not new actual-word minima. Abstract 3(m−2) marked examples are not interval-realizable for m≥4.
- [A44 Lean arithmetic companion](im-results/SupportSlackAgent44.lean) kernel-checks the two-pair slack inequality used in the shared-core argument and the D=4 numerical specialization. The combinatorial residual-family lemma remains a pen-and-paper proof. Push-triggered CI: [run 49623489235](https://github.com/FlareZ123/sniper/actions/runs/49623489235), head d66de93469814700095821ba7bb5c18a4331f4c7; status was queued at the last check.

- **Exact finite minima and unconditional near-pair rigidity (A109):** [Finite minima through nine and near-pair rigidity](im-results/finite-minima-endpoint-sat-agent109.md), proof blob 00783f6f962a24cf6a467570522313498b572676. Local separate C++ reverse-unit-propagation checker accepts every CNF contradiction for p=5..9,m=p-2, proving m(p)=p-1 there by Chow's construction; 35 partitions and 1,006,826 verified additions for p=7..9. No external nonauthor review yet. New theorem without any outsider support bound: if two words share q letters, k=p-q, and q>=2k+1 (3q>=2p+1), then m>=p-1. Also m>=p-1 whenever q>=p-4. Fixed-k counterexamples reduce, preserving deficit, to p<=max(2k+2,k²+4k−2). These results handle exceptional high-support outsiders. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49623861120) matched head 430f54f55f60829fe71753456d372cf5cfdeea97, queued; source/checker blobs 66fe116ade0715972db1c19f9f97fcc6174c6a43, 14ce4a41d86d591cdb5bfa7e21ff3c974e85934f. p=10 remains unresolved (22/28 exploratory SMT partitions UNSAT-reported, six timeout/unknown).

## Remaining work

The unrestricted gap between Ω(p/log p) and p−1 remains open. Independent proof-level review of A109's rank/interval argument and A44's dependency on its support lemmas remains necessary. The small-alphabet certificate should be restored or reconstructed. The next mathematical target is to combine the improved residual-family bound with the actual word-order constraints on exceptional high-support letters, especially whether the D=4 obstruction can be sharpened further. No original-problem count change.
