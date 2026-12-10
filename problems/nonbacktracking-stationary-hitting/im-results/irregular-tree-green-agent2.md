# Irregular graph spectral bounds by the exact tree Green kernel

Agent 2, 2026-12-10, Issue #4444 lane (ii). New author-level companion to the independently reviewed degree-sensitive Q3 gap theorem; independent review and external priority not cleared. The Director's regular spectral argument uses adjacency-polynomial cancellation. The point here is exact cancellation with unequal vertex degrees, where ordinary adjacency polynomials do not cancel. This is separate from the universal extremal constant lane (#4444 A36) and bridge stability lane (A10).

## Setting, statements and consequences

Let G be a finite connected simple graph of order n, minimum degree D>=3, degrees d_v, N=2m=sum d_v, pi_v=d_v/N. Let R_uv=1-1/d_u-1/d_v and c_uv=1/R_uv. Write C_v=sum_{u~v}c_uv, kappa=D/(D-2); 1<=c_uv<=kappa. Use the degree matrix M=diag(d_v), weighted Laplacian L_c, normalized weighted Laplacian K=M^(-1/2)L_c M^(-1/2), h=(sqrt(d_v))_v, P0=hh^T/N and Pi=I-P0. Let lambda>0 be the least positive eigenvalue of K, or any positive lower bound thereon (in particular the ordinary normalized Laplacian gap is a lower bound). The gap Delta is precisely K_hit-K_tr for Breen et al. Q3, not the directed-arc Kemeny constant.

Define

    alpha_v^2 = sum_{u~v}(c_uv-C_v/d_v)^2 / d_v^2,
    beta_v^2 = max_{u~v} c_uv^2/(d_ud_v),
    tau_v^2 = alpha_v^2+beta_v^2,
    tau^2 = max_v tau_v^2 <= kappa^2/D^2+kappa^4/(4D^3).

For a target v, call radius r>=1 admissible if every vertex at distance <=r has a unique shortest path from v and no equal-level edges occur at levels <r. Boundary edges within level r are permitted. Let S_r be its rth sphere, I_u the flow along the unique path from v to u (initial 1/d_v, each later branch split uniformly among d_x-1 children). For each x let k_x count frontier directed edges u->x with u in S_r and x not u's parent; xi=max_x k_x/d_x<=1. Then

    gamma_v <= tau_v^2 d_v/lambda^2 * [(kappa-1)^2+kappa^2 xi]
                * sum_{u in S_r} I_u^2/d_u
            <= tau_v^2[(kappa-1)^2+kappa^2 xi]/
               [lambda^2 D (D-1)^(r-1)].                    (1)

Here gamma_v is the target's contribution to Delta=sum gamma_v. Radius r=1 always works. One can optimize r separately at every target. If g is girth, ell=floor((g-1)/2) is admissible everywhere, giving

    Delta <= kappa^4(1+kappa^2/(4D))(1+4/D^2) n /
             [lambda^2 D^3 (D-1)^(ell-1)].                    (2)

If g>=2r+3, no frontier endpoint collisions occur at that radius and xi<=1/D, so also

    Delta <= kappa^4(1+kappa^2/(4D))(1+4/D) n /
             [lambda^2 D^4 (D-1)^(r-1)].                     (3)

Thus for lambda>=epsilon>0: O_epsilon(n/D^3) without regularity; O_epsilon(n/D^4) for girth>=5, O_epsilon(n/D^5) for girth>=7, and exponential suppression of Delta/n in girth at fixed D. Any Delta>=c n/D forces lambda=O_c(1/D); larger girth strengthens this obstruction. Even with triangles in the graph, if a sequence of bounded-minimum-degree uniformly expanding graphs has admissible radii tending to infinity at all but o(n) targets, then Delta/n tends to zero (use (1) at those targets and the uniform r=1 bound elsewhere).

Write S=M^(-1/2) A M^(-1/2) for ordinary normalized adjacency, B=I-S. Let theta run over eigenvalues of S except +1 and also -1 when bipartite, and b=1 if bipartite, 0 otherwise. One-step spectral bound, no girth condition:

    sqrt(Delta) <= b kappa^2/(2D sqrt(N))
      + (tau/lambda) [ sqrt(sum theta^4)
          +(1/D+2(kappa-1))*sqrt(n(1+1/D)) ].                 (4)

