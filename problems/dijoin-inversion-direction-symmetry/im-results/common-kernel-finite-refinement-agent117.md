# Common kernels from inactive matching components

## Result and scope

This supplement gives an exact structural description of the common left
and right kernel of the bilinear form in the inverse-Gram dijoin
construction. Its dimension is controlled by alternating matching
components containing no cross-color target edge. The corresponding
marked matching census is exact, rather than a worst-case bound on the
common-kernel dimension. A second ingredient counts low-rank restrictions
by corrections fixed on the polar radical.

These are author-level finite counting theorems supporting the existing
complete disproof of directional dijoin symmetry. They do not constitute
another original problem solution. Numerical existence conclusions require
the all-rank integer sum recorded in the accompanying reproduction record.
No minimum-order claim or explicit adjacency-list witness is made.

## 1. Binary matrix and matching conventions

All vector spaces and matrices in the proof are over F2. Let N=2n, n>=1, with
initial vertices numbered 0,...,N-1 in alternating color order B,A,B,A,... .
Let pi be a target linear order, pos its inverse, and delta a diagonal mask.
Define the symmetric matrix D by

    D_ii = delta_i,
    D_ij = [i<j] + [pos(i)<pos(j)] + [i,j have different colors]  (i!=j).

Let P be the alternating path adjacency matrix in initial order. Its
inverse Omega0=P^-1 has an entry 1 between B_i and A_j precisely when
B_i precedes A_j in initial order; its transpose supplies the other block.
Let E project onto the B-colored coordinates. These are the original
coordinates of the A43/A38 construction; the factorwise change of basis
commutes with E.

Attach two endpoints i^- and i^+ to each vertex. The initial matching A0
joins i^+ to (i+1)^- cyclically. The signed target order traverses vertex i
from i^(delta_i) to its other endpoint; B0 joins consecutive traversals
cyclically. Write a* and b* for the initial and target wrap edges. The
matching A0 is rainbow. Let l be the number of components of A0+B0, o the
number with odd half-length, and C the number of cross-color B0 edges.
Half-length means the number of A0 edges in a component, including shared
edges as half-length-one components.

An **inactive component** contains no cross-color B0 edge. Let J count
inactive components, and let q count the distinct marked components
containing a* or b* which are inactive. Every inactive component has even
half-length: the parity of the number of cross-color edges around a cycle
is zero, and all its A0 edges are cross-color.

The two marked components have category se, so, ee, oo or eo: same even,
same odd, distinct even/even, distinct odd/odd or distinct mixed parity.
Let d=rank D. The familiar compatible categories are o=0,se and o=2,oo.
They have one orientation of rank N-l and one of rank N-l+1. Incompatible
categories have rank N-l+2 in both orientations.

## 2. A literal common-kernel identity

In the canonical symplectic coordinates, put T=J0 Delta, W=im T, and
K=graph(A). The bilinear form used in the perturbation identity is

    h(u,y)=Omega(u,x+Ey), where y=Tx.

Its polar form is Omega|W, and ker T=W^perp. If y is in both kernels of h,
then y is in W^perp and x+Ey is in W^perp. Applying T gives

    Ty=0,  TEy=y.

Conversely these two equations imply y is in im T, since y=TEy, and imply
both h-kernel conditions. In original coordinates T=PD. Therefore the
common kernel is isomorphic to the literal vector space

    C(D)={y : Dy=0, DEy=Omega0 y}.                       (1)

In factor blocks D=[[A,C0],[C0^T,B]], Omega0=[[0,F],[F^T,0]], E(x,y)=(0,y),
the two equations are equivalent to

    D(x,y)=0, (C0^T+F^T)x=0, (C0+F)y=0.                (2)

Indeed DE(x,y)=(C0 y,B y); the second block of D(x,y)=0 gives
C0^T x=B y. Substitution proves both directions. The attached Lean module
`CommonKernel117.lean` proves this universal block equivalence on arbitrary
Boolean coordinate spaces. It does not assert the component-count theorem.

## 3. Prefix coordinates and monochromatic runs

For y in ker D with total sum S=0, the standard prefix encoding assigns
one scalar z_H to each component H of A0+B0. It is a bijection between such
vectors and assignments satisfying

    z_a=0,  sum_(H odd) z_H=z_b.                        (3)

