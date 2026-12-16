# Complete equal-four-row central-singleton family

Agent 61, 2026-12-14. Author-level companion; independent review pending.

## Theorem and the closed family

Let four rows have common length m>=3 and consecutive overlaps (x,1,z),
where 1<=x,z<=m. Then the original normalized order polynomial
(4m)! Omega(t) is a nonnegative integer sum of degree-4m shift words
with shifts between zero and

    A = width-1 = 4m-x-z-2.

For m=2 the same conclusion holds except at x=z=2, where the exact
minimum cap is 3 instead of A=2. For m=1 the four-cell column has the
classical normalized polynomial t(t+1)(t+2)(t+3) and exact cap 3.
Consequently the repaired bound max(width,height-1) holds for every
equal-four-row diagram with central overlap one.

The [moderate theorem](moderate-outer-pairs-agent61.md) handles both outer
overlaps at most half the row length. The
[half-density theorem](transition-outer-pairs-agent61.md) handles both at
least half. Rotation leaves the strict mixed sector x<m/2<z, which is
proved here. This completes the entire (x,1,z) family, not just another
fixed-density subregion. General central overlap, unequal row lengths,
non-Hessenberg triples, and larger row counts remain separate.

## 1. Retaining the correct positive linear word

Use the exact cut-lattice identity and notation from Section 1 of the
half-density proof. Thus u=m-x, v=m-z, S=2m+u+v,
A=S-2, n=m+u+v-1, d=n+3, and

    F=L S1 S3, D=L T1 T3, G=H S1 S3,
    E1=S1 H V_v, E3=S3 H V_u, I=H V_(u+v).

Retain also the two mixed words

    Y1=L T1 S3, Y3=L S1 T3.

We may enlarge the strict mixed parameter region to
m/2<=u<=m-1, 0<=v<=m/2. For m>=40 this gives

    A>=5m/2-2>=98, A<=7m/2-3.

All coefficients and words are exactly those in the eight-term normalized
determinant identity. With ai=A-(A+1)alphai, its central-cut product is
coefficientwise at least

    A a1 a3 F + A a1 alpha3 wY3 + A a3 alpha1 wY1
      + A gamma w^2D.                                (1)

The useful comparison in this sector is Y3>=G. After canceling S1,
the two words have the respective shift intervals

    Y3/S1: [1,m+v-1],   G/S1: [z,2m-2].

The second interval is the first translated by z-1. Thus the sorted
roots of Y3 dominate those of G. We also have F>=Y3 and G>=E1,E3>=I.

Expanding the remaining three kernels as before, put

    K0=A^2(A+1)beta+(A+1)(A+2)(A+3)epsilon,
    K1=A(3A+4)(delta1+delta3)-A^2 beta.

In this parameter region K1 is positive: delta1+delta3 is at least
1/27+8/125 and beta<=40/158, whereas
3(1/27+8/125)>40/158. The constant and linear negative parts are
therefore bounded by K0G and K1wG respectively. We retain all the
positive terms of (1).

## 2. A twenty-four-root comparison

All roots of G/S1 are at most 6, because z>=m/2 and A<7m/2. The first
twenty-four shifts of Y3/S1 are 1,...,24. Let

    h(A)=6^24/product_{i=1}^{24}(A/i-1).

For all A>=98 there is the coefficientwise bound

    G <= [h(A)+(29/(100A))w]Y3,       A h(A)<1/50.       (2)

Here is the exact finite certificate. Let R_j be the coefficient of w^j
in product_{i=1}^{24}(w+A/i-1). The constant coefficient is covered
exactly by hR_0=6^24. For j=1,...,24 the integer comparisons at A=98 are

    (29/(100A)) R_(j-1) >= binom(24,j)6^(24-j).

They are checked after multiplying by 24!, using
product_{i=1}^{24}((98-i)+iw). The left side, expressed as A^(24-j)
times an elementary symmetric polynomial in 1/i-1/A, is nondecreasing
with A. Also Ah(A) decreases. The base comparisons thus establish the
entire parameter tail. Multiplication by the remaining ordered factors
and by S1 gives (2). The extra degree-25 coefficient is positive.

## 3. Constant and linear reserve by correlated monotonicity

First the exact uniform constants are

    K0/A^3 <= (99/98)(40/158)
                 +(101/98)^3(40/99)^4 <29/100,          (3)
    a1/A >=1-(99/98)(4/9)>11/20,
    a3 >=58/41>7/5.

The epsilon estimate uses m/(A+1)<=40/99. By (1)--(3), paying the
constant kernel K0G spends at most (29/100)(1/50)A^2Y3 from the
constant reserve, and at most (29/100)^2 A^2wY3 from the linear reserve.
Since F>=Y3, the constant reserve left is greater than
(3/4)A^2F.

For the linear reserve the pair weights and the triple-block weights
must be considered together. Put r=u/m in [1/2,1] and s=v/m in [0,1/2],
and define

    a0=(1+r)^(-2), b0=(1+s)^(-2),
    D0=(2+r)^(-3)+(2+s)^(-3),
    c=(149/49)(6400/6399).

We have alpha1<=a0, alpha3>=b0/(1+1/m),
delta1+delta3<=D0/(1-1/(4m^2)), and beta>=1/4. It follows that

    a1 alpha3/A - K1/A^2
      >= (40/41)(1-(99/98)a0)b0 +1/4-cD0.             (4)

The right side increases with r: its first term increases as a0
decreases, and its negative (2+r)^(-3) term also increases.
It therefore suffices to set r=1/2. Put

    p=(40/41)(1-(99/98)(4/9))=1080/2009.

