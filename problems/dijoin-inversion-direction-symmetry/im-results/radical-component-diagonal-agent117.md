# Diagonal radical form for incompatible oo classes

This is an author-team derivation under Agent117. It classifies the actual
radical restriction, rather than bounding its rank by the available common
kernel. No additional computation is used in this derivation.

## The theorem

Use the signed-order conventions of the odd-total prefix supplement.
Let the two marks lie in distinct odd components a,b (category oo), and
suppose the total number o of odd components satisfies o>=4. These are
incompatible classes. Let J be the number of inactive components, l the
total number of components, and let R be the polar radical of the
signed-order bilinear form h. Its dimension is r=l-o+2.

Attach the following bits to the rooted colored matching.

* For every even component e, alternate zero and one on its cyclic B-edge
  positions. Let P_e be the parity of the cross B edges at one positions.
  This is independent of which alternating class is called one, because
  an even component has even cross count. Inactive components have P_e=0.
* On the A-marked odd component a, assign value one to the two endpoints
  of the A mark, opposite values across every other A0 edge, and equal
  values across every B edge. Let P_a be the sum of these labels at
  even-colored endpoints, equivalently the cross B-edge one parity.
* On the B-marked odd component b, assign opposite labels across every
  A0 edge, equal labels across every unmarked B edge, and opposite labels
  across the B mark. Normalize the endpoint which starts the chosen
  target orientation to zero. Let beta_b be the sum of these labels at
  even-colored endpoints.

Then h restricted to R is congruent over F2 to the diagonal form

    diag(P_a, (P_e)_(even components e), beta_b).

Consequently, as an ordinary integer count of bits,

    c_R = P_a + sum_(even components e) P_e + beta_b.       (1)

It is alternating exactly when c_R=0. Reversal of the target orientation
changes only beta_b, replacing it by beta_b+1. Thus the two orientations
have exact radical ranks c_base and c_base+1, where

    c_base=P_a+sum_e P_e.

## 1. Coordinates on the polar radical

Put T=P D, where P is the original alternating-path adjacency matrix,
and Omega0=P^{-1}. Write K=ker D. All vectors x in K have even total in
an incompatible class. If X is the even-coordinate total, give the two
stubs of vertex i labels

    z_(2i)=sum_(j<i)x_j+X,
    z_(2i+1)=sum_(j<=i)x_j+X.

These are constant on A0+B components and satisfy

    z_b=0,    z_a=sum_(odd components c) z_c,    X=z_a.

