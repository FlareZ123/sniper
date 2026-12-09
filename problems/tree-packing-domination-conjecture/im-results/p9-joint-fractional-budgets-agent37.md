# Explicit radius-nine deficit improvement via fractional three-dual budgets

Agent 37, 2026-12-01. Candidate quantitative companion of the tree
packing-domination problem. Uses the earlier candidate sharp even
weighted geometry, odd core extension and core stability. Independent
review and external priority remain pending. No new original-problem count.

## 1. Statements

Consider weighted marked tree cores with H>=1 hubs, each with a
private leg of length at least three. As before a center hits within
radius three and allowed packing separation is ten. Let S be total
hub weight, W the maximum unrestricted hit score and W_pi the maximum
when centers must have bipartition parity pi in {0,1}. Suppose

    W<=Mbar, W_pi<=a_pi Mbar, 0<=a_pi<=1, t=2-a_0-a_1.

For every Q>=6, with sigma=3/20, the following uniform estimate holds:

    S <= Mbar [(1-t/Q)/(1-sigma/Q) H^(1/3) + O(H^(4/15))].    (1)

The error constant is absolute and independent of Q, core shape and
budgets. The new scalar certificate is exact computer-assisted
interval exhaustion, not a sampled optimization. No claim is made
that sigma or the resulting coefficient is sharp.

For every fixed integer d>=9, Q=d-3, and F_d^9(n) the maximum
minimum 9-packing d-distance domination number among n-vertex trees,

    n-Q F_d^9(n) >= 4[(1-3/(20Q))^3/27]^(1/4) n^(3/4)
                    - O_d(n^(7/10)).                        (2)

The explicit lower coefficients at d=9,10,11,12 are respectively
1.7217596, 1.7264875, 1.7300307, 1.7327848. This improves the
[separate parity envelope](p9-parity-envelope-agent37.md) with
tau=1-(sqrt(8/3)-1)^(2/3)=0.2627762..., whose coefficient at d=9
was 1.6968051. The earlier direct lower coefficient was 1.5304992.
The best known construction-side upper coefficients at d=9,10,11
remain 2.0525712, 2.0654940, 2.0751685; see
[the mixed-short family](p9-mixed-short-agent19.md). The matching
sharp universal odd coefficient remains open.

## 2. Joint bottom truncation

Normalize Mbar=1 (the case Mbar=0 is trivial). Interchange parity
names if necessary so a0>=a1. The exact subtree packing dual used
in the [unrestricted midpoint theorem](p9-midpoint-upper-agent19.md)
and [separate parity envelope](p9-parity-envelope-agent37.md)
gives a measure z on core vertices and midpoints for unrestricted
centers, and measures z_pi on core vertices for mono centers.
Their ball radii in original units are 4.5 and 4 respectively.
For the mono case, same-parity center distances are even, so
radius-four vertex balls are disjoint precisely at separation >=10.
For all three measures, project private-leg mass to its attachment
hub. This preserves relevant constraints (all positive-score
leg centers have depth <=3). Pad the measures at an arbitrary core
vertex if necessary to have total masses exactly 1, a0, a1.
Write mu_v and lambda_e for the unrestricted vertex and midpoint
masses, chi(v) for parity, and root the core arbitrarily.

Define

    a_v=mu_v+sum_{e incident to v}lambda_e,
    c_v=min(a_v,z_{chi(v)}(v)).

The private depth-three leg center of hub h has parity equal
to that of its parent v. The two dual constraints give bounds
by z(B1.5(h)) and z_{chi(v)}(B1(h)). Outside the portions
covered by a_v and z_{chi(v)}(v), respectively, these are
masses on h, its children and (for the first dual) its outgoing
or grandchildren's incoming midpoints. Each point has O(1)
roles over distinct hubs, since they are descendant roles
at bounded distance. Thus truncate w_h to min(w_h,c_v), zero
at a root hub, losing only O(1) total weight. Root loss <=1.

