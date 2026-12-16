# Spectral refinement, quantitative strictness, and exact equality space for weighted Hodge operators

Agent 39, 2026-12-14. Author-level companion theorems, not a new original solution. Independent mathematical and priority reviews are required. The original unweighted maximum-norm question was already resolved by Bartmann–Keller (arXiv:2608.11170).

## 1. Notation and the adjacent-layer spectral improvement

Use the conventions of [vertex-weighted-agent39.md](vertex-weighted-agent39.md): ordered finite vertex set V, n=|V|, w in R^V, E exterior multiplication by w, I=E* signed weighted contraction, I_i contraction by the ith basis vector, P_p orthogonal projection onto the p-element faces of X. Let

    U_p = (P_{p+1} E P_p)^*(P_{p+1} E P_p)

on the p-face space, with eigenvalues in decreasing order, padded by zeros as needed. Its maximum lambda_p is the squared boundary norm ||D_{p+1}||^2. All statements use p as cardinality, not dimension. Denote the cycle space by Z_p={x supported on p-faces: Ix=0}. Every positive-eigenvalue vector of U_p is a cycle, because I^2=0 and the image of the boundary from (p+1)-faces is supported.

The exact energy identity in the preceding manuscript implies

    p <x,U_p x> + ||Ix||^2 <= sum_i <I_i x,U_{p-1} I_i x>.      (3)

Here is a strict improvement of the adjacent norm bound:

    lambda_p <= (mu_1 + ... + mu_p)/p,                         (4)

where mu_j are the decreasing eigenvalues of U_{p-1}, padding by zero. If lambda_p>0, one can take these on Z_{p-1} alone.

Proof: let ||x||=1 and let K: R^V -> Lambda^{p-1} R^V send v to I_v x, where I_v is contraction by v. By the exterior anticommutator, ||I_v x||^2+||E_v x||^2=||v||^2, so ||K||<=1. Also tr(KK*)=sum_i||I_i x||^2=p. Thus the positive operator KK* satisfies 0<=KK*<=Id and trace p. In an orthonormal eigenbasis of U_{p-1}, its diagonal entries t_j lie in [0,1] and sum to p. Therefore tr(U_{p-1}KK*)=sum_j mu_j t_j <= sum_{j=1}^p mu_j: subtract the cutoff mu_p, bound each top occupation by 1, each bottom term by 0, and restore the cutoff using the trace. If a nonzero x exists, rank K>=p; the lower space has dimension at least p. This also handles zero padding. By (3), take the maximum over x. When x is a cycle, each I_i x is a cycle by anticommutation, giving the restricted version.

In particular, positive equality lambda_p=lambda_{p-1} requires at least p independent maximal eigenvectors at the lower layer. Indeed otherwise the average in (4) is strictly less than lambda_{p-1}.

More generally, on any supported p-cochain, iteration of (3) gives the operator inequality

    binom(p,q) U_p <= sum_{|R|=p-q} I_R* U_q I_R,             (5)

for 1<=q<p, with compression to the p-face space understood. Here I_R is an ordered product of distinct elementary contractions (any fixed order, since signs disappear in the quadratic form). To prove (5), iterate the sum on the right of (3), discarding nonnegative terms. The product of successive factors is p!/q!; each unordered R occurs (p-q)! times, with the same quadratic form. Divide by (p-q)!.

## 2. A full spectral bound from the weighted graph spectrum

Let G be the 1-skeleton, with all vertices V, and H its complement. For u<v, the graph boundary vector on the edge uv is w_u e_v - w_v e_u (or its negative). Let

    L_G = sum_{uv in G} (w_u e_v - w_v e_u)(w_u e_v - w_v e_u)^T,
    W = sum_i w_i^2.

Thus U_1=L_G, L_G+L_H=W Id-ww^T, and both kill w. The pth additive compound A_p(L_G) is the action of L_G on each one of the p exterior factors, summed over those factors.

For any p-form x, for each (p-1)-set R define a vector q_R with

    q_R(u) = 0 if u in R; otherwise
             (-1)^{number of r in R smaller than u} x_{R+u}.

Then

    <x,A_p(L_G)x> = sum_R <q_R,L_G q_R>,
    sum_R ||q_R||^2 = p ||x||^2.                              (6)

Indeed A_p(L_G)=sum_{u,v}(L_G)_{uv} E_u I_v, as follows by applying to each exterior basis product. Pairing gives (6) by expanding I_u x and I_v x in the degree-(p-1) basis. The norm count is one per deletion of each p-set. Formula (5) at q=1 therefore yields p U_p <= compressed A_p(L_G).