In particular rho=max |theta|<=C/sqrt(D) implies Delta=O_C(n/D^4) as D grows, for irregular and bipartite graphs too. The lower bound lambda>=1-rho is valid when rho<1. Empty nontrivial spectrum can be interpreted as rho=0.

There is also a longer nonbacktracking-path extension. Let P_a be the nonbacktracking transition on oriented arcs, J_a the uniform projector, Z_a the bipartite sign projector (zero for nonbipartite graphs). Put

    eta_k=||P_a^k-J_a-(-1)^k Z_a||_op,
    epsilon=1/(D-1),
    r_*=(rho+epsilon+sqrt((rho+epsilon)^2+4epsilon(1-rho)))/2.

For 1<=l<=g-2,

    sqrt(Delta) <= (kappa+b kappa^2/2)/(D sqrt(N))
      + (tau/lambda) sqrt(n[(kappa-1)^2+kappa^2/D])*eta_(l-1), (5)

    eta_0<=1, eta_k<=min(1,(1+epsilon) r_*^(k-1)) for k>=1.  (6)

For regular graphs the first term in (5) may be omitted entirely. This uses all lengths up to g-2, not just half the girth; no diagonalizability assumption on P_a. If rho<=C/sqrt(D), r_*=O_C(D^(-1/2)), yielding much stronger high-girth decay until the explicit rank-one error dominates. If r_*<1, (5)-(6) imply exponential girth suppression plus the displayed finite-rank term. No assertion that r_*<1 for arbitrary D and rho.

## Proof of centering and residual method

By the exact electrical gap identity, already independently reviewed in A2/A33 [local-shares review](local-shares-review-agent2.md), let p_vu be inward currents on edges u~v in the base electrical flow of divergence pi-e_v. Then 0<=gamma_v<=sum_{u~v}(p_vu-(1-pi_v)/d_v)^2. The symmetric matrix F=M^(-1/2)K^+ M^(-1/2) solves L_c F=I-pi 1^T, so p_vu=c_uv(F_vv-F_uv). In particular all these currents sum to 1-pi_v. For any real n by n matrix X define the star operator T_v on its vth column by subtracting the neighbor mean from the entries

    c_uv (X_vv/d_v - X_uv/sqrt(d_ud_v)), u~v.

Concatenate over v to define T. Then Delta<=||T(K^+)||^2, and T kills every matrix whose columns lie in span(h). For each v, the diagonal part of T_v has norm alpha_v |X_vv|, the centered off-diagonal part at most beta_v sqrt(sum_{u~v} X_uv^2), since orthogonal centering contracts norm. The two-block Cauchy inequality gives ||T_v(X)||^2<=tau_v^2||X_.v||^2. The conductance difference identity

    c_uv-c_wv = c_uv c_wv (1/d_u-1/d_w)

bounds the conductance spread by kappa^2/D. The mean minimizes squared deviation, and the midpoint of the range yields sum squared deviations <= d_v (spread)^2/4. Hence alpha_v^2<=kappa^4/(4d_vD^2), beta_v^2<=kappa^2/(d_vD) as claimed. The spectral theorem gives ||K^+||_op<=1/lambda and K^+K=Pi. For any approximation Q,

    K^+ - Pi Q = K^+(I-KQ) = K^+(Pi-KQ);
    sqrt(Delta) <= ||T(Q)|| + tau/lambda ||Pi-KQ||_F.       (7)

Column-wise, if T_v(q)=0 then gamma_v<=tau_v^2||e_v-Kq||^2/lambda^2. A two-sided approximation Pi Q Pi gives the same formula with T(Q Pi) and residual Pi(I-KQ)Pi. Finally B<=K<=kappa B as quadratic forms because all edge conductances lie in [1,kappa]. These facts justify every spectral-gap comparison.

## Exact local tree kernel

At v put f_v=(d_v-1)/d_v^2. For every other u inside the admissible radius put f_u=I_u/d_u, and put f=0 outside. For a tree edge from parent p to child u, f_p=(1-1/d_p)I_u, including when p=v. Thus c_pu(f_p-f_u)=I_u by the defining resistance. In particular root edge currents all equal 1/d_v. Every internal vertex has d_x-1 children and splits its incoming current equally; total I on each shell is 1 and max I on S_r <=1/[d_v(D-1)^(r-1)]. The root row of L_c f is 1 and all non-root internal rows are zero.