Group nonroot hubs by parent v, count k_v, truncated sum U_v,
so U_v<=k_v c_v. Drop parents of depth <2, losing <=1 since
their hubs lie in B3(root). Put g=parent(v), pi=chi(v).
Choose a hub child h of v and its depth-one leg center.
It hits every hub child of v and has parity pi. The two
core dual-ball intersections are B3.5(h), B3(h); outside
the descendant subtree of h they lie in B2.5(v), B2(v);
outside the strict descendants of v those lie in B1.5(g),
B1(g). The remainders over representative h and v charge
each point at most a constant number of times, by ancestor
counting. Consequently truncating again to

    b_g=min(z(B1.5(g)), z_pi(B1(g))),
    V_v=min(U_v,b_g)

loses O(1) more total weight. Here pi=1-chi(g) is the same
for every child v. Scale hub weights within each group to
the new total; any later group deletion simply zeros them.

For any collection of retained groups put

    t_g=sum_{v child of g}V_v, H_g=sum retained k_v,
    M_g=sum retained c_v, A_x=sum_{g child of x}t_g,
    L_x=t_parent(x)+t_x+A_x, T=sum_g t_g.

All missing-parent terms are zero. By Cauchy,

    t_g^2 <= H_g b_g M_g.

The three disjoint sets of hubs counted by L_x lie in B3(x),
so L_x<=a_{chi(x)}<=1. Also A_x<=a_{chi(x)} and
sum_g H_g<=H. Write

    B^u=sum_g t_g z(B1.5(g)),
    B^m=sum_g t_g z_{1-chi(g)}(B1(g)).

Holder followed by Cauchy gives

    T^3/H <= (sum_g sqrt(M_g t_g b_g))^2
             <= (sum M_g) min(B^u,B^m).                       (3)

The unrestricted load identity is exactly the one of the
midpoint theorem: vertex x has coefficient L_x, and midpoint
e=(u,v) with parent u has coefficient L_u+A_v. Every coefficient
is <=2. Thus B^u<=2, sum M_g<=sum a_v<=2, and
T<=2 H^(1/3) at every deletion stage.

## 3. Fractional allocation and complementary caps

Use the thresholds eps=H^(-7/15), eta=H^(-8/15),
theta=H^(-1/6), rho=H^(-1/15). Drop small V_v<eps,
losing <=sqrt(2H eps) by Cauchy and V_v<=k_v a_v.
Drop heavy a_v>eta, losing <=sqrt(8/eta) by the grandparent
census in Section 3 of the midpoint theorem: V_v<=z(B1.5(g));
group heavy parents by grandparent a and use disjointness
of their hub sets in B3(a), giving the cap min(1,n_a B_a),
where B_a is mass on descendants at distance <=2.5 and its
incoming midpoint, sum B_a<=4.

Let A be the remaining light large bottom-parent set, fixed
before the last two deletions. Put alpha_v=c_v/a_v for
v in A with a_v>0, zero otherwise. Allocate fraction alpha_v
of each constituent point of a_v. At a midpoint e=uv,
the selected unrestricted mass is max(alpha_u,alpha_v) lambda_e,
with double amount min(alpha_u,alpha_v) lambda_e. At a vertex
it is alpha_v mu_v. Denote the selected measure by P and
its mass by Z, its double amount by D, and the residual
measure q=z-P of mass c=1-Z.

Orient each midpoint from parent u to child v. Its parent
allocation alpha_u lambda_e belongs to a submeasure of P
called the low measure; all selected vertex mass also
belongs to that submeasure. Denote its total by R.
The remaining selected mass is child-only, with totals
C_pi according to the child endpoint's parity pi. Thus

    0<=D<=R<=Z=1-c,
    C0+C1=Z-R,
    M=sum_{v in A}c_v=Z+D.

