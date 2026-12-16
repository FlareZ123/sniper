# A uniform scale of eight for every algebraic degree

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
This separate analytic note strengthens the universal scale from sixteen
to eight. It leaves both preceding manuscripts unchanged:

* every-degree-unit-width-agent146.md, blob
  cc11eff1ccb1d88e60af951e1254424b00bb34e6;
* uniform-scale-sixteen-agent146.md, blob
  a37919a3438d54c90b3eb7ffd34f9a3c62618659.

## Theorem

For every degree d>=2, put m=d+1 and choose P to be the smallest prime
strictly greater than B=2^m-m-1. Set c=m-(-1)^m P. In the corresponding
every-degree family, use the fixed grid

    [floor(8 beta)/8, (floor(8 beta)+1)/8]

at every nonobserved irrational coordinate beta, and use the prescribed
opposed intervals of width 1/8 at the rational observations.

**This fixed grid works for every d>=2.** Its anchor and every signed
polynomial normal component are strictly bounded away from zero throughout
the whole product box by the inequalities below. Scaling by eight gives
integer-endpoint unit-width boxes of shape (d+2) by 2(d+2), with a unique
rank-two real witness of exact entry-field degree d and rational minimum
rank three. No claim that eight is the smallest possible universal scale
is made.

## 1. A stronger root bound for m>=4

As in the frozen family, write s=(-1)^m and

    F(t)=(t-1)^m+s(mt-1)-Pt,
    f(t)=F(t)/t.

The relevant generator alpha is the unique root of F in (2,infinity).
The preceding note proves 3<alpha<5 for every m>=3, using Bertrand's
theorem and the smallest-prime choice P<2B. We retain that global bound.

We now prove

    alpha<15/4    whenever m>=4.                    (1)

For u=15/4, Bertrand's bound gives

    F(u) > (u-1)^m-2u*2^m+2u(m+1)+s(um-1).

The final two terms are at least

    2u(m+1)-(um-1)=um+2u+1.

Consequently

    F(15/4)
      > 2^m*((11/8)^m-15/2)+15m/4+17/2.            (2)

The constant 17/2 includes both the contribution 2u and the additional
one from the odd-parity sign. For m>=7 the first term in (2) is positive,
because

    (11/8)^7-15/2=3758531/2097152>0,

and the power increases with m. The remaining terms are also positive.

For the three smaller cases, the exact smallest primes and evaluations are

| m | P | c | F(15/4) |
| --- | --- | --- | --- |
| 4 | 13 | -9 | 5745/256 |
| 5 | 29 | 34 | 31515/1024 |
| 6 | 59 | -53 | 953385/4096 |

Thus F(15/4)>0 for every m>=4. Since F(3)<0 and the root above two is
unique, (1) follows. The case m=3 is not included in (1); its root is
between four and five.

