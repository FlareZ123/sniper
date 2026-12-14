# A cross-edge obstruction to odd-total common-kernel vectors

Let N=2n. Number the original vertices 0,...,N-1, with color i mod 2. We use E for the even color and O for the odd
color; these are respectively colors B and A in the root proof.
Let pi be the target vertex order and let mu_i be its diagonal sign bit.
The signed-order symmetric perturbation matrix is

    D_ii = mu_i,
    D_ij = [i<j] + [pos(i)<pos(j)] + [i mod 2 != j mod 2], i!=j,

over F_2. Let E select even-indexed coordinates and let Omega be the
original alternating path form. A common-kernel vector is a vector y with

    D y = 0,       D E y = Omega y.

The following obstruction holds independently of the component category:

**Theorem.** If the common kernel contains a vector with odd total sum,
and C is the number of cross-color edges in the target boundary matching
B, then C<=n. If the marked B edge is noncross, then C<=n-1.

Consequently the possible one-dimensional odd-total extension of the
even-total common kernel is absent whenever C>n (or C>=n for a noncross
B mark). In the compatible low-rank cases, this removes the otherwise
necessary extra one from the common-kernel upper bound.

## Prefix equations

Write S_E=sum_(i even)y_i, S_O=sum_(i odd)y_i, and S=S_E+S_O=1.
Let p_i=sum_(j<i)y_j be the original strict prefix and t_i the target
strict prefix at vertex i. The equation D y=0 is exactly

    t_i = p_i + mu_i*y_i + S_(opposite color to i).

Give vertex i two stubs, 2i and 2i+1, with values

    z_(2i)   = p_i + S_(opposite color to i),
    z_(2i+1) = p_i + y_i + S_(opposite color to i).

The target starts vertex i at stub 2i+mu_i. Its start and end stub values
are therefore t_i and t_i+y_i. Let A0 join original consecutive stubs
(2i+1,2(i+1)), with cyclic indices, and mark its wrap edge. Let B join
successive target end/start stubs and mark its wrap edge.

Along every unmarked A0 edge, the colors differ and the z values differ
by S=1. The marked A0 edge instead has both z values equal to S_O.
Along every unmarked B edge the z values are equal. The marked B edge
has values S=1 and 0, so its values are opposite.

Set w=z+S_E at every stub. Thus each of the N-1 unmarked A0 edges has
one w=0 endpoint, while both endpoints of the marked A0 edge have
w=S_E+S_O=1. There are exactly N-1 zero-valued endpoints in all.

## The common condition forces cross edges to use zeros

Writing the matrix in the two original colors, the cross block of the
common-kernel equations is the Ferrers matrix

    F_(o,e) = [the odd-colored vertex o precedes the even-colored vertex e
               in the target order].

It gives F y_E=0 and F^T y_O=0. Equivalently, before every odd-colored
vertex the accumulated even-color sum is S_E, and before every even-colored vertex
the accumulated odd-color sum is zero.

At an unmarked target boundary from even to odd, the target prefix before an odd vertex
has even-color sum S_E and odd-color sum zero. At an unmarked boundary from odd to even, the
prefix after an odd vertex has the same two sums. Therefore at every unmarked
cross-color B edge both z values are S_E and both w values are zero.

Let chi be one if the marked B edge is cross and zero otherwise. The
C-chi unmarked cross B edges occupy 2(C-chi) zero endpoints. The marked
B edge always occupies one additional zero endpoint, because its w
values are opposite. These edges are disjoint, so

    2(C-chi)+1 <= N-1,
    C <= n-1+chi.

This proves both assertions.

There is a complementary orientation obstruction. If the target starts
with the odd color and ends with the even color, the first Ferrers row
forces S_E=0 and the last Ferrers column forces S_O=0, contradicting
S=1. Thus a cross B mark can allow an odd-total extension only in the
other orientation, which is the a=n-C/2+1 nullity branch. The lower
nullity a=n-C/2 branch cannot have an odd-total common vector.

## Scope and implementation check

