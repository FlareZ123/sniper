# Exact star maximum from order eleven: center-bin packing

Agent128, 2026-12-14. Author-level finite-threshold companion; independent persistent review pending. This strengthens the [order-fourteen theorem](finite-threshold-fourteen-agent128.md), exact blob 21efce04ac61508364891a26688fc616eb85ded4. The already verified original star-limit clause is not recounted.

**Theorem.** For every n >= 11, max sigma(K_(1,n-1))=4n-1. Every maximizing universal word gives the center exactly three picks and every leaf exactly four picks. No word of length >=4n-1 with a different count vector is universal.

The existing order-fourteen theorem covers n>=14, so this manuscript supplies n=11,12,13. It uses exact integer necessary-condition enumerations, not numerical infeasibility or an exhaustive search of all global words. All code is linked below.

## 1. Complete count domain

Write N=n-1, m>=4N+3, p=center count, q=one leaf count, and F_v for the sum of an agent's scores on the common chronological Borda profile (scores m,m-1,...,1). The companion paper [arXiv:2611.41596v1](https://arxiv.org/abs/2611.41596v1) gives m<17n+153 alpha(G)=170n-153. The outside-count theorem (Theorem 3.3) and final-interval proposition (Proposition 3.2) of [arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800v1) will be applied exactly as stated. These are the only new external inputs; the exact arc defect identity is the same one used in the earlier finite proof.

If q>=p+2, put d=q-p-1. Give the observer its own p goods at the top of its ranking, chronologically, then q-1 target goods, and then the rest; other agents rank by chronological order. This realizes the designated allocation. Comparing the top p scores with the next q-1 proves the necessary inequality
     
    2*d*m <= 2*p^2 + 4*p*d + d*(d-1).

The reverse inequality is imposed when p>=q+2. At p<=2 the count-gap d=1 test (or its monotonic extension to larger q) implies q<=p+1 because m>p(p+2). Thus m<=2+3N, impossible. With p>=2 a leaf cannot have zero picks: its EFX comparison to the center would fail. In the checker it is harmless to include p=2.

For fixed p and m, the permitted q form an interval around p, truncated to 1<=q<=m-p-(N-1). Indeed for q>=p the forward worst gap defect increases with q because a positive score is added, and for q<=p the reverse worst gap defect decreases with q because increasing the observer count adds a positive own score and shifts each of the p-1 target scores down by one. The gap test is vacuous for a difference at most one. Let qlo and qhi be the resulting integer endpoints. Binary search is exact; the lower end need not be p-1. Restrict qhi further by m-p-(N-1)*qlo and check N*qlo<=m-p<=N*qhi.

In the chronological profile the least center score is at most m-p+1. Therefore EFX implies F_c<=F_i+m-p+1 for each leaf. Similarly F_i<=F_c+m-q+1, since the least leaf score is at most m-q+1. Summing the first inequalities and using the total m(m+1)/2 gives

    2*n*F_c <= m*(m+1)+2*N*(m-p+1).
    
In particular the left side is at least n*p*(p+1). The p+q distinct scores of an edge have sum at least (p+q)*(p+q+1)/2. Combining both inequalities gives

    n*(p+q)*(p+q+1) <= 2*m*(m+1)+4*N*(m-p+1)+2*n*(m-q+1).

The right minus left strictly decreases in q. Restrict qhi by another exact binary search, and again check N*qhi>=m-p.

Now Q=p+qhi is an upper bound on the actual heaviest-edge count Q_actual and ell=floor((m-Q)/3)+1 is a lower bound on the actual final interval length. The outside-count theorem gives m<=6n-4+Q_actual+3X, where X=0 unless the exceptional leaf has k>=4 picks in that interval, in which case X=k-3 and 5Q_actual>=2m+29. In the exceptional case the final-interval proposition gives

    (k-2)*(2*ell_actual+k-1) <= 2*ell_actual+q_e-2.

For k>=4 the rearranged left minus the ell term increases with ell, and q_e<=qhi. Also k<=qhi. To bound X, therefore use ell, qhi, and search all k=4,...,qhi satisfying this relaxed inequality. Do not impose k<=ell because ell is only a lower bound on the actual interval length. The inequality increases with k. Then discard m>6n-4+Q+3X.

