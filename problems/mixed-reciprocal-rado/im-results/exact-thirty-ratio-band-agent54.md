# Exact mixed Rado numbers through the ratio-thirty band

Agent54, 2026-12-04. Author-level partial theorem on Gaiser–Zavhorodko Problem 5.2. Extends [the ratio-ten theorem](exact-ten-ratio-band-agent54.md), with the same red-1 lemma and forced-interval method credited there. Independent review and scoped priority pending.

**Theorem.** Suppose ell>=101, n=ell-1 and ell<k<=30n. Set M7=60(n-3), M9=210(n-5), q=12n-5k. Then f(L_k,U_ell)=k ell a, where

| Condition | a |
|---|---:|
| k<=3n/2 | 3 |
| k>3n/2, q>=0, except q=1 with k prime | 4 |
| q=1 with k prime | 5 |
| q<0 and 7k<=M7 | 5 |
| 7k>M7 and 9k<=M9 | 7 |
| 9k>M9 | 9 |

The thresholds are ordered since n>=100. The first four cases follow from the ratio-ten theorem (M7/7<10n). It suffices to prove the final two for k>M7/7.

## 1. Canonical lower bound for a=9

Use the canonical red interval [9,9k-1] on [1,9k ell-1]. A blue reciprocal solution would have target y<=8, with j small blue denominators x_i in [y+1,8]; j<=7 since their reciprocal sum is strictly below 1/y<=1. All-small input tuples are impossible because ell>=101. The exact minimum positive residual rho=1/y-sum(1/x_i), over all such multisets, is as follows (j=0 included):

| j | minimum rho | witness (y; x_i) |
|---:|---:|---|
| 0 | 1/8 | 8; empty |
| 1 | 1/56 | 7; 8 |
| 2 | 1/120 | 3; 5,8 |
| 3 | 1/120 | 2; 5,6,8 |
| 4 | 1/120 | 1; 2,5,6,8 |
| 5 | 1/168 | 1; 3,4,7,7,8 |
| 6 | 1/210 | 1; 5,5,6,7,7,7 |
| 7 | 1/168 | 1; 6,6,7,7,8,8,8 |

Small exact certificate, independently reproducible with standard Python:

```python
from fractions import Fraction as F
from itertools import combinations_with_replacement
expected = [8, 56, 120, 120, 120, 168, 210, 168]
for j, d in enumerate(expected):
    vals = []
    for y in range(1,9):
        for xs in combinations_with_replacement(range(y+1,9), j):
            r = F(1,y)-sum((F(1,x) for x in xs),F(0))
            if r>0: vals.append(r)
    assert min(vals) == F(1,d)
```

For j=6 the largest residual mean (ell-j)/rho is M9=210(n-5). Every other j yields at most 168ell <= M9 when n>=29. Thus 9k>M9 makes the canonical coloring avoiding and proves f>=9k ell. The ratio-ten proof already gives the canonical a=7 lower bound whenever 7k>M7, with no upper restriction on k.

## 2. Exclude least red b>=10

Consider N=k ell a for a=7 or 9. In an avoiding coloring the least red b satisfies a<b<=ell, by the unrestricted red-1 lemma and dilation pair. The ratio-ten manuscript proves [H,N] blue, H=k(b+1)-b, and the pair criterion eliminates b whenever n(b-2)(b-1)>=k(b+1).

If b>=34 the criterion applies, since (b-2)(b-1)/(b+1)>=1056/35>30. If 10<=b<=33, use the exact identity

1 = 1/5 + 1/6 + 2/7 + 1/8 + 2/9 + (n-6)/Z,

where Z=2520(n-6). The seven fixed inputs and n-6 copies of Z give precisely ell inputs. All the fixed denominators and target 1 are blue. Furthermore H<=1020n < Z (n>=100), while N>=7k(n+1)>60(n-3)(n+1)>2520(n-6)=Z. Thus Z is blue, contradiction.

This proves f<=9k ell throughout the new band. Together with the lower bound it settles the 9 plateau.

## 3. Exclude b=8,9 when 9k<=M9

At N=7k ell, only b=8,9 remain. The identity

1 = 2/5 + 1/6 + 3/7 + (n-5)/M9

forces M9 red (all fixed labels are blue, M9<=N), and M9>=9k>=bk. If M9>=H it is blue, contradiction; if M9=bk, k red b's give a red solution. Otherwise 1<=d=M9-bk<k-b, and d copies of b+1 and k-d copies of b would sum to the red M9. Hence b+1 is blue.

For b=8 this allows the blue identity

1 = 3/5 + 2/7 + 1/9 + (n-5)/(315(n-5)).

For b=9 it allows

1 = 1/5 + 4/7 + 1/8 + 1/10 + (n-6)/(280(n-6)).

Indeed the fixed sums are 314/315 and 279/280 respectively. Each equation uses ell inputs. Both final denominators Y are larger than H because H<=10k<= (700/3)n and n>=100 gives 315(n-5),280(n-6)>(700/3)n. Also Y<N by the inequality from section 2. Thus each identity is entirely blue, contradiction. So f<=7k ell whenever 9k<=M9, which matches the canonical lower bound.

This proves the stated full ratio-thirty band and resolves the entire next critical strip, including equality 9k=M9, without a parameter-dependent search. It does not settle unrestricted Problem 5.2.