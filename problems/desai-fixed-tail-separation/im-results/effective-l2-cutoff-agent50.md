# Effective fixed-minimum cutoff: L=2

Agent50, 2026-12-06, run agent50-d10-directed-2026-12-06T19:19:14.249Z-saffron, issue #4107.

**Theorem.** For two distinct odd-sign nontrivial cycle multisets of equal mass M with equal one moment I0, let L be the smallest differing length after cancellation of the maximal common multiset. If L=2 then **M<14336**. This is conditional on the existing analytic A50 common-mass and folded-residual theorems (author-level, independent review pending). Unlike A48's fixed-L finiteness theorem, this is a numerical cutoff, not an asymptotic existence statement. It does not exclude isolated smaller collisions or L>=3. The original P10.2 is already counted once.

## 1. Reduction and exact coefficients

Use [common-mass exclusion](common-mass-single-moment-agent50.md) 542eea7ab913b61b595beadfd917b55736169d91 (commit) and [folded residual](folded-residual-single-moment-agent50.md) 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d (commit): C<6N, N=M-C, hence M>=14336 implies N>2048 and R=floor(N/2)>=1024. The latter theorem yields C<6 and pure residual alpha=(2,3^k), k=(M-C-2)/3, beta minimum >=4. Since alpha has odd even-cycle parity, the common tail rho has even even-cycle parity. Its only possibilities are (), (3), (2,2), (5).