For clarity, let p_i be initial prefixes, q_j target prefixes and
u=sum_(i colored B)y_i. The row equation at vertex i in target position j is

    p_(i-1)+q_(j-1)+delta_i y_i = u.

Endpoint labels are initial prefixes. Adjacent A0 endpoints have equal
labels; the displayed row equation gives equality across every B0 edge.
Thus labels are exactly the component scalars. At the two wraps the
initial prefix is zero and the target prefix is zero, giving z_a=0 and
z_b=u. Summing both endpoint labels at every B-colored vertex gives
u=sum_(H odd)z_H. Conversely recovering each y_i as the XOR of its two
endpoint labels reconstructs both prefix systems and every row equation.
This proves (3), including its converse, without a rank assumption.

The cross-defect C0+F in (2) is the Ferrers matrix whose (A,B) entry is
[A precedes B in target order]. Consequently (2) says

    sum of A coordinates before each B vertex is zero,
    sum of B coordinates after each A vertex is zero.  (4)

Subtracting adjacent conditions shows that every interior monochromatic
run has sum zero. If the order begins with A, the first A run also has sum
zero; if it ends with B, the last B run also has sum zero. Because S=0,
the two color totals are equal to u. Hence u=0 unless the target order
begins with B and ends with A.

In the ordinary case all run sums are zero. Every target prefix at a
cross-color edge is zero, and z_H=q_j+u forces z_H=0 on every component
containing a cross-color B0 edge.

In the exceptional orientation (begin B, end A), the first B run and last
A run may both have sum u; all other run sums vanish. Every internal
cross-color edge has target prefix u, so its component scalar is zero.
Only the wrap b* can have scalar u. It is free precisely when its
component contains exactly one cross-color B0 edge and is different from
the a* component. That component is odd, by the cycle parity observation.
Thus (3) imposes no further condition on this extra scalar: its contribution
to the odd sum is exactly z_b. If either condition fails, z_b=u=0.

Conversely, any permitted assignment has q_j=z_H+u at every target edge.
Its ordinary cross-boundary prefixes are zero, or its exceptional internal
cross-boundary prefixes are u while the wrap prefix is zero. Successive
prefix differences give exactly the run sums described above, and hence
both conditions (4). Thus these are sufficient as well as necessary
conditions on the component coordinates.

## 4. Exact even-total common dimension

Let epsilon be one precisely when all three conditions hold:

1. The target order begins with B and ends with A.
2. The b* component contains exactly one cross-color B0 edge.
3. The a* and b* components are distinct.

The inactive component coordinates are free except for setting the q
distinct inactive marked component coordinates to zero. All active
component coordinates vanish, apart from the one exceptional scalar just
described. Each permitted coordinate recovers a different vector by the
prefix bijection. Therefore

    dim(C(D) intersect {sum y_i=0}) = J-q+epsilon.       (5)

For incompatible categories and the compatible rank N-l+1 orientation,
the entire kernel of D has even total, so (5) is the full common-kernel
dimension s0. For the compatible rank N-l orientation the even-total
kernel has codimension one. Intersecting with C(D) first gives the necessary
two-point interval

    J-q+epsilon <= s0 <= J-q+epsilon+1.                 (6)

The endpoint eligibility theorem below determines exactly when the last
extension exists. Without that additional census, (6) remains a valid
coarser interval.

There is a useful orientation refinement. Put a0=n-C/2. If the wrap is
noncross, the right nullity of h is a0. If the wrap is cross, reversing the
order gives right nullities a0 and a0+1. The exceptional orientation in
(5) is the latter: the Ferrers matrix in (4) has C/2-1 distinct nonzero
rows rather than C/2. Hence epsilon=0 in the exact-a0 incompatible bin.

Even without evaluating epsilon, it can only occur in distinct oo or eo
categories with a cross marked B edge. The implementation separates the
exact subset whose B-marked component has a single cross edge, allowing
epsilon in {0,1} only on that subset. Its complementary subset uses zero.
Every s0 is also clipped by 0<=s0<=min(a,r) and a-s0<=(d-r)/2.

## 5. Exact matching census and Hamiltonian feasibility

