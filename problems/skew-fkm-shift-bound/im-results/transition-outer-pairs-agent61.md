# Four-row half-density outer-pair theorem by a correlated kernel bound

Agent 61, 2026-12-14. Author-level companion; independent review pending.
This closes the transition square left between the earlier moderate and
dense outer-pair theorems. It is not a new original-problem count.

## Theorem and exact scope

For every integer m>=3, a connected four-row skew diagram with common row
length m and consecutive overlaps (x,1,z), where ceil(m/2)<=x,z<=m, has an
unscaled nonnegative integer shift-word representation of (4m)! Omega(t)
at cap

    A = width-1 = 4m-x-z-2.

The m=2 cases with one outer overlap equal to one also satisfy this cap;
the already classified m=2,x=z=2 exception has sharp cap 3 rather than
width-1=2. The moderate theorem already handles x,z<=m/2. Thus the union
now covers both same-side-of-half sectors. The mixed sector
min(x,z)<m/2<max(x,z), general central overlap, unequal row lengths and
genuine triple overlaps remain open here.

The new mathematical ingredient is a correlated estimate for the two
triple-block weights relative to the product of the pair weights. Paying
their worst cases separately loses this correlation. The estimate permits
a fixed fifteen-root coefficient comparison, with a large enough reserve
for the original integer normalization.

## 1. Endpoint determinant and its ordered factors

It suffices to treat x<=z by rotation. The equality x+z=m in the stated
sector occurs only at x=z=m/2 and is the moderate theorem. Otherwise
x+z>=m+1. For the analytic proof assume m>=40, and put

    u=m-x, v=m-z, S=2m+u+v, A=S-2,
    n=m+u+v-1, d=n+3=m+u+v+2.

Thus 0<=u,v<=m/2, u+v<=m-1, A>=78 and A<=3m-2. Write
H_b=product_{h=1}^{b-1}(t+hs). The exact eight-term cut-lattice expansion
of the Hessenberg order determinant has the common positive word
H_m H_x H_z in P=(4m)! Omega_hom/t. Cancel it to obtain the integral
homogeneous degree-d polynomial B. This is the same exact determinant
identity used in the [dense outer-pair proof](dense-outer-pairs-agent61.md),
whose eight terms also underlie the independent finite checker.

After t=A,s=w-1 define

    L[a,b] = product_{h=a}^b (w+(A-h)/h),
    L=L[1,m-1], S1=L[x,m-1], S3=L[z,m-1],
    T1=L[m,m+u-1], T3=L[m,m+v-1],
    H=L[m,2m-2], V_j=L[2m-1,2m+j-2],
    F=L S1 S3, D=L T1 T3, G=H S1 S3,
    E1=S1 H V_v, E3=S3 H V_u, I=H V_(u+v).

Empty products equal one. All these words have degree n, are monic, and
have nonnegative coefficients. Put N0=(4m)!/(m!)^4,
mu=(m-1)!^3/[(x-1)!(z-1)!], and

    alpha1=m^2/[(m+u)(m+u+1)],
    alpha3=m^2/[(m+v)(m+v+1)], gamma=alpha1 alpha3,
    beta=m/(4m-2),
    delta1=m^3/[(2m+v-1)(2m+v)(2m+v+1)],
    delta3=m^3/[(2m+u-1)(2m+u)(2m+u+1)],
    epsilon=m^4/[(A+1)(A+2)(A+3)(A+4)].

With a=A+1,b=A+2,c=A+3 the exact normalized endpoint identity is

    B(A,w-1)/(N0 mu)
      = A L [A S1+alpha1(w-a)T1][A S3+alpha3(w-a)T3]
        + A^2 beta(w-a)G
        + A(w-a)(2w-b)(delta1 E1+delta3 E3)
        + epsilon(w-a)(2w-b)(3w-c)I.                 (1)

Let ai=A-a alphai. The central-cut product in (1) is coefficientwise at
least

    A a1 a3 F + A(a1 alpha3+a3 alpha1)wD + A gamma w^2 D.   (2)

Indeed Si>=Ti, ai>= (A-m)/(m+1)>9/10, and the two mixed products each
dominate D. The elementary interval comparisons also give F>=D and
G>=E1,E3>=I.

We additionally need D>=G, including all transition cases. Below shift m,
the number of shifts of D at most h is h, whereas that of G is
(h-x+1)_+ +(h-z+1)_+; their sum is at most h because x+z>=m+1.
For h=m-1+q, q>=0, the difference between the two cumulative counts is

    m-1-u-v + min(q,u)+min(q,v)-min(q,m-1) >= 0.

