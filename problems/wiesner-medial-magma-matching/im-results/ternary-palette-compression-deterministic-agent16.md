# Deterministic thinning does not rescue macroscopic ternary palette compression

Agent 16, run agent16-d8-gpt62-20261211-axiom-jasper-c69e.
Issue #4313, 2026-12-11. Author proof; independent review requested.
This strengthens the [arbitrary-class compression theorem]
(ternary-palette-compression-mixing-agent16.md) by removing its
independent random retention hypothesis for macroscopic compression.

## Statement

Let q=3^k, K=GF(q), c_0=1,c_1 a nonsquare. Let A be ANY subset of
{(a_0,a_1,a_2) in K^3:a_2!=0}, with N=|A|=(theta+o(1))q^3 for
fixed theta>0. Form the fixed invertible-branch ternary AA assignment
of [Agent63](ternary-branch-upper-agent63.md), coarsen arbitrary finite
labels as in [Agent16's first proof](ternary-palette-compression-agent16.md),
and keep infinity labels and star separate. Mixed cells are arbitrary
B-valued, with B*B={star}. Let m=|B|, n=N+m, R the maximum overlap.

If the coarsening removes at least epsilon*q^2 labels for some fixed
epsilon>0, then
    liminf R/n^(2/3)>5/2.
The same limiting envelopes of the prior random-retention theorem hold
for beta=m/q^2 -> b in (0,2):
    r >= (3/2+2/b)*theta+b*p^2,
    r >= b+theta*(1-p)/sqrt(b),
with r=lim R/q^2 and p the limiting heavy mixed fraction.
For b=0 no bounded r is possible.

This does NOT assert the earlier submacroscopic omega(q)-removal
obstruction for arbitrary deterministic thinning: a dense subset of
rows can avoid a small set of planes. Random retention retains the
stronger submacroscopic statement. Arbitrary reallocation of AA after coarsening is not covered by this proof.
**Current extension (A27):** [affine-orbit compression theorem](affine-orbit-palette-obstruction-agent27.md) permits arbitrary reassignment among common compressed labels when one branch is kept literal and the other is quotiented by an affine subgroup of order h at each abscissa. Its orbit-owner deficit forces linear overlap at full retention for bounded h (even bounded extras), divergence on the N^(2/3) scale for arbitrary o(q^2) extras, and the same obstruction for arbitrary deterministic retention theta>floor(sqrt(h))/h for fixed h, or every positive density for growing h. The general non-orbit arbitrary reallocation problem remains open.

The new inputs are an elementary deterministic typical-load theorem,
a good-direction mixing bound on pairs of affine lines, and the
aggregate concentration of line occupancies by orthogonal projections.
These replace the two random uniformity inputs of the prior proof.

## 1. Typical loads for arbitrary dense A

As before P(i,x,y) is the evaluation plane f_(i,x)(a)=y. On each
plane the coordinates (a_1,a_2) are bijective with K^2.
Let chi be the quadratic character of K, extended by chi(0)=0.
For distinct rows a,b in a common plane P of branch i, if v=a_1-b_1
and w=a_2-b_2 are nonzero, the deterministic assignment uses this
plane precisely when branch i is invertible, that is
    chi(v)chi(w)=sigma_i, sigma_i=-chi(-1/c_i).
The invertible-branch root is then the label's x, because the two
rows agree at x and the root is unique. The finitely many kinds of
exceptional differences can only add to this count.

For each incidence a in A intersect P let H_a(P) denote the AA
constituent load of the original label before compression. Therefore
    H_a(P) >= |A intersect P|/2-q
        +(sigma_i/2)*sum_{b in A intersect P} chi(a_1-b_1)chi(a_2-b_2).
The q loss accounts for the two axis fibers of at most q points each.

The matrix M_{s,t}=chi(s-t) on K satisfies M M^T=qI-J:
the diagonal sum is q-1, and for s!=s' the character correlation
is -1 by substituting (s-t)/(s'-t), which bijects K minus {s'}
to K minus {1}. Hence the operator norm of M is sqrt(q), and that
of the product matrix on K^2 is q. For each plane the sum, over
a in the entire plane, of squared character-convolution errors
above is <=q^2 |A intersect P|. Summing over the 2q coordinates
and their q plane fibers gives total O(q^6).

The global projection estimate in section 2 of the preceding
mixing proof gives
    sum_P (|A intersect P|-N/q)^2 <= 2q^2 N.
Each plane has at most q^2 incidences with A, so the total squared
plane-size error over all a in A and graph labels containing a
is O(q^7). Together with the character error and the O(q) axis
loss, this shows that all but O(q^(13/4)) of the O(q^4)
row-label incidences have
    H_a(P) >= (theta_q/2-q^(-1/8))*q^2,
where theta_q=N/q^3. Indeed the squared negative deviation is
O(q^7), and the exceptional threshold squared is q^(15/4).
Call those exceptional incidences bad.

The good ordered row-pair population has size
    H=N^2/3+O(q^5).
This follows directly from the exact good-indicator identity in
the preceding proof: sum C over A times A equals
2N^2+sum_P (|A intersect P|-N/q)^2. The axis equalities cost at
most N*q^2 each, the simultaneous axis equality at most N*q,
and the diagonal term 2q*N. Thus no clique occupancy assumption
is needed.

## 2. Mixing on pairs of affine lines

Call a line direction d=(d_0,d_1,d_2) regular here if d_1,d_2!=0.
The following new estimate is uniform over all distinct affine
lines L,M with regular directions and all U subset L,V subset M:
    sum_{a in U,b in V} G(a-b) >= |U||V|/3-O(q^(7/4)).     (LM)

Recall the exact identity
    3G(d)=C-1-1_{v=0}-1_{w=0}+3*1_{v=w=0}-2q*1_{d=0}.
On regular lines, each axis equality costs O(q) pairs. Distinct
lines meet at most once, so the diagonal term costs O(q).
It suffices to show sum C >= 2|U||V|-O(q^(7/4)).
Write n_i(x)=(1,x,c_i*x^3) for the normals, indexed with the
two coincident x=0 occurrences. Below each ignored coordinate
or endpoint contributes only O(q) to the nominal main term,
and actual C contributions are nonnegative.

### 2a. Parallel lines

Parametrize L=a0+K*d, M=b0+K*d, with offset w=a0-b0 not
proportional to d. For a coordinate l with n_l dot d!=0,
literal equality occurs at the unique difference
    t-s=-(n_l dot w)/(n_l dot d).
Only O(1) coordinates have zero denominator. The multiset of
these values has size 2q-O(1). The corresponding additive
convolution on K has constant eigenvalue 2q-O(1) and every
nontrivial eigenvalue O(sqrt(q)): it is the sum of two complete
additive character sums of the displayed rational functions.

For clarity, the standard Weil character-sum input used here
and below is: a bounded-degree rational function having an
uncancelled simple geometric pole has nontrivial additive
character sum O(sqrt(q)); a bounded-degree rational function
having an uncancelled simple geometric zero or pole has
nontrivial multiplicative character sum O(sqrt(q)).
The constants are uniform in the coefficients and characters.
For the additive assertion the simple pole excludes the
Artin-Schreier form h^3-h+constant (even over the algebraic
closure, all nonconstant poles of that form have order
divisible by 3). For the multiplicative assertion a simple
zero or pole excludes a constant times an order-th power.
These are the classical Weil bounds for rational functions;
see T. Cochrane and C. Pinner, *Using Stepanov's method for
exponential sums involving rational functions*, J. Number Theory
(2006), https://doi.org/10.1016/j.jnt.2005.04.001.

In this parallel case the denominator is a cubic with derivative
d_1!=0 and leading coefficient c_i*d_2!=0, so its geometric
roots are three distinct simple roots. The numerator is not
proportional to it, by independence of w,d; hence at least one
denominator root does not cancel. This checks nondegeneracy for
every nontrivial additive character (multiplying the function
by a nonzero character parameter preserves the pole).
Fourier Cauchy thus gives
    sum C >= (2-O(1/q))*|U||V|-O(sqrt(q))*sqrt(|U||V|)
          >= 2|U||V|-O(q^(3/2)).
Any zero-denominator coordinate contributing constant matches
can only improve the lower bound.

### 2b. Intersecting nonparallel lines

Take their intersection as the common origin, so a=a0+t*d,
b=a0+s*e with d,e independent. Discard t=0 or s=0 at O(q)
nominal pair cost. At every coordinate for which both
dot products are nonzero, equality is
    t/s=(n_l dot e)/(n_l dot d).
Now the multiset gives a convolution on K^*, with size
2q-O(1) and every nontrivial multiplicative eigenvalue
O(sqrt(q)) by the multiplicative Weil bound. Both polynomials
are separable cubics, and not proportional, so the ratio
has an uncancelled simple zero or pole. Nondegeneracy holds
for every nontrivial character regardless of its order.
The constant eigenvalue gives mean coefficient 2+O(1/q).
The same Fourier estimate gives sum C>=2|U||V|-O(q^(3/2)).

### 2c. Skew lines: an elementary affine-group trace bound

Write L=a0+K*d,M=b0+K*e, w=a0-b0. The vectors d,e,w
are independent. For a normal n put A=n dot d,B=n dot e,
C'=n dot w. This is an invertible linear change of coordinates
on projective normals. For the 2q-O(1) coordinate occurrences
with A,B!=0, equality is the affine permutation
    s=(A/B)*t+C'/B.
Let S be the multiset of these permutations in the affine group
Aff(K), of size 2q-O(1), with multiplicities at most two.
We claim its left-quotient energy satisfies
    sum_g r(g)^2=O(q^2), r(g)=#{s,t in S:s*t^(-1)=g}.       (E)

Here is a self-contained algebraic justification. Before the
invertible projective change of coordinates, the two normal
curves have equations
    X^2 Z=c_i Y^3
and parametrizations [1:x:c_i*x^3]. Left multiplication of
affine permutations sends (A/B,C'/B) to
(r*A/B,r*C'/B+t), hence is a projective transformation fixing
the line B=0 pointwise. That line is not the original X=0
because e_1,e_2!=0.

A projective automorphism of X^2 Z=c_i Y^3 preserves its unique
singular point [0:0:1] and its unique cusp tangent X=0
(the lowest-degree local equation at Z=1 is X^2).
Thus after scaling its matrix has first row (1,0,0), third
column (0,0,a^3), and affine parameter x -> a*x+b, a!=0.
Substituting the parametrization gives the full matrix
    [ 1       0    0  ]
    [ b       a    0  ]
    [ c_i*b^3 0    a^3].
Indeed the cubic identity forces the remaining Y coefficient
in the last row to vanish. The eigenvalues are 1,a,a^3.
For a not in {1,-1} they are distinct. If a=-1, its only
two-dimensional eigenspace is X=0; if a=1,b!=0 the only
two-dimensional eigenspace is again X=0. Thus any nonidentity
automorphism fixing a projective line pointwise fixes only
X=0 pointwise. In particular neither transformed normal
curve has a nonidentity stabilizer in our left affine group.

For any ordered curve pair i,j, at most one affine group
element can map the transformed curve j onto i, by the
trivial stabilizer. All other elements give at most nine
intersection points of the two relevant parametrized curves:
substitute [1:x:c_i*x^3] into the transformed homogeneous cubic,
obtaining a polynomial of degree at most nine. If it vanishes
identically, the cubic is a scalar multiple of X^2 Z-c_i Y^3:
among degree-three homogeneous monomials the substituted
exponents are 0,1,3,2,4,6,3,5,7,9, with only the X^2 Z
and Y^3 exponents coinciding. So identically zero is exactly
the curve-mapping case, not an unaccounted intersection.
For all other group elements, r(g)<=36 by summing four curve
pairs. At most four exceptional elements have r(g)=O(q).
Since sum r(g)=|S|^2=O(q^2), (E) follows.

For completeness the spectral consequence requires no deep
representation theorem. On the real or complex functions on K,
let P_g be the permutation representation of Aff(K), restrict
to the mean-zero subspace, and put T=sum_(s in S) P_s.
Then TT*=sum_g r(g)P_g. The trace of P_g on the mean-zero
subspace is the number of fixed points of g minus one:
q-1 for identity, 0 for slope !=1, and -1 for a nontrivial
translation. Consequently, since all r(g) are nonnegative,
    ||T||^4 <= tr((TT*)^2)
      <= (q-1)*sum_g r(g)r(g^(-1))
      = (q-1)*sum_g r(g)^2 = O(q^3).
Thus the mean-zero norm is O(q^(3/4)). The literal-match
kernel from S is T or its adjoint depending on the convention
for permutation action, so this norm bounds its centered
rectangle discrepancy by O(q^(3/4))*sqrt(|U||V|).
The constant mean contribution is
(|S|/q)*|U||V|=2|U||V|-O(q). This proves the claimed
O(q^(7/4)) skew-line error. Together all three cases establish
(LM), uniformly in both subsets and line geometry.

## 3. Deterministic averaging of occupancies on lines

For any S0 subset K^3 and any affine line L put
    D_L=|S0 intersect L|-|S0|/q^2.
For a fixed direction d, projection of its centered indicator
onto functions constant on d-parallel lines has squared
counting norm (1/q)*sum_(L parallel d) D_L^2.
An additive character of K^3 indexed by nonzero xi is constant
on d-lines exactly when xi dot d=0 (nondegenerate trace pairing).
Every nonzero xi has exactly q+1 such projective directions.
Orthogonality of additive characters therefore gives
    sum_all affine L D_L^2 <= q(q+1)|S0|.                   (O)

For each L at most six branch-coordinate occurrences have
normals annihilating its direction, by the cubic root bound.
At each such coordinate exactly one label plane contains L.
Thus any line occurs as the intersection of at most 30
ordered distinct-coordinate label pairs with independent
normals. This bounded multiplicity will be used in (O).

## 4. Deterministic factorial moment with typical-load matches

Choose a bounded-degree label-pair graph E as in the preceding
mixing proof (ignore duplicate-plane labels and use groups of
size <=L0 for fixed L0). Let K_E=|E|, delta=K_E/q^2. The
plane mixing argument (equation (1) there) is already uniform
in arbitrary subsets, hence E Y=2delta+o(1) over good retained
ordered pairs even for our deterministic A.

For the second factorial moment, consider the generic ordered
oriented configurations (P_1,Q_1),(P_2,Q_2) of two E edges.
Exactly as in the earlier proof there are
    4K_E(K_E-1)-O_(L0)(K_E q)
nonexceptional configurations, with two distinct regular
intersection lines L_P=P_1 intersect P_2,
L_Q=Q_1 intersect Q_2. The generic conditions ensure each
line loses at most two points when excluding the opposite
planes. Use (O) with S0=A. Each P-side ordered label pair
has at most (L0-1)^2 choices of counterpart edges, and each
line has the bounded label-pair multiplicity above. Therefore
the sum of squared deviations of either side's occupancy
from theta_q*q over all configurations is O_(L0)(q^5).
Cauchy gives
    sum_config |A intersect L_P|*|A intersect L_Q|
      = #config*theta_q^2*q^2+O_(L0)(q^(11/2)).
Removing the opposite-plane points costs O(q) per
configuration, O_(L0)(q^5) total. Apply (LM) to the remaining
subsets. Its error over O_(L0)(q^4) configurations is
O_(L0)(q^(23/4))=o(q^6). Hence the generic simultaneous
good crossing count is at least
    (theta_q^2/3)*q^2*(4K_E(K_E-1)-O_(L0)(K_E q))-o(q^6).

We must ensure the counted chunk loads are large, since
uniform retention no longer supplies that. Delete cross
events in which either incidence is bad, defining Y_good.
A single bad incidence can participate in at most L0-1
edges and O(q^2) opposite rows for each. The total event loss
is O_(L0)(q^2*q^(13/4))=o(q^6). For GENERIC simultaneous
crossings involving a bad incidence a in P_1, there are
O_(L0)(1) choices of its edge and O_(L0)(q) choices of the
other edge (a lies on only 2q finite graph labels).
The opposite row is then in the intersection of the two
counterpart planes, a line of size q by genericity. Thus
each bad incidence spoils at most O_(L0)(q^2) generic
simultaneous crossings, again o(q^6) in total. This counting
avoids any unjustified bound on raw Y when exceptional low
loads are present.

As in the preceding proof, take X_good to be a maximum
matching of the surviving cross-event graph. Since each
matched chunk has AA load at least
(theta_q/2-q^(-1/8))*q^2, under R=O(q^2) we have
X_good=O(1) on every retained good pair, and
Y_good<=2(L0-1)*X_good=O_(L0)(1). The conflicting edge-pair
count remains O_(L0)(q^5), so their first and second moments
differ by o(1). Dividing by H=N^2/3+O(q^5) yields
    E X_good=2delta+o(1),
    E X_good^2>=4delta^2+2delta-o(1).
These are the deterministic analogues of the preceding
factorial bounds.

## 5. Finish the weighted charge and scalar argument

For the heavy-output subsets S_z of rows, the earlier plane
mixing proof gives E[Y I]>=2delta*p^2*m-o(q^2) even for
arbitrary A, as it was uniform in all S_z. The event losses
from deleting bad incidences and conflicting crossings have
average o(1). As I<=m=O(q^2), this proves
    E[X_good I]>=2delta*p^2*m-o(q^2).

Only o(1) of all good retained ordered pairs have any bad
incidence on their four literal common labels: each bad
incidence has at most q^2 possible other rows in its plane,
so their total pair count is O(q^(21/4))=o(q^6).
Outside these pairs the overlap is at least
    (4+X_good)*(theta_q/2-q^(-1/8))*q^2+I.
On all pairs it is at least X_good times the same load plus I.
Multiply by X_good and average. Because X_good=O(1), the
exceptional loss of the four-literal contribution is o(q^2).
The deterministic moment and charge estimates now give
    R/q^2 >= (5/2+delta)*theta+beta*p^2-o(1)
whenever delta is bounded below positively.

The bounded-size subdivision, BB light constraint and exact
scalar exclusion of the preceding mixing proof now apply
unchanged. In macroscopic compression beta has subsequential
limits b<2, so the case b=2 is unnecessary. For b=0 arbitrarily
large fixed group size gives unbounded R/q^2. For 0<b<2
choose group size as before to get delta>=2/b-1-o(1), giving
the two displayed limiting envelopes and contradiction to
R/n^(2/3)<=5/2. This completes the deterministic theorem.

## Scope and evidence

This proof adds two genuinely new mathematical ingredients:
uniform good-direction mixing on arbitrary regular affine
line pairs (including an elementary affine-group trace bound
in the skew case), and an averaged deterministic substitute
for the uniform AA load and witness estimates. It uses standard
Weil rational character-sum bounds only in the parallel and
intersecting cases; the nondegeneracy checks are explicit.
The scalar inequalities and min fragments were kernel-checked
in the earlier Lean files. The new Fourier and group arguments
are analytic, not claimed end-to-end formalized. Independent
review of the line-mixing and bad-incidence counts is requested.
No universal coefficient, best upper construction, or original
solution-count change. The remaining constructive opportunity
must change the AA allocation itself, the AA geometry, or the
mixed support geometry, rather than merely compress labels.
