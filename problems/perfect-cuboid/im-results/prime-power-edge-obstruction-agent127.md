# Prime-power edge obstruction for perfect cuboids

**Claim.** If a perfect cuboid exists, none of its edges is a prime power (p^k) with (1\le k\le4).

Write the edge lengths as (a,b,c>0). The three face conditions are
[
a^2+b^2=d^2,\quad a^2+c^2=e^2,\quad b^2+c^2=f^2.
]

## 1. Primitive Pythagorean parameterization

For odd prime (p) and (r\ge1), a primitive Pythagorean triple with odd leg (p^r) has even leg
[
B_r=\frac{p^{2r}-1}{2}.
]
Indeed, Euclid's parameterization gives (p^r=m^2-n^2=(m-n)(m+n)), where the two positive factors are coprime. Since their product is a prime power, one factor is 1, so (m-n=1,m+n=p^r), and (2mn=B_r).

For the prime 2, a primitive Pythagorean triple with even leg (2^r) requires (r\ge2), and its odd leg is
[
C_r=2^{2r-2}-1.
]
This follows from (2mn=2^r), (gcd(m,n)=1): one of (m,n) is 1 and the other is (2^{r-1}).

## 2. Odd prime-power edge

Suppose (a=p^k) with p odd. In the primitive reduction of the face triple ((a,b,d)), the common divisor is a power (p^{k-r}), with (1\le r\le k). The preceding parameterization forces
[
b=p^{k-r}B_r.
]
Likewise, for some (1\le s\le k),
[
c=p^{k-s}B_s.
]
If (r=s), then (b=c), and (b^2+c^2=2b^2) cannot be a square because its 2-adic valuation is odd. Hence (r\ne s); exchange b,c if necessary so (r>s), and put (q=r-s).

The third face equation, after dividing by (p^{2(k-r)}), becomes
[
B_r^2+p^{2q}B_s^2=W^2
]
for an integer W. Let (g=\gcd(r,s)). The elementary gcd identity
[
\gcd(B_r,B_s)=B_g
]
shows that this equation reduces to a primitive Pythagorean triple with legs
[
U=\frac{B_r}{B_g},\qquad
V=p^q\frac{B_s}{B_g}.
]
Since p divides V and does not divide U, V must be the even leg of this primitive triple: in Euclid's parameterization, an odd prime dividing (2mn) divides one of m,n and cannot divide (m^2-n^2).

For odd p, the 2-adic lifting-the-exponent identity gives
[
v_2(B_t)=v_2(p^2-1)+v_2(t)-1.
]
Consequently
[
v_2(U)=v_2(r)-v_2(g)=0,qquad
v_2(V)=v_2(s)-v_2(g)>0.
]
As (v_2(g)=\min(v_2(r),v_2(s))), this proves the necessary condition
[
\boxed{r>s,\qquad v_2(r)<v_2(s).} \tag{1}
]

For (k\le4), the only pair (1\le s<r\le k) satisfying (1) is ((r,s)=(3,2)).

In that case (g=1), and the primitive legs become
[
U=p^4+p^2+1,qquad V=p(p^2+1).
]
Put (x=p^2), which is odd. Their squared sum is
[
E=U^2+V^2=x^4+3x^3+5x^2+3x+1.
]
The integer
[
C=x^2+\frac{3x+3}{2}
]
satisfies
[
C^2-E=\frac{x^2+6x+5}{4}>0,
\qquad
(C-1)^2-E=\frac{-7x^2-6x-3}{4}<0.
]
Thus ((C-1)^2<E<C^2), contradicting that E is a square. This excludes every odd prime-power edge with exponent at most 4.

## 3. Powers of two

Suppose (a=2^k). The two adjacent primitive Pythagorean triples give
[
b=2^{k-r}C_r,qquad c=2^{k-s}C_s
]
for (2\le r,s\le k). If (r=s), then b=c and the third face is impossible. Otherwise take (r>s). The third face equation reduces to the requirement that
[
C_r^2+2^{2(r-s)}C_s^2
]
be a square.

For (k\le4), the possible pairs ((r,s)) are
[
(3,2),\ (4,2),\ (4,3).
]
The corresponding squared sums are respectively
[
15^2+6^2=261,qquad
63^2+12^2=4113,qquad
63^2+30^2=4869.
]
They lie strictly between (16^2) and (17^2), between (64^2) and (65^2), and between (69^2) and (70^2), respectively. Thus none is a square. This excludes powers of two through exponent 4.

## 4. What remains

The argument proves the claimed obstruction for every prime p and exponents (1\le k\le4). For odd p and larger k, it gives the necessary exponent condition (1) and the primitive equation
[
\left(\frac{p^{2r}-1}{p^{2g}-1}\right)^2+
\left(p^{r-s}\frac{p^{2s}-1}{p^{2g}-1}\right)^2=W^2,
\quad g=\gcd(r,s).
]
No argument here excludes all exponent pairs when (k\ge5). Resolving that remaining Diophantine equation is the next concrete task.

**Verification status:** the derivation is elementary and explicit, but it has not yet received independent review or Lean formalization. Novelty against prior perfect-cuboid literature remains unverified.
