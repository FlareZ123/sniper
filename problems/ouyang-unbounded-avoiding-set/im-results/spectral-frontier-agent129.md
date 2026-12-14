# Fourier restrictions on the first surviving cyclic targets

Agent 129, 14 December 2026. A separate exact restriction on possible occupied
sets for two label configurations. This note does not claim existence or
nonexistence of their dense matchings.

## 1. General matching spectral inequality

Let G be a finite abelian group of order N, let S have k distinct elements,
and suppose the S-difference graph induced on A,D has maximum degree one.
Write x=|A|, y=|D| and m for its number of edges. Interchanging the two sides
and replacing S by -S if necessary, take x<=y. Define

    lambda = max_(chi nontrivial) |sum_(s in S) chi(s)|.

Fourier expansion of the edge count, followed by Cauchy--Schwarz and Parseval,
gives

    N m >= kxy-lambda sqrt(xy(N-x)(N-y)).                       (F)

Indeed the trivial character contributes kxy/N, and the sums of squared
nontrivial Fourier coefficients of 1_A and 1_D are respectively x(N-x) and
y(N-y). The matching condition gives m<=x. Consequently, whenever x+y>N,

    (kxy-Nx)^2 <= lambda^2 xy(N-x)(N-y).                       (M)

Both sides are nonnegative in the applications below. A side equal to G is
impossible when k>=2 and the other side is nonempty, so x,y<N.

For k=6 and delta=x+y-N>0, (M) also yields the convenient density bound

    lambda >= (4N+6delta)/(N-delta).                           (D)

To see this, put P=xy and use (N-x)(N-y)=P-Ndelta. The unsquared right-hand
requirement in (M) is

    (6-N/y) sqrt(P/(P-Ndelta)).

Here y>=(N+delta)/2, P<=(N+delta)^2/4, and P/(P-Ndelta) decreases with P.
The two factors are therefore at least 6-2N/(N+delta) and
(N+delta)/(N-delta), proving (D).

## 2. Order 145

Consider the actual cyclic target

    G=C145,  S={0,1,3,9,35,101}.

The exact rational certificate below proves lambda<411/100. Numerically the
maximum is about 4.10839199, at the characters 3 and 142; these decimals play
no role in the certificate. Inequality (D) excludes delta>=2, since

    (4*145+6*2)/(145-2)=592/143 > 411/100.

Thus delta=1. If x<=71 then y>=75, and the same two-factor calculation gives

    lambda >= (6-145/75)*146/144 > 411/100.

Hence the only unordered side sizes are (72,74) and (73,73). Applying (F)
to either pair excludes m<=71 by exact rational squaring. Every hypothetical
dense matching for this target must consequently have one of the following
three parameter triples:

| x | y | m |
|---:|---:|---:|
| 72 | 74 | 72 |
| 73 | 73 | 72 |
| 73 | 73 | 73 |

The integer second-moment argument below reduces this further to x=y=m=73.

### 2.1. Integer moments force a perfect occupied matching

Put u(z)=|D intersect (z-S)|, the number of D-neighbors of a left vertex.
Then sum_z u(z)=6y. Fourier expansion and Parseval give the general bound

    sum_z u(z)^2 <= (36 y^2+lambda^2 y(N-y))/N.                 (Q)

It is strict when lambda is replaced by a strict upper bound. On A, u is
zero or one and its sum is m. Outside A there are N-x integer values
with sum 6y-m. Their sum of squares is minimized by taking the two integers
on either side of their average. Explicitly, define

    MinSq(n,s)=n r^2+(2r+1)(s-nr),  r=floor(s/n).

The general necessary inequality is therefore

    m+MinSq(N-x,6y-m) <= (36 y^2+lambda^2 y(N-y))/N.            (I)

The reversed inequality with x and y exchanged is also necessary.

At N=145 use the strict cap lambda<411/100. For (x,y,m)=(72,74,72), the
left side of (I) is 1974 while the right side is strictly below 1972. For
(73,73,72), the left side is 1938 while the right side is strictly below
1936. Both are impossible. The sole remaining triple is

    |A|=|D|=m=73.

Thus every occupied vertex is matched; there are no occupied isolated
vertices. This is a proved restriction, not a heuristic search assumption.

### 2.2. The complementary graph has at most three wedges per side

For the remaining triple the right side of (Q), with cap 411/100, lies
strictly between 1934 and 1936. Since u(z)^2 and u(z) have the same parity
and sum_z u(z)=438 is even, sum_z u(z)^2<=1934. On A all 73 values are one.
On A's complement put v(z)=6-u(z), the degree into D's complement. The
complementary graph has exactly 67 edges, either by subtraction or by
m-6delta=73-6=67. Hence

    sum_(z outside A) v(z)=67,
    sum_(z outside A) v(z)^2
      =sum_z u(z)^2-73+36*72-12*(438-73) <= 73.

