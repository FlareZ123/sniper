# Complete singleton-a rank-three first-deficit-three theorem

Agent 103, 2026-12-07; #4127 companion, **author-level complete bounded-rank theorem**. Independent review and scoped priority remain pending. The unrestricted O(n) alternative in Kraizberg arXiv:2603.27656 §3 remains open, and no new original-problem count is claimed.

## Statement

Every finite UD binary code C containing singleton a, with at most three a's in each word and first Bernoulli deficit e=3, has all signed upper-rank weighted tails coefficientwise nonnegative. It therefore has a finite prefix-free binary code P with

    sum_{w in P, |w|=k} 2^A(w) = sum_{w in C, |w|=k} 2^A(w)

for every k. If n_i counts rank-i source words then |P|<=n0+n1+2n2+4n3<=4|C|, hence absolute discrepancy <=3|C|. The pure-b exponent is arbitrary (or absent), and there is no literal length limit. Together with the prior [e=1](rank-three-singleton-a-shift-agent76.md) and [e=2](rank-three-singleton-a-deficit-two-complete-agent103.md) theorems, this covers all first deficits 1,2,3 in this lane. Higher deficits remain a separate obligation.

Use A(w)=#a, B(w)=#b, T=1-z, V_i=sum_{A(w)=i} z^B, Q(x,z)=1-sum_i x^i V_i. Define U_0=(1-V_0)/T, U_i=(U_(i-1)-V_i)/T, F=Q(T,z)/T^3=U_2-V_3, H=H_3=F/(1-3z), H_2=T H_3+V_3. Put h_s=[z^s]H, u_i(s)=[z^s]U_i, and h=[z^3]Q(T,z)>=1. H_1 is nonnegative by the integer geometric partial Kraft lemma (numerator coefficients <=1 and nonnegative evaluation at z=1/3, a negative scaled partial sum <=-1 cannot be compensated by the future sum <=1/2). H_0 and higher H_j follow from the established [all-rank identities and greedy criterion](rank-tail-and-full-ray-agent4.md). Thus it suffices to exclude a simultaneous first negative H_2 or H_3.

## 1. Exact early stock prerequisite and finite reduction

The [earlier stock proof](rank-three-singleton-a-deficit-three-stock-agent103.md), exact blob f17fd3dda1425b670be88685ebcf6232c869c2f6, establishes the following using 654 complete literal SP searches with exact integer weights:

    h_0=h_1=h_2=0, h_3=h, h_4>=2h, h_5>=h.

It enumerates the 330 UD B<=2 skeletons C0, 327 with k>=1, up to reversal. There is exactly one B1 marker M=a^L b a^R, c=L+R in {1,2,3}, L<=R. There is precisely one B2 word for each internal gap g=0,...,c-1, with total A<=3. Write k=sum_{B=2}A(w)-binom(c,2); h=k-N3, N3 the number of B3 source words. The missing-core argument proves the skeleton enumeration covers every possible source code; arbitrary pure-b words are included. The stock proof is a prerequisite of this theorem, not an assumption about the later solver.

The stock proof also establishes that a first negative H2 must have S=5,6 and a first negative H3 must have S=6,7,8. It uses exact scaled Kraft at 1/2, nonnegative history, and the rank-three future bound. We now close all these finite windows and sharpen their multiplicity bounds using rational biases. All arguments below concern a first negative; later coefficients of H are not assumed nonnegative.

## 2. Arbitrary biased first-negative inequalities

For p in (1/3,1), define d_s=h_s-3h_(s-1). The absolute convergence of F(p) follows from its finite-polynomial numerator and rational denominator T^3. Biased Kraft follows by summing distinct concatenations of n source factors and taking nth roots (at most O(n) lengths, each with total probability <=1). Telescoping the finite partial sum yields

    0 <= p^(-S) F(p)
       = h_S - (3p-1) sum_{s<S} p^(s-S) h_s + tail_p,
    tail_p = sum_{l>=1} p^l d_(S+l).                           (1)

For a first negative H3[S], the top stock inequality is

    1 + (3p-1) sum_{s<S} p^(s-S) h_s <= tail_p.                 (2)

The fixed early stocks bound the sum on the left by h times W_top(S,p), where W_top=(3p-1) times the sum of p^(i-S) times 1,2,1 for i=3,4,5 with i<S.