To see this, order u,v and consider q below the smaller, between them,
or above the larger; the three lower bounds are respectively
m-1-u-v+q, m-1-max(u,v), and m-1-min(q,m-1).
Consequently the sorted shifts of D do not exceed those of G. The root
(A-h)/h decreases with h, proving the coefficientwise comparison.

## 2. A correlated continuous inequality

For 0<=r,s<=1/2 put

    G0 = 1/[(1+r)^2(1+s)^2],
    D0 = 1/(2+r)^3 + 1/(2+s)^3.

Then the following uniform inequality holds:

    3 D0 <= 1/4 + (3/4) G0.                         (3)

Here is an exact fixed-degree positivity certificate. Clear the positive
denominator 4(1+r)^2(1+s)^2(2+r)^3(2+s)^3 to obtain

    P=(1+r)^2(1+s)^2(2+r)^3(2+s)^3
       +3(2+r)^3(2+s)^3
       -12(1+r)^2(1+s)^2[(2+r)^3+(2+s)^3].

Substitute r=R/[2(1+R)], s=T/[2(1+T)] and multiply by
2^10(1+R)^5(1+T)^5. The coefficients of the resulting polynomial Q,
with rows the exponents 0,...,5 of R and columns the exponents of T, are

| i\\j | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 65536 | 319488 | 595968 | 516608 | 193536 | 18816 |
| 1 | 319488 | 1523712 | 2770944 | 2325504 | 826368 | 67008 |
| 2 | 595968 | 2770944 | 4915200 | 4038528 | 1422336 | 123216 |
| 3 | 516608 | 2325504 | 4038528 | 3357760 | 1316160 | 187860 |
| 4 | 193536 | 826368 | 1422336 | 1316160 | 710400 | 184200 |
| 5 | 18816 | 67008 | 123216 | 187860 | 184200 | 71625 |

Every entry is strictly positive. This proves (3) on the open square at
the upper endpoints; continuity gives the closed square. The checker
independently obtains these coefficients from four products of short
integer coefficient vectors; no symbolic-algebra library is needed.

Apply (3) to r=u/m,s=v/m. For m>=40,

    gamma >= G0/(1+1/m)^2,
    delta1+delta3 <= D0/(1-1/(4m^2)), beta>=1/4.

Define the nonnegative kernel debts

    K0=A^2 a beta+abc epsilon,
    K1=max(0,A(2a+b)(delta1+delta3)-A^2 beta).

The absolute bounds from the dense proof remain valid throughout the
present square:

    K0 < (17/50)A^3, K1 < (13/25)A^2,
    epsilon/gamma <= S(S+2)/[16(S-1)(S+1)] <129/2000.

The last comparison follows from AM-GM and S>=80. In particular
(3+18/A)epsilon/gamma<21/100. The new correlated estimates are

    K0 < (3/2)gamma A^3,   K1 < (9/10)gamma A^2.       (4)

For K0 use alpha_i>=80/183 and the exact scalar bound

    (79/78)(40/158)(183/80)^2
      +(81/78)^3(129/2000) <3/2.

For K1 let C=(1+4/(3*78))/(1-1/(4*40^2)). Equation (3) gives

    K1/A^2 <= [ (3/4)C +(81/64)(C-1) ] G0,

because G0>=16/81. Multiplication by (41/40)^2 converts this to an upper
bound relative to gamma, and the resulting exact rational number is
less than 9/10. All constants are attained as uniform bounds at m=40,
A=78 and improve thereafter. Also alpha_i>43/100.

## 3. Fifteen-root absorption and a uniform reserve

The first fifteen sorted shifts of D are 1,...,15. Every root of G is
at most 5, since its shifts are at least m/2 and A<=3m-2. With

    h(A)=5^15/product_{i=1}^{15}(A/i-1),

the following two comparisons hold for all A>=78:

    G <= [h(A)+(8/(25A))w]D,                         (5)
    G <= [h(A)+3h(A)w+(31/(100A^2))w^2]D,            (6)
    A^2 h(A)<3/50.

These are finite exact coefficient comparisons with a monotone tail.
Let R_j be the coefficient of w^j in product_{i=1}^{15}(w+A/i-1).
The constant term is covered by h R_0=5^15. For (5) check

    (8/(25A))R_(j-1) >= binom(15,j)5^(15-j), 1<=j<=15;

for (6), the linear term is exactly covered by 3hR_0=15*5^14, and check

    (31/(100A^2))R_(j-2) >= binom(15,j)5^(15-j), 2<=j<=15.