The only external prime-distribution input is the standard theorem that
for n>1 a prime lies strictly between n and 2n. A primary proof is
P. Erdos, "Beweis eines Satzes von Tschebyschef," Acta Litt. Sci. Szeged
5 (1932), 194-198:
[original paper](https://users.renyi.hu/~p_erdos/1932-01.pdf).
The earlier note supplies the remaining details of the bound 3<alpha<5.

## 2. First-column grid bounds with only one exceptional coordinate

The first nonanchor column restricted to rows 1..m has the form

    (1,0,w_3,...,w_m),
    w_i=(1+(-1)^(i-1)(alpha-1)^(2-i))/alpha.

The preceding uniform estimate gives w_i<1/2 for all i>=3. Also

    w_3=1/(alpha-1)>1/4

because alpha<5. If m>=4, then w_4>3/20>1/8 by the previous estimate.

Every later coordinate satisfies a better lower bound:

* If i>=5 is odd, its numerator is greater than one. Using (1),
  w_i>1/alpha>4/15>1/4.
* If i>=6 is even, alpha-1>2 gives
  (alpha-1)^(2-i)<1/16. Its numerator therefore exceeds 15/16, and
  (1) yields w_i>(15/16)/(15/4)=1/4.

Thus every eighth-grid interval for w_i is contained in [1/4,1/2],
except possibly i=4, whose grid interval is contained in [1/8,1/2].
These statements concern the whole grid intervals: if w>1/4 then
floor(8w)>=2, while w<1/2 gives floor(8w)+1<=4. Similarly w>1/8
gives floor(8w)>=1.

## 3. The long anchor normal

Take an arbitrary matrix in the unscaled eighth-grid box. Let a be column
0+ and z be column 1+. Their relevant ranges are

    a_1,a_2 in [7/8,1],
    a_i in [1,9/8]                    (i>=3),
    z_1 in [1,9/8],
    z_2 in [0,1/8],
    z_i in [1/4,1/2]                 (i>=3, i!=4),
    z_4 in [1/8,1/2]                 (when m>=4).

Define the same polynomial quantities as in the frozen family:

    A=sum_{i=3}^m a_i,    Z=sum_{i=3}^m z_i,
    D=a_2 z_1-a_1 z_2,
    N_0=(A z_2-a_2 Z, a_1 Z-A z_1, D,...,D).

The intended signs of N_0 are (-,-,+,...,+). The anchor satisfies

    D >= 7/8-1/8=3/4.                                (3)

For m=3, Z>=1/4 and A<=9/8, so the first signed component obeys

    a_2 Z-A z_2 >= (7/8)(1/4)-(9/8)(1/8)=5/64.      (4)

For m>=4, there are m-3 ordinary coordinates and at most one exceptional
coordinate in Z. Hence

    Z >= (m-3)/4+1/8=(2m-5)/8,
    A <= 9(m-2)/8.

It follows that

    a_2 Z-A z_2
      >= (7/8)*(2m-5)/8-[9(m-2)/8]*(1/8)
      = (5m-17)/64.                                 (5)

This is positive already at m=4, where it is 3/64, and increases with m.
For the second signed component, every coordinate in Z is at most 1/2,
so for all m>=3,

    A z_1-a_1 Z >= (m-2)-(m-2)/2=(m-2)/2.           (6)

Every remaining component is D>=3/4. Thus the anchor projection and all
components of its normal are certified on the entire product box.

## 4. Every ordinary three-coordinate normal

For 1<=j<m use rows (0,j,j+1), with base observations (1,1,0).
The relevant ranges are

    a_0 in [3,5],
    a_j,a_(j+1) in [7/8,9/8],
    z_0 in [7/8,1],
    z_j in [1,9/8],
    z_(j+1) in [0,1/8].

For n=a_I cross z_I the signs are (-,+,+), with bounds

    -n_0 = a_(j+1) z_j-a_j z_(j+1)
          >= 7/8-(9/8)(1/8)=47/64,

     n_1 = a_(j+1) z_0-a_0 z_(j+1)
          >= (7/8)^2-5/8=9/64,

     n_2 = a_0 z_j-a_j z_0
          >= 3-9/8=15/8.                            (7)

These use the global root bound [3,5], so they include m=3 and do not
depend on the stronger bound (1).

## 5. The closing column in both parities

Use rows (0,1,m), with base observations (1,c,1). The anchor ranges are

    a_0 in [3,5],  a_1 in [7/8,1],  a_m in [1,9/8].

For odd m, c>=8 and the signs are (-,-,+). The plus column has

    z_0 in [7/8,1],  z_1 in [c-1/8,c],  z_m in [1,9/8].

The signed components satisfy

    -n_0 >= c-1/8-9/8=c-5/4,
    -n_1 >= 3-9/8=15/8,
     n_2 >= 3(c-1/8)-1=3c-11/8.                    (8)

For even m, c<=-9 and the signs are (+,-,-). Here

    z_0 in [1,9/8],  z_1 in [c-1/8,c],  z_m in [7/8,1].

Taking account of the negative sign of c gives

     n_0 >= (7/8)^2-c=49/64-c,
    -n_1 >= 3(7/8)-(9/8)^2=87/64,
    -n_2 >= 7/8-3c.                                 (9)

All bounds in (8) and (9) are strictly positive. Together, (3)-(9) cover
every normal component for every column pair.

## 6. The complete construction at fixed scale eight

The preceding inequalities are independent of any rank hypothesis.
For a matrix of rank at most two, D>=3/4 forces its column plane to have
dimension two. The projected defining columns are independent, every
normal annihilates its projected plane, and every normal component has
the required strict sign.

The opposed-interval equations therefore force all rational observations
to their exact base values. Projection injectivity then identifies paired
columns. The frozen cycle argument forces the anchor to alpha and determines
the unique rank-two matrix completely.

All nonobserved entries are irrational and thus strictly inside their
eighth-grid intervals. The rational path B(q) from the frozen manuscript
preserves the rational observations and lies inside the same box for all
sufficiently close rational q. Its three-term factorization and nonzero
three-minor (-1)^m f(q) give rank exactly three. Multiplication by eight
preserves rank and fields and changes all interval widths to one with
integer endpoints.

This proves the universal fixed-scale-eight theorem and its inherited exact
field criterion. The endpoint construction requires prime selection and
exact algebraic floors, but no grid-size search.

The existing generator already supports --fixed-scale 8. Its previously
generated degree-two through degree-five reports used exactly this scale.
Those reports are concrete examples of the theorem; the uniform proof is
the analytic argument above. No new generator version, new CI run, change
to either frozen predecessor, or scale-minimality assertion is required.

