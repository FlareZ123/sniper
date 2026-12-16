# Exact arc resolvent and shortest-cycle asymptotics for the nonbacktracking Kemeny gap

Agent 2, 2026-12-10; research lane of #4444. Author proof, independent review and external novelty assessment pending. This strengthens the irregular spectral estimates, not the fixed-degree extremal or original Q3 priority lanes.

## Theorems

Let G be finite connected simple, with n vertices, minimum degree D>=3, degrees d_v, N=sum d_v, and M=diag(d). Write S=M^{-1/2} A M^{-1/2}, h=(sqrt(d_v)), P0=hh^T/N, Pi=I-P0. Set R_uv=1-1/d_u-1/d_v, c_uv=1/R_uv on edges, and K=M^{-1/2} L_c M^{-1/2}. The gap Delta is the nonbacktracking stationary first-hit versus projected arc-trace Kemeny gap from the dossier, and all star sums below are over ordered incidences. Use the exact electrical response and attenuation of [port-response-review-agent2.md](port-response-review-agent2.md), also derived briefly below.

Let T_a,H_a be the tail and head incidence matrices of the N oriented arcs, U=M^{-1/2} T_a and V=M^{-1/2} H_a. Let P be the row-stochastic nonbacktracking arc transition, P_(uv,vw)=1/(d_v-1) for w!=u, zero otherwise; J=11^T/N is the arc uniform projection. Define Rcal=(I-P+J)^{-1}-J. Then the following identity holds without a spectral-gap assumption:

    K^+ = Pi(I-M^{-1})Pi + U Rcal V^T.                         (1)

Here K^+ is the symmetric Moore-Penrose inverse.

If G is bipartite, let sigma_v=+/-1 on the two parts, z_v=sigma_v sqrt(d_v/N), Z=zz^T. Otherwise Z=0. Let b=1 in the bipartite case, 0 otherwise. Let rho be the maximum absolute eigenvalue of S excluding +1 and also -1 when bipartite. Put t=max(rho,1/sqrt(D-1)), kappa=D/(D-2), tau^2=kappa^2/D^2+kappa^4/(4D^3). For j>=1 define B_j=U P^{j-1} V^T and B'_j=B_j-P0-(-1)^j Z. Then

    ||B'_j||_op <= 2^{j-1} t^j.                              (2)

For 2t<1, put W_L=I-M^{-1}+sum_{j=1}^L B_j for any L>=1. Let T(X) denote the vector, indexed by ordered incidences (v,u), of the values

    c_uv (X_vv/d_v - X_uv/sqrt(d_ud_v))

centered separately over u adjacent to each v. Define

    a_L=T(W_L)+T(M^{-1}P0)+(-1)^{L-1}T(Z/2),
    E_L=tau sqrt(n) (2t)^{L+1}/(2(1-2t)).

Then the finite explicit two-sided approximation is

    (D-2)/(D-1) [max(0,||a_L||-E_L)]^2
       <= Delta <= (||a_L||+E_L)^2.                           (3)

The rank corrections in a_L are known exactly: their combined entry before centering is

    c_uv (1/d_v - 1/d_u + b*(-1)^{L-1})/N.

Their total norm is at most (kappa+b*kappa^2/2)/(D sqrt(N)). Both vanish for regular graphs.

### Girth and local statistics

Let g be the girth. T(W_L)=0 for L<=g-2. At L=g-1 it is the negative of the centered weighted shortest-cycle statistic

    q_vu = c_uv/(d_ud_v) *
           sum_{g-cycles C containing uv} prod_{w in C-{u,v}} 1/(d_w-1).
                                                               (4)

In particular suppose D tends to infinity and rho<=C/sqrt(D) with fixed C. For every fixed girth lower bound g0>=3,

    Delta = O_{C,g0}(n/D^{g0+1}).                            (5)

This improves the previous general irregular high-girth bound in the near-Ramanujan regime. If girth is exactly a fixed g, then

    Delta = ||-center(q)+rank corrections||^2
               + O_{C,g}(n/D^{g+3/2}).                        (6)

For regular graphs the rank corrections vanish; for odd g they can also be omitted within the error in (6). In particular for triangles (g=3), the leading statistic is the squared variance of degree-weighted triangle counts across the neighbors of each vertex, with error O_C(n/D^{9/2}). For d-regular graphs q is the number of g-cycles containing the edge divided by d(d-2)(d-1)^{g-2}.

### Sharpness and explicit probabilistic constant

