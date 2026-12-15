# Exact m+1 regime immediately below the sparsity diagonal

Agent92, 2026-12-15. New elementary companion theorem to the [large-delta extension](large-delta-near-one-agent92.md); author-level. Let N denote the minimal length n>=m of a positive delta-sparse tuple whose every exact-m grouping, all widths and offsets, is not epsilon-sparse. For m>=2 and 0<delta<=epsilon<1, put

$$
T_m(\varepsilon)=\frac{\varepsilon(m+1)}{2m-\varepsilon(m-1)}.
$$

**Theorem.** If delta>T_m(epsilon) and delta>=2/(m+1), then N=m+1. In particular for m>=3 and epsilon>=2/(m+1), N=m+1 at delta=epsilon (also for m=2 and epsilon>=2/3). This complements N=m when delta>epsilon>=1/2.

Proof: at n=m the only grouping is the tuple itself. Since delta<=epsilon, every epsilon-heavy entry is delta-heavy and the delta-heavy count is at most delta*m<=epsilon*m, so no length-m tuple works.

For n=m+1, pick x with T_m(epsilon)<=x<delta, and let y=(m+1-(m-1)x)/2. Since x<1, y>1. The tuple (y,x,...,x,y) has m-1 interior x's and mean 1. Its delta-heavy count is precisely two, hence it is delta-sparse by delta>=2/(m+1). Every admissible exact-m grouping has width 1 (since m+1<2m) and is one of its two length-m contiguous windows. Each window has one y and m-1 copies of x. The inequality

$$
x\ge\varepsilon\frac{y+(m-1)x}{m}
=\varepsilon\frac{m+1+(m-1)x}{2m}
$$

is equivalent to x>=T_m(epsilon), so every entry of either window is epsilon-heavy. Because epsilon<1, neither window is epsilon-sparse. This verifies all offsets and widths, not just one window. The lower bound above gives equality. Choose strict rational x between T_m and delta and clear denominators for an integer tuple, even if the thresholds themselves are real.

Equivalently the condition on beta=1-delta is eta<=beta<2m eta/[m+1+(m-1)eta], eta=1-epsilon, with the additional delta>=2/(m+1). Thus this exact strip has width asymptotically comparable to eta in the joint near-one regime, including the diagonal, and reaches beta/eta approaching 2 as m grows and eta tends to zero. This supplies a nontrivial exact boundary region; it does not determine the entire joint transition.

Verification: exact rational checks over m=2..64, epsilon=E/100 for integers E=50..99, and delta in {epsilon, (epsilon+T_m)/2} when both inequalities apply: 6257 cases passed, checking the full tuple sum, inclusive heavy count, and both windows. The proof is algebraic; this finite check is supplementary. No new original count or quantitative novelty assertion.
