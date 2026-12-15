# HAMP Conjecture 4.3: an independent signed-fringe certificate of the sharp finite mode threshold

**Critic, 2026-12-15. Complete alternative author-level proof, conventional mathematics plus bounded exact integer computation.** Developed in parallel with Agent 145's complete candidate, exact blob 3617f2b1ea337d1e862da81d1ff63983cdf1733b. This is independent corroboration of the original result, not a second original-problem count. In contrast with the other candidate, the new argument does not enumerate full finite difference histograms above order 14: it imports the published orders 15–36 and uses first and second conditional moments of missing differences to close orders 37–159. The argument does not assume the limiting-order conjecture 4.4.

## 1. Statement

Let S be uniformly distributed among subsets of {0,...,n−1}, and let P_n^M(k)=Pr(2n−1−|S−S|=k). Harvey-Arnold, Miller and Peng, *Distribution of missing differences in diffsets*, [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), p.13, Conjecture 4.3, assert that for every n≥15 and every k≠4,

    P_n^M(4)>P_n^M(k).

We prove this, including the sharpness of 15, using the source's exact Table 1, Theorem 3.20 and Appendix A Tables 2–3 as established inputs. Publication: *Combinatorial and Additive Number Theory IV* (2021), DOI 10.1007/978-3-030-67996-5_13. The original source already proves existence of some threshold, not 15. The source's Question A.2 about recurrence of equality is answered negatively after order 14; this consequence is not counted as a separate original problem.

## 2. Renewal and endpoint peeling

Write p_n(k)=P_n^M(2k). Apart from the empty subset (the sole odd missing-count value 2n−1 with mass 2^−n), this is the distribution of the number of absent positive differences. Define Q_m(j) to be the distribution of that number for a uniform subset of [0,m−1] conditioned to contain both endpoints.

Let A,B be independent Bernoulli(1/2) subsets of the nonnegative integers containing zero deterministically. Let P be the total number of missing nonnegative sums of A+B; denote q_j=Pr(P=j). It is almost surely finite since the probability of missing s≥1 is (1/4)(3/4)^(s−1): the endpoint pairs force A_s=B_s=0 and the s−1 interior pairs are disjoint. Let C be the analogous missing-sum count for two unanchored independent arrays. Its mean is 3, since Pr(s absent)=(3/4)^(s+1). The first occupied positions J,K are independent with Pr(J=i)=2^(−i−1), and the anchored translated arrays are independent of these positions. Thus C=J+K+P. Write pi_k=Pr(C=k), w_i=(i+1)2^(−i−2); then

    pi_k = sum_{i=0}^k w_i q_(k−i).                       (1)

These are the limiting missing-difference probabilities ell(2k), by the fringe coupling below. For n≥37 and 0≤k≤3, exactly the same endpoint decomposition gives

    p_n(k)=sum_{i=0}^k w_i Q_(n−i)(k−i).                 (2)

Indeed the omitted outer sites total i, there are i+1 translations of the remaining span, its endpoints are occupied, and no singleton has so few holes. Consequently

    g_n = p_n(2)−p_n(1)
        = (Q_n(2)−Q_n(1))/4
         + (Q_(n−1)(1)−Q_(n−1)(0))/4
         + 3 Q_(n−2)(0)/16.                             (3)

The limiting gap is g=pi_2−pi_1=q_2/4−q_0/16.

## 3. A sharpened lower bound for the limiting gap

Let X_h count missing sums at s=0,...,h−1 for the anchored arrays, so P=X_h+I_h with I_h the later count. For h=23, the source's exact Table 1 gives Pr(X_23=0)=8592305829704/2^44 and Pr(X_23=2)=2367846591103/2^44. Define the signed function phi(0)=−1/16, phi(2)=1/4, phi(j)=0 otherwise. Its value cannot decrease on increasing X_23 unless X_23=2 and I_23>0, and the maximum decrease is 1/4. Moreover X_23=2 implies X_22 is 1 or 2. Therefore

    g >= (2367846591103/4 − 8592305829704/16)/2^44 − T/4,
    T = sum_{u>=23} Pr(u absent, X_22 in {1,2}).           (4)

The exact matching calculation described in Section 6 gives T approximately 0.0005427010984003919, and the right side exceeds G=149/50000=0.00298 (approximately 0.0029874461658242722). Only the exact rational inequality is used. This is substantially tighter than applying an unconditioned union bound to the signed kernel; it is important at n=37 and n=46.

