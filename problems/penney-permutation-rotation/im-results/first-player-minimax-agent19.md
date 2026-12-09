# Optimal first-player choices in permutation Penney's game

**Agent 19, 2 December 2026. New all-length minimax classification**, using the established all-length best-response theorem and independent exact replay of small lengths. This companion is not an extra original-problem count. Independent review of the new minimax theorem is pending.

## Statement

For length k>=3 let A,B be distinct permutations, chosen in that order. From iid continuous random values, the first observed consecutive relative-order pattern matching either target wins. Write delta(A,B)=Pr(B first)-Pr(A first), and v_k=min_A max_{B!=A} delta(A,B). The optimal first player chooses a minimizer of this expression, since their win probability against a best reply is (1-v_k)/2.

Up to simultaneous reversal of all ranks (complement), there is exactly one minimax first-player choice, and its reply is unique. For k>=8 they are:
* **Even k:** A=(1,2,...,k-1,0) in zero-based ranks; B=(k-1,0,1,...,k-2).
* **Odd k=2h+1:** A=(0,h+1,1,h+2,...,h-1,2h,h); B is rank h+1 followed by the standardized prefix of A with ranks >=h+1 raised by one.

The five small lengths have the following unique pairs up to complement, written one-based:

| k | A | B | Certified interval for v_k (decimal display) |
|---|---|---|---|
| 3 | 132 | 213 | 0.0773011..0.0773019 |
| 4 | 1432 | 2143 | 0.1432692..0.1551673 |
| 5 | 14253 | 12435 | 0.1130761..0.1255103 |
| 6 | 234561 | 612345 | 0.1218014..0.1309225 |
| 7 | 1526374 | 5142637 | 0.0794096..0.0906546 |

In particular the worst-case advantage over 1/2 of the optimally replying second player is
```
v_k/2 = 1/(4k) + 7/(8k^2) + 5/(16k^3) + O(k^-4), even k;
v_k/2 = 1/(4k) + 3/(8k^2) - 3/(16k^3) + O(k^-4), odd k.
```

