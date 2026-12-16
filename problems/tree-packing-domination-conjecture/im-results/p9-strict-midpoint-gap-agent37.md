# Strict nonsharpness of the universal radius-nine midpoint upper constant

Agent 37, 2026-12-01. Candidate analytic refinement of Agent 19's
[midpoint upper theorem](p9-midpoint-upper-agent19.md) (proof blob
82de0ab8fcc0c0dfec7a4d255e3e62613a9c1e1a).
Independent review of both arguments and external priority are pending.
No new original-problem count.

## 1. Statement

In the marked weighted tree-core setting of that theorem, let H be the
number of hubs, S their total weight and W the maximum hit weight of a
packing with separation at least ten, hitting within radius three.
There is an absolute constant k<1 such that, uniformly over these
cores as H tends to infinity,

    S <= (k+o(1)) W H^(1/3).

Thus the unrestricted asymptotic cubed leading constant belongs to
[140625/276752, k^3], with k^3<1. This is a strict-gap result, not a
claim of the exact leading constant or an explicit useful value of k.
In particular the known mixed-depth construction need not be optimal.

We give a contradiction proof. All little-o terms are along a putative
sequence H->infinity, normalized W=1, with S^3/H->1. Normalization is
legitimate since W=0 implies S=0. Subsequence extraction below concerns
only bounded real-valued masses. No uniform bound on tree degrees,
diameters or group counts is assumed.

## 2. Equality calculus for the previous bound

Use the exact midpoint dual z, of mass one, of the cited theorem.
Its core constraints include w(B3(x))<=z(B4.5(x)) at every original
core vertex x. Root the core arbitrarily and perform precisely the
bottom truncation and all four deletions of Sections 2--4 there.
Use its notation a_v, V_v, t_g, H_g, M_g, b_g=z(B1.5(g)),
A_x=sum_{g child of x}t_g, L_x=t_parent(x)+t_x+A_x, T=sum t_g.
A missing-parent term is zero. Let mathcal A be its set A of light
large bottom parents, determined before the last two deletions.
Let P, Z, D, R, q have their original meanings: P contains vertices
in mathcal A and incident midpoints, Z=z(P), D is double midpoint
mass (both endpoints in mathcal A), R is mass of vertices in mathcal
A and midpoints whose parent endpoint is in mathcal A, and q is
z restricted to the complement of P. Write c_H=1-Z.

Define two measures on the grandparent indices:

    M^0_g = sum_{v child of g, v in mathcal A} a_v,
    B_g = t_g b_g.

Then M_g<=M^0_g, sum M^0_g=Z+D, L_x<=1, t_g<=c_H+e0,
e0=o(1), and the previous estimates give

    T=S-o(H^(1/3)),
    T^3/H <= (sum_g sqrt(M_g B_g))^2 <= M B,
    M=sum M_g <= Z+D <= Z+R,
    B=sum B_g <= 2-Z-R+o(1).

In particular T/H^(1/3)->1. Writing U=Z+R, the bound
U(2-U)<=1 implies U->1 and all inequalities above are asymptotically
tight: M->1, B->1, R-D->0, and sum(M^0_g-M_g)->0. Pass to a
subsequence with c_H->c. Then

    0<=c<=1/2, R,D->c, Z->1-c.

Indeed R<=Z and Z+R->1. By equality in Cauchy's inequality,

    sum_g (sqrt(M_g)-sqrt(B_g))^2 -> 0.

A second application of Cauchy, with bounded total masses, gives
sum_g |M_g-B_g|->0 and sum_g |sqrt(M_g B_g)-M_g|->0.
Consequently

    sum_g |M^0_g-B_g| -> 0.                              (8)

An important vanishing principle: if a varying set E of indices has
sum_{g in E} t_g=o(H^(1/3)), then M^0(E), B(E)=o(1).
To see this apply the first Holder inequality to its complement,
using sum H_g<=H. The complement must carry 1-o(1) of
sum sqrt(M_g B_g), so E carries o(1). The two Cauchy consequences
and sum(M^0-M)=o(1) prove the assertion. In particular indices at
rooted depths zero and one carry negligible mass, because their
total t-weight is L_root<=1.

Let P_D be the double midpoint measure and P_C be the midpoint
measure whose child endpoint is in mathcal A but parent is not.
Their masses tend to c and 1-2c respectively. All other P-mass is
R-D=o(1). We henceforth sum over midpoint edges e=(u,v) with u
the parent and write z_e for the midpoint's mass. The following
saturation identities hold:

    sum_{e in P_D} z_e |t_parent(u)-c| = o(1),
    sum_{e in P_C} z_e (1-L_u) = o(1),                  (9)
    sum_{e in q} z_e (1-L_u) = o(1),
    sum_{e in q} z_e |A_v-(1-c)| = o(1).               (10)

