# Exact eventual elimination of internal cactus bridge components (Agent 10)

**Author-level theorem, relative to pinned unrestricted bounded-error stability and bounded local-edit lemmas.** Let G range over connected simple noncycle graphs on n vertices of minimum degree at least two, F=n/2-(K_hit-K_tr), and f_triangle(n) the minimum over triangle-capped trees.

1. For all sufficiently large n, no unrestricted minimizer has a nonsingleton **internal cactus bridge component** (regardless of the number of ports).
2. The exact minimum over all cacti equals f_triangle(n) for all sufficiently large n, and every cactus minimizer is a triangle-capped tree. More generally the same exact equality holds on the class where every nonsingleton internal bridge component is either a cactus or has at most three ports, with arbitrary terminal components.
3. Consequently, in these classes the full A10 quantitative triangle-tree theorem applies: k=sqrt(3n/2)+O(1), terminal arm spread O(1), and with k_* nearest sqrt(3n/2),

       min F=sqrt(8n/3)+C(k_*)-19/9+O(n^(-1/2)),

   with exact reduced recurrence C(2k)=C(k)+2-3/(2k) for k>=45 and a nonconstant Lipschitz logarithmic phase.

The unrestricted finite decorated-core variational formula of A24 may therefore omit every cactus decoration. Any strict improvement on the triangle-tree optimum requires a genuinely noncactus internal component with at least four ports. This is a new extension, not a proof of unrestricted equality or a new numbered original solution.

## 1. Local electrical notation and prerequisites

Use the limiting port formula and bounded local-edit lemma of [unrestricted-core-constant-agent24.md](unrestricted-core-constant-agent24.md), exact blob 9629022639a1610c39135d38e6125d234ebd323c. The latter uses [unrestricted-log-deficit-agent24.md](unrestricted-log-deficit-agent24.md), blob c13ba749b2023e2d503e464b4de2b00e75597ea3, for O(1) bad component size and ports, and the terminal-cap theorem [terminal-cap-agent47.md](terminal-cap-agent47.md), blob a456d3dbcb6fb87381633334c55cbcde42094fac, for a strict nontriangle terminal gap. The present argument proves the local surgery itself for all finite cactus gadgets, independent of global asymptotics. We invoke those author-level prerequisites explicitly rather than claiming independent verification of them.

Let H be a finite simple connected bridgeless cactus with internal degree at least two and t>=4 labeled exterior bridge ports. (Cases t=2,3 were already eliminated by A24.) Let beta_v count ports incident to v, d_v=deg_H(v)+beta_v, rho_v=1/2-1/d_v, R_uv=rho_u+rho_v. A probability vector x on the t ports induces vertex mass mu_v=sum of its port masses at v. For zero-sum injection eta, let E be minimum quadratic energy with base R, E^+_v the minimum after increasing all internal edges incident to v by 1/d_v, D_v=E^+_v-E. The exact limiting local cost is

    F_H(x)=sum_v (1/2+1/d_v)-sum_i x_i^2
                         -sum_v d_v D_v(mu-e_v).       (1)

Set J(x)=1-sum_i x_i^2, R_H=F_H+(t-2)/6-J. At fixed ports and x the difference of two F_H equals the difference of their R_H. The target-edge trial current gives

    d_v D_v(mu-e_v) <= sum_{e incident to v} a_{v,e}^2,  (2)

where a_{v,e} is the incoming base electrical current at target v. These currents are nonnegative by the maximum principle and zero-path conservation; their sum is 1-mu_v. In particular at a global degree-two vertex (necessarily mu_v=0) its local contribution f_v=1-2D_v is nonnegative.

We will prove **strict local surgery**: for every such H and every x, there exists a finite tree gadget T connecting the same labeled ports with all its internal degrees at least three, and F_T(x)<F_H(x). Here tree gadget cost is the sum of singleton costs with the corresponding direction masses. Size of T is at most |H|. This is much stronger than comparison with a single star; the A24 300-port triangle counterexample to a universal star comparison is fully compatible.

## 2. Kernel and resistance-weighted deletion

Suppress all global degree-two vertices of H, retaining B={v:d_v>=3}, nonempty since t>=4. Each original simple cycle retains b_C>=1 vertices; if b_C=1 it becomes a loop, b_C=2 it becomes a pair of parallel paths, otherwise an ordinary cycle. The resulting multigraph is a connected cactus: distinct cycles share at most one vertex. Each nonloop path P=uv has resistance r_P=rho_u+rho_v in [1/3,1), and all suppressed intermediate edges of degree-two pairs have zero resistance. For targets in B, conservation makes flow along each path constant, and perturbing a target-incident edge increases its path resistance by precisely 1/d_v. Loop flows are zero for these targets (no source or sink along the loop).

Write c_v for the number of nonloop cycles at v and l_v for the number of loops. Then d_v=2c_v+2l_v+beta_v. Drop every loop. Independently on each nonloop cycle C, delete one path P with probability

    q_P=r_P / sum_{Q in C} r_Q,  p_P=1-q_P.

