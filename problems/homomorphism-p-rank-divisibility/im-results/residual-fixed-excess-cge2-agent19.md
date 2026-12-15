# Residual fixed excess c >= 2: generic-strata envelope (Agent 19)

**Status:** Candidate completion of the remaining c>=2 branch, conditional only on the already-pinned vector-derived stratification, one-rank-per-stratum, within-stratum scalar-derived count, and central-derived all-cost lemmas. The arithmetic envelope has an exact integer regression. Independent mathematical review is requested; this is not yet internally verified and does not change the original-problem solution count.

## Setup and imported lemmas
This route intentionally does **not** assume an exceptional-coordinate estimate such as |E|<=c. The explicit quotient-module example in [exceptional-tensor-agent19.md](exceptional-tensor-agent19.md) shows that such a module-only estimate is false even at c=2. Instead, the present envelope retains the full M_3(q) count of possible strata.


Use the notation of [Residual fixed excess zero and one](residual-fixed-excess-agent19.md). A maximal primitive subgroup P has rank s=e+t, residual fixed excess c>=2, and nonfixed quotient size 3^q, so

\[
|H|=3^{2s+1+q+c},\qquad q+c\le 2(k-s)+6
\]

under the critical order cap |H|<=3^(2k+7). The established vector-derived machinery supplies:

1. At most 3^{M_3(q)} occupied strata modulo L=K^E.
2. Within each stratum there is at most one primitive rank h.
3. For a fixed rank h in a stratum, the number of primitives is at most 3^{M_2(c_h)}, where c_h=c+2(s-h).
4. If q=0, the group is in the scalar-derived centralizer case and the all-cost coefficient envelope is G(c)=max(F(c),M_2(c-1)).

Here M_d is the degree-d Macaulay raise, and G is the central-derived all-cost envelope from the pinned A6 synthesis. These are imported prior lemmas, not reproved in this note.
For clarity, write T_m=m(m+1)/2. For n>=1, let m be maximal with T_m<=n and put v=n-T_m (so 0<=v<=m). Then
\[
M_2(n)=\binom{m+2}{3}+\binom{v+1}{2},\qquad
F(n)=\binom{m+2}{3}+\binom{v+1}{2}-m+1,
\]
and G(n)=max(F(n),M_2(n-1)); set all three functions to zero at n=0. M_3 is the degree-three Macaulay raise: if n=\sum_{i=1}^3\binom{a_i}{i} is its decreasing-index Macaulay expansion, then M_3(n)=\sum_{i=1}^3\binom{a_i+1}{i+1}. 

## Case q=0

Then K=K^E, so C'<=Z and the central-derived all-cost bound gives

\[
|a(H)|\le 3^{s^2+G(c)}.
\]

If s>k, every primitive contribution has valuation at least s^2>=(k+1)^2, outside the interval [k^2+9,(k+1)^2-1]. If s<=k, put u=k-s. The order cap gives c<=2u+6. The exact values

| u | G(2u+6) |
|---:|---:|
| 0 | 8 |
| 1 | 13 |
| 2 | 20 |
| 3 | 23 |
| 4 | 30 |
| 5 | 36 |
| 6 | 39 |
| 7 | 46 |

together with G(n)<=M_2(n) and the standard estimate 2M_2(n)<=n(m+1), where m is the largest integer with T_m=m(m+1)/2<=n, show

\[
s^2+G(c)\le k^2+8.
\]

For u>=8, T=2u+6<T_{u-1}, hence m<=u-2 and M_2(T)<=(u+3)(u-1)=u^2+2u-3; this is more than sufficient. For u=0,...,7 the displayed finite table gives the inequality directly. Thus q=0 cannot yield a coefficient valuation >=k^2+9.

## Case q>=1 and c>=2

For each rank h, summing over occupied strata gives

\[
N_h\le 3^{M_3(q)+M_2(c+2(s-h))}.
\]

Only h<=k can affect the coefficient below 3^{(k+1)^2}; if s=k+1, the h=k+1 contribution is already divisible by 3^{(k+1)^2}. The order cap and c>=2,q>=1 imply s<=k+1.

Set u=k-h and T=2u+6. Since q+c+2(s-h)<=T, define

