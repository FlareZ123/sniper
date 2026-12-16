# Exact compatible polar-radical census

This supplement determines the remaining polar-radical ambiguity in the
compatible low-rank signed-order classes. It uses the even/odd color
convention of `odd-total-common-bound-agent117.md`: the even color is root
color B, and the odd color is root color A. A0 and B below denote the
two boundary matchings, not color names.

Let N=2n, D be the signed-order perturbation, K=ker D, and Omega0 the
original nondegenerate alternating form. Let l be the number of A0+B
components. In a compatible low-rank class, dim K=l, its even-total
subspace K0 has dimension l-1 and is totally Omega0-isotropic. The two
possible polar radicals are r=l and r=l-2. We give an exact invariant
criterion and an exact marked-matching count for r=l.

## 1. Component criterion

Choose any ordinary S=1 prefix labeling w: the marked A0 endpoints are
one; the other A0 edges have opposite values; unmarked B edges have
equal values; and the marked B edge has opposite values. These xor
equations are consistent exactly in the compatible categories. No
cross-edge zero constraints are imposed. The resulting signed-order
vector in the low-rank orientation is y_i=w_(2i)+w_(2i+1).

For x in K0, let X be its total on the even coordinates, and define its
stub labels z by original prefixes plus X:

    z_(2i)=sum_(j<i)x_j+X,
    z_(2i+1)=sum_(j<=i)x_j+X.

The labels z are constant on every A0+B component. They satisfy

    z_b=0,       z_a=sum_(odd components c) z_c,

where a and b are the A0-mark and B-mark components. In category se
there are no odd components and a=b; in category oo the only odd
components are a and b. In either compatible case the sole independent
constraint is z_b=0. Thus the z_c for c!=b are free coordinates on K0.

