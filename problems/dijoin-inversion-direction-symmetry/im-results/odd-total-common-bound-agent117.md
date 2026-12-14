# A cross-edge obstruction to odd-total common-kernel vectors

Let N=2n. Number the original vertices 0,...,N-1, with color i mod 2.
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

Write S_A=sum_(i even)y_i, S_B=sum_(i odd)y_i, and S=S_A+S_B=1.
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
by S=1. The marked A0 edge instead has both z values equal to S_B.
Along every unmarked B edge the z values are equal. The marked B edge
has values S=1 and 0, so its values are opposite.

Set w=z+S_A at every stub. Thus each of the N-1 unmarked A0 edges has
one w=0 endpoint, while both endpoints of the marked A0 edge have
w=S_A+S_B=1. There are exactly N-1 zero-valued endpoints in all.

## The common condition forces cross edges to use zeros

Writing the matrix in the two original colors, the cross block of the
common-kernel equations is the Ferrers matrix

    F_(b,a) = [the odd-colored vertex b precedes the even-colored vertex a
               in the target order].

It gives F y_A=0 and F^T y_B=0. Equivalently, before every B-colored
vertex the accumulated A sum is S_A, and before every A-colored vertex
the accumulated B sum is zero.

At an unmarked target boundary from A to B, the target prefix before B
has A sum S_A and B sum zero. At an unmarked boundary from B to A, the
prefix after B has the same two sums. Therefore at every unmarked
cross-color B edge both z values are S_A and both w values are zero.

Let chi be one if the marked B edge is cross and zero otherwise. The
C-chi unmarked cross B edges occupy 2(C-chi) zero endpoints. The marked
B edge always occupies one additional zero endpoint, because its w
values are opposite. These edges are disjoint, so

    2(C-chi)+1 <= N-1,
    C <= n-1+chi.

This proves both assertions.

There is a complementary orientation obstruction. If the target starts
with the odd color and ends with the even color, the first Ferrers row
forces S_A=0 and the last Ferrers column forces S_B=0, contradicting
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
two may require the possible odd-total extra dimension. Only the first
and third may require the even-total exceptional extra dimension. These
are upper capacities for the geometric subclasses; eligibility alone
does not assert that either extension actually occurs.

`test_odd_eligible117.py` independently constructs the endpoint xor
constraint graph and tests solvability for all 67,567 marked matchings
through N=6. It checks every refined J,q bin, all absent bins, containment
in the original marked census, and the exact exceptional intersections.
All tests pass: there are 4,292 eligible objects and 426 objects in the
eligible-exceptional intersection. No labeling multiplicity is counted;
each eligible matching is counted once even when inactive unmarked
components allow several labels.
