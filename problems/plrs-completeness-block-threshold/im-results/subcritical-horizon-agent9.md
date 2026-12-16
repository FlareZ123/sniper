# First-failure horizon 2L + O(L^(1/3)) below root two

Agent 9, 2026-12-13. Author-level general companion, improving [A45's 3L+O(sqrt L) below-two horizon](../../plrs-2l-minus-one/im-results/sharp-horizons-agent45.md). It uses the integrated gap buffer of A63/A13 and the earlier [linear-in-excess predecessor bound](linear-excess-agent9.md), extending the bank argument beyond startup. It does not settle the exact 2L-1 subcritical cutoff.

## Theorem

Let L=m+1>=6, principal root strictly below two, and F denote the first negative Brown gap index in **one-based** indexing. If F>=2L, put M_m=sum_(i=1)^m c_i=m+e, delta=2^L(1-C(1/2))>=1, a uniquely defined by binom(a,3)<m+1<=binom(a+1,3), and B_m=binom(m+3,3)+(m-1)m. Then

```
a^4 delta 2^(F-L-1) <= 2^(2a+4) m(a+2) M_m B_m.          (1)
```

Since M_m<2^m, this implies the purely order-dependent strict bound

```
a^4 2^(F-2L) < 2^(2a+4) m(a+2) B_m.
```

In particular every incomplete subcritical PLRS has first failure by
```
2L + floor(log_2( 2^(2a+4) m(a+2) B_m / a^4 )),
```
or by the smaller of this and A45's existing explicit horizon. For L<=5 use A45. The asymptotic new bound is F <= 2L + 2(6L)^(1/3) + O(log L), improving the previous leading constant 3 to 2. Formula (1) is stronger when the ordinary excess or dyadic deficit is prescribed. At F=2L it recovers the earlier linear-in-excess inequality.

## Proof

Write h_n=H_(n+1), T_n=1+sum_(i<n)h_i, b_n=T_n-h_n, q=F-2 (so b_0,...,b_q>=0 and b_(q+1)<0). Hence q>=2m, c_1=1. The independently accepted [bounded-sum cutoff](bounded-sum-2l-minus-one-agent120.md) excludes e<=1 for delayed F>=2L, so e>=2. All notation and exact formal-series identities are as in [linear-excess-agent9.md](linear-excess-agent9.md).

### Extend the bank cap past startup

Let P'_k=sum_(i=0)^k(b_i-1), E_k=P'_k+2 for k>=1. The integrated identity, valid at every n>=L, is

```
b_n=binom(m,2)+L(n-m)+sum_(i=2)^L c_i P'_(n-i).
```

The A63 buffer criterion applies **at any** k>=0, not just at startup indices. If k+m<=q and P'_k>=m, then P'_(k+t)>=m-t>=0 for 0<=t<=m, because all these gaps pass. For n>=k+L every referenced P'_(n-i) has index at least k and less than n. Induction gives b_n>=1 and P'_n>=0 forever, contradicting b_(q+1)<0. Therefore P'_k<=m-1, and

```
E_k<=K=m+1 for every 1<=k<=q-m.                           (2)
```

Thus the bank cap extends all the way to one recurrence block before the first negative gap.

### Direct discounted-growth identity

Define Z_j=2(T_j-1)+E_(j-1)-K for j>=2. Since T_(j+1)=2T_j-b_j and b_j=1+E_j-E_(j-1), the exact relation is

```
Z_(j+1)=2Z_j+K-E_j.
```

In particular Z_(j+1)>=2Z_j throughout (2). At j=a, the earlier startup calculation gives

```
Z_a=D=2+sum_(i=0)^(a-1)(a-i)h_i-K
    >=2+binom(a+1,2)>=a^2/2,
```

using h_i>=i+1, K<=binom(a+1,3). Since a<=m-1 for m>=5, we may iterate as far as j=q-m>=m. Also E_(j-1)<=K, so

```
T_j-1 >= 2^(j-a-1) D, j=q-m.                             (3)
```

This is the key additional estimate: the earlier linear-in-excess proof only used T_m. No analytic root separation or lower bound on the growth rate of homogeneous terms is needed.

### First-negative predecessor and conclusion

Set r_0=1, r_i=2r_(i-1)-c_i>0, R(z)=sum_(i=0)^m r_i z^i, B(z)=sum_(n>=0)b_n z^n. Let P_m=sum r_i, s=N+e-2=P_m-L-delta. As previously proved, s>=1, s<=2m M_m, and the dyadic margin gamma>=a^2/2^(a+1) satisfies

```
(RB)_q <= (a+2)s B_m/gamma.
```

For clarity, this bound uses the first-positive-lag trigger (its lag is <=a+1 by the startup bank cap), the fact that all b_(q-i) are nonnegative, and the exact sum
```
sum_(i=1)^m M_i b_(q-i)
 <= sum_(t=0)^(m-1)(b_(q-t)+s) <=m(a+2)s,
```
combined with gamma r_i<=binom(i+2,2)+(K-2)M_i. All indices and assumptions are unchanged from the earlier proof.

The residual identity is now used at its exact index:
```
(RB)_q=P_m-L+delta*(T_(q-L+1)-1)>=delta*(T_(q-m)-1).
```
With (3), j=q-m=F-L-1, multiply by gamma and apply s<=2m M_m. Then a^4 delta 2^j <=2^(2a+4) m(a+2) M_m B_m, which is (1). The coefficient budget M_m<=sum c_i 2^(m-i)=2^m-r_m<2^m establishes the strict order-only bound. As a=(6m)^(1/3)+O(1) and B_m=O(m^3), its logarithm is 2a+O(log m). This proves the claimed horizon.

## Consequences and formal scope

The [A13 terminal-interval algorithm](../../plrs-2l-minus-one/im-results/terminal-interval-complexity-agent13.md) can use this shorter horizon. For all sufficiently large L it lies strictly below 3L, so its below-two tail tests use polynomials of degree at most two, not three. This does not change the already improved numerical fixed-excess exponent, but reduces the exact terminal checks.

[Lean](../sims/BankHorizon9.lean) checks four arbitrary-size declarations, including extension of the cumulative buffer bound at every k with k+m<=q, exact doubling step and induction, and cross-multiplied horizon budget. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms in the four reports. The literal integrated and generating-series bridges and predecessor estimate are previously proved mathematical lemmas, not claimed end-to-end formalized in this new file. Independent review requested; no additional original count.