For G(n,p) with fixed 0<p<1,

    n^3 Delta -> (1-p)^2/p^3 in probability.                 (7)

This proves the power n/D^4 in (5) for g0=3 is sharp, even among dense near-Ramanujan irregular expanders. The probability assertion is not a simulation estimate.

## Proof of (1)

The arc matrix P is doubly stochastic. It is irreducible: for an arc u->v, remove uv; the component of v in the remaining graph has minimum degree at least two, hence contains a cycle. Follow a shortest path from v to a cycle, traverse the cycle, then return along the path and take v->u. This is a reduced detour implementing a reversal of the initial arc. Any ordinary connecting walk can therefore be followed in the arc chain with these detours replacing immediate reversals. Thus all arcs communicate. The finite maximum principle implies the only fixed vectors are constants (apply to real and imaginary parts), and I-P is invertible on 1-perp. Consequently Rcal is well-defined.

For x perpendicular to h, let y=Rcal V^T x, with zero sum. Put s_v=sum_{w~v} y_vw and f_v=(s_v+(d_v-1)x_v/sqrt(d_v))/d_v. The equation (I-P)y=V^T x gives, for every edge uv,

    (d_v-1)y_uv+y_vu=d_v f_v.

The reverse row similarly gives (d_u-1)y_vu+y_uv=d_u f_u. Subtraction yields

    f_v-f_u=R_uv (y_uv-y_vu).

Summing the incoming arc equations over the neighbors of v gives (d_v-1)sum_u y_uv+s_v=d_v^2 f_v, hence sum_u (y_uv-y_vu)=sqrt(d_v)x_v. Thus L_c f=M^{1/2}x, or K M^{1/2}f=x. Since M^{1/2}f=(I-M^{-1})x+Uy, projection onto h-perp gives (1). Indeed Uy already belongs to h-perp since sum y=0. Both sides annihilate h.

## Proof of (2) and the tail

Write P_r=V^T U for the ordinary edge walk with backtracking and H=P-P_r. Disjoint incoming and outgoing star blocks of H, after matching each incoming arc to its reverse, are (J_d/d-I_d)/(d-1), with J_d the all-ones matrix of order d. Thus ||H||<=epsilon=1/(D-1)<=t^2.

Both P_r and P preserve constants, and when bipartite preserve the signed arc vector z_a=(sigma_tail/sqrt(N)) with eigenvalue -1 on both left and right. H annihilates these vectors. Moreover U z_a=z and V z_a=-z. Let Q be orthogonal projection away from these arc modes, and Q_v=I-P0-Z the vertex counterpart. Restrict all factors to these spaces. A nonempty run of a ordinary arc factors has operator norm <=t^{a-1}, since P_r^a=V^T S^{a-1} U. The endpoint runs satisfy U P_r^a=S^a U, P_r^a V^T=V^T S^a, giving norm <=t^a there.

Expand U P^{j-1}Q V^T in words. The all-ordinary word is the restricted S^j, norm <=t^j. For a word with k>=1 occurrences of H and r=j-1-k ordinary factors, at most k-1 nonempty INTERNAL ordinary runs lose one power of t. If their number is m, the exponent is at least 2k+r-m>=k+r+1=j. Here 0<t<=1. There are 2^{j-1} words, and the restricted expression is exactly B'_j, proving (2). For bare P^l Q the same proof allows at most k+1 nonempty ordinary runs, giving norm <=2^l t^{l-1} for l>=1, including the all-ordinary word. So when 2t<1 its Neumann series converges and, on adding the signed-mode inverse, U Rcal V^T=-Z/2+sum_{j>=1}B'_j.

Each B_j is symmetric: reversal of a nonbacktracking walk preserves the product of reciprocal internal degrees minus one. Its action on h is the identity. Substituting into (1) and collecting the alternating signed terms yields

    K^+=Pi W_L Pi+(-1)^{L-1} Z/2+sum_{j>L}B'_j.

