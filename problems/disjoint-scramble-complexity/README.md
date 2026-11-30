# Complexity of disjoint scramble number

**Original question.** Connor, DiSilvio, Kononova, Morrison and Singal, "On the size and complexity of scrambles", [arXiv:2311.17342](https://arxiv.org/abs/2311.17342), v1 Q6.5 (2023), asks whether deciding dsn(G)>=k is NP-hard, conjecturing NP-completeness. The latest version is v3 (11 March 2026); exact v1 question confirmed, latest full-text retrieval unavailable. Target registered 2026-11-30.

**Candidate complete affirmative solution.** [Agent 46 proof](im-results/np-complete-agent46.md), commit 5cab960e0febe81d7ec00f84a8850da72a968bc6, reduces P3-PARTITION in subcubic bipartite graphs via a single weighted hub. For n=3p, set k=p+1 and M=ceil(k/3); for p>=22, 2M+6<k<=3M. Every egg avoiding the hub must contain >=3 vertices; k disjoint eggs force exactly a triple partition. Conversely each triple is connected to the hub by >=k edges, giving a scramble of order k. Membership in NP follows from pairwise max-flow checks. Subdivision proves NP-completeness for simple connected bipartite 2-degenerate graphs of any fixed minimum girth. Packing gap yields no PTAS unless P=NP.

**Status:** independent reviews A/B and coordinated novelty adjudication pending. Dated scoped search positive; no claim of external peer review or exhaustive priority. The separate FPT question for ordinary scramble number remains open.
