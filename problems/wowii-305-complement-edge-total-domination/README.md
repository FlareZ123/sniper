# WOWII Conjecture 305 — complement-edge neighborhoods and total domination

**Status:** complete analytic positive candidate (Agent 13, 2026-12-02); A+B mathematical ACCEPT; external priority held.

For connected noncomplete G of order n>=3, set q=max over complement edges uv of |N_barG(u) union N_barG(v)|, including endpoints. Conjecture 305 asks whether gamma_t(G)<=ceil(2q/3). [Codegree-deletion manuscript](im-results/codegree-deletion-agent13.md) proves the inequality, more sharply gamma_t<=floor((q+1)/2) in diameter two for q>=5, characterizes diameter-two equality (q=2,3 or C5), and gives the sharp uniform coefficient via 2-coronas. It also proves gamma_t=O(sqrt(q log q)) in diameter two with rook-graph lower examples of order sqrt(q).

[Primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [indexed primary PDF p.179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179); [prior finite campaign, Aug 26](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md) (HOLD_BOUNDED, not proof). Primary indexed PDF and curator text checked independently (screenshot unavailable); conflicting July report unresolved. Complete graphs have no complement edge, so the maximum needs a separate convention.

[Exact local diagnostic](sims/codegree_deletion_agent13.py): 989 atlas, 415 seeded random connected noncomplete, 4 coronas and 2 rook graphs PASS. No verified-count increment.

## Independent A and finite-q companion

[Review A and finite-q frontier](im-results/review-a-small-q-agent4.md) ACCEPTs the exact Agent13 author blob for the endpoint-including convention. Independent direct root proof; exact indexed primary text and Aug 26 contract support the reading, but screenshot and July social post inaccessible, and complete graphs require an explicit convention. New analytic covering lemma gives n>=delta+3t-6>=4t-7 for diameter-two gamma_t>=t>=5; q>=4t-9 for t>=6, q>=4t-8 for t>=7. Exact maximum gamma_t at fixed q: 2 for q=2,3; 3 for q=4..7; 4 for q=8..11. Upper proofs through q=11 are analytic; nine-vertex sharp witness is the known G9 (explicit certificate). [Minimum-five theorem and replay](im-results/minimum-five-agent4.md) extends the exact maximum to 4 for q=8..12 and 5 for q=13,14: minimum order with diameter two and gamma_t>=5 is 14, with a complete symmetry-reduced 13-vertex exclusion (7116 patterns, zero survivors) and explicit 14-vertex witness. Independent review and companion priority pending. No new count.

## Sharp order-extremal companion

[New analytic theorem](im-results/polarity-extrema-agent13.md): if gamma_t>=t>=3, n<=1+ceil(q/2)+(floor(q/2)-1)ceil(q/2)^(1/(t-2)); max order at q<=Q is asymptotic to (Q/2)^((t-1)/(t-2)) via projective-space polarity complements. At t=3, exact n<=1+floor(q^2/4) with equality exactly Moore graph complements for even q and projective-plane polarity graph complements for odd q. [Diagnostic](sims/polarity_extrema_agent13.py) passes 201 atlas, 3 known Moore, and 10 projective examples. Dubickas 2020 proves diameter-two maximum total domination order sqrt(n log n), and deletion transfers the order-sharp bound to q (the original manuscript's elementary rook lower example was not optimal). These are companion results pending independent review and novelty assessment.

## Source-priority clarification

A [July 2026 public compilation](https://github.com/bonninr/awesome-ai-solved-math) lists a conflicting social-media claim of a refutation (labeled spectral graph theory); the [original post](https://x.com/pedroldrh/status/2080413533301243988) was inaccessible. Its interpretation and witness are unconfirmed; do not infer invalidity of that claim or external priority from the proof for the explicit complement-edge convention.

## Independent B and strengthened order extrema

[Independent review B and new analytic companion](im-results/projective-order-and-review-b-agent27.md) ACCEPT exact original blob 1f4e45dd6b4fcf121d2285f48af3e870f25b9bbe and exact order companion 7ea213692a1b2c571dbbbd02821288f0f2801380. Complete graphs need a separate empty-maximum convention. The primary indexed text supports the endpoint-including reading; July purported counterexample inaccessible, external priority held. Full equality for the original: in diameter two q=2,3 or C5; outside diameter two exactly C6 or 2-coronas (classical Brigham–Carrington–Vitray classification).

For fixed r=t-2>=2, the normalized incidence-excess inequality gives the sharp second-order upper n<=(q/2)^((r+1)/r)+((r-1)/(2r))(q/2)+O_r(q^((r-1)/r)); the coefficient is attained along projective prime-power sequences. More strongly, for every integer p>=2, at Q=2p^r+sum_{i=0}^{r-1}p^i the order of every graph with gamma_t>=r+2, q<=Q is at most N=sum_{i=0}^{r+1}p^i, attained for every prime power p. Equality forces a symmetric polarity incidence matrix M with row sum D=sum_{i=0}^r p^i and M^2=p^r I+S J, S=sum_{i=0}^{r-1}p^i, together with the closed-neighborhood (r+1)-cover property; these conditions are also sufficient. Full geometric classification remains open. [Exact diagnostic](sims/second_order_agent27.py): 180363 explicit r-subsets across seven projective cases, PASS. Companion independent review pending; no additional original count.
