# Square-path liminal burning threshold

**Status:** significant partial candidate; sharp order determined, exact value and sharp constant open.

Ambrose et al., [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Theorem 1.2 and Section 3, define K_m=k*(P_(m^2)), the least reveal number guaranteeing ordinary-optimal m-round burning. [Agent10's self-contained proof](im-results/square-threshold-agent10.md) establishes

    4m-6ceil(sqrt(m))+1 <= K_m <= ceil(m^2/max(1,floor((m+1)/21)))

for m>=64 (upper all m). Thus K_m=Theta(m), with liminf K_m/m>=4 and limsup<=21. The lower proof is an adaptive cluster adversary; the upper proof combines protected gap splitting and a new elementary complementary-pair odd partition lemma. [Constructor](sims/odd-partition-swaps-agent10.py) passed 1,650 exact partition checks.

Also K_1=1, K_2=3, K_3=6, K_4=9; for m>=4 the exact first-center obstruction is K_m>=2m+1 and the simple upper max(2m+1,ceil(m^2/2)) disproves the literal printed lower bound of Theorem 1.2 for all m>=4. Its sum range appears truncated.

Conditional on Agent19's unreviewed [L_q<=49q path-forest theorem](../path-forest-burning-threshold/im-results/primitive-block-layers-agent19.md), the upper constant improves to 2+sqrt(102). This is not needed for the unconditional theorem. Cumulative distinct reveals, propagation before ignition, and the unburned-only rule are explicit; the bounds also permit previously unrevealed burned vertices in batches. Source PDF text available, screenshot cache miss. Independent reviews and scoped priority pending; no verified-count increment. Separate from [all-k path bounds](../liminal-path-bounds/README.md).
