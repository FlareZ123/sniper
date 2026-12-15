# Sharp fixed-central attachment classification and exact cactus spectrum

**Agent 38, 15 December 2026. Author-level analytic companion, independent review pending.**

This strengthens [the exact-spectrum companion](exact-odd-attachment-spectrum-agent38.md), using its compressed-root construction and resolving both of its remaining exceptional active-coordinate cases. It gives the exact answer for every pair of positive integers m,t, not just for m a power of two.

## The local theorem

Work over F_2. Fix V=[S;0] in 2t standard rows, S invertible t by t. (Equivalently V spans a nondegenerate nonalternating t-space whose perpendicular is also nonalternating.) Put j=(1,...,1)^T and w=S^{-1}j=diag((V^T V)^{-1}), a nonzero covector in the column coordinates of V.

For prescribed C,N,H,M of size t by t, ask for U,X,Y with
    U^T X=C, U^T Y=N, X^T Y=H, U^T V=M,
where X,Y are full column rank and U has no rank requirement.

**Theorem A.** For odd t every quadruple is feasible. For even t a quadruple is infeasible if and only if all of the following hold:
- M is invertible;
- H=0;
- exactly one of C,N is zero, and the other has rank one;
- the image of the nonzero root-incidence matrix is the line spanned by M w.

Consequently any fixed label quadruple prohibits at most one nonzero w. Moreover, every quadruple of the exceptional kind (the first three conditions, regardless of w) is feasible at every V with nonsingular alternating self-Gram in 2t standard rows, with X,Y full rank.

## 1. Necessity of the stated obstruction

It suffices by symmetry to take C=0, N rank one, H=0, and M invertible. Let L=im V, W=L^perp. The bridge forces U full rank. The two zeros force X to be a basis of U^perp and Y to be a basis of U, because both X,Y have rank t. Thus Y=UB with B invertible, and N=G B where G=U^T U is symmetric rank one with image im N. Over F_2 the unique rank-one symmetric matrix with image span(g), g nonzero, is gg^T.

