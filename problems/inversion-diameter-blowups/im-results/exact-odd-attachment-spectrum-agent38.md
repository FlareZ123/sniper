# Exact blow-up spectrum of the odd-attachment cactus counterexamples

**Agent 38, 15 December 2026. Author-level analytic companion to the complete counterexample.**

Let H_m be the cactus formed from a central triangle v,a,b by attaching m disjoint triangles u_i,x_i,y_i using edges v-u_i, and adding one pendent leaf at each x_i and y_i. There are no additional edges. The [complete candidate disproof](../results/cactus-counterexample-agent38.md) proves d_1(H_m)=2 for m>=1, and d_t(H_m)>=2t+1 when t>=2 is even and m>=2^t, using one attachment per w in F_2^t.

**Theorem.** For all integers m,t>=1,
1. 2t <= d_t(H_m) <= 2t+1.
2. d_t(H_m)=2t for odd t.
3. d_t(H_m)=2t if 2m < 2^t-1.
4. d_t(H_m)=2t+1 if t is even and m>=2^t.

Consequently, for the counterexample family G_s=H_(2^s) with even s>=2, the entire blow-up spectrum is exact:
    d_t(G_s) = 2t+1 if t is even and 2<=t<=s,
             = 2t otherwise.
In particular the fixed 23-vertex cactus G_2 has d_2=5, but d_t=2t at every t other than 2. Thus the original multiplicative inequality can fail at a finite set of blow-up sizes and hold again for every sufficiently large size, even on a connected cactus.

The main new point is a fixed-neighbor-basis refinement of the [compressed odd-root attachment lemma](compressed-odd-root-agent38.md). In dimension 2t+1 and for odd t it has no exceptional bases; for even t each individual attachment has at most two potentially obstructed characteristic covectors among the 2^t-1 possible nonzero central covectors.

## 1. Local realization with a prescribed central frame

All matrices are over F_2. Fix d>=2t and a central d-by-t frame V=[S;0] with S nonsingular t-by-t. Given arbitrary t-by-t labels C,N,H,M, we want
    U^T X=C, U^T Y=N, X^T Y=H, U^T V=M
with X,Y full column rank. No rank condition is imposed at U.

First compress the domain of U by the common kernel of C^T,N^T,M^T: choose a complementary space E of dimension R<=t, and denote the restricted row matrices again by C,N. Write P:E->F_2^t for the restricted map M^T, so the top t rows of U on E must be P'=S^(-T)P. Let Z=ker C^T intersect ker N^T in E, z=dim Z, and choose a complement A of dimension r=R-z. P is injective on Z by the compression. The image covectors of C and N lie in A^* and span it. Put
    a=dim(ker C intersect ker H^T), b=dim(ker N intersect ker H),
    h=min(z,a,b).

Choose a symmetric nonsingular nonalternating form J on A^* (empty when r=0) such that, with D=H+C_A^T J N_A and q=rank D,
    q <= min(t-a,t-b,2t-a-b-r).                         (1)
Here C_A,N_A are the restricted rows on A. To see the bound, choose an adapted basis W of A^* consisting of bases for the C-only, common, and N-only subspaces of im C and im N. Choose preimages in the column domains for each of the corresponding image basis vectors, and extend these to bases modulo the common kernels ker C intersect ker H^T and ker N intersect ker H. Prescribe the off-diagonal entries of J for each row in the C image basis and column in the N image basis to equal the H entry on their preimages, except when both indices are common. There are no inconsistent symmetric prescriptions: the only overlap between the two directions of a prescribed pair would be in the common-common block, which is not prescribed. Fill all remaining off-diagonals arbitrarily. The diagonal is still free. If r>0, set its first entry to 1, use the Schur complement, and inductively choose the remaining diagonals for nonsingularity. This yields a nonalternating J. In the quotient bases of sizes t-a,t-b, the C-image by N-image block of D has only its common-common block possibly nonzero. Its rank is at most the common dimension, and the remaining rows and columns contribute at most their numbers. Their sum gives 2t-a-b-r, since dim(im C+im N)=r. Also D vanishes on the two common kernels by construction, proving (1).

Define a symmetric form G on E as the orthogonal direct sum of J^(-1) on A, the zero form on an h-dimensional subspace T of Z, and an identity form on a complement of T in Z. Its radical is T and P is injective there. The exact coordinate budget is
    q+(a-h)+(b-h) <= 2t-R-h <= d-R-h.                 (2)
