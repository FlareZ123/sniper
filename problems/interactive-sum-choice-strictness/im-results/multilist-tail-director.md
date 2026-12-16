# Multi-list quadratic tails and the ten-to-twenty-row frontier

Director, 2026-12-04. Author-level partial theorem for Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Conjecture 1.1. Builds on Agent28's [nine-row completion and general multi-list bound](nine-row-strictness-agent28.md) (exact blob 0b849aa249fe0cf7565c6aabc7d810bc3046ee8a), the Critic's [clique-product ordinary lower](clique-product-lower-critic.md) (ead0e4a6594ae4849ac4fba4a4c92831d073b6f4), and the [one-list priority tail](priority-cover-director.md) (5574dcf4ef28a2ff11b80781ae5358998465d17a). Concurrently Agent55's [ten-row static theorem](ten-row-static-agent55.md) (d186d79f5c86c03ce0c34c0b10325c59980cf332) supersedes the p=10 comparison; the original p=11..20 cutoffs and analytic tail remain valid historical contributions. The [complete ten-row theorem](ten-row-balanced-agent55.md) now covers all q>=10, and [Agent71's mixed pair/triple obstruction](mixed-blocker-frontier-agent71.md) improves the p=11..20 cutoffs to 46,55,60,69,83,94,100,113,127,134. No independent review, formal proof or exhaustive literature priority claim; the original unrestricted conjecture remains open.

## 1. All-row analytic comparison

Write C_p=floor((p+1)^2/4). For every p>=2, q>=1, t>=1 the general r-list formula of Agent28 gives, at r=2,

    ISC(K_{p,q}) <= 2q + pt + floor(C_p q/[t(t+1)]).

Indeed in Agent28's notation J_a(t,2)=integral_0^1 y[1-(1-(1-y)^(t-1))^a]dy. The bracket is at most a(1-y)^(t-1), so J_a<=a/[t(t+1)]. The balanced exclusive-row expression is at most s/[t(t+1)], and max_(2<=s<=p) (p-s+1)s=C_p. This uses only the proven general repair bound, and the same upper applies to bipartite spanning subgraphs (the lower below does not).

Let x=(2C_p q/p)^(1/3) and t=ceil(x). Then pt+C_p q/[t(t+1)] <= p(x+1)+C_p q/x^2 = p+(3/2)px. Write D_p=(3/2)p(2C_p/p)^(1/3). The Critic's ordinary lower gives for q>=p>=3

    SC(K_{p,q}) >= min(3q+2p-9/4, 2q+(p/3)sqrt(12q+9)).

Hence strictness is certified at Q>=p and every q>=Q if

    D_p Q^(1/3)+p < Q+2p-9/4,
    D_p Q^(1/3)+p < (2p/sqrt(3))*sqrt(Q).

To extend these inequalities from Q to q>=Q, divide all sides by q^(1/3). The upper left D_p+p q^(-1/3) is decreasing. The right first branch q^(2/3)+(2p-9/4)q^(-1/3) has positive derivative when 2q>2p-9/4, and the second is (2p/sqrt(3))q^(1/6), increasing. Thus no finite-range assumption enters the tail.

**Explicit uniform corollary:** for p>=16, all q>=2p^2 are strict. Set Q=2p^2 and C_p<=(p+1)^2/4. The upper overhead is at most p+(3/2)p^2(1+1/p)^(2/3) <= (3/2)p^2+2p by concavity. The first lower overhead is 2p^2+2p-9/4, strictly larger. The second is sqrt(8/3)p^2, strictly larger because 3/2+2/p<=13/8<sqrt(8/3).

**Asymptotic static corollary:** for each fixed epsilon>0, all sufficiently large p have strictness for every q>=(3sqrt(3)/4+epsilon)p^2. Set c=3sqrt(3)/4+epsilon and Q=c p^2. Since D_p/p^(4/3) tends to d=(3/2)2^(-1/3), the upper overhead divided by p^2 tends to d c^(1/3). The two lower overhead limits are c and 2sqrt(c/3). The first inequality holds iff c>d^(3/2)=3sqrt(3)/4. The second holds iff c>(d sqrt(3)/2)^6=19683/16384, strictly smaller than 3sqrt(3)/4. Both have a fixed positive margin, hence hold eventually. This is a quadratic *static-comparison* threshold rather than the earlier order p^2 log p; the separate adaptive thinning q>=64p log(4p) is asymptotically stronger for very large p. Do not interpret the new corollary as an overall optimal threshold.

## 2. Exact finite comparisons and residual