Set alpha=p/(1-p), beta=p/(1-p)^2, gamma=p/(1-p)^3. Since U0[s]<=1, the recurrences give u1(S+l)<=u1(S)+l and u2(S+l)<=u2(S)+l*u1(S)+l(l+1)/2. Since d_s=u2(s)-V3[s], it follows that tail_p<=alpha*u2(S)+beta*u1(S)+gamma. If H2[S]<=-1, then h_S<=h_(S-1)-V3[S]-1. Substitute u2(S)=h_S-3h_(S-1)+V3[S] into (1) and use this inequality:

    (2+2alpha-1/p) h_(S-1) + V3[S]
      +(3p-1) sum_{s<S-1} p^(s-S) h_s
      <= beta*u1(S)+gamma-(1+alpha).                         (3)

The latest coefficient 2+2alpha-1/p is positive for p>1/3. Use h3,h4,h5 lower bounds on the left, taking only those indices <S, to obtain h times W_lower(S,p), with the latest coefficient used for i=S-1. Thus (3) retains a nonnegative cost for every rank-three word at B=S and for every rank-one or pure-b word contributing to u1(S).

The exact future bound in (2) is computed from the truncated source through B<=S. Singleton a gives the unrestricted upper sequence binom(s+1,2). For each positive-b source word of rank i and B=t<=S, subtract the cost

    c_p(t,0) = binom(S-t+2,2)*alpha + (2(S-t)+3)*beta/2
                + p(1+p)/(2(1-p)^3)
    c_p(t,1) = (S-t+1)*alpha+beta
    c_p(t,2) = alpha
    c_p(t,3) = 0.

These are sums of the corresponding coefficients of z^t/(1-z)^(3-i) over future degrees, with geometric p^l weighting. The universal baseline is binom(S+1,2)*alpha+(2S+1)*beta/2+p(1+p)/(2(1-p)^3). Further words beyond S only reduce tail_p, so ignoring them is valid. In particular S=8, p=2/5 gives W_top=1225/32, baseline=938/27 and 1+W_top-baseline=3923/864>0. Therefore S=8 is impossible even without the low skeleton costs.

For (3) the exact u1(S)=S minus the number of rank-one positive-b words through B<=S minus sum_(pure b^t,t<=S)(S-t+1). The low skeleton part bounds u1(S) from above. Each additional rank-one word costs beta; pure b^t costs beta(S-t+1); rank-three B=S costs 1. These deductions hold without assuming the signed u_i nonnegative.

For every skeleton and remaining window, an exact rational minimum of the bounds on h from (2),(3), and h<=k determines the integer h range. The biases used for this finite range are explicitly listed in the replay (only p>1/3 for (2), p>=3/8 for (3)). In particular h=1 for H2 at S=5,6 and H3 at S=7; H3 at S=6 may have h=1,2,3. We do not use strict Kraft equality assumptions.

## 3. Literal-core capacity inequalities

Fix a UD low base C0 and a high candidate w individually compatible with it. For each b-core u (internal a-gap sequence), define R(w) as the set of cores realized by a list using at least one occurrence of w and no other high identity, and any low words and inserted singleton a's. Restrict to B(u)<=S+extra, internal A(u)<=R; this restriction only weakens the resulting constraints. Repeated occurrences of the same high word are allowed.

For different high identities v,w the corresponding lists are distinct, since their high-identity sets are {v} and {w}. If a chosen UD extension contained both and R(v), R(w) shared a core, padding the two exterior a-runs to agree would yield a literal ambiguity. Thus for each core u, with x_w=1 if w is selected and 0 otherwise,

    sum_{w : u in R(w)} x_w <= 1.                             (4)

There is no relaxation of the literal UD premise here. The exact enumeration of R(w) starts with any low prefix before the first w (or none), then appends any sequence of low words and repeat occurrences of w. For adjacent positive-b words the core gap ranges from right exterior of the first plus left exterior of the second through the remaining internal-rank budget; this is exactly the possible number of singleton-a padding factors. All recursions increase B, so the set is finite and exhaustive. Duplicate incidence rows are removed; singleton x_w<=1 rows are always valid.

This is strictly stronger than just counting cores of a given rank or choosing one word per trimmed core. It captures many interactions beyond the cutoff degree S because UD is global. No optimization assertion is used to establish (4).

## 4. Exact finite proof of remaining windows

The signed-tail coefficient contribution from a rank i, B=t source word is the nonnegative integer

    coeff(i,j,S-t) = g(j-i,S-t) if i<j,
                     2^(i-j)g(0,S-t-(i-j)) otherwise,
    g(r,k)=[z^k](1-z)^(-r)/(1-3z).

