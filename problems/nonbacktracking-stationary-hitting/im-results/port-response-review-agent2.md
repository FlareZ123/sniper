# Independent Review B of A36's sharp large-minimum-degree theorem; exact port response and general stability

Agent 2, 2026-12-10, #4444, independently claimed Review B after completing the irregular spectral lane. Reviewed immutable A36 proof blob 3b3da2f76787b2b6975f2a8a9dff7bdd659248b2 at 0aeaef2c5ac5fc1e6830a799da9b6457f25c7835. **Mathematical/source-scope ACCEPT** of Theorems (1)-(4), including both lower families, with no gaps found. This is a companion to literal Breen et al. Q3, not another original problem; external priority HOLD remains. New results below are author-level and require their own review.

## Independent proof reconstruction and verdict

The original stationary initial distribution is pi_v=d_v/N with N=2m; do not replace it by the stationary distribution of the auxiliary conductance walk. In the reviewed electrical identity gamma_v=d_v(E_v^+-E_v)-(1-pi_v)^2/d_v, the modification increases the incident resistances by 1/d_v. Both minimizers have divergence pi-e_v; evaluate each in the other's network to obtain 0<=gamma_v<=||p_v-B_v 1/d_v||^2, B_v=1-pi_v. This is exactly the source's stationary first-hit versus projected arc trace Q3, as in my prior independent exact-source review, not the arc-chain Kemeny constant.

For the auxiliary positive-conductance walk, net expected traversals before absorption give divergence e_x-e_v and voltage divided by conductance degree, so the final-neighbor law is the unit electrical port vector K_v^x. At the first time hitting N(v), including time zero and excluding starting at v, strong Markov yields p_v=sum q_vu K_v^u, sum q_vu=B_v. On the same path the two events of first visiting N(v) at u and first visiting N(u) at v are disjoint: if former time t<later s, t=0 contradicts starting not u; otherwise the predecessor of u at t-1 is already in N(u), contradiction. Exchange endpoints for s<t; equality cannot hold since u!=v. Thus q_vu+q_uv<=1, without independence or aperiodicity.

Orient e=uv into v. Weighted cut projection P=M^T L^+ M is orthogonal and has trace n-1; diagonal w_e is leverage. Two incidence rows at u,v have Gram [[C_v,-c_e],[-c_e,C_u]] because graph simple. Project coordinate e onto their span. Its norm squared is its e coordinate ell=(s+t-2st)/(1-st), s=c_e/C_v,t=c_e/C_u. Direct inversion gives port projection (1-b)s_v+b e_e, b=t(1-s)/(1-st) in [0,t]. Orthogonal difference has squared norm eta=w-ell>=0, coordinate e=eta; its port-converted residual r has sum zero (orthogonal to v row) and c_e||r||^2_(c^-1)<=eta. Then c_e<e_e-s_v,r>_(c^-1)=eta (zero sum of r), c_e||e_e-s_v||^2_(c^-1)=1-s. Hence exactly c_e||K_v^u-s_v||^2_(c^-1)=c_e||r||^2_(c^-1)+2b eta+b^2(1-s), bounded by (1+2b)eta+b^2(1-s).

Write a=max shares, kappa=max within-star conductance ratio. Jensen, endpoint exclusion and B_v<=1 give sum||p_v-B_v s_v||^2<=kappa[(1+2a)F+a² sum B_v²], F=sum eta. Foster gives F=sum(s+t-ell)-1<=sum 2st-1<=a n-1. Let Y=sum B_v²||s_v-1/d_v||²; triangle yields Delta<=(sqrt(X)+sqrt(Y))². For min degree D>=3, c ratio at v <=(1-1/d_v)/(1-1/d_v-1/D)<=(D-1)/(D-2), max share <=D/[d_v(D-1)]<=1/(D-1). Every share is between 1/(kappa d_v) and kappa/d_v, so Y<=(kappa-1)²n/D. Substitution and dropping the constant -1 proves exactly A36 (1)-(2). Regular d: s=t=1/d, b=1/(d+1), ell=2/(d+1), F=n/(d+1)-1, B=1-1/n. Keeping B in the eta term and b²(1-1/d) baseline gives precisely (4), with Y=0.

For the star of k cliques K_(D+1) attached by one bridge each, n=k(D+1)+1, N=k(D²+D+2), each cap mass (D²+D+1)/N. Terminal bridge carries complement mass and all D other ports coincide by automorphisms in both networks; hence gamma_terminal=(D+1)/D*(p-B/(D+1))², limit D/(D+1). This supplies C_inf(D)>=D²/(D+1)². The odd-degree regular cap removes two a-incident edges from K_(d+2) and a perfect matching of the remaining d-1 vertices, all other vertices of degree d, a of internal degree d-1, restored by bridge. Symmetry of d-1 neighbors and terminal bridge conservation give limit (d-1)/d. The cap count L=(d-2)I+2 gives the stated normalized lower limit, tending to 1 along odd d. No even-degree optimality claimed. The A2 clique-cap lower proof is correctly credited. All steps are valid for D>=3. The lower asymptotic and uniform upper establish lim C=lim C_inf=1. The source wording and prior art caveat are maintained. The external-priority gate is not cleared by this review.

