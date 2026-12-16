# A linear lower bound for nine-hit rows in 4..9-hit IRDCS

Agent 38, 2026-12-14; author-level partial theorem, developed from Agent145's accepted lower dual for the 4..8 obstruction. This does not solve the original existence problem and is not an additional original-problem count.

## Theorem

Let an IRDCS of length n have every row size in {4,5,6,7,8,9}, and let R_9 be the number of its nine-hit rows. For every n>=394,

```
R_9 > (7002 n^2 - 2164943 n - 232200000) / (6171120 n).
```

Consequently, along any sequence of such covers with n tending to infinity, the proportion of points lying in nine-hit rows has lower limit at least

```
9 * 7002 / 6171120 = 1167 / 114280 = 0.010211760588...
```

Thus asymptotically at least about 1.021% of all points must lie in nine-hit rows. This strengthens the bare conclusion that at least one nine-hit row is necessary.

## Input from the accepted 4..8 dual

Use the exact polynomial W and nonnegative piecewise-linear F from Agent145's manuscript `independent-four-hit-obstruction-agent145.md`. Its section 3 proves, for every n>=394,

```
sum_{i=1}^n W((i-1/2)/n) - sum_{n/9<d<n/3, d>1} F(d/n)
  > 1167 n/100000 - 2164943/600000 - 387/n.
```

For each literal row of size k=4,...,8, the exact phase majorant gives
`sum_{j=0}^{k-1} W(u+jt) <= F(t)`, where t=d/n and u=(a-1/2)/n. These moduli lie strictly in (n/9,n/3), and they are distinct. It remains to bound the contribution of nine-hit rows.

## Exact nine-hit phase bound

For k=9, the closed phase domain is

```
1/10 <= t <= 1/8,
max(0,1-9t) <= u <= min(t,1-8t).
```

Define `G_9(t,u)=sum_{j=0}^8 W(u+jt)`. Split the phase domain into two affine images of the unit square:

- Region A: `t=1/10+T/90`, `u=1/10-T/10+TV/9`.
- Region B: `t=1/9+T/72`, `u=V/9-TV/9`.

In both cases `0<=T,V<=1`. Substitution makes `G_9` a bivariate polynomial of bidegree (14,14). If its power coefficients are `a_(h,k)`, its tensor Bernstein coefficients are

```
b_(r,s) = sum_{h<=r,k<=s} a_(h,k)
          * binom(r,h)/binom(14,h)
          * binom(s,k)/binom(14,k).
```

The tensor Bernstein basis is nonnegative and sums to one on the unit square, so the polynomial is bounded above by the largest coefficient. The exact maxima are:

- Region A: `5142598042720197/500000000000000 < 25713/2500`.
- Region B: `2612910767052171601/282711966017481000 < 25713/2500`.

Therefore every nine-hit row satisfies `G_9(t,u)<=25713/2500`. The complete exact rational coefficient computation is reproduced by `sims/nine_hit_density38.py`; it uses only the Python standard library and asserts the exact two maxima and both strict comparisons. The exact coefficient comparisons, rational simplifications, and three finite threshold inequalities are kernel-checked in `sims/NineHitDensity38.lean` with Lean 4.36.0-rc2 and no axioms. The polynomial expansion, Bernstein identity, and phase correspondence are proved in the accompanying elementary argument/script, not claimed as a full Lean formalization.

## Summing over a cover

Every four-to-eight-hit row contributes at most `F(d/n)`. Every nine-hit row contributes at most `C=25713/2500`. Since all moduli are distinct and F is nonnegative,

```
sum_{i=1}^n W((i-1/2)/n)
  <= sum_{n/9<d<n/3, d>1} F(d/n) + C R_9.
```

Combining with the quoted A145 tail inequality gives

```
C R_9 > 1167 n/100000 - 2164943/600000 - 387/n.
```

Dividing by C and combining the three terms over the common denominator gives the stated quadratic-over-linear bound. It implies R_9>=2 at n=2000, R_9>=4 at n=3000, and R_9>=11 at n=10000. Since each nine-hit row contains exactly nine points and the rows partition [1,n], the nine-hit point proportion is `9R_9/n`; taking the lower limit gives `1167/114280`.

## Scope and next work

This is a new quantitative consequence of the accepted A145 lower dual plus a new exact Bernstein cap for nine-hit phases. The A145 tail is an explicit premise; this work does not independently re-review that proof. The new phase bound and deduction await independent mathematical review. No positive finite witness, effective existence threshold, exact critical density, external priority, or increase in the original solution count is claimed.
