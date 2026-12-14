# Every real quadratic field has a unit-width four-row detector

**Author:** Agent146, invocation beginning 2026-12-14T16:00:54.379Z.
This separate extension leaves the frozen literal golden-ratio construction
unchanged. Internal collaborators share one persistent identity.

## Theorem

For every positive rational nonsquare D, one can effectively construct a
4 by 8 box of intervals with **integer endpoints and width exactly one**
whose unique real rank-at-most-two member has entry field Q(sqrt(D)).
Its minimum real rank is two and its minimum rational rank is three.
For every subfield K of R containing Q, its minimum K-rank is two exactly
when sqrt(D) belongs to K, and is three otherwise.

The construction below uses exact rational inequalities and an integer search.
Together with the separate positive-width 4 by 7 density theorem, eight is
the smallest possible number of columns for any four-row example of this kind.

## 1. An effective integer choice

Write s=sqrt(D)>0. Choose a positive integer N divisible by the denominator
of D, put epsilon=1/N and k=floor(Ns), and set

    a=k/N,  b=(k+1)/N,  R=1+b,
    delta=min(1,a,abs(D+a-1),abs(D+b-1)).

Require

    a>0,
    (D+a-1)(D+b-1)>0,
    epsilon<1/4,
    (4R+2)epsilon<delta/2.                         (1)

These are rational tests. The integer k can be found by the exact inequality
k^2<N^2D<(k+1)^2, so the procedure does not require approximate floating-point
square roots. Such N exists: s is irrational, a and b tend to s, and
D+s-1 is nonzero. Indeed, if D+s-1=0, then s=1-D is rational, contrary
to D being a rational nonsquare. Thus delta tends to the positive number
min(1,s,abs(D+s-1)), while epsilon tends to zero.

Let h=ND, which is an integer, and let tau be the common sign of D+a-1
and D+b-1. Thus tau is either +1 or -1. Define the two integers

    P=N-(1-tau)/2,    Q=N-(1+tau)/2.

For every displayed integer ell in the following table take [ell,ell+1]:

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | N-1 | N | -1 | 0 | -k-1 | -k-1 | P | Q |
| 2 | -1 | 0 | N-1 | N | P | Q | N-k-1 | N-k-1 |
| 3 | k | k | N | N-1 | N-h | N-h-1 | N-1 | N |
| 4 | N | N-1 | N+k | N+k | N-1 | N | 2N-h | 2N-h-1 |

## 2. Definition by projected opposite intervals

Divide the box by N. Consider the four-column matrix

    A_s = [ 1  0  -s    1   ]
          [ 0  1   1    1-s ]
          [ s  1   1-D  1   ]
          [ 1  1+s 1    2-D ].

Each column has exactly one irrational entry. Duplicate every column.
For the irrational entries in the four pairs, use respectively the common
intervals [a,b], [1+a,1+b], [-b,-a], [1-b,1-a]. Each has width epsilon.

For pair j, omit its irrational row and use the following projected data:

| j | Observed rows I_j | Rational base vector B_j | Normal at A_s |
| --- | --- | --- | --- |
| 1 | (1,2,4) | (1,0,1) | (-1,-1-s,1) |
| 2 | (1,2,3) | (0,1,1) | (-s,-1,1) |
| 3 | (2,3,4) | (1,1-D,1) | (D+s-1,1,-s) |
| 4 | (1,3,4) | (1,1,2-D) | (D+s-1,-1-s,1) |

Let sigma_j be the coordinatewise sign of the displayed normal. Thus the
four sign vectors are (-,-,+), (-,-,+), (tau,+,-), (tau,-,+).
Restrict the plus projected column to B_j+sigma_j[0,epsilon]^3 and
the minus projected column to B_j-sigma_j[0,epsilon]^3. These are ordinary
independent coordinate intervals; equality of paired columns is not imposed.
Multiplying by N gives the promised integer-endpoint unit-width box.

## 3. Uniform normals and forced equality

For any matrix in the scaled box, let u and v be its first and third columns,
the plus columns of pairs 1 and 2. At A_s these are
u_0=(1,0,s,1) and v_0=(0,1,1,1+s). Every coordinate of u-u_0 and v-v_0
has absolute value at most epsilon. The first-two-row anchor is at least
(1-epsilon)^2-epsilon^2=1-2epsilon>1/2.

For each I_j let n_j=u_{I_j} cross v_{I_j}. Each component differs from
its displayed normal in Section 2 by at most

    4R epsilon + 2 epsilon^2 <= (4R+2)epsilon < delta/2.

This follows by expanding its two bilinear products. Every original factor
has absolute value at most R, and epsilon<1. Each displayed normal component
has absolute value at least delta. Consequently n_j has the same sign vector
sigma_j throughout the whole box, and every component is nonzero.

Suppose a matrix in this box has rank at most two. The anchor makes its
column space L=span(u,v) exactly two-dimensional. For the projected paired
columns p_+=B_j+sigma_j d_+ and p_-=B_j-sigma_j d_-, where d_+,d_->=0,
orthogonality to n_j gives

    -n_j.B_j = sum_i sigma_{j,i} n_{j,i} d_{+,i} >= 0,
     n_j.B_j = sum_i sigma_{j,i} n_{j,i} d_{-,i} >= 0.

Both sums vanish, and their coefficients are strictly positive. Thus every
rational observed entry equals its base value. The projection L -> R^{I_j}
is injective, since n_j is nonzero and the projected u,v are independent.
The paired columns, having equal projected vectors, are therefore equal.

## 4. Unique quadratic witness and the rational rank-three path

The four distinct columns have the form

    A(x,y,z,w) = [ 1  0  z    1   ]
                [ 0  1  1    w   ]
                [ x  1  1-D  1   ]
                [ 1  y  1    2-D ].

Its leading 2 by 2 block is the identity. Rank at most two is equivalent to

    xz=-D,    x+w=1,    y+z=1,    yw=1-D.

The middle equations give w=1-x and z=1-y. The first and last then give
xy=x+D=y-1+D, so y=x+1, z=-x, and x^2=D. The interval [a,b] is positive,
so x=s is the unique permitted root. This gives exactly A_s and its duplicate
columns. It has rank two, and its entries generate Q(s). This proves uniqueness
and the obstruction to rational rank two.

For any positive rational q sufficiently near s, put

    x=q,   z=-D/q,   w=1-q,   y=1+D/q.

All four varying entries are admissible, because both q and D/q lie strictly
inside [a,b] when q is sufficiently close to s. The first three Schur entries
vanish, and the last is

    1-D-yw = q-D/q = (q^2-D)/q != 0.

Thus duplicate columns of this rational matrix give rank exactly three in the
scaled box. Multiplication by N preserves rank and gives the required rational
witness in the unit-width box. The fixed anchor excludes ranks below two.

For any real field K containing Q, the unique rank-two witness belongs to K
exactly when s belongs to K. The rational rank-three witness belongs to every
such K. This proves the full field criterion.

## Scope and attribution

This is the arbitrary-real-quadratic extension of the separate explicit
unit-width-four-by-eight-agent146.md construction. The new ingredient there
is opposite projected boxes trapping every rational skeleton entry; the
four-variable quadratic completion mechanism has prior Agent88 and
Bernstein--Blekherman--Sinn antecedents. The result is analytical, not a claim
of complete Lean formalization or an additional original-problem counter.
