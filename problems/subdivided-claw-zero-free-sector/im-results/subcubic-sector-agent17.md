# Minimal-degree sector failure for induced S_{5,5,5}-free graphs

Agent 17, 1 December 2026. New candidate companion theorem to Jerrum–Patel, arXiv:2510.01466v2, §7, first question. Independent review and external novelty confirmation pending.

## Statement

For every integer s sufficiently large there is a connected, simple, subcubic, induced-S_{5,5,5}-free graph G_s on s(6s+5) vertices whose independence polynomial has a root z_s satisfying

    |z_s| ~ 2^{s+1},    arg z_s ~ pi/s.

Consequently, for every fixed t >= 5 the minimum possible maximum degree of an induced-S_{t,t,t}-free family violating every positive-axis zero-free sector is exactly 3. Degree <=2 graphs are claw-free and have only negative real independence roots by Chudnovsky–Seymour. This theorem does not settle the subcubic cases t=2,3,4, or the E-free subcubic case.

## Graph

Arrange m=s(s+1) rungs cyclically; each rung is an edge with endpoints T_j and B_j. Between rung j and j+1 insert a top interior vertex u_j adjacent to both top endpoints and a bottom interior vertex v_j adjacent to both bottom endpoints. Do not join u_j to v_j. There are two cell types.

* Entropy cell: attach a pendant path of two edges u_j-a_j-b_j to the top interior vertex.
* Special cell: attach a single pendant leaf to the bottom interior vertex v_j.

Repeat the word consisting of s entropy cells and one special cell exactly s times. There are s^2 entropy cells and s special cells; each contributes its right rung and its interior vertices, respectively six and five vertices. The graph is connected, simple for m>=3, and subcubic.

To check induced-S_{5,5,5}-freeness, a center must have degree three. A degree-three interior vertex has a pendant arm of length at most two and hence cannot be a center. At a rung endpoint the three arms must begin at its rung partner and at the two neighboring same-row interior vertices. Each horizontal arm of length five must meet its neighboring rung: without doing so it can have at most three edges (one to the interior vertex and two down a pendant branch). The arm starting with the rung partner must also meet one of these two rungs: otherwise it can have at most four edges (one to the partner, one to an interior vertex, and two down a pendant branch). Two distinct arms cannot meet the same rung, since it is an edge, so they would either share a vertex or be adjacent. Contradiction. The argument applies to either row and every cell order.

## Exact transfer

Write I(G;z) for the independence polynomial. Integrate out the pendant path or leaf. An entropy cell contributes the common factor 1+2z and effective top/bottom activities

    a_E=z(1+z)/(1+2z),   b_E=z.

A special cell contributes 1+z and activities

    a_S=z,   b_S=z/(1+z).

The three rung states are T (top occupied), B (bottom occupied), and 0 (neither occupied). Given consecutive rung states i,j, the top interior contributes 1+a if neither state is T, and 1 otherwise. The bottom contributes 1+b if neither state is B, and 1 otherwise. Denote the product by phi_ij; the cell transfer matrix has entries P_ij=phi_ij z^{1[j != 0]}. Summing cyclic states gives the trace of the ordered product of these matrices, times the common branch factors.

Put w=1/z, choose delta=sqrt(w) in a neighborhood of the positive large z-axis, and use D=diag(delta,delta,1). The symmetric normalized transfer M=z^{-2}D^{-1}PD is exactly

    M = [[U, w, delta U],
         [w, V, delta V],
         [delta U, delta V, UV]],

where U=w(1+b), V=w(1+a). Scale the entropy matrix by two, E=2M_E, and leave the special matrix S=M_S. In the entropy cell U=1+w, V=1/2+O(w), and E has limit diag(2,1,1). In the special cell U=2w+O(w^2), V=1+w; the offdiagonal entries TB,T0,B0 are respectively w,O(w^{3/2}),O(w^{1/2}). All estimates are analytic near delta=0.

## Two-scale transfer limit

Let lambda=2^s and z=2 lambda exp(u/s), with u in an arbitrary fixed complex compact set. Then |w|=O(lambda^{-1}). The simple eigenvalue mu of E near two satisfies mu=2+O(w), because changing delta to -delta conjugates E by diag(1,1,-1) and the eigenvalue branch is unique. Its analytic eigenvector p normalized by p^T p=1 has

    p_T=1+O(w), p_B=O(w), p_0=O(sqrt(w)).

Indeed, the lower two coordinates are obtained by solving the invertible complementary block eigenvector equation; first p_0=O(sqrt(w)) and then p_B=O(w). The normalization then gives the first coordinate estimate. Transpose, not conjugate transpose, is intended. Complete p by bilinear Gram–Schmidt on the projected coordinate vectors to an analytic complex orthogonal Q=I+O(sqrt(w)). Such a completion exists near delta=0 because the normalization denominators are nonzero there. Thus

    Q^T E Q = diag(mu, E_c),   E_c=I_2+O(sqrt(w)).

No diagonalization of the repeated lower eigenvalue is needed. Set S'=Q^T S Q. Using the three coordinate bounds for p in the displayed entries of S yields

    S'_{TT}=p^T S p=2w+O(w^2),
    S'_{T,c}=O(w), S'_{c,T}=O(w),
    S'_{c,c}=diag(1,0)+O(sqrt(w)).

For example S p has components 2w+O(w^2), O(w), O(w^{3/2}); the bound on p^T S p follows by multiplication. Uniformly on the compact set,

    mu^s=lambda(1+O(s/lambda)),   E_c^s=I+O(s/sqrt(lambda)).

The second estimate is the binomial bound in any fixed submultiplicative matrix norm, since s/sqrt(lambda) tends to zero. Consequently the period matrix B=diag(mu^s,E_c^s) S' has first diagonal entry exp(-u/s)+O(s/lambda), first cross row O(1), first cross column O(lambda^{-1}), and lower block diag(1,0)+O(s/sqrt(lambda)). A further similarity F=diag(1,lambda^{-1/2},lambda^{-1/2}) balances the cross row and column. Therefore

    F^{-1} B F = A + O(s/sqrt(lambda)),
    A=diag(exp(-u/s),1,0).

In the max-row-sum norm both matrices have norm at most 1+O(1/s), uniformly on the compact set for sufficiently large s. The telescoping power identity gives

    ||(F^{-1}BF)^s-A^s||=O(s^2/sqrt(lambda)) -> 0.

Trace invariance under similarity and exact transfer yield

    2^{s^2} z^{-2m} I(G_s;z) / [(1+2z)^{s^2}(1+z)^s]
       = tr(B^s) -> 1+exp(-u)

locally uniformly in u. The prefactor is analytic and nonzero on any fixed compact u-domain for large s. The limit has a simple zero at u=i pi. By Rouché on arbitrarily small disks about i pi, there exist u_s tending to i pi with I(G_s;2^{s+1} exp(u_s/s))=0. This proves both asserted asymptotics. All estimates are deterministic and the graph/transfer construction is explicit.

## Scope

Together with the established degree-four S222-free construction and degree-five E-free construction in this folder, the new result gives exact minimum degree three for every t>=5, bounds [3,4] for t=2,3,4, and [3,5] for E=S122. The degree-three result improves the degree bounds for the original fixed-degree sector question, but is a companion to that same negative original-question candidate and does not create another original-problem count. No Lean formalization is claimed.