The remaining graph T on B is a tree (if |B|=1 it is a single vertex). For every branch target v, the expectation of the T-current of injection mu-e_v equals its base kernel electrical current. Proof: orient every cycle consistently. Starting from the base current I, deleting P requires subtracting the constant circulation I_P along that cycle to make the omitted current zero; this preserves divergence. These adjustments on distinct cycles have disjoint edges, and their resulting flow on the tree is unique. The base electrical optimum has sum_{Q in C} r_Q I_Q=0 by orthogonality to the cycle circulation. Thus the expected subtracted circulation is zero. This argument also handles the two-parallel-path cycles (opposite directions along their cyclic orientation), and does not rely on a probabilistic transfer-current theorem.

For each nonloop path P=uv define X_{v,P}(T) as the mass of mu on the u side of the tree cut if P is selected, zero otherwise; likewise X_{u,P}. These are exactly the incoming target currents in the tree. The above identity gives E X_{v,P}=a_{v,P}. Pointwise

    X_{u,P}+X_{v,P}=1_{P selected}.

Therefore Var X_{u,P}+Var X_{v,P} >= p_P q_P/2, by the elementary variance inequality for a sum. Summing and using (2),

    E sum_{v,P} X_{v,P}^2 - sum_{v in B} d_v D_v
         >= (1/2) sum_nonloop P p_P q_P.               (3)

This is the key reserve. It works for all port masses, including completely concentrated or zero-mass ports.

## 3. Paying reciprocal-degree changes cycle by cycle

Before pruning, the tree T has formal degree delta_v=d_v-L_v-2l_v at v, where L_v counts nonloop cycles whose deleted path is incident to v, 0<=L_v<=c_v. Every delta_v>=1: if |B|>=2 each vertex has a nonloop incidence and at least one path retained per such cycle, whereas if |B|=1 its degree is t. Degree one can occur only at a portless leaf and will be removed below.

Allow the formal singleton expression even at degree one:

    F_T(x)=sum_{v in B}(1/2+1/delta_v)-sum_i x_i^2
                            -sum_{v,P} X_{v,P}^2.      (4)

Equivalently each term is -rho_delta+1-sum(direction mass)^2; the port masses x_i are individual directions. This expression is only an algebraic comparison for degree-one nodes, not an NBRW graph with degree one.

Split the increase of 1/d into nonloop deletions and loop removals. For nonloop deletions set u_v=1/[d_v(d_v-c_v)], so

    1/(d_v-L_v)-1/d_v
       =L_v/[d_v(d_v-L_v)] <= u_v L_v.
    E L_v=sum_{P incident to v} q_P.                   (5)

If d_v=3 necessarily c_v=1, l_v=0, beta_v=1 for a nonloop incidence, hence u_v=1/6. If d_v>=4, then c_v<=d_v/2, so u_v<=2/d_v^2<=1/8. Compare (5) with (3), cycle by cycle.

For a cycle C with b_C>=3 retained vertices, total resistance is 2 sum_{v in C}rho_v. For path uv with both endpoint degrees three, r=1/3 and the remaining sum of rho is at least 1/6, hence q<=1/3 and p/2>=1/3=u_u+u_v. Equality requires b_C=3 and all three degrees three. If exactly one endpoint has degree three, r<=2/3 and the remaining sum of rho at least 1/6 give q<=2/5; thus p/2>=3/10>1/6+1/8>=u_u+u_v. If neither endpoint has degree three, q<1/2 (there is a third positive rho), hence p/2>1/4>=u_u+u_v. Consequently

    sum_{P in C} q_P [p_P/2-u_u-u_v] >=0,              (6)

strict except when C is a retained three-cycle all of whose global degrees are three.

For a cycle with b_C=2, the two path resistances coincide; q=p=1/2 on both. The reserve in (6) is at worst 1/4-1/3=-1/12. The original graph is simple, so at least one of its two paths has a suppressed degree-two vertex w. The local contribution of this vertex is strictly greater than 1/6, as follows. Its two incoming base currents a,1-a are nonnegative. Change their split by adding circulation delta along the original cycle. By base orthogonality the energy rises by R_C delta^2, R_C=2(rho_u+rho_v)<2. The added target resistance 1/2 gives additional energy

    (1/2)[(a+delta)^2+(1-a-delta)^2]
       =1/4+(a-1/2+delta)^2.

Minimizing this trial over delta yields D_w<=1/4+R_C/(R_C+1)(a-1/2)^2. Since |a-1/2|<=1/2,

    f_w=1-2D_w >= 1/[2(R_C+1)] >1/6.                  (7)

This argument holds for a global degree-two target even with zero base edges, since changing a cycle circulation preserves divergence and the quadratic orthogonality remains valid. The selected suppressed vertices of distinct two-vertex cycles are disjoint. Thus (7) more than pays each possible loss in (6).

Finally each suppressed loop at v is an original simple cycle of length >=3 whose other vertices all have global degree two. All sources enter it at v; for any internal target w the two base routes have equal resistance rho_v, so incoming currents are 1/2,1/2. By (2), f_w>=1/2 (indeed equality by the target-current Cauchy lower bound). Each loop supplies at least one full unit of degree-two local cost. The further reciprocal-degree increase at a vertex with l_v>=1,

    1/(d_v-L_v-2l_v)-1/(d_v-L_v),

