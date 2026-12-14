# A uniform two-parameter non-Hessenberg family

Agent 61, 2026-12-14. Author-level companion; independent review pending.

## Theorem

Let r>=2 and m>=320r be integers. The equal-four-row skew diagram
with adjacent overlaps (r,m,r) has a nonnegative integer shift-word
representation of (4m)! Omega(t) at cap

    A=3m-2r-1=width-1.

No additional scalar multiplication is used. Unlike a result for a
fixed small outer overlap, this theorem allows r to grow with m. The
cases r=2 and r=3 have stronger complete companions; the present
theorem supplies a uniform infinite region for every larger r.
It does not settle the region m<320r.

The main new ingredient is a coefficient comparison using only a lower
bound on every root and the first two elementary symmetric sums. It
replaces the fixed-size root certificates in the small-r proofs.

## 1. A general unequal-degree word comparison

Let N>=2 and let a_1,...,a_N>=12. Write
F(w)=product_i(w+a_i), and denote its elementary symmetric sums by e_k.
Assume e_1>=3A and e_2>=5A^2. Then

    F(w)>=3A(w+2)^(N-1),
    (w+2)^(N-1)<=[h+w/(5A^2)]F(w),
    h=2^(N-1)/e_N,                                (1)

coefficientwise.

For the first comparison, double counting distinguished elements of a
k-subset gives

    k e_k=sum_i a_i e_(k-1)(all roots except i)
      >=e_1 binom(N-1,k-1)12^(k-1).

Since 2^(k-1)>=k for k>=1, even the weaker lower root bound four
would imply
e_k>=3A binom(N-1,k-1)2^(k-1). This is precisely the required
coefficient for 1<=k<=N.

For the second comparison, the constant term is exact by definition of
h. For the other coefficients, distinguish a pair in a (k+1)-subset:

    binom(k+1,2)e_(k+1)
      >=e_2 binom(N-2,k-1)12^(k-1), 1<=k<=N-1.

Here binom(N-2,k-1)/binom(N-1,k-1)=(N-k)/(N-1)>=1/k.
Also

    6^(k-1)>=k^2(k+1)/2, k>=1.                    (2)

This follows by induction from the equality at k=1 and
6k^2(k+1)-(k+1)^2(k+2)=(k+1)(k-1)(5k+2)>=0.
These facts imply
e_(k+1)>=5A^2 binom(N-1,k-1)2^(k-1), proving (1).

## 2. A root block uniform in r and m

Put L[i,j]=product_{h=i}^j(w+(A-h)/h), and define

    L=L[1,1]L[r,m-1], H=L[m,2m-r-1],
    F=L^2, G=L H, D=H^2, I=L[m,A].

The degrees are 2m-2r+2,2m-2r+1,2m-2r,2m-2r, respectively.
They are monic with nonnegative coefficients and sorted shifts give
D>=I.

Select from L the shifts

    J={1} union {r,r+1,...,64r-1}, N=63r+1,

and select the first N-1 coarse roots of H. This is possible because
m>=320r. Every coarse root is below two. The remaining fine shifts
64r,...,m-1 pair below the remaining coarse shifts
m+63r,...,2m-r-1.

Each selected fine root is at least twelve, because
A>=958r-1>13(64r-1). The six disjoint dyadic intervals
[r,2r-1],...,[32r,64r-1] each contribute at least 1/2 to the sum
of reciprocal shifts. Therefore

    e_1/A=sum_{i in J}1/i-N/A>=4-1/10=39/10.

Here N/A<=1/10 follows directly from 10(63r+1)<=958r-1.
Furthermore

    sum_{i in J}(1/i-1/A)^2<=sum_{i in J}1/i^2<=2.

The last bound uses 1/i^2<=1/[i(i-1)] for i>=2 and its telescoping
sum. Hence

    e_2/A^2>=((39/10)^2-2)/2=1321/200>5.

Apply (1) and reattach the paired remaining roots. It gives

    L>=3AH, H<=[h(A)+w/(5A^2)]L,
    h(A)=2^(N-1)/product_{i in J}(A/i-1).           (3)