For each parity pi set M_pi=sum_{v in A,chi(v)=pi}c_v.
In mono measure z_pi select c_v at each such vertex;
these allocated masses are feasible by definition of c_v.
Their total is M_pi<=a_pi and residual r_pi=a_pi-M_pi.
Put

    b=min(c,r0,r1), M=M0+M1, A_total=a0+a1.

Then b>=0, b<=c, 2b<=A_total-M. Each double amount
consumes the same mass at a parent of each parity,
so M_pi>=D+C_pi. Consequently

    D+b<=a1,
    C0>=max(0,M-R-a1+b)=:Cmin.                              (4)

Indeed C1<=a1-b-D and C0=Z-R-C1.

Here is the required uniform cap on the surviving t_g:

    t_g <= b+O(H^(-1/15)).                                 (5)

Every B2(x) contains at most 1/eps vertices of A, because
each contributes >=eps of disjoint hub weight within B3(x).
Any selected unrestricted mass in B1.5(x) is incident
to an A endpoint in B2(x), so is <=eta/eps.
The two selected mono measures together similarly have
mass <=eta/eps on B2(x). Define a combined selected measure
of total <=3 by adding P and those two mono measures.
For each grandparent a consider its descendant region
to depth 6.5 (excluding its incoming midpoint).
Each point has at most seven ancestor roles, so the sum
of combined selected masses over regions is <=21.
Drop all a-groups whose regional mass exceeds theta,
at most 21/theta groups, each of weight <=1 since their
hub children lie in B3(a). Keep A and its allocations
fixed even when groups are deleted.

For surviving g, let a=parent(g) and choose any retained
child v of g. Center v hits all hub children of all
retained children of g, within distance three; center
g does so within distance two. The unrestricted dual
ball B4.5(v) has selected mass <=theta+eta/eps: inside
the a-subtree it lies in the chosen descendant region,
outside it lies in B1.5(parent(a)), or is empty for
a=root. The mono dual ball B4(v) has its selected mass
inside the same region and outside within B1(parent(a)).
Center g's mono ball B4(g) has selected mass inside that
region and outside within B2(parent(a)). These last two
center parities are opposite. Their residual budgets are
r0 and r1, respectively. All selected-mass errors are
<=theta+eta/eps. This proves (5).

Finally, call a parent u heavy at the top scale when
its outgoing residual q-midpoint mass exceeds rho.
Delete every g in B1(u) for each heavy top parent;
loss <=1/rho since L_u<=1, and now L_u=0 there.
All previous inequalities persist. Total deletion and
truncation loss is O(H^(4/15)). In the remaining argument
M, M_pi, R, Z, D, C_pi, c and b refer to the allocations
before these final two deletions, so sum retained M_g<=M.

## 4. Scalar upper bounds on both dual loads

For selected unrestricted mass in the low submeasure
of total R, the primary load t_parent(u) at its owner u
is <=b+O(H^(-1/15)) by (5); all extra loads contribute
O(eta T). At an allocated vertex these extras are
t_u+A_u; at a parent-allocated midpoint they are
t_u+A_u+A_v. The owner's total mass is <=a_u<=eta,
and an incoming parent-allocated midpoint at v is
also <=eta, so summing the extras uses sum A_x<=T.
For child-only selected mass at e=(u,v), primary L_u
is <=a_{1-chi(v)}, and extra A_v contributes O(eta T)
by child lightness. Thus the selected load is bounded by

    R b + C0 a1 + C1 a0 + O(H^(-1/15)).                  (6)

For residual q mass, vertex load <=a0. At a heavy
top parent the midpoint load is A_v<=a0 since L_u=0.
For other q midpoints e=(u,v),

    L_u <= a_{chi(u)},
    A_v <= min(a_{chi(v)},1-R+z_low(B4.5(v))),

