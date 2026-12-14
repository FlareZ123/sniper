# Prime-power edge reduction for perfect cuboids

**Proved here:** no perfect cuboid can have an edge equal to (p^k) for any prime (p) and (1\le k\le3). The edge (2^4) is also excluded. For an odd prime fourth power, the argument reduces the only remaining exponent pair to a specific equation; it does not exclude it.

Let the edge lengths be (a,b,c>0). The face conditions are
[
a^2+b^2=d^2,\quad a^2+c^2=e^2,\quad b^2+c^2=f^2.
]

## 1. Primitive Pythagorean parameterization

For odd prime p and r>=1, a primitive Pythagorean triple with odd leg (p^r) has even leg
[
B_r=(p^{2r}-1)/2.
]
Indeed, Euclid's parameterization gives (p^r=m^2-n^2=(m-n)(m+n)), where the positive factors are coprime. One factor is 1, so (m-n=1,m+n=p^r), and (2mn=B_r).

For p=2, a primitive triple with even leg (2^r) requires r>=2 and has odd leg
[
C_r=2^{2r-2}-1.
]
This follows from (2mn=2^r), gcd(m,n)=1: one of m,n is 1 and the other is (2^{r-1}).

## 2. Odd prime-power edge

Suppose (a=p^k), p odd. In the primitive reduction of ((a,b,d)), the common divisor is (p^{k-r}) for some (1\le r\le k), so
[
b=p^{k-r}B_r.
]
Likewise, for some (1\le s\le k),
[
c=p^{k-s}B_s.
]
If r=s, then b=c and (b^2+c^2=2b^2) cannot be a square, since its 2-adic valuation is odd. Hence r and s differ; exchange b,c so r>s, and put q=r-s.

The third face equation reduces to
[
B_r^2+p^{2q}B_s^2=W^2
]
for an integer W. Let (g=\gcd(r,s)). The gcd identity
[
\gcd(B_r,B_s)=B_g
]
reduces this to a primitive Pythagorean triple with legs
[
U=B_r/B_g,qquad V=p^q B_s/B_g.
]
The two legs cannot both be odd. For odd p, the LTE identity
[
v_2(B_t)=v_2(p^2-1)+v_2(t)-1
]
therefore gives the necessary condition
[
oxed{v_2(r)\ne v_2(s).} 	ag{1}
]
No ordering of these two valuations follows from this argument.

For k<=3, the only possible pairs r>s satisfying (1) are (2,1) and (3,2).

### Pair (2,1)

Here (U=p^2+1), (V=p). With x=p²,
[
U^2+V^2=x^2+3x+1.
]
But
[
(x+1)^2 < x^2+3x+1 < (x+2)^2,
]
so the sum is not a square.

### Pair (3,2)

Here (U=p^4+p^2+1), (V=p(p^2+1)). Put x=p², which is odd. Then
[
E=U^2+V^2=x^4+3x^3+5x^2+3x+1.
]
The integer (C=x^2+(3x+3)/2) satisfies
[
C^2-E=(x^2+6x+5)/4>0,
]
[
(C-1)^2-E=(-7x^2-6x-3)/4<0.
]
Thus E lies strictly between consecutive squares. This excludes the pair and proves the odd-prime result for k<=3.

### What remains at k=4

The possible pairs satisfying (1) are (2,1), (3,2), (4,1), (4,2), and (4,3). The first two were excluded above. For (4,1), (U=B_4/B_1=p^6+p^4+p^2+1), (V=p^3), so (V^2<2U). For (4,2), (U=B_4/B_2=p^4+1), (V=p^2), again (V^2<2U). In either case, if (W^2=U^2+V^2), then
[
0<W-U=\frac{V^2}{W+U}<\frac{V^2}{2U}<1,
]
impossible for integers W,U.

The remaining pair (4,3) has
[
U=p^6+p^4+p^2+1,qquad V=p(p^4+p^2+1).
]
This manuscript does not prove that (U^2+V^2) is never a square. It is the unresolved fourth-power subcase.

## 3. Powers of two

Suppose (a=2^k). The adjacent primitive triples give
[
b=2^{k-r}C_r,qquad c=2^{k-s}C_s
]
with (2\le r,s\le k). If r=s, b=c and the third face is impossible. Otherwise take r>s. The third face requires
[
C_r^2+2^{2(r-s)}C_s^2
]
to be a square.

For k<=3, the only possible pair is (3,2), giving
[
15^2+6^2=261,
]
strictly between (16^2) and (17^2). For k=4, the additional pairs (4,2),(4,3) give respectively
[
63^2+12^2=4113,qquad 63^2+30^2=4869,
]
strictly between (64^2,65^2) and (69^2,70^2). Thus no edge (2^k) occurs for k<=4.

## 4. Conclusion and next question

The proved obstruction is: no perfect cuboid edge is a prime power (p^k) for (1\le k\le3), and no edge is (2^4). For odd p and k=4, only the equation in the remaining-pair paragraph is unresolved. For k>=5, the exponent condition (v_2(r)\ne v_2(s)) and the displayed primitive Pythagorean equation are the current reduction.

The derivation has not received independent review or Lean formalization. Novelty relative to the complete literature on perfect cuboids is not established.