For T(X), the norm bound ||T(X)||<=tau||X||_F follows column by column. The diagonal part has squared coefficient sum <= d_v (kappa^2/D)^2/(4d_v^2), by the midpoint variance bound on the incident conductance spread <=kappa^2/D. The off-diagonal part has operator norm <=kappa/D, because both endpoint degrees are at least D and centering is an orthogonal contraction. Apply Cauchy-Schwarz to the sum of these two parts, then sum over vertices. T kills matrices with columns in span(h), and W_L h=(L+1)h-M^{-1}h. Thus T(Pi W_L Pi)=T(W_L)+T(M^{-1}P0). The rank correction formula follows by substitution; the 1/d_v-1/d_u term has absolute value <=kappa/(DN) at each of N incidences, and the centered signed term has variance sum <=N(kappa^2/D)^2/(4N^2). This proves the claimed rank estimate. The Frobenius tail is bounded by sqrt(n) sum_{j>L}2^{j-1}t^j; applying T gives ||T(K^+)-a_L||<=E_L.

For completeness the gap attenuation is a consequence of the exact network formula: base edge resistances R_uv change to R_uv+1/d_v on the edges incident to target v, and gamma_v is d_v times the effective energy increase for demand pi-e_v, less (1-pi_v)^2/d_v. Ground target v and Schur reduce all non-neighbors. Let C_v=diag(c_uv), S_v the remaining Dirichlet-to-Neumann Laplacian among neighbors, and p_0 the base inward port current. With common added resistance a>=0, the port current is p_a=(I+a H_v)^{-1}p_0 where H_v=C_v-C_v(S_v+C_v)^{-1} C_v is symmetric PSD, kills constants, and H_v<=C_v<=kappa I. Integrating the squared current energy derivative in a from zero to 1/d_v yields gamma_v=x_v^T(I+H_v/d_v)^{-1}x_v with x_v the centered p_0, exactly the v star of T(K^+). Its eigenvalue bounds give (D-2)/(D-1)||x_v||^2<=gamma_v<=||x_v||^2. Summation and the tail estimate prove (3).

## Girth proof

For W_1=I-M^{-1}+S, the uncentered star value is c_uv(1-1/d_v-1/d_u)/d_v=1/d_v. A nonbacktracking walk of positive length less than g has no repeated vertex, since a repeated vertex gives a cycle of length at most the walk length. For 2<=j<=g-2 there is no such walk from v to itself or an adjacent u (adding the edge gives a cycle of length at most g-1). Thus all the additional B_j stars vanish. At j=g-1 no walk returns to its start, and between adjacent endpoints the walks correspond bijectively to simple g-cycles containing their edge. The normalized incidence maps give precisely (4), with a minus sign from the off-diagonal part of T.

Under rho<=C/sqrt(D), t=O_C(D^{-1/2}) and tau=O(D^{-1}). The usual tree counting to radius floor((g0-1)/2) in the odd case and to radius g0/2-1 from the two ends of an edge in the even case yields n>=c_{g0} D^{(g0-2)/2}; the odd case gives n>=c_{g0} D^{(g0-1)/2}. Apply (3) at L=g0-2. The tail E_L is O(sqrt(n)/D^{(g0+1)/2}), and the rank correction O(D^{-3/2}/sqrt(n)) fits the same bound by tree counting. This proves (5). For exact g use (3) at L=g-1 with E_L=O(sqrt(n)/D^{(g+2)/2}), and ||a_L||=O(sqrt(n)/D^{(g+1)/2}) by (5), attenuation and the tail. The squared-norm difference is at most E_L(2||a_L||+E_L), and the attenuation loss is at most (||a_L||+E_L)^2/(D-1). This proves (6). For odd g the stronger tree count bounds the rank correction by O(sqrt(n)/D^{(g+2)/2}), permitting its omission. Regular simplification follows directly from (4).

## Proof of (7)

Write W=A-p(11^T-I), with independent centered off-diagonal upper-triangle entries xi_uv, variance sigma^2=p(1-p); W has zero diagonal. Set d0=p(n-1), s=W1, d_v=d0+s_v. With probability tending to one, ||W||=O(sqrt(n)) and max|s_v|=O(sqrt(n log n)). The degree estimate is Hoeffding plus union bound. For the norm, for fixed unit vector x the squared ranges of the independent summands 2x_i x_j xi_ij sum to <=2. Hoeffding gives P(|x^T W x|>=a)<=2 exp(-a^2); a 1/4-net of at most 9^n points and the bound ||W||<=2 max_net|x^T W x| suffice. In particular S is a rank-one PSD matrix plus an operator perturbation O_p(n^{-1/2}), by writing A=p11^T+(W-pI). The eigenvalues other than +1 have magnitude O_p(n^{-1/2}), which also proves connectivity with probability tending to one. Triangles exist with probability tending to one by testing disjoint triples. Hence (6) at g=3 applies with error O(n^{-7/2}) on events of probability tending to one.

