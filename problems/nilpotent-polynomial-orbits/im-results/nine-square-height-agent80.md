# Square-start reflected nine-step sign rigidity and 417-digit height bound (A80)

Author-level theorem for Sengupta Q3, issue #4199. This treats the reflected nine-step record (base period nine), not the separate primitive order-three lifted square with base period three. No original-solution count; independent review and external priority pending.

## Theorem

Suppose an integer polynomial first hits zero at step nine from an odd positive square r, with primitive first displacement e in {+1,-1} and the reflection at step three. By the reflection rigidity theorem, the signed normalized offsets begin 0,1,2,-1. Then e=+1, the full offset signs are

```
0, +1, +2, -1, +B, -E, +C, -F, +D, -r
(B,E,C,F,D positive),
```

where B=2 mod 24, B>=26, and the five absolute-growth steps after the fourth offset each satisfy |z_(i+1)|>=4|z_i|^3. Consequently

```
r >= 4^121 * 26^243 > 10^416.
```

In particular every nine-step primitive witness at p^v with base period nine and even v has this sign pattern and has at least 417 decimal digits in its start. This is a uniform analytic bound, not a finite search or an exclusion at arbitrary height.

## 1. Normalization, growth, and two-adic return constraints

Put G(X)=e*(f(r+e*X)-r) and z_i=G^i(0), with z_0=0,z_1=1,z_2=2,z_3=-1. Then z_9=-e*r. Integer-polynomial congruence preservation implies the successive displacements divide subsequent displacements; every z_i, i>=3, is -1 mod 3 because z_3-z_2=-3. Thus r is not divisible by 3, and since r is a square, r=1 mod 3 and e=+1.

The monic interpolation through inputs 0,1,2 is

```
G(X) = P(X)+Q(X)*H(X),
P(X) = 1+3X-2X^2,   Q(X) = X(X-1)(X-2),   H in Z[X].
```

In particular B0=z_4=-4-6H(-1) is 2 mod 6, distinct from 2, so |B0|>=4. For x>=4, P(x)<-x and P(x)+Q(x)>x (the latter difference from x is x(x-1)(x-4)+1). At x=-n<=-4, P(-n)<-n and P(-n)-Q(-n)=n^3+n^2-n+1>n. Since H(x) is an integer, |G(x)|>|x| for every |x|>=4. Therefore

```
4 <= |z_4| < |z_5| < |z_6| < |z_7| < |z_8| < r.       (1)
```

Write temporarily B0=z_4, E0=z_5, C0=z_6, F0=z_7, D0=z_8, with signed values. The actual states a_i=r+z_i alternate in parity, because G swaps parity (G(0)=1 and G(1)=2); r is odd. The map g=f^2 preserves parity. On the even and odd fibers define integer polynomials

```
F_even(X)=g(2X)/2,     F_odd(X)=(g(2X+1)-1)/2.
```

They are affine mod 2. Their slopes mod 2 agree by the chain rule, since g'(0)=f'(1)f'(0) mod 2 and g'(1)=f'(0)f'(1) mod 2. Now a_1/2 is odd (r=1 mod 8), a_3/2 is even, and four iterates of F_even take a_1/2 to zero. If its slope were odd, it would be the flip mod 2, and four iterates could not take an odd input to zero. Hence both slopes are even.

For either scaled polynomial, every consecutive nonzero difference gains at least one factor of 2 at the next step: its divided-difference polynomial has even coefficients modulo 2. In a finite orbit ending at zero, a nonterminal state's valuation equals the valuation of its first remaining difference because all later differences have strictly larger valuation. On the odd-index actual states this gives nu_2(a_5)>nu_2(a_3)>=3 and nu_2(a_7)>nu_2(a_5), so

```
E0=F0=-1 mod 8.
```

On the even-index actual states the first difference a_2-a_0=2, the second is a multiple of 4 and subsequent differences are multiples of 8. Therefore

```
B0=C0=D0=b mod 8,  b in {2,6}.                           (2)
```

Finally, the gcd-support lemma in [prime-start-universe-agent80.md](prime-start-universe-agent80.md) shows that the terminal modulus is coprime to r: the only proper-divisor offsets of 9 are z_1=1 and z_3=-1. Thus modulo every prime divisor of r the return period is nine and all preterminal residues are distinct. All square-residue/Jacobi applications below have coprime numerator and denominator.

## 2. Signs of the seventh and eighth offsets

Applying G^2 to 0 and F0=z_7 gives F0 | r+2, so -2 is a square modulo |F0|. Since F0=-1 mod 8, a positive F0 would have Jacobi (-2/F0)=-1. Thus F0<0.

Applying G to 0 and D0 gives D0 | r+1. By (2), D0 has exact valuation 1 at 2; every odd prime divisor of |D0| is 1 mod 4 since -1 is a square modulo that prime. Hence |D0|/2=1 mod 4, or |D0|=2 mod 8. It follows that D0>0 for b=2 and D0<0 for b=6.