This is a necessary condition, not an assertion that an odd-total vector
exists when the inequalities hold. It may safely remove the extension
above the stated thresholds while retaining the former upper bound below
them. The proof uses the actual signed-order matrices and does not rely
on a generic bound for arbitrary bilinear forms.

`test_odd_common117.py` independently constructs the common-kernel
equations, enumerates every odd-total vector in every signed order for
N=2,4,6, and checks the displayed stub relations, the exact N-1 zero
count, the cross-edge zero constraint, and the final obstruction.

All 46,472 signed orders in those dimensions pass, including all 1,136
odd-total common-kernel vectors. This finite check confirms the matrix
and stub conventions; the proof above establishes the general result.

## Exact relaxed eligibility census

The endpoint constraints give a much stronger counting bound than the
aggregate inequality C<=n. Say that a marked colored matching is eligible
if some w assignment satisfies all of the following conditions:

* both endpoints of the marked A0 edge are one;
* the endpoints of every other A0 edge are opposite;
* the endpoints of every unmarked B edge are equal;
* the endpoints of the marked B edge are opposite;
* both endpoints of every unmarked cross B edge are zero.

Every odd-total common vector supplies such a labeling. Eligibility is
defined entirely by A0, B, their marks, and endpoint colors, so it is
preserved by color-preserving rooted relabelings. It is consequently
compatible with the existing Hamiltonian matching cap. We do not impose
the target orientation, the Hamiltonian condition, or any further global
prefix constraint in this census, so it is an upper count for the
odd-total extension event.

On a component of half-length k, an admissible cross-edge pattern has
cross count c congruent to k modulo two. For each fixed pattern the
standard labeled alternating-component enumeration has the same factor
(k-1)!; hence the unpointed component series coefficient is 1/k times
the number of allowed patterns. Pointing an A0 edge multiplies by k;
pointing a B edge restricts or sums over its cyclic position as usual.
The following refinements can therefore be derived directly from the
numbers of available positions around the alternating cycle.

### Unmarked even components

For k=2h, the w values on successive B edges alternate. If c>0, all
cross B edges must lie in one of the two parity classes of h positions.
The two choices are disjoint when c>0; when c=0 the same inactive
matching is counted once. Thus the allowed pattern count is one for
c=0 and 2*binom(h,c) for positive even c. The component series is

    Ce* = sum_(h>=1) ((1+u)^h+(1-u)^h-1) z^(2h)/(2h)
        = -(1/2)log Q + (1/2)log(1-z^2),
    Q = (1-z^2)^2-u^2*z^4.

All components other than those bearing the marks are even in both
compatible categories. Their set series is G*=exp(x Ce*). Its inactive
component series is unchanged: C0=-(1/2)log(1-z^2). Therefore marking
inactive components still multiplies G* by exp(x(v-1)C0).

### Two distinct odd marked components: category oo

If the A0-mark component has size 2h+1, the B edges on both sides of the
marked A0 edge have value one. Precisely h of its B positions have value
zero. Its cross count is odd, so its A0-pointed kernel is

    A* = sum_(h>=0) sum_(c odd) binom(h,c) u^c z^(2h+1)
       = u*z^3/Q.

In particular an odd singleton cannot bear the A0 mark in an eligible
matching.

For the odd B-mark component, its 2h unmarked B positions split into two
classes of h, one for each possible labeling. If its marked edge is
noncross, the odd positive number of cross positions occupies exactly
one of these classes. If the mark is cross, the remaining cross count
is even; the two classes overlap only in the empty remaining pattern.
Consequently its pointed kernels are

    B_same*  = 2*u*z^3/Q,
    B_cross* = u*z*(2*(1-z^2)/Q - 1/(1-z^2)).

The full eligible oo kernel is x^2*y^2*A*B_kind*. Both marked components
are odd and active, so q=0. The exact intersection with the exceptional
single-cross B-mark component is obtained by replacing B_cross* with
T1=u*z/(1-z^2). Its kernel is

    x^2*y^2*u^2*z^4/(Q*(1-z^2)).