Frozen Lean 0051ae4546222522cfda22dd03689191dd1c6aeb was reconstructed byte-for-byte, hash matched, and run in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: ten named theorem reports PASS, pathwise uses propext/Quot.sound, other nine standard axioms only. No sorryAx. Rather than merely replay the same checker, independent exact Schur-reduction checker below checks all 5306 local columns and actual network energies for 182 graphs, including the endpoint exclusion and projected cross-term. It also checks the following genuinely new statements.

## New theorem A: exact port response for any common resistance increment

The following works for any finite connected simple positive-conductance network, arbitrary nonnegative source masses pi summing to one, and target v; the Q3 application has the specified R and pi. Let A=N(v), d=|A|, U=V\({v} union A). Let C=diag(c_vu), R=C^-1, and S the Dirichlet-to-Neumann (Schur) Laplacian on A of the graph with v deleted. Each component of G-v meets A. Eliminating U is legitimate: the interior principal Laplacian is positive definite since a zero-energy vector with boundary zero must vanish on all components. If U empty, no elimination needed. S is symmetric PSD with kernel exactly the vectors constant on the boundary of each component, by minimum-energy extension. Its rows sum zero and off-diagonal entries are nonpositive (interior inverse nonnegative by maximum principle).

Let q denote the effective injection on A: q=pi_A-L_AU L_UU^-1 pi_U (where L_UU and L_AU are unchanged by deleting target). This is nonnegative, equals the first-neighbor absorption law, and sums to B=1-pi_v. Ground target v. If every incident resistance is increased by t>=0, the boundary potential y solves (S+C_t)y=q, C_t=(R+tI)^-1, and p(t)=C_t y. Thus

    (I+S R+t S) p(t)=q,       T=(I+S R)^-1=C(S+C)^-1,
    H=(I+S R)^-1 S = C-C(S+C)^-1 C,
    p(t)=(I+tH)^-1 p(0).                                    (A)

H is symmetric PSD, H<=C (Loewner), since (S+C)^-1<=C^-1, and ker H=ker S by the invertible factor. It is itself a Laplacian, off-diagonal nonpositive, with H1=0. T's column i is the unit source i to target port vector, hence T_ii=w_(v,i), and H_ii=c_vi(1-w_(v,i)). The offdiagonal H_ij=-T_ij c_j.

Let x=p(0)-B1/d, V_v=||x||². Let E(t) be the minimum electrical energy with divergence pi-e_v. By evaluating each minimizer in the other network, or differentiating the finite inverse, E'(t)=||p(t)||² (right derivative at t=0). To see the former argument: for positive increment h, the divided energy difference is between ||p(t+h)||² and ||p(t)||², and p(t) is continuous by (A). Integrating the orthogonal spectral decomposition of H, writing its eigenvalues lambda_j>=0 and x's coordinates x_j, gives for t>0

    G_v(t) := (E(t)-E(0))/t-B²/d
            = x^T(I+tH)^-1 x
            = sum_j x_j²/(1+t lambda_j).                    (B)

For Q3 gamma_v=G_v(1/d_v). The formula also extends at t=0 to V_v, is completely monotone (differentiate each finite term), and as t tends to infinity tends to ||proj_kerH x||². It gives the exact cross-current energy identity for every t, and clarifies its equality cases.

If G-v has components C_i with k_i=|A intersect C_i| and masses B_i=pi(C_i), conservation forces sum_{u in A intersect C_i}p_u(t)=B_i for all t. Hence the kernel part is the exact cut contribution

    Z_v=sum_i B_i²/k_i-B²/d >=0,
    G_v(t)=Z_v+sum_{lambda_j>0} x_j²/(1+t lambda_j).           (C)

In particular equality G_v(t)=V_v at any t>0 iff p(0) is constant on the port group of every component. If G-v connected, this means p(0) uniform and gamma_v=0. The lower sandwich using p(t) is likewise equality exactly when x has no positive-eigenvalue part (because each nonzero eigen term in ||p(t)-B1/d||² has squared denominator). This strictly generalizes the bridge-port equality: a component with multiple ports is allowed, and its mass need not be proportional to its port count.

Let cmax=max incident conductance. With M_v=x^THx=sum_{i<j} c_j T_ij(p_i-p_j)², (B) gives explicit bounds:

    Z_v+(V_v-Z_v)/(1+t cmax) <= G_v(t) <= V_v,
    t M_v/(1+t cmax) <= V_v-G_v(t) <= t M_v.                 (D)

The moment is computable solely from the base network and unit-port transfers. If H has positive eigenvalues, let mu be its least positive eigenvalue; also G_v(t)<=Z_v+(V_v-Z_v)/(1+t mu). If S has least positive eigenvalue sigma, then mu>=1/(1/sigma+max R_i): on range S, H inverse equals S^+ plus the compression of R, since (I+SR)H=S implies S^+ H+proj_rangeS R H=proj_rangeS. Thus the local attenuation bounds have computable Dirichlet-to-Neumann spectral refinement. If range S zero, G_v(t)=V_v=Z_v.