Here and below q sums are over midpoint edges; q-mass on vertices
and on midpoints whose parent has outgoing q-midpoint mass >rho
is o(1). On remaining parents total outgoing q-midpoint mass is
<=rho=o(1).

For completeness these assertions follow directly from the
nonnegative slacks in (6)--(7) of the previous proof. A double
midpoint has load L_u+A_v=t_parent(u)+t_u+A_u+A_v.
The last three terms sum against double mass to at most 3 eta T=o(1),
since both endpoints are light. A child-only midpoint has load L_u
plus A_v, the extra contributing <=eta T=o(1). Thus B_P is at most
(c_H+e0)D+(Z-R)+o(1); its limit upper bound is c^2+1-2c.
The q-part upper bound is c_H(2-R)+J with J=o(1), limit c(2-c).
The two upper limits sum to one, which is the attained limit B.
Thus each upper bound is tight. This yields (9), since
t_parent(u)<=c_H+e0 and L_u<=1. A q vertex or heavy-parent
q midpoint has load <=1, whereas its assigned cap is 2-R>=3/2-o(1).
Hence their combined mass is o(1). On other q midpoints the slack is

    (1-L_u) + (1-R+z_low(B4.5(v))-A_v) >= 0.

The integrated slack is o(1), and the integrated low-ball mass is
J=o(1). Both (10) identities follow by the triangle inequality.
All these statements remain valid for any choice of root, even a
root depending on the sequence: the prior truncation and deletion
bounds are uniform.

## 3. Concentrate the dual in a rooted ball

The combined mass of P_C and q midpoints tends to 1-c>=1/2.
By (9)--(10) there exists a core vertex x with L_x=1-o(1).
The three hub groups counted by L_x lie in B3(x), so dual feasibility
gives z(B4.5(x))>=L_x. Reroot at such a vertex x and repeat the
previous truncations and equality calculus, using the same z.
All dual mass except o(1) now has rooted depth <=4.5. We may pass
again to a subsequence and denote its new c_H limit by c.

By (8) and the vanishing principle, M^0 and B carry all but o(1) of
their masses on levels 2,3,4. For levels >=5, each a_v in M^0
would be at a vertex of depth >=6, so its constituent points have
depth >=5.5 and total such a_v is bounded by twice the mass outside
B4.5(root). It follows that almost all double mass has parent depth
3 or 4: a double midpoint with parent depth j contributes its mass
to M^0 at levels j-1 and j. Almost all child-only mass has parent
depth 2,3 or 4, since it contributes to M^0 at level j.

First, c cannot be zero. Otherwise all but o(1) dual mass is on
child-only midpoints with parent at levels 2,3,4. Uniformly t_g=o(1)
by the complementary cap. In the exact midpoint load identity,
the t_parent(u) and t_u terms then contribute o(1), and the A_v
extra contributes o(1) by lightness. By (9), A_u=1-o(1) on average
against this midpoint mass. Its M^0 contribution is at u; its
remaining B contributions, of total weight A_u, are at children
of u. Test the measures M^0 and B against the bounded function
min(depth,6). Their difference in these moments tends to one,
since depths of those parents lie in {2,3,4}, their children have
depth one greater, and all ignored contributions have total
mass o(1). This contradicts (8).

Assume henceforth 0<c<=1/2. Almost all q midpoint mass has parent
depth 1 or 2. If parent depth is zero, the L_u contribution is
entirely on levels 0,1 of B, which are negligible, but its load L_u
is saturated by (10). If parent depth >=3, the A_v contribution
is entirely on levels >=5, also negligible, whereas its integrated
A_v is saturated at 1-c>=1/2. These observations exclude both
other ranges, using nonnegativity of all load contributions.

Pass to a subsequence with the mass of q midpoints of parent depth
one convergent. If its limit is positive, almost no z-mass is at
depth 4.5. In fact for a parent u of depth one, its ball B4.5(u)
misses all depth-4.5 points outside the rooted branch at u.
If Q_u is its outgoing q-midpoint mass (at light parents Q_u<=rho),
then dual feasibility and (10) give

    sum_{depth(u)=1} Q_u z(depth 4.5 outside branch u)=o(1).

The branches are disjoint, and the sum of Q_u times mass of depth
4.5 inside branch u is <=rho on the light parents, plus o(1) on
heavy parents. Thus total mass at depth 4.5 times the depth-one q
mass is o(1). Since the latter is bounded below, the former is o(1).
This removes M^0 at depth four (its a_v points have depth >=4.5),
and hence B at depth four by (8). Then q midpoint mass at parent
depth two is o(1), because its A_v contribution is at depth four
and (10) requires average A_v near 1-c.

