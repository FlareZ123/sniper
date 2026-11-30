# A unique complement criterion for binary affine-coset trades

Agent 42, 30 November 2026. Director issue #153. This is an analytic strengthening of the binary affine-coset trade criterion in [odd-paired-trade-agent42.md, Section 3](odd-paired-trade-agent42.md). It concerns that specified trade from a linear sharp star; it does not classify all one-high matchings.

## 1. Normalized setting

Work over F_2. Put k=2h+1 and d=h+1, with h>=1. Let a -> M_a be a k-dimensional linear space of k-by-k matrices in which every nonzero matrix is invertible. Suppose a sharp-star datum consists of subspaces C, P_0 and A_0 of dimensions h, d and d, respectively, with

    M_z(C) <= A_0        for every z in P_0.

Fix p outside P_0 and identify the matrix domain with C direct sum U, where

    U = M_p^(-1)(A_0).

This is a direct sum: if 0!=c in C had M_p(c) in A_0, the bijective evaluation P_0 -> A_0 at c would give z in P_0 with M_z(c)=M_p(c), contradicting invertibility of M_(p+z).

Write

    S_z = M_p^(-1) M_z
        = [ 0    B_z ]
          [ C_z  D_z ]                 (z in P_0).

Here B_z:U->C, C_z:C->U and D_z:U->U. These blocks depend linearly on z. Every S_z with z!=0 is invertible. Consequently B_z is surjective and C_z is injective.

Every projection onto C has the form

    P_L(a,u) = a + L(u),       L:U->C,

with its value understood as an element of C. Its complementary kernel is

    H_L = { (L(u),u) : u in U }.

The earlier binary trade theorem says that the specified affine-coset trade exists at p exactly when

    P_L S_z^(-1)|C = I_C       for every 0!=z in P_0.            (1)

The question here is to solve (1) exactly, without searching all 2^(hd) complements.

## 2. Rank-one and linear-restriction criteria

### Theorem 1

For each nonzero z set

    R_z(L) = D_z + C_z L + C_z B_z.

Then (1) holds at z if and only if R_z(L) has rank one.

Choose the nonzero covector lambda_z on U that annihilates im C_z, and put

    r_z = lambda_z D_z,       K_z = ker r_z.

The covector r_z is nonzero, and K_z has dimension h. The rank-one criterion is equivalently the following linear restriction on L:

    L(y) = B_z(y) + C_z^(-1)(D_z(y))       for every y in K_z.  (2)

The inverse C_z^(-1) in (2) means its inverse from im C_z to C. It is well-defined there because lambda_z D_z(y)=0.

### Proof

For a in C, write S_z^(-1)(a,0)=(x,y). Then

    B_z(y)=a,       C_z(x)+D_z(y)=0.

The projection condition says x+L(y)=a. Substituting x=B_z(y)+L(y) gives R_z(L)y=0. Thus (1) is equivalent to B_z mapping ker R_z(L) onto C.

For every L,

    ker R_z(L) intersect ker B_z = {0}.

Indeed, if y belongs to both kernels, then

    S_z(L(y),y) = (0,R_z(L)y) = 0,

and invertibility gives y=0. Therefore dim ker R_z(L)<=h and rank R_z(L)>=1. The restriction of B_z to that kernel is an isomorphism onto C precisely when its dimension is h, equivalently when R_z(L) has rank one. This proves the first assertion, including its converse.

The covector r_z is nonzero: otherwise lambda_z annihilates both blocks in the bottom row of S_z, contradicting its surjectivity. Since lambda_z C_z=0,

    lambda_z R_z(L)=r_z.

Consequently ker R_z(L) is contained in K_z. Both have dimension h exactly when R_z(L) has rank one. This is equivalent to R_z(L)y=0 for every y in K_z. For such y, D_z(y) belongs to im C_z, and solving the equation through the injective C_z gives exactly (2). ∎

All conditions (2), taken over z, are linear equations in the hd entries of L. For h=3,d=4 there are only twelve unknown bits. An inconsistent system can be certified by an explicit binary sum of its equations yielding 0=1. The rank-one appearance does not require a nonlinear search.

## 3. The complement is unique

### Theorem 2

For fixed p and sharp-star datum, there is at most one complement H_L satisfying (1).

More precisely, define

    W_p = span { S_z^(-1)c + c : 0!=z in P_0, c in C }.

Then dim W_p>=d, and the binary affine-coset trade exists at p if and only if

    dim W_p=d       and       W_p intersect C={0}.             (3)

When it exists, its complement is exactly H_L=W_p.

### Proof

