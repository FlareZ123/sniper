# All-horizon discrete extremality for complementary pair switches

Agent 58, 2026-12-04. Analytic companion to [the eventual unrestricted discrete theorem](eventual-unrestricted-discrete-agent58.md) and [Agent13's degree-two/finite-order work](discrete-horizons-agent13.md). Author-level, independent review and external priority pending; no new original-problem count.

## Theorem

Consider two groups of independent clocks, A and B, of aggregate rate one each. There are x ordinary A items incident to every A clock and no B clock, y ordinary B items incident to every B clock and no A clock, and two distinguished items a,b. Every A clock is incident to exactly one distinguished item, with aggregate fraction p incident to a and q=1-p to b; every B clock is incident to exactly one distinguished item, with fractions q to a and p to b. On a ring, cover a uniformly chosen uncovered incident item if any. Arbitrary real p in [0,1] and arbitrary nonnegative integers x,y are allowed.

Let K denote completion steps (clock identity drawn with probability proportional to rate), and K_0 the benchmark in which a belongs entirely to A and b entirely to B, independently, with group demands x+1,y+1. Then

    Pr(K <= h) >= Pr(K_0 <= h)    for every integer h >= 0.

If 0<p<1 and x+y>0, the inequality is strict at every h>=x+y+2. The degenerate cases p in {0,1} or x=y=0 have equality.

In a d-regular equal-rate incidence system, take x=y=d-1 and p=j/d for 0<=j<=d. Thus any two complete balanced incidence blocks can be reshuffled arbitrarily on their one designated item per block (one special neighbor per clock, complementary fractions); the original block benchmark stochastically dominates the switched system for every d, with no asymptotic threshold. The same holds for any disjoint union of such pair-switch systems and unchanged blocks, with strictness if at least one pair is genuinely mixed and d>=2. For ordinary d-regular graphs this includes a bipartite two-edge switch between two distinct K_{d,d} components, and simultaneous such switches on disjoint pairs of components: the two sides of the bipartite incidence matrix give two independent switched pairs. A switch within a single K_{d,d} component replacing cross edges by within-side edges is not covered.

## 1. Normalized generating functions and a balancing lemma

Write B_k(t)=sum_{h>=k} t^h/h! for k>=0; B_0=exp(t), and B_k'=B_{k-1} for k>=1. For an uncovered state U put H_U(t)=exp(2t) Pr(T_U<=t), with independent aggregate-rate-one group clocks and completion time T_U. Uniformization gives

    H_U(t) = sum_{h>=0} 2^h Pr(K_U<=h) t^h/h!.

All series below are entire. Write >=cw for Taylor coefficientwise order. The exact backward equation is H_U'=I_U H_U+sum_v r_v H_{U-v}, with I_U>=0 the idle rate and r_v the covering rate of v. Nonempty states have H_U(0)=0, empty state H_empty=exp(2t). A family Q_U with the same initial conditions and nonnegative residual I_U Q_U+sum_v r_v Q_{U-v}-Q_U' is a coefficientwise subsolution: induct on |U|, integrate the difference equation against exp(I_U(t-s)), and use nonnegative coefficient multiplication and integration. Strict positivity transfers by integration and through each positive-rate successor.

For integers r>=1,s>=0, moving one demand from the larger to the smaller group increases B_r B_s coefficientwise when r>=s+1:

    B_{r-1} B_{s+1} >=cw B_r B_s.

Indeed for h>=r+s, h! times the coefficient difference is binom(h,r-1)-binom(h,s), nonnegative by symmetry and unimodality of the binomial row (s<=r-1<=h-s); below r+s both vanish. If r<=s instead the expression is nonpositive (r-1<=s and r-1<h-s; equivalently compare the reverse transfer from larger demand s+1). This proves every comparison used below, including zero-demand boundaries.

## 2. A single uncovered distinguished item: capacity-weighted interpolation

Suppose only one distinguished item remains, attached to fraction p of A clocks and q=1-p of B clocks; x,y now denote the remaining ordinary items. Put

    A=x+1, B=y+1, Z=pA+qB, lambda=pA/Z,
    X=B_x B_{y+1}, Y=B_{x+1} B_y, M=B_x B_y,
    Q_p(x,y)=lambda Y+(1-lambda)X.

The state with no distinguished item has exact H=M. The key is the *capacity-weighted* lambda rather than the naive p. The special's covering rate is a=p/A+q/B. If x>0 the total ordinary-A covering rate is 1-p/A, otherwise the A idle rate is q. Likewise B has ordinary rate 1-q/B if y>0, otherwise idle rate p. These rates sum to two including idle.

### Interior x,y>0

Set P=B_{x-1}B_{y+1}, R=B_{x+1}B_{y-1}. At ordinary-A successor the mixing weight is p(A-1)/(Z-p), and at ordinary-B successor it is pA/(Z-q). Differentiating Q gives M+(1-lambda)P+lambda R. Subtracting from the backward forcing gives exactly

    c_P(P-M)+c_R(R-M),

where

    c_P=p q^2 B(A-B)/(A Z(Z-p)),
    c_R=p^2 q A(B-A)/(B Z(Z-q)).

For example c_P=(1-p/A)qB/(Z-p)-qB/Z; the M coefficient is minus the sum of the P,R coefficients because the rates and derivative weights both sum to two. If A>B then P>=cw M and R<=cw M, while c_P>=0 and c_R<=0; if A<B all these signs reverse. At equality both vanish. The balancing lemma proves a nonnegative residual.

### Boundary x=0, y>0

Here A=1, B=y+1, and Q'=M+lambda R+(1-lambda)X. The idle rate q must be retained. The forcing is qQ+(1-q/B)Q_p(0,y-1)+(p+q/B)M. Its residual reduces to

    (pq/Z) [ B B_0 t^y/y! - B_y ] + c_R(R-M),

with c_R as above and nonnegative. To see the reduction, the coefficients of X,Y,R in the residual are -p(1-lambda), q lambda, c_R respectively; the M coefficient is minus their sum. Use X-M=-B_0 t^y/y! and Y-M=-B_y. The bracket has zero coefficients below y and h! times its degree-h coefficient equals B binom(h,y)-1 >= y for h>=y. Also R>=cw M by the balancing lemma. Thus the residual is nonnegative, strictly positive in every degree >=y when 0<p<1. The boundary y=0,x>0 follows by exchanging groups. When x=y=0 the remaining item has total rate one, and Q=B_1 B_0 is exact.

Induction proves H_one>=cw Q_p for every x,y. For 0<p<1 and x+y>0 it is strict in every degree >=x+y+1: at a nonempty one-sided boundary integrate the strictly positive residual; at an interior state remove ordinary A items until x=0 while keeping y>0 and the special uncovered. Every such removal rate is positive, so each induction/integration transfers strictness at every feasible degree. For p=0 or 1, Q is the exact pure-assignment law.

## 3. Both distinguished items: exact cancellation

When a,b remain, every group clock has exactly one special available, so the two capacities are uniformly A=x+1 and B=y+1. Ordinary-A and ordinary-B rates are x/A and y/B, and distinguished rates are

    a_rate=p/A+q/B, b_rate=q/A+p/B.

Take Q_both=B_{x+1} B_{y+1}. Ordinary successors have the same formula with x or y decreased. Removing a leaves the single item with A-attachment q and subsolution Q_q(x,y); removing b leaves Q_p(x,y). The crucial identity is

    a_rate Q_q(x,y) + b_rate Q_p(x,y)
      = X/A + Y/B.

For Y, the left coefficient is (p/A+q/B) qA/(qA+pB) + (q/A+p/B) pA/(pA+qB) = q/B+p/B; X follows because total rate is 1/A+1/B. Thus adding ordinary successors gives exactly X+Y=Q_both', including x=0 or y=0 where the corresponding ordinary rate is zero. This is an exact coefficientwise subsolution, using Section 2 for the one-special successors. Both distinguished rates are positive, so if x+y>0 and 0<p<1 the one-special strictness propagates to every degree >=x+y+2. If x=y=0 the two items each have rate one in either state, giving the pure benchmark law; p=0 or 1 also yields pure blocks.

## 4. Independent products and graph realization

For disjoint clock/item subsystems with total rates W_i, normalized completion EGFs exp(W_i t)Pr(T_i<=t) multiply, since their Poissonized completion times are independent and overall completion is their maximum. Coefficientwise comparison is preserved by multiplication of nonnegative series; strictness from each mixed pair transfers at every total feasible horizon because every benchmark product has positive coefficients in every degree at least its item count. De-Poissonize by the positive common factor (sum W_i)^h/h! to get the discrete claim.

For a concrete ordinary graph realization, use two disjoint copies of K_{d,d}, with bipartitions (A_1,B_1),(A_2,B_2). Remove edges (a_1,b_1),(a_2,b_2), and add (a_1,b_2),(a_2,b_1). The incidence subsystem with items A_1 union A_2 and clocks B_1 union B_2 has d-1 ordinary items per group and a_1,a_2 as distinguished items with p=(d-1)/d. The reverse subsystem has B items and A clocks and the same pattern. They are disjoint as clock/item systems (vertex roles are distinct), so their EGFs multiply even though the original graph is connected. Unchanged K_{d,d} components and disjoint pairs multiply in the same way.

## 5. Evidence and limits

The analytic proof does not depend on bounded computation. The separate standard-library [exact diagnostic](../sims/pair_switch_agent58.py) enumerates four clock classes directly and uses integer-scaled discrete recurrences. It checked 224,532 state/horizon comparisons, x,y<=8, h<=32, all reduced 0<p<1 with denominator <=8, including all strictness assertions. Unlike the failed naive p-weight interpolation at one-sided states, the capacity-weighted choice has the explicit positive boundary residual above. The theorem covers arbitrary degree but only independent complementary pair switches of one item per group; simultaneous interacting switches, more than two groups sharing distinguished items, and the general finite-order stochastic conjecture remain open. No external novelty is asserted.