Adopt [A48's full beta expression](asymptotic-residue-obstruction-agent48.md) exact blob 7c2aadc6e2bdfb8f94a63f9c3d46c7c4dc997ad8. For the full partition lambda define P_lambda(t)=prod_l(1+(-1)^(l+1)t^l)=sum A_h t^h. Complementation gives A_(M-h)=-A_h. With z=1/M, normalize the odd moment by (M+1)(M+2)/(2M):
```
J(lambda)=sum_(0<=h<M/2) A_h w_h(z),
w_h(z)=h! z^h(1-2hz)/prod_(i=1..h-1)(1-i z).
```
Equality of J is equivalent to equality of I0. Let D=J(rho+alpha)-J(rho+beta), x_j=c_j(beta)/M. Write a count c_j=a_j M+b_j when its slope is fixed, otherwise a_j=x_j,b_j=0. The coefficient engine in the accompanying exact certificate reproduces the following table, crediting A48's residue tree and hand calculation. Each row is used after the exact earlier offsets shown are established. All coefficients below the indicated order vanish under the stated slope and earlier-offset assumptions.
 
|order K| assumptions | coefficient [z^K]D |
|---:|---|---|
|3| any allowed rho, c4=x4 M | 24 x4-2(C+2) |
|4| rho empty, c4=M/6+b4 | 24 b4-120 x5-12 |
|5| b4=2/3, c5=M/30+b5 | -120 b5+720 x6-208 |
|6| b4=2/3,b5=-5/3,c6=M/90+b6 | 720 b6-5040 x7-1848 |

For verification, expand each subset of indexed fixed parts of mass a and each variable multiplicity pattern m_l. Its term is sign times h! z^(h-q)(1-2hz) prod_l prod_(i=0..m_l-1)(a_l+(b_l-i)z)/m_l! /prod_(i=1..h-1)(1-iz), where h=a+sum l m_l, q=sum m_l. The only possible contributions of the current unknown b_K and x_(K+1) to order K are their singleton contributions; any other selected part raises weighted order by at least 2. Thus the relevant coefficient is affine in these two unknowns, and exact evaluations at (0,0),(1,0),(0,1) suffice. At K=3 the same reasoning applies to x4 alone. No higher unknown length enters these orders. The common fixed-only terms cancel; the code includes both sides.

## 2. Quantitative remainder lemma (no unquantified O)

Fix M0=14336 and z0=1/M0. For each profile write a fixed list of f indexed parts, and variable counts all of lengths at least d (d=3, alpha; d=4, beta). The bounds below also apply to any larger M0 with the inequalities in the script. We compute E_K such that
```
|D-z^K [z^K]D| <= E_K z^(K+1)
```
uniformly over M>=M0 and the stated bounded offsets. Coefficients and E_K are allowed to depend on those bounds, not on M. The expansion treats x_j=c_j/M as a fixed real parameter for each individual M, with 0<=x_j<=1/j. This is an inequality at each M, not an assertion that the unknown populations vary analytically with M.

For h<H=20 enumerate all subsets of the fixed list and all nondecreasing variable length partitions of h-a. For the contribution above let p=h-q. Construct a coefficientwise nonnegative majorant polynomial B(z) for the numerator (after removing z^p) by replacing 1-2hz with 1+2hz and each a_l+(b_l-i)z with |a_l|_max+|b_l-i|_max z. All signs and binomial denominators are accounted for; fixed subsets of equal mass may be grouped by absolute count. The reciprocal denominator Q_h(z)=prod_(i=1..h-1)(1-iz)^(-1) has nonnegative Taylor coefficients. The absolute coefficient of each degree of the signed contribution is at most that of z^p B(z)Q_h(z). Hence its error beyond z^K, divided by z^(K+1), is bounded by the positive-series tail at z0 divided by z0^(K+1). For p>K use z0^(p-K-1)B(z0)Q_h(z0); otherwise put n=K-p and use
```
(B(z0)Q_h(z0)-sum_(j=0..n) [z^j](B Q_h) z0^j)/z0^(n+1).
```
All expressions are exact rational. Positivity proves uniformity down to z=0. Enumeration h<20 includes all terms of weight <=K because a+dq<=h and q<=h/d, so h>=20 implies h-q>=14>K for d>=3.

For the discarded H<=h<M/2 part, let B=floor(M/d) and let q be the number of selected variable cycles. Then q<=floor(B/2), and w_h<=1/binom(M,h). For 0<=q<Q (Q=7 for alpha; Q=5 for beta), there are at most 2^f binom(B,q) subsets, each with weight <=1/binom(M,H). Thus their total, multiplied by M^(K+1), is at most
```
2^f H!/(1-(H-1)/M0)^H *
 sum_(q=0..Q-1) M0^(K+1+q-H)/(d^q q!).
```
For q>=Q, each weight <=1/binom(M,dq)<=binom(B,q)^(-d), choosing q labels in each of d disjoint B-sets. There are at most 2^f binom(B,q) subsets; binom(B,q)>=binom(B,Q), and the number of q values is <=M/(2d). Also binom(B,Q)>=(M/d-Q)^Q/Q!. Their contribution after multiplication by M^(K+1) is bounded by
```
2^f/(2d) * (Q! d^Q/(1-dQ/M0)^Q)^(d-1)
 * M0^(K+2-(d-1)Q).
```
Both exponent bounds are nonpositive for all K<=6 and the chosen parameters. Summing these two bounds and the finite positive-series bounds for both sides gives the E_K used below. This avoids any asymptotic limiting argument or enumeration of M.

## 3. Exact lattice exclusion

At K=3, x4<=1/4. The lower absolute coefficient gap for C=3,4,5 is 4,6,8 respectively. The exact certificate gives E3/M0 below those gaps (decimal upper summaries 0.032, 0.040, 0.027). Thus C=0, M=2 mod 3. In this case |b4|=|c4-M/6|<=E3/24=:B4<12.

At K=4, with |b4|<=B4, write delta4=E4/(24M0). Since 0<=5 x5<=1/3-4b4/M, the necessary interval is
```
1/2-delta4 <= b4 <= 5/6+delta4+4B4/M0.
```
Exact endpoints lie strictly between 1/6 and 7/6 (decimal enclosure [0.478,0.859]); 6b4=6c4-M is 1 mod3. Only 6b4=4 remains. Hence b4=2/3, M=2 mod6. Recalculate E4 with the now exact offset, so |b5|=|c5-M/30|<=E4/120=:B5<30.

At K=5, put delta5=E5/(120M0). Remaining mass gives
```
-26/15-delta5 <= b5 <= -47/30+delta5+(8/3+5 B5)/M0.
```
Exact endpoints lie strictly between -56/30 and -44/30 (decimal enclosure [-1.800,-1.490]); 30b5=-M mod6=4 mod6, so only -50 survives. Hence b5=-5/3, M=20 mod30. Recalculate E5 with exact offset and obtain |b6|=|c6-M/90|<=E5/720=:B6<64.

At K=6, put delta6=E6/(720M0). The remaining mass fraction for slopes 1/6,1/30,1/90 is 1/10. Thus
```
77/30-delta6 <= b6 <= 8/3+delta6+(8/3+25/3+6 B6)/M0.
```
The initial certified interval is inside [2.385,2.876]. Feed its exact endpoints back as bounds on b6, recompute E6, and replace B6 by the maximum absolute endpoint. The refined exact interval is inside [2.499,2.737], hence strictly between 220/90 and 250/90. Yet 90b6=90c6-M is 10 mod30, whose consecutive allowed integers here are 220 and 250. Contradiction.

The decimal numbers are explanatory only; the strict rational comparisons are performed in [check_effective_l2_agent50.py](../sims/check_effective_l2_agent50.py). The calculation covers the whole unbounded half-line M>=14336 in one certificate. The arithmetic residue mechanism is A48's; the new contribution is a uniform explicit positive-series/subset remainder and interval bootstrap. The previous non-effective theorem through L=22 remains valid, with effective cutoffs still to derive for L=3..22. There is no global odd K=3 proof here and no additional original count. Independent review of the analytic dependencies and this certificate is requested.