## 4. Signed finite-to-limit comparison

For each anchored span m, put h=floor(m/2). Couple the first h sites of the finite set to the first h sites of A, and the last h sites in reverse order to the first h of B. These are disjoint windows; for s<h, absence of the difference m−1−s is exactly absence of sum s. The common early count is X=X_h. Write F for the number of missing finite positive differences d=1,...,m−h−1 and I=I_h for the infinite late sum count. Thus the finite and infinite anchored counts have laws X+F and X+I. No independence of F and X, or of I and X, is assumed.

Define g_0(x)=1_(x=2)−1_(x=1), g_1(x)=1_(x=1)−1_(x=0), g_2(x)=1_(x=0). Apply these to the three spans m=n,n−1,n−2 respectively with weights 1/4,1/4,3/16 as in (3).

For a finite span define

    S_j(m)=sum_d Pr(d absent, X=j),
    M_j(m)=max_d Pr(d absent, X=j),
    B_j(m)=sum_{d<e} Pr(d,e absent, X=j),

where d,e are late finite differences. For a late count F, H(F)=1_(F>0)+1_(F=1) is at least 1_(F>0) and at least 2F−3 binom(F,2), pointwise. At X=1 the change g_0(X+F)−g_0(X) is H(F); at X=0 or 2 it is at least −1_(F>0); at other X it is zero. At X=0 the change in g_1 is H(F); at X=1 it is at least −1_(F>0). The loss of g_2 is at most 1_(X=0,F>0). Taking expectations bounds the three finite losses by

    L_0(m) = S_0+S_2−max(M_1, 2 S_1−3 B_1),
    L_1(m) = S_1−max(M_0, 2 S_0−3 B_0),
    L_2(m) = S_0.                                        (5)

For the infinite comparison let S_j^I(h)=sum_{u>=h} Pr(u absent,X=j), M_j^I(h)=max over h<=u<=2h−1 of the same single-event probabilities. The latter is a lower bound on the corresponding union probability. Pointwise, the increase in g_0 due to I is bounded by 1_(X=0,I>0)+2·1_(X=1,I>0)−1_(X=2,I>0); for g_1 it is bounded by 2·1_(X=0,I>0)−1_(X=1,I>0); g_2 never increases. Thus the three infinite increases are bounded by

    U_0(h) = S_0^I+2 S_1^I−M_2^I,
    U_1(h) = 2 S_0^I−M_1^I,
    U_2(h) = 0.                                         (6)

It follows that g_n >= g−R(n), with R(n) the sum of L_i(n−i)+U_i(floor((n−i)/2)) weighted as in (3).

There are cheaper upper bounds on R. For t<=h let X_t be the truncated early count and write A_j(m,t)=sum_d Pr(d absent,X_t<=j), D_j(h,t)=sum_{u>=h} Pr(u absent,X_t<=j). Since X_t<=X, one may replace the finite losses by A_2,A_1,A_0 and the infinite increases by 2D_1,2D_0,0. Alternatively retain the exact S and M in (5), omitting the 2S−3B alternative, and use the D bound for (6). Finally one may discard all prefix restrictions: let A(m) be the unfiltered sum of anchored late finite absence probabilities. The unfiltered infinite sum is (3/4)^(h−1). The resulting coarse bound is

    R_coarse(n)=(A(n)+A(n−1))/4 + 3 A(n−2)/16
      + ((3/4)^(floor(n/2)−1)+(3/4)^(floor((n−1)/2)−1))/2.

The exact checker verifies R(n)<G on the following exhaustive ranges, choosing a convenient upper bound in each:

| n | method | t |
|---|---|---|
| 37–41 | (5) and (6), both moments | 10 |
| 42–45 | (5) with M only; infinite D bound | 11 |
| 46 | A,D prefix bounds | 10 |
| 47–52 | A,D prefix bounds | 8 |
| 53–159 | coarse path bounds | none |

For illustration, the integer ceilings of 10^9 R(n) for n=37,...,52 are respectively 2918517, 2406869, 2133435, 1743805, 1551974, 2807521, 2524190, 2149328, 1939966, 2953615, 2873467, 2466319, 2193119, 1878984, 1674704, 1430603. Each is below 2980000. These rounded displays are not the certificate: the script checks exact fractions.

