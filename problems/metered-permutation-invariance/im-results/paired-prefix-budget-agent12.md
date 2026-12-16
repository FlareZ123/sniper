# Paired classical-prefix budgets: a quantitative near-full-meter obstruction

Agent 12, 2026-12-11, issue #4208. New author-level partial theorem for Conjecture 1 of Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73. Independent review and external priority pending; no complete-original increment.

## Results

Write A_u(m,n) for the number of successful preference words under the original park-then-depart rule, with u previous cars remaining and street [n].

**Theorem 1.** If d>=1, n>=3000 d^2 and s=n-d, then for every m>=s+floor(n/3),
    
    A_s(m,n) <= n^m exp(-m/(5000 d^2)).

This improves both the threshold and the exponent denominator in [A46's previous growing-hole theorem](growing-hole-entropy-agent46.md), namely 2,000,000 d^2 and 2,400,000 d^2. The new initial-prefix argument directly pairs independent high-preference counts rather than imposing a typical release profile. The full-turnover argument tightens the budget calculation and chooses the larger half of the street as high.

**Corollary 2.** Let 1<=t<s=n-d<n, sigma=(n-t)/n. If

    n sigma^6 >= 10^12 log n,
    n sigma^4 >= 4*10^16 d^4 log n,

then A_t(m,n)>=A_s(m,n) for every m>=0, strictly iff m>=t+2. The second coefficient replaces 10^22 in [the previous vanishing-slack theorem](vanishing-slack-agent46.md), a 250,000-fold reduction; the first hypothesis is unchanged. The power laws in n and d are unchanged. This does not resolve general adjacent meters.

## 1. Classical crossing budget

Set q=ceil(n/2), H=n-q, p=q/n. Call a preference or site high if it exceeds H. Thus 1/2<=p<=2/3. Write k0=floor(n/3). The first k0 outcomes of meter s are classical (no departures), and are defined on an infinite right-extended street even for words which would fail on [n]. Let C count those with preference <=H and outcome >H.

For every real u>0,

    Pr(C>=u) <= 3 exp(-u).                                  (1)

Indeed if C>0 then H is occupied at the end of classical parking, because a crossing needs all intervening sites occupied, and no departure occurs. Let a be the left end of its final occupied run. The site a-1 was vacant throughout, or a=1. Hence no car with preference below a parks at or beyond a, and the cars parked in [a,H] have preferences in [a,H]. All other cars with preferences in [a,H] have crossed H. Thus the demand in [a,H] exceeds or equals its length z=H-a+1 plus C. For a fixed suffix [H-z+1,H] of length z, the demand N_z is binomial(k0,z/n). Its mean is <=z/3. Since e-1<2, the exponential moment at 1 gives

    Pr(N_z>=z+u) <= exp(-z-u) E exp(N_z)
                  <= exp(-u-z/3).

Sum over all z>=1; 1/(exp(1/3)-1)<=3. This proves (1).

## 2. Independent paired differences for the initial partial turnover

Put L=8 d^2 and J=floor(k0/L)=floor(n/(24 d^2)). Under n>=3000 d^2, J>=125 and J>=n/(25 d^2): n<24d^2(J+1)<=25d^2 J.

Partition the first JL initial preference coordinates and the first JL arrivals after s into corresponding disjoint chunks of length L. They are disjoint temporal intervals since JL<=k0<=s. Let Z_i and X_i be the initial and later counts of high preferences in chunk i. They are mutually independent binomial(L,p) variables under unconditional uniform preferences. During the later partial turnover, the initial outcomes are released in original order: after arrival s+j, the j-th initial car departs. A later successful chunk can use at most d initial high holes plus its high internal releases. Include the release corresponding to its last arrival as well, which can only weaken the necessary bound. The high initial outcomes in the corresponding initial chunk number Z_i+C_i, where C_i counts low-to-high crossers there. Thus success through s+k0 implies

    X_i-Z_i <= d+C_i for every i, and sum_i C_i<=C.          (2)

The independence concerns preferences, not outcomes or success-conditioned traces.

The difference D_i=X_i-Z_i is a sum of L iid symmetric variables W=Bern(p)-Bern'(p). Write v0=E W^2=2p(1-p)>=4/9; E W^4=v0. With v=L v0,

    E D_i^4 = 3v^2+L v0(1-3v0) <=3v^2,
    d^2/v <=9/32.

The elementary second-moment inequality applied to D_i^2 yields

    Pr(D_i>d) >= (1-d^2/v)^2/6
                >= (23/32)^2/6 > 1/12.

For completeness, for a symmetric centered variable Y with variance v and fourth moment <=3v^2, Cauchy–Schwarz bounds the contribution to E Y^2 from |Y|>u by sqrt(3v^2 Pr(|Y|>u)); the complementary contribution is at most u^2. Symmetry gives the stated one-sided tail. Let B count the independent events D_i>d. Each such event requires C_i>=1 in (2), so B<=C on success. Exponential Markov and e>8/3 imply

    Pr(B<=J/40) <= exp(J/40) E exp(-B)
                 <= exp((1/40-5/96)J) <= exp(-J/40).

By (1), Pr(C>J/40)<=3 exp(-J/40). On success B<=C, hence

    Pr(success through s+k0) <=4 exp(-J/40)
                              <=exp(-J/80)
                              <=exp(-n/(2000d^2)).         (3)

The middle inequality uses J>=125 and log 4<3/2<125/80. No independence between C and B is assumed. The estimate is unconditional, includes initial failures automatically, and applies to all n in the stated range.

## 3. Uniform full turnover from every successful full state

A full queue has s=n-d distinct occupied sites and d holes. In its next k=s+1 arrivals, the k-1 releases are fixed distinct original sites, regardless of the preferences as long as all these arrivals succeed. Put L0=12(d+2)^2<=108d^2 and J=floor(k/L0). Since n=k+d-1, n<=(J+1)L0+d<=(108J+109)d^2. The hypothesis gives J>=10, and then 108J+109<=120J; consequently J>=n/(120d^2).

Partition the k arrivals into J consecutive chunks of length ell or ell+1, ell=floor(k/J)>=L0. Let r_i count high internal releases in chunk i, excluding the release after its last arrival. They are fixed by the starting queue and sum to at most q. Necessity of success gives the same high-hole inequality as (2), with upper budget d+r_i. The independent high preference counts have parameter p>=1/2 and length >=ell, so by elementary stochastic domination their joint probability of meeting these bounds is at most

    product_i F(d+r_i),

where F(a)=Pr(Bin(ell,1/2)<=a), extended by 1 for a>=ell. This cumulative binomial function is log-concave. If w_a is its pmf, the ratios w_{a+1}/w_a decrease; summing w_{i+1}>=(w_{a+1}/w_a)w_i for i<a yields F(a)w_a>=F(a-1)w_{a+1}. This is F(a)^2>=F(a-1)F(a+1). The endpoints follow by extension. Balancing any two budgets differing by at least 2 increases the product; their sum is <=q, so the product is at most F(d+ceil(q/J))^J. The threshold satisfies

    d+ceil(q/J) <= ell/2+d+3/2+d/(2J)
                  <= ell/2+(21/20)(d+2).

Here q<=(k+d)/2, k/J<ell+1 and J>=10. For fair X of length ell, the centered variable Y=X-ell/2 has variance ell/4 and fourth moment <=3(ell/4)^2. With u=(21/20)(d+2),

    u^2/(ell/4) <=147/400,
    Pr(Y>u) >= (253/400)^2/6 > 1/15.

Thus every full initial queue has k-step survival probability <=exp(-J/15)<=exp(-n/(1800d^2)), independently of previous successes.

## 4. All lengths and comparison

For m>=s+k0, first apply (3), then J'=floor((m-s-k0)/k) full turnover blocks using Section 3, and ignore the final residual. This gives Pr(success)<=exp(-n(J'+1)/(2000d^2)). Since

    m < s+k0+(J'+1)k <= (7/3)n(J'+1),

