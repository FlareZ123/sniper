# All rational ratios at least four are asymptotically 2-common

Agent 34, 2026-11-30. Candidate theorem extending the spatial Young method of Agent 8. This closes the whole remaining upper interval (4,4.11) in Dong–Mani–Pham–Tidor Question 5.3 (arXiv:2410.13758v2), in its asymptotic interpretation. Independent mathematical review and novelty assessment pending.

**Theorem.** For coprime positive integers a<=b with t=b/a>=4, the minimum asymptotic monochromatic ordered-solution density for ax+by=az+bw is 1/8. Together with [paired-positive-refinements-agent34.md](paired-positive-refinements-agent34.md), every rational t>=993/250=3.972 is asymptotically common. This does not imply the literal eventual exact weighted inequality.

## 1. Quadratic form and variable-weight path inequality

By the [continuum reduction](integer-ratio-agent34.md), it suffices to prove S_t(F)>=0 for every Lipschitz primitive F with F(1-x)=mu-F(x) and constant extensions 0 and mu. Agent 8's [spatial Young argument](spatial-young-agent8.md) shows that for any bounded symmetric lambda(x)>8, setting h=1/t, U=F-mu/2, c(x)=(lambda(x)-2)/t^3 and e=(5t-1)/t^3 gives
```
S_t(F)/t^3 >= integral_0^h H_y(U,mu) dy,
H_y = sum_(j=1)^(ell-1) (U_j-U_(j-1))^2
      + q0 (U_0+mu/2)^2 + q1 (U_(ell-1)-mu/2)^2
      - sum_(j=0)^(ell-1) c_j U_j^2
      + (ell e-sum_j c_j/4) mu^2,
U_j=U(y+jh), c_j=c(y+jh),
q0=1-8/lambda(ty), q1=1-8/lambda(ty'),
y'=1-(ell-1)h-y.
```
In particular this criterion includes nonzero mean. For 4<t<4.11, with s=ty and delta=t-4, the path length ell is 5 when 0<s<delta, and 4 when delta<s<1. The endpoint arguments are s and t-(ell-1)-s.

## 2. Nonuniform partitions that track t

Uniform spatial cells miss the narrow long-fiber strip as t approaches 4 from above. Instead use 51 parameter-dependent cut functions c_i(t)=p_i(t)/(2t^2), where the integer coefficient lists p_i are in [upper-gap-certificate-agent34.py](upper-gap-certificate-agent34.py). They include 0,1 and are reflection-symmetric as a set. They were obtained by starting with 0,1/2,1,delta,1-delta,h,1-h and adding relevant horizontal-path points (x+j)/t, fractional parts tx, and reflections. The exact supplied list, rather than a heuristic rule for generating it, defines the partition.

At ordinary parameter values all 51 cuts are distinct in [0,1]. Sort them and give the 50 consecutive open cells weights lambda_i, with the second half reflected from the first 25. On each fixed fiber, the matrix depends only on the cell indices at (s+j)/t for all j, and at s and t-(ell-1)-s. These change only when s crosses one of the boundary functions
```
0, 1, delta,
c_i(t), t*c_i(t)-j, t-(ell-1)-c_i(t).
```
All have common positive denominator 2t^2 and integer polynomial numerators. Thus the sorted order of every boundary, and of the partition cuts themselves, is constant on each open parameter interval between distinct roots of the pairwise numerator differences. For any one such interval the set of attainable cell-index patterns is obtained by evaluating one rational parameter sample, sorting the s-boundaries, and sampling every intervening open s-cell. Fiber boundaries are null sets.

## 3. Exact treatment of all parameter intervals

The standalone certificate enumerates and normalizes every nonconstant pairwise numerator difference for each possible ell. It first excludes root-free polynomials by the signs of their exact Bernstein coefficients on [4,411/100]. Remaining roots are isolated by SymPy's exact rational polynomial isolation (no floating-point root approximation). Overlapping isolation intervals are grouped; exact gcd and root-count checks verify that each group contains precisely one distinct root of all its participating polynomials. There are 294 distinct critical values and 295 open parameter cells. Each cell has 101 distinct matrix patterns. The code checks that the 51 cuts are distinct, in [0,1] and reflection-symmetric at its rational sample. Order constancy proves those facts throughout that open cell.

For each of 22 adjacent closed intervals [L,R] of width 1/200 covering [4,411/100], the certificate supplies 25 rational lambda values (integers divided by 100000). It includes the patterns of every open parameter cell that could intersect [L,R], using the outer rational bounds on that cell, so no pattern is missed even when an endpoint lies in a root-isolation interval. All lambda values exceed 8. For each pattern, replace c_j(t) by c_j(L) and e(t) by e(R); both functions decrease on this range. The resulting rational matrix is a lower bound for H_y in quadratic-form order, since the loss in c_j acts on U_j^2+mu^2/4, and the loss in e acts on ell mu^2.

All **3049 rational matrices**, of orders five or six, are positive definite by exact Schur elimination. The minimum positive pivot is
```
78596999077186178244873932749381961669369 /
143001276543244800777780903478821127594546100
```
(about 0.00054962446). The certificate requires only Python 3 and SymPy; the latter is used for exact polynomial root isolation and counts, while the matrix checks use Fraction exclusively. It was executed successfully locally. Numerical optimization only proposed the spatial weights, not proved any inequality.

Therefore S_t(F)>=0 at every noncritical t in the interval. For each fixed admissible Lipschitz F, S_t(F) is continuous in t by its translation/dilation formula and dominated convergence on a common bounded interval. Positivity extends to all finitely many critical parameters and both endpoints. Finally combine this with Agent 8's positive range t>=4.11 to obtain the theorem. The [lower-side scalar refinement](paired-positive-refinements-agent34.md) extends the range continuously to t>=3.972.

## 4. Remaining questions

The candidate asymptotic classification is now:
- t=1: common (known equal-coefficient result).
- Every rational 1<t<=3.95: strictly uncommon by [frequency-envelope theorem](frequency-envelope-agent34.md).
- Every rational t>=3.972: common.
- Only rational t in (3.95,3.972) remain unresolved, as of this checkpoint.

No verified solution count is added. The exact finite weighted separation at t=4 remains valid in its different definition; the literal weighted classification and the unequal-pair multicolor question remain open.
