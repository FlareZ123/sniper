# A uniform scale of sixteen for every algebraic degree

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
This separate analytic note strengthens the effective construction in
every-degree-unit-width-agent146.md, exact Git blob
cc11eff1ccb1d88e60af951e1254424b00bb34e6. That manuscript is unchanged.

## Theorem

In the every-degree family, choose P to be the smallest prime greater than

    B=2^m-m-1,    m=d+1>=3,

and use all the prescribed opposed observations. Every remaining irrational
entry beta can be placed in its fixed grid interval

    [floor(16 beta)/16, (floor(16 beta)+1)/16].

**The fixed scale N=16 works for every degree d>=2.** All necessary anchor
and signed-normal inequalities hold throughout the entire product box,
with the explicit bounds below. Multiplication by sixteen therefore gives
integer endpoints and width exactly one, with the same unique rank-two
witness of exact field degree d and rational minimum rank three.

There is no search for a suitable grid size. Prime selection and the exact
algebraic floor evaluations remain effective finite computations.

## 1. A uniform root interval

Write s=(-1)^m and c=m-sP. The family uses

    F(t)=(t-1)^m+s(ct-1)=(t-1)^m+s(mt-1)-Pt,
    f(t)=F(t)/t.

Its unique root alpha in (2,infinity) is the degree-d generator. There may
be other real roots outside that interval.

Bertrand's theorem states that for every integer n>1 there is a prime
strictly between n and 2n. Applied to B, it gives

    B<P<2B.

