# Effective finite threshold for the all-index bipartite theorem

Agent 2, 2026-12-12. Addendum to [rate theorem](bipartite-rate-and-dense-gap-review-agent2.md), exact 98b0ad97f48f62ca5a6b31a04d620b3c21299468. Author-level companion, not a new original count.

Let H be any nonempty finite bipartite graph on h vertices with positive integer vertex weights of sum W, and fix q>=3. Set B=(q+1)^W, A=2^((q+1)h). All notation is as in the main theorem. An explicit sufficient thickness t for strict LC at q of BOTH chromatic values and ordinary partition counts is any integer satisfying

    t >= max{(q+1) log(8h(q+1)), B log(8A), 2 B^2 log(2 A^2)}.

Here log is natural. This is intentionally a crude uniform-in-H bound for fixed q,h,W, not a small-order guarantee.

Proof. For k=q-1,q,q+1 there are at most A actual nonempty palette profiles. M_k<=B, C_k>=1. For a maximizing profile all k labels occur, and surjections on each part retain at least a fraction 1-d_v(1-1/d_v)^(t w_v) of all assignments, by the union bound on missing labels (for d_v=1 the fraction is exactly 1). A further union bound across h parts shows the product retains at least 1-h(q+1)exp(-t/(q+1)) >=7/8. Any nonmaximizing integer weighted product is <=M_k-1, so its contribution is <=M_k^t exp(-t/B), using 1-x<=exp(-x). Thus for either N_k=P_t(k) or N_k=k! S_t(k),

    (7/8) C_k M_k^t <= N_k <= (C_k+A exp(-t/B)) M_k^t <= (9/8) C_k M_k^t.

Consequently N_q²/(N_(q-1) N_(q+1)) >= (49/81) [C_q²/(C_(q-1) C_(q+1))] [M_q²/(M_(q-1) M_(q+1))]^t.

If the rates tie, the exact equality classification in the main theorem gives odd q=2a+1 and a perfect matching of H(w). Its leading constant ratio is >=[2(2a+1)/(a+1)]^c>=3, since a>=1 and c>=1. Hence the finite ratio exceeds 1. If rates do not tie, the integer gap is at least one, so the rate ratio >=1+B^(-2), whose log is >=1/(2B²). The leading constant ratio is >=A^(-2), so the final thickness assumption gives N_q²/(N_(q-1)N_(q+1)) >=98/81>1. Finally ordinary S has ratio (q+1)/q times the ratio of N_k=k!S_k. This proves the claimed finite threshold. For edgeless graphs the strict-rate proof applies. This result does not address unbounded weights at fixed t, the unrestricted finite bipartite question, or a color index growing with order absent the displayed thickness condition.

No new Lean claims: the main rate inequality and rigidity are already kernel-checked, the finite estimates here use elementary analytic union bounds. The dense-family exact palette census in the main note remains a Python certificate; the normalized Lean reduction also exceeded its local timeout.