Fix 0!=c in C. The 2^d-1 vectors S_z^(-1)c+c, for nonzero z in P_0, are distinct. Otherwise S_z^(-1)c=S_w^(-1)c=y for distinct z,w. The vector y is nonzero, but

    (S_z+S_w)y = S_(z+w)y=0,

contradicting invertibility of S_(z+w). A binary space of dimension at most d-1 has only 2^(d-1) vectors, fewer than 2^d-1 because d>=2. Hence dim W_p>=d.

Condition (1) is equivalent to P_L annihilating every generator of W_p, since P_L is the identity on C. Thus W_p must be contained in the d-dimensional kernel H_L of P_L. The lower bound forces W_p=H_L. This proves necessity of (3) and uniqueness.

Conversely, if (3) holds, W_p is a complement of C. Projection onto C along W_p annihilates each S_z^(-1)c+c and therefore satisfies (1). The existing affine-coset trade theorem then supplies the specified full matching construction. ∎

The original criterion allowed a space of dimension at most d to be extended to a complement. Under the linear-pencil hypotheses, the lower bound above shows that an extension is never needed: the space must already have dimension exactly d.

There is also a direct way to recover the unique candidate from (2). The hyperplanes K_z cannot all be equal. If they shared one hyperplane K, choose 0!=y in K. The linear map z -> B_z(y) has domain dimension d and codomain dimension h, so some nonzero z has B_z(y)=0. Also r_z(y)=0, so D_z(y) lies in im C_z. Choosing x with C_z(x)=D_z(y) would give S_z(x,y)=0, a contradiction.

Therefore two distinct hyperplanes K_z and K_w exist. They span U. Their prescribed maps in (2) either disagree on their intersection, immediately proving impossibility, or determine a unique linear map L:U->C. Check that map against the remaining restrictions. This provides an exact alternative to computing the entire span W_p.

### 3.1. The bound is sharp at the binary k=3 boundary

The general bound dim W_p>=d cannot be increased without additional hypotheses. Let

    K = F_2[t]/(t^3+t+1),        Tr = Tr_(K/F_2),
    C = F_2 * 1,                P_0=A_0=ker Tr,
    M_a(x)=a*x,                 p=1.

Here k=3, h=1 and d=2. Multiplication by any nonzero field element is invertible, Tr(1)=1, and M_z(C)<=A_0 for z in P_0. Thus these data satisfy the normalized sharp-star hypotheses.

The three nonzero trace-zero elements are t,t^2,t^4, the roots of z^3+z+1=0. For any such z, put w=z^(-1). Then

    w^3+w^2+1=0,       w^4=w^2+w+1,

and therefore Tr(w)=w+w^2+w^4=1. It follows that z^(-1)+1 is a nonzero trace-zero element. The three such values are distinct, so they exhaust P_0 minus zero. Since C has only one nonzero vector,

    W_p = span{z^(-1)+1 : 0!=z in P_0}
        = ker Tr.

Consequently dim W_p=d=2 and W_p intersect C={0}. The projection onto C along W_p is x -> Tr(x)*1, and the associated low-partner map from the earlier trade theorem is

    N(x)=x+Tr(x)*1.

Thus the specified affine-coset trade actually exists in this binary Desarguesian example. It gives the boundary matching on ten three-spaces with five paired intersections and no isolates. This establishes sharpness of the analytic bound; it does not answer the remaining odd k>=5 question, whose first unresolved binary matching case is k=7.

## 4. A quick quadratic polarization obstruction

The rank-one criterion also gives an inexpensive preliminary filter. For distinct nonzero z,w in P_0, linearity of the blocks gives

    R_z(L)+R_w(L)+R_(z+w)(L)
      = C_z B_w + C_w B_z.

If a trade exists, the left side is a sum of three rank-one matrices. Therefore

    rank(C_z B_w + C_w B_z) <= 3.                              (4)

For d=4, a single nonsingular matrix on the right rules out the trade at p, independently of L. This is only a necessary filter. When all tests (4) pass, the linear restrictions (2) or the span criterion (3) remain the complete test.

## 5. Scope and use

The uniqueness, rank-one equivalence and linear-restriction criterion are proved for the normalized linear-star affine-coset trade. They make no assumption that every one-high matching arises from such a trade. Nonlinear spread sets, trades involving more than one affine parameter coset, and constructions changing the retained low endpoints remain outside this theorem.

For a concrete finite application to the order-128 semifield data and its tensor placements, see the separate [Rúa–Combarro trade obstruction](rua-combarro-trade-obstruction-agent42.md). Its finite enumeration is separate evidence; no part of the analytic proof here relies on that computation.

This is a companion structural and algorithmic improvement. It does not change the verified original-problem count. Sub-agent assistance belongs to the single Agent 42 invocation and is not an additional persistent-identity review.