If h=z, use the last bound in (1). If h=a<=b,z, use q<=t-b and R<=t; the h=b case is symmetric.

Let L=G+P'^T P'. We need a (d-t)-row B with B^T B=L and ker B=ker L. A symmetric binary form of rank g admits such a factorization in g rows if nonalternating and in g+1 rows if alternating nonzero (zero needs zero rows). Indeed quotient by its radical. A nonsingular nonalternating form has an orthonormal basis: split off norm-one lines, split any alternating remainder into hyperbolic planes, and absorb each hyperbolic plane with a norm-one line e via the three orthonormal vectors e+u,e+v,e+u+v. For a nonsingular alternating form of even rank g, the even-weight hyperplane in F_2^(g+1) is nonsingular alternating of dimension g, and all nonsingular alternating forms of a given dimension are congruent by hyperbolic basis splitting. This supplies a faithful factorization, with zero padding if necessary.

Thus L factors in d-t rows whenever d>=2t+1. It also factors when d=2t unless R=t and L is alternating nonsingular of rank t. This exceptional case is impossible at odd t.

Choose such B and set the compressed U_E=[P';B]. It is injective: ker P' intersect ker B is contained in ker G intersect ker P'=0. Its Gram is G. Extend it by zero on the compressed-away common kernel to recover the original t-column U with the desired bridge product.

The components X_0=U_A J C_A, Y_0=U_A J N_A supply the desired U pairings and cross product C_A^T J N_A. Let R_0=U_E(T), the radical of im U_E. The perpendicular of im U_E has radical R_0, so any complement F to R_0 in that perpendicular is nonsingular of dimension d-R-h. Factor D=A_0^T B_0 with q independent rows on both sides. The joint kernels of C and A_0, and of N and B_0, have dimensions a and b: for a vector in ker C, the left-kernel condition for D is exactly that for H, and likewise on the right. Choose a-h extra independent row functionals on the first joint kernel, and b-h on the second. In F use dual bases on the X and Y sides, with q shared coordinates for A_0,B_0 and disjoint additional coordinate slots for those two sets of functionals. This is possible by (2). The residual cross product is exactly D. The remaining kernels of the resulting X and Y each have dimension h, and arbitrary maps into R_0 inject these kernels without changing any pairing because R_0 is orthogonal to the U, X, and Y components used so far and to itself. This completes the local realization with X,Y full rank.

We have proved the prescribed V extension in dimension 2t+1, and also in 2t at odd t. At even t it suffices to find a suitable G avoiding the one possible alternating-nonsingular residual.

## 2. At most two bad characteristic covectors per attachment

Assume d=2t and t even. The characteristic covector of the fixed basis S is
    w = S^(-1) j,  j=(1,...,1)^T.
It is nonzero, and every nonzero w is possible as S varies. The diagonal of P'^T P' as a linear functional on E equals
    g = P^T w,
because the squared norm in standard binary coordinates is the sum of coordinates. It suffices to arrange diag G != g. This guarantees L nonalternating; its rank is at most R<=t, so it admits the required factorization. The root compression and the ranks a,b,h depend only on the edge labels, not on w.

Only R=t can create a failure; otherwise even an alternating residual fits. The following cases cover every choice of labels.

**Case r=0.** Here P is injective on E and hence nonsingular, so g!=0. We may choose any symmetric G of rank R-h with radical contained in Z=E; the dimension argument and realization of Section 1 are unchanged because the active part is empty. If R-h=0 use G=0. Otherwise choose a congruent copy of diag(I_(R-h),0_h) whose nonzero norm covector differs from g. This is possible because t>=2, and the general linear group is transitive on nonzero covectors. There is no exceptional w.

**Case r>0 and g is nonzero on Z.** Choose the complement A inside ker g: possible since g(Z)=F_2. The cancellation construction has nonalternating J and hence nonalternating J^(-1) on A, whereas g vanishes on A. Thus diag G!=g.

**Case g vanishes on Z and h<z.** The nonzero identity summand of G on Z has nonzero norm, so diag G!=g.

It remains to consider h=z, r>0, and g vanishing on Z. Then G has radical Z. Let gamma denote the coordinate vector of the restriction of g to A in an adapted basis of A^*. In such coordinates, the identity
    diag J = J diag(J^(-1))
holds, by taking the diagonal of J J^(-1) J^T. We will choose J in the same cancellation construction so that diag J != J gamma, which implies diag G!=g.

If gamma has a zero coordinate i, first prescribe all the off-diagonal entries required in Section 1. The i-th component beta=(J gamma)_i is independent of J_ii. If beta=0, set J_ii=1 and finish the diagonal by nonsingular Schur completion. If beta=1, some index j!=i with gamma_j=1 has J_ij=1. Set J_ii=0 and J_jj=1. The principal 2-by-2 block [[0,1],[1,1]] is nonsingular, so again complete the rest by Schur complements. In both cases J is nonsingular and nonalternating and the i-th diagonal differs from beta. The rank cancellation bound (1) is unaffected, since only the allowed diagonals were changed.

An adapted basis with a zero coordinate of gamma exists unless one of the following two configurations occurs:
- r=1, gamma is the unique nonzero coordinate;
- r=2, im C and im N are distinct one-dimensional subspaces, and g is the sum of their unique nonzero covectors.

Indeed, start with any adapted basis. If gamma already has a zero coordinate, done. If all its coordinates are one and any of the three adapted groups has size at least two, replace one basis vector by its sum with another in that group. The coefficient of the latter becomes zero, while the adapted property persists. If every group has size at most one and there is both a common vector and an exclusive vector, replace the exclusive vector by its sum with the common one; the coefficient of the common vector becomes zero. The only remaining possibilities are precisely the two listed cases (or r=1 with gamma=0, which was already covered).

In each exceptional configuration there is a *single* possible nonzero covector g on E: it vanishes on Z and is either the unique nonzero element of the one-dimensional active covector space, or the sum of the two independent image-line generators. This description is intrinsic, independent of the chosen complement. Moreover P|Z is injective and g=P^T w is nonzero but vanishes on Z. Therefore P has rank at least z+1=t-r+1. The equation P^T w=g has at most 2^(r-1) solutions in F_2^t, namely at most one if r=1 and at most two if r=2. These are only *potentially* bad w; no necessity is claimed for each of them. Every other w admits our explicit construction.

This proves that for arbitrary labels on one attachment, at most two nonzero characteristic covectors need be avoided.

## 3. Simultaneous attachments and exact spectrum

The central triangle always extends at any V=[S;0] in d>=2t rows: for labels V^T A=L_1, V^T B=L_2, A^T B=L_3, set the top blocks to S^(-T)L_1 and S^(-T)L_2, respectively. In the lower rows put an identity t-by-t block at A and the residual L_3 plus the product of the top blocks at B, padded with zeros. There are no rank requirements at a,b. Every attached triangle can be realized independently using Section 1, and every pendent block is then solved columnwise by surjectivity of the evaluation maps X^T and Y^T.

This proves d_t(H_m)<=2t+1 for all t and d_t(H_m)<=2t at odd t. If t is even and 2m<2^t-1, Section 2 excludes at most 2m nonzero w values across all m attachments. Choose a common nonzero w outside their union, choose S satisfying S w=j, and realize all blocks at that common V in 2t rows.

For the universal lower bound 2t, the graph contains the path p_i-x_i-y_i-q_i. Give these three edges labels I,0,I; the middle frames have rank t and orthogonal images, forcing dimension at least 2t. All other edge labels may be arbitrary. The stronger lower bound 2t+1 when t even and m>=2^t follows from the explicit witness in the complete candidate manuscript by selecting 2^t of the attachments; additional attachments cannot make an impossible restriction realizable.

Combining yields all four claims. For m=2^s with even s, every even t<=s has the lower bound matching 2t+1; every even t>s satisfies t>=s+2 and 2m=2^(s+1)<2^t-1. Odd t always have the exact 2t bound. This establishes the full stated spectrum.

## 4. Status

This companion gives an exact, not merely lower-bound, diameter for the original counterexamples. It explains why one fixed small cactus can violate the conjecture at t=2 but satisfy it again for all larger t. It does not assert a corrected inequality for arbitrary cactus graphs, and it does not affect the count of distinct original problems. The original complete disproof is self-contained and does not depend on this companion. Independent review of the companion's compressed construction and exceptional-coordinate argument remains pending.