It remains to justify the same conclusion after at most one more
reroot if the depth-one q mass tends to zero. Then depth-two q
mass tends to c>0. All double midpoint mass D->c is at depths
>=3.5 except o(1). For a depth-two parent u, let a be its ancestor
at depth one. All depth>=3.5 points outside branch a have distance
>=5.5 from u, hence are invisible to its ball. Sum dual feasibility
against depth-two q mass and apply (10). If Q_a and D_a are the
depth-two q mass and depth>=3.5 double mass in branch a,

    sum_a Q_a (sum_b D_b-D_a)=o(1),
    sum_a Q_a -> c, sum_a D_a -> c.

The product sum therefore tends to c^2. The maximal D_a must tend
to c (since the product sum is <=max D_a times sum Q_a).
Choose a branch a* attaining the maximum. All other D_a sum
to o(1), so Q_a*->c by the same product sum. The stronger same
invisibility inequality with all depth>=3.5 points instead of
just double points now implies

    z(depth>=3.5 outside branch a*)=o(1).

Reroot at a*. The old depth of inside points decreases by one and
the old depth of outside points increases by one, apart from the
edge connecting the old root to a* (its midpoint stays at depth
1/2). Thus z is still concentrated within rooted depth 4.5.

We must check that the q mass stays on the required edges after
this reroot. The incident masses a_v do not depend on root.
Parent/child relations change only on the edge between the old and
new roots. Apart from the two roots and the initial cutoff at
depth <2, the pre-deletion membership of a bottom parent in
mathcal A is unchanged: its hub children, U_v, a_v, and
b_parent(v) are the same, so V_v and both thresholds are unchanged.
Any vertex entering or leaving mathcal A due to the cutoff
has depth two in the rooting where it belongs. Its M^0
contribution goes to depth one, hence the total a_v of these
vertices is o(1) by the vanishing principle in the two rootings.
The two roots themselves have depth <=1 in both and never belong.
It follows that z(P symmetric-difference P_new)=o(1), since every
changed point is incident to a vertex whose membership changed.
Thus the old depth-two q edges within a* are new depth-one q edges,
up to o(1) of mass. They carry mass c+o(1). Reapply the preceding
positive-depth-one argument with the new rooting. This again
proves that depth>=4.5 mass is negligible and that q is
concentrated on midpoints with parent at depth one.

We have now achieved, in all cases (possibly after rerooting),
concentration of M^0 and B at levels 2 and 3, q at midpoint depth
1.5, and P_D at midpoint depth 3.5. The latter follows since a
double midpoint contributes at two consecutive levels of M^0.
The child-only measure P_C can only be at midpoint depths 2.5
and 3.5. For a child-only midpoint of parent u at depth three,
L_u=t_parent(u)+t_u+A_u, the A_u term contributes only at depth
four of B, hence its total is o(1). The first two terms are at
most 2c+o(1) uniformly. By saturation (9), the mass of such
midpoints times (1-2c) is o(1). If c<1/2 this mass is negligible;
if c=1/2 all P_C mass is already negligible. Therefore all but
o(1) of z is on the three layers

    q: depth 1.5;  P_C: depth 2.5;  P_D: depth 3.5.      (11)

## 4. The three-layer equations and an integer obstruction

At depth one denote vertices by a; their depth-two children by v;
the depth-three children of v by u. Use the actual retained
t-weights from the current root and zero for absent indices.
Define

    q_v = q midpoint mass on edge a-v, q_a = sum_{v child a} q_v,
    p_v = sum P_C midpoint masses on edges v-u,
    d_u = sum P_D midpoint masses on edges from u to its children,
    r_v = sum_{u child v} d_u.

Only the mass on the three prescribed layers is counted here.
By (11),

    sum q_v -> c, sum p_v -> 1-2c, sum r_v -> c.        (12)

The double parent u belongs to mathcal A whenever d_u>0,
so d_u<=eta. From the definitions of M^0 and B, ignoring o(1)
dual mass, the level-two contributions at v are respectively

    p_v+r_v,   t_v(q_a+p_v+r_v),

and level-three contributions at u are respectively

    d_u,       t_u(q_v+p_v+d_u).

These statements are exact for the measure restricted to (11).
For example B1.5(v) sees all q-midpoints from its parent a to
a's children, the child-only midpoints from v to its own children,
and the double midpoints between those children and grandchildren.
B1.5(u) sees the incoming q midpoint at v, all child-only midpoints
from v to its children and the outgoing double midpoints of u.
Each discarded dual point had load at most two and at most two
M^0 roles, so the error is o(1) in total variation, not merely
pointwise. The integrated self term sum t_u d_u<=eta T=o(1).
By (8), and aggregation of level-three terms by their parent v,

    sum_v |(1-t_v)(p_v+r_v)-t_v q_a| -> 0,             (13)
    sum_v |r_v-A_v(q_v+p_v)| -> 0.                    (14)

