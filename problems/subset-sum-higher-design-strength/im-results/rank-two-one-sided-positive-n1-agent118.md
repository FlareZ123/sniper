# One-sided positive-endpoint exclusion for the first positive quotient

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level, conditional on inherited centered scalar reductions and A17 bounds. No original-problem count change.

## Theorem

Use the deletion-divisible orientation v=D²j, normalized positive k, e=eta, r=3Q-k, Q=Q1 Q2, F=r²+nQ as in [A118 directional excess](rank-two-directional-excess-agent118.md). There is **no** rank-two survivor with
```
Q>r², r>=100000, k>0, n=1, Q1=Q (Q2=1).
```
This excludes the complementary one-sided allocation in the first positive-quotient lane (the other one-sided allocation was already excluded for r>=2200). In particular no prime-power Q in this positive-endpoint lane can survive for n=1 and r>=100000. The proof covers all r and j above the indicated lower bounds, without an upper cutoff.

## 1. Exact signed quotient and real error

At primes of Q1, the symmetric A83 allocation gives Q1 | S-Dk. Indeed if f=tau-2alpha>0, then alpha'>=f and the exponent of w' is h0+f; L'=lambda w'/Q1 contains the full h0 valuation and S-Dk=L' r_aux/J. For k>0, this gives Dr=-e mod Q1. Reduce 2DF=2U+(8Q-6r-n)e modulo Q1 and cancel units using F=r² mod Q1, U=(2Q-r)(4Q-r):
```
(4r+n)e=2r² mod Q1.
```
For Q1=Q, n=1, let ell=((4r+1)e-2r²)/Q, an integer. It is >=-1 because e>0 and Q>r². If ell=0, then 4r+1 divides 32r² and hence 2, impossible. Thus ell=-1 or ell>=1.

Set alpha=Q/r², s=ej, x=v/p, y=e/Q, theta=r/Q, rho=theta/(E/p). The inherited bounds give 1<alpha<810, 1.7<rho<2.35, x>.997 and x>1-theta. The exact reconstruction implies D>U/F>3.995Q since F=r²+Q<2Q and U/Q²>7.99. Thus p>D²>15Q², E>6r³, p/E²<1/r², and E/p<10/(17r). The same explicit error calculation in [A118 growing dispersion](rank-two-quantitative-directional-dispersion-agent118.md), Section 2, yields 2-7/r<rho<2+14/r. Also D r e j<11Q² gives y<3/r.

The exact digit relation is F/(rs)=(2+y)/(x rho). Its lower and upper bounds are
```
1-7/r < F/(rs) < 1+7/r.
```
For the upper, multiply positive denominators in (2+3/r)/[(1-1/r)(2-7/r)]<1+7/r; with t=1/r the difference is 2t-56t²+49t³>0. Put Delta=F-rs. Consequently |Delta|<7s and
```
|s/r-(1+alpha)| < 7(1+alpha)/(r-7).
```
Multiply ell alpha=(4+1/r)e/r-2 by j, then use the last bound to obtain
```
|j ell-4-(4-2j)/alpha|
 < [(4+1/r)*7/(r-7)+1/r]*(1+alpha)/alpha
 < 60/r.                                            (1)
```

## 2. Finite correction types, with one unbounded family

Since r>=100000, the error in (1) is <.0006. If ell>=1 and j>=3, then j ell-4<=0, hence j<=4. For j=4, ell=1 gives j ell-4=0 but 4/alpha>4/810>.0006; impossible. Thus j=3,ell=1. For j=2, (1) forces ell=2, giving (4r+1)e=2F, excluded by [A118 universal zero-factor exclusion](rank-two-universal-zero-factor-agent118.md). For j=1, (1) gives ell=5 or 6 (ell=4 is excluded by 2/alpha>2/810>.0006). If ell=-1, (1) excludes j<=7 since alpha>1, leaving j>=8. Therefore all possibilities are
```
(j,ell)=(1,5),(1,6),(3,1), or ell=-1,j>=8.
```
Define the integer b=(ell j-4)e-(ell-2)r. The exact quotient equation and F=rs+Delta imply br=e-ell Delta. For the three positive ell pairs, (1) gives alpha<2.003; hence s/r<3.004 and |b|<(1+42)*3.004<130. For ell=-1, Q=2r²-(4r+1)e<2r², so s/r<3.001, e/r<=s/(8r), and |b|<(1/8+7)*3.001<22. Thus |b|<=21 in the unbounded family. In the ell=6 case b=2e-4r is even.

## 3. Exact signs, including unbounded j

Use the homogeneous inverse I=0 from the [directional proof](rank-two-directional-excess-agent118.md). In the three fixed (j,ell) cases let h=ell j-4, a=ell-2, M=|ell h|, sign_h=sign(h). Then
```
M e=sign_h*ell*(ar+b), M Q=sign_h*(4r+1)(ar+b)-2|h|r².
```
Scale Q,r,e by M and n by M in the quotient and reconstruction; I scales by M^21. Substitute r=100000+X and enumerate integer b from -130 to 130 (even only for ell=6). The resulting univariate I has strict constant and all coefficients of one sign:
- (1,5): positive for b<=-1, negative for b>=0.
- (1,6): positive for b<=0, negative for b>=2.
- (3,1): positive for b<=1, negative for b>=2.

For ell=-1, j>=8 we have (j+4)e=3r-b. At 8<=j<=49 take M=j+4, M e=3r-b, M Q=2M r²-(4r+1)(3r-b), and r=100000+X. Enumerate b=-21..21. Every coefficient has the strict sign negative for b<=-2, positive for b>=-1.

For every j>=50, parameterize j=50+X, e=1+Y, R=(j+4)e+b=3r. Scale by M=9 so that M Q=2R²-12Re-9e, M r=3R, M e=9e. Each of the 43 b choices produces a genuinely bivariate integer polynomial with the same strict sign as the small-j cases. This covers all unbounded j and e.

The exact integer-convolution [certificate](../sims/one_sided_positive_n1_118.py) verifies the 2502 coefficient sign families (653 fixed-pair, 1806 small-j, 43 bivariate). No actual I=0 is possible. No approximation in the sign verification, no finite scan in r or j>=50.

**Status:** exact symbolic signs derived; independent push-triggered CI replay pending. The theorem does not exclude n>=2, mixed directions, Q<=r², or smaller r. No original-problem count change.
