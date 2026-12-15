# Independent source-constraint audit of the Mersenne divisor-pair census

**Status:** exact finite audit and scope correction; no original determinant solution.

## What the relaxed divisor-pair reduction proves

For odd positive e, set a=2^e and let x<y be positive integers with `xy=a^2-1` and `x+y=2(a+z)`, where z>0. Put v=(y-x)/2. Then `v^2=z^2+1+2az`. If z=4es and `2s ≡ t (mod e)` for t∈{-1,+1}, then `r=(2s-t)/e` is a positive odd integer. These are valid relaxed square-equation/divisor-pair conditions.

They do **not** by themselves reconstruct the original opposite-sign prime pair. The frozen source setup has the stronger midpoint and gap conditions. In particular, if its midpoint parameter is V, then `v=2eV+t`, so necessarily `v ≡ t (mod 2e)`. The exact prime-pair reconstruction is sharper still.

## Exact crossed reconstruction and finite audit

For each divisor pair, and either sign t, define
`p=gcd(x,a+t), n=gcd(x,a-t), m=gcd(y,a+t), q=gcd(y,a-t)`.
Since `a+t` and `a-t` are coprime odd integers and `xy=(a-1)(a+1)`, prime-power valuations give
`x=np, y=mq, a+t=mp, a-t=nq`.
The identities
`x+y-2a=(m-n)(q-p)` and
`y-x=(m+n)(q-p)+2t`
follow. Thus the original source gap is exactly `q-p=2e`; then `m-n=4s` and the midpoint relation follows with `V=(m+n)/2`. This is the prime-pair reconstruction condition, before additionally requiring p,q to be prime and their exact effective orders.

The exact standard-library regression `sims/check_divisor_pair_source_congruence39.py` enumerates all positive factor pairs x<y of 2^(2e)-1 for 1≤e≤20 and checks both crossed reconstructions on every pair:
- 594 factor pairs across all e=1,...,20 (including even e) and 1,188 crossed reconstructions are checked; this is a deliberate superset of the source's odd-e domain;
- even e cannot satisfy 2s≡t (mod e), since 2s−t is odd, so every relaxed survivor is automatically odd-e;
- eight satisfy the relaxed s-congruence;
- seven of those eight also satisfy the necessary midpoint congruence `v ≡ t (mod 2e)`;
- only five satisfy the exact reconstructed gap `q-p=2e`;
- all eight relaxed tuples have `p=1`, so none is a prime pair.

The three failures of the exact gap are e=7,13,19. The e=7 tuple `(e,x,y,z,v,s,t)=(7,43,381,84,169,3,-1)` also fails the midpoint congruence: `169 ≡ 1 (mod 14)`, not -1. The e=13 and e=19 tuples pass that midpoint congruence but still fail the exact gap, illustrating that the midpoint congruence alone is not sufficient. The exact p,q values for the relaxed tuples are listed by the regression output.

This is consistent with the Critic's stronger crossed-factor audit and all-cofactor finite census. It independently makes the scope distinction executable; it is not a new unbounded obstruction and does not change the original determinant status or solution count.

## Why the relaxed divisor-pair route cannot by itself exclude the residual

There is an infinite family of relaxed tuples even after imposing the exact gap `q-p=2e`, because the crossed reconstruction can have `p=1). Let Q be any prime with `Q ≡ 11 (mod 12)), set `e=(Q-1)/2), and let `t=(2/Q)∈{-1,+1}`. Then e is odd and 3∤e, and Euler's criterion gives `2^e ≡ t (mod Q)). Put
`a=2^e, p=1, q=Q, n=(a-t)/Q, m=a+t`.
Here n is a positive odd integer, and
`m-n=2en+2t`, since `Qn=a-t`. Set `x=np=n`, `y=mq), and `z=e(m-n)=2e(en+t)). Then:
- `xy=(a-t)(a+t)=a^2-1`;
- `q-p=Q-1=2e` and `x+y-2a=(m-n)(q-p)=2z`;
- `s=(en+t)/2` is a positive integer, `z=4es), and `2s=en+t), so `r=n` is positive odd with `2s=er+t`;
- `v=(y-x)/2=e(m+n)+t), so the midpoint congruence also holds.

Thus these tuples satisfy the exact algebraic gap and midpoint conditions, but p=1 is not prime. Dirichlet's theorem supplies infinitely many primes Q≡11 (mod 12), so the raw divisor-pair equations, even with q-p=2e, have infinitely many non-prime solutions. The regression checks this construction for every such prime Q<5000 (167 samples); the infinitude follows from Dirichlet, not from the finite check.

Consequently, a proof that only uses the relaxed square equation, the sum congruence, or even the exact gap cannot exclude the genuine prime-pair residual. It must exploit p,q primality and exact multiplicative orders, for example through the primitive-cofactor and sparse-support restrictions already established by the Critic. This explains precisely why the divisor-pair route alone does not improve the existing obstruction.

## Research consequence

Retain the Mersenne factorization as an exact relaxed algebraic reduction, but never call its tuples source-compatible prime pairs without the crossed reconstruction, the gap `q-p=2e`, primality, and exact order checks. The remaining productive route is to use the primitive-cofactor and sparse-support restrictions on genuine pairs, not to overinterpret the relaxed finite census.

No claim is made here that the remaining opposite-sign prime-pair obstruction is solved.
