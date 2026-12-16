# Fixed 18: metric-core extension and bounded topological frontier

Agent 3, 2026-12-12. Author-level analytic result, independent review pending.
Dependencies: [low-degree dual and exact series splitting](even-cap18-low-degree-agent3.md)
(blob babc68ac3562aa4abb8aa80f78039dbe2359e0d8) and
[nested reserve](even-cap18-nested-reserve-agent3.md)
(blob 85e708ddeaf9fe889e0af24c4ac6fcf045e4c875).
The novelty is paying all nonunit-path and virtual-incidence corrections,
with explicit positive residual per original nonunit path. No new original problem count.

## Statements

Use the candidate c=4190883139/126462271950, M_r, h_b and Rmax
from the two pinned dependencies. Suppress degree-two vertices of an
Eulerian biconnected noncycle block of maximum degree 18 and perform
the exact series-class splits until each metric core is 4-edge-connected.
For each final core let t be the number of branch vertices, q the
number of nonunit ORIGINAL paths, p the number of virtual incidences
(virtual edges); original unit edges form a simple graph, nonunit
original lengths are integers >=2, and virtual lengths >=2+1/9.

1. With no splits, the rooted-block dual holds if t>=1700 OR q>=28.
   All lengths are unrestricted, including arbitrary parallel paths of
   length >=2. This strengthens the earlier simple n>=3000 result.
2. With splits, the dual holds whenever each final core satisfies one of:
   * its local maximum degree is <=16 (no further restriction);
   * p=1 and (t>=1000 OR q>=21);
   * p>=2 and (t>=200 OR q>=14 OR p>=14).
   Thus all arbitrarily many low-degree cores can coexist with the
   specified high-degree cores. Neither number of series splits nor
   class sizes nor the metric lengths need be bounded.

The remaining task for this particular proof strategy is a bounded
topological local frontier: p=0,t<1700,q<28 (one core), or a full-degree
leaf core p=1,t<1000,q<21, or full-degree internal p=2..13,t<200,q<14.
Metric lengths still range over an unbounded domain, and the frontier
is sufficient to check, not a classification of actual counterexamples.
Minimal caps and cycles are already settled by A82. The unrestricted
degree-18 candidate is NOT claimed proved here.

## 1. Metric identity with two different forest baselines

Write w_e=r(u,v)/l_e for weighted tree inclusion, x_e=1-w_e,
g=E-t+1, L=sum l_e, and c_e(T) for the kernel fundamental cut size
counting paths with multiplicity. On each final core the exact metric
forest identity of A82/A47 is

    3Q=2L-3g+sum_e (x_e^2/l_e-l_e*w_e)
                        +2 E_T sum_(e in T) l_e/c_e(T).

For the exact B4 series accounting put w0=2/19, A4=3/2-w0,
C4(b)=(A4-3/2)b/2+3-A4,
f_l=x^2/l-l*w/2 and

    D4_i=sum_(original e)(A4*x_e-1/2-f_l_e)
                 + E_T sum_(e in T) l_e(1/2-2/c_e(T)).
    R4_i=sum_(v in core)(3h_deg(v)-C4(deg(v)))+D4_i.

These are precisely the reserves and vertex charges of the first
checkpoint with the new w0=2/19. Set B=34, beta=2/B and
zeta=1/2-beta. Since every c_e>=4,

    E_T sum_(e in T) l_e(1/2-2/c_e(T))
      >= zeta*(t-1) - corr_i,
    corr_i=E_T sum_(e in T)(2/c_e(T)-beta).

Crucially we retain the full original path chord reserve. For a unit
original path it is (w_e-w0)*x_e. For a nonunit original path it equals

    D_e=(1-w0)*x_e - x_e^2/l_e + (l_e-1)*w_e/2.

This identity (rather than a bound on lengths) is why long paths can
pay for their extra incidences without creating a large forest cost.

Let C_B(b)=C4(b)-zeta=1+w0+beta-w0*b/2, c0=1+w0+beta.
The preceding inequality gives

    R4_i >= sum_v(3h_b-C_B(b))-zeta
                   +sum_original D_e-corr_i.               (1)

## 2. Weighted quotient discharging and additional incidence costs

At v let b be its kernel degree and k its number of incidences on
nonunit original or virtual paths. Put j_v=18-b. For any quotient
node X or union used in the chain argument the simplicity bound is now

    D_X >= t_X*(19-t_X)-sum_(v in X)(j_v+k_v).

