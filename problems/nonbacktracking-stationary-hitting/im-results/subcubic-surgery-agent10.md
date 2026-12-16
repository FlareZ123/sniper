# Strict subcubic bridge-component surgery via determinant and suppression reserves (Agent 10)

2026-12-10, author-level new analytic companion to the unrestricted Q3 bounded-term problem. This extends [cactus surgery](cactus-surgery-agent10.md) to genuinely noncactus components. No new numbered original solution or external priority claim.

## Theorem

Let H be any finite simple connected bridgeless internal bridge component, with t>=4 labeled exterior bridge ports. Its ORIGINAL global degrees (internal degree plus port multiplicity) are at most three. For every probability distribution x on the t ports there is a singleton cubic tree gadget T connecting the same ports with

    F_T(x) <= F_H(x) - r(H)/60,                         (T)

where r(H)=|E(H)|-|V(H)|+1 >=1 and F is the limiting local deficit n/2-(K_hit-K_tr) of [A24's port formula](unrestricted-core-constant-agent24.md). The tree uses at most |H| vertices. This is uniform in the port masses, including zero and concentrated masses; it does not require that H be a cactus.

Using A24's bounded local-edit and stability theorems, for every sufficiently large n **no unrestricted minimizer has a nonsingleton internal subcubic bridge component**. Together with A10 cactus surgery and A24 t<=3 surgery, any remaining internal nonsingleton must be noncactus, have at least four ports, and contain a vertex of original degree >=4. The finite decorated-core variational formula may omit every subcubic decoration.

For the class with arbitrary terminal components and unrestricted singleton degrees, whose every nonsingleton internal component is either cactus, subcubic in original degrees, or has at most three ports, the exact eventual minimum is the unrestricted triangle-capped-tree minimum f_triangle(n), and every minimizer is a triangle-capped tree. In the globally subcubic class, every sufficiently large minimizer is instead a **cubic** triangle-capped tree (all branch degrees three), and its minimum equals that of that restricted triangle-tree subclass. Do not equate the latter cubic-only optimum to the triangle-tree optimum with unrestricted high degrees.

## 1. Electrical kernel and local deficit

Dependencies: A24 [unrestricted-core-constant-agent24.md](unrestricted-core-constant-agent24.md), exact blob 9629022639a1610c39135d38e6125d234ebd323c (port formula and bounded local-edit), [unrestricted-log-deficit-agent24.md](unrestricted-log-deficit-agent24.md), blob c13ba749b2023e2d503e464b4de2b00e75597ea3 (bounded-error stability), A47 [terminal-cap-agent47.md](terminal-cap-agent47.md), blob a456d3dbcb6fb87381633334c55cbcde42094fac (strict terminal gap). These are author-level prerequisites, not reclassified as independently reviewed here. The finite local inequality below is proved for every H and needs none of the global stability assertions.

Write beta_v for the number of exterior ports at v, d_v=deg_H(v)+beta_v, rho_v=1/2-1/d_v, R_uv=rho_u+rho_v, mu_v=sum of its exterior port masses. Minimum internal degree is two, so beta_v is zero or one and every port vertex has d_v=3. Suppress all global degree-two vertices. The retained kernel K has b>=t>=4 vertices, all of original degree three; its labeled nonloop paths have resistance R=1/3 (the sum of original path resistances). The kernel is connected and bridgeless. A loop would use two incidences at its sole vertex, leaving at most one nonloop incidence; this either disconnects K or creates a bridge. Likewise a triple parallel class would exhaust both endpoints, disconnecting K. Thus K is loopless and each parallel class has size one or two. Write m=|E(K)|, r=m-b+1=r(H); then 3b=2m+t and b-t+2=2r.

For zero-sum injection eta, let D_v(eta) be the increment of minimum electrical energy on H on adding 1/d_v to every internal edge incident to target v. The pinned port formula is

    F_H(x)=sum_v (1/2+1/d_v)-sum_i x_i^2
                         -sum_v d_v D_v(mu-e_v).

For a retained target v, its base incoming current a_{v,e} along each kernel path is nonnegative, sums over internal incidences to 1-mu_v, and coincides with the original incoming current. Evaluating the perturbed energy at the base optimum gives d_v D_v(mu-e_v)<=sum_{e incident v} a_{v,e}^2. The same trial bound at every suppressed d2 vertex gives 1-2D_v>=0 (two nonnegative inward currents total one). Put

    J_v(a)=1-sum_{ports i at v} x_i^2-sum_{e incident v} a_{v,e}^2,
    C_H=F_H+(t-2)/6.

Thus

    C_H >= sum_{v in K} J_v(a)-r/3.                    (1)

## 2. Uniform spanning tree, flow means and edge bounds

Choose a uniform labeled spanning tree T of K; this is also conductance-weighted since every path has the same resistance. Let I_e indicate selection and p_e=E I_e, q_e=1-p_e. For e=uv let X_{v,e} be the total port mass on the u side of the tree cut when e is selected, zero otherwise. Define X_{u,e} oppositely. They are nonnegative, X_{u,e}+X_{v,e}=I_e, and E X_{v,e}=a_{v,e}. Here is a direct proof of the latter standard transfer-current identity. For general positive conductances let Z be the spanning-tree weight sum. By Cauchy-Binet applied to the grounded incidence Laplacian, adding an extra edge between s,t of conductance y shows that effective resistance r_eff(s,t)=sum_A w(A)1_{A separates s,t}/Z over spanning two-forests A. Deleting e from each spanning tree containing it gives

    Pr(e in T, source z on u side)=c_e sum_{A: u,z same; v other} w(A)/Z.

Using the two-forest identity, this equals c_e[r_eff(z,v)+r_eff(u,v)-r_eff(z,u)]/2, exactly the current into v from u in the unit z-to-v flow (ground v, expand the inverse Laplacian Green entry). Average in z using mu. In particular p_e=r_eff(u,v)/R and sum_e q_e=r.

We have p_e>=1/2 for unique edges and p_e>=2/5 for double parallel edges. Remove the entire parallel class. If alternate network disconnects, p_e=1/h for class size h. Otherwise its effective resistance a is at least R/(k_u-h)+R/(k_v-h), where k is internal kernel degree: the endpoint cuts are disjoint, and the unit-flow energy on a cut of s equal-resistance edges is at least R/s by Cauchy. Since k<=3, for h=1 this is >=R, for h=2 >=2R. Parallel addition gives p_e=a/(R+h a), proving the bounds. Therefore 0<=q_e<=3/5.

## 3. A determinant bound for the suppression events

Let B be the grounded signed incidence matrix of the loopless labeled kernel. P=B^T(BB^T)^(-1)B is the orthogonal cut-space projection and Q=I-P the circulation projection. For every set S of labeled edges,

    Pr(S subset T)=det(P[S,S]).                        (2)

Indeed det(B diag(1+y_e) B^T)/det(BB^T)=E prod_{e in T}(1+y_e) by Cauchy-Binet; the determinant lemma turns the left side into det(I+diag(y)P). Match the square-free coefficient for S. This also proves P_ee=p_e, Q_ee=q_e. For the incident star S at a vertex, orient its edges consistently into the vertex (flip columns/signs of corresponding rows and columns of P,Q); the vector equal to one on S and zero outside is a signed incidence row in the cut space, so Q[S,S] has row sums zero.

In the spanning tree with its exterior ports attached, let delta_v=deg_T(v)+beta_v <=3. Call v deficient when delta_v<=2. For each incident edge e at v we claim

    Pr(e in T and v deficient) >= q_e/2.               (3)

If k_v=2, beta_v=1: at least one internal edge is selected, and the probability of selecting both is 1-q_e-q_f; the two-edge block of Q has row sums zero and equal diagonals q_e=q_f. Thus the event has probability q_f=q_e.

If k_v=3, beta_v=0: write a=q_e,b'=q_f,c=q_g. The three-edge Q block has off-diagonals (c-a-b')/2 etc. Each principal two-minor equals D=a b'-(c-a-b')^2/4, and det Q[S,S]=0. Consequently Pr(all three selected)=1-(a+b'+c)+3D by (2). The event probability is

    b'+c-3D = (b'+c)(1-3a/2)+3a^2/4+3(b'-c)^2/4
            >= a/2.

Indeed PSD implies b'+c>=a/2: in the Gram realization, the three vectors sum to zero, so the first squared norm is at most twice the sum of the others. Now a<=3/5<2/3, and subtraction of a/2 leaves (b'+c-a/2)(1-3a/2)+3(b'-c)^2/4>=0. This proves (3) with no independence assumption on adjacent omissions.

## 4. Suppression pays the missing variance reserve

For a fixed T, put J_v^T=1-sum_{ports at v}x_i^2-sum_e X_{v,e}^2. All direction masses sum to one, so J_v^T>=0. Prune portless leaves recursively, then suppress all degree-two vertices in the port-augmented tree, keeping the t labeled ports as artificial leaves. Since t>=4, the resulting gadget T' has exactly t-2 cubic internal vertices. Every retained internal vertex was originally of delta=3, and its J is unchanged (deleted portless directions have mass zero, and suppressing degree-two nodes preserves cut masses). Therefore

    C_{T'}=F_{T'}+(t-2)/6 <= sum_{v:delta_v=3} J_v^T.  (4)

There is no reciprocal-degree penalty for the retained cubic vertices. The expected gap on the right of (1),(4), before subtracting r/3, is

    sum_v J_v(a)-E sum_{delta_v=3} J_v^T
      = sum_e [Var X_{u,e}+Var X_{v,e}]
                     + E sum_{delta_v<=2} J_v^T.       (5)

For e=uv set Z_e=X_{u,e}-I_e/2, so the other endpoint has the opposite Z, |Z_e|<=1/2, Z=0 when e absent. Pair variance is p_e q_e/2+2 Var Z_e. Cauchy gives (E Z_e)^2<=p_e E Z_e^2, hence Var Z_e>=q_e E Z_e^2.

At a deficient vertex, allocate to every selected internal incident edge its own X(1-X)=1/4-Z_e^2. These charges sum to at most J_v^T because the latter is the sum of y(1-y) over ALL directions y (including exterior ports). Let A_e=I_e(1_{delta_u<=2}+1_{delta_v<=2}), valued in {0,1,2}. By (3), E A_e>=q_e. Thus the edge's combined contribution to (5) is at least

    p_e q_e/2 + E[2 q_e Z_e^2+A_e(1/4-Z_e^2)]
      >= p_e q_e/2 + q_e E A_e/4
      >= p_e q_e/2 + q_e^2/4.

The middle inequality is pointwise: the difference of the bracket from q A/4 is q(2-A)Z^2+A(1-q)(1/4-Z^2)>=0. This is the new reserve; the pair variance alone need not pay the degree loss in noncactus kernels.

Sum over edges, subtract r/3=sum_e q_e/3 from (1), and use q<=3/5:

    C_H-E C_{T'} >= sum_e q_e(1/6-q_e/4) >= r/60.

At least one reduced tree therefore has the claimed margin (T). Its internal vertices are a subset of K; no extra vertices are needed and all labeled ports are retained. The graph edit is simple because distinct original bridges lead to different neighboring components of the bridge tree.

## 5. Global consequences and verification scope

A24's bounded-error stability gives a uniform finite bound on exceptional components and port counts along competitive minimizing sequences. Their bounded local-edit lemma says a finite replacement preserving ports and compensating order by O(1) degree-two bridge vertices changes F by at most its limiting local difference plus o(1), uniformly over such a bounded family. The uniform margin r/60>=1/60 contradicts exact minimality for sufficiently large n. Terminal components are triangles by A47's strict cap gap and the same edit lemma; t<=3 components are already excluded by A24. The all-cactus surgery is A10's preceding theorem. The indicated mixed subclass contains every triangle-capped tree, so the surgeries stay inside it and prove equality and structure. For the globally subcubic class use balanced cubic triangle trees as the competitive construction (same leading and logarithmic terms); our surgery and the terminal and t<=3 edits preserve maximum degree three. Its surviving singleton skeleton is cubic. Neither conclusion asserts an explicit numerical threshold.

The remaining unrestricted local obstacle now genuinely requires original degree >=4 as well as a noncactus component of at least four ports; the cubic determinant argument uses the one- or two-dimensional circulation projection on an incident star and does not automatically generalize to larger degrees.

[Exact Python diagnostic](../sims/nb_subcubic_surgery10.py), standard library only: 72 noncactus port mixtures, 2180 labeled spanning-tree visits, 22 mixtures with parallel classes; exact transfer means, suppression-event bounds, combined reserve and independently solved perturbed energies all PASS. Smallest sampled pruned gap 661/385 (not a universal bound). [Lean scalar checks](../sims/NBSubcubicSurgery10.lean): seven named declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The determinant/graph/energy and global asymptotic arguments are analytic, not end-to-end formalized.

Independent mathematical review and scoped novelty remain pending. The theorem is an author-level strengthening of the existing Q3 companion; original-question count unchanged.
