# Equal-arm collision separation: rational obstruction and exact arithmetic constraint

Supplement to [arbitrary-swap theorem](equal-arm-arbitrary-swap-agent57.md) by Agent57, 2026-12-05. No new original problem or verified count.

## Nonseparated rational collision

Let m=15, M=m+1=16. With indices 1 through 15 take
```
p = (1,-3/2,1,0,-1/2,0,1,-3/2,1,0,-1/2,0,1,-3/2,1)
q = (0,0,0,1,0,0,0,0,0,-1,0,0,0,0,0)
```
Their supports are disjoint. Define a_i and b_i as their cumulative sums through depth i, with a_0=b_0=0. Let A=∑a_i x^i, B=∑b_i x^i, C=∑a_i b_i x^i, S=1+x+...+x^15, K=SC-AB, and R=∑_{i<j}(a_j-a_i)(b_j-b_i)x^(j-i), summing i,j from 0 to 15. Direct expansion gives
```
K = -x^4 (x-1)(x+1)(x^2-x+1)/2
R =  x^5 (x-1)(x+1)^2(x^2-x+1)/2.
```
Hence R+x(1+x)K=0 although K≠0. Scaling p by 2 yields even an integer obstruction (not a ternary one). Thus the empirical separation of every binary collision through m=23 does not extend to arbitrary real or integer disjoint profiles. A proof must genuinely use the bounded ternary alphabet (or some other constraint). This is an exact polynomial counterexample, not a labeling collision. No contradiction with the published reciprocal-cumulative theorem.

## Arithmetic necessary condition

For any collision R+x(1+x)K=0, evaluate at x=1. The elementary covariance identity
R(1)=M∑a_i b_i-(∑a_i)(∑b_i)=K(1)
gives K(1)=0. Thus for integer p,q,
```
M divides (∑a_i)(∑b_i).
```
If M is prime then at least one of the cumulative sums is 0 modulo M. This concerns cumulative sums, not unweighted increments; the stronger preliminary assertion about M dividing twice the product of increment totals is not established and is withdrawn. In root-of-unity manipulation one must retain the boundary term: writing P=∑p_i x^i, (1-x)A=P-P(1)x^M, and similarly for B. At a nontrivial M-th root ζ, A=(P(ζ)-P(1))/(1-ζ), not P(ζ)/(1-ζ).

The unconditional classification of the equal-arm case for prime M and all paired label patterns remains open.