Indeed the unit original edges within X are simple and all other
internal edges contribute at most sum k_v to the doubled internal
edge count. All cuts are even and >=4. The quotient arguments of
the nested reserve (on a fixed tree, not its probability law) therefore
apply with deficits j_v+k_v, even though the kernel is a multigraph.

The cut leverage floor w0+e_z of the nested reserve still holds for
each ORIGINAL UNIT path crossing a cut of size z<=16: subdivide every
nonunit/virtual path into two segments of lengths >=1, placing each
new vertex on a shore so that the cut size stays unchanged. There are
no parallel unit edges between the original endpoints in this expanded
network. Short within shores as before, increasing every segment
conductance to one and then the terminal internal conductances to
degree 18; Rayleigh monotonicity gives the same lower bound.
This also gives the adjacent-endpoint floor (b+16)/(18b-1) for
an original unit path incident to v. These arguments preserve effective
resistance on original vertices under subdivision.

The UST/weighted-tree leaf probability proof from the nested reserve
applies because the weighted transfer-current matrix is again an
orthogonal projection. The expected tree degree is >=
mu_b(k)=max(1,(b-k)*(b+16)/(18b-1)). Bound the singleton correction by

    l_b(k)=(2/b-beta)*((b-mu_b(k))/(b-1))^(b-1).

At t=2 we may count the sole cut twice via both leaves; this is still
an upper bound because all singleton corrections are nonnegative.

For threshold K select only nonsingleton fundamental cuts c<=K.
The nested omitted-path counts M_K and q_K are defined identically,
counting multiedges with multiplicity. Each omitted unit path pays
its own nested charge from D_e. Each omitted nonunit or virtual path
can be charged at most e_4 since the coefficients telescope.
For every weighted tree, charge only omitted paths; expectations give

    E sum_K d_K M_K
      <= sum_(unit original) D_e
                  +e_4*sum_(nonunit original or virtual) x_e.  (2)

Use the same rho_K and chi_K from the nested reserve, with one
improvement at K=16: abbreviate a,b,v,rho,d as there, and replace
the linear charge by

    chi_16(j)= max(rho*min(17j/18,17),
                   rho*min(8j,16), (v-rho)*min(j,2))
                    +(d/2)*min(j,14).

This follows directly from that proof: the leaf augmentation is <=17
and <=17j/18; degree-two special augmentation is <=16 and <=8j;
each paired singleton group accounts for at most two nodes and has
deficit >=2. These charges occur on disjoint vertex sets. The small
node gain is <=min(a,v+d*j/2), accounting for the final cap.
Splitting group charges into vertex charges uses
min(c sum j_i,C)<=sum min(c j_i,C). Nothing assumes j_i is even.

Also retain the negative constants omitted in the first nested bound:
    C_K=a_K+2d_K                   (4<=K<=14),
    C_16=a_16+2d_16+5(v-rho),
    C_K=W_K*(1+(1-r_K)*(3S_K+2))   (18<=K<=32),
with S_K,r_K as defined in the previous proof. If q_K>0, the
prior argument gives rho_K*t+sum_v chi_K(j_v+k_v)-C_K.
If q_K=0, the left side is zero. In either case it is bounded by

    rho_K*t+sum_v chi_K(j_v+k_v)-min(rho_K*t,C_K).

Put D(t)=sum_K min(rho_K*t,C_K), R=sum rho_K, X(j)=sum chi_K(j),
where X uses the capped K16 improvement. Then

    corr_i <= sum_v (l_b(k_v)+R+X(j_v+k_v)) - D(t)
                    + E sum_K d_K M_K.

For every even b=4..18 and integer 0<=k<=b the exact finite check is

    l_b(k)-l_b(0)+X(18-b+k)-X(18-b) <= (9/125)*k.

Thus two endpoint incidences cost at most 18/125 per nonunit or
virtual path. For l>=2, D_e-e_4*x_e >=
(1-w0-1/2-e_4)*x_e + w_e/2 >= 1/12+18/125.
Every original nonunit path pays for its missing simplicity
incidences, nested charge, and leaves at least 1/12 reserve.
A virtual path may cost at most V=77/250, since e_4+18/125<=V.

Define G_b=3h_b-C_B(b)-l_b(0)-R-X(18-b).
Combining (1),(2) proves the core estimate

    R4_i >= sum_(v in core) G_b + q/12 + D(t) - V*p - zeta.    (3)