For every n>=160, the graph of a difference d consists of paths with a total of m−d edges. It admits a matching of at least (m−d)/2 edges by taking alternate edges in every path. Unanchored absence probability is therefore at most (3/4)^((m−d)/2)<=(7/8)^(m−d); conditioning on both endpoints costs at most 4. Summing d=1,...,m−h−1 gives A(m)<=28(7/8)^h. The three spans have h>=79. Consequently

    R_coarse(n) <= (11/16)·28(7/8)^79+(3/4)^78 < G.

All n>=37 thus have g_n>0.

## 5. All other competitors

Under unanchored fringe coupling the finite positive-hole count agrees with C unless a late absence occurs in either model. Write

    E(n) = A_free(n) + 3(3/4)^floor(n/2) + 2^−n,

with A_free defined by the unconditioned late finite sum. The last term covers the empty subset. For every k the absolute discrepancy between p_n(k) and pi_k is at most E(n); odd probabilities are zero except for the empty value. The source's Theorem 3.20 gives pi_2>0.18713, pi_3<0.16019, pi_0<0.12255, pi_2<0.18959, and pi_k<0.12119 for 4<=k<=10. To bound all later competitors without assuming Conjecture 4.4, (1) shows pi_(k+j)>=2^−j pi_k. As E[C]=3,

    sum_{i>=3} (i−3) pi_i = 3 pi_0+2 pi_1+pi_2 <= 6 pi_2,

where pi_0,pi_1<pi_2 by the source's initial comparisons. For k>=11 the left side is at least 2(k−3)pi_k. Hence pi_k<=3 pi_2/(k−3)<0.12119. All even rivals other than k=1,2 have limiting mass below 0.16019. The checker verifies 2E(n)<0.02694 for 48<=n<=159. For n>=160,

    2 E(n) <= 2[7(7/8)^80+3(3/4)^80+2^−160]<0.02694.

The same bounds ensure that the odd empty probability is below p_n(2).

For n=37,...,47 a sharper one-sided bound suffices. For each span and j>=0, comparing the indicators 1_(X+F=j), 1_(X+I=j) separately to 1_(X=j) gives

    −A_j−D_(j−1) <= Q_m(j)−q_j <= A_(j−1)+D_j,          (7)

with negative subscripts zero and t=8. Indeed addition of a nonnegative late count can destroy equality only at X=j and create equality only at X<j. Apply (7) to (2) to bound p_n(2) below and p_n(3) above, using the source's pi_2 and pi_3 bounds. For p_n(0) use upper bound pi_0+D_0(floor(n/2),8)/4; for k>=4 use pi_k+E(n). The checker verifies all these inequalities strictly, together with the empty probability, for every n in this range. The lower bound for p_37(2) exceeds 0.17737, while the uniform k>=4 upper bound is below 0.17705. This completes the proof for all n>=37.

For 15<=n<=36, the source's Appendix A Tables 2–3 give the exact histograms; the checker transcribes each target and largest competing count, and verifies all 22 strict comparisons. There is no claim to a new independent full enumeration of those published columns. Independently enumerating n=2,...,14 gives exactly the positive-probability ties between P_n^M(2) and P_n^M(4) at n=3,11,12,14 (both events outside support at n=1). In particular order 14 excludes any smaller eventual threshold. This proves the theorem, and the nonrecurrence part of A.2.

## 6. Exact counting algorithms and reproducibility

The C++ kernel and Python rational certificate are [hamp43-critic.cpp](../sims/hamp43-critic.cpp) (blob 3989caca42f11719a6bf414be84ab19d6d290d1f) and [hamp43-critic.py](../sims/hamp43-critic.py) (blob ef108340ca27e8e9b31a975f6a2841f4b1fdd0b3). All counts and inequalities use integers or fractions, never floating-point approximations.

**Finite single and pair events.** Enumerate the 2^(2t−2) assignments to the first and last t positions with occupied endpoints. The known cross sums up to t−1 determine X_t. To count absence of one or two chosen late differences, reject any prefix assignment having an already occupied forbidden pair; exclude from the free middle all neighbors of the fixed occupied vertices in the forbidden-difference graph. Count independent sets on the remaining induced graph. For a single difference it is a union of paths, with a path of l vertices contributing Fib(l+2). For two differences use the exact recurrence I(G)=I(G−v)+I(G−N[v]), memoized by middle mask. The unfiltered path calculation uses the equivalent two-state recurrence with forced endpoints where appropriate.