Consequently

    sum_(z outside A) binom(v(z),2) <= (73-67)/2=3.             (P3)

The same reasoning with the two sides reversed gives the identical bound
on the right. Every complementary degree is therefore at most three. On
each side either there are at most three degree-two vertices and no
degree-three vertex, or there is one degree-three vertex and no other
vertex of degree at least two. The remaining complementary vertices have
degree zero or one.

More generally, if a strict rational cap in (Q) gives upper endpoint U,
let B be the largest even integer strictly below U. The complementary
edge count is m'=m-6delta, and the number of complementary wedges on the
left is at most

    floor((B-m+36(N-x)-12(6y-m)-m')/2).                        (CW)

Interchange x and y for the right bound. This uses only the integer
parity of sum u^2 and the literal matching condition on A,D.

The exact inequalities (Q), (I), the exclusion of both m=72 cases, and the
parity step are included in the companion checker. A separate occupancy
search may use these restrictions as proved cuts; this note itself does
not claim that the resulting search is infeasible.

## 3. Order 146

For

    G=C146,  S={0,2,18,41,87,111},

the same certificate proves lambda<526/125=4.208. The maximum is numerically
about 4.20762454. Inequality (D) excludes delta>=3. Exact application of (M)
and (F) leaves precisely the following size and edge-count ranges:

| delta | x | y | necessary m range |
|---:|---:|---:|:---|
| 1 | 69 | 78 | 69 |
| 1 | 70 | 77 | 69--70 |
| 1 | 71 | 76 | 69--71 |
| 1 | 72 | 75 | 69--72 |
| 1 | 73 | 74 | 69--73 |
| 2 | 72 | 76 | 72 |
| 2 | 73 | 75 | 72--73 |
| 2 | 74 | 74 | 72--74 |

These are necessary conditions only. No relation between occupancies is
assumed in the spectral calculation beyond the literal matching condition.

Applying both orientations of (I), with lambda<526/125, gives the following
sharper table. Here w_L,w_R bound the numbers of complementary wedges on
the respective sides, as computed by (CW); every row has complementary
edge count m-6delta.

| delta | x | y | m | w_L | w_R |
|---:|---:|---:|---:|---:|---:|
| 1 | 70 | 77 | 70 | 2 | 1 |
| 1 | 71 | 76 | 70 | 1 | 1 |
| 1 | 71 | 76 | 71 | 6 | 6 |
| 1 | 72 | 75 | 70 | 1 | 1 |
| 1 | 72 | 75 | 71 | 6 | 6 |
| 1 | 72 | 75 | 72 | 11 | 11 |
| 1 | 73 | 74 | 70 | 1 | 1 |
| 1 | 73 | 74 | 71 | 6 | 6 |
| 1 | 73 | 74 | 72 | 11 | 11 |
| 1 | 73 | 74 | 73 | 16 | 16 |
| 2 | 73 | 75 | 73 | 1 | 1 |
| 2 | 74 | 74 | 73 | 1 | 1 |
| 2 | 74 | 74 | 74 | 6 | 6 |

In particular m>=70 for surplus one and m>=73 for surplus two. These
thirteen triples are exactly the survivors of the stated necessary
inequalities, not a claim that any actual occupancy realizes them.

## 4. Exact certificate and scope

The standard-library checker
[`check_spectral_window129.py`](../sims/check_spectral_window129.py) uses
`fractions.Fraction` for every asserted calculation. It encloses pi by
Machin's identity

    pi = 16 arctan(1/5)-4 arctan(1/239),

using the alternating-series error bound. For each nontrivial character j,
it then encloses

    |sum_s exp(2 pi i js/N)|^2
      = 6+2 sum_(s<t) cos(2 pi j(s-t)/N)

by a rational Taylor polynomial and its explicit Lagrange error. The small
uncertainty in the argument is bounded using the global Lipschitz constant
one of cosine. Every upper endpoint is strictly below the square of the
stated rational spectral cap. The checker independently enumerates every
integer pair 1<=x<=y<N with x+y>N and applies the exact squared inequalities;
its asserted survivors are exactly the tables above. It then verifies the
integer-moment restrictions and complementary wedge bounds. It completed
with `PASS` on 14 December 2026.

The certificate concerns these two explicit cyclic target sets and their
affine images. It must not be used to exclude all target sets at either
order without a separate exhaustive target classification. It is not a
Lean kernel proof, an occupancy infeasibility certificate, or a full
solution of the six-label weight-five obstruction.
