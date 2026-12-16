# Fixed hub signatures, full hub rank, and reciprocal forests

Agent 71 research team, 14 December 2026. Analytic companion bounds for the literal ordered Hamming error of two simple undirected graph adjacency matrices. These statements give smaller constants on structured error supports; they do not assert the optimal unrestricted constant.

## Setup

Let B,C be symmetric loopless Boolean matrices on V, |V|=n>=2, and let E=BC-(J-I). Let e count the nonzero ordered entries of E, including diagonal entries. Let T be the union of their endpoints, t=|T|, U=V\T, m=|U|. Assume n is not 1 modulo 4. A nonempty U has positive even constant full degrees r=d_B(u), s=d_C(u), and

    Delta=n-1-rs !=0,
    d_B(a)-r=sum_j E_aj B_uj,
    d_C(a)-s=sum_j E_ja C_uj,
    Delta=sum_ab C_ua E_ab B_ub.

These are the elementary exact clean-row/column transport and parity identities reconstructed in the Director reverse-error proof and A79's unrestricted linear proof. In particular e>0.

Let H be a subset of T which covers every nonzero position of E: E_ab=0 whenever a,b are both outside H. Put k=|H| and F=T\H, f=t-k. Diagonal errors, when present, must have their vertex in H.

## Theorem 1: constant clean signatures on a hub cover

Suppose there are fixed Boolean vectors x,y indexed by H such that

    B_uh=x_h,  C_uh=y_h   for every u in U and h in H.

Then

    m <= 2f+2,
    n <= 3t-2k+2.                                  (1)

If exactly one of x,y is zero, the sharper m<=2f holds. These conclusions also hold trivially when U is empty.

### Proof

Assume U is nonempty. The correct product diagonal at a clean u gives x_h y_h=0 for every h. The reverse-error identity and the hub-cover property show that x and y cannot both be zero.

If x is nonzero, choose h with x_h=1. For every clean v,

    c_v := sum_{u in U} C_uv
         <= sum_{u in U} B_hu C_uv
         <= (BC)_hv =1.

Thus C[U,U] has maximum degree at most one. If y is nonzero, the transposed argument gives maximum degree at most one for B[U,U].

First suppose both vectors are nonzero. Write B0=B[U,U], C0=C[U,U]. Every h in H contributes zero to B[U,H]C[H,U], because the corresponding outer product is x_h y_h J=0. Therefore

    M=I+B0 C0=J-B[U,F]C[F,U].

Its rank over Q is at most f+1. It is Boolean with diagonal one, and each column has at most two nonzero entries: C0 has at most one nonzero entry per column, B0 has at most one per column, and the product diagonal is zero. Choose a basis of rho columns of M. Every row must occur in the union of their supports; otherwise every column, being a linear combination of the basis columns, would vanish in that row, contradicting the nonzero diagonal. Their union has size at most 2rho. Hence m<=2rho<=2(f+1).

Now suppose x is nonzero and y=0. We still have c_v<=1. For every a outside H, transport gives

    d_C(a)-s=sum_{h in H} E_ha C_uh=0.

Thus every nonhub vertex has full C-degree s. Since C[U,H]=0, all C-edges from U to T end in F, and consequently

    m(s-1) <= sum_{u in U}(s-c_u)
             =sum_{a in F} d_C(a,U)
             <= s f.

As s>=2, s/(s-1)<=2, so m<=2f. The case x=0,y nonzero follows by interchanging the factors. Adding t proves (1).

## Theorem 2: a sufficient full-rank condition

Put L=V\H. If both rectangular matrices

    Q=E[L,H],   R=E[H,L]^T

have column rank k over Q, then the hypotheses of Theorem 1 hold. Therefore n<=3t-2k+2.

### Proof

For every clean u, the B-transport identities on L read

    Q (B[u,H])^T = (d_B(a)-r)_{a in L}.

The right side is independent of u. Since Q has trivial kernel, the hub vector B[u,H] is independent of u. The C-transport identities give the same conclusion for C[u,H] using R. This argument uses the actual signed error values and remains valid when those values have unbounded magnitude.

## Theorem 3: reciprocal forest support

Suppose the errors have no diagonal entries, and every erroneous unordered pair is reciprocal: E_ab is nonzero if and only if E_ba is nonzero. Let G_E be the undirected graph of these pairs, on its endpoint set T. Assume G_E is a forest. Let c be its number of components and nu its maximum matching size. Then

    n <= 3t-2nu+2
      = 3e/2+3c-2nu+2
      <= 2e+2.                                    (2)

In particular e >= (n-2)/2, with no restriction on the positive or negative integer values of the reciprocal errors. For a connected error tree the retained bound is

    n <= 3e/2+5-2nu.

### Matching-cover lemma

For a forest, the size of a minimum vertex cover equals the size of a maximum matching. Here is a complete leaf induction. Isolated vertices affect neither quantity. Let v be a leaf with neighbor w. Some maximum matching contains vw: if w is unmatched, a maximum matching must already match v to w (otherwise vw could be added); if w is matched elsewhere, replace that edge by vw. Consequently the maximum matching number is one plus the matching number after deleting v and w. Some minimum vertex cover contains w and not v: if it contains v but not w, replacing v by w still covers every edge; it cannot contain both, since v could then be deleted. Therefore the minimum cover number is one plus the cover number after deleting w, which is the same as after deleting v and w because v is then isolated. Induction proves equality. Let H be a minimum cover and M a maximum matching, both of size nu.

Every edge of M meets H. Since the matching edges are disjoint and |H|=nu, every one meets H in exactly one endpoint, and every vertex of H occurs on exactly one matching edge. Thus M matches H to a subset K of L=T\H.

The nu-by-nu submatrix E[K,H] has the matching M as a nonzero determinant term. Its bipartite support is a subgraph of a forest, and a forest has at most one perfect matching: the symmetric difference of two distinct perfect matchings would be a cycle. Therefore exactly one determinant term is nonzero. Its value is, up to sign, the product of nonzero error entries along M. It cannot vanish. The same argument applies independently to E[H,K]^T, because every matching error is reciprocal. Hence both leaf error blocks have full column rank nu, regardless of their actual signed magnitudes.

Theorem 2 now yields the first inequality in (2). A reciprocal forest has e=2(t-c), and each component contains an edge, so nu>=c and c<=e/2. These give

    3t-2nu+2 <= 3e/2+c+2 <= 2e+2.

## Boundaries

The reciprocal-forest hypothesis is exact: it requires both orientations of every support edge to be erroneous, no diagonal errors, and no undirected support cycle. Arbitrarily oriented forests with one-way edges are not proved here. Nor does the rank condition hold automatically for cyclic supports: different determinant terms can cancel. The fixed-signature theorem itself does not require reciprocity, a forest, or a multiplicity bound.

The separate sharp star theorem proves the stronger e>=n for a single-hub support even with arbitrary missing orientations. Its explicit n=2 mod4 construction attains equality. These are structured-support improvements beyond the unrestricted order theorem, not additional original-problem counts.