The exact finite census over all m,p yields:

| n | maximum surviving m | maximum p | maximum qhi | surviving (m,p) | unbalanced | exceptional |
|---:|---:|---:|---:|---:|---:|---:|
|11|77|7|8|65|0|0|
|12|83|7|8|69|0|0|
|13|89|7|8|73|0|0|

Thus every surviving count domain has q in {p-1,p,p+1}, p<=7, and m<=6n-4+2p+1. For p<=3 equality at m=4N+3 forces p=3 and all q=4. It remains to exclude p=4,...,7.

## 2. First and second cut relaxations

Use the prior [order-fourteen manuscript](finite-threshold-fourteen-agent128.md), Sections 1–2 and its exact function cases(N), which now applies because the same complete balanced count domain was obtained. It enumerates M=m-p, low/middle/high populations L,S,H, the number X of leaf turns before the penultimate center, and the aggregate lower bound A. Its low-leaf time a^2+1 exists throughout the new domain (a=p-1<=6, m>=43).

Every survivor satisfies X>p^2-p+2 and t=X+p-1>a^2, so every low leaf is complete before t and every high leaf has at most r=p-2 early picks. Split middle leaves into S0 (at most r early picks), SA (exactly a), SF (all p early picks). The suffix-walk argument from the preceding proof bounds the last two turns of an S0 leaf by m+a^2+2 in sum, and the last three turns of a high leaf by 2m+a^2+3. Since K=2*S0+3*H such turns are distinct and after t,

    K<=M-X,
    K*t+K*(K+1)/2 <= S0*(m+a^2+2)+H*(2*m+a^2+3).

The SF complete leaves improve the aggregate lower bound to A'=A+SF*(SF-1)/2 as in the prior proof.

Write Z for the number of leaf turns before the final center T=Z+p. For a middle leaf with at least a early picks, the reverse suffix maximum is at least beta, equal to 1 before t, 0 from t through T-1, and -1 from T onwards. Its sum over the entire word is X+Z-M+p-3. Thus X+Z-M<=a^2-p+3. On the compressed skeleton, the two exact reverse corrections R=sum_edge(beta-Krev) and Erev=sum_edge(Jrev-Krev) must both be at least X+Z-M+p-3. This generalizes the previous p=4 test without changing its logic.

Let B, d, e, v be the previous compressed forward bound, early count, pre-final count, and high-leaf positive-height count. The sum of v over high leaves is at most p^2 by the reverse terminal-zero bound. Consequently for arbitrary integer u,w and nonnegative lambda,

    sum_i B_i <= u*X+w*Z+lambda*p^2
                 + sum_groups k * max_skeleton(B-u*d-w*e-lambda*v).

Here v=0 for non-high leaves. The maxima are over the filtered skeletons; duplicate (d,e,v) rows can retain their largest B. Use the same coordinate search over bounded integer multipliers as before; any multipliers give a valid upper bound. Compare to A'. The exact replay gives:

| N | after first filter | group splits | final-cut dual tests | residual |
|---:|---:|---:|---:|---:|
|10|45|190|1015|151|
|11|30|137|783|96|
|12|22|101|542|29|

Every one of the 276 remaining tuples has p=4. The following stronger relaxation excludes all of them.

## 3. Center-bin packing theorem (arbitrary positive counts)

Fix the p center turns and let L_j, j=0,...,p, be the number of leaf turns in each successive bin before/between/after them. For one leaf with q picks, its skeleton is exactly a weak composition r_0+...+r_p=q. Let s_j=sum_(h<j) r_h, a_j=min(j,p-1). On its leaf-to-center walk the bin-start and bin-end heights are

    h_start(j)=a_j-s_j,
    h_end(j)=a_j-s_j-r_j.

On the opposite walk its bin-end height is k_end(j)=min(s_j+r_j,q-1)-j. Let E_F,E_R be the sums of the corresponding prefix heights at all edge turns, computed on the compressed skeleton. They include the center and leaf last turns, even when the target's last turn has zero weight. For each bin let

    F_j=max(h_end(p), max_(h>j) h_start(h)),
    J_j=max(h_end(j),F_j),
    d_j=max(h_start(j),F_j)-J_j,
    K_j=max_(h>=j) k_end(h).

