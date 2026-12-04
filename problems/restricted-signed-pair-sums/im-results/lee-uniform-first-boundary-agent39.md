# Uniform first-boundary theorem at prime quotient size (Agent39, 2026-12-04)

## Theorem

Let t be an odd prime, G=C_(5t) x C_5, e=5t and m=e+1. Then Lee's conjectured minimum U(m) is attained and is exact: D_G(m)=U(m). This extends the finite t=5,7,11,17 results in [the torsion-profile proof](lee-torsion-profile-agent39.md) to arbitrarily large prime t. It is an author-level computer-assisted theorem, not an independent review, a priority certification, or a full resolution of Lee's conjecture.

## Reduction to the hard congruence classes

Write N=25t, U=min_{d|N, e gcd(d,5)>=m} d(2 ceil(m/d)-1). Lee's upper bound supplies D<=U. The earlier universal next-critical envelope gives D=U whenever U<=2m+1. At t=5 the finite proof already settles all m. For other odd primes, the eligible divisors are 5,25,5t,25t. At m=5t+1 the d=5 value is 10t+5. If t mod 5 is 3 or 4, d=25 gives U<=2m+1, hence settled. In the remaining classes 1 and 2, the d=25 value is >=10t+5, and d=5t and 25t also give >=10t+5 (t>=7). Thus U=10t+5. These classes are precisely t=10n+2c+1 with c=0 or 3, n>=1 for c=0 and n>=0 for c=3. Set h=(t-1)/2=5n+c.

## Integer profile inequality

Use the order-25 subgroup K=G[5], quotient Q=C_t, level sizes r_i=# of fibers of A of size >=i, and a=max fiber size. Then 6<=a<=25, t>=r_1>=...>=r_a>=1 and sum_i r_i=m=50n+10c+6. Define

- beta(i,j)=min(25,i+j-1,5(ceil(i/5)+ceil(j/5)-1));
- d=delta(a)=min(25,5(2ceil(a/5)-1)), either 15 or 25.

By Kneser in K and Cauchy-Davenport in Q, for each threshold k, T_k={x in Q: |(A-A)_x|>=k} has size at least min(t,r_i+r_j-1) whenever beta(i,j)>=k. For k<=d, the zero fiber is in T_k by Lee's elementary-abelian difference theorem; T_k is symmetric in the odd cyclic quotient. In particular its size is positive and odd. The lower bound L_k is the least odd integer >=1 and >=all those minima, for k<=d. Since beta(a,a)<=d there are no pair bounds at k>d. We have |A-A|>=F=sum_{k=1}^d L_k. These are precisely the profile bounds in the preceding proof.

Suppose F<10t+5. As F and 10t+5 are odd (d is odd), F<=10t+3=20h+13. Put s_k=(L_k+1)/2. They decrease weakly, lie in [1,h+1], and some initial prefix of length k0 is equal to h+1. Since F>=k0*t+d-k0 and d>=15, k0<=9: already k0>=10 gives F>=10t+5. For k>k0, s_k<=h and r_i+r_j<=2s_k for every pair beta(i,j)>=k (otherwise its rounded lower bound exceeds 2s_k-1; saturation also contradicts s_k<=h). It suffices to impose the coordinatewise-minimal qualifying pairs, since r_i decreases. The remaining constraint is

2 k0(h+1)+2 sum_{k>k0} s_k-d <=20h+13.

The program constructs exactly these integer linear systems, in coordinates n,r_1,...,r_a,s_(k0+1),...,s_d, with h=5n+c substituted. All roots with n<=7 are included directly.

## Eliminating unbounded parameters

For a<25 the n>=8 systems are certified infeasible directly over the integer lattice (the generated proofs in fact use real infeasibility for these roots). For a=25 choose a hypothetical feasible integer vector of least n at fixed (a,k0,c). If n>=8, it cannot satisfy all of the following:

r_25>=3, r_1<=t-8, s_(k0+1)<=h-3.

Indeed decrease n by 1, every r_i by 2, and every unsaturated s_k by 2. The new h is h-5, the new t is t-10, the total r sum drops by 50, and the ordering and upper bounds are maintained by the displayed guards. The last s_d is at least r_25 (the pair (25,25) qualifies at d=25, directly or via coordinatewise monotonicity), so every new s is positive. Pair inequalities are preserved because both sides drop by 4. The F expression drops by 10k0+4(25-k0)=100+6k0, at least the 100 drop in the permitted upper bound. This gives another feasible vector with smaller n, a contradiction. Thus a least-n vector with n>=8 must have r_25<=2, r_1>=t-7, or s_(k0+1)>=h-2. These three roots cover that possibility. No finite cutoff on the prime t is assumed.

## Exact certificates and reproducibility

The complete case list has 840 roots: 19*10*2*2 for a=6,...,24; 1*10*2*4 for a=25. Each root is a system Ax<=b in integer variables. An internal node branches on x_i<=q and x_i>=q+1, covering every integer vector. A leaf is a finite list of nonnegative integer multipliers y with y^T A=0 and y^T b<0, which proves real infeasibility by summing the inequalities. Every coefficient, multiplier, sum, and branch threshold is checked with exact Python integers; solver statuses alone are not evidence. The checker verifies the exact complete list of root identities and all descendants. Numerical LP is only an optional generator of candidate certificates; an invalid candidate or an uncovered root raises an error. Repeated local generation and independent stdlib-only verification both passed:

```
python sims/lee_uniform_exact.py --generate /tmp/lee_uniform_certificate.json
python sims/lee_uniform_exact.py --verify /tmp/lee_uniform_certificate.json
PASS roots=840 nodes=1986 Farkas_leaves=1413 max_depth=40
```

Versions used: scipy 1.17.0, numpy 2.3.5, sympy 1.14.0. Both generated JSON files matched byte-for-byte, SHA256 5926549023aa198301ac0325259ae089b22f182a78e5a08fd9f75a1bdab8af04. The repository stores the complete generator/verifier, not the 448581-byte generated JSON; the two commands reproduce and independently check it. Different valid solver-generated trees also suffice. Generation does not accept a numerical infeasibility claim without a verified Farkas identity. No extrapolation from finite t occurs.

All possible violating profiles have been excluded. Therefore |A-A|>=10t+5 in the hard congruence classes, establishing the theorem using Lee's upper construction. Other cardinalities at general prime t and composite t remain open here. The earlier exact signed-pair companion applies at these newly settled cardinalities. No count increment; independent mathematical review and scoped priority assessment requested.