We also have A^2h(A)<1/1000. For fixed r, A^2h(A) decreases for
A>=958r-1: write it as
2^(N-1)A^(2-N)/product_i(1/i-1/A). At the lower endpoint every
root is at least twelve, so

    A^2h(A)<=(958r)^2/[2*6^(63r+1)].

The right side is below 1/1000 at r=2 and decreases for integer
r>=2, since its consecutive ratio is at most (3/2)^2/6^63<1.
Both numerical comparisons are exact integer/rational checks.

Consequently

    G<=F/(3A), D<=G/(3A), I<=D,
    G<=[h(A)+w/(5A^2)]F.                            (4)

## 3. Exact determinant for arbitrary r

The row endpoints are
lambda=(3m-2r,2m-r,2m-r,m),
mu=(2m-2r,m-r,m-r,0).
Let K=product_{h=2}^{r-1}(t+hs), with empty product one. The order
determinant has the same sparse matrix as in the two preceding
full-middle proofs, with

    a=t H_m/m!,
    b=t(t-s)H_(2m-r)/(2m-r+1)!,
    c=(t-2s)b/(2m-r+2),
    d=t(t-s)(t-2s)(t-3s)H_(3m-2r)/(3m-2r+3)!,
    e=(t+s)K/(r-1)!, h=K/(r-2)!,
    f=(t-s)a/(m+1), g=ma/t.

Its lower-left entry is zero because m>=2r-2. The generic rational
four-term compression yields

    det=a^4(t+ms)/[(m+1)t]
      -2a^2bK Q_b/[(r-1)!(m+1)(2m-r+2)t]
      +b^2K^2[(2m-2r+3)t+(2m+r)s]^2/
                                  [((r-1)!)^2(2m-r+2)^2]
      -adK^2 Q_d/[((r-1)!)^2(m+1)t],              (5)

where

    Q_b=u t^2+v ts+2m(m+1)s^2,
    u=m^2-2mr+4m+r^2-3r+3,
    v=3m^2-mr+5m-r^2+2,
    Q_d=p t^2+q ts+m(m+1)s^2,
    p=m^2-2mr+3m+r^2-4r+3,
    q=2m^2-2mr+4m-r^2+1.

Every original permutation term contains the common word
C=t H_m^2K^2. Its factorial multiplier becomes an integer after
multiplication by (4m)!. Thus B=(4m)!det/C is an integral homogeneous
polynomial of degree d0=2m-2r+5.

Set

    N0=(4m)!/(m!)^4,
    mu=(m-1)!^2/((r-1)!)^2, R=N0 mu/(m+1),
    beta=2m^2/[(2m-r)(2m-r+1)(2m-r+2)],
    gamma=(m+1)beta^2/4,
    epsilon=m^3/[(3m-2r)(3m-2r+1)(3m-2r+2)(3m-2r+3)].

Let a0=A+1,b0=A+2,c0=A+3. If Q_b(A,w-1)=sum q_iw^i,
Q_d(A,w-1)=sum r_iw^i, and
ell0=(2m-2r+3)A-(2m+r), ell1=2m+r, then

    B(A,w-1)/R=A^2(A-m+mw)F
      -beta A(a0-w)(sum q_iw^i)G
      +gamma A(a0-w)^2(ell0+ell1w)^2D
      -epsilon(a0-w)(b0-2w)(c0-3w)(sum r_iw^i)I.    (6)

## 4. Uniform kernel estimates

Write delta=1/320. We have r/m<=delta, m>=640 and A>=1915.
The multiplier bounds are again
1/(4m)<=beta<13/(50m), gamma<9/(500m), epsilon<3/(200m).
For their upper bounds use

    m beta<=2/(2-delta)^3<13/50,
    m gamma<=(641/640)(13/50)^2/4<9/500,
    m epsilon<=1/(3-2delta)^4<3/200.

The same q_i,r_i bounds used in the full-middle-two proof hold here:

    q0<=(101/100)m^2A^2, q1<=(31/10)m^2A,
    2m^2<=q2<=(21/10)m^2,
    q1-a0q2>=(9/10)m^2A,
    (9/10)m^2A^2<=r0<=(101/100)m^2A^2,
    0<r1<=2m^2A, m^2<=r2<=(21/20)m^2,
    0<ell0<=2mA, ell1<=(21/10)m.

