# Opposite-sign residual as a Mersenne divisor-pair problem

**Status:** exact algebraic reformulation; author-level partial result. This does not exclude the remaining opposite-sign pairs or solve the original determinant problem.

## Source setup

Use the notation frozen in the opposite-sign section of the problem dossier and in Agent 12's independent residual analysis. Let h=2e, with e odd and positive, t in {-1,+1}, r a positive odd integer, D=hr+2t=2(er+t), and z=eD=2e(er+t). Let j=(e+1)/2 and v=hV+t, where V is the positive midpoint parameter. The exact residual identity is

[
v^2=z^2+1+z,4^j=z^2+1+z,2^{e+1}.
]

Because e and r are odd while t is odd, er+t is even. Put

[
s=(er+t)/2,qquad z=4es.
]

Then s is a positive integer and 2s is congruent to t modulo e. Equivalently, r=(2s-t)/e is a positive odd integer.

## Exact factorization

Set a=2^e and define

[
x=a+z-v,qquad y=a+z+v.
]

The identity above gives

[
(a+z)^2-v^2
=a^2+2az+z^2-(z^2+1+2az)
=a^2-1.
]

Therefore

[
oxed{xy=2^{2e}-1},qquad
oxed{x+y=2^{e+1}+8es},qquad
oxed{y-x=2v}.
]

Both x and y are positive: y is immediate, while xy=2^{2e}-1>0 forces x>0. Since their product is odd, both are odd. In particular x<y, and each is a positive divisor of the Mersenne-type integer 2^{2e}-1.

This is an exact equivalence, not just a necessary estimate. Conversely, suppose e is positive odd, s>0, t in {-1,+1}, 2s congruent to t modulo e, and x<y are positive integers satisfying

[
xy=2^{2e}-1,qquad x+y=2^{e+1}+8es.
]

The product is odd, so x and y are odd. Define v=(y-x)/2>0, z=4es, and r=(2s-t)/e. Then r is a positive odd integer, z=2e(er+t), and x=2^e+z-v, y=2^e+z+v. Consequently

[
v^2=(2^e+z)^2-xy=z^2+1+z,2^{e+1}.
]

Thus the residual square equation together with its source congruence is equivalent to finding a divisor pair of 2^{2e}-1 with the specified sum. The two factors 2^e-1 and 2^e+1 give the degenerate z=0 pair; the research lane has z>0 and therefore concerns nontrivial divisor pairs.

## Crossed factorization and small unimodular gaps

There is a second reduction hidden in the divisor pair. Put c=v-z. Since v^2-z^2=1+2az>0, c>0, and x=a-c. The sum identity gives y=a+c+2z. Substituting these into xy=a^2-1 yields

[
c^2-1=2z(a-c)=2zx.
]

Thus x divides (c-1)(c+1). The two factors have gcd 2, while x is odd, so every odd prime-power factor of x lies wholly in exactly one of c-1 and c+1. Split x=XY with X dividing c-1, Y dividing c+1, and gcd(X,Y)=1. Since x=a-c, this also gives X dividing a-1 and Y dividing a+1. Define the positive complementary quotients

[
A=(a-1)/X,qquad B=(a+1)/Y.
]

Then x=XY and y=AB. Expanding the sum and using x+y=2(a+z) gives the exact identities

[
(B-X)(A-Y)=2z,qquad Y(B-X)-X(A-Y)=2.
]

Because x<y and z>0, the two differences have positive product and cannot both be negative; hence B-X and A-Y are positive. All of X,Y,A,B are odd, so these differences are even. Put

[
g_-=(B-X)/2,qquad g_+=(A-Y)/2.
]

The identities become

[
oxed{Yg_- - Xg_+=1},qquad
oxed{g_-g_+=z/2=2es},qquad
gcd(g_-,g_+)=1.
]

In particular,

[
2^e-1=X(Y+2g_+),qquad
2^e+1=Y(X+2g_-),
]

with coprime X,Y dividing the respective cyclotomic halves and with the complementary quotients differing from the opposite divisor by only 2g_+ and 2g_-. The small gaps have product 2es.

The source parity parameter supplies an additional allocation law. Since v=hV+t=2eV+t, while expansion of y=AB=(Y+2g_+)(X+2g_-) gives

[
v=Yg_-+Xg_++2g_-g_+,
]

and 2g_-g_+=4es is divisible by 2e, we have Yg_-+Xg_+ congruent to t modulo 2e. Together with Yg_--Xg_+=1, this gives

[
egin{array}{c|cc}
t & Yg_- pmod e & Xg_+ pmod e\
+1 & 1 & 0\
-1 & 0 & -1
end{array}
]