## 3. Adjacent-offset Jacobi sign table

For any adjacent pair x=z_i, y=z_(i+1) after index 3, x | y-1 by G(0)=1. Put d=y-x, which divides r+x because all subsequent differences are multiples of d and z_9=-r. Hence r square gives

```
(-x/|d|)=1 whenever d is odd.                             (3)
```

For x odd positive and x=-1 mod 8, d is odd if y is even, and by reciprocity (-x/|d|)=(|d|/x). Since d=1 mod x, this symbol is -1 when d<0 and +1 when d>0. Thus d>0, giving y>x>0.

For x even, x=b mod 8 with b=2 or 6, and y odd, y=-1 mod 8, write x=sign(x)*2X, X positive odd, t=sign(d), N=|d|. Then N=t mod X. We can evaluate (3) using the supplementary laws and reciprocity:

| b | sign x | X mod 4 | N mod 8 when t=+ / t=- | (-x/N) when t=+ / t=- | conclusion |
|---|---|---|---|---|---|
| 2 | + | 1 | 5 / 3 | - / + | d<0, y<0 by (1) |
| 2 | - | 3 | 5 / 3 | - / - | impossible |
| 6 | + | 3 | 1 / 7 | + / - | d>0, y>0 |
| 6 | - | 1 | 1 / 7 | + / + | no sign constraint |

For clarity, (X/N)=(N/X)*(-1)^((X-1)(N-1)/4) and (N/X)=(t/X), so the table is a direct substitution of four residue cases; when X=1 the same formulas apply with the empty Jacobi symbol. In the first row y<x and |y|>|x| by (1), so y must be negative.

If b=2, apply the first two rows to x=B0,C0: they must both be positive and E0,F0 negative. D0 is positive by section 2. If b=6, F0<0 forces C0<0 (third row). Then E0 cannot be positive by the odd-positive rule. Since E0<0, B0 cannot be positive by the third row either. Thus B0,E0,C0,F0,D0 are all negative in this branch.

## 4. Reciprocity excludes the all-negative branch

Suppose b=6 and all these offsets are negative. Put X=-C0/2>0, L=2-E0>0, N=E0-D0>0. From (2) and the odd residues, X=1 mod 4, L=3 mod 8, and N=1 mod 8. Since G(D0)=-r, G(E0)=C0, N | r+C0. Thus (-C0/N)=(2X/N)=1. The supplementary law gives (2/N)=1, hence (X/N)=1 and (N/X)=1 by reciprocity.

On the other hand G^6(0)=C0 implies G^2(C0)=z_8=D0=G^2(0)=2 mod C0. Therefore N=E0-D0=-L mod X. As X=1 mod 4, (L/X)=1, hence (X/L)=1.

But G(E0)=C0 and G(2)=-1 give L | C0+1=1-2X. Therefore (X/L)=(2/L)=-1, a contradiction. This excludes b=6 and proves the claimed alternating sign pattern.

## 5. Cubic growth and explicit bound

Use B=B0>0, E=-E0>0, C=C0>0, F=-F0>0, D=D0>0. Since B=2 mod 6 and B=2 mod 8, B=2 mod 24; B distinct from 2 gives B>=26. Write h0=H(-1)=(-B-4)/6<=-5.

At each input x=z_i, 4<=i<=8, the output sign is opposite to that of x. The interpolation inequalities in section 1 imply H(x)<=0 (in fact H(x)<=-1 at negative x). Since H(x)=H(-1) mod x+1 and |x+1|>=B-1>|h0|, it follows that H(x)<=h0: no integer in (h0,0] is congruent to h0 modulo such a large modulus.

For x>=26 and H(x)<=-5,

```
-G(x) >= 5*x*(x-1)*(x-2) >= 4*x^3,
```

using P(x)<0 and x^2-15x+10>=0. For x=-n<=-26,

```
G(-n) >= 5*n*(n+1)*(n+2) - (2*n^2+3*n-1) >= 4*n^3.
```

Five such steps from z_4 to z_9 yield the asserted 4^(1+3+9+27+81)*B^(3^5)>=4^121*26^243>10^416. In particular this rules out the entire even-exponent base-nine record at starts below the 417-digit bound, independent of polynomial degree and without factoring the start.

## 6. Certificates and limits

[Lean source](../sims/NineSquare80.lean) checks the scalar growth inequalities for both input signs, the minimum B=26, the coefficient congruence bound, the two cubic-growth inequalities, and the exact 417-digit threshold (seven axiom reports PASS, only standard axioms). Integer-polynomial congruence, the 2-adic return argument and quadratic reciprocity are proved analytically here. This theorem leaves both even-exponent reflected nine-step realizability above the bound and the separate order-three lifted nine-step record unresolved.