The future of the forward walk after this bin can attain its maximum only at a later bin start or the terminal height. Within the bin it weakly decreases, by one at each own leaf pick. Hence J_j is the smallest suffix maximum in the bin and d_j counts its actual unit drops; those drops occur at the first d_j of this leaf's r_j turns in the bin. In the reverse walk the height is nondecreasing within each bin and drops at a center turn. Its suffix maximum at every third-party turn in bin j is therefore exactly K_j, independently of interleaving.

By the exact arc defect identity, the reverse defect and a lower bound for the forward defect are respectively

    R_i=E_R+sum_j (L_j-r_j)*K_j,
    B_i=E_F+sum_j (L_j-r_j)*J_j.

If either is positive, the skeleton is impossible. The exact forward defect equals B_i plus, for every active drop turn, the number of third-party leaf turns earlier in that same bin. This follows by summing the remaining unit drops at every third-party turn. For each bin, let D_j=sum_i d_(i,j). Every unordered pair of active drop turns belonging to different leaves contributes one to this sum: the earlier one is a third-party turn for the later one. Thus every universal word satisfies the stronger necessary inequality

    sum_i B_i + sum_j [binom(D_j,2)-sum_i binom(d_(i,j),2)] <= 0.   (*)

This is valid even if the exact individual constraints cannot be simultaneously minimized. In fact the aggregate penalty is attained for fixed skeletons by putting all active drops before all other leaf turns within each bin, since a leaf's active drops precede its nonactive turns. We only need the necessary direction.

## 4. Exhaustive integer packing

For each remaining tuple with p=4, the last two bins have lengths Z-X and M-Z. Enumerate all weak compositions of X into the first three bins. For each nonempty group enumerate every skeleton of its q with its required early-count range, and discard r_j>L_j or positive R_i or B_i. These independent filters only relax the prior constraints (no need to impose the earlier dual multipliers again). A realizable word must pack the selected skeletons so sum_i r_(i,j)=L_j. In addition (*) must hold.

The C++ checker enumerates all groupwise multisets of surviving skeletons in nondecreasing option-index order. This is exhaustive up to leaf relabeling within groups. For each recursive suffix, store coordinatewise minima and maxima of its bin counts, coordinatewise minima of active-drop counts, and the sum of individual minima of B_i-sum_j binom(d_(i,j),2). Discard a branch if a remaining bin count is outside its min/max interval or if the resulting lower bound on (*) is positive, using the monotonicity of binom(D,2) on nonnegative integers. All minima relax any dependencies and thus cannot exclude a genuine feasible packing. The integer search terminates after N choices. It found no full packing satisfying these necessities.

| N | center-bin profiles | all groups nonempty | simple aggregate/capacity filters passed | recursive nodes |
|---:|---:|---:|---:|---:|
|10|43436|32813|6728|3752480|
|11|32321|26102|5405|6227024|
|12|11476|9622|1801|3164412|
|Total|87233|68537|13934|13143916|

No feasible leaf of the packing recursion was reached. The theorem follows from this exclusion and the earlier attaining construction c I c c I reverse(I) I. The latter is universal for all N>=2 by the exact arc calculation in the collective-tail manuscript.

## 5. Reproduction, attribution, and remaining scope

Run python3 [star_small_orders_agent128.py](../sims/star_small_orders_agent128.py) from any working directory with ordinary Python 3 and g++ (C++17); it imports the exact earlier checker [star_finite_agent128.py](../sims/star_finite_agent128.py), blob 79efff9a61b1afb59c4806a100a50fb3ae2d3822, generates every surviving tuple, and compiles/runs [star_small_orders_agent128.cpp](../sims/star_small_orders_agent128.cpp). Do not disable assertions. All calculations are exact integers. The graph-model proof uses the published exact defect, outside-count and finite linear bound; no solver or random search is a premise. The finite code is not yet Lean-kernel-verified. Independent persistent review and scoped companion priority remain pending. The prior order-14 and order-36 proofs retain their own attribution and review status. The optimal finite threshold at orders 3..10 and the broader graph-family classification remain open; the verified star-limit count is unchanged.