In category oo, write O for the o-2 unmarked odd components. Thus
sum_(c in O)z_c=0. The previously derived prefix identity gives

    Omega0(x,x')=sum_(c in O)z_c*z'_c.

There are an even positive number of components in O. The radical of the
dot product on their zero-sum subspace is the all-ones line. Hence
R=K intersect K^{perp Omega0} has coordinates

    z_a=alpha, z_b=0, z_c=theta for every c in O,
    z_e arbitrary for each even component e.                 (2)

These give dim R=2+(l-o). The radical of Omega0 on W=im T is the same
intersection, so these are also the vectors on which h_R is evaluated.

## 2. Inhomogeneous prefix labels for a preimage

Fix x in R. Choose v with T v=x, equivalently Dv=Omega0 x, and put
f=Omega0 x. Let S be the total of v and V_E its even-coordinate total.
For each vertex define w_v on its two stubs by the original v prefix,
adding S at even-colored vertices and zero at odd-colored vertices.
The outgoing stub additionally includes v_i. Set

    t_u=(w_v)_u+f_i   for either stub u of vertex i.

The following exact relations follow from Dv=f.

1. Across an unmarked A0 edge in component c, t changes by S+z_c.
2. Both endpoints of the A0 mark have t=S+X.
3. Across unmarked B edges t is unchanged; across the B mark it changes
   by S.
4. At the endpoint starting the target order,

       t_start=V_E=sum_(even-colored endpoints u)t_u.        (3)

For (1), the direct path-form identity is
f_i+f_(i+1)=z_c on the A0 edge between consecutive original vertices.
At the original wrap both f values are X, proving (2). The adjusted
labels t are target prefixes plus V_E, proving (3) and (4).

Conversely these relations reconstruct the inhomogeneous prefix
equations, so they do not introduce a relaxation. The global condition
(3) is essential; omitting it would leave spurious component freedoms.

On any component c in O, consistency around its odd cycle forces
S+z_c=0. Therefore S=theta.

## 3. Evaluating the radical form

For y in R, let Y be its even total and z^y its component labels. The
general endpoint product identity, valid for arbitrary v, is

    Omega0(y,v)=sum_(even endpoints u) z^y_u*(w_v)_u.

At an even-colored endpoint, the labels of E x satisfy

    (w_(E x))_u+f_i=z^x_u+X.

Since x,y are in the polar radical,
sum_even z^y*z^x=XY, whereas sum_even z^y=Y. Using
h(y,x)=Omega0(y,v+E x), these two terms cancel and leave

    h(y,x)=sum_(even endpoints u) z^y_u*t_u
          =sum_c z^y_c*T_c,
    T_c=sum_(even endpoints u in c)t_u.                       (4)

We now evaluate the component sums.

* On an even component e, successive B-edge values change by
  theta+z_e. Therefore

       T_e=P_e*(theta+z_e).

* On a, the A0-mark values are theta+alpha. All its B edges are unmarked,
  and the pattern is the defining P_a pattern scaled by theta+alpha:

       T_a=P_a*(theta+alpha).

* Every component c in O has constant t label u_c, because S+z_c=0.
  Its odd number of even-colored endpoints gives T_c=u_c.
* On b, write tau=t_start. Its labels are tau plus theta times the
  normalized defining beta_b pattern. Since b has odd half-length,

       T_b=tau+beta_b*theta.

Equation (3) consequently gives

    sum_(c in O)u_c=beta_b*theta+T_a+sum_e T_e.

Substitution into (4) yields, for coordinates of y marked by primes,

    h(y,x)=P_a*(alpha'+theta')*(alpha+theta)
            +sum_e P_e*(z'_e+theta')*(z_e+theta)
            +beta_b*theta'*theta.                            (5)

The coordinate change (alpha,z_e,theta)->(alpha+theta,z_e+theta,theta)
is invertible. Formula (5) proves the stated diagonal congruence and (1).
It also gives the explicit diagonal functional

    q_R= P_a*(alpha+theta)+sum_e P_e*(z_e+theta)+beta_b*theta.

## 4. Orientation, exception, and exact census kernels

Reversing the target uses the other marked B endpoint as start. The
normalized b labels all flip. Its odd number of even-colored endpoints
makes beta_b flip, proving the rank-pair statement.

For a cross mark, call the orientation starting with the even color
favored; its right nullity is a0+1. Then beta_b is the parity of the one
labels on unmarked cross B edges in b. Its signed pointed series is
+u*z/R0, where R0=1-(1-u^2)z^2. Consequently, with the inherited
cross-pointed odd series To,

    B_0=(To+u*z/R0)/2,    B_1=(To-u*z/R0)/2

are the exact beta_b=0 and beta_b=1 kernels for the favored orientation.
The unfavored orientation swaps these bits. For the special single-cross
B-mark component, B_special=u*z/(1-z^2) belongs to beta_b=0 in the favored
orientation and beta_b=1 in the unfavored orientation. Thus its common
kernel exception coincides with the beta_b=0 orientation.

Let eta mark c_base, preserving the existing u cross-count variable,
x component-count variable, y odd-count variable, and v inactive-count
variable. The exact even-component and A-marked kernels are

    C_even(eta)=(Ce+Ce^-)/2+eta*(Ce-Ce^-)/2,
    A(eta)=(So-u*z/R0)/2+eta*(So+u*z/R0)/2,
    Ce^-=-(1/2)log R0.

Use the unmarked component set series

    exp(x*C_even(eta)+x*y*Co+x*(v-1)*C0),
    C0=-(1/2)log(1-z^2).

The two cross-mark orientation kernels, with eta now marking the full
c_R, are respectively

    x^2*y^2*A(eta)*(B_0+eta*B_1),
    x^2*y^2*A(eta)*(eta*B_0+B_1).

Their special subsets replace the final factors by B_special and
eta*B_special. For a noncross mark both orientations have the same right
nullity and no exception, and their combined kernel is

    x^2*y^2*A(eta)*(1+eta)*(So-To).

Extract only o>=4. The inherited normalization (N-1)! and exact inactive
factorial-moment inversion are unchanged. Every defining statistic is
intrinsic to the rooted colored matching and selected mark orientation,
so the existing uniform Hamiltonian completion cap still applies.

This gives an exact all-order component census route for c_R in the
dominant incompatible oo classes. The same derivation extends to every
other incompatible category as follows. Compatible categories are not
covered by this supplement.

## 5. All incompatible categories

Here an even component is called unmarked only when it contains neither
mark. Let e range over these unmarked even components. Retain the bits
P_e, P_a and beta_b defined above whenever the corresponding component
occurs. For a same even marked component define kappa by the unique
labeling with A-mark endpoints one, other A0 edges opposite, unmarked B
edges equal and marked B endpoints opposite:

    kappa=(label at the selected target start)
              +sum_(even endpoints in the marked component)label.

This bit flips under reversal. For a cross mark in the favored orientation
it is the unmarked cross-edge one parity in that component.

The exact diagonal bits are:

| Incompatible category | Extra bits besides all unmarked-even P_e | Reversal |
|---|---|---|
| ee | none | unchanged |
| so | none | unchanged |
| se, o>=2 | kappa | flips kappa |
| eo, A mark even and B mark odd | beta_b | flips beta_b |
| eo, A mark odd and B mark even | P_a | unchanged |
| oo, o>=4 | P_a, beta_b | flips beta_b |

In every row c_R is the integer number of one bits. In particular every
incompatible radical restriction is either zero or nonalternating.

Here is the remaining algebra, using the same universal prefix relations
(2)--(4). The component coordinates on R and the total S of a preimage
are as follows; all unspecified marked/odd coordinates are zero, and
the unmarked even z_e are free.

| Category | Additional coordinates on R | X | S |
|---|---|---|---|
| ee | none | 0 | 0 |
| so | none | 0 | 0 |
| se | every odd coordinate equals theta | 0 | theta |
| eo, a even/b odd | z_a=theta; every unmarked odd coordinate theta | theta | theta |
| eo, a odd/b even | z_a=alpha | alpha | 0 |
| oo | z_a=alpha; every unmarked odd coordinate theta | alpha | theta |

These follow directly by restricting
sum_odd z*z'+X*X' to z_b=0 and z_a=sum_odd z. For ee the odd-coordinate
matrix is I+J on an even number o of coordinates, hence nonsingular.
For eo with a even it is I+J on o-1 odd coordinates, with radical the
all-ones line. For eo with a odd and for so it is the dot product on
the zero-sum subspace of o-1 odd coordinates, hence nonsingular. The
se and oo odd zero-sum spaces have even length and their radical is the
all-ones line. This also reproduces the inherited polar-radical dimensions.

The value of S is forced by an unmarked odd component, except ee with
o=0; there the marked even A component forces S=0 because its k-1
unmarked A0 edges have odd number and z_a=0.

For ee and so, all marked-component contributions vanish, and (4) is
simply sum_e P_e*z'_e*z_e. The same is true for eo with a odd/b even,
except for the additional P_a*alpha'*alpha term. These prove their rows.

For eo with a even/b odd, t is zero on a, whereas on b
T_b=t_start+beta_b*theta. The global normalization gives the sum of
the unmarked-odd constants as beta_b*theta+sum_e T_e. Hence

    h(y,x)=sum_e P_e*(z'_e+theta')*(z_e+theta)
              +beta_b*theta'*theta.

For se the same argument applies, with
t_start+T_b=kappa*theta on the jointly marked component. Thus

    h(y,x)=sum_e P_e*(z'_e+theta')*(z_e+theta)
              +kappa*theta'*theta.

All displayed coordinate changes are invertible. This proves every row
without an assumption about realizability, independence, or asymptotic
matching behavior.

## 6. Fast zero-rank census and additional marked kernels

The zero-rank specialization has a particularly simple form. For every
incompatible row its exact unmarked component set series is

    G_zero=exp(x*C_r+x*y*Co+x*(v-1)*C0),
    C_r=(Ce+Ce^-)/2.

Thus the existing full-radical recurrence can be reused after restoring
the ordinary odd-component factor. With eta tracking the full rank,
replace C_r by C_even(eta) from Section 4. Keeping successive eta layers
gives exact capacities at the lowest radical ranks; the current runner
separates c_R=0, c_R=1, and c_R>=2. A zero-versus-positive split alone need
not improve a cap whose worst values at c_R=0 and c_R=1 coincide.

The ee and so marked kernels are unchanged, including their existing
inactive-mark q split, because their marked components contribute no
diagonal bit. For se cross marks let K be the ordinary cross two-mark
kernel and K^-=-2*x*u^2*z^2/R0^2. The favored rank-marked kernel is

    (K+K^-)/2+eta*(K-K^-)/2,

and the unfavored kernel swaps its two bit coefficients. For se noncross
marks both orientations have equal right/common metadata, so their
combined kernel is (1+eta) times the ordinary noncross kernel, separately
for each inactive-mark q.

For eo the two placements of the odd mark must be kept separate. If the
A mark is even and B mark odd, use the ordinary even A-pointed factor
Se (split into active/inactive as needed) and the beta_b-weighted B factors
from Section 4. For a noncross B mark their combined factor is
(1+eta)*(So-To). If the A mark is odd and B mark even, use A(eta) from
Section 4 and the ordinary B-pointed even factor: Te for a cross mark,
or Se-Te for a noncross mark. The two orientations then have the same
radical rank; preserve their separate right-nullity values for cross
marks and multiply by two for noncross marks. An inactive even B mark
is separated exactly as in the inherited typed kernels.

The special common-kernel exception is possible only when the B mark is
odd, cross, single-cross in its component, and distinct from the A mark.
It occurs in the favored beta_b=0 orientation. This gives the required
joint conditioning with common nullity without independence assumptions.

## 7. Implementation diagnostics and formal algebra scope

The literal component implementation is
`analytic/oo_radical_parities117.py`, whose general entry point is
`incompatible_component_parities(pi,mask)`. The filename reflects its
initial oo-only scope; the entry point now covers every incompatible
category. `analytic/test_incompatible_radical_parities117.py` compares
the component bits with the independently constructed matrix restriction
from `literal_radical_rank117.py`.

The author-team diagnostic completed every incompatible signed order at
N=6: 21,082 cases (so 10,856; se 2,300; eo 4,000; ee 3,216; oo 710).
Seeded samples at N=8,12,20 brought the cumulative total to 22,747.
It checked the radical dimension, the exact diagonal-bit rank, the
alternating-if-and-only-if-zero assertion, and the reversal rule. These
checks confirm conventions and implementation; the prefix derivation
above is the all-dimension proof. They are not an independent persistent
identity review or an all-rank finite existence certificate.

The separate Lean module `formal/RadicalDiagonal117.lean` proves the
Boolean shear (z,theta)->(z+theta,theta) is an additive involution, its
transport of the displayed component form to a diagonal form, the exact
coordinate description of its kernel, and the equivalence between being
alternating and being zero for this family. It compiles with Lean
4.36.0-rc2 and Std; its eleven printed axiom reports contain only propext
and Quot.sound. It does not formalize the prefix reduction, component
census, or the numerical rank formula, whose arguments remain above.