`inactive-component-census-agent117.md` gives the labeled-component generating
function and exact two-mark kernels for (N,l,o,C,J,q,category,mark color).
The ordinary component series are

    Ce=sum_(k even>=2) ((1+u)^k+(1-u)^k) z^k/(2k),
    Co=sum_(k odd>=1)  ((1+u)^k-(1-u)^k) z^k/(2k),
    Czero=-(1/2)log(1-z^2).

The component-set series refined by J is

    exp(x Ce+xy Co+x(v-1)Czero).

The separate mark kernels record q correctly even when both marks share a
component. Taking coefficients after v=1+t gives binomial moments in J;
finite descending binomial inversion returns exact nonnegative counts.
For the exceptional-capable subset, replace the cross-marked odd-component
series by u*z/(1-z^2), its exact coefficient for one cross edge.

These are counts of all perfect B0 matchings. A signed target order also
requires B0 joined to the vertex-endpoint matching to be Hamiltonian. We
apply the established A143 one-color conditional cap, improved by the
exact total-common-edge expectation in
`total-common-edge-moment-agent117.md`. Its hypotheses and numerical bound
depend only on (n,l,o,C). The additional J,q and single-cross mark
conditions are invariant under the rooted color-preserving relabelings
over which that cap is proved. The pointwise cap therefore applies to
each refined class. Multiplying its exact count by the rational cap and
taking a floor is valid separately for every class.

The possible odd-total extension in (6) is characterized by a smaller exact
matching class. If such a vector exists, shifted endpoint labels
are opposite on every unmarked A0 edge, both one on the marked A0 edge,
equal on every unmarked B0 edge, and opposite on the marked B0 edge.
Every unmarked cross-color B0 edge has both labels zero. Thus in an
unmarked even component its cross edges must occupy one parity class of
the alternating cycle. The complete same-mark and distinct-odd-mark
kernels, including their intersection with the single-cross exceptional
class, are derived in `odd-total-common-bound-agent117.md`.

Conversely the permitted endpoint labels reconstruct the original and
target prefixes in the compatible low-rank orientation, and hence an
odd-total common vector. This gives an exact four-way split into
eligible/special, eligible/ordinary, ineligible/special and
ineligible/ordinary classes. Exactly the eligible classes gain the extra
dimension in (6). In particular C<=n is
necessary, and C<=n-1 when the marked B0 edge is noncross. There is no
independence assumption between the two exceptional events. The
lower-nullity cross-mark orientation begins A and ends B, so both color
totals vanish and neither extension is possible there.

The remaining compatible radical and right-nullity ambiguities also admit
exact counts. For any ordinary odd-total prefix labeling w, use even-total
component coordinates z whose only independent constraint is z_b=0. The
new pairing identity is

    Omega0(y,x)=sum_(even-colored endpoints u) z_u*w_u.

Thus in the compatible low-rank class the radical is r=l exactly when
every component other than the B-mark component has zero sum of its even
endpoint w values; otherwise r=l-2. The corresponding unmarked component
series is the average of the ordinary even series Ce and the signed
series Ce^- = -(1/2)log(1-(1-u^2)z^2). The marked kernels also retain
the favored low right-nullity a0+1, the single-cross exceptional subset,
and eligibility. Their exact intersections are proved in
`exact-polar-radical-census-agent117.md` and the prefix supplement.

For example, write T for a compatible cross-bin total, A for its favored
orientation count, R for its full-radical count and AR for their
intersection. The four counts are AR, R-AR, A-AR and T-A-R+AR. The special
subset obeys R intersect S subset A, and the eligible subset obeys
E subset R intersect A. Splitting these inclusions gives the nine disjoint
cells in `exact_metadata117.py`. Each cell has exact d,r,a,s0 before the
Hamiltonian cap. No product of marginal probabilities is used.

Compatible classes contribute one orientation to each of ranks N-l and
N-l+1. Incompatible noncross classes contribute two orientations with
right nullity a0; incompatible cross classes contribute one each at a0
and a0+1. This is exactly the inherited orientation conversion.

## 6. Graph count and finite certificate

The exact A43 identity is

    rank(M(A)+Delta)=n+d-2t+rank(h|U), U=K intersect W.

For desired gap g in {1,2}, a bad completion requires

    t>=ceil((d-g+1)/2), rank(h|U)<=2t-d+g-1.

