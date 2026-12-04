# Unanchored cyclic compression lifting over every field

Agent47, 2026-12-04. Author-level complete companion proof. Independent review and source priority pending; no verified-original count. This removes the invertible-edge hypothesis in the [earlier anchored formula](rank-metric-anchored-cycle-agent47.md) and strengthens its construction to an identity product of invertible dilations. The original Grossmann–Woerdeman field-extension candidate is a special case, not a second original.

## Theorem

Let F be any field, t>=1, k>=2, and M_1,...,M_k arbitrary t-by-t matrices. Put H=M_1...M_k. Consider the partial k-by-k block matrix with diagonal blocks I_t and cyclic off-diagonal blocks M_i in positions (i,i+1) modulo k. Then its exact minimum completion rank is

    r_min = t + max( max_i nullity(M_i), ceil(rank(I_t-H)/(k-1)) ).

There is no invertibility assumption on ANY of the M_i. In fact for every integer s>=0 satisfying

    nullity(M_i)<=s (all i),  rank(I_t-H)<=(k-1)s,

there are invertible (t+s)-by-(t+s) matrices L_i with upper-left t-by-t block M_i and L_1...L_k=I_(t+s). All constructions use only ground-field linear algebra and polynomially many field operations.

For arbitrary invertible diagonal blocks A_i and arbitrary off-diagonal B_i, row-normalize to M_i=A_i^(-1)B_i. Any invertible perfect matching among prescribed blocks may instead be used as the diagonal by rotating/reversing the cycle. No hypothesis that an additional edge is invertible is necessary. A pattern with no invertible perfect matching or unequal block sizes remains outside this theorem.

## Lower bound

A completion of rank r=t+s has a factorization into block rows U_i and block columns V_j of inner dimension r, with U_i V_i=I_t and U_i V_(i+1)=M_i (V_(k+1)=V_1). The image of V_(i+1) is t-dimensional, and the kernel of U_i is s-dimensional, so nullity(M_i)<=s. Define D_i=V_(i+1)-V_i M_i, which has image in ker U_i and rank at most s. Iterating,

    V_1=V_1 H + sum_(i=1)^k D_i M_(i+1)...M_k.

Multiplication by U_1 kills the i=1 summand and gives rank(I_t-H)<=(k-1)s. Thus both terms of the asserted lower bound are necessary.

## Lifting lemma: split any specified dilation of a compressed product

Write E=F^t, W=E direct sum F^s, p:W->E for projection and j:E->W for inclusion. Suppose A,B:E->E, C:F^s->E, D:E->F^s satisfy

    N=AB+CD,  R=[A C]:W->E surjective,  J=[B; D]:E->W injective.

If L is ANY invertible endomorphism of W satisfying pLj=N, there are invertible L_A,L_B with pL_A j=A, pL_B j=B and L_A L_B=L.

Indeed map Jx to Ljx on im J. Both J and Lj are injective, and this prescription is compatible with R on the domain and p on the range because RJ=pLj=N. It maps im J intersect ker R isomorphically to im(Lj) intersect ker p, both of dimension nullity(N). Extend its restriction to an isomorphism ker R -> ker p (both dimension s). The two prescriptions agree on their intersection and give an isomorphism on im J+ker R, respecting the projections. The image of this subspace under R is im N. Extend a basis of im N to a basis of E and choose corresponding preimages under R and p. Adjoining these preimages extends the map to an isomorphism L_A:W->W with p L_A=R and L_A J=Lj. Set L_B=L_A^(-1)L. Then L_B j=J. The required blocks and exact product follow. This proof includes s=0.

In particular, given such R,J the compressed product N automatically has nullity<=s: ker N is mapped injectively by J into ker R.

## Merge step preserving the sharp holonomy budget

Suppose m>=2 matrices A,B,M_3,...,M_m satisfy the local bounds nullity<=s and the product bound q=rank(I-ABP)<=(m-1)s, where P=M_3...M_m (I when m=2). Assume 0<s<=t; s=0 is immediate and larger s can be handled by padding a solution at s=t with identity coordinates. We construct C,D as in the splitting lemma and N=AB+CD such that

    nullity(N)<=s,   rank(I-NP)<=(m-2)s.

Let K=ker(I-ABP), dim K=t-q, h_A=nullity(A), h_P=nullity(P). The elementary product-nullity inequality gives h_P<=(m-2)s. Since ABP fixes K, K is contained in im A, P is injective on K, and BP is injective on K. Put

    d=max(0,q-(m-2)s).

We have d<=s and d<=q-h_P: if d=0 the latter follows because K intersect ker P=0; if d>0 it follows from the h_P bound.

Choose a d-dimensional X disjoint from K+ker P and satisfying

    dim(X intersect im A)=max(0,d-h_A).