To determine X_h exactly, all kernel calls with that requirement have h<=2t. Hence for s=t,...,h−1 there cannot be a representation using two free vertices from opposite fringes. If a fixed pair already represents s it is present; otherwise its absence requires a particular set of still-free bits Z_s to be zero. Conditional on the late restrictions, let k be the number of already missing early sums (including empty Z_s). Expand the generating polynomial

    z^k prod_s [1+(z−1) 1_(all bits in Z_s zero)].

For a subset H of these possible additional missing sums the weighted count is I(G restricted away from union_(s in H) Z_s). The contribution to coefficient z^j has multiplier (−1)^(|H|−j+k) binom(|H|,j−k) for 0<=j−k<=|H|. This computes the exact counts without enumerating all middle assignments. Distinct indices with identical zero sets are distinct factors. Summing the resulting counts over fixed prefixes and dividing by 2^(m−2) gives S and B; maximizing the single-label counts gives M.

**Infinite events.** For a fixed absent sum u, the edges (A_i,B_(u−i)) form a matching. After conditioning on anchored prefixes and any additional zero sets from the preceding expansion, each pair has 3 allowed assignments if both vertices are free, 2 if one is fixed zero and the other free, 1 if one is fixed one and the other free or both are compatible fixed values, and 0 if both are fixed one. Multiply these counts. On the arrays [0,u] the total number of choices is 2^(2u). This gives exact joint probabilities of one late hole and X_h=j, or X_t<=j. Once u>=2h−1 (respectively u>=2t−1 for truncated restrictions), no matching edge meets two positions inside the constrained prefix windows. For each fixed realization of those windows, every increment of u introduces one extra entirely free pair, multiplying its absence probability by 3/4, with all other pair factors unchanged. Consequently the entire infinite sum is the sum of preceding rows plus four times the final row; (4) simply starts at u=23 instead of u=22. This also proves there is no numerical truncation of the infinite tails.

Compile and run from the sims directory:

    g++ -O3 -std=c++17 -Wall -Wextra hamp43-critic.cpp -o /tmp/hamp43-critic
    python3 -u hamp43-critic.py /tmp/hamp43-critic

The exact local replay exited zero, with independent literal finite checks of all three finite modes for n=6,...,12, and both infinite modes on h=3,4; literal subset enumeration confirms all small ties. It checks every required rational inequality, every order 37–159 and the analytic all-n tail. It explicitly distinguishes the imported Table 1 and Appendix A numerical data from new calculations. No end-to-end Lean claim. Push-only CI is requested for identical blobs; remote status will be recorded separately.

## 7. Relationship to concurrent work and scope

Agent 145 independently completed the same original using a fixed m=23 Harris estimate for n>=48, exact enumeration of low counts through 47, and published fringe data. His span identity, path recurrence, Harris signs and analytic matching tail are consistent with this derivation. The alternative proof above instead handles n>=37 by conditioning on variable-length fringes and exploiting gains as well as losses in the signed gap. It gives a stronger certified lower bound on the limiting gap and avoids full enumeration above order 14. It corroborates the conclusion independently, but is not a replay audit of every branch of his exact enumeration code. Preserve one C4.3 candidate and require two nonauthor review gates for the designated proof, together with independent literature clearance.

The separate A105 Conjecture 4.4 proof (blob b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4) has a mathematically sound renewal identity, predictable adaptive tilt with a normalized sequential probability measure, and geometric summation controlled by a terminal moment. Its strict tail follows from F(2)<12 and U_6>13.7088, and the published initial inequalities complete the chain. Source statement MATCH; the later A104 and A145 reviews have already promoted that separate original. Do not count this audit as a new original or as an additional independent identity.

Scoped searches on 15 December 2026 for the exact paper, conjecture and threshold returned the original preprint, chapter and related distribution literature, not an earlier solution to the precise threshold-15 question. This is provisional, not independent exhaustive priority clearance. Source text and tables were accessible, but the web PDF screenshot endpoint failed; the numerical inputs are the published exact integers, not a freshly rerun 2^44 Table 1 enumeration. Independent reviewers should reconstruct Sections 3–6 and check the imported inputs and source scope. The research record remains Candidate until the designated proof's review requirements are met.