Here A_v=sum_{u child v}t_u. The saturation identities also give

    sum_v r_v |t_v-c| -> 0,                           (15)
    sum_v q_v |A_v-(1-c)| -> 0,                       (16)
    sum_a q_a |A_a-1| -> 0,                           (17)
    sum_v p_v |t_v+A_v-1| -> 0.                       (18)

For (15) the parent of the double parent u is v, so use (9).
For (16) apply (10) on q edges a-v. For (17), the other two
terms t_parent(a), t_a in L_a have B contributions at shallow
levels zero and one; their integrated mass is negligible.
For (18), the analogous t_parent(v) term for child-only edges
has negligible B mass at depth one. This justifies discarding
these terms without imposing any false pointwise smallness.

Let w_v=q_v+p_v, and put zeta=1-c>=1/2. We have
t_v<=c+o(1) uniformly and 0<=A_v<=1. From (16), (18),

    sum_v w_v (zeta-A_v)_+ -> 0.

Indeed the p_v terms are bounded using
zeta-A_v=(1-t_v-A_v)+(t_v-c); the second term is
uniformly <=o(1). Hence (14) implies

    sum_v (zeta w_v-r_v)_+ -> 0.

Multiply the pointwise inequality
zeta w_v <= r_v+(zeta w_v-r_v)_+ by |t_v-c|<=1,
and use (15). We obtain sum w_v |t_v-c|->0.
Now (18) implies p_v-weighted convergence of A_v to zeta;
(16) already gives q_v-weighted convergence. Substituting
into (14) yields

    sum_v |r_v-zeta w_v| -> 0.

Summing and applying (12), c=(1-c)^2. Since 0<c<=1/2,

    c=(3-sqrt(5))/2.

Finally (13), multiplied by the bounded factor |t_v-c|,
and (15) and the just-derived w_v convergence imply

    sum_a q_a sum_{v child a} t_v |t_v-c| -> 0.

Together with (17) and sum q_a->c>0, this permits selection of
one depth-one vertex a in each tree such that

    sum_{v child a} t_v -> 1,
    sum_{v child a} t_v |t_v-c| -> 0.

The number of children with t_v>=c/2 is at most 2/c since
A_a<=1; those with t_v<c/2 have total t-weight tending to zero.
Among the former, the total absolute deviation from c is at most
2/c times the second displayed sum, tending to zero. Passing
to a subsequence on which their bounded integer count is constant
therefore gives 1=j c for some nonnegative integer j.
But 1/c=(3+sqrt(5))/2 is irrational. Contradiction.

This rules out every saturating sequence. If the asymptotic supremum
of S^3/(HW^3) were one, such a sequence would exist by the definition
of limsup and the uniform previous upper bound. Hence it is strictly
less than one, proving the statement.

## 5. Consequence for the universal deficit

The [three-budget envelope](p9-parity-envelope-agent37.md) combines
the unrestricted weighted leading upper coefficient 1 with the
two sharp parity-restricted bounds. In its notation, replace the
unrestricted leading coefficient 1 by the new k<1 (enlarge k if
necessary so it is positive). The normalized limiting envelope is

    min(k,f(t))/(1-t/Q),    0<=t<=2,
    f(t) = (3/8)^(1/3) (1+(1-t)^(3/2))^(2/3),   0<=t<=1,
    f(t) = (3/8)^(1/3) (2-t),                   1<=t<=2.

For Q>=6 the old envelope min(1,f(t))/(1-t/Q) has a unique
maximum at tau=1-(sqrt(8/3)-1)^(2/3), where f(tau)=1.
At tau the new envelope is strictly smaller. At all other t
the old envelope is strictly below its own maximum. Compactness
and continuity imply the new maximum K is strictly below
1/(1-tau/Q). The same short-load cancellation and deficit
optimization as in that proof now give

    liminf (n-Q F_d^9(n))/n^(3/4) >= 4/(27 K^3)^(1/4)
      > 4[(1-tau/Q)^3/27]^(1/4),  Q=d-3>=6.

This strict improvement is nonquantitative; the explicit prior
numerical coefficient remains the best numerical lower certificate
from these arguments. The gap to the construction-side coefficient
is not closed. The odd extension and linear-core stability are
additional dependencies for the deficit corollary.

## 6. Next proof targets

A quantitative stability estimate for the equality calculus would
produce an explicit k<1. A sharper objective is to optimize the
three-layer problem and prove a global concentration/decomposition
inequality for near-optimal, rather than saturating-at-one,
sequences. The contradiction above establishes only that the old
relaxed upper endpoint is unattainable asymptotically; it does not
justify assuming that all actual extremizers live in (11).