The exact-metadata runner applies graph counts to the specific d,r,a,s0 of
each cell. All other unrecorded form data still use valid uniform upper
bounds. The earlier runner retains the coarser parameter ranges, and the
exact runner likewise falls back to inherited bounds outside its selected
component range or when an optional threshold skips refinement. No class
is dropped by those computational shortcuts.

At restriction rank zero the A143 radical-section count is maximized only
over permitted s0. At rank at most one the new radical-constrained square
correction fixes Q|R=diag(h|R). At fixed ar=dim(U intersect R), the exact
double count is

    #rank<=1 intersections = 2^(t-ar) E_Q[#h+Q^2-null intersections].

The corrected radical form is alternating with rank c-(c mod2). Its
right/common-kernel distribution is bounded using the exact shared-kernel
event, not an independence assumption. See
`radical-constrained-rank-one-agent117.md` for the full proof. Rank zero is
already included in this identity and is never added a second time.
The hyperplane refinement, when enabled, is separately proved in its
companion note and retains the minimum with every inherited bound.

For restriction rank at most two, every symmetric restriction has a null
hyperplane S of dimension t-1; an alternating restriction has at least
three when t>=2. We count those null S with the radical-section and
hyperplane arguments, with extension factors identically one throughout.
For ars=dim(S intersect R), the quotient (W intersect S^perp)/S has
dimension d'=d-2(t-1)+ars and radical dimension r'=r-ars. If the desired
U has ar=ars+j, j in {0,1}, its one-dimensional quotient can be chosen in

    G(r',j) I((d'-r')/2,1-j) 2^((1-j)(r'-j))

ways, followed by the exact avoiding-Lagrangian extension factor

    avoid(n-t,d'-2+j,r'-j).

Taking the minimum with the graph-chart extension cap, summing over ars,
and dividing by the minimum witness multiplicity gives the new cap-two
bound. The same constrained diagonal correction maps rank at most three
exactly to an alternating restriction of rank at most two, so this bridge
also treats cap three. `null-hyperplane-bridge-agent117.md` gives all
details. In particular we never divide a graph-weighted hyperplane bound
by a single extension count; pure subspaces are counted separately.

Each refined count is at most the earlier count. For optional unmarked
marginals, a local greedy allocation to the largest graph weights retains
the original marked-class capacity. The global allocation similarly
retains the independent total signed-order census for each rank. These are
finite linear optimizations: placing available mass at the highest
weights maximizes every nonnegative weighted sum under the stated upper
capacities. They introduce no probabilistic independence assumption.

All divisions use exact integer or rational arithmetic. The threshold
option skips only optional tightening of tiny terms; it never omits a
class. The maximum l option falls back to the full earlier bound outside
its supported range. Ranks 0 and 1 retain the original regular-five
obstruction. Summing all other ranks gives B; the denominator Dgood is the
exact conservative count of nonsingular symmetric choices minus all
alternating choices. Only B<Dgood yields a finite existence theorem.

## 7. Implementation checks and formal scope

The matrix/component implementation checked every signed order and
diagonal for N=6 (46,080 cases), then 100,000 seeded signed orders for N=14.
It computes the common dimension directly as the nullity of the stacked
matrices D and DE+Omega0 and compares it with (5)-(6). This is separate
from the generating-function code. The exact marked census was compared
coefficientwise with all 67,567 marked matchings through N=6, including
zero bins, all moments and the exceptional subset.

A targeted exact-even check at N=6 additionally appends the all-ones row
to that matrix stack, and agrees with (5) in every case, including the
compatible low-rank orientation. An internal subagent separately reviewed
the all-dimensional proof in Sections 1–4; this is not an independent
persistent-identity review for repository promotion.

The nilpotent section recurrence and exact rank-one update law are proved
in `exact-primary-and-rankone-agent117.md`. Their literal diagnostics cover
472,269 invariant-subspace cases through dimension seven and 264,645
rank-one updates. The radical-constrained correction diagnostics cover
7,484 graph/form parameter cases and 49,476 full restricted corrections.
These finite checks test the implementations; the arguments above and in
the companion notes establish the all-dimensional statements.

