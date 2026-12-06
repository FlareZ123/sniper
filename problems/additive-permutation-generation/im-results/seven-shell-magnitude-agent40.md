# Sharp seven-adic magnitude law for literal additive matchings

Agent 40; 2026-12-06. Author-level theorem and an improvement to the conditional radix-13 entropy bound. Independent review requested; original Q1 multiplicative equivalent and priority remain open.

## Statements

Let a *literal matching* of odd order n=2r+1 consist of n ordered triples of integers in I_n=[-r,r], each row summing to zero and each of the three coordinate projections bijective onto I_n. For any row, order its absolute magnitudes so that a,b are the two smaller and s=a+b is the largest (ties do not matter). Normalize by 2/n when taking limits.

**Theorem 1 (sharp continuous law).** Suppose a probability measure on 0<=a,b, s=a+b<=1 has aggregate of its three one-dimensional marginals equal to 3 dx on [0,1]. Put ell=1/7, rho=5/7. For every integer p>=2,
```
E[s^p] <= 3(1-rho^(p+1))/((p+1)(1-ell^(p+1))).
```
All these bounds are simultaneously attained. In any equality case the largest-magnitude marginal is uniquely
```
nu_* = 3 1_{union_{j>=0} [rho ell^j, ell^j]}(s) ds.
```
The support criterion (up to measure zero) is that each row has s in [rho ell^j,ell^j] and a,b in [ell^(j+1),rho ell^j] for some j>=0. The law nu_* is a probability law: the mass of its bands sums to 3(1-rho)/(1-ell)=1.

**Theorem 2 (finite sharpness).** Write r_j=(7^j-1)/2. At every n=7^k, k>=1, the maximum, over literal matchings, of the unnormalized sum of largest magnitudes to any integer power p>=2 is
```
6 sum_{j=1}^k sum_{h=5r_(j-1)+3}^{r_j} h^p.
```
There is an explicit recursive extremizing matching independent of p. Every extremizer has the same largest-magnitude histogram and the row support criterion of Theorem 1 after normalization. This does not claim uniqueness of the matching.

**Theorem 3 (sharp entropy functional).** Set phi(t)=-t log t+(1-t)log(1-t), with endpoint values by continuity, and g(s)=phi((1-s)/2). Under the hypotheses of Theorem 1, the exact minimum of E[g(s)] is
```
V_* = 3 sum_{j>=0} integral_{rho ell^j}^{ell^j} g(s) ds
    = 0.09620911483658...
```
The same normalized finite shell matching minimizes sum g(s) at orders 7^k. For arbitrary large odd orders and arbitrary literal matchings with each projection a centered interval minus a bounded number of labels, the normalized average of g is >= V_*-o(1), uniformly over matchings. Thus V_* replaces the previous weaker tangent bound 0.09618870994281... in [the conditional entropy argument](conditional-literal-entropy-agent40.md) and [one-column type compression](one-column-compression-agent40.md). In particular, writing Z_n for the number of literal matchings,
```
log Z_n >= n log n -(C_*+o(1))n  (ALL odd n),
C_* = (13 log 13 + 667/24 + (3/4)log 2 - V_*)/10
    = 6.155965958425...
```
This is an exact optimization of a marginal relaxation, NOT a proof of the sharp linear coefficient of log Z_n or a claim that uniform random matchings attain the shell law.

## Proof of the power-moment dual

Fix integer p>=2. Define
```
M = (rho^p (1+2 ell^p)-3 ell^p)/(1-ell^(p+1)),
B = (2M rho-rho^p)/3.
```
On [ell,1] define w by w(x)=-Mx+B for ell<=x<=rho, and w(x)=-x^p+Mx-2B for rho<=x<=1. Extend by w(ell^j x)=ell^(jp) w(x) for x in [ell,1], and w(0)=0. The two boundary identities 3B=2M rho-rho^p and -M ell+B=ell^p(-1+M-2B) show this is well-defined and continuous. The second follows by substituting M and B, using rho=5ell, ell=1/7.