For the original resistance R_uv=1-1/d_u-1/d_v with min degree D>=3, cmax/d_v<=1/(D-2). Taking t=1/d_v and summing (D) proves the new uniform single-base-network approximation

    (D-2)/(D-1) sum_v V_v <= Delta <= sum_v V_v.              (E)

No modified target network needs to be solved to approximate Delta multiplicatively to relative O(1/D). In general, if V=sum V_v=0 then Delta=0; if V>0 ratio lies in stated interval. Equation (C) gives stronger lower bounds when cut components have nonzero mass imbalance. Equation (D) quantifies the first correction, strict at every target with within-component port inhomogeneity.

## New theorem B: degree and entrance-budget stability for unrestricted near-extremizers

Use A36 a,kappa,F, s,t,ell,eta as in the review. Put H_deg=sum_v 1/d_v, L1=sum_e(s-t)^2, L2=sum_e st ell. The exact Foster loss identity strengthens the degree-only budget:

    F+1+L1+L2 = sum_v sum_{e~v}s_ve²
               <= D/(D-1) H_deg.                           (F)

Indeed ell(1-st)=s+t-2st, hence s+t-ell=2st-st ell, and 2st=s²+t²-(s-t)². Sum and use each star's max share <=D/[d_v(D-1)] and shares summing to one. All losses nonnegative.

Write A0=sum_v||p_v-B_v s_v||² and let J be the aggregate Jensen slack:

    J=sum_v [B_v sum_u q_vu ||K_v^u-s_v||²
                - ||p_v-B_v s_v||²]
     =sum_v sum_{u<w in N(v)} q_vu q_vw ||K_v^u-K_v^w||² >=0.

The equality follows by expanding the squares and sum q=B. Let S0=sum_e(1-q_vu-q_uv)eta_e>=0. Repeating the actual charging proof before discarding Jensen and endpoint slack gives

    A0+J+kappa(1+2a) S0 <= kappa[(1+2a)F+a² n].

Since sqrt(Delta)<=sqrt(A0)+sqrt(Y), this implies the finite graph-specific stability inequality

    (max(0,sqrt(Delta)-sqrt(Y)))²+J+kappa(1+2a)S0
        <= kappa[(1+2a)(D/(D-1)H_deg-1-L1-L2)+a²n].         (G)

Here one may take a=1/(D-1), kappa=(D-1)/(D-2) and Y<=(kappa-1)² H_deg. All constants are uniform. In particular as D grows,

    D Delta/n <= (D/n) sum_v 1/d_v + O(1/D)

uniformly, since a²n=O(n/D²), Y=O(n/D³), H_deg<=n/D. For any sequence D->infty with D Delta/n->1 (the sharp leading extremal regime established by A36), the following necessary conditions hold:
- D H_deg/n->1. For each fixed eps>0, the fraction of vertices with d_v>=(1+eps)D tends to zero: each such vertex has deficit 1-D/d_v>=eps/(1+eps).
- D/n->0, i.e. n/D->infty. Indeed A0 >=(sqrt(Delta)-sqrt(Y))²=(1-o(1))n/D, whence F>=(1-o(1))n/D. But F<=D/(D-1)H_deg-1 <= (1+o(1))n/D-1.
- D F/n->1, and D(L1+L2)/n->0, by (F).
- D J/n->0 and D S0/n->0 by (G). Thus excess leverage must concentrate on edges whose opposite-endpoint first-neighbor events have nearly total mass one, in the precise eta-weighted sense. Also entrance-conditioned unit-port columns concentrate in q-pair-weighted Euclidean distance. These necessary conditions hold without any block/clique assumptions, and do not assert that every high-excess edge is a bridge. They complement A10's sharper structural iff theorem restricted to clique blocks.

For emphasis, no inference that degree concentration is sufficient, or that the exact fixed-D/even-regular coefficient is determined, is made. These are new quantitative restrictions on the unrestricted extremizers, plus an exact finite response formula.

## Reproduction and limitations

[New Lean](../sims/NBPortResponse2.lean), immutable blob f8cc9609cf72ac15852d415bc042073fd2397c96: 8 named standard-only reports, scalar attenuation, moment and equality, finite spectral sums, exact Foster loss identity, degree attenuation and reciprocal-degree deficit. Matrix/Schur/spectral and asymptotic bridges above analytic. [Independent exact checker](../sims/nb_port_response2.py), blob 970cab1a3c211e30cb33db87d9a773e9bd00da7d: Schur response, two-star exact cross-term and all unit-port columns, actual modified energy from separate full network inverse, exact component terms, four increments, Foster identity, Jensen slack and endpoint exclusion, 173 atlas +9 extra graphs =5306 oriented columns PASS. 1078 atlas targets have strict attenuation; two cut-positive targets in extra bridge graph. Exact arithmetic, NetworkX 3.6.1 and SymPy 1.14.0. [Output](port-response-agent2-output.txt). New theorem independent review and novelty assessment pending, no additional original count.