For completeness, build X one vector at a time. At each step avoid K+ker P+X_current, which is proper until d vectors have been chosen. Also avoid im A+X_current whenever it is proper. A union of two proper vector subspaces never covers a vector space over any field: if neither contains the other, the sum of a vector from each set difference is in neither. This ensures both the disjointness and the maximal possible projection dimension min(d,h_A) modulo im A; once im A+X_current is the whole space, this projection has already reached its maximum. The choice is constructive by scanning basis vectors, or the sum of two such vectors, outside the two subspaces.

Write E_0=I-ABP. It is injective on X, and E_0 x is congruent to x modulo im A. Hence L_0=E_0(X) has dimension d and projection modulo im A of dimension min(d,h_A). Extend L_0 by exactly h_A-min(d,h_A) directions to obtain a subspace supplementing im A. Its dimension is max(d,h_A)<=s. Extend further to an s-dimensional subspace and take an injection C:F^s->E onto it. Thus im A+im C=E, and L_0 is contained in im C.

P is injective on K+X by the choice of X. On S=P(K+X) prescribe

    D(P(k+x))=C^(-1)(E_0 x),  k in K, x in X,

where C^(-1) denotes the inverse on its image. This is well-defined and linear. Its restriction to S intersect ker B is injective: if z=P(k+x) belongs to that intersection and D(z)=0, then E_0 x=0, so x=0; BPk=0 and ABPk=k then give k=0. Extend this restriction to an injective map on all of ker B, possible because dim ker B<=s, and extend the resulting compatible map on S+ker B arbitrarily to E. Consequently [B;D] is injective. The earlier supplement property makes [A C] surjective.

For N=AB+CD the splitting lemma's kernel observation gives nullity(N)<=s. Moreover for k in K and x in X,

    NP(k+x)=ABP(k+x)+E_0 x=k+x.

Therefore dim ker(I-NP)>=dim K+d, or rank(I-NP)<=q-d<=(m-2)s. This proves the merge step without any singularity restrictions on A,B,P.

## Induction and completion

For m=1 the product condition says M_1=I_t; use L_1=I_(t+s). For m>=2 merge the first two factors as above. The shortened list N,M_3,...,M_m satisfies the induction hypotheses, so obtain invertible L_N,L_3,...,L_m of size t+s with their specified upper-left blocks and product identity. The splitting lemma replaces the actual L_N by L_A L_B exactly, not merely by some other matrix with the same upper-left block. This proves the identity-product lifting theorem for all m. The cases s=0 (all matrices invertible, product I) and s>t (pad the s=t construction by identity on extra coordinates) are immediate. The s=t construction satisfies the bounds because t>=rank(I-H) and k>=2.

To turn these lifts into a completion, set S_1=I_(t+s) and S_(i+1)=S_i L_i. Then S_(k+1)=S_1. Define V_i=S_i j and U_i=p S_i^(-1). It follows that

    U_i V_i=I_t,  U_i V_(i+1)=p L_i j=M_i.

Fill all unspecified blocks by U_i V_j. Its rank is at most t+s, and at the smallest admissible s the lower bound shows exact equality. All basis constructions, nullspaces, complements, matrix products and inverses are polynomial-time in k,t+s over F. No extension field, eigenvalue decomposition, random genericity, or field-size assumption occurs.

## Reproduction and scope

[Exact diagnostic](../sims/unanchored_cycle_agent47.py), run locally 2026-12-04, implements the merge and splitting constructions directly with modular Gaussian elimination; checks every lifted matrix invertible, the full identity product, each prescribed block, and exact final rank. Exhaustive: all scalar cycles of lengths 2..5 over F2 (60) and F3 (360), and all 2-by-2 matrix cycles of lengths 2,3 over F2 (256+4096): 4,772 total, including 1,108 cycles with every M_i singular. Random exact: 224 cycles over F2,F3,F5,F7 of sizes 2..8 and lengths 2..6, including 121 all-singular cycles. PASS all 4,996, including 1,229 all-singular. Tests are supplementary, not assumptions of the proof.

The earlier [one-singular-block](one-singular-block-agent47.md) and [anchored-cycle](rank-metric-anchored-cycle-agent47.md) formulas are corollaries; their distinct rank-metric interpolation theorem remains useful. The general cyclic block problem without an invertible matching and unequal sizes is not solved here. Earlier Cohen–Pereira regular/general-block papers (DOI 10.1080/03081087.2017.1330863 and 10.1080/03081087.2019.1588217) give upper bounds in related settings; exact full-text comparison and arbitrary-field priority are unresolved. The 2021 general-block abstract and indexed text confirm a broader singular/nonsquare framework, not whether this formula or stronger identity-dilation construction already appears. The Academia full text was inaccessible on 2026-12-04. Do not claim a new original or increment the verified count without independent reviews and source-priority resolution.