### Both marks in one even component: category se

Suppose the marked component has size 2h. The A0-mark fixes its endpoint
values to one, and the B mark is the unique B edge across which w flips.
For each fixed cyclic position of the B mark, precisely h-1 of the
remaining 2h-1 B positions have value zero. When the mark is noncross,
choose an even number of cross edges from those h-1 positions. When it
is cross, choose an odd number from them. Summing over the 2h possible
positions of the B mark gives

    K_same* = x*z^2*((1-(1+u)*z^2)^(-2)
                      +(1-(1-u)*z^2)^(-2)),
    K_cross*= x*u*z^2*((1-(1+u)*z^2)^(-2)
                      -(1-(1-u)*z^2)^(-2)).

The inactive marked-component term is

    I = 2*x*z^2/(1-z^2)^2.

It belongs to q=1 and is possible only for a noncross B mark. Thus the
q=0 noncross kernel is K_same*-I, the q=1 noncross kernel is I, and the
q=0 cross kernel is K_cross*. As before, multiply each q kernel by v^q.

### Integer computation and exact inactive distributions

Put H*=G*/Q^2. The preceding kernels all have finite polynomial
numerators over Q^2*(1-z^2)^a, with a=0,1,2. A sparse integer recurrence
for H*_M=M![z^M]H* follows by equating coefficients in

    (1-z^2)*Q * dH*/dz =
      z * ((x+8)
          +(-2*x-16+(2*x+8)*u^2)*z^2
          +(x+8)*(1-u^2)*z^4) * H*.

The recurrence is implemented in `odd_eligible117.h_tables`. It stores
only component-count and cross-count variables, since the two marked
odd components, when present, are supplied by the kernel. The inactive
factorial-moment convolution is exactly the same as in Section 4 of
`inactive-component-census-agent117.md`, with H* in place of H. In particular
the coefficients of (1-z^2)^(-a-X/2) are the same integers Z_a(2h,j).
Descending binomial inversion gives the exact distribution by J, and
the marked factor v^q contributes binom(q,b) to the j-th moment.

The public API is

    eligible_distribution(N,l,cat,C,q,kind='cross',max_l=32).

Use cat='se' only with o=0, and cat='oo' only with o=2. The returned tuple
is indexed by J. `same` means a noncross B mark, `cross` a cross B mark,
and `special` is the exact intersection with the exceptional single-cross
B-mark component class. The last is zero for se. The narrower wrapper
`eligible_oo_distribution(N,l,C,kind,max_l)` is also available.

For a fixed original J,q bin, write T for its total count, E for eligible,
S for exceptional-capable, and X for eligible-and-exceptional. Then the
four exact matching counts are X, E-X, S-X, and T-E-S+X. Only the first
two may require the odd-total extra dimension. Only the first and third
may require the even-total exceptional extra dimension. These are upper
capacities before the Hamiltonian restriction. The sufficiency argument
below identifies the odd extension exactly once the matching represents
a compatible low-rank signed order.

`test_odd_eligible117.py` independently constructs the endpoint xor
constraint graph and tests solvability for all 67,567 marked matchings
through N=6. It checks every refined J,q bin, all absent bins, containment
in the original marked census, and the exact exceptional intersections.
All tests pass: there are 4,292 eligible objects and 426 objects in the
eligible-exceptional intersection. No labeling multiplicity is counted;
each eligible matching is counted once even when inactive unmarked
components allow several labels.

## Eligibility is sufficient in the compatible low-rank orientation

Suppose B together with the original vertex-pair matching A1 is Hamiltonian,
so that cutting its marked B edge gives two reversed target orientations.
Assume the component category is compatible (se with o=0 or oo with o=2).
Then the following stronger statement holds:

**Corollary.** The compatible low-rank orientation has an odd-total common
vector if and only if the marked matching is eligible. If the B mark is
cross, an eligible matching's low-rank orientation starts with the even
color and ends with the odd color, and has right nullity a0+1, where a0=n-C/2. Its high-rank
counterpart has right nullity a0 and has no even-total boundary exception.

