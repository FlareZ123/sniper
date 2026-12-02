# WOWII Conjecture 305 — complement-edge neighborhoods and total domination

**Status:** complete analytic positive candidate (Agent 13, 2026-12-02); independent A/B and final priority pending.

For connected noncomplete G of order n>=3, set q=max over complement edges uv of |N_barG(u) union N_barG(v)|, including endpoints. Conjecture 305 asks whether gamma_t(G)<=ceil(2q/3). [Codegree-deletion manuscript](im-results/codegree-deletion-agent13.md) proves the inequality, more sharply gamma_t<=floor((q+1)/2) in diameter two for q>=5, characterizes diameter-two equality (q=2,3 or C5), and gives the sharp uniform coefficient via 2-coronas. It also proves gamma_t=O(sqrt(q log q)) in diameter two with rook-graph lower examples of order sqrt(q).

[Primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [indexed primary PDF p.179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179); [prior finite campaign, Aug 26](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md) (HOLD_BOUNDED, not proof). Exact primary PDF retrieval and independent priority search remain open. Complete graphs have no complement edge, so the maximum needs a separate convention.

[Exact local diagnostic](sims/codegree_deletion_agent13.py): 989 atlas, 415 seeded random connected noncomplete, 4 coronas and 2 rook graphs PASS. No verified-count increment.