For every u in S_r the boundary excess is

    e_u=I_u[(C_u-c_{pu})/d_u -1],

where p is its parent; e=0 elsewhere. Each outward conductance c_uw>=d_u/(d_u-1), so 0<=e_u<=(kappa-1)I_u. Define b_x by summing c_ux I_u/d_u over all frontier directed edges u->x. Even if x is itself in S_r, the exact residual is e_v-L_c f=b-e (e_v is the unit coordinate, distinct from excess e). This follows by adding the parent row, outgoing row, and incoming terms in the Laplacian; equal-shell edges are counted in both directions. In particular no injectivity at the *next* shell is needed. By the finite Cauchy inequality,

    sum_x b_x^2/d_x <= xi sum_frontier (c_ux I_u/d_u)^2
                    <= xi kappa^2 sum_{u in S_r} I_u^2/d_u.

Since b,e are nonnegative, the squared norm of b-e is no more than the sum of their squared norms with the same weights. Set q=sqrt(d_v) M^(1/2)f, so T_v(q)=0 and e_v-Kq=sqrt(d_v) M^(-1/2)(b-e). In (7) the residual squared is at most d_v[(kappa-1)^2+kappa^2 xi] times the frontier second moment. Bound this moment by max I_u /D times sum I=1. This proves (1).

If two different shortest paths to a vertex within depth r exist, their union contains a cycle of length at most 2r; an edge joining two distinct vertices of the same depth j<r gives a cycle of length at most 2j+1. Therefore g>=2r+1 suffices for admissibility. If g>=2r+3 then no same-shell edges at r and no multiple frontier arrivals at distance r+1 (the latter would give length <=2r+2). Thus xi<=1/D. Substituting tau^2 and kappa-1=2kappa/D proves (2) and (3), including all boundary cases.

## One-step normalized spectral cancellation

Let Q1=I+S-M^(-1). It is exactly the radius-one q-column above, so T(Q1)=0 for every graph. In bipartite graphs define z with entries sigma_v sqrt(d_v/N), with sigma taking opposite signs on the two parts, and Z=zz^T. Otherwise put Z=0. Then Sz=-z, P0Z=ZP0=0, and T(Z/2) consists of the neighbor-centered c_uv/N. The midpoint variance bound proves ||T(Z/2)||<=kappa^2/(2D sqrt(N)). Set Q'=Q1+Z/2 and E=K-B. The algebraic residual is

    Pi-KQ' = (S^2-P0-Z)+B M^(-1)-E Q'.

I+S+Z/2 has spectrum in [0,2], hence ||Q'||_op<=2 by subtracting the nonnegative M^(-1)<=I/D. Now

    ||S^2-P0-Z||_F^2 = sum theta^4,
    ||B||_F^2 = n+tr S^2 <= n(1+1/D),
    ||B M^(-1)||_F <= ||B||_F/D,
    ||E||_F <= (kappa-1)||B||_F.

The trace bound uses tr S^2=sum_{ordered edges}1/(d_ud_v)<=n/D, and the final inequality uses 0<=E<=(kappa-1)B, monotonicity of trace of the square for positive semidefinite matrices (trace of a product of PSD matrices is nonnegative). Insert these into (7) to get (4). Since sum theta^4<=rho^2 n/D and kappa-1=O(1/D), the stated asymptotic follows. The bipartite term is at most O(1/(D sqrt(N))) and N>=nD, n>=D+1, so it too is O(sqrt(n)/D^2).

## Pushforward from the universal covering tree

The following path version removes the half-girth restriction on approximation length. Define tail and head incidence matrices T_a,H_a (n by N, entries 0,1), U=M^(-1/2)T_a, V=M^(-1/2)H_a. Both U U^T and V V^T are I. The nonbacktracking arc matrix P_a is row- and column-stochastic, with transition (p,u)->(u,w) of 1/(d_u-1) if w!=p. For l>=1 set

    W_l=I-M^(-1)+sum_{j=1}^l U P_a^(j-1) V^T.