The resulting variable part is p/(1+s)^2-c/(2+s)^3. It decreases on
[0,1/2]. Indeed its derivative is negative whenever

    3c(1+s)^3/(2+s)^4 <2p.

The ratio on the left increases on this interval, since its logarithmic
derivative has the sign of 2-s. Its endpoint value is 216/2500, and the
exact scalar comparison 3c(216/2500)<2p holds. Therefore (4) is at least

    p(4/9)+1/4-c(16/125).

After the linear charge for paying K0G, the remaining exact rational
bound is

    p(4/9)+1/4-c(16/125)-(29/100)^2 >1/100.            (5)

Using G<=Y3 for the linear debt K1wG, equations (4),(5) prove a
remaining positive linear reserve (1/100)A^2wY3. This is a uniform
analytic estimate; the minimum is not inferred from a parameter grid.

## 4. The remaining quadratic kernel is positive

Here a second coefficient comparison is unnecessary. The non-pair
quadratic kernel is

    2A(delta1 E1+delta3 E3)-(11A+18)epsilon I.

The normalization gives

    delta3/epsilon >=(A+4)/m >=5/2,
    delta1/epsilon >=(A+4)/m
       *[1+u/(2m+v+1)]^3 >=(5/2)(7/6)^3.

For the last inequality, u>=m/2, v<=m/2 and m>=40 imply
u/(2m+v+1)>=40/202>1/6. Hence
delta1+delta3>6epsilon. Since E1,E3>=I and A>=98>18, the displayed
quadratic kernel is nonnegative. The positive pair quadratic
A gamma w^2D is fully retained. Also alpha1>=1/4 and
alpha3>2/5, so gamma>1/10. The cubic kernel remains 6epsilon w^3I.

Altogether,

    B(A,w-1)/(N0 mu)
      >=(3/4)A^2F+(1/100)A^2wY3+A gamma w^2D
            +6epsilon w^3I.                         (6)

All comparisons are coefficientwise. The roots of F are at least one,
and F,Y3,D are monic. Thus for the endpoint coefficients
B(t,s)=sum f_j t^(d-j)(t+As)^j,

    f_j>=N0 mu/(100 A^(d-1)) for every j<d;  f_d>=0.   (7)

## 5. Unscaled integer conductor and the complete mass tail

The same signed Euclidean conductor as in the two preceding A61 proofs
gives integer membership when the right side of (7) is at least d(A-1).
For fixed m this sufficient inequality becomes harder when either x or
z decreases. Decreasing x by one multiplies mu by x-1<=m, but increases
A and d by one, so the factor A^(d-1) grows by more than A>m; the
remaining factor d(A-1) also increases. The argument for z is identical.
Thus the single worst corner is x=1,z=ceil(m/2).

The exact checker verifies the conductor at this corner for every
integer 100<=m<2000: **1,900 exact inequalities**, all passing. Here is
an analytic proof covering the remaining infinite tail without a
numerical extrapolation. Put q=11/4. The elementary bound e<q and the
integral bound on log(m!) imply

    (m-1)!>=m^(m-1)q^(-m),
    product_{h=x}^{m-1}h=(m-1)!/(x-1)!>=m^u q^(-m).

Also product_{h=z}^{m-1}h>=(m/2)^v. Consequently

    mu>=m^(m+u+v-1)q^(-2m)2^(-v).

Combining N0>=256^m/(4m+1)^3, A<=7m/2, u<=m and v<=m/2 gives

    N0 mu/(100 A^(d-1))
      >= [16384/(5929 sqrt(7))]^m /[350m^2(4m+1)^3]
      > (26/25)^m/[350m^2(4m+1)^3].                  (8)

The strict comparison of the two exponential bases is the exact integer
inequality (16384*25)^2>7(5929*26)^2. The factorial estimate needs only
e<11/4; for instance sum_{n=0}^4 1/n! plus the geometric upper bound
1/100 for the remaining tail is already below 11/4.

We have d(A-1)<10m^2. The exact inequality

    26^m>=3500*25^m*m^4(4m+1)^3

holds at m=2000 and persists because ((m+1)/m)^7<26/25 there and for
all larger m. This proves the unscaled integer conductor for every
m>=2000. Together with the 1,900 corner checks it covers every m>=100.

## 6. Exact bounded remainder and the full conclusion

[MixedOuterPairs61.py](../sims/MixedOuterPairs61.py) checks every exact
scalar inequality above, all 24 initial root comparisons, the mass-tail
base/ratio, and the finite parameter remainder. Its inputs and decisions
are standard-library integer or rational arithmetic.

- For 3<=m<40, all **4,940 strict mixed cases** x<m/2<z pass exact
  signed Euclidean carry.
- For 40<=m<100, **75,757 cases** pass the sufficient conductor mass
  inequality directly. The remaining **153 cases** all pass signed
  Euclidean carry.
- Every direct carry is separately reconstructed against two literal
  Kreweras determinant evaluations at t=2,4, giving **10,186 successful
  determinant comparisons**. Carry nonnegativity and the exact carry
  identity, rather than these two evaluations alone, are the finite
  certificates.
- The 1,900 corner checks and the analytic tail prove the entire
  remaining parameter region. Selected large shapes separately verify
  the endpoint lower bound (7) as diagnostics.

Reattach the common positive word H_m H_x H_z and the initial t. All
their shifts are at most m-1<=A. This proves the mixed sector for the
original normalization (4m)!, with no scalar multiplier. With the
moderate and half-density theorems, it establishes the complete
equal-four-row (x,1,z) theorem stated above. No original-conjecture
solution count changes; the new complete companion is awaiting
independent review.