If w!=0 and lambda_p>0, the positive U_p eigenspace is contained in Z_p and hence in Lambda^p(w-perp): extend w/||w|| to an orthonormal basis; I annihilates exactly the forms with no factor in the w direction. On this exterior space the compound eigenvalues are all sums of p distinct eigenvalues of L_G restricted to w-perp. This follows by wedging an orthonormal eigenbasis. List those means in decreasing order as beta_1>=beta_2>=..., including multiplicity. For the decreasing positive eigenvalues nu_j of U_p, the min-max principle on the cycle space and then the full exterior space gives

    nu_j <= beta_j for every positive nu_j.                  (7)

This is an eigenvalue-by-eigenvalue comparison, not just a maximum estimate. In particular

    lambda_p <= (ell_1+...+ell_p)/p,

where ell_j are decreasing graph eigenvalues on w-perp, provided a positive U_p eigenvalue exists (so p<=n-1). It also bounds the number of positive U_p eigenvalues above any positive threshold by the number of corresponding p-subsets of graph eigenindices. If the top graph eigenvalue has multiplicity m and lambda_p=ell_1>0, all top p-layer eigenvectors belong to Lambda^p E_top, and their multiplicity is at most binom(m,p); the proof follows by equality in the compound spectral bound. For w=0 all operators are zero.

## 3. Exact graph-slice identity with nonnegative defects

The compound comparison admits an explicit defect which is useful even for nonflag complexes. Let K be the clique complex of G. Extend x supported on X p-faces by zero to all p-cliques. Set y=Ex, z=Ix, p>=2, and define

    D = sum_{S: |S|=p+1, exactly one missing G-edge} |y_S|^2,
    C = sum_{S in K\X, |S|=p+1} |y_S|^2.

For a p-clique T and vertex v outside T, put d_T(v)=|N_H(v) intersect T| and

    M(T)=sum_{v outside T, d_T(v)>=2} (p-d_T(v)) w_v^2.

Then for every supported x,

    <x,A_p(L_G)x> - p ||P_{p+1}Ex||^2
       = (p-1)(||Ix||^2+D) + sum_T M(T)|x_T|^2 + p C.        (8)

Proof: For each R, a nonzero q_R(u) requires T=R+u a clique. A complement edge involving a vertex of R contributes zero to <q_R,L_H q_R>: the other endpoint is either in R (zero) or cannot form a clique with R (zero). For an H-edge uv disjoint from R, the term is (w_v q_R(u)-w_u q_R(v))^2. Group terms by the (p+1)-set S=R+u+v.

* If S has exactly one missing edge uv, its only possibly nonzero p-facets are S\u and S\v. The displayed square equals |y_S|^2: the orientation signs agree up to a common sign, by the insertion/deletion sign convention.
* If S has at least two missing edges, at most one p-facet can be a clique. If none, all contributions vanish. If T=S\v is the unique clique facet, all missing edges are incident to v, and d_T(v)>=2. For each of its d_T(v) complement edges to u in T, take R=T\u. The q_R(v) term vanishes and the square is w_v^2|x_T|^2. Thus this S contributes d_T(v) w_v^2|x_T|^2.
* S a clique contributes no complement edge.

It follows that

    sum_R <q_R,L_H q_R> = D + sum_{T,v:d_T(v)>=2} d_T(v) w_v^2 |x_T|^2.

Also

    ||Ex||^2 - ||P^K_{p+1} Ex||^2
      = D + sum_{T,v:d_T(v)>=2} w_v^2 |x_T|^2.

These are disjoint counts: a nonclique S with a unique clique facet T gives exactly one (T,v). Since <q_R,w>=(Ix)_R, (6) and L_G+L_H=W Id-ww^T yield

    <x,A_p(L_G)x> = pW||x||^2-||Ix||^2-sum_R<q_R,L_H q_R>.

Substitute the two counts and ||Ex||^2=W||x||^2-||Ix||^2, then subtract the extra pC omitted-clique term. This gives (8). It works for arbitrary real w, including zeros and signs, and arbitrary nonflag X.

## 4. Quantitative gap via local complement-neighborhood counts

Write ell=lambda_1>0, a=W-ell, and

    Delta_H = max_u sum_{v in N_H(u)} w_v^2,
    C0 = ell + 2 Delta_H/(p-1),
    c(T,u) = sum_{v outside T, uv in H, d_T(v)>=2} w_v^2,
    Q(T) = M(T) + C0^{-1} sum_{u in T} (a-c(T,u))^2.