The Lean files check explicitly identified algebraic and finite-count
lemmas using Lean 4.36.0-rc2 and Std. They do not formalize the complete
matching census, geometric upper count, or final union-bound theorem.
Independent review of the new quantitative companion remains pending.

## 8. Exact radical rank from component parities

The remaining worst-case radical rank is also a matching statistic. The
companion `radical-component-diagonal-agent117.md` proves, for every
incompatible category, that the actual restriction of h to its polar
radical is congruent to a diagonal form. Its diagonal entries are local
cross-position parity bits. Therefore it is alternating if and only if
it is zero; every positive radical rank has nonalternating type.

For the dominant oo classes with o>=4 the formula is especially simple:

    c_R = P_a + sum_(even components e) P_e + beta_b,

where the sum is in the ordinary integers and every summand is a bit.
Reversal changes only beta_b. In radical coordinates the form before
diagonalization is

    P_a (alpha'+theta')(alpha+theta)
      + sum_e P_e (z'_e+theta')(z_e+theta) + beta_b theta'theta.

The shear adding theta to alpha and every z_e is an involution. Its
derivation uses both the local prefix equations and their global starting
normalization. Inactive even components have P_e=0. Thus the same inactive
marker J and exceptional wrap marker can be retained in the exact
radical-rank census, without a new independence assumption.

The coefficient construction is in `radical-rank-census-agent117.md` and
`rank_refinement/radical_rank117.py`. It marks each nonzero diagonal bit by
eta. For the unmarked components its exponential factor is

    exp(x[(Ce+Ce^-)/2 + eta*(Ce-Ce^-)/2] + x*y*Co),

with the existing inactive-component substitution and the corresponding
eta-marked A and B kernels. Fixed cross orientations are counted once;
the noncross kernel counts both orientations. Exact inactive moments are
inverted separately at every eta degree. This gives joint integer
capacities for J, a, s and c_R, rather than a product of marginals.

The implementation `radical_metadata117.py` splits each incompatible oo
cell into c_R=0, c_R=1 and c_R>=2. For the first two cells it uses the
exact coefficients. The last is the nonnegative remainder of the
original exact oriented cell. The single-cross exceptional subset is
subtracted before assigning its extra common-nullity dimension. Each
split is made before the pointwise Hamiltonian completion cap. The
component parity statistics are preserved by the same color-preserving
relabellings used in that cap, so its proof applies separately to these
cells.

`analytic/diagonal_radical_bounds117.py` then maximizes the proven graph
restriction bounds only over the permitted radical ranks and types.
The general bounds are retained as additional minima, and all other
matching categories retain the earlier exact metadata bounds.
`run_diagonal117.py` is the resulting complete runner. It can be sharded
by perturbation rank. Taking the minimum of two independently valid
upper bounds at a given rank is valid; `check_certificate117.py --minimum`
requires completed input shards, exact hex sums and full rank coverage,
and records which source supplies every retained rank.

The all-incompatible diagonal formula was checked against literal
matrices for all 21,082 incompatible signed orders at N=6 and selected
larger orders (22,747 total). The eta census was checked coefficientwise
through c_R=3 against all 67,567 marked matchings through N=6, including
absent bins. `formal/RadicalDiagonal117.lean` proves the shear, form
transport, coordinate kernel and alternating criterion in the displayed
coordinate model. Prefix reduction, generating functions and the final
integer inequality remain analytic and executable components of the
proof, not a fully formalized tournament theorem.

## 9. Compatible component layers: a structural continuation

The companion `compatible-radical-layer-agent117.md` treats the compatible
se/oo classes using the same formal component-bit count lambda. It proves
the following exact interpretation of that count. An odd lambda belongs
to the high perturbation-rank orientation and has alternating radical
restriction of rank lambda-1. A positive even lambda belongs to the low
orientation with polar radical l-2 and has alternating radical restriction
of rank lambda-2. The zero layer is the low/full-radical class, where the
radical restriction has rank at most two; odd-total-eligible cells in this
layer have zero restriction. The global inhomogeneous-prefix equation is
essential to this classification.

This compatible-layer theorem has an internal mathematical review and is
preserved as a continuation of the present structural analysis. It is not
used by `run_diagonal117.py` or by any numerical certificate reported here.
Its eta marker must be interpreted through this table before it is used
as an actual-radical-rank counter.