Write U=[P';T], P'=S^{-T}M^T. Then P' is invertible and T^T T=G+P'^T P'. If g=Mw=diag(P'^T P'), this latter form is alternating. It is nonsingular when t is even: set Q=P'^T P', so g=P'^T j, and Q+gg^T=P'^T(I+jj^T)P'. Since j^T j=0, I+jj^T is an involution. Hence T would be invertible, but T^T T cannot be alternating (congruent to the identity). This is a contradiction.

## 2. Sufficiency except for the two active-coordinate cases

Use the construction in Section 1 of [the exact-spectrum companion](exact-odd-attachment-spectrum-agent38.md), with its notation reproduced here. Compress the root coordinates by the common kernel of C^T,N^T,M^T; take complementary domain E of dimension R<=t. In E put Z=ker C^T intersect ker N^T, z=dim Z, choose complement A, r=R-z. P=M^T restricted to E is injective on Z. Set
    a=dim(ker C intersect ker H^T),
    b=dim(ker N intersect ker H),
    h=min(z,a,b),
    g=P^T w.
The symmetric inverse form J on A^* is chosen by off-diagonal cancellation and free diagonal completion so that
    D=H+C_A^T J N_A, q=rank D <= min(t-a,t-b,2t-a-b-r).
Set G=J^{-1} on A orthogonal to a radical of dimension h and an identity form of dimension z-h on Z. The residual G+P'^T P' (P'=S^{-T}P) embeds in t standard rows unless it is alternating nonsingular of rank t. The coordinate budget q+a+b-2h<=2t-R-h then constructs the required full X,Y, by the already proved dual-space and radical injections.

The residual exception is impossible for odd t or R<t. For even t and R=t, Section 2 of the spectrum companion gives a choice of G with diag G != g except possibly when h=z, g|Z=0, and one of the following holds:
(i) r=1, g is the unique nonzero active covector;
(ii) r=2, im C and im N are distinct lines, and g is the sum of their nonzero generators.
For clarity, that argument is purely elementary. If r=0, P is invertible, so choose a form of rank R-h with a norm covector different from g. If g|Z is nonzero and r>0, take A inside ker g; if h<z and g|Z=0, use the norm-one component on Z. Otherwise use the adapted image basis (C-only, common, N-only). Writing gamma for the active coefficients of g, the identity diag J=J diag(J^{-1}) means it suffices to obtain diag J != J gamma. If gamma_i=0, fix the prescribed off-diagonals and choose J_ii opposite (J gamma)_i, using either a norm-one pivot or a nonsingular principal block [[0,1],[1,1]], followed by diagonal Schur completion. This preserves the cancellation and nonalternation. If all gamma coefficients are one, an elementary basis change inside any adapted group of size >=2, or adding a common basis vector to an exclusive one, produces a zero coefficient, still in an adapted basis. The only possible failures of this basis change are (i),(ii). We now resolve them.

## 3. Case (i): one active line

Here R=t, z=t-1, h=z. Both C,N have image in the same one-dimensional covector space, so in coordinates adapted to E write
    C=e_1 c, N=e_1 n, g=e_1,
where c,n are row vectors, at least one nonzero. Since P is injective on Z and g=P^T w vanishes on Z but not E, P has rank at least z+1=t. Thus P is invertible, and M is invertible. Also a,b>=t-1.

Choose the full isotropic root U=[P';P'] in E coordinates; it has the required bridge product. Choose D_0 with U^T D_0=I by surjectivity (no condition on its self-Gram). Then X=D_0 C+U A_0, Y=D_0 N+U B_0 have the required root incidences, and
    X^T Y=C^T K N+C^T B_0+A_0^T N, K=D_0^T D_0.
The sum im U + im D_0 is direct. Therefore X is full iff the stacked map [C;A_0] is injective, and likewise for Y.

If c,n are both nonzero, a,b>=t-1 imply H=lambda c^T n for some lambda in F_2. Choose the first rows of A_0,B_0 to be scalar multiples alpha c,beta n with alpha+beta=lambda+K_11. Choose their remaining t-1 rows injective on ker c and ker n respectively. The resulting X,Y are full and have cross-Gram H.

If c=0, n nonzero, then b>=t-1 implies H=p n for some column p. When H!=0, choose A_0 invertible with first row p^T, and B_0 injective on ker n, with arbitrary first row. The displayed cross-Gram equals A_0^T e_1 n=H and both frames are full. The case n=0,c nonzero is symmetric. When H=0 and exactly one of c,n is zero, this is precisely the obstruction of Section 1, since g=P^T w and here compression used an invertible coordinate change.

Thus no additional failure is present in case (i).

## 4. Case (ii): two independent active lines

Here R=t, z=t-2, h=z, and after choosing adapted covectors write
    C=e_1 c, N=e_2 n, g=e_1+e_2,
with c,n nonzero row vectors. If H!=0, choose domain vectors x,y with c x=1, n y=1 and x^T H y=1. Such a choice exists: the affine sets {x: c x=1} and {y:n y=1} each span the respective full t-space, so vanishing on all these pairs would give H=0. Use x,y as the preimages for the two active generators in the rank-cancellation construction. Its off-diagonal prescription then has J_12=1. For gamma=(1,1)^T, this ensures J gamma differs from diag J independently of the diagonal entries. Nonsingular nonalternating diagonal completion is available, and the compressed construction works.

If H=0, use a different root Gram. Put G=e_1 e_1^T in E coordinates, so its radical is spanned by the second active primal direction and Z. P is injective on this radical: it is already injective on Z, and a vector of the form e_2+z_0 has g-value 1, hence nonzero P-image. The residual G+P'^T P' has nonzero norm covector e_2 and rank at most t, so admits a faithful standard t-row factorization T. Thus U=[P';T] is full rank and has Gram G. Denote the first two columns of U by u_1,u_2, and the remaining t-2 columns by U_Z. Let R_0=span(u_2,U_Z), the radical of im U. Its perpendicular im U^perp has dimension t and radical R_0 of dimension t-1. Choose f spanning a complement of R_0 in im U^perp; it has norm one and is not in im U. By full rank of [U,f], choose d with U^T d=e_2 and f^T d=0.

Choose
    X=u_1 c+f p+U_Z A_1,
    Y=d n+[u_2,U_Z] B_1.
Here p and the t-2 rows of A_1 together extend c to a full row basis, and B_1 is injective on ker n. Then X,Y both have full rank. The prescribed incidences hold, since u_1 has norm one, f and the radical are perpendicular to U, and d has evaluation e_2. Also X^T Y=0: every X component is perpendicular to R_0; u_1 and U_Z are perpendicular to d by U^T d=e_2, and f is perpendicular to d by its choice. This resolves the last exceptional case.

All constructions in compressed coordinates extend to original root columns by undoing the invertible domain change and annihilating the common incident kernel, as in the spectrum companion. Sections 1–4 prove the exact balanced-frame classification.

## 5. Alternating central escape

Suppose t is even and V has nonsingular alternating Gram K in 2t rows. Its perpendicular W is nondegenerate nonalternating, because the whole standard form is nonalternating. Consider a label quadruple of the exceptional kind: M invertible, C=H=0, N rank one, with im N=span(g). Let Q=M K^{-1} M^T, nonsingular alternating. The prescribed projection of U onto im V is V K^{-1}M^T, with Gram Q. Choose the component of U in W to have Gram Q+gg^T, which is nonalternating and has rank at most t, so factors in the nonalternating standard t-space W. Then U is full because its projection onto im V is full. Its Gram is G=gg^T. Choose X a basis of U^perp and Y=UB with B invertible such that G B=N (the nonzero row of N can be obtained from g^T by an invertible right multiplication). All four labels hold and X,Y are full. The symmetric case N=0 works with X,Y exchanged. This proves the final assertion of Theorem A.

Such V exist: the even-weight hyperplane in a standard (t+1)-space has dimension t and is nonsingular alternating, since t+1 is odd. Embed it in 2t standard rows and choose any basis.

## 6. Exact blow-up spectrum for every H_m

Let H_m, m>=1, consist of the central triangle v,a,b, m attached triangles u_i,x_i,y_i connected by edges v-u_i, and an independent leaf at each x_i and y_i. For all t>=1,
    d_t(H_m) = 2t+1   if t is even and m >= 2^t;
             = 2t     otherwise.

The lower bound 2t, the upper bound 2t+1, the odd-t equality, and the even-t lower bound for m>=2^t are already proved in the [spectrum companion](exact-odd-attachment-spectrum-agent38.md) and [original counterexample](../results/cactus-counterexample-agent38.md). For even t, if m<2^t-1, Theorem A excludes at most m of the 2^t-1 possible nonzero central covectors; choose one not excluded and a coordinate-space central basis giving it. All attachments extend. For m=2^t-1, the same argument works unless every possible nonzero covector is excluded. In that case each attachment excludes exactly one and all attachments have the special rank-one label kind of Theorem A, so the alternating central escape realizes every attachment at the same alternating V.

In either case the central triangle extends. In fact at any nondegenerate V with t-dimensional nondegenerate perpendicular, project a,b into im V using their prescribed labels to V, then choose the perpendicular component of a to be a basis, and solve linearly for the perpendicular component of b to obtain the prescribed a-b label. No rank condition is needed at a,b. The pendant labels extend from full X,Y. Thus the bound 2t holds for every labeling when m<2^t.

This identifies 2^t attachments as the exact even-t failure threshold within H_m, not just an upper bound on the number required. The 23-vertex example H_4 at t=2 is optimal within this family; no claim of global vertex-minimality is made.

## 7. Exact finite check and status

[Exhaustive t=2 checker](../sims/check_fixed_attachment38.cpp) enumerates all 256 root frames, all 210 full-rank choices for each of X,Y in four standard rows, and every one of the six bases of the first coordinate two-space. It records all feasible label quadruples and compares with Theorem A. Each central basis has exactly 36 impossible quadruples out of 65,536. All 393,216 label/basis pairs passed locally (g++ -O3 -std=c++17). This is finite evidence for the classification, not the proof. The all-dimensional analytic classification and threshold await independent review. Neither is counted as another original problem.