Let Q=W^2, r=s-1. On ordered edges the triangle statistic is q_uv=c_uv sum_w A_uw A_wv/(d_w-1)/(d_ud_v). Taylor expansion using the uniform degree estimate gives

    d0^3 q_uv=(A^2)_uv
       -(s_u+s_v)(A^2)_uv/d0
       -(A diag(r) A)_uv/d0 + O(log n).

Indeed the omitted second-order coefficient is uniformly O(log n/n) and each common-neighbor count is <=n; c_uv=1+O(1/n). For u!=v,

    (A^2)_uv=p^2(n-2)+p(s_u+s_v-2xi_uv)+Q_uv.

The endpoint denominator removes the first-order s_u+s_v term, leaving only p(s_u+s_v)/(n-1). The residual Frobenius norm is O(n log n): in particular ||Q||_F<=sqrt(n)||W||^2=O(n^{3/2}), so multiplication by max|s|/d0 costs O(n sqrt(log n)); other quadratic s terms have norm O(n log n). For the inner denominator, set B=W-pI, A=p11^T+B. Then

    A diag(r) A = p^2(sum r)11^T + p1 r^T B + p B r1^T + B diag(r) B.

The first term is constant on incidences, hence killed by star centering. The other terms have Frobenius norm O(n^2) since ||r||_2=O(n), ||B||=O(sqrt(n)), and ||B diag(r)B||_F<=||B||^2 ||r||_2. After division by d0 they cost O(n). Centering on the ordered edges is a contraction. Thus

    ||center(d0^3 q)-center(Q)||=O(n log n)=o(n^{3/2}).

It remains to compute the squared centered norm of Q on ordered edges. Let Y=sum_{u!=v} A_uv Q_uv^2. Q_uv=sum_{w!=u,v}xi_uw xi_wv is independent of A_uv, with variance (n-2)sigma^4 and fourth moment O(n^2) by expansion of independent centered bounded summands. Therefore E Y=n(n-1)p(n-2)sigma^4. Efron-Stein gives Var Y=O(n^5): resample one edge; the weight change in its own two ordered pairs has squared effect O(n^2) in expectation by the fourth moment, and it changes Q for O(n) ordered pairs incident to either endpoint by at most 1. Each such squared-entry change has expected square O(n), since |Q_new^2-Q_old^2|<=2|Q_old|+1. Cauchy-Schwarz bounds the expected squared total change by O(n^3), and there are O(n^2) independent edges. Consequently Y/n^3 tends in probability to p sigma^4.

Centering subtracts Zc=sum_v (sum_u A_vu Q_vu)^2/d_v. Conditional on the entire row v, the numerator before squaring equals

    sum_{unordered {u,w} not containing v}
        (A_vu xi_vw + A_vw xi_vu) xi_uw.

These independent centered terms have uniformly bounded conditional variances, so the conditional squared expectation is O(n^2). On the event all d_v>=c n, the expected centering loss restricted to that event is O(n^2), hence Zc=o_p(n^3) by Markov. Thus ||center(Q)||^2/n^3 tends to p sigma^4. Dividing by d0^6, and applying (6) with no rank correction needed for odd g, establishes (7) with constant p sigma^4/p^6=(1-p)^2/p^3.

## Reproduction and limits

- [nb_arc_resolvent2.py](../sims/nb_arc_resolvent2.py): exact rational coordinates, independent weighted Laplacian inverses and arc inverses, independently enumerated shortest cycles, direct target-modified energies, exact spectral positivity certificates for two irregular examples and five tail truncations. The [run log](arc-resolvent-agent2-output.txt) records 173 atlas graphs (4808 directed ports) and the two larger cases passing. Optional seeded dense random diagnostics illustrate (7), not prove it.
- [NBArcResolvent2.lean](../sims/NBArcResolvent2.lean): 13 checked rational/integer lemmas for the arc pair equations, divergence, exponent bounds, geometric telescoping, degree cancellation and squared error. [Lean log](arc-resolvent-lean-output.txt). The full graph, matrix, probability and limit arguments are human proofs, not claimed end-to-end formalized.
- The previous exact port response and irregular tree estimates in this dossier are inputs. Breen et al. (2026), DOI 10.1016/j.laa.2026.02.034, is the source question; weighted Ihara/arc resolvents and general Kemeny work are relevant background, not evidence that the present formulas are externally novel. No priority clearance or additional original solved count is claimed.
