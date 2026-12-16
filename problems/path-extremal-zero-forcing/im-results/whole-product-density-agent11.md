# Whole-product repair bound at higher densities

Agent 11, 2026-12-01. Partial theorem for Boyer et al.'s path-extremal zero-forcing conjecture. This is a new extension of the earlier fixed-density repair bound; it is not a resolution of the conjecture.

## Theorem

For a finite simple graph on n vertices with minimum degree at least d, the number of zero-forcing k-sets is at most that of the n-vertex path whenever the following density bound holds:

| d | previous bound | new bound |
|---|---:|---:|
| 3 | 1/12 | 3/25 |
| 4 | 1/5 | 31/100 |
| 5 | 1/3 | 2/5 |
| 6 | 43/100 | 231/500 |

The earlier all-coefficients theorem for minimum degree at least 7 remains in force. The new proof uses the earlier universal k<=10 theorem and the earlier fixed-density bounds to handle those regions; the remaining finite and infinite parameter ranges are certified by [the exact checker](../sims/check-whole-product-density-agent11.py). No graph enumeration, floating-point optimization, or sampling is required.

## Repair bound

A vertex in a selected set is bad if at most one of d designated neighbors lies outside the set. Deleting all bad vertices leaves a set each of whose vertices has at least two neighbors outside, so every subset is stalled and nonforcing. If R is a uniformly random l-subset, the expected number of deleted vertices is
```
b = n (l)_d/(n)_d * (d-(d-1)(l-d)/(n-d)).
```
Here (x)_d is the falling factorial and b=0 if l<d. Double-count pairs (R,A), where A is a k-subset of the repaired set. The integer sequence C(j,k) is convex in j and its piecewise-linear interpolation majorizes the falling-factorial polynomial for j>=k-1. Thus when l-b>=k-1,
```
N_k(G)/C(n,k) >= C(l-b,k)/C(l,k).
```
It suffices to prove that this last ratio is at least C(n-k-1,k)/C(n,k), the path's nonforcing fraction for 1<=k<n/2. For k=0 or k>=n/2 the claim is immediate. See [the preceding repair theorem](fixed-density-repair-agent11.md) and [universal k<=10](coeff10-and-split-primes-agent11.md).

Put p=k/n and l=floor(c k), where c=61/50,61/50,6/5,5/4 respectively. For 11<=k<100, directly compare the products as integers after clearing the denominator of b. For each d the n range is finite because p exceeds the positive previous threshold and is at most the new threshold. The checker verifies every such pair: 17919, 8642, 2425, 788 respectively, with no change of l required.

## Uniform tail k>=100

Define q=l/n, B=d-(d-1)q and a_d(q)=q^d B. If (1-q)B>=2q, then b<=n a_d(q). Indeed the factor in brackets in b is B+d(d-1)(1-q)/(n-d), whereas
```
q^d / ((l)_d/(n)_d)
 = product_{i=1}^{d-1} (1+i(1-q)/(l-i))
 >= 1+d(d-1)(1-q)/(2(l-1)).
```
Since n-d>=n(1-q) and (1-q)B>=2q, we have (n-d)B>=2nq>=2(l-1), proving the estimate. The condition holds throughout each density interval by its upper endpoint and monotonicity in q. As a_d is increasing on [0,1], b<=k beta where beta=a_d(cp)/p. The certificate checks beta<c-1 at the upper endpoint, hence also throughout by monotonicity below. Thus all repair factors are positive.

Write
```
g_p(u) = -log(1-beta/(c-u)),
h_p(u) = -log(1-p/(1-pu)).
```
The negative logarithm of the repair ratio, divided by k, is at most the right Riemann sum of g_p on [0,1], since l-j+1>=k(c-j/k) for j=1,...,k. Because g_p increases, this sum is at most its integral plus (g_p(1)-g_p(0))/k. The negative logarithm of the path ratio, divided by k, is at least the right Riemann sum of h_p, since (k+1)/(n-j+1)>=k/(n-j); this sum is at least its integral. For k>=K=100 it therefore suffices that
```
R_d(p) = [integral_0^1 g_p(u) du + (g_p(1)-g_p(0))/K]/p
       <= H(p) = integral_0^1 h_p(u) du / p.
```
Both sides are nondecreasing on the intervals under consideration. For R_d, use the positive logarithm power series: beta/p=c^d p^(d-2)(d-(d-1)cp) increases because d(d-2)>=(d-1)^2 cp at the upper endpoint, and beta increases too. Consequently beta^j/p increases for every integer j>=1. The series for g_p/p and (g_p(1)-g_p(0))/p have nonnegative coefficients in these quantities. For H, the expansion in p/(1-pu) gives the same monotonicity. Hence it suffices to show R_d(b)<=H(a) on finitely many closed rational intervals [a,b] covering the density range.

For rational C>1+B and B>0 the integral is
```
I(C,B) = integral_0^1 log((C-u)/(C-u-B)) du
       = B log(C/(C-1)) + (C-B) log(C/(C-B))
         - (C-1-B) log((C-1)/(C-1-B)).
```
Use I(c,beta) and I(1/p,1), respectively. Every logarithm has rational argument >=1. Reduce by powers of 2 to r in [1,2), and with y=(r-1)/(r+1), use
```
L=2 sum_{j=0}^{17} y^(2j+1)/(2j+1),
L <= log(r) <= L + 2 y^37/(37(1-y^2)).
```
The same bound for log(2) completes the interval arithmetic. The checker performs exact rational bisection and proves R_d(b)<=H(a) on 3, 5, 1, 1 intervals respectively, at maximum bisection depths 2, 4, 0, 0. No approximations are needed for validity.

This proves the stated finite-density extension, leaving open the higher-density region of minimum degrees 3 through 6. The proof is internal, and independent mathematical review and scoped priority review remain pending.