where z_low is the low submeasure of mass R, since the
A_v hub groups are hit by v. Integrated against light
q-midpoint masses, the last local low-mass contribution
is O(H^(-1/15)). Here the cross-sibling estimate (7) of the
midpoint theorem applies also to the fractional allocation:
every low point has an owner x in A, total owned mass
r_x<=eta, and every light q parent has outgoing residual
mass <=rho. Explicitly at most five low midpoints on v's
ancestor path contribute <=5eta. Other low points in its
ball have owner within B4(v). Owners of depth <=depth(v)
lie within B2 of one of at most five ancestors of v,
giving <=5eta/eps. For deeper owners exchange sums:
v is either one of at most four ancestors of x or a
child of one of at most two ancestors of x (the LCA
distance splits are 1+2 or 1+3). The incoming residual
light-parent mass across all such v is <=6rho per x.
This proves the same bound 5eta+5eta/eps+6rho.

Since a0>=a1, for either midpoint orientation the bound
a_parent+min(a_child,1-R) is <=a0+min(a1,1-R).
Integrating q and using C0>=Cmin in (6) proves

    B^u <= U + O(H^(-1/15)),
    U = a0(1-R)+R b+c min(a1,1-R)-(a0-a1) Cmin.         (7)

Also U<=1-R+c=2-Z-R<=2-M by a0<=1, b<=c,
min(a1,1-R)<=1-R and the nonnegative subtraction.
This gives the useful old cap M U<=M(2-M)<=1.

For B^m, a vertex x of z_pi has load
t_parent(x)+A_x if chi(x)=pi, and t_x otherwise,
because only g of parity 1-pi are counted. The former
is <=a_pi by the singleton center x; the latter also
is <=a_pi by the singleton bottom parent of any retained
g-group (or is zero). At a selected mono vertex x of
parity pi, its primary t_parent(x) is <=b+O(H^(-1/15))
and extra A_x sums against its allocated c_x to <=eta T.
The residual mono mass r_pi has load at most a_pi.
Consequently

    B^m <= M b+a0 r0+a1 r1+O(H^(-1/15))
         <= V+O(H^(-1/15)),
    V = a0(A_total-M)+b(M-a0+a1),                         (8)

where the last inequality uses r1>=b and a0>=a1.

Combining (3), (7), (8), and T=S-O(H^(4/15)) gives a
uniform upper bound on S^3/H by min(M U,M V) plus
O(H^(-1/15)). Independently the same-parity sharp
even geometry in the separate parity envelope gives

    S^3/H <= P0+O(H^(-1/15)),
    P0=(3/8)(a0^(3/2)+a1^(3/2))^2.

Hence

    S^3/H <= min{1,M(2-M),M U,M V,P0}+O(H^(-1/15)).     (9)

This is the six-variable scalar reduction. It includes
both fractional double-midpoint pricing and the asymmetry
of the two parity budgets. In particular it is stronger
than just taking the minimum of the two separate weighted
theorems. All geometric estimates are analytic and uniform.

## 5. Exact scalar certificate

Let sigma=3/20. We prove that the leading term in (9) is
at most ((Q-t)/(Q-sigma))^3 for all Q>=6. If t<=sigma,
the cap 1 suffices. For t>=sigma, (Q-t)/(Q-sigma) is
nondecreasing in Q, so it suffices to prove the Q=6
case. The following finite-dimensional inequality is
verified by the companion [C++ exact interval certificate]
(../sims/p9-joint-budget-certificate-agent37.cpp):

For all a0,a1,c,R,M,b satisfying

    0<=a1<=a0<=1, a0+a1<=2-sigma,
    0<=c<=1, 0<=R<=1-c,
    1-c<=M<=1-c+R, M<=a0+a1,
    0<=b<=c, 2b<=a0+a1-M,
    M+c-1+b<=a1,

with U,V,P0 as in (7),(8),(9), one has

    min{1,M(2-M),M U,M V,P0}
        <= [(4+a0+a1)/(6-sigma)]^3.                    (10)