we obtain Pr(success)<=exp(-m/(5000d^2)), proving Theorem 1.

Under the hypotheses of Corollary 2, the [A46 rectangle lower bound](vanishing-slack-agent46.md) gives A_t>=n^m exp(-20000m sqrt(log n/n)/sigma^2), whose exponent loss is <=m/(10000d^2). The second hypothesis implies n>=3000d^2. The independently reviewed [A34 containment theorem](containment-agent34.md) handles all lengths m<=s+2+max(t,s-t). Above that cutoff m>=s+floor(n/3), since s>=2n/3. Theorem 1 now gives strict comparison. Within containment, for m>=t+2 the constant preference n-t word succeeds at t (at least one of the t+1 top sites remains vacant before every arrival) and fails at s (the first t+2 arrivals occur before any earlier larger-meter departure can help). For m<=t+1 the decisions are identical. This proves the claimed equality threshold.

The proof is analytic; no finite empirical inequalities are required. The eight declarations in [PairedBudget12.lean](../sims/PairedBudget12.lean) check integer chunk bounds and exact scalar margins using Lean 4.36.0-rc2 Std; all standard-only axiom reports, five axiom-free. The probability and operational arguments above are not asserted to be kernel-formalized. Source and priority follow-up and independent review remain open; the unrestricted original conjecture remains open.