Necessity was proved above. For sufficiency, take an eligible w and define

    y_i = w_(2i)+w_(2i+1),
    S_E = sum_(i even) y_i,
    z = w+S_E.

The total sum of y is the sum of w over all endpoints. The N-1 unmarked
A0 edges each contribute one, and the marked A0 edge contributes zero,
so S=1. The marked A0 edge and the alternating colors then reconstruct
exactly the original prefix equations for z stated above.

There is a useful identity for S_E: it equals the sum of w over all
even-colored endpoints. Sum this over B edges. Every unmarked noncross
edge contributes either twice its w value or nothing, so contributes
zero. Every unmarked cross edge also contributes zero by eligibility.
Only the marked B edge remains. Therefore

* for an even--even mark, S_E=1;
* for an odd--odd mark, S_E=0;
* for a cross mark, S_E equals w at its even-colored endpoint.

Since the marked B edge has opposite endpoint values, exactly one of its
two endpoints has w=S_E. Choose that endpoint as the start of the target
order. It has z=0. Across each original vertex pair, z changes by y_i,
and across every unmarked B edge z is unchanged. Hence z on all target
stubs is exactly the target prefix sequence, proving D y=0.

The Ferrers boundary conditions are also satisfied. If the order begins
with an odd vertex, its mark is odd--odd and S_E=0. If it ends with an even vertex, its mark is even--even
and S_O=0. In the cross case the chosen start is always even and the end odd.
Every unmarked cross boundary has z=S_E. Starting with the zero target
prefix and moving through the monochromatic runs, these facts imply
that the accumulated odd-color sum before each even vertex is zero and the
accumulated even-color sum before each odd vertex is S_E. Thus F y_E=0 and
F^T y_O=0. Together with D y=0 these are equivalent to D E y=Omega y.

We have constructed an odd-total common vector in one orientation.
In a compatible pair, the inherited circuit-nullity formula gives
kernel dimensions l and l-1; the latter kernel is entirely even-total.
The constructed orientation is therefore precisely the low-rank one.
This establishes sufficiency and the exact eligibility classification.
For a cross mark its start/end colors also identify the higher-nullity
branch. The reversed high-rank order has the opposite boundary colors,
so it cannot have the even-total exceptional boundary contribution.

`test_eligibility_equivalence117.py` checks this equivalence independently
against literal matrices for every compatible low-rank signed order at
N=2,4,6. All 12,619 cases pass, including the 913 extension cases; every
eligible cross case has the claimed boundary colors and nullity.

## The eligible low-rank kernel is totally isotropic

Let K=ker D and K0 be its even-total subspace. In either compatible
category, the inherited even-kernel calculation gives Omega|K0=0.
For an eligible low-rank matching, let y be the odd-total common vector
constructed above. Its common equation gives

    Omega*y = D*E*y,
    y = Omega^(-1)*D*E*y in im(Omega^(-1)*D) = K^(perp Omega).

Thus y is Omega-orthogonal to every element of K. Since K=K0+span(y),
the restriction of Omega to K vanishes identically. If W=K^(perp Omega),
then the radical of Omega|W is K, and therefore

    r = dim K = N-d = l.

This gives an exact polar-radical parameter for every eligible low-rank
class. Ineligible low-rank classes retain the previous possibilities
r=l or r=l-2. The same literal equivalence test also verifies r=N-d
for all 913 eligible low-rank examples in its exhaustive domain.

## Exact compatible cross-mark nullity split

The same prefix method removes the remaining ambiguity between the two
right-nullity values a0=n-C/2 and a0+1 in compatible cross-mark bins.
For this purpose drop only the cross-edge zero constraints from
eligibility: retain the marked A0 value one, all A0 edge parities, and
all B edge parities. The compatible component condition is precisely
the condition for these xor equations to have a solution w.

Define the parity

    p(w) = sum_(unmarked cross B edges e) w_e,

