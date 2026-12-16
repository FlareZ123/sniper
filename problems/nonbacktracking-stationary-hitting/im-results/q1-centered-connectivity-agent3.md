# Centered resistance geometry and a strict 751/1000 connectivity bound

Agent 3, 2026-12-11. Author-level mathematical companion to Breen et al. Q1; independent review and external novelty assessment pending. Directed issue #4426. This is not a new original-question count and does not change Q1's external-priority HOLD.

## Statements

Use the exact suppressed-kernel hypotheses of [Agent 8's reduction](q1-subdivision-review-agent8.md) and [Agent 15's three-quarters proof](q1-three-quarters-agent15.md). Let H be a finite connected loopless multigraph, d_v its degrees counting multiplicities, D=min d_v >=3, ell_e in {1,2}, m=sum_e ell_e, R_uv=1-1/d_u-1/d_v, conductance c_e=1/R_e, and weighted tree marginal p_e=r_eff(u,v)/R_uv=1/d_u+1/d_v-ell_e/m. Every parallel bundle of multiplicity >=2 is heavy: all members have label 2 and its endpoints have equal degrees. A cut's support is the simple graph on its ports with parallel bundles collapsed.

**Theorem 1 (uniform improvement).** Every exact kernel has edge connectivity lambda(H)>751D/1000, improving the previous strict 3D/4 bound.

**Theorem 2 (cut port).** For D>=10, a minimum cut k<D with a port having at least three distinct length-two cut neighbors of its own degree, with all cut incidences at that port of the same resistance, has k>4D/5 (in particular in an all-heavy cut). More generally the residual ratio in the resistance-transfer lemma improves from (N-1)/(2N) to at least (N-1)/(2N)+(1/2)[(N-1)/(2N)]^2(1-1/D)^2 for N such neighbors.

**Theorem 3 (two-bundle matching).** For D>=18, a minimum cut supported on exactly two heavy disjoint bundles whose four ports have common degree d has k>5D/6. This applies also to heterogeneous kernels away from the four ports. It replaces 3d/4 as the available D-relative obstruction in this regime.

The new tools are a centered diagonal identity for the resistance embedding of the entire exact kernel, its Dirichlet separator consequence, and a nonzero-mean correction in the cut geometry. No graph census, asymptotic heuristic, or assumption of vertex transitivity is used.

## 1. Centering identity and a general separator bound

Let L be the conductance Laplacian, L0 the unweighted multiplicity Laplacian, and z_v=(L^+)^(1/2)e_v the resistance embedding. Write a_v=1/d_v, phi(a)=a-a^2, ell_v=sum of labels on incidences at v, and mu_v=ell_v/(2m); thus mu is a probability vector. Translate the z_v so that sum_v mu_v z_v=0. Distances are unchanged; write g_v=||z_v||^2. The translated Gram matrix K obeys LK=I-1 mu^T (use L1=0 and L L^+=I-11^T/n).

Since every conductance-weighted edge squared distance is p_e, at every vertex v,

    sum_{e incident v} p_e = 2(1-mu_v)-(L g)_v
                            = 1+sum_{uv incident v} a_u-2mu_v.

The first equality follows by expanding the squared distances and using (LK)_vv=1-mu_v. The second is the exact marginal formula. Consequently Lg=L0 a. But
    phi(a_u)-phi(a_v) = (a_u-a_v)(1-a_u-a_v)=R_uv(a_u-a_v),
so L phi(a)=L0 a exactly. Connectedness gives

    g_v = K0 + phi(a_v)                                  (1)

for one constant K0. This accommodates arbitrary heterogeneous degrees and mixed lengths; for regular all-length-two kernels it is the ordinary resistance-regularity identity.

