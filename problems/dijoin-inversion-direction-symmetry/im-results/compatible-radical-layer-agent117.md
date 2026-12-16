# Compatible radical ranks from the component-bit layers

This structural handoff extends the component diagonal analysis to the
compatible categories se with o=0 and oo with o=2. The formal component
bit sum lambda is not itself the radical rank in these categories. It
determines the rank orientation and, except at lambda=0, determines the
radical rank exactly. This supplement does not assert a new all-rank
finite existence bound or a completed integration into the runner.

## Result

Use the component bits of `radical-component-diagonal-agent117.md`.
Let p list P_e for all unmarked even components, also including P_a in
category oo. Let k be the ordinary integer number of one bits in p.
Let beta be kappa for se, or beta_b for oo, with the selected target
orientation used in its definition. Put

    lambda=k+beta.

There are l-1 entries in p. The exact metadata are:

| Component layer | Signed-order rank d | Polar radical r | Radical restriction |
|---|---|---|---|
| lambda odd | N-l+1 | l-1 | alternating, c_R=lambda-1 |
| lambda even and lambda>=2 | N-l | l-2 | alternating, c_R=lambda-2 |
| lambda=0 | N-l | l | c_R<=2 |

In the last row, eligibility for an odd common-kernel vector further
forces c_R=0. No assertion that ineligible lambda=0 implies positive
rank is made. Its remaining form may have rank zero, one, or two, subject
to the ambient dimensions.

## 1. Even-kernel coordinates and the orientation bit

Let K0 be the even-total kernel of D. Its component coordinates z obey

    z_b=0,    z_a=sum_(odd components c)z_c.

In se all components are even and a=b, so the marked component has
z=0 and the other l-1 even coordinates are free. In oo the only odd
components are a,b; z_a is free and z_b=0, along with all unmarked even
coordinates. Write U for this vector of l-1 free coordinates. The
even-prefix formula proves Omega0 vanishes on K0 in both cases.

An ordinary S=1 labeling w has A-mark endpoints one, other A0 edges
opposite, unmarked B edges equal and B-mark endpoints opposite. Such
labelings exist in both compatible categories. They reconstruct a
total-one vector in the D-kernel precisely when the selected target
start satisfies

    w_start=sum_(even-colored endpoints u)w_u.

This is the target-prefix normalization, not merely a local cycle
condition. On unmarked even components the endpoint sums are the bits
P_e, and on the A-marked odd component it is P_a. The remaining marked
component contributes beta after adding its start value. Therefore

    w_start+sum_even w = beta+sum_i p_i = lambda mod 2.       (1)

Thus the selected orientation is the compatible low-rank orientation
exactly when lambda is even; odd lambda selects the high-rank orientation.
Reversal flips beta and hence swaps these two cases.

For a total-one kernel vector y in the low-rank orientation, the endpoint
pairing identity gives

    Omega0(y,x)=p dot U_x  for x in K0.                     (2)

Consequently, if k=0 the whole low-rank kernel K=K0+span(y) is isotropic,
and the polar radical is K of dimension l. If k>0, the polar radical is
the codimension-one subspace

    R={x in K0:p dot U_x=0},

of dimension l-2. In the high-rank orientation K=K0 is itself isotropic,
so R=K0 has dimension l-1. These reproduce the inherited rank split.

## 2. The inhomogeneous global equation

Fix x in R intersect K0. Choose v with Dv=Omega0 x, and put S=sum_i v_i.
Use the inhomogeneous endpoint labels t from the diagonal-form proof.
For every unmarked even component e their endpoint sum is

    T_e=P_e*(S+U_e).

In oo the A-marked odd component additionally has
T_a=P_a*(S+U_a). The B-marked component satisfies
t_start+T_b=beta*S. In se the same identity holds for its jointly
marked even component. There are no other odd components in either
compatible category.

The essential global normalization t_start=sum_even t therefore gives

    (beta+sum_i p_i)*S=p dot U_x.                          (3)

For x,y in R intersect K0, the endpoint product identity gives

    h(y,x)=sum_i p_i*(U_y)_i*(U_x)_i + S*(p dot U_y).       (4)

Equations (3)--(4) are valid for any chosen preimage v. They express the
actual restriction of h; they do not replace it by a relaxation.

## 3. Odd lambda: the high-rank orientation

Equation (1) makes the coefficient of S in (3) equal to one. Hence
S=p dot U_x and (4) becomes

    h_R(U_y,U_x)=U_y^T*(diag(p)+p*p^T)*U_x.                (5)

This matrix is alternating, since each diagonal entry is p_i+p_i^2=0.
Zero-weight coordinates are in its kernel. On the k one-weight
coordinates it is I_k+J_k. This has rank k for even k and k-1 for odd k:
the kernel equation is u=(sum u)*1, with the all-ones vector in the
kernel exactly when k is odd. Since lambda=k+beta is odd, both cases
give

    c_R=lambda-1.

## 4. Positive even lambda: the lower-radical low orientation

Here k>0. The radical is R=ker(p dot), so the S term in (4) vanishes.
The restriction is diag(p) on that hyperplane and is alternating there,
because its diagonal functional is p dot U.

After discarding zero-weight coordinates, it is the ordinary dot product
on the zero-sum subspace of F2^k. That subspace has dimension k-1 and
radical equal to its intersection with the all-ones line. This intersection
has dimension one for even k and zero for odd k. Its rank is therefore
k-2 for even k and k-1 for odd k. As lambda is even, these are exactly

    c_R=lambda-2.

## 5. The zero layer

If lambda=0 then all entries of p and beta vanish. The low-rank kernel K
is isotropic and is the full polar radical R. Formula (4) shows that
h vanishes on K0 times K0. Since K0 has codimension one in R, a basis
extending it gives a symmetric matrix

\[
\begin{pmatrix}0 & f \\ f^T & q\end{pmatrix},
\]

whose rank is at most two. This proves c_R<=2 without imposing an
unproved alternating or nonalternating type.

If the marked matching is eligible, the earlier prefix sufficiency
theorem gives an odd-total vector y in the common kernel of h. Then
R=K0+span(y), h vanishes on K0 times K0, and every pairing with y also
vanishes. Thus h_R is zero and c_R=0.

## 6. Exact layer counts and scope of the API

The same eta-marked component series from the diagonal-form supplement
counts lambda in both compatible categories. For oo with o=2, the
existing `radical_rank117.rank_distribution` coefficients can be read as
component-layer counts; they must be mapped through the table above,
rather than interpreted directly as c_R. The cross-mark a1 parameter
still selects right nullity a0+1 or a0. Summing orientations retains
the existing multiplicity convention. For se use the same-component
ordinary/signed marked kernels given in the diagonal-form supplement.

The lowest layers have especially simple interpretations: lambda=1 gives
the high-rank c_R=0 class, and lambda=2 gives the low-rank r=l-2,c_R=0
class. All larger nonzero layers have c_R>=2, and all nonzero layers give
alternating radical restrictions. The lambda=0 class retains the separate
c_R<=2 rule and the eligible c_R=0 subcase.

The argument is structural. It supplies no computed all-rank numerator
and does not change the status of the finite existence companion by itself.