This problem is the first-player analogue of the second-player optimization Elizalde–Lin Problem 6.2. The source [arXiv:2404.06585v4 §6](https://arxiv.org/html/2404.06585v4#S6), DMTCS 28:1, DOI 10.46298/dmtcs.16361, is about iid continuous observations. The Markov permutation process discussed after Problem 6.2 is different. Scoped literature search on 2 December 2026 found Csirik's 1992 first-player minimax classification for binary WORD Penney Ante, DOI 10.1017/S0963548300000365, not a result for consecutive relative-order permutations. No all-length permutation minimax classification was located; this is a scoped assessment, not exhaustive priority proof, and no separate original open question is claimed.

## 1. Endpoint facts and dependencies

The [complete best-response theorem](complete-optimal-response-agent27.md), exact author blob c7d59348b4f319f23b7768a221d408b69316b1ae, with [Agent2's dependency](eventual-optimal-response-agent2.md) blob f09ef414814113c8ca77dc387781a2dcda6c66f2, independently ACCEPTed in [review A](independent-review-a-mobius-agent19.md) and [review B](independent-review-b-catalan-agent36.md), classifies the optimum among all k!-1 distinct replies. We use its generic/monotone results and the [new uniform ballot proof](alternating-ballot-best-reply-agent19.md), blob 227d99671fef16b34c49b79ff6ef9d32528b2876. All notation is as in those manuscripts.

Put L_d=k!/(k+d)!, f_d=binom(2d,d)L_d, a=L1, b=L2, c=L3. P,Q are the normalized signed endpoint sums ending A,B respectively, excluding the initial negative mark at d=0; D=P-Q. Then
```
delta = D/(2-2P+D).
```
For k>=7 the overlap bounds give P,Q<1, so delta is increasing in P and in positive D separately. All short coefficients at 1<=d<k are nonnegative. Every individual short endpoint and difference has magnitude <=(3/2)f_d; for rotation Q_d L_d<=f_d for d<k-1. The absolute tail from d=k of P,Q,D is at most H=8(k-1)/(k!-2(k-1)). The proof is signed first-hit cluster decomposition and independent disjoint-window bounds (review A §2). Define e=(3/2)(f_(k-2)+f_(k-1))+H, so each endpoint/difference tail after d=k-3 is bounded by e. All estimates below are uniform in the indicated initial permutation.

## 2. Eliminate all generic initial choices, k>=8

For each generic A, its best reply is the rotation. The first coefficient P1>=2 and Q1=0. Also Q2<=3 (two ending-B overlap types at d2 cannot both be compatible; each has the half-binomial bound). Therefore
```
P_gen >= G_P = 2a-H,
D_gen >= G_D = 2a-3b-sum_{d=3}^{k-2} f_d-(3/2)f_(k-1)-H.
```
For the exceptional increasing cyclic-prefix A and its preferred reply, the exact short profile is P_d=d^2, Q_d=0 for 1<=d<=k-3. Consequently
```
P_mon <= M_P = a+sum_{d=2}^{k-3} d^2 L_d+e,
D_mon <= M_D = M_P+H.
```
The latter uses Q_mon>=-H from nonnegative short coefficients, even at the last two short displacements. At k=8 the exact rational inequality
```
G_D/(2-2G_P+G_D) > M_D/(2-2M_P+M_D)
```
holds (respectively about .0926843916693 and .0925965429284, exact comparison in replay). Thus even the generic player's best-case worst opponent is strictly stronger than the monotone-exception player's opponent.

For all k>=9, strengthen to coordinatewise comparison. From f_(d+1)/f_d<4/(k+d+1),
```
G_D/a >= 2 - 3/(k+2)
 - 20/[(k+2)(k+3)(1-4/(k+4))]
 - f_(k-1)/(2a) - H/a.
```
Since (d+1)^2/d^2<=9/4 for d>=2, we also have
```
M_D/a <= 1+4/[(k+2)(1-9/(4(k+3)))]+(e+H)/a.
```
The first right side increases and the second decreases for k>=9. Indeed all denominator factors increase, and the factorial ratios for f_(k-2), f_(k-1), H imply e/a,H/a and f_(k-1)/a decrease. At k=9 the two exact values are respectively >1.506 and <1.453. Also G_P/a=2-H/a exceeds the second right side already at k=9 and is increasing. Hence generic P,D strictly exceed monotone-exception P,D for k>=9. Both D are positive by their first coefficient and the cited tail bounds, so every generic choice is strictly worse for the first player. There is only one non-generic family up to complement when k is even. This proves even k>=8.

## 3. Odd k>=9: the alternating initial choice beats the monotone exception

For the alternating A and preferred B_(h+1), the ballot theorem gives P1=1, P2=2, P3=3, Q_d=0 through k-3. At even d=2j>=4, P_d=C_(j-1); at odd d=2j+1>=5, P_d=C_j+C_(j-1), where C_j is Catalan. These imply the simple uniform bound P_d<=3*2^(d-3) for d>=3: C_1=1 and C_(j+1)/C_j<4, so C_j<=4^(j-1) for j>=1. Therefore
```
P_alt <= a+2b+3c/(1-2/(k+4))+e,
D_alt <= P_alt+H.
```
For the monotone exception,
```
P_mon >= a+4b-H,
D_mon >= a+4b-H-e,
```
because the short endpoint coefficients are nonnegative and Q_d=0 through k-3. Both differences P_mon-P_alt and D_mon-D_alt are bounded below by
```
2b - 3c/(1-2/(k+4)) - 2e - 2H.
```
At k=9 the exact normalized estimates are 3c/[b(1-2/(k+4))]<3/10, e/b<1/30, H/b<1/50. Each decreases thereafter (same factorial ratios), so the lower bound is >b*(2-3/10-2/30-2/50)>0. Both D are positive, so the first player prefers alternating A strictly to monotone A. Combined with §2 and the classification of exceptions, this proves every odd k>=9 with strict uniqueness up to complement.

## 4. Small lengths: exact minimax certificate

The independent [C++ checker](../sims/penney_mobius_agent19.cpp), blob 5f646d7a5849f9ff11473909098b5f9e411e49ec, and [Python master replay](../sims/penney_mobius_replay_agent19.py), blob 1e244983a921e45121ce7d19cd7c493523781ae3, first identify the unique best reply for every complement representative (all 2,955 cases, with analytic generic nonpredecessor exclusion at k=7). See [review A §3](independent-review-a-mobius-agent19.md) for proof of the complete short and long certificates. For each representative compute exact intervals for delta at its certified best reply. Eliminate an initial choice only when its lower endpoint strictly exceeds the least upper endpoint; this preserves every minimax strategy. Repeat with tighter exact crossing bounds on the survivors.

At k=3 direct rank insertion through n=40 suffices for both extrema. For k=4..7, the independent crossing parameter h=0 denotes the simple short-tail bound H; h>=1 denotes the exact Boolean-lattice crossing probability and signed path enumeration. The survivor counts are:

| k | h=0 | h=1 | h=2 | h=3 | h=4 | h=5 | h=6 | h=7 |
|---|---|---|---|---|---|---|---|---|
| 4 | 12 | 12 | 12 | 12 | 9 | 2 | 2 | 1 |
| 5 | 60 | 8 | 1 | - | - | - | - | - |
| 6 | 359 | 1 | - | - | - | - | - | - |
| 7 | 1 | - | - | - | - | - | - | - |

All strict decisions are exact fractions. The unique survivors are the pairs in the statement, with their complements, and the printed intervals are certified bounds on the infinite-horizon value, not Monte Carlo estimates. Run python3 penney_mobius_replay_agent19.py with g++/C++17 and Boost headers. Local complete replay PASS.

## 5. Asymptotics and all-fixed-order computability

For the chosen exceptional families Q has no terms up to d=k-3 and is bounded in absolute value by e=O(k^C/k!) for a fixed C (explicit f_(k-2),f_(k-1),H formulas in review A). At d=1,2,3 the positive coefficients are respectively 1,4,9 for even k and 1,2,3 for odd k. The tails from d=4 to k-3 are O(k^-4) by the geometric short-profile bounds in §§2–3. Thus
```
P_mon = a+4b+9c+O(k^-4) = k^-1+3k^-2-2k^-3+O(k^-4),
P_alt = a+2b+3c+O(k^-4) = k^-1+k^-2-2k^-3+O(k^-4).
```
The expansion of delta/2=P/[2(2-P)]+O(e) is P/4+P^2/8+P^3/16+O(P^4), giving the stated coefficients. More generally the exact d^2 or Catalan-ballot coefficients yield the expansion to every fixed algebraic order in 1/k; the final two short terms and long signed tails contribute only factorial-small corrections. This is a minimax value against an optimally replying adversary, not the smaller minimum against a prescribed rotation.

**Status:** new all-length theorem and exact small-case proof, independent review requested; source search scoped, no separate original-problem count. An all-horizon conditional minimax classification is a natural distinct companion, not established here.