For every cycle x supported on X p-faces,

    p(ell ||x||^2 - <x,U_p x>) >= sum_T Q(T)|x_T|^2 + p C.    (9)

Consequently, when lambda_p>0,

    ell-lambda_p >= (1/p) min_{T in X, |T|=p} Q(T).            (10)

Proof: Put R0=p ell||x||^2-<x,A_p(L_G)x>=sum_R <q_R,(ell Id-L_G) q_R>. This is nonnegative. By (8) and Ix=0,

    p(ell||x||^2-<x,U_p x>) = R0+(p-1)D+sum_T M(T)|x_T|^2+pC. (11)

For each R, q_R perpendicular to w by Ix=0. Thus the residual r_R=(L_H-a Id)q_R=(ell Id-L_G)q_R obeys

    sum_R ||r_R||^2 <= ell R0,

because 0<=ell Id-L_G<=ell Id and a positive semidefinite operator with maximum ell has square <=ell times itself. For T=R+u a clique, the complement residual at u splits as

    r_R(u) = (c(T,u)-a) q_R(u) + s(T,u),
    s(T,u) = sum_{v: uv in H, d_T(v)=1}
                w_v (w_v q_R(u)-w_u q_R(v)).

Indeed each v counted by c(T,u) cannot form a clique with R, so q_R(v)=0; the other complement neighbors give the displayed difference. By Cauchy-Schwarz for each s, sum_{T,u}|s(T,u)|^2 <=2 Delta_H D: a (p+1)-set with exactly one missing edge contributes its square for the two possible choices of endpoint u, with each factor sum w_v^2 <= Delta_H. These are all the terms in s.

The norm of the vector with entries (c(T,u)-a)q_R(u) is at most sqrt(ell R0)+sqrt(2 Delta_H D). Its square is at most C0(R0+(p-1)D), by two-dimensional Cauchy-Schwarz. The left squared norm is exactly sum_T sum_{u in T}(c(T,u)-a)^2|x_T|^2. This and (11) prove (9). Choose a unit positive top eigenvector to obtain (10).

In the unweighted case W=n and c(T,u) is an integer. In particular,

    ell-lambda_p >= dist(n-ell,Z)^2 / (ell + 2 Delta(H)/(p-1))  (12)

whenever lambda_p>0, because M(T)>=0 and every squared distance in Q(T) is at least the squared distance to the integers. Thus a noninteger maximum graph Laplacian eigenvalue forces strict inequality at every positive upper layer p>=2, with a quantitative certificate. If lambda_p=0 and ell>0 the strictness itself is automatic. The finer bound (10) can certify strictness even when ell is integer. Weighted (10) tests the actual finite set of squared-weight sums instead of integers.

## 5. Exact equality criterion as a signed exchange graph

Assume every w_i!=0 and ell>0 (the preceding inequalities do not require nonzero individual weights). Define a p-clique T to be good if all three conditions hold:

1. T belongs to X.
2. Every outside vertex has d_T(v) in {0,1,p}.
3. sum_{v outside T: d_T(v)=p} w_v^2 = a.