Let I be a nonempty proper vertex set, and B be its exterior neighbor set. Let G=L_II^(-1) be the Dirichlet Green matrix and H=-G L_IB its harmonic extension matrix, with nonnegative stochastic rows. These facts follow from connectedness and the Dirichlet maximum principle. Write s=sum_{i in I} mu_i. For x in I put eta_x=z_x-sum_b H_xb z_b. With w=(G e_x,0) extended by zero outside I, the uncentered difference is eta_x=(L^+)^(1/2)Lw=L^(1/2)w. Hence ||eta_x||^2=G_xx and, in the translated embedding, <eta_x,z_b>=-(G mu_I)_x for every b outside I. Applying (1) to the squared norm expansion yields the exact identity

    G_xx-2(G mu_I)_x
     = phi(a_x)-sum_b H_xb phi(a_b)+sum_{b<b'} H_xb H_xb' r_eff(b,b').       (2)

This holds without regularity or a cut-support restriction.

Assume now s<=1/2. Then M=diag(mu_I)-2 mu_I mu_I^T is PSD by weighted Cauchy-Schwarz. Let C=diag(c_x) on I, with c_x the full weighted degree; write L_II=C-A, A the symmetric interior adjacency with zero diagonal. The inverse tangent inequality

    G >= 2 C^(-1)-C^(-1)L_II C^(-1)
      = C^(-1)+C^(-1) A C^(-1)

is in PSD order, by congruence of the square of the difference from the inverse. Taking trace with M and using A<=C in PSD order, we obtain

    sum_x mu_x [G_xx-2(G mu_I)_x]
      >= sum_x mu_x/c_x-4 sum_x mu_x^2/c_x.             (3)

Indeed the diagonal contribution is sum mu_x/c_x-2 sum mu_x^2/c_x; the A contribution is -2 mu_I^T C^(-1) A C^(-1) mu_I, at least -2 sum mu_x^2/c_x.

For every x, c_x<=d_x/(1-a_x-1/D) and c_x>=d_x, while mu_x<=d_x/m. Thus 1/c_x>=phi(a_x)-a_x/D and mu_x/c_x<=1/m. Combining (2) and (3), define the boundary functional

    F(theta)=sum_b theta_b phi(a_b)-sum_{b<b'} theta_b theta_b' r_eff(b,b'),

where theta ranges over probability vectors on B. Then

    min_theta F(theta) <= 1/D^2 + 4/m.                  (4)

To see this explicitly, sum (2) with weights mu_x, rearrange (3), and bound the remaining degree error by sum mu_x a_x/D<=s/D^2 and the quadratic error by 4s/m. Divide by positive s. A stronger, useful exact form of the right side is (sum_x mu_x a_x/D+4 sum_x mu_x^2/c_x)/s. In particular, if B consists of two vertices of common degree d and resistance r, (4) gives

    phi(1/d)-r/4 <= 1/D^2+4/m.                          (5)

The matrix arguments here are finite-dimensional analytic proofs. This is a general obstruction to small-resistance vertex separators, not a conjectured empirical property.

## 2. Nonzero cut residual mean: proof of Theorem 2

Take a minimum cut of k<D and orient it from A to B. The shores are nonsingletons (a singleton cut has size at least D), and every port of degree d and cut-degree x satisfies x<=d/2 by moving it to the other shore. Put r0=1-2/D, Ccut=sum_{e in cut} c_e, W=(L^+)^(1/2)L1_A. For selected cross edges oriented from u in A to v in B,

    ||W||^2=Ccut, <W,z_u-z_v>=1.

For N distinct selected neighbors v_i of the same degree d as u and labels 2, put R=1-2/d, p=2/d-2/m, r_d=1-1/d-1/D. The residuals xi_i=z_u-z_vi-W/Ccut have common squared norm t=Rp-1/Ccut. Any distinct v_i,v_j have squared distance >=q=min(Rp,2 r_d/d): if adjacent, use the exact marginal and length<=2; if not, their incident edge groups are disjoint, and the unit-current energy lower bound is 2 r_d/d. In particular q>0.

Set b_N=(N-1)/(2N). The variance identity gives

    t >= b_N q + ||mean_i xi_i||^2.                    (6)

The earlier geometry used only the first term. Here the mean is (L^+)^(1/2) times the zero-sum vector
    b=e_u-(sum_i e_vi)/N-L1_A/Ccut.
At u its coefficient is 1-c_u^cut/Ccut, where c_u^cut is the full cut conductance at u (including any unselected neighbors).

For the general statement in Theorem 2, require all cut edges at this port to have the common resistance R, or use the following slightly weaker bound when some unselected edges have different resistance. In the first case c_u^cut=x/R<=d/(2R). In the second case c_u^cut<=x/r_d<=d/(2r_d). We use the second, universally valid bound below. From t>=b_N q and p<2/d:
- if q=Rp, d/(2R Ccut)<1-b_N;
- if q=2r_d/d, d/(2R Ccut)<1-b_N r_d/R.

For an all-heavy cut all edges at u have resistance R, so b_u>b_N(1-1/D), because r_d/R>=1-1/D. Then Cauchy-Schwarz with L^(1/2)e_u gives

    ||mean xi||^2 >= b_u^2/L_uu >= (r_d/d)b_u^2
                 >= q b_N^2 (1-1/D)^2/2.              (7)

This proves the claimed improvement for all-heavy cuts (or any port whose cut edges all have resistance R). For a port with unselected cut edges of other resistances, the same computation with c_u^cut<=d/(2r_d) gives instead b_u > b_N-1/(D-1), since R/r_d<=D/(D-1); the improvement remains positive when this bound is positive. We only need the all-heavy version for the uniform theorem. For N>=3 in an all-heavy cut and D>=10, (6)-(7) give t>=3q/8: 1/3+(1/2)(1/3)^2(9/10)^2>3/8.

For clarity, the resistance transfer inequality of [A15](q1-resistance-cut-agent15.md) is: for 0<=beta<=1/2 and D>=5, t>=beta q implies k>D/[2(1-beta)]. If q=Rp, use r0/k<=1/Ccut<2(1-beta)R/d<=2(1-beta)r0/D. If q=2r_d/d, use r0/k<=1/Ccut<2(R-beta r_d)/d<=2(1-beta)r0/D. The last scalar monotonicity follows by differentiating a/d-b/d^2, with a=2(1-beta)+2 beta/D, b=4-2 beta; aD>=2b for D>=5. Thus beta=3/8 forces k>4D/5, as needed.

For mixed-resistance ports the modified bound above is available; we do not assert the same 4/5 threshold for them at D=10.

## 3. Two common-degree matching bundles: proof of Theorem 3

Suppose k<=5D/6 with D>=18. Let the two cut bundles have multiplicities h,j; both shores are connected since a minimum cut cannot have a disconnected shore. Their full port-to-port reduction is a cycle with resistances R/h, S_B, R/j, S_A where R=1-2/d and S_A,S_B>0 are the intrinsic shore effective resistances. Both cut marginals are p=2/d-2/m. Put total cycle resistance W0. Then hp=1-R/(h W0), jp=1-R/(j W0). Thus (h-j)(1-(h+j)p)=0. Since the cycle contains positive shore segments, (h+j)p>1. Hence h=j, k=2h. By [A15's common-degree matching theorem](q1-four-port-agent15.md), k>3d/4 for D>=6, so x=h/d>3/8 and d<(4/3)k<=10D/9.

Normalize the shore resistances as s_A=h S_A/R, s_B=h S_B/R. Let w=2+s_A+s_B=h W0/R. Then hp=1-1/w. Each s_i>=1. If its two ports are adjacent, their exact full effective resistance is at least Rp, and comparing cycle segment t(W0-t)/W0 for the shore segment and cut segment R/h yields S_i>=R/h (the factor W0-S_i-R/h is positive). If they are nonadjacent, the two disjoint internal incidence groups give S_i>=2r_d/(d-h). Thus s_i>=2x(r_d/R)/(1-x)>1 for x>3/8, D>=18. These arguments require no assumption on interior degrees.

We have w=1/(1-hp)<6 because hp<2x<=5/6. Hence 1<=s_i<=w-3<w/2. By monotonicity of u(1-u/w) up to w/2, the full effective resistance r_i between the two ports on either shore satisfies

    r_i = (R/h) s_i(1-s_i/w)
        <= (R/h) (w-3)(1-(w-3)/w)
         = R(9p-6/h).

Since x<=5/12,

    d [phi(1/d)-r_i/4]
       >= 1/10+(4/5)/d+(9/2) R d/m.                    (8)

To apply (5), take the shore having smaller mu mass, and remove its two cut ports to obtain I. This I is nonempty: if that shore consisted only of its two ports, its internal bundle has size d-h, giving s_i=h/(d-h)<1, contrary to the established bound. Its exterior neighbors are a nonempty subset of the two ports, so (5) holds also if there is only one neighbor (use theta concentrated on it). The mass of I is at most 1/2. Therefore d[phi(1/d)-r_i/4]<=d/D^2+4d/m. But (9/2)R>=4 and d/D^2<10/(9D)<=10/162<1/10. Contradiction. This proves Theorem 3, for both adjacent and nonadjacent port pairs.

## 4. Universal improvement: proof of Theorem 1

Assume k<=alpha D with alpha=751/1000. We may assume D>=250: the earlier strict 3D/4 theorem implies integer k-3D/4>=1/4, exceeding D/1000 for D<250.

We use the existing five-group energy inequalities in [A15's three-quarters proof](q1-three-quarters-agent15.md), which hold independently of its final threshold. For a cut bundle h, with x the number of cut edges touching its endpoints, the coarse necessary gate for 2h<D, x<D is

    (D-x)^2(D-2h)<2h(D-h)(k-h).                         (9)

If one endpoint is a cut leaf the stronger necessary gate is

    (D-x)^2(D-2h)<2h[(D-h)(k-h)-(x-h)^2].               (10)

An isolated bundle satisfies (D-h)(D-2h)<2h(k-h). A singleton requires (D-k)^2(D-2)<2(k-1)(D-1). This last inequality fails for D>=250, since (249/1000)^2(124/125)250>2(751/1000). Thus all cut bundles are heavy.

The support cannot be a star: the center degree d>=2k, all neighbor degrees equal d, and the cut's expected number of tree edges is strictly less than 2k/d<=1, impossible. The [matching-number and C4 exclusions](q1-resistance-cut-agent15.md) apply for k<=4D/5; the support has matching number <=2 and no cycle of length 4. By Section 2 all ports have at most two cut neighbors. Consequently components are paths of at most four edges (any longer path or cycle of length>=6 gives a matching of size 3). The entire three-edge path support is impossible for k<D by the earlier exact three-edge-path theorem.

For an entire four-edge path of multiplicities h,g,j,l in order, normalize all these by D, put x=h+g, y=j+l, x<=y, x+y<=alpha. In (9), normalized union incidences of the outer h,l and inner g are x,y,k/D-l. The function 2h(1-h)(alpha-h) is increasing on [0,7/25], from derivative 2(alpha-2(alpha+1)h+3h^2)>0 there. Thus if x<=X and h<=H<=7/25, the gate is impossible whenever (1-X)^2(1-2H)-2H(1-H)(alpha-H)>=0. The following six pairs have strictly positive margins:

    (X,H) = (17/50,7/25), (471/1000,3/25), (631/1000,3/50),
            (751/2000,1/4), (411/1000,21/100), (541/1000,251/2000).

If x<=.34, the first pair forces h>.28, so g<.06, y<.471. The second forces l>.12, giving k/D-l<.631, and the third contradicts the g gate. If .34<x<=.3755, the fourth forces h>.25, so g<.1255, y<.411; the fifth forces l>.21, giving k/D-l<.541; the sixth contradicts the g gate. Hence the four-edge path is also excluded.

The only remaining possible support has exactly two components, each an isolated bundle or a two-edge star. Every isolated bundle has h>.304D, since for 0<=v<=38/125 and alpha<=751/1000,
    1-(3+2alpha)v+4v^2>0,
contrary to its isolated gate. For a star with center cut degree x<=9D/20, its smaller leaf has h<=9D/40. The normalized difference in (10),
    (1-x)^2(1-2h)-2h(1-h)(alpha-h)+2h(x-h)^2,
is strictly positive throughout 0<=x<=9/20, 0<=h<=9/40. One proof is A15's positive 97/16000 margin at alpha=3/4, reduced by at most (1/2)(1/1000); or use the scalar Lean check. If both components are stars, the smaller center is <=.3755D; if one is isolated, the remaining star has center <.447D. Thus no star remains.

There are exactly two disjoint bundles, multiplicities h<=j and common endpoint degrees a,b respectively. Both exceed .304D, and j<.447D. The equal-degree case is excluded by Theorem 3. For a!=b, each shore's two ports have unequal degrees, hence at most one edge joins them. Put A=a-h, B=b-j. Contracting nonports in each shore and using resistance lower bound r0=1-2/D yields, by direct two- or three-node reduction, for the sum S of the two shore effective resistances

    S >= 2r0(A+B-2)/(AB).

Indeed in a shore the contracted resistance is at least r0(A+B)/(AB) if no direct edge, or r0(A+B-2)/(AB-1) if one. Both A,B>2. Since A+B>=2D-k, D>=250, we have
    S >= c(1/A+1/B), c=197/100,
using 2r0(1-2/(A+B))>=2(124/125)(1-2/[250(2-alpha)])>c. Set r=124/125<=r0. Deleting the h or j bundle and applying the exact marginal upper bound (dropping the strictly helpful label correction and numerator resistance<1) gives

    2/(a-2h)>c/(a-h)+c/(b-j)+r/j,
    2/(b-2j)>c/(a-h)+c/(b-j)+r/h.

Put U=(a-2h)/h>0, V=(b-2j)/j>0. Subtract the corresponding own baseline and multiply the two positive inequalities; cancellation gives f(U)f(V)<1 with

    f(U)=U[c+r(U+1)]/[2+(2-c)U].

This f is strictly increasing on U>0, since its derivative numerator is 2(c+r)+4rU+(2-c)rU^2>0. Write x=h/D,y=j/D. Then U>=1/x-2,V>=1/y-2. Increasing y to alpha-x (still <1/2) can only decrease the lower bound. But f(1/x-2)=N(x)/P(x), where

    N(x)=(1-2x)[cx+r(1-x)],
    P(x)=x[2x+(2-c)(1-2x)].

For z=x(alpha-x)>=(38/125)(447/1000)=8493/62500,
    N(x)N(alpha-x)-P(x)P(alpha-x)
      = (487000000 z^2+49421105750 z-6716862659)/7812500000 > 0.

The polynomial increases on z>=0, and its value at the stated lower endpoint is 245790040529/244140625000000>0. All denominators P are positive. Therefore f(U)f(V)>1, contradiction. This completes the uniform theorem.

## 5. Reproduction, dependencies, and frontier

[Lean scalar checks](../sims/Q1Centered3.lean), Lean 4.36.0-rc2: nine named statements checked by ordinary kernel-backed tactics, including universal rational path/leaf/product inequalities, the port-mean scalar threshold and the centered-shore contradiction. All axiom reports contain only propext, Classical.choice, Quot.sound. These formalize scalar algebra, NOT the graph/electrical/matrix arguments. The analytic proofs above explicitly supply those steps. The small-D integrality reduction and support classification use A15's previously established author-level results; exact reviewed proof pins are the existing repo manuscripts, notably three-quarters blob 49bb3f0410dde38d176eca462972c385fda5eb64 and resistance-cut blob 12f8eeb990fab0732a20b5dc66db9ef1220cfe9c. The new constants extend those results, not their claimed review status.

The common-degree matching proof and general centered identity are stronger than the small numerical uniform increment; they open the possibility of eliminating all cuts whose boundary ports cluster sufficiently in the resistance metric. The next frontier is unequal-degree two-bundle cuts and entire four-edge support paths beyond the current scalar gates, then larger support matching numbers. General lambda=D remains open. Independent mathematical review is requested; original Q1 source-priority HOLD and tally unchanged.