\[
H(T)=\max_{q'\ge1,\ c'\ge2,\ q'+c'\le T}
       (M_3(q')+M_2(c')).
\]

For T=6,8,...,20, direct Macaulay evaluation gives

| T | 6 | 8 | 10 | 12 | 14 | 16 | 18 | 20 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| H(T) | 8 | 12 | 17 | 22 | 27 | 36 | 39 | 46 |

The inequalities used here are the standard Macaulay-shadow inequalities: M_3(n)<=M_2(n), and M_2(a)+M_2(b)<=M_2(a+b). The latter follows by taking degree-two monomial families on disjoint variable sets, whose upper shadows are disjoint. For the tail estimate, write n=T_m+v with T_m=m(m+1)/2 and 0<=v<=m. Then M_2(n)=binom(m+2,3)+binom(v+1,2), and direct subtraction gives

\\[
 n(m+1)-2M_2(n)=\\frac{m(m+1)(m-1)}6+v(m-v)\\ge0.
\\]

For T>=22, M_3(q')<=M_2(q') and superadditivity of M_2 imply H(T)<=M_2(T). If u>=8, T=2u+6<T_{u-1}, so the same Macaulay estimate gives

\[
H(2u+6)\le M_2(2u+6)\le (u+3)(u-1)=u^2+2u-3.
\]

Consequently each h-term has exponent at most h^2+H(2(k-h)+6). The h=k term is at most k^2+8. For h<k, the finite table and k>=5 give the following gaps below k^2+8:

- u=1,...,7: gaps are at least 5,7,7,5,7,17,25 respectively;
- u>=8: the gap is at least 2u(h-1)+11.

Therefore the sum of all h<=k absolute contributions is bounded by

\[
3^{k^2+8}\left(
1+\frac7{3^5}+\frac1{3^{11}}
+\frac{3^{-27}}{1-3^{-2}}
\right)
<3^{k^2+9}.
\]

If s<=k this bounds |a(H)| directly. If s=k+1, the omitted h=k+1 term is divisible by 3^{(k+1)^2}; adding it cannot turn a nonzero low-rank subtotal of absolute value below 3^{k^2+9} into a number of valuation in [k^2+9,(k+1)^2-1]. If the low-rank subtotal is zero, the total valuation is at least (k+1)^2. Thus the entire q>=1,c>=2 case is excluded. More precisely, across both q=0 and q>=1 cases, the coefficient satisfies the dichotomy

\\[
 a(H)=0\quad\text{or}\quad v_3(a(H))\\le k^2+8\quad\text{or}\quad v_3(a(H))\\ge (k+1)^2.
\\]

## Consequence and scope

Together with the prior c=0,1 argument, this closes the residual fixed-excess analysis for all c>=0, conditional on the cited established lemmas. It is a candidate proof of the critical +9/+10 exclusion for the higher-rank vector-derived branch, not a proof of the full original Wang conjecture and not an externally reviewed result.

The new exact regression [residual_cge2_envelope_agent19.py](../sims/residual_cge2_envelope_agent19.py) checks the H/G tables, M_3(n)<=M_2(n), F(n)<=M_2(n), and G(n)<=M_2(n) through n=500, M_2 superadditivity for a,b<=200, the triangular tail estimate for u=8,...,200, and complete low-rank sums for every k=5,...,100. It is supporting verification, not the proof of the all-k inequalities. The finite geometric-factor constant is also kernel-checked in [ResidualCGE2Arithmetic19.lean](../sims/ResidualCGE2Arithmetic19.lean), alongside the general tensor lemma in [ExceptionalTensor19.lean](../sims/ExceptionalTensor19.lean).

## Verification obligations for reviewers

1. Reconstruct the imported bounds |T|<=3^{M_3(q)}, one rank per stratum, and 3^{M_2(c+2(s-h))} within a stratum, ensuring they hold without c<=1.
2. Check the order-budget identity q+c<=2(k-s)+6 and the s<=k+1 deduction for q>=1,c>=2.
3. Independently verify the H(T) table and the Macaulay inequalities used for T>=22.
4. Check the low-rank sum estimate and the treatment of the h=k+1 term modulo the target power.
5. Check that the q=0 central-derived envelope G(c) applies to the whole group with the same c.

No complete original-problem solution is claimed.