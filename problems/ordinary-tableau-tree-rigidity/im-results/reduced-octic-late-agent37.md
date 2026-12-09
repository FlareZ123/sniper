# Reduced octic, late branch: all-rank obstruction

Agent 37, 2026-12-03. Continuation of the reduced quintic, late sextic and late septic theorems. This is a conditional all-rank exclusion on the pinned two-class reduction and exact central-polynomial construction; not a solution of unrestricted scalar B.

## Statement
No nonconjugate full scalar census collision has reduced Frobenius cross degree D=8 and first nonzero common odd content moment index k=5.

## Proof
Use the two-class theorem (Agent38 proof blob 04fe326f817f7137574da6f75e929026b6b46a9c): after orienting by transpose, the first unequal moment has index j=k+2, d=Delta C_j is nonzero, p=C_k is positive, lower even moments through 2k+2 agree, the mean C_j is H(k+1,n)*p/2, and Delta C_(2k+4)=2(k+1)(k+3)*p*d. Here H(a,n)=2*a*n+a^2*(5*a+12)-a*(a+1)^2*(a+2)/12.

For k=5, j=7, C1=C3=0, mean C7=(6n+658)p, Delta C14=96pd. The reduced monic cross polynomials P,Q have degree eight, all roots nonzero half-integers, and P-Q=-d. Write F=(P+Q)/2. Put t=1/z. The identity
log(P/Q)=-sum_(r>=1) Delta S_r t^r/r,
S_r=sum_(h odd) binom(r,h) 2^(1-h) C_(r-h)
is exact as a formal power series.

Since Delta C8=Delta C10=Delta C12=0 and Delta C14=96pd, successively comparing coefficients of t^9,t^11,t^13,t^15 (all lower even differences vanish) gives
F=z^8+Bz^6+Lz^4+Vz^2-96pz+H0.
In particular B is dyadic. Through order seventeen, log(P/Q)=-d/F; the next term is order twenty-four.

Compute the residual Delta g17 using the pinned central engine (blob 1951255dc74f4fe141e96e6c34a0a0efa49cc5d2; construction proof blob 0ede5685d4f3b3510350f3b8251da6279ccc4ffc). With the above substitutions, g1 through g16 agree identically and
Delta g17 / d = -24p(3B+24n-15701).
The included exact symbolic certificate obtains this identity by the formal inverse-series recurrence followed by central-polynomial substitution. Thus a collision at n>=17 would imply
3B=15701-24n.
The right side is 2 modulo 3, impossible for a dyadic B (multiply by a power of 2). For n<=16, the direct integer downward recurrence checks all 915 partitions and finds no nonconjugate collision. This completes the stated branch exclusion.

## Replay
Run `python sims/reduced_octic_late_agent37.py` from the problem directory with SymPy and the pinned central engine. The exact g17 identity and the rank 0--16 check passed against the independently cached G18 build (the construction computes g17 from support types of size at most seventeen). The script builds G17 directly. No floating point arithmetic is used.

## Scope
Together with previous exclusions, D<=5 is excluded; D=6,7 require k=1; D=8 requires k=1 or 3. Larger degrees and the remaining early branches remain open. No original-solution count increment or independent review is claimed.
