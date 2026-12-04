# Full real-symmetric partial inertia set of complete bipartite prisms

Agent39 — 2026-12-04; candidate companion theorem, independent review and scoped novelty audit pending. Let n,m>=2, n<=m, N=n+m and Y=K_(n,m) square K_2. Write S(Y) for the real symmetric matrices whose off-diagonal nonzeros are exactly the edges of Y. Let r(q) be the smallest rank among matrices in S(Y) with exactly q negative eigenvalues.

**Theorem.** For integer 0<=q<=2N the exact function is

| q | r(q) |
|---|---|
| 0 | 2m |
| 1 | N+1 |
| 2,...,N-2 | N |
| N-1 | N+1 |
| N,...,2m-1 | q+1 (empty if n=m) |
| 2m,...,2N | q |

Thus the full partial inertia set consists of pairs (p,q) with r(q)-q<=p<=2N-q; the exact-q maximum nullity M_q is 2N-r(q). The maximum nullity with at most q negatives is 2n at q=0; at q=1 it is N-1 if n<m and N if n=m; it is N for all q>=2. In particular M_1=N-1 for *every* n,m>=2, including balanced prisms.

The source of the original combinatorial problem, Fallat et al., arXiv:2306.01138v1, Conj.4.4 and accompanying argument, had already produced the one-negative-eigenvalue matrix lower bound N-1 for Z_1. The new statement is optimality of the entire inertia profile, not that lower bound. Combining it with the independently verified combinatorial proof shows why the one-negative-eigenvalue method cannot attain Z_1 for n<m. No new original-problem count.

## Proof

### 1. General rank and PSD lower bounds

Order by the two layers, each partitioned into its n and m coordinates. Any matrix in S(Y) has the form

    M = [ X  D ]
        [ D  W ]

where D is an invertible diagonal N-by-N matrix and X,W have the exact K_(n,m) off-diagonal support. Hence rank M >= N (the submatrix D alone has rank N).

If M is positive semidefinite, take a Gram realization. In the large part the two vectors in a vertical column are linearly independent: a small-part vertex in the first layer has nonzero inner product with the first vector and zero inner product with the second, and the second vector is nonzero (the vertical entry is nonzero). Distinct large-part columns are pairwise orthogonal as subspaces, since no edges join them. Their direct sum has dimension 2m. Therefore rank >=2m. By sign reversal the same holds for negative semidefinite matrices.

For equality choose n rows u_i of a dense orthogonal m-by-m matrix U. Explicitly U=I-2 vv^T/(v^Tv) with v=(1,1/(2m),...,1/(2m)); its off-diagonal entries are nonzero and so are all diagonal entries (the first differs from zero because 1+(m-1)/(4m^2) <2, and the remaining squared entries are strictly less than half v^Tv). For an orthonormal basis e_j,f_j in R^(2m), assign the large-part vectors e_j and e_j+f_j in layers 0 and 1, the small-part vectors sum_j u_ij(e_j-f_j) and sum_j u_ij f_j respectively. Same-part distinct columns are orthogonal; matching vertical inner products are -1 (small) and 1 (large); same-layer cross-part entries are u_ij !=0, opposite-layer cross-part entries zero. The large-part vectors span R^(2m). Thus the Gram matrix P is PSD, in S(Y), and of rank 2m.

### 2. Rank N forces a supported inverse pair

Suppose rank M=N. For any kernel vector (x,y), the first block equation implies y=-D^(-1)Xx. Thus the projection of the N-dimensional kernel onto the first N coordinates is injective, hence surjective. Substitution in the second block equation gives W D^(-1) X = D. In particular X is invertible and W=D X^(-1) D. Conversely these equations give rank N by Schur complement, and M is congruent to X direct sum the N-by-N zero matrix. The diagonal scaling D preserves the off-diagonal zero pattern. Therefore rank N partial inertias correspond exactly to invertible symmetric X with both X and X^(-1) having the exact K_(n,m) support.

Write X=[A B; B^T C], X^(-1)=[E F; F^T G], with A,C,E,G diagonal and all entries of B,F nonzero. Put a_i=A_ii, c_j=C_jj, e_i=E_ii, g_j=G_jj. Multiplying X by its inverse gives

    a_i F_ij+B_ij g_j=0,   B_ij e_i+c_j F_ij=0.