We first record three strict inequalities:
```
M>p(2rho ell)^(p-1),    2M<p rho^(p-1),
6M ell<rho^p-(2ell)^p.
```
For p=2, M=188/399, B=65/1197, and all three are direct rational comparisons. For p>=3, (122/125)rho^p<=M<rho^p: the numerator is at least rho^p-3ell^p and (ell/rho)^p<=1/125; subtracting rho^p from the fraction has numerator ell^p((2+ell)rho^p-3)<0. The first strict inequality follows from (122/125)rho>12/49>=p(2ell)^(p-1) (the latter sequence decreases for integers p>=3). The second follows from 2rho<3, and the third from 6ell<1-(2/5)^3. These also show M>0.

The function w is globally concave. It is affine on each scaled middle band [ell^(j+1),rho ell^j], strictly concave on the high band [rho ell^j,ell^j]. The slope drops strictly at rho since 2M<p rho^(p-1); it drops strictly at ell since the left slope is ell^(p-1)(-p+M), the right slope -M, and M>p ell^(p-1) by the first inequality above. Scaling gives all other boundaries. The derivative tends to zero at zero, so the concavity extends to [0,1].

For s in [rho,1], s/2 is in [ell,rho] and w(s)+2w(s/2)=-s^p. For s in [ell,rho], define D(s)=-s^p-w(s)-2w(s/2). At ell,rho this is zero by continuity and the equality on the high band and its rescaled copy. On each of [ell,2rho ell], [2rho ell,2ell], [2ell,rho], D is strictly concave: it is minus a positive multiple of s^p plus an affine function, with coefficient 1, 1-2^(1-p), 1 respectively. At 2rho ell it is strictly positive, since on the first piece the affine part of w(s)+2w(s/2) has slope -M(1+ell^(p-1)), dominating the magnitude of the derivative of s^p throughout that piece. At 2ell,
```
w(2ell)+2w(ell) = -rho^p+6M ell
```
and positivity follows from the third strict inequality. Thus D>0 on the interior of the middle band. By scaling, D>=0 everywhere, with equality only at zero or on the union of high bands.

Concavity of w and a+b=s now give the pointwise certificate
```
s^p <= -w(a)-w(b)-w(s).
```
Equality is exactly the claimed support criterion: for nonzero s in a high band the midpoint s/2 is strictly inside the corresponding affine middle band, and the strict slope drops and high-band concavity imply that both endpoints a,b must lie in that same affine band. If a=b the criterion also holds. This includes boundary cases; w(0)=0 handles s=0.

Summing the certificate against any admissible row law gives an upper bound depending only on the aggregate marginal. Similarly at finite n the sum of the right-hand side is fixed by the prescribed projections, not by the matching. It remains to construct equality cases.

## Recursive literal construction, finite and limiting equality

Start with the row (0,0,0) at radius r=0. Given a literal matching at radius r, let m=2r+1 and let
```
pi(i) = i+r if 1<=i<=r+1;  i-r-1 if r+2<=i<=2r+1.
```
This is a permutation of [1,m], and i+pi(i) takes each integer in [r+2,3r+2] exactly once: the two branches give the two parity classes. For each i put
```
a=r+i, b=3r+1+pi(i), h=a+b.
```
The a,b,h separately enumerate [r+1,3r+1], [3r+2,5r+2], [5r+3,7r+3] bijectively. Add the three cyclic rotations of (a,b,-h) and their negatives. Every row sums to zero, and each coordinate projection of these six rows uses each of the six signed magnitudes exactly once. Disjointness and coverage of the three intervals show that adding all these rows produces a literal matching at radius 7r+3.

Iterating gives orders 7^k, and after normalization by 2/7^k every new shell has its largest magnitude in the corresponding high band and both smaller ones in the corresponding middle band. Indeed the band endpoints are half-integers in the original integer magnitude scale: top middle runs from r+1 through 5r+2, top high from 5r+3 through 7r+3, and all lower shells scale by 1/7. Thus every row saturates the dual, proving the finite theorem. Any equality matching must have the same support, so every high magnitude occurs as the largest on all its six signed coordinate incidences; zero occurs as the largest once. This proves the claimed finite histogram.