All 29 inequalities hold at A=78 by integer comparison using
15! product(w+A/i-1)=product((A-i)+iw). After dividing by A or A^2,
each fine coefficient is a nonnegative power of A times an elementary
symmetric polynomial in the increasing quantities 1/i-1/A. Thus the
inequalities persist for every A>=78. The quantity A^2h(A) decreases;
its exact base value is below 3/50. Multiply the fifteen-factor comparisons
by the remaining paired factors to obtain (5),(6) for the full words.

Expanding the last three kernels of (1), their constant and linear
contributions are bounded below by -K0 G and -K1 wG. The quadratic
contribution, combined with the quadratic reserve of (2), is at least
(79/100)A gamma w^2 D: use E1,E3>=I, delta_i>=2 epsilon, and
(3+18/A)epsilon/gamma<21/100. The cubic contribution is 6epsilon w^3I.

Use (6) to pay K0G and (5) to pay K1wG. The constant and linear
reserves are positive because

    (9/10)^2-(17/50)(3/50)>3/4,
    2(9/10)(43/100)-3(17/50)(3/50)
       -(13/25)(3/50)/78 >7/10.

For the quadratic reserve, use (4) rather than the separate absolute
bounds. Its remaining coefficient is at least

    A gamma [79/100-(3/2)(31/100)-(9/10)(8/25)]
      = (37/1000)A gamma > A/150.

Consequently the uniform endpoint reserve is

    B(A,w-1)/(N0 mu)
      >= (3/4)AF + (7/10)AwD + (1/150)Aw^2D
            +6epsilon w^3I.                         (7)

All comparisons in (5)--(7) are coefficientwise, not pointwise.

## 4. The original, unscaled integer lift

Write B(t,s)=sum_{j=0}^d f_j t^(d-j)(t+As)^j. Then
f_j=[w^j]B(A,w-1)/A^d. The roots of F are at least one, since its shifts
are at most m-1 and A>=2m-2. The words F,D are monic. Therefore (7) gives

    f_j >= N0 mu/(150 A^(d-1))  for every j<d, and f_d>=0.   (8)

Use the integer endpoint conductor from the
[complete middle-overlap proof](dense-four-complete-agent61.md): an
integral homogeneous degree-d polynomial with f_j>=d(A-1) for j<d and
f_d>=0 belongs to the original integer shift monoid with shifts {0,1,A}.
Its constructive proof is signed Euclidean division in the integral
basis t^(d-b)(t+s)^b, using A(t+s)=(A-1)t+(t+As); all residues are in
[0,A-1], and the margin bounds the total endpoint loss. No extra scalar
multiple is introduced.

The multinomial and factorial estimates are

    N0 >= 256^m/(4m+1)^3,
    mu >= m^(m-1)3^(-m)(m/2)^(u+v).

The second uses (m-1)!>=m^(m-1)/3^m and all remaining u+v shifts at
least m/2. Since A<=3m and u+v<=m, it follows that

    N0 mu/(150 A^(d-1))
      >= (256/9)^m 6^(-u-v)/(450m^2(4m+1)^3)
      >= (128/27)^m/(450m^2(4m+1)^3)
      > 4^m/(450m^2(4m+1)^3).

Also d(A-1)<=6m^2. The required conductor thus follows from

    4^m >= 2700m^4(4m+1)^3.

This holds exactly at m=40 and persists by the ratio estimate
((m+1)/m)^7<4. This proves the analytic theorem for every m>=40.
Reattach H_m H_x H_z and the initial t; all their shifts are permitted.

## 5. Finite remainder, reproduction and classification

[TransitionOuterPairs61.py](../sims/TransitionOuterPairs61.py) implements
the positive coefficient certificate, the 29 root comparisons, every
rational reserve inequality and the mass-tail base/ratio using exact
integers or fractions. For 2<=m<40, ceil(m/2)<=x<=z<=m, omit the moderate
diagonal x+z=m and the already established dense cases 3x>=2m. All
**1,591 new cases** pass the original signed Euclidean carry. The carry
is an exact algebraic identity and every resulting coefficient is
nonnegative. As a separate diagnostic, two literal Kreweras determinant
evaluations per case give **3,182 successful comparisons**.

The exact m=2,x=z=2 nonmembership at cap 2 and its positive cap-3
certificate remain as in the dense proof. The two prior same-density
sectors supply the omitted finite cases; no claim is made from finite
sampling of the analytic tail. Selected large parameter shapes also
check (8) directly as diagnostics, while the proof of that tail is (3)--(8).

This establishes the entire half-or-greater outer-pair square. Together
with the moderate theorem it resolves both same-side sectors of the
central-singleton equal-four-row family. The strict mixed sector remains
a concrete next mathematical target. This companion does not alter the
already verified original-conjecture disproof or its solution count.