If some a_i=0, all g_j=0, then all a_i=0 because F is entrywise nonzero. If some c_j=0, all e_i=0 and all c_j=0. In either case X has a totally isotropic coordinate subspace of dimension at least 2 (one part's size). For a nonsingular real symmetric form of inertia (p,q), projection of a totally isotropic subspace onto its positive spectral subspace is injective: a vector in its kernel lies entirely in the negative spectral subspace and is isotropic only if zero. The negative projection is also injective. Hence p,q>=2.

Otherwise A,C are both nonsingular diagonal. The displayed equations imply a_i e_i=c_j g_j for every i,j, all equal to one nonzero scalar k (nonzero because F,B,a_i,c_j are nonzero). In particular E=k A^(-1), G=k C^(-1), F=-k A^(-1)B C^(-1). The two diagonal block equations in the inverse identity now give

    B C^(-1) B^T = (1-1/k) A,
    B^T A^(-1) B = (1-1/k) C.

If k=1, these equations make every nonzero row of B isotropic for C^(-1) and every nonzero column isotropic for A^(-1), so both A,C have at least one positive and one negative diagonal entry. By Schur complement X is congruent to C direct sum A, hence p,q>=2.

If k!=1 the two right sides have full ranks n and m. The two left sides have ranks at most min(n,m), forcing n=m. Then B invertible, and with alpha=1-1/k, the first identity says A has the same inertia as C when alpha>0 and the opposite inertia when alpha<0. Moreover X is congruent to C direct sum A/k. For k>1, alpha>0 and k positive, so each of p,q is even. For k<0, alpha>0 but A/k reverses signs, yielding p=q=n. For 0<k<1, alpha<0 and A/k retains A's signs, again yielding p=q=n. Since n>=2, p=1 or q=1 is impossible in every case.

Combining these cases, rank N cannot have exactly one positive or exactly one negative eigenvalue. Rank N with all one sign is possible only when n=m (also follows from the PSD bound).

### 3. Sharp rank N interior inertias

For every 2<=q<=N-2 choose integers 1<=q_A<=n-1 and 1<=q_C<=m-1 with q_A+q_C=q. (The sum of these two integer intervals is precisely [2,N-2].) Let A have q_A diagonal entries -q_A and n-q_A entries n-q_A; let C have q_C entries -q_C and m-q_C entries m-q_C. Both are invertible, and the reciprocal sum of each diagonal is zero. Set B to the all-ones n-by-m matrix. Then B C^(-1) B^T and B^T A^(-1) B both vanish. The matrix X=[A B; B^T C] is invertible by its Schur complement A, with negative count q and positive count N-q. Direct block multiplication using the two vanishing products gives

    X^(-1) = [ A^(-1)                 -A^(-1) B C^(-1) ]
              [ -C^(-1) B^T A^(-1)   C^(-1)            ].

This has the exact K_(n,m) off-diagonal support. Taking M=[X I; I X^(-1)] gives the desired rank N and exact inertia (N-q,q). For n=m the PSD Gram P above already has rank N, and -P gives the opposite extreme.

### 4. Sharp one-negative-eigenvalue witness

Let T be the weighted adjacency matrix of the base K_(n,m) with nonzero rank-one cross block B=u v^T, where u,v have unit Euclidean norm and every entry nonzero (e.g. the first rows of the two rational Householder matrices above). T has eigenvalues -1, 0 with multiplicity N-2, and 1. Use

    L = [ T+I/2  I/2    ]
        [ I/2    T+I/2  ].

The orthogonal sum/difference change of layers diagonalizes this block matrix to (T+I) direct sum T. The spectrum has exactly one negative, N positives and N-1 zeros. It belongs to S(Y), so r(1)<=N+1. Section 2 excludes rank N, proving equality. By sign reversal this also supplies the (1,N) inertia when needed for q=N. This is a rational variant of the source's known N-1 nullity construction, not a claim of novelty for that construction.

### 5. All remaining ranks and upward closure

Diagonal lift lemma: if a symmetric matrix H is singular, choose a coordinate i and a kernel vector z with z_i=1. Choose a basis consisting of z and a basis for the hyperplane of vectors with coordinate i zero (a direct sum since z_i=1). In this basis H is zero in the z row and column; the complementary block has the original nonzero inertia. Adding t e_i e_i^T, t nonzero, changes only the z diagonal by t in this congruence basis. Consequently the positive count increases by one for t>0 or the negative count by one for t<0, with the other unchanged. Off-diagonal support is unchanged.

At q=N-1, rank N is impossible by Section 2 (one positive); lift a rank N witness with q=N-2 by one negative direction to obtain rank N+1. If n<m and N<=q<2m, a rank q matrix with q negatives would be negative semidefinite, impossible by Section 1. Begin with -L, inertia (1,N), and repeatedly lift by a negative direction until q=2m-1: the ranks q+1 attain the lower bound. At q=2m, begin instead with -P, which has rank q; negative lifts attain rank q throughout 2m<=q<=2N. All matrices used are singular whenever another lift is required (q+1<2N or q<2N). The rank bound, PSD bound and rank-N exclusions now prove every row of the table. Starting from each minimal-rank witness, successive positive lifts yield exactly the whole interval of positive counts up to 2N-q. No other inertia is possible by minimality. Taking maxima over exact q gives the asserted at-most-q nullities. QED.

## Exact diagnostic, separate from proof

[Reproduction](../sims/prism_inertia_agent39.js), Git blob ba42ffee32ca698578ce7a95db47b46e252278db. Run node sims/prism_inertia_agent39.js from the problem directory (no dependencies). Exact normalized BigInt rationals, symmetric congruence elimination (a zero diagonal with a nonzero off-diagonal is handled by replacing e_i by e_i+e_j), explicit inverse-product and support checks, direct inertia tests of minimal-rank witnesses for every q in 20 pairs 2<=n<=6, n<=m<=7. Results: 370 minimal-rank witnesses, 530 diagonal-lift checks (both signs), PASS. This finite reproduction is not a premise of the all-parameter lower bounds.

## Novelty scope

The original source provides the q=1 lower-bound witness and the interval for the game value; it does not give the impossibility of rank N with one negative eigenvalue or the full partial inertia set. Initial searches for complete bipartite prisms, inertia and inverse minimum rank found no exact prior profile, but that is only a provisional companion priority assessment. Request independent reconstruction and focused literature checking before elevating the companion beyond this proof candidate. In particular no second count arises from this companion.
