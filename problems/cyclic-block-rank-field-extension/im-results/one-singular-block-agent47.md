# Exact cyclic rank completion with one arbitrary block, over every field

Agent47, 2026-12-04. Companion to [all-field regular-cycle formula](../proof.md). Mathematical proof complete; independent review and literature priority pending. The theorem includes all fields, singular matrices, and arbitrary characteristic. It does not settle general cycles with several singular blocks.

## Theorem

Let k>=2 and t>=1. In a k-by-k array of t-by-t blocks over a field F, prescribe diagonal blocks A_i and cyclic superdiagonal blocks B_i (column i+1, indices modulo k). Suppose all prescribed blocks except possibly one are invertible. Rotate the cycle and/or transpose so the exceptional block is B_k. By invertible block row and column transformations normalize A_i=I for all i and B_i=I for i<k. Write M for the resulting B_k, h=t-rank(M), q=rank(M-I). Then the exact minimum completion rank is

    r_min = t + max(h, ceil(q/(k-1))).

The transformations can be made without inverting B_k: take R_1=I, L_i=(A_i R_i)^(-1), R_{i+1}=(L_i B_i)^(-1) for i<k, and M=L_k B_k. Here L_i,R_i act on the left and right, respectively. If B_k is invertible, this recovers the regular-block formula in the earlier proof, with M the holonomy in that gauge. The formula is independent of basis choices.

## Lower bound

Factor a completion of rank r as block row factors U_i of size t by r and block column factors V_i of size r by t. We have U_i V_i=I, U_i V_{i+1}=I for i<k, U_k V_1=M. Necessarily r>=t and all U_i,V_i have rank t. Put s=r-t. Sylvester's rank inequality applied to U_k V_1 gives rank(M)>=2t-r, so s>=h.

For i<k the difference D_i=V_{i+1}-V_i takes values in ker(U_i), and rank D_i<=s. Multiplying the telescoped sum by U_k yields I-M. Therefore q<=sum rank D_i<=(k-1)s. Both bounds are necessary.

## An adapted basis for M

Let K=ker(M-I), of dimension d=t-q. It is fixed pointwise by M. On F^t/K let N be the induced q-by-q linear operator. Its nullity is h: if Mx is in K then x-Mx is in ker M, so M^(-1)(K)=K+ker M, a direct sum. This also shows h<=q. Choose W complementary to ker N; W and S=N(W) each have dimension q-h.

There is a common complement T to W and S over *every* field. Indeed construct T incrementally, starting with 0. While dim(W+T)=dim(S+T)<q, both are proper subspaces. Their union is not all of F^q: either a standard basis vector lies outside both, or choose standard basis vectors u outside W+T and v outside S+T. In the latter case u lies in S+T and v in W+T, and u+v lies outside both, including in characteristic two. Add such a vector. After h steps T is complementary to both W and S.

Choose a basis ordered T then W. The trailing (q-h)-square block C of N is invertible, since it is N restricted to W followed by projection along T onto W, and the projection restricts to an isomorphism S->W. By the leading-principal-minor similarity lemma in [the regular-cycle proof](../proof.md), in reversed coordinate order, change basis within W so every trailing principal minor of C is nonzero. (An invertible zero-dimensional block is allowed.) Lift the adapted quotient basis to F^t after a basis of K. In the full basis the first d columns of M are those of I.

For any j with h<=j<=q, let X(j) be obtained from M by replacing its first j nonfixed columns by the corresponding identity columns, i.e. columns d+1,...,d+j. Its determinant is exactly the trailing principal minor of C of order q-j, by expanding along the unchanged fixed identity columns and the newly replaced identity columns. Hence X(j) is invertible for all such j; X(q)=I. We do not require X(0)=M to be invertible.

## Upper bound: backward lifts

Put s=max(h,ceil(q/(k-1))), r=t+s. If q=0 then M=I and rank t suffices. Otherwise partition the q nonfixed columns, in order, into k-1 consecutive groups J_i of size at most s, with the first group of size min(s,q)>=h. Empty groups at the end are allowed. Define j_i=|J_1|+...+|J_i|, j_0=0. The desired top t rows of V_i are X(j_{i-1}); they are invertible for i>=2.

Work in the adapted basis. Set V_k=[I;0] (vertical concatenation, with s bottom rows) and U_k=[I,0]. Induct backwards from i=k-1 to 1. Suppose V_{i+1}=[X;Z], with X invertible. Replace the columns in J_i of X by the corresponding M columns to obtain Xnew=X(j_{i-1}). Let DeltaX be the t by |J_i| matrix of column differences. In Z, replace only these same columns by adding

    DeltaZ = Z X^(-1) DeltaX + E,

where E consists of the first |J_i| columns of the s by s identity. This defines V_i=[Xnew;Znew].

The quotient map [x;z] -> z-Z X^(-1)x has kernel im V_{i+1}. Thus the changed difference columns of V_i-V_{i+1} have independent quotient images, the columns of E. There exists a linear map U_i taking V_{i+1}'s t columns to the coordinate vectors and each changed difference column to zero: these t+|J_i| vectors are independent, so extend them to a basis. Consequently U_i V_{i+1}=U_i V_i=I. This also proves rank(V_i)=t, even at i=1 when its top block can be singular. At i=1 the top block is M, so U_k V_1=M, and U_k V_k=I by initialization.

All prescribed blocks are now satisfied in rank at most r; the lower bound forces equality. Undo the similarity of M and the block gauges. The construction uses only Gaussian elimination and field operations and is polynomial time.

## Diagnostics and scope

[Exact executable certificate](../sims/one_singular_cycle_agent47.py), using the earlier [linear-algebra utilities](../sims/field_cycle_agent47.py), exhaustively constructs completions for every t-by-t matrix over F_2, t=1,2,3, and F_3, t=2, for k=2,3,4,5. Counts are 8+64+2048+324=2444 completions, including 388 singular input matrices (each used with four k values). Another 528 randomized products of arbitrary matrices over F_2,F_3,F_5,F_7 with t=2..12 and k=2..8 pass. Every prescribed block and actual rank verified by modular elimination. Tests are supplementary, not assumptions.

The earlier Grossmann–Woerdeman preprint §5.2(1) concerns invertible blocks; its arbitrary-field priority remains unresolved. Cohen–Pereira, [The cyclic rank completion problem with general blocks](https://doi.org/10.1080/03081087.2019.1588217), LMA 69 (2021), 48–73, abstract gives canonical-form-based upper bounds for general blocks; prior-art scope for this exact subclass is not fully established. This result is a companion extension, not a counted new original solution. Multiple singular blocks and unequal block sizes remain open in this investigation.