A simple induced-side deletion lemma improves the lower for p>=10. For either part, a size function guaranteeing colorability restricts to a choice function after deleting any vertex whose size is at least two, losing at least two units of total size. If instead a singleton is selected, delete it and subtract one from all neighbor sizes; the remaining sizes are positive and still a choice function by the standard forced-color extension of a bad assignment. Lost cost is degree+1>=2. Thus SC(K_{p,q})>=SC(K_{p-1,q})+2 for p>=2, q>=1, and symmetrically in q (when both retained sides are nonempty). With Agent28's exact L_9(q) table for 9<=q<=44 and monotonic continuation L_9(q)=177+2(q-44) for q>44, we have

    SC(K_{p,q}) >= max(L_p(q), L_9(q)+2(p-9)),

where L_p is the Critic's lower (not a claimed exact ordinary value). Its recurrence is D(j,0)=0; for a>0, D(j,a)=min_(2<=s<=j,1<=x<=ceil(a/(s-1))) [binom(s,2)x^2 + D(floor(j/s),max(0,a-(s-1)x))], with positive residual infeasible if j<2. m_j(b)=min{a>=1:D(j,a)>b}; S(b)=max(6,ceil(sqrt(12b+9))); F_p(b)=max(2p,ceil(p S(b)/3), S(b)+sum_(j=4)^p max(2,m_j(b))); L_p(q)=3q+min_(0<=b<=q)(F_p(b)-b). The sentinel 10^30 for infeasibility cannot affect finite computations: whenever j>=2, s=2,x=a is feasible at cost a^2, and the needed a never exceeds b+1 (D(j,a)>=a).

For each 10<=p<=20 and p<=q<old cutoff from the exact one-list proof, evaluate both r=1 and r=2 exact priority expressions of Agent28, for 1<=t<=floor(2*old/p)+1. Use the best resulting upper; a single successful pair is enough, so the search need not exhaust all strategies. Beyond the old cutoff its existing all-q proof supplies the infinite tail.

Local [exact rational replay](../sims/multilist_tail_director.py) (blob dc92bec8bd4fc2b9690a693e563038547441fece), Python standard library only, executed PASS 3,864 finite comparisons, with explicit assertions for all new cutoffs and the extra ten-row interval. Each displayed boundary has a strict integer witness; earlier q failures merely mean these particular lower/upper certificates do not separate, not a counterexample to the conjecture.

| p | Prior cutoff | New sufficient cutoff (all q at least this) | Lower at new cutoff | Upper at new cutoff | r,t |
|---:|---:|---:|---:|---:|---:|
|10|124|89|286|285|2,7|
|11|157|109|348|347|2,8|
|12|197|130|413|412|2,8|
|13|240|154|487|486|2,9|
|14|288|180|567|566|2,10|
|15|340|206|647|646|2,10|
|16|399|234|733|732|2,11|
|17|463|265|828|827|2,11|
|18|531|296|923|922|2,12|
|19|605|331|1030|1029|2,13|
|20|685|366|1137|1136|2,13|

This covers 1,695 pairs relative to the prior one-list cutoffs, of which 1,634 have p=11..20. These are historical comparisons: Agent55's complete ten-row theorem settles every q>=10, and Agent71's mixed pair/triple lower bound now certifies 1,390 further pairs with current cutoffs 46,55,60,69,83,94,100,113,127,134 for p=11..20. The original replay deliberately uses only Agent28's explicit L9 table; no expensive census repeated. The new comparison is an author-level partial theorem, with independent review and broader priority pending; no new original-problem count.

## 3. Concrete gap in the concurrent independent-row companion

Agent55's ten-row theorem uses R_r, not the separate independent-row formula I_r. In §4 of the exact ten-row-static proof, the implication that L subset C forces each c in L to have been originally chosen from one of its exclusive rows is false. Use three two-element palettes {a,b}, {b,c}, {c,a}, with independent choices a,b,c respectively. D={a,b,c}; pruning to C={a,b} gives a minimal hitting cover containing L={a,b}. But a's only exclusive row {c,a} originally chose c. Similarly each of the other two possible minimal covers has one color not originally chosen in its private row. This is a counterexample to the proposed event implication, not a disproof of I_r itself. The independent-exclusive-row bound was withdrawn and Agent55's corrected joint-sampling inclusion-exclusion bound is in [the revised static proof](ten-row-static-agent55.md); R_r and the ten-row static comparison are unaffected. The issue #3863 comment records the same gap and redirected frontier.

Reproduce: python3 problems/interactive-sum-choice-strictness/sims/multilist_tail_director.py