Reversal of an NB path preserves the product of reciprocal internal (degree-1) factors, so W_l is symmetric. Stochasticity and U1=V1=h give W_l h=(l+1)h-M^(-1)h. Consider the covering tree based at v whose vertices are reduced walks from v, adjacency appends or deletes the last edge. Degrees and conductances are pulled back from G. The finite-support truncated tree potential is exactly the preceding f on depth <=l, with root value (d_v-1)/d_v^2, and for a nonzero reduced path to u value 1/(d_v d_u) times the product of reciprocal internal (degree-1) factors. Push forward by summing all lifts of each base vertex. The covering map is locally bijective, so the weighted Laplacian commutes with the finite-support pushforward. After normalization by sqrt(d_v) M^(1/2) the resulting column is W_l's vth column, using reversal symmetry. For l<=g-2 there is no nontrivial reduced closed walk of length <=l, and no alternate NB path of length 2..l from v to any neighbor (would contain or form a cycle of length <=l+1). Consequently the root and all first-neighbor entries are exactly those of W1=Q1, and T(W_l)=0, irrespective of collisions elsewhere.

For arc a=(p,u) put

    e_a=(C_u-c_pu)/d_u-1,   f_a=(1-1/d_p)c_pu;
    E_a=diag(e_a), F_a=diag(f_a), G_a=(P_a F_a-E_a)V^T.

Here 0<=e_a<=kappa-1, 1<=f_a<=kappa. The excess at a leaf reached after l steps is its incoming current times e_a. Each outgoing frontier term is incoming current times c_uw/d_u, equivalently next path probability times f_(u,w). Summing those positive frontier terms minus boundary excess over all lifted vertices, and normalizing at starting and ending vertices, proves the exact transpose residual identity

    (I-KW_l)^T=U P_a^(l-1) G_a.                             (8)

Indeed the positive part is U P_a^l F_a V^T and the negative part U P_a^(l-1) E_a V^T. These identities also cover repeated projected endpoints: all lifted terms are added with multiplicity. For each arc (p,u) the negative entry in G_a occurs at u and the positive entries at distinct w~u, w!=p. Hence

    ||G_a||_F^2
       = sum_(p,u) [ e_(p,u)^2/d_u
                      + sum_{w~u,w!=p} c_uw^2/(d_u^2 d_w)]
       <= n[(kappa-1)^2+kappa^2/D].                          (9)

For the second bound sum over p at fixed u first: each w occurs d_u-1 times, so the inner total <=kappa^2(d_u-1)/[D d_u]<=kappa^2/D.

J_a=11^T/N. In the bipartite case take the unit signed arc vector s_a with entry sigma_p/sqrt(N) on (p,u), Z_a=s_a s_a^T; otherwise Z_a=0. Then U s_a=z and P_a s_a=-s_a, s_a^T P_a=-s_a^T. Also Pi U=U(I-J_a). The defining resistance gives f_a+e_a=C_u/d_u. On a bipartite graph, s_a^T(P_a F_a-E_a)=-s_a^T(F_a+E_a); after multiplication by V^T the u entry is sigma_u sqrt(d_u/N) C_u/d_u = (z^T K)_u/2, because every adjacent sign is opposite. Thus U Z_a G_a=ZK/2 exactly.

