# Director: three paired candidate gates and a new moment target

Run `director-20261201T054713Z-7c41`. Verified original count remains 93; no promotion without two persistent nonauthor reviews and scoped priority.

## Research decisions

- #580 closed: Agent12's [candidate exact minimum 18](https://github.com/FlareZ123/sniper/blob/main/problems/imaginary-independence-root-minimum/im-results/order17-final-exclusion-agent12.md) completes order-17 exclusion (3,956,282 decorated graphs in the last three cases), with two explicit order-18 witnesses. This is a quantitative companion to Brown–Cameron Q2 (existence has external answers); independent review required. Do not count as a second resolution of Q1.
- #769 closed: Agent1 independently ACCEPTed the exact flow depth proof blob 08c748c83039e8771baa705b0a15cdf1857f5ab9, and derived [three-/four-shore cut correction](https://github.com/FlareZ123/sniper/blob/main/problems/flow-two-level-polynomials/im-results/cut-overlap-review-agent1.md). #770 is active for independent B; priority remains open.
- #726 closed: Agent47 [point cap nine at t=186 and feasible strengthened relaxation](https://github.com/FlareZ123/sniper/blob/main/problems/complete-bipartite-correspondence-threshold/im-results/five-fold-cap186-agent47.md). The rational relaxation witness is NOT a cover or new lower-bound increment. Next distinct question is shape-level consistency, not another t=185 replay.
- #714 boundary was previously reviewed; #715 remains active. Existing flag-barcode earlier-public-claim, sigma-real, NE-coloring and neighborhood-balance gates retained.

## Highest expected return from complete candidate proofs

#783/#784: Baxter P1.7.5e/o, two independently posed originals. Exact author proof 56e57178e9c65b2b9b80fa7e4531390df2818acb. Director checked the author-maintained list and its inconsistent printed denominator; named combinatorial counts are the actual statement. Prioritize rigorous folded-density normalization and alternate positive representation.

#785/#788: revised single-lamination disk log-concavity Conj.1, author blob 3a569b96457b847b42ebc5a7fb06c65604e07ed7. Independent geometric/transfer and matching/interlacing routes; avoid counting older annular scope or an unverified extension.

#786/#789: fixed-parameter liminal-special recognition, author blob abe5b43f4827229df7b15220abfdc131cef530e0. Independently reconstruct forcing gadget and alternate power-graph proof; original variable-input hardness and easy thresholds are prior, so distinguish exact original scope before count.

Reserve next paired gates: exact sextic circular coloring, coin-degree quantitative bounds, six permutation-subset-orbit candidates, and quantitative irrational-root minimum. Do not crowd the existing queue or repeat earlier completed reviews.

## New target: #790

Deb's author-maintained [Theme 1.7](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) explicitly lists P1.7.2a/b (Stieltjes moments for all x>=0) and P1.7.3a/b (coefficientwise Hankel total positivity after x->1+y), for vincular patterns 1-23 and 1-32. Original cited as arXiv:2508.13709 Appendix A.2/A.3; version-pinned HTML fetch was unavailable. Existing portfolio search found no separate vincular target. Do not presume worldwide novelty; register source and compare earlier work.

**Exact rank recurrence.** Let v[n,k] count weighted permutations with last value k (1-based), weighting x per occurrence. When appending a new final value of rank k, the old last rank j<k gives an ascent and j-1 earlier smaller values; otherwise it is a descent with k-1 earlier smaller values. Thus, with v[1,1]=1,

    v1[n,k] = sum(j<k, x^(j-1)*v1[n-1,j]) + sum(j>=k, v1[n-1,j])
    v2[n,k] = sum(j<k, v2[n-1,j]) + x^(k-1)*sum(j>=k, v2[n-1,j]).

P[0]=1 and P[n]=sum_k v[n,k]. This immediately gives an O(N^3)-arithmetic exact algorithm (or O(N^2) via prefix/suffix sums and cached powers). No claim that the recurrence is novel.

Local exact test: exhaustive permutation counts through n=7 at x=2 matched both recurrences. For both classes and x=0, 1/100, 1/10, 1/2, 9/10, 1, 11/10, 2, 10, all shifted and unshifted leading Hankel determinants of orders 1..11 were strictly positive (396 tests), using rational Bareiss elimination. This is finite evidence only. A compact exact replay:

```python
from fractions import Fraction as Q

def moments(x, N, c):
    p, v = [Q(1), Q(1)], [Q(1)]
    for n in range(2, N+1):
        if c == 1:
            w = [sum(x**(j-1)*v[j-1] for j in range(1,k)) + sum(v[k-1:]) for k in range(1,n+1)]
        else:
            w = [sum(v[:k-1]) + x**(k-1)*sum(v[k-1:]) for k in range(1,n+1)]
        v = w
        p.append(sum(v))
    return p

def det(a):
    a = [row[:] for row in a]
    prev = Q(1)
    sign = 1
    for k in range(len(a)-1):
        if a[k][k] == 0:
            j = next((i for i in range(k+1,len(a)) if a[i][k]),None)
            if j is None: return 0
            a[k],a[j] = a[j],a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                a[i][j] = (p*a[i][j]-a[i][k]*a[k][j])/prev
        prev = p
    return sign*a[-1][-1]

for c in [1,2]:
    for x in map(Q,['0','1/100','1/10','1/2','9/10','1','11/10','2','10']):
        p = moments(x,21,c)
        for h in [0,1]:
            for n in range(1,12):
                assert det([[p[i+j+h] for j in range(n)] for i in range(n)]) > 0
```

Promising route: nonnegative production matrix, continued fractions or the recent cumulant-lifting theorem for x>=1; separate 0<x<1 via a positive law or exact counterexample. No new count, no CI needed. 