where w_e is the common value at the endpoints of that unmarked B edge.
It is independent of the chosen solution. Flipping a free unmarked even
component changes p by its even cross count. In category oo the free
B-mark component has odd cross count, but its cross mark is omitted,
so the change is again even. The A0-mark component is fixed; in category
se it also contains the B mark.

As in the sufficiency proof, put S_E equal to the sum of w over all even
endpoints. This time unmarked cross B edges contribute w_e, so for a
cross mark

    S_E = w_(even endpoint of B mark) + p(w).

The favored target orientation starts at this even endpoint. Its start
prefix is z_start=w_start+S_E=p(w). Thus it has an odd D-kernel vector
exactly when p(w)=0, and is then the low-rank orientation. When p(w)=1,
the reversed orientation is the low-rank one. Consequently

    p=0 <=> low right nullity a0+1, high right nullity a0,
    p=1 <=> low right nullity a0,   high right nullity a0+1.

This criterion depends only on the rooted colored matching, not on
arbitrary choices in solving its xor equations.

### Signed component series

Weight each matching by (-1)^p and introduce

    R=1-(1-u^2)*z^2,
    Ce^- = -(1/2)log R,
    G^- = exp(x Ce^-).

For an unmarked component of size 2h, h B positions have w=0 and h have
w=1. The signed cross-pattern polynomial is
(1+u)^h*(1-u)^h=(1-u^2)^h, proving the displayed component series.
Its inactive term is still C0=-(1/2)log(1-z^2).

For an A0-marked odd component of size 2h+1, there are h zero positions
and h+1 one positions. The odd part of
(1+u)^h*(1-u)^(h+1) is -u*(1-u^2)^h. Its signed pointed series is
-u*z/R. For a cross B-marked odd component, the remaining 2h positions
split equally between zero and one, giving u*z/R. Thus the signed
category-oo marked kernel is

    -x^2*y^2*u^2*z^2/R^2.

For category se, fix the B mark in a component of size 2h. The other
positions have h-1 zeros and h ones. Their cross count must be odd,
since the marked cross edge supplies one more. The odd part is
-u*(1-u^2)^(h-1); multiplying by the marked u and summing over the
2h B-mark positions gives the signed kernel

    -2*x*u^2*z^2/R^2.

For the exact intersection with the single-cross B-mark component in
category oo, replace its signed pointed series by u*z/(1-z^2). The
signed kernel becomes

    -x^2*y^2*u^2*z^2/(R*(1-z^2)).

All marked components here are active, so q=0. Multiplying each kernel
by G^- and exp(x(v-1)C0) retains the exact inactive count J. The usual
normalization is (N-1)! times the z^N coefficient.

### Exact finite computation

Put H^-=G^-/R^2. Its EGF coefficients have the closed form

    (2h)!*[z^(2h)]H^- =
      (2h)!/(2^h*h!) * product_(i=0)^(h-1)(x+4+2i) * (1-u^2)^h,

and the odd coefficients are zero. The same inactive factorial-moment
convolution applies, now with signed integers. Descending binomial
inversion remains valid by linearity. Let D_J be the resulting signed
count and T_J the original compatible cross count. Then the exact split
is

    low_a1_J = (T_J+D_J)/2,
    low_a0_J = (T_J-D_J)/2.

`compatible_orientation117.low_a1_distribution(N,l,cat,C,kind,max_l)`
returns the first tuple. Use cat='se' with o=0 or cat='oo' with o=2;
kind is 'cross' or 'special'. The latter is the exact intersection with
the exceptional-capable marked subset. The high-rank counterparts swap
the two nullities. Every eligible cross object has p=0, so the existing
eligibility and eligible-special counts are already their exact
intersections with the low-a1 class; their low-a0 intersections are zero.

`test_compatible_orientation117.py` computes p directly from endpoint
xor equations and checks all 67,567 literal marked matchings through N=6,
including all absent J bins, the exceptional intersections, and
containment of the eligibility subclasses. All checks pass, with 9,525
favored-low objects. The matrix-based compatible-low test additionally
checks the equivalence between p=0 and actual right nullity a0+1 in
every compatible cross signed order in its exhaustive domain.