Consider the exchange graph on all p-cliques of G, including p-cliques absent from X. Two cliques T=R+u and T'=R+v are adjacent if uv in H. Give this edge the sign

    epsilon(T,u) epsilon(T',v),
    epsilon(T,u)=(-1)^{number of r in R smaller than u}.

A connected component is balanced if the product of signs on every cycle is +1; an isolated vertex is balanced. Retain the balanced components all of whose cliques are good. For each such component B, choose signs sigma_T in {+1,-1} satisfying sigma_T'=edge_sign sigma_T, and let b_B be the p-form supported on B with coefficient sigma_T product_{v in T} w_v. These choices exist exactly for balanced components, by propagation along paths.

Let F be the matrix whose column for B is the concatenation of

    I b_B, and the coordinates (E b_B)_S for S in K\X of size p+1.

Then the dimension of the eigenspace of U_p at the graph maximum ell is exactly

    number of retained components - rank(F).                 (13)

Consequently lambda_p=ell iff the right hand side is positive.

Necessity: a nonzero ell-eigenvector x is a cycle; (11) and nonnegativity force R0=D=C=0 and M(T)|x_T|^2=0. Equation (9) then also forces c(T,u)=a for every nonzero x_T and u in T. Since all w_i!=0, M(T)=0 excludes d_T(v) in {2,...,p-1}. Thus for nonzero x_T, c(T,u) is the sum over vertices adjacent in H to all of T, independent of u; T is good. The equation D=0 for one missing edge is exactly w_v q_R(u)=w_u q_R(v), equivalent to the signed edge relation on x_T/product_{i in T}w_i. It propagates zero coefficients across components, forces zero on unbalanced components, and forces a nonzero component to consist entirely of good cliques. Hence x is in the span of b_B, and Ix=0,C=0 is exactly membership in ker F.

Sufficiency: let x=sum_B t_B b_B be nonzero and Ft=0. Then x is a supported cycle, D=C=0 by construction, and all nonzero x_T are good. The missing-face norm identity from Section 3 gives

    ||Ex||^2-||P_{p+1}Ex||^2
      = sum_{T,v:d_T(v)>=2} w_v^2 |x_T|^2 = a||x||^2.

Here good cliques have d_T(v)>=2 only at d_T(v)=p, and their common complement weight sum is a. Since Ix=0, ||Ex||^2=W||x||^2. Therefore <x,U_p x>=ell||x||^2. The maximum bound already proved implies (ell Id-U_p) is positive semidefinite, so equality of its quadratic form forces x to be an ell-eigenvector. Distinct b_B have disjoint support and are linearly independent; rank-nullity proves (13).

For unweighted graphs the criterion uses only integer common-neighbor counts, a signed graph, and a real (indeed integer) matrix rank once the graph maximum has been determined. For a nonflag complex the omitted-clique block of F is essential.

## 6. Equality multiplicity across adjacent layers and exterior shadow

If lambda_p=lambda_{p-1}>0, write E_p and E_{p-1} for their maximum eigenspaces. Equation (3) is an equality only if every I_i x for x in E_p belongs to E_{p-1}, since all slice Rayleigh deficits are nonnegative. Thus the contraction shadow of E_p is contained in E_{p-1}.

One can bound its dimension by a purely combinatorial shadow. Choose any total monomial order on p-sets induced by lexicographic comparison of their indicator vectors, with the same order used at level p-1. Gaussian elimination gives a basis of E_p with distinct leading p-sets, forming a family A of size dim E_p. If T is the leading set of one basis vector and i in T, the leading term of I_i x is T\i: every remaining nonzero term comes from a set containing i, and deleting the same i preserves the lex order. Hence the lower shadow of A is a set of distinct attainable leading (p-1)-sets of the contraction span. Vectors with distinct leading terms are independent, so

    dim E_{p-1} >= |shadow(A)|.

In particular by the classical Kruskal-Katona shadow theorem, if dim E_p=binom(t_p,p)+binom(t_{p-1},p-1)+... is its unique binomial expansion with strictly decreasing upper indices, then dim E_{p-1} is at least binom(t_p,p-1)+binom(t_{p-1},p-2)+... (zero-dimensional case trivial). This refines the elementary requirement dim E_{p-1}>=p for nonzero equality. When equality persists to the graph layer, the compound eigenspace bound in Section 2 yields dim E_p<=binom(dim E_1,p).

## 7. Evidence and literature

Exact integer-weight regression code and a graph-atlas numerical test accompany this manuscript. The exact test checks (8), allowing negative and zero weights, arbitrary p and omitted top cliques. The numerical test on all NetworkX atlas graphs through seven vertices checks (7), (10) and the equality necessity. Results: 3,600 exact identity trials, 1,546 positive-layer spectral cases, 176 numerically equal maxima, 1,013 cases with strictness certified by a positive local bound. Numerical tolerances are only regression evidence, not the proof.

The Lean 4 scalar file proves a rational cutoff/occupation lemma, two-variable Cauchy inequality, and strictness/growth of the weighted-book ratio without sorry; it does not formalize real exterior powers or the spectral theorem. The mathematical arguments in Sections 1–6 are the proofs.

Related work: Lew, "Laplacian eigenvalues of independence complexes via additive compound matrices" (arXiv:2307.14496, Discrete Analysis 2024:15), develops compound-matrix lower bounds for the full Laplacian of flag/independence complexes, including vertex weights. Zhan–Huang–Zhou, "Eigenvalue Bounds for Combinatorial Laplacians and an Application to Random Complexes" (Electronic J. Combin. 33(4), 2026, #P4.43, DOI 10.37236/15204), extends related lower bounds. Our claims concern upper-Laplacian positive spectra, explicit nonnegative defects, a quantitative upper gap, and exact equality spaces. The specific priority of these companion statements remains to be independently checked; do not treat them as new original-question solutions.

Review requests: reconstruct the compound action and cycle-space min-max argument, confirm the grouping in (8) including the omitted-clique term, verify (9) including the factor 2 in the defect count, reconstruct both directions of (13), and check the shadow argument. No original solution count changes.
