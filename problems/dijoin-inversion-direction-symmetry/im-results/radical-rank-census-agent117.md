# Exact radical-rank coefficients in incompatible oo classes

This census implements the diagonal-form theorem in
`analytic/radical-component-diagonal-agent117.md`. For category oo with
o>=4, the radical form is diagonal with one bit P_a from the marked
initial odd component, one bit P_e from each even component, and one
orientation-dependent bit beta_b from the marked target odd component.
Its rank c_R is the ordinary integer sum of these bits. Positive rank
is nonalternating. The census below counts that rank exactly, jointly
with inactive count J, right nullity, and the exceptional single-cross
marked component.

## Series and orientation conventions

Use the inherited component series Ce,Co, the pointed series So,To,
and the variables z,x,y,u,v for size, component count, odd component
count, cross-edge count and inactive-component count. Put

    D=(1-(1+u)^2*z^2)*(1-(1-u)^2*z^2),
    R=1-(1-u^2)*z^2,
    Ce^-=-log(R)/2,
    C0=-log(1-z^2)/2,
    C_even(eta)=(Ce+Ce^-)/2+eta*(Ce-Ce^-)/2.

The even-component signed pattern parity distinguishes bit zero from
bit one, so the set series is

    G_eta=exp(x*C_even(eta)+x*y*Co+x*(v-1)*C0).

The unmarked odd components are unrestricted. They do not contribute
individual diagonal bits in the theorem. Inactive even components have
bit zero, so the inactive factor is unchanged.

Write U=u*z/R and T1=u*z/(1-z^2). The A-marked odd component contributes

    A(eta)=(So-U)/2+eta*(So+U)/2.

For a cross target mark, a1=True denotes the even-start/odd-end
orientation, whose right nullity is a0+1 with a0=n-C/2. Its B component
contributes

    B_1(eta)=(To+U)/2+eta*(To-U)/2.

The a1=False orientation has right nullity a0 and swaps the two
coefficients:

    B_0(eta)=(To-U)/2+eta*(To+U)/2.

Thus B_0+B_1=(1+eta)*To when both orientations are counted. For a
noncross mark, both orientations have right nullity a0 and exactly one
has beta_b=0. Their combined component series is

    B_same(eta)=(1+eta)*(So-To).

For the special single-cross B component, the only cross edge is the
marked edge. Its a1=True bit is zero and its a1=False bit is one, so
the corresponding series are T1 and eta*T1. Both orientations together
give (1+eta)*T1.

Multiply G_eta by x^2*y^2*A(eta)*B_kind(eta). Its coefficient, with
normalization (N-1)!, gives exact marked counts. Both marked components
are odd and active, so q=0. No independence of diagonal bits is assumed:
their exact component pattern polynomials are multiplied by labeled-set
decomposition.

## Sparse eta recurrence

Use the common denominator table

    H_eta=exp(x*C_even(eta)+x*y*Co)/(D^2*R^2)
         =D^(-x*(1+eta)/8-2)*R^(-x*(1-eta)/4-2)*exp(x*y*Co).

Its exact differential equation is

    8*D*R*H_eta' =
      (-[(x+16)*R*D'+(2*x+16)*D*R']
       +eta*x*(-R*D'+2*D*R')
       +8*x*y*R*(u+u*z^2-u^3*z^2)) * H_eta.

The eta coefficient at rank c uses the same differential operator as
rank zero, plus the displayed eta term applied to layer c-1. Thus the
integer EGF coefficient layers can be generated successively, without
storing an unrestricted four-dimensional polynomial. Every division by
eight is checked exactly. The marked kernel has eta degree at most two
and denominator 4*D^2*R^2*(1-z^2)^a, with a=0 or 1. Its eta convolution
with H_eta is finite, and every final division by four is exact.

Inactive factorial moments use the same coefficient

    Z_a(2h,j)=(2h)!/(2^h*h!)*[X^j] product_(i=0)^(h-1)(X+2*a+2*i)

as the earlier marked census. Selecting inactive components changes no
eta degree. Descending binomial inversion therefore yields exact rank
coefficients indexed by the actual inactive count J. The implementation
caches the convolution weights and removes zero weights before reading
the coefficient tables.

## APIs and safe integration

`radical_rank117.rank_distribution(N,l,o,C,cR,kind='cross',max_l=32,
a1=None)` returns the exact rank-cR tuple by J. Use category oo, o>=4,
and q=0. For cross and special, a1=True/False fixes a0+1/a0; a1=None
sums both orientations. For same, use None, which counts both
orientations rank by rank. The rank-zero helper `zero_distribution`
retains its previous one-zero-orientation normalization.

For a fixed orientation and J bin, subtract the exact c_R=0 and c_R=1
counts from its original count to obtain the exact c_R>=2 remainder.
For a1=None, use twice the marked matching count as the original total.
Special counts are a joint subset and may be subtracted separately to
retain the common-kernel boundary exception. Positive c_R always uses
the nonalternating radical-form branch. Every refined class remains a
rooted colored matching invariant, so the uniform Hamiltonian completion
cap applies separately.

The implementation supports further eta layers by the same recurrence;
coefficients 0,1,2,3 were compared with direct component-bit counts for all
67,567 marked matchings through N=6, including every absent bin, both
orientations, the special subset, and agreement with the separate
rank-zero implementation. Every check passed. The independent diagonal-
form matrix checks and proof are recorded in the accompanying theorem.