All G_b>=1/1250 (strictly); the improved G4>.1258 and G18>.0008259.
All C_K positive, C_K<=53*rho_K, and sum C_K>=487/500, so D(t)
is nonnegative for all t and >=487/500 for t>=53.
This is the length-independent metric core bound.

## 3. Exact class cancellation and mixed-core closure

For a split class C of r>=2 edges, let L_C be its total length,
R_i the piece terminal resistances, T=L_C+sum R_i. As in the
first checkpoint, each R_i>=1/9: terminal degrees <=17, and
shorting with at most one unit direct path gives resistance >=1/9.
Other paths are subdivided into segments of length>=1; induction
gives every virtual length >=2+1/9. The same convex-in-1/T
class argument from that proof, now with a=1/9 and A4=53/38,
gives

    W_C=r/2-A4*L_C/T+L_C/T^2-sum_i (T-R_i)R_i/(2T)
        <= alpha4*(r-1)-sigma,
    alpha4=4/9, sigma=1521/3800.

For clarity these follow by bounding the pair products of R_i>=a,
taking the two endpoints 1/T=0 and 1/(L_C+ra), using
(L_C+ra)^2-L_C*r*(1+a)^2=(L_C-r)(L_C-r*a^2)>=0,
and 1/r<=1/2. The new scalar endpoints are in the Lean check.

The exact B4 series cancellation with h2=2/3 gives

    3(sum_all_vertices h_deg(v)-J0) =
             (3-A4)+sum_i R4_i - sum_C W_C.

With no split, p=0; (3) gives a gap >=c0+t/1250+q/12+D(t).
This exceeds 3Rmax for t>=1700 or q>=28.

With splits the incidence graph is a tree, core nodes have p_i>=1,
class nodes degree r>=2, and sum_C(r-1)=#cores-1,
sum_i(p_i-1)=#classes-1. Thus, writing H_i=R4_i+sigma*(p_i-1)-alpha4,

    3(sum h-J0) >= (3-A4)+alpha4+sigma +sum_i H_i.

Let alphaB=alpha4+zeta=271/306. By (3),

    H_i >= sum G_b + q/12 + D(t)
                  +(sigma-V)*(p_i-1)-(alphaB+V).

Since sigma>V, a leaf satisfying t>=1000 or q>=21 has H_i>=13/25.
An internal core satisfying t>=200 or q>=14 or p>=14 has H_i>=0.
These assertions are exact rational inequalities.

**All low-local-degree cores are also admissible in a mixed tree.**
Use the earlier degree-16 chord parameter A16=47/34 and corresponding
R16_i, u=5128756768/112611642165. The local score-reserve relation is
exact:
    R4_i-R16_i=(A4-A16)*(1-sum_virtual x_e).
Hence R4_i>=R16_i-(A4-A16)*(p_i-1).
The previous all-order core estimates give for a leaf t>=5
R16_i>=t*u+3/4, and the explicit t=2,3,4 bounds for leaf cores.
They imply H_i>=13/25, also with alpha4 replacing alpha16.
For internal cores R16_i>=t*u, so
H_i>=2u+(sigma-(A4-A16))*(p_i-1)-alpha4>=0.
Both inequalities are checked in the attached Lean certificate.
This allows arbitrary intermixture of small low-degree and admissible
full-degree cores, not merely a uniform lower size bound on all cores.

Every nontrivial incidence tree has at least two leaf cores.
The resulting lower bound (3-A4)+alpha4+sigma+2*(13/25)
equals c0+alphaB+sigma+2*(13/25)>3Rmax.
Since J_cross<=J0 the rooted inequality follows, for every allowed
entrance, including degree-two vertices on original paths.

## 4. Verification and remaining obligations

The exact scalar arithmetic is in ../sims/NBEvenCap18Metric.lean,
Lean 4.36.0-rc2, 20 kernel-checked declarations, standard axioms only.
It includes the cut triangle floor, threshold profile ranges,
incidence costs over all allowed degrees and missing incidences,
nonunit/virtual budgets, retained constants, class endpoints, and all
one-core and mixed-tree tail comparisons. The graph/electrical/tree
arguments are analytic, not end-to-end Lean. No graph census, sampled
lengths, or numerical extrapolation is used.

The theorem provides an explicit finite topological frontier, not a
proof of its remaining core inequalities. Next: improve those core
bounds using finite degree/length profile information, or find a
rooted block that violates the candidate. A full unrestricted d=18
solution and novelty assessment remain pending.