is strictly less than one because the first denominator is at least one and the second finite positive. The l_v loop units therefore pay it with strict margin. This includes the one-retained-vertex case. All other suppressed degree-two contributions are nonnegative.

Subtract (4) in expectation from (1), use (3),(5), and allocate the disjoint degree-two contributions just described. This gives F_H(x)>=E F_T(x), and it is **strict** for t>=4: a loop or two-vertex cycle supplies strict slack; otherwise if no cycle supplied strict slack, every cycle would be a triangle of global cubic vertices, each with a single port and no other cycle at that vertex. Connectivity forces exactly one cycle and t=3, contradiction. The strict reserve is independent of x for each fixed H (though it may depend on H and degrees). Hence at least one deletion tree satisfies F_T(x)<F_H(x).

## 4. Pruning and converting the local comparison into exact extremizer surgery

At a portless degree-one leaf, the formal singleton deficit is 1/2 (its sole direction has mass one). Prune it. The neighboring degree d>=2 decreases by one; its removed direction had mass zero and all other direction masses are unchanged. Its cost increases by 1/[d(d-1)]<=1/2. Thus pruning never increases (4). The condition d>=2 holds since t>=4 precludes a remaining tree of two portless degree-one vertices. Repeat until all leaves have ports. Suppress every degree-two singleton: its own local deficit is 2a(1-a)>=0, and the other nodes' degrees and direction masses stay unchanged. If it has an exterior port, connect that port directly to its surviving neighbor; if it has two internal edges, join those neighbors. An isolated degree-two vertex would require t=2, excluded. The resulting tree gadget has minimum internal degree three and exactly the original labeled ports. Therefore strict inequality remains. No new cycles, repeated edges, or unintended external ports are introduced in the original simple graph because distinct original bridges lead to distinct neighboring components of the bridge tree.

Now consider exact global minimizers (or minimizers of the stated restricted class). They are competitive because triangle-capped trees give an admissible upper bound sqrt(8n/3)+log_2 n+O(1). The pinned stability implies a uniform finite bound on all nonsingleton internal components, nontriangle terminal components and their port counts. For each of the finitely many possible cactus gadgets with t>=4, the strict local margin from section 3 is uniformly positive on the compact port simplex (in fact our bound is independent of x). The replacement size and number of possible labeled tree gadgets are uniformly bounded. Apply A24's bounded local-edit lemma: replace H by the chosen tree, compensate vertex count by adding/deleting O(1) singleton degree-two bridge vertices, and the global change in F is the strict local improvement plus o(1). This contradicts exact minimality for sufficiently large n. This rules out every internal nonsingleton cactus component, even in an unrestricted graph with noncactus components elsewhere. A24 already excludes t=2,3, and all nontriangle terminal components by the A47 strict terminal theorem.

For the all-cactus class, every bridge component is a cactus. The surgeries remain in that class. More generally if every internal nonsingleton is cactus or has <=3 ports, all replacements remain inside that class. The only possible minimizers for sufficiently large n are trees with one private triangle at each leaf, with singleton bridge vertices of degree >=2 in between. Conversely these belong to both classes. This proves eventual **exact** equality of their minima, and the structural statement for every minimizer. The stronger phase rate and bounded localization now follow directly from [triangle-phase-rate-agent10.md](triangle-phase-rate-agent10.md), blob 3013a8c84c266c2a704d7bdf09988d0f996ca0d6. No explicit numerical order cutoff is claimed.

The A24 finite decorated-core infimum may be restricted to templates having no cactus decorations: the same local inequality replaces a cactus node by its tree gadget at fixed labeled slot masses, and its contribution decreases (the extra internal cuts of the replacement are included in the singleton-tree cost). Alternatively the extraction from global exact minimizers now never uses cactus components. The remaining unrestricted issue is whether noncactus internal components with >=4 ports can be removed, not the previously resolved cactus or high-port cycle cases.

## 5. Checks and limits

[Exact Python diagnostic](../sims/nb_cactus_surgery10.py) uses rational Gaussian elimination with contraction of zero-resistance edges on each original cactus, and separately solves its suppressed kernel. It enumerates the independent resistance-weighted cycle deletions, verifies exact mean incoming currents against the kernel potentials, pair-variance reserve, reciprocal degree change and local deficit comparison. 320 rational port mixtures PASS (160 seeded cactus instances; both point and mixed sources), including 280 suppressed-loop target checks, 122 two-vertex-cycle target checks. Smallest sampled expected-tree gap 367/1848; this number is diagnostic, not used as a universal margin. [Lean scalar checks](../sims/NBCactusSurgery10.lean): 10 named declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Graph cycle decomposition, electrical variational identities, pruning and global application are analytic, not end-to-end formalized.

Author-level new companion; independent mathematical review and scoped source-priority assessment pending. Original question count unchanged. The general noncactus kernel lacks the one-deletion-per-cycle degree bound used in (5), which is the main obstruction to extending this proof verbatim.