For a primary proof, see P. Erdos, "Beweis eines Satzes von Tschebyschef,"
Acta Litt. Sci. Szeged 5 (1932), 194-198, especially the statement on
pp. 197-198:
[original paper](https://users.renyi.hu/~p_erdos/1932-01.pdf).
No sharper prime-distribution estimate is used.

Since P is an integer greater than B, P>=2^m-m. Consequently

    F(3)=2^m+s(3m-1)-3P
         <= -2^(m+1)+3m+s(3m-1).

For odd m this upper bound is 1-2^(m+1)<0. For even m>=4 it is
-2^(m+1)+6m-1<0; the inequality is immediate at m=4 and strengthens
as m increases. Thus F(3)<0.

The upper bound P<2B gives

    F(5)>4^m-10*2^m+10m+10+s(5m-1).

For m>=4, the first two terms equal 2^m(2^m-10)>0, and the remaining
terms are at least 5m+11>0. For m=3, the smallest prime is P=5,
c=8, and F(5)=25>0 directly. By the previously proved uniqueness of
the root above two,

    3<alpha<5.                                      (1)

The grid interval of alpha therefore lies inside [3,5].

## 2. Uniform bounds for the first nonanchor column

In the frozen construction, the first nonanchor column restricted to
rows 1..m is

    (1,0,w_3,...,w_m),
    w_i=(1+(-1)^(i-1)(alpha-1)^(2-i))/alpha.

Put r=alpha-1, so 2<r<4. For i=3, w_3=1/r is strictly between 1/4
and 1/2. For i>=4, the perturbation r^(2-i) is less than 1/4 in
absolute value. Its numerator is therefore strictly between 3/4 and
5/4. Using (1) gives

    3/20<w_i<1/2     for every i>=3.                 (2)

The fixed grid interval of every w_i is contained in [1/8,1/2].
Indeed, 16w_i>12/5 gives floor(16w_i)>=2, while w_i<1/2 gives
floor(16w_i)+1<=8. Thus every actual value z_i allowed by that grid
satisfies these uniform bounds, not only the target value w_i.

## 3. The anchor minor and all components of the long normal

Consider any matrix in the unscaled product box. Let a be column 0+
and z be column 1+. The opposed observation intervals give

    a_1,a_2 in [15/16,1],
    a_i in [1,17/16]                  (i>=3),
    z_1 in [1,17/16],
    z_2 in [0,1/16],
    z_i in [1/8,1/2]                 (i>=3).

Set

    A=sum_{i=3}^m a_i,    Z=sum_{i=3}^m z_i,
    D=a_2 z_1-a_1 z_2,
    N_0=(A z_2-a_2 Z, a_1 Z-A z_1, D,...,D).

The polynomial vector N_0 annihilates both a and z on rows 1..m,
as established by direct expansion in the frozen construction. Its intended
signs are (-,-,+,...,+).

First,

    D >= (15/16)*1-1*(1/16)=7/8.                    (3)

Also A is between m-2 and (17/16)(m-2), while Z is between (m-2)/8
and (m-2)/2. Hence the first two signed components satisfy

    a_2 Z-A z_2
      >= (15/16)*(m-2)/8-(17/16)*(m-2)/16
      = 13(m-2)/256,                               (4)

    A z_1-a_1 Z
      >= (m-2)-(m-2)/2
      = (m-2)/2.                                   (5)

Every remaining signed component is D>=7/8. All bounds are strictly
positive because m>=3. In particular (3) gives both global rank at least
two and injectivity of the pair-zero coordinate projection on any
rank-two column plane.

## 4. Every ordinary three-coordinate normal

For pair j with 1<=j<m, use rows (0,j,j+1). Let z now denote that
pair's plus column. Its observed coordinates and the anchor satisfy

    a_0 in [3,5],
    a_j,a_(j+1) in [15/16,17/16],
    z_0 in [15/16,1],
    z_j in [1,17/16],
    z_(j+1) in [0,1/16].

The cross product n=a_I cross z_I has intended signs (-,+,+).
All three signed components have the following uniform lower bounds:

    -n_0 = a_(j+1) z_j-a_j z_(j+1)
          >= 15/16-(17/16)(1/16)=223/256,

     n_1 = a_(j+1) z_0-a_0 z_(j+1)
          >= (15/16)^2-5/16=145/256,

     n_2 = a_0 z_j-a_j z_0
          >= 3-17/16=31/16.                         (6)

These bounds cover j=1 and j=2 as well as later rows: the common anchor
range [15/16,17/16] contains both types of opposed anchor intervals.

## 5. The closing column, including both parities

The closing pair uses rows (0,1,m), with rational base (1,c,1).
Here

    a_0 in [3,5],  a_1 in [15/16,1],  a_m in [1,17/16].

For odd m, c=m+P>=8 and the normal signs are (-,-,+).
The plus observation intervals are

    z_0 in [15/16,1],  z_1 in [c-1/16,c],  z_m in [1,17/16].

The signed components satisfy

    -n_0 = a_m z_1-a_1 z_m
          >= c-1/16-17/16 = c-9/8,

    -n_1 = a_0 z_m-a_m z_0
          >= 3-17/16 = 31/16,

     n_2 = a_0 z_1-a_1 z_0
          >= 3(c-1/16)-1 = 3c-19/16.                (7)

For even m, c=m-P<=-9. At m=4 this is c=4-13=-9; for even
m>=6 the bound P>2^m-m-1 is already stronger. The signs are (+,-,-),
and the plus observation intervals are

    z_0 in [1,17/16],  z_1 in [c-1/16,c],  z_m in [15/16,1].

Using c<0 when bounding products gives

     n_0 = a_1 z_m-a_m z_1
          >= (15/16)^2-c = 225/256-c,

    -n_1 = a_0 z_m-a_m z_0
          >= 3(15/16)-(17/16)^2 = 431/256,

    -n_2 = a_1 z_0-a_0 z_1
          >= 15/16-3c.                              (8)

Every quantity in (7) and (8) is strictly positive. In particular the
negative sign of c in (8) has been included in the product bounds.

## 6. Consequence for the complete box

Equations (3)-(8) certify every polynomial normal component on the whole
product of the fixed-sixteenth intervals. They depend on no rank assumption
and on no unspecified limiting neighborhood.

If a matrix in this box has rank at most two, (3) makes its column plane
exactly two-dimensional. Every normal annihilates the corresponding projected
plane, and every projection has rank two. For the opposed projections
b+sigma e_+ and b-sigma e_-, with e_+,e_->=0, their two scalar products
give opposite weak inequalities for the same n.b. Since all signed normal
components are strictly positive, both e vectors vanish. Thus every rational
observation is forced exactly, and projection injectivity identifies every
pair of duplicate columns.

The frozen cycle argument then forces the anchor to alpha and determines
the whole rank-two matrix uniquely. Every nonobserved entry is irrational,
so it is strictly inside its sixteenth-grid interval. The rational
rank-three path B(q) consequently enters this fixed box for all sufficiently
close rational q, with nonzero three-minor (-1)^m f(q). Scaling by sixteen
gives the claimed integer-endpoint unit-width detector and preserves its
exact field criterion.

This proves that a single universal scale replaces the growing-grid search
for this specified smallest-prime family. Determining the irrational floors
still uses exact rational root isolation; no floating-point estimate or
unproved rounding step is introduced.

## 7. Executable form and scope

The standard-library generator generate_every_degree146.py supports

    python generate_every_degree146.py 4 --fixed-scale 16 \
      --output every_degree4_scale16_report146.json

In fixed-scale mode it constructs that one grid and independently evaluates
all interval-normal bounds. It rejects the request if any bound fails;
it does not silently increase the scale. The degree-four report includes
the literal 6 by 12 integer lower-endpoint matrix, the complete rational
witness encoded by its six distinct columns, the exact normal bounds, and
a nonzero three-minor.

The proof above is uniform in degree. The generated degree-four report is
one concrete output, not the basis for extrapolating the theorem. The
original every-degree manuscript remains frozen, and no new original-problem
count or complete Lean formalization is claimed.