For completeness, a direct prefix expansion also gives, for x,x' in K0,

    Omega0(x,x') = sum_(odd components c) z_c*z'_c + X*X'.

In category se the sum is empty and X=X'=0. In category oo the only
odd components are a and b, with z_b=z'_b=0 and X=z_a, X'=z'_a.
The two terms therefore cancel. This verifies the asserted total
isotropy of K0 directly from the same coordinates.

The useful pairing identity is

    Omega0(y,x)=sum_(even-colored endpoints u) z_u*w_u.

Here is an explicit verification. Let P^x_E(i),P^x_O(i) be the strict
even and odd original prefixes, and similarly for y. Since y has total
one, its w values at an even vertex i are p_y(i)+1 and p_y(i)+y_i+1.
Expanding the two endpoint products at every even vertex gives

    sum_even_endpoints z*w
       = X + sum_(i even) [x_i*P^y_O(i)+y_i*P^x_O(i)].

The same-color prefix terms cancel using the product of the even totals.
From the explicit alternating path form,

    Omega0(y,x)
       = sum_(i even)x_i*(Y_O+P^y_O(i))
         +sum_(i odd)x_i*P^y_E(i).

The cross-prefix product identity replaces the last sum by
X*Y_E+sum_(i even)y_i*P^x_O(i). Since Y_E+Y_O=1 and x has equal even
and odd totals X, this is precisely the preceding expression.

For a component c put

    T_c=sum_(even-colored endpoints u in c) w_u.

The pairing identity becomes Omega0(y,x)=sum_c z_c*T_c. The free
coordinates on K0 therefore show

    Omega0(y,K0)=0  <=>  T_c=0 for every c!=b.

Every such component has only unmarked B edges. A noncross B edge
contributes either two equal values or no even endpoint, hence zero.
A cross B edge contributes its common w value. Consequently T_c is
the parity of the cross B edges carrying value one in that component.
For an unmarked even component this parity is unchanged by flipping
all its labels. The A0-mark component, if distinct from b, has fixed
labels. Thus the criterion is independent of every choice.

Since K=K0+span(y) and K0 is isotropic, the restriction Omega0|K has
rank zero when all these T_c vanish and rank two otherwise. Therefore

    r=l    iff every component other than b has T_c=0,
    r=l-2  otherwise.

This is an exact criterion for actual compatible low-rank signed orders.

## 2. Component series for the maximal-radical class

Use the existing variables z,x,y,u,v for size, component count, odd
component count, cross B count and inactive-component count. Put

    D=(1-(1+u)^2*z^2)*(1-(1-u)^2*z^2),
    R=1-(1-u^2)*z^2,
    Ce=-(1/4)log D,
    Ce^-=-(1/2)log R,
    C_r=(Ce+Ce^-)/2,
    G_r=exp(x*C_r).

An unmarked even component has equally many zero and one B positions.
Its ordinary cross-pattern series is Ce, and the series weighted by
(-1)^T_c is Ce^-. Averaging keeps exactly the T_c=0 patterns, proving
C_r. Inactive components have T_c=0 automatically, so their series
remains C0=-(1/2)log(1-z^2). Marking them multiplies G_r by
exp(x(v-1)C0), exactly as before.

Write So=Dz Co and To=u*dCo/du for the inherited odd pointed series.
The signed A0-pointed odd series is -u*z/R. For category oo the
A0-mark component must have T_a=0, so its allowed kernel is

    A_r=(So-u*z/R)/2.

The B-mark component is unconstrained. Its usual kernels are So-To for
a noncross mark, To for a cross mark, and T1=u*z/(1-z^2) for the
single-cross exceptional subset. Thus the full oo marked kernels are

    x^2*y^2*A_r*(So-To),
    x^2*y^2*A_r*To,
    x^2*y^2*A_r*T1.

Both marked components are odd and active, hence q=0.

For category se, both marks lie in the same component b, which is
excluded from the parity constraints. Its marked kernels, including
the inactive-mark distinction q, are exactly the original typed
kernels of `marked_inactive117.py`. Only the unmarked component set
series is changed from G to G_r.

## 3. Joint right-nullity orientation

For a cross mark, the parity identifying the low-a0+1 orientation is
the sum of the cross-edge w parities over all components, with the
marked B edge omitted. In the maximal-radical class every component
other than b already contributes zero. Therefore only the B-mark
component remains.

In category oo its signed cross-pointed series is u*z/R. The joint
maximal-radical and low-a0+1 kernel is consequently

    x^2*y^2 * (So-u*z/R)/2 * (To+u*z/R)/2.

For the special B-mark component there is no other cross edge, so its
parity is automatically zero. Every maximal-radical special object
therefore belongs to low-a0+1.

In category se, average the ordinary cross two-mark kernel with its
signed counterpart -2*x*u^2*z^2/R^2. The same average gives the exact
maximal-radical and low-a0+1 intersection. Its marked component is
active, so q=0.

Eligibility for an odd common extension forces every unmarked cross
edge to have value zero. It is therefore contained in the maximal-
radical class. For cross marks it is also contained in low-a0+1,
as already proved in the prefix supplement. No additional census is
needed for these intersections.

## 4. Integer recurrence and public API

The common table uses

    H_r=G_r/(D^2*R^2)=D^(-x/8-2)*R^(-x/4-2).

Its exact differential equation is

    8*D*R*H_r'=-[(x+16)*R*D'+(2*x+16)*D*R']*H_r.

Equating EGF coefficients generates H_(r,M)=M![z^M]H_r as sparse
integer polynomials in x and u. All divisions by eight are checked
exactly. The marked kernels have common denominator
4*D^2*R^2*(1-z^2)^a, with a=0,1,2. Their finite numerators are assembled
from the inherited D,So,To polynomials and R. Final divisibility by four
is also checked exactly.

The inactive factorial-moment convolution and descending binomial
inversion are unchanged from the other two marked censuses. Thus the
implementation returns exact counts by J, without any sampling,
realizability guess, asymptotic approximation or independence assumption.

The public function is

    radical_full_distribution(N,l,cat,C,q,kind='cross',max_l=32,
                              low_a1=False).

Use se only with o=0 and oo only with o=2. `same` means a noncross B
mark, `cross` a cross B mark, and `special` the single-cross exceptional
subset. Setting low_a1=True additionally intersects the favored
right-nullity orientation and is used only with cross or special.
Every returned tuple is indexed by inactive count J. The corresponding
high-rank orientation always has r=l-1; the census here classifies the
low-rank orientation.

For a fixed cross J bin let T be its total, F its low-a0+1 count, R0
its maximal-radical count and U their intersection. The exact four
capacities are

    (r=l,   a=a0+1): U,
    (r=l,   a=a0):   R0-U,
    (r=l-2, a=a0+1): F-U,
    (r=l-2, a=a0):   T-F-R0+U.

The same construction applies to the special subset, where its
maximal-radical count already equals U. The eligible and eligible-
special counts are contained in the first cell. All these statistics
are invariants of the rooted colored matching, so the existing uniform
Hamiltonian completion cap can be applied to every refined cell.

## 5. Independent checks

The matrix-based test checks the component criterion against actual
polar ranks for every compatible low-rank signed order at N=2,4,6:
12,619 cases, all passing. The separate matching test solves endpoint
xor equations, computes each component's even-endpoint parity directly,
and checks the exact census for all 67,567 marked matchings through N=6.
It finds 27,760 maximal-radical objects. Every absent J/q bin, all
special and favored intersections, and all eligibility containments
pass. These finite checks validate conventions and implementation;
the pairing identity and component-series argument prove the formulas
in every dimension.