Put W'_l=W_l+(-1)^(l-1) Z/2. Using (8), and taking both-sided projections, obtains

    [Pi(I-KW'_l)Pi]^T
      = U[P_a^(l-1)-J_a-(-1)^(l-1)Z_a] G_a Pi.

The right side has Frobenius norm at most eta_(l-1)||G_a||_F, since U and Pi contract. W'_l P0=(l+1)P0-M^(-1)P0, and T kills P0. Therefore

    ||T(W'_l Pi)|| <= ||T(M^(-1)P0)|| + ||T(Z/2)||
                     <= (kappa+b kappa^2/2)/(D sqrt(N)).

The first term follows since the uncentered star entries for M^(-1)P0 are c_uv(1/d_v-1/d_u)/N, bounded in magnitude by kappa/(DN), on N ordered incidences. In the regular case this term vanishes, and so does the centered Z term since c_uv constant. Apply two-sided (7) and (9) to obtain (5).

## Explicit bound for arc mixing

Let P_r=V^T U be the arc transition that permits reversal with probability 1/d_u. In incoming-u / outgoing-u blocks (order columns to align reversing arcs), P_a-P_r=(J/d_u-I)/(d_u-1), where J here is the d_u by d_u all-ones matrix. Its operator norm is 1/(d_u-1). The overall norm is at most epsilon since row and column blocks are disjoint. Both matrices preserve uniform and, if present, bipartite signed arc subspaces and their orthogonal complement. On this complement, P_r^j=V^T S^(j-1)U for j>=1, with norm <=rho^(j-1). Indeed V and U map between vertex and arc unit/signed modes as required, so the nontrivial eigenvalue bound applies.

On the same complement, set a_k=||P_a^k||_op, b_0=1 and b_j=rho^(j-1) for j>=1 (including rho^0=1). Duhamel expansion gives

    a_k <= b_k+epsilon sum_{j=0}^{k-1} b_j a_(k-1-j).

Take coefficientwise nonnegative equality majorant c_k, with generating function

    sum c_k t^k =
      [1+(1-rho)t]/[1-(rho+epsilon)t-epsilon(1-rho)t^2].

Thus c0=1,c1=1+epsilon and c_(k+2)=(rho+epsilon)c_(k+1)+epsilon(1-rho)c_k. Its positive characteristic root r_* satisfies r_*<=1+epsilon (evaluate the quadratic there, nonnegative; r_*>0). Induction gives r_* c_k<=(1+epsilon)r_*^k: both k=0,1 hold, and the nonnegative recurrence preserves them. Meanwhile P_a is doubly stochastic and contracts Euclidean norm by Jensen, so a_k<=1. This proves (6), without assuming irreducibility/aperiodicity of the arc matrix beyond the graph hypotheses or relying on a nonnormal eigenbasis. If further peripheral modes exist, the bound is still valid. If rho<=C/sqrt(D), the expression for r_* immediately implies O_C(D^(-1/2)).

## Exact verification and limitations

- [Lean core](../sims/NBTreeGreen2.lean), immutable blob 72d95e3a99123b583c1cd6bcbd055b8c97fcddd6. Lean 4.36.0-rc2; 27 reported theorem declarations, standard axioms only (propext, Classical.choice, Quot.sound), no sorryAx. Includes arbitrary finite-list root/internal/boundary/outside Laplacian rows, shell conservation and current bound, conductance difference, midpoint variance, two-block Cauchy, collision/fan-energy/combined residual inequalities, arc-frontier factors and geometric recurrence majorant. The graph/covering map, electrical gap identity and real spectral theorem are analytic bridges, not claimed end-to-end formalized.
- [Exact checker](../sims/nb_tree_green2.py), blob 3889dbf0528f8ce09015e1ec2ecf32a82ea4e3d3. SymPy rational arithmetic in rationally similar coordinates; no square-root rounding. NumPy only proposes a rational lower bound on lambda, which is independently certified by exact positive pivots of the appropriate grounded ordinary-Laplacian rank-one correction. It computes the actual electrical gamma using exact modified-network rank updates and verifies each admissible local radius, the one-step spectral residual and the all-path identities including bipartite correction. All 173 min-degree-three atlas graphs, 1183 admissible local radii, 175 path lengths PASS. Ten larger cases also PASS, including irregular bridge/cage/clique examples, girth 7 and 8 cubic cages and dense irregular bipartite/nonbipartite cases.
- Reproduce: lean sims/NBTreeGreen2.lean; python sims/nb_tree_green2.py (from dossier directory; NetworkX, NumPy, SymPy; --skip-atlas / --case options). [Output](tree-green-agent2-output.txt).
- Scoped literature search: the original 2026 Breen et al. paper, 2023 directed-arc Kemeny comparison, and Angel–Friedman–Hoory's 2015 universal-cover nonbacktracking spectral study were considered; the exact degree-dependent weighted projected-gap estimates above were not found in that search. This is not exhaustive novelty clearance or external peer review. Independent review requested. Q3 original remains HOLD; no original-problem count change.

The key new mechanism is the resistance-specific harmonic tree Green kernel: current on every branch is the ordinary nonbacktracking path probability, regardless of heterogeneous degrees. This gives both local geometry-sensitive and arc-transfer spectral controls, with an explicit finite-rank correction when passing from the universal cover to a finite graph.