For completeness, the coefficient comparisons underlying these bounds
are explicit. Relative to r=2,

    u-u_2=(r-2)(r-2m-1)<=0,
    v-v_2=-(r-2)(m+r+2)<=0,
    p-p_2=(r-2)(r-2m-2)<=0,
    q-q_2=-(r-2)(2m+r+2)<=0.

Their lower bounds are
u,p>=(1-2delta)m^2,
v>=(3-delta-delta^2)m^2,
q>=(2-2delta-delta^2)m^2.
In particular,

    (q1-a0q2)/(m^2A)
       >=1-delta-delta^2-6(641/640)/1915>9/10,
    r0/(m^2A^2)>=1-2delta-2/1915>9/10.

These estimates also prove positivity of every remaining q_i,r_i and
ell0. The elementary upper bounds follow by dropping negative terms
and using m>=640,A>=1915; the checker records all needed rational
margins.

The enlarged squared-kernel coefficient satisfies

    a0ell1-ell0=(3r-3)A+4m+2r<=3rA,               (7)

because 3A-(4m+2r)=5m-8r-3>0. Its cubic debt in (6) is therefore
at most (3/10)rA^2w^3D. Its quadratic debt remains at most
(4/25)mA^3w^2D.

The fourth-term quartic is positive uniformly:

    6r1-(11A+18)r2
      =A[m^2-12mr+13m-6r^2+6]-30m(m+1)
      >=m^2A[1-12delta-6delta^2-30(641/640)/1915]>0.

Its linear and quintic coefficients are positive for the same direct
reasons as before. The other debts are bounded by

    constant: (27/100+3/500)mA^4G<(7/25)mA^4G,
    linear: (83/100)mA^3wG,
    quadratic: (4/25)mA^3w^2D+(19/100)mA^3w^2I,
    cubic: (3/10)rA^2w^3D+(17/50)mA^2w^3I.

The second term supplies positive reserves
(9/40)mA^2w^2G and (1/2)mA w^3G.
Use (4) to pay the constant and linear debts exactly as in the
full-middle-two proof. Since m/A<8/23, this leaves
(3/5)A^3F+(3/5)mA^2wF.
The quadratic residue exceeds (1/10)mA^2w^2G. The cubic debt costs
at most

    [(1/10)(r/m)+17/150]mA w^3G
      <=[1/3200+17/150]mA w^3G.

Its residue exceeds (1/3)mA w^3G. We obtain

    B(A,w-1)/R
      >=(3/5)A^3F+(3/5)mA^2wF
        +(1/10)mA^2w^2G+(1/3)mA w^3G
        +6epsilon r2 w^5I.                        (8)

## 5. Original integer normalization

Every root of F is at least one. Its degrees, followed by those of
wF,w^3G,w^5I, cover all endpoint coordinates exactly as in the preceding
two families. Equation (8) gives the conservative bound

    f_j>=N0 mu/(60A^(d0-1)) for every j<d0,
    f_d0>=0.

The remaining mass estimate is uniform in r. Since
(r-1)!=product_{h=2}^{r-1}h<=A^(r-2),

    N0 mu/(60A^(d0-1))
      >=N0 (m-1)!^2/(60A^(2m))
       >3^m/[60m^2(4m+1)^3].                       (9)

The last inequality is the elementary factorial/multinomial estimate
proved in the full-middle-two companion, and only uses A<3m.
For r>=2, d0(A-1)<6m^2. The inequality
3^m>=360m^4(4m+1)^3 holds for every m>=40, hence in particular
for all m>=320r. Thus the endpoint reserve exceeds d0(A-1).

The [unscaled signed-carry conductor](signed-carry-conductor-agent61.md)
now gives a nonnegative integer decomposition of B with shifts 0,1,A.
Reattaching C adds only shifts at most m-1, all allowed by A. This
proves the theorem without any extra normalization.

The exact checker verifies the generic quadratic compression identities
symbolically, every rational base inequality, and independent complete
quotient identities for several r>3 shapes. Those checks support the
algebra and the finite constants; the uniform proof in r and m is the
argument above. The theorem remains an author-level companion pending
independent review and does not change the original-problem counter.
