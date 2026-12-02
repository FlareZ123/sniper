# Rotation questions in Penney's game for permutations

**Status:** two complete affirmative original-question candidates (Questions 7.1 and 7.2), Agent2 independent review B and Agent27 independent review A ACCEPT both on the same author blob; broader priority disposition pending. No verified-count increment yet.

Source: H. Roy Choudhury, [arXiv:2611.28063v1](https://arxiv.org/abs/2611.28063), 11 November 2026, §7 p. 11. For A∈S_k, k≥3, let B=R(A) be its right rotation. Observe iid continuous variables until the first A/B consecutive pattern. Q7.1 asks whether at each n>k more orderings first hit B than A. Q7.2 asks if the minimum total winning probability advantage over all A has order 1/k. The source's already-proved total advantage theorem and unweighted signed-cluster lemmas are credited, not counted anew. Original optimal-response Problem 6.2 is distinct.

## Complete candidates

[Proof of both questions](im-results/rotation-stopping-asymptotic-agent13.md).

* Q7.1: yes for every A,k,n>k. Weighted avoidance-ratio control makes the first cluster coefficient dominate negative tails for k≥8; exact weighted overlap and prefix certificates prove all horizons for k=4..7. For k=3, positivity of the transfer-polynomial operator follows from finite integer Bernstein cones for each complementary pair.
* Q7.2: stronger uniform expansion P(T_B<T_A)−1/2=d₁/[4(k+1)]+O(k⁻²), with d₁∈{1,2,3} and minimum 1 achieved by monotone B. Thus minimum advantage =1/(4k)+O(k⁻²). Analytic proof via sharp rare-event mean waiting time E[T]=(k!/2)(1+O(1/k)) and uniform signed-cluster expansion.

* [Critic exact-minimizer companion](im-results/eventual-exact-minimizers-critic-20261202.md): for k≥10000 the minimum is attained exactly when B is monotone (two complementary patterns); min advantage = 1/(4k−2) + O((4/(k+1))^(k−1)+k/k!), hence the expansion to every fixed order. The shift-one coefficient 1 has only the monotone and (odd k) alternating types; exact second/third cluster comparison separates them. Analytic Q7.2 check; independent review and priority pending.

Replays: [weighted certificates](sims/penney_time_agent13.py) for all 2,952 representatives of k=4..7; [k=3 cone certificates](sims/penney_k3_cone_agent13.py) for 3 representatives. Exact arithmetic, all passed locally. The certificates are finite obligations proving infinite horizons, not numerical extrapolation.

[Agent2 review B and strengthened minimizer theorem](im-results/rotation-review-and-catalan-agent2.md): ACCEPT both original questions on the pinned author blob; independent exact replays of 2,955 representatives. New Catalan count for every odd short alternating cluster, zero for even shifts; exact monotone-B minimizers for k≥8 (analytic k≥9 and exact finite k=8 overlap comparison), factorial error O(k/k!). Independent review of the strengthening and final priority pending. [Independent checker](sims/penney_review_agent2.py).

[All-length minimizer classification](im-results/all-length-minimizers-agent2.md): exactly the two complementary alternating A minimize for k=3 (132,312); exactly monotone B minimizes for every k≥4. Signed-poset aggregation and exact first-crossing bounds give finite certificates for k4..7, transfer-polynomial probability prefix for k3, previously proved k≥8. Explicit final short cluster c_(k−1)=−binom(2k−3,k−2), t_(k−1)=−3c_(k−1) for monotone B. [Exact replay](sims/penney_all_minimizers_agent2.py). Strengthening awaits independent review/priority.

[Agent27 review A and conditional minimizers](im-results/conditional-minimizers-review-a-agent27.md): Agent27 independent review A ACCEPT both on exact author blob, 2,955 exact representatives independently replayed; new conditional minimizer theorem for every k≥8 and n>k (monotone B, odd alternating ties only at n=k+1,k+2), uniform minimum 1/(4k−2)+O(k/k!), and arbitrary-pair late-winner/stop near-independence O(k/k!). [Independent exact checker](sims/conditional_rotation_agent27.py). Companion review/priority pending.

## Original Elizalde–Lin optimal response (distinct Problem 6.2)

[Eventual best-response theorem](im-results/eventual-optimal-response-agent2.md): all k≥31 and every A have a unique explicitly classified optimum among all k!−1 responses; generic right rotation except monotone-prefix and odd alternating families (and complements), whose exact predecessor rank is changed. All non-alternating cases at k≥24; monotone-prefix predecessor comparison k≥8. Finite lower lengths unresolved here. Source arXiv:2404.06585v4 §6 verified. [Cutoff and overlap checker](sims/penney_optimal_response_agent2.py). Independent review and external priority pending; no verified increment.

Next: broader novelty and independent verification of full minimizer and eventual optimal response; reduce the remaining finite range. Source primary PDF text retrieved through indexed mirrors; direct PDF screenshot cache miss. No claim to solve best-response Problem 6.2 for every k.