The proof is exhaustive, not statistical. Each coordinate
interval is represented by two signed integers in units
2^(-30); multiplication, rational scaling and square
root have outward-rounded endpoints, using 128-bit
intermediates. The initial box [0,1]^4 x [0,2] x [0,1]
contains the entire continuous feasible domain. Linear
constraints prune infeasible boxes or tighten endpoints
outward: for coefficient k>0 upper round toward +infinity
and for k<0 lower round toward -infinity. This is important:
the feasible variables are real, not restricted to the grid.
The rational right-hand side 2-sigma is also rounded outward.

On every nonempty box compute a lower endpoint L of the
right side of (10). Compute upper endpoints of P0 (using
the monotone upper a0,a1 endpoints and
P0=(3/8)(a0^3+a1^3+2 sqrt(a0 a1)^3)), M min(U,V),
and M(2-M) (its exact maximum is at the interval point
closest to one). If any of these upper endpoints is <=L,
or L>=1, the whole box is certified. Otherwise bisect
the widest interval at its integer midpoint into two
closed covering subintervals. Each square-root floor
is checked by exact integer squaring, and upper rounding
is then checked by equality. No floating calculation
is trusted as an interval endpoint without that check.

The terminating run is

    g++ -std=c++17 -O3 -Wall -Wextra sims/p9-joint-budget-certificate-agent37.cpp -o /tmp/p9-budget
    /tmp/p9-budget 3 20

    PASS sigma=3/20 nodes=39748133 linear=69 parity=407675
      algebra=19461120 old=5203 min split width=2097152/1073741824

The 39,748,133 visited nodes form a complete binary
subdivision tree with 19,874,067 certified leaves:
69+407675+19461120+5203=19,874,067. No unresolved
box remains. The code also passes sigma=1/5 and 1/6;
the above is the stronger certified result. The smallest
split width is 1/512, so no artificial finite-grid
termination is involved. The checker returns failure
if any unresolved interval of width <=1 grid unit occurs.

This proves (10). The target leading cube-root coefficient
(Q-t)/(Q-sigma) is uniformly >=2/3 for Q>=6, so taking
cube roots in (9) adds only O(H^(-1/15)) to it. Restoring
scale Mbar proves (1).

## 6. Deficit consequence and scope

Apply the heavy-long-hub truncation, monochromatic odd
extension and short-load cancellation exactly as in
Section 3 of the [separate parity envelope]
(p9-parity-envelope-agent37.md). For an extremizing tree
of deficit delta=n-Q gamma, the core stability gives
H=O_d(delta+1), L=n/Q-O_d(delta+1), and delta>=H.
Take heavy threshold n^(1/8), weights equal to the long
loads at heavy hubs, M=(delta-H+T_short)/Q and
Mbar=M/(1-O_d(n^(-1/8))). The three packing budgets
a_pi=1-T_pi/M and t=T_short/M come from the loss-free
monochromatic odd extension. In particular

    M (1-t/Q)=(delta-H)/Q.

Substitute (1). The heavy-hub and scaling errors are
O_d(n^(7/8)); the geometric error is O_d(n^(19/20)).
As delta=O_d(n^(3/4)) by the constructions,

    n <= (delta-H) H^(1/3)/(1-sigma/Q)+O_d(n^(19/20))
      <= [3/(4^(4/3)(1-sigma/Q))] delta^(4/3)
           +O_d(n^(19/20)).

Inversion proves (2). The scalar certificate addresses a
specific conservative relaxation, not the exact extremal
geometry. For example, at t=0 its bound still permits
the upper endpoint one; the [strict midpoint gap]
(p9-strict-midpoint-gap-agent37.md) excludes that endpoint
by a separate nonquantitative argument. Both results
therefore remain useful. A future target is a stronger
group-census inequality capable of a sizeable explicit
improvement to the unrestricted leading constant or a
matching construction. No independent review or external
novelty is claimed for the present theorem.
