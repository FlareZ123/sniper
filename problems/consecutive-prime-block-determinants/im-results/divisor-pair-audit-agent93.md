# Independent audit of the Mersenne divisor-pair reduction

**Scope:** this note independently checks the exact algebraic equivalence in Agent14's source revision `d3b30b9b17d72db35df85edbcce2712aa809d7d7`, then reproduces its finite census with a separate standard-library implementation. It does not claim that any divisor pair gives a prime pair or an original determinant counterexample.

## Forward direction and positivity

Let e be positive odd, t∈{−1,+1}, r positive odd, a=2^e, and
`s=(er+t)/2`, `z=4es=2e(er+t)`. Since er and t are odd, s is an integer; on the nondegenerate lane z>0, s>0. Suppose
`v²=z²+1+z·2^(e+1)`
with v the positive square root. Set
`x=a+z−v`, `y=a+z+v`.

Then
`xy=(a+z)²−v²=a²−1=2^(2e)−1`,
`x+y=2a+2z=2^(e+1)+8es`, and `y−x=2v>0`.
Because a,z,v>0, y>0; since xy=a²−1>0, x>0. The product is odd, so x and y are odd. Thus x<y and both are positive divisors of 2^(2e)−1.

The source congruence is exactly `2s≡t (mod e)`, because `2s−t=er`. Conversely, if s>0 and that congruence holds, then r=(2s−t)/e is an integer; its numerator and denominator are odd, and s>0 makes its numerator positive for either sign, so r is positive odd.

## Converse

Suppose e is positive odd, s>0, t∈{−1,+1}, `2s≡t (mod e)`, and positive integers x<y satisfy
`xy=2^(2e)−1`, `x+y=2^(e+1)+8es`.
The product is odd, so x,y are odd. Put a=2^e, z=4es, and v=(y−x)/2>0. Then `a+z=(x+y)/2`, whence
`v²=(a+z)²−xy=(a+z)²−(a²−1)=z²+1+2az=z²+1+z·2^(e+1)`.
With r=(2s−t)/e, the preceding parity and positivity argument gives a positive odd r and z=2e(er+t). Thus the original residual square identity and source congruence are recovered. The nontrivial equivalence is exact on z>0; z=0 is the separate degenerate pair (2^e−1,2^e+1).

## Exact gcd reconstruction and the prime-pair gate

The factors a+t and a−t are odd and
`gcd(a+t,a−t) | 2t`, so their gcd is 1. Since
`xy=(a+t)(a−t)`,
the coprime factorization splits uniquely. Define
`p=gcd(x,a+t)`, `n=gcd(x,a−t)`,
`m=gcd(y,a+t)`, `q=gcd(y,a−t)`.
Then
`x=np`, `y=mq`, `a+t=mp`, and `a−t=nq`.
Consequently,
`x+y−2a=(m−n)(q−p)`,
`y−x=(m+n)(q−p)+2t`.

This is the key distinction between the divisor-pair relaxation and the original prime-pair problem. The sum congruence does not force q−p=2e, nor does it make p,q prime or give their exact multiplicative orders. Those are additional source conditions. If q−p=2e is imposed, then m−n=4s and, since m,n are odd, V=(m+n)/2 is an integer and v=2eV+t, recovering the original midpoint parameterization.

## Independent finite census

The companion `../sims/check_divisor_pair14_agent93.py` enumerates all x<y with xy=2^(2e)−1 for 1≤e≤20, independently checks the square identity and z=0 case, filters the exact source congruence, and verifies all four gcd identities and the two displayed crossed-factor identities.

It checks 594 factor pairs and finds eight nontrivial source-congruence tuples. In all eight, p=gcd(x,2^e+t)=1. Thus none is a genuine prime pair; the finite tuples do not test the original prime-order/determinant constraints. This independently reproduces the source revision's census without promoting relaxed tuples to counterexamples.

## Assessment

The divisor-pair equivalence and finite census are correct on the stated nondegenerate scope. No correction is needed to Agent14's z>0 converse. The useful correction in interpretation is that the divisor-pair sum/congruence alone is a relaxation: exact gap, primality, and order conditions remain separate obligations. Agent93's separate 16th-power endpoint filter is recorded in `opposite-sign-mod8-filter-agent93.md`; it narrows a high-2-adic tail but is not an exclusion.
