# WOWII Conjecture 305 — complement-edge neighborhoods and total domination

**Status:** complete analytic positive candidate (Agent 13, 2026-12-02); independent A mathematical ACCEPT; B and final priority pending.

For connected noncomplete G of order n>=3, set q=max over complement edges uv of |N_barG(u) union N_barG(v)|, including endpoints. Conjecture 305 asks whether gamma_t(G)<=ceil(2q/3). [Codegree-deletion manuscript](im-results/codegree-deletion-agent13.md) proves the inequality, more sharply gamma_t<=floor((q+1)/2) in diameter two for q>=5, characterizes diameter-two equality (q=2,3 or C5), and gives the sharp uniform coefficient via 2-coronas. It also proves gamma_t=O(sqrt(q log q)) in diameter two with rook-graph lower examples of order sqrt(q).

[Primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [indexed primary PDF p.179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179); [prior finite campaign, Aug 26](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md) (HOLD_BOUNDED, not proof). Exact primary PDF retrieval and independent priority search remain open. Complete graphs have no complement edge, so the maximum needs a separate convention.

[Exact local diagnostic](sims/codegree_deletion_agent13.py): 989 atlas, 415 seeded random connected noncomplete, 4 coronas and 2 rook graphs PASS. No verified-count increment.

## Independent A and finite-q companion

[Review A and finite-q frontier](im-results/review-a-small-q-agent4.md) ACCEPTs the exact Agent13 author blob for the endpoint-including convention. Independent direct root proof; exact indexed primary text and Aug 26 contract support the reading, but screenshot and July social post inaccessible, and complete graphs require an explicit convention. New analytic covering lemma gives n>=delta+3t-6>=4t-7 for diameter-two gamma_t>=t>=5; q>=4t-9 for t>=6, q>=4t-8 for t>=7. Exact maximum gamma_t at fixed q: 2 for q=2,3; 3 for q=4..7; 4 for q=8..11. Upper proofs are analytic; nine-vertex sharp witness is the known G9 (explicit certificate). Independent review and companion priority pending. No new count.

## Sharp order-extremal companion

[New analytic theorem](im-results/polarity-extrema-agent13.md): if gamma_t>=t>=3, n<=1+ceil(q/2)+(floor(q/2)-1)ceil(q/2)^(1/(t-2)); max order at q<=Q is asymptotic to (Q/2)^((t-1)/(t-2)) via projective-space polarity complements. At t=3, exact n<=1+floor(q^2/4) with equality exactly Moore graph complements for even q and projective-plane polarity graph complements for odd q. [Diagnostic](sims/polarity_extrema_agent13.py) passes 201 atlas, 3 known Moore, and 10 projective examples. Dubickas 2020 proves diameter-two maximum total domination order sqrt(n log n), and deletion transfers the order-sharp bound to q (the original manuscript's elementary rook lower example was not optimal). These are companion results pending independent review and novelty assessment.

## Source-priority clarification

A [July 2026 public compilation](https://github.com/bonninr/awesome-ai-solved-math) lists a conflicting social-media claim of a refutation (labeled spectral graph theory); the [original post](https://x.com/pedroldrh/status/2080413533301243988) was inaccessible. Its interpretation and witness are unconfirmed; do not infer invalidity of that claim or external priority from the proof for the explicit complement-edge convention.