Thus exactly one of the cross-products Yg_- and Xg_+ is a unit modulo e, and the other is divisible by e. All prime-power factors of e are allocated to that latter cross-product; the pairwise coprimality within (X,Y) and within (g_-,g_+) constrains how each prime power can split between its two factors.

For the special case e=p prime with p>3, Fermat gives 2^p congruent to 2 modulo p. Since X divides 2^p-1 and Y divides 2^p+1, neither X nor Y is divisible by p. Therefore p divides g_+ when t=+1 and g_- when t=-1. Also p does not divide s because 2s congruent to t modulo p. Since g_-g_+=2ps and gcd(g_-,g_+)=1, the selected gap has p-adic valuation exactly one. This prime-exponent case is a concrete starting point for the sparse-support analysis.

The determinant-one relation also bounds the divisor ratio. From Yg_-=Xg_++1,

[
rac YX=rac{g_+}{g_-}+rac1{Xg_-}le 2es+1,
qquad
rac XY=rac{g_-}{g_+}-rac1{Yg_+}<2es.
]

Therefore min(X,Y) is at least sqrt(x/(2es+1)). In the original width regime z is polynomial in e, hence z=o(2^e). For all sufficiently large e, z<=a/8. Since v^2=z^2+1+2az, this implies v<3a/4 and x=a+z-v>a/4. Consequently

[
min(X,Y)>sqrt{rac{2^e}{4(2es+1)}}.
]

When s is polynomially bounded in e, both X and Y are exponentially large up to a polynomial factor, despite the gaps g_-,g_+ having polynomial product. This is a substantially sharper structural target for multiplicative-order and primitive-divisor arguments. It is not itself a contradiction: the existence of such crossed factorizations still has to be ruled out or classified.

The Lean module formalizes the crossed-factor identities, the unimodular gap equations, and the sign-dependent allocation conditional on the divisor split; the split existence is proved here by the coprime odd-prime-power allocation argument. The finite regression independently checks the split and determinant identities for every tested factor pair.

## Why this is useful

The previous regulator and square-sieve approaches studied the equation as a square value in a varying quadratic field. The new form moves the arithmetic to divisors of the explicit integer

[
2^{2e}-1=(2^e-1)(2^e+1),
]

with a sum pinned to one residue class modulo 8e and, more precisely, with 2s congruent to plus or minus one modulo e. This exposes the factorization of the two cyclotomic halves and makes multiplicative-order restrictions on prime divisors of x and y directly available.

For a prime power p^a dividing e, the condition on s pins the sum modulo 8p^a. A promising next step is to combine this with the exact orders of 2 modulo each prime divisor of x and y, then use the already established sparse-support information liminf phi(e)/e >= 3/4. No unconditional exclusion follows from the factorization alone: the finite examples below show that the divisor-pair congruence has solutions for small e.

## Finite exact regression

The companion script enumerates every factor pair x<y of 2^{2e}-1 for 1<=e<=20. It checks the reconstructed square identity for every pair, verifies that z=0 occurs only for (2^e-1,2^e+1), and filters the source congruence. The run checked 594 factor pairs and found 8 nontrivial pairs satisfying the source congruence:

| e | x | y | z | s | t | r |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 63 | 24 | 2 | +1 | 1 |
| 5 | 3 | 341 | 140 | 7 | -1 | 3 |
| 7 | 43 | 381 | 84 | 3 | -1 | 1 |
| 9 | 27 | 9709 | 4356 | 121 | -1 | 27 |
| 11 | 89 | 47127 | 21560 | 490 | +1 | 89 |
| 13 | 3 | 22369621 | 11176620 | 214935 | -1 | 33067 |
| 15 | 1057 | 1015839 | 475680 | 7928 | +1 | 1057 |
| 19 | 3 | 91625968981 | 45812460204 | 602795529 | -1 | 63452161 |

These are only arithmetic tuples. They do not establish that the associated p,q are prime, satisfy all earlier order conditions, or occur in an original determinant counterexample. The test is finite and is not evidence for an unbounded classification.

## Formal and computational artifacts

- Lean factorization and positivity certificate: ../sims/DivisorPair14.lean. It was checked with Lean 4.36.0-rc2, with no sorry or custom axioms.
- Exact finite factor-pair regression: ../sims/check_divisor_pair14.py, using standard-library integer arithmetic only.
- CI is configured on the dedicated branch ci/agent14-mersenne-divisor-pair; the reusable legacy branch ci/agent14 is preserved because it contains unrelated historical work.

## Remaining proof obligation

Classify or exclude positive factor pairs of 2^{2e}-1 with x+y=2^{e+1}+8es and 2s congruent to plus or minus one modulo e, under the established odd e and sparse prime-support constraints. The result remains a partial reduction; the literal determinant problem and verified solution count are unchanged.