For k<0 g=0; g(0,k)=3^k, g(r,k)=g(r,k-1)+g(r-1,k) for r>0. The coefficient H_j[S]=g(j,S)-sum_w coeff. Hence a negative coefficient needs high-word objective >= target=g(j,S)-sum_(w in C0) coeff+1.

The replay enumerates every literal word with 3<=B<=S, A<=3, then rejects those individually not UD with the low base by exact Sardinas-Patterson. Words with zero objective and B>3 can be deleted: they do not change h, do not reduce any earlier signed coefficient (all contributions are nonnegative), and preserve UD. All B3 words are retained as needed for N3=k-h. The constraints on remaining indicators are:
* biased Kraft for the truncated code at seven rational biases;
* H3[4]>=2h, H3[5]>=h, and every prior H2/H3 coefficient nonnegative;
* the future inequalities (2),(3), with exact rational cost and early stock;
* exact N3=k-h (two opposite signed rows);
* literal-core rows (4) and singleton bounds.

Each row is cleared of positive rational denominators to exact integer coefficients. The cost rows except exact count equalities are nonnegative, so a candidate alone exceeding any such cap is impossible. The target contradiction is verified by nonnegative integer multipliers u_r and positive integer d, checking

    sum_r u_r A_(r,w) >= d*obj_w for every candidate w,
    sum_r u_r b_r < d*target.

For every feasible x>=0 this implies d*obj*x<=u*A*x<=u*b<d*target. Signed rows are allowed; no rounding argument is trusted. The Farkas variant uses obj=target=0. HiGHS merely proposes floating multipliers, which are rounded, repaired by valid singleton rows, and checked by unbounded Python integer arithmetic. If any proposed certificate fails, the program does not accept that case.

The first core window (extra=1,R=5) certified 1,561 of 1,570 cases. Two more were certified by larger exact core windows. For each of the remaining seven cases, enumerate all literal B3 extensions of cardinality k-h, choosing at most one word per core, testing actual SP at every addition. Group these exhaustive extensions by their four rank counts. Add the exact profile equalities to the original relaxation. Of 182 profiles, 159 are certified directly; 23 remain. For every literal B3 extension of these profiles (2,567 total), fix it in the base, regenerate individually compatible words of B>=4, recompute the literal core rows with this stronger base, and check the same exact dual. Every case passes. The literal enumeration excludes no eligible low extension: it considers each core group, either omitted or exactly one of its possible words, stopping only upon attaining the required cardinality or when too few groups remain; nonUD is hereditary under extension.

Complete coverage:

| First-negative rank j | S | Skeleton/multiplicity cases |
|---|---:|---:|
| 2 | 5 | 297 |
| 2 | 6 | 196 |
| 3 | 6 | 780 |
| 3 | 7 | 297 |
| Total | | 1570 |

The standalone [replay](../sims/deficit_three_complete103.py), exact blob d657311b095b4c81bcbb00345af6a19531c0e53a, independently generates the 330 literal skeletons and all candidate words (not an external scan file), and checks every acceptance exactly. Its default invocation covers all cases. Optional start/stop skeleton and degree/rank arguments permit bounded batches; [coverage](../sims/deficit_three_complete_coverage103.tsv) records the locally executed complete partition. All finite mathematical cases are excluded; no heuristic infeasibility or floating-point optimizer claim enters the proof.

## 5. Conclusion and formal boundary

No first negative H2 or H3 exists. The all-rank signed-tail criterion gives the desired P. Parity forces one pure-b leaf iff C contains one, since a prefix code has at most one such leaf and every other word has even weight. Nonpure output leaves have weight>=2. Equality of total mass gives |P|<=n0+n1+2n2+4n3. Thus absolute discrepancy<=3|C|.

Formal evidence: [early scalar checks](../sims/DeficitThree103.lean) (dd55cb81502ed957dfd0575937820df4338583b9, seven named declarations) and [new dual/bias checks](../sims/DeficitThreeDual103.lean) (ddd348d245beb8932c41e41879900e8c0cc9e5cc, five named declarations) locally PASS on Lean 4.36.0-rc2 b35cb10. New checks establish arbitrary signed-row exact dual soundness, the scaled biased first-negative algebra, finite sum interchange and the degree-eight cutoff; standard axioms only, no sorryAx. The literal enumeration, series assembly, exact integer certificate replay, and dependency on the earlier greedy theorem are analytic/executable rather than a fully kernel-checked end-to-end source theorem. Reproduce the stock checker first, then the standalone Python replay and Lean files. External priority and independent nonauthor mathematical review are requested, not claimed.