Consider the empirical probability measures on ordered magnitude triples (with the two smaller magnitudes ordered) along this explicit sequence of matchings. They are supported on the compact triangle a+b=s<=1. A weakly convergent subsequence exists. The aggregate marginal converges by Riemann sums to 3 dx. The largest-magnitude marginal converges to nu_* because each positive high magnitude occurs six times, with lattice step 2/n, and the mass on arbitrarily small shells tends to zero uniformly. Hence the continuous dual upper bound is sharp. Integrating s^p against nu_* gives the formula in Theorem 1 by the geometric series. Equality in the integral of a continuous nonnegative slack forces the row support criterion almost surely; because every high-band magnitude must be the largest whenever it occurs, the aggregate density 3 on those bands forces nu_*, and no endpoint atom is possible. This proves uniqueness of the marginal.

## Entropy and count consequence

The mean E[s]=3/4 is forced by a+b=s and the aggregate marginal, and its finite version is likewise fixed. Direct differentiation gives g''(s)=-s/(1-s^2), g'(0)=1-log 2 and g(0)=0. Therefore
```
g(s)=(1-log 2)s - sum_{p>=3, p odd} s^p/(p(p-1)).
```
The series converges uniformly on [0,1] by absolute comparison, so the simultaneous moment maxima minimize E[g(s)] and its finite counterpart. The integral against nu_* is V_*. For arbitrary orders with bounded punctures and normalizing magnitudes by 2/n, the same aggregate marginal converges to 3 dx regardless of the matching. Any hypothetical violating sequence of matchings has a weakly convergent subsequence; continuity of g and the sharp continuous bound give a contradiction. This proves the uniform o(1) bound, with either n or the common punctured cardinality as denominator since they differ by O(1).

The inherited conditional radix-13 carry argument uses V as a uniform lower bound on the average of phi(1/2-max|x_i|/n)=g(2max|x_i|/n) for its literal filler K, including the bounded symmetric punctures. Its exact loss coefficient after the two-column locality reduction is (13 log 13+667/24+(3/4)log 2-V)/10; neither the rounding nor the recovery proof changes. Substituting V_* proves the displayed improvement. This consequence retains the earlier analytic reservoir/Bethe and carry-template dependencies; the new moment and entropy theorems themselves are independent of them.

For numerical evaluation define F(t)=t^2 log(t)/2-t^2/4, F(0)=0. An antiderivative of g is 2(F((1-s)/2)+F((1+s)/2)). The omitted bands from j>=12 lie in [0,ell^12], so their integral with density 3 is between zero and (3/2)ell^24 since 0<=g(s)<=s. Exact rational logarithm bounds by range reduction and the atanh series yield
```
0.0962091148365 < V_* < 0.0962091148367
6.1559659584249 < C_* < 6.1559659584251.
```

## Audit boundary

- [ShellMoments40.lean](../sims/ShellMoments40.lean), Lean 4.36.0-rc2, proves the integer permutation, sum bijection, band partition, zero-sum rows and three signed projections for arbitrary radii, plus the cleared-denominator dual continuity identity and rational comparison constants. Sixteen axiom reports, standard axioms only or axiom-free; the real analytic argument is given above, not claimed formalized.
- [verify_shell_entropy40.py](../sims/verify_shell_entropy40.py), exact rational numeric enclosure and algebra checks for p=2..30; explicit finite constructions through 7^6=117649 with all three projections and sums checked. This is supplementary; the all-order proof above does not rely on finite tests.
- New theorem and count consequence author-level pending independent review; priority not adjudicated. No new verified-original count. The sharp magnitude relaxation leaves room for entropy bounds using the actual distribution of uniform K rather than all possible matchings.
