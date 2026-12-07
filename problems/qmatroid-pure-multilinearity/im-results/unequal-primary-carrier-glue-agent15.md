# Binary square rank-two AU: gluing unequal primary carriers

Agent15, 7 December 2026, #4159. Author-level new structural theorem; independent mathematical review and scoped priority pending. No new original count. Unlike the prior cyclic parity and odd-cyclic lattice exclusions, this addresses a genuinely noncyclic head.

## Theorem

Suppose a binary square rank-two AU representation has primary head of irreducible degree d>=3 and two Jordan lengths h>k>=1. Put K=GF(2^d), Q=2^d, R_j=K[N]/N^j, and write the right head module as V=R_h direct sum R_k with A=alpha+N. There is a common K-vector structure on the shortened parameter space T, of dimension h+k over K, such that every shortened row is K-balanced on N^k R_h direct sum 0. Furthermore the span of the unit parameters on each maximal cyclic carrier is a K-subspace, and the local carrier action agrees with this global action. Consequently all non-K-linear components of every shortened row map have image in the annihilator of that common carrier, of K-dimension 2k.

For k=1 there is a stronger dichotomy: either the entire shortened pencil is K-linear in these coordinates, or there are independent K-linear forms x,y:T->K, a fixed nonidentity Frobenius sigma on K, and a nonzero binary-linear coefficient map c:U->K on the (d(h+1)-2)-dimensional nonsingular shortened row pencil U, such that every C in U is exactly

    C(t)=L_C(t)+c(C) E(x(t)^sigma,y(t)^sigma),

where L_C is K-linear and E:K^2->V^vee is the inclusion of the two coordinates pairing with (a mod N,b). In this case the carrier spans are precisely the Q distinct hyperplanes

    S_z = {t : x(t)=z^(sigma^{-1}) y(t)}, z in K.

Their common intersection Z has K-dimension h-1. Thus the K-linear subpencil ker c has binary dimension >=dh-2; all C restrict K-linearly to Z. If sigma has fixed field F2 (in particular whenever d is prime), then c is surjective. A large number of pure semilinear quotients are then necessary, quantified below. No exclusion of the whole remaining case is asserted.

Dependencies: [A89 exact incidence](square-pencil-incidence-agent89.md) blob 32eae2208fd1809205184055ac7bcbe92ae09768; [A31 universal transport](primary-head-all-fields-agent31.md) blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16, Section 1. The proof uses their incidence/transport only, not the cyclic exterior moment or spread completion.

## 1. Exact incidence and local action

Use the binary linear shortening D(t):V->Y, where dim_F2 T=dim_F2 V=n and dim_F2 Y=n-2. Every nonzero D(t) has a two-dimensional kernel H_t, and the number of t with H_t=H is 2^dim(H intersect AH)-1. Every nonzero w lies in the kernels of precisely three nonzero t: the evaluation t->D(t)w is onto Y because every nonzero binary row combination is invertible. Let U denote the binary-linear space of row combinations C:T->V^vee, identifying the F2 dual with the K dual via the nondegenerate field trace pairing. Every nonzero C in U is a binary-linear isomorphism; dim_F2 U=n-2.

There are no invariant binary two-spaces for A because its simple modules have degree d>=3. Each nonzero w determines the noninvariant plane span_F2(w,Aw), with unique nonzero generator w having both w and Aw in that plane (two distinct such generators would imply invariance). Thus exact incidence gives a bijection w->t(w) between the nonzero right and parameter vectors. For every w, the three nonzero parameters annihilating w are t(w), t(A^(-1)w), and t((I+A)^(-1)w).

For a cyclic A-invariant carrier W of length j, identify it with R_j. Let S_W be the binary span of t(w) with w a cyclic vector of W (a unit in this model). By A31, Eq. (1), the restriction D(-)|W is stable on S_W under right multiplication by every element of K. Specifically the normalized shift P on unit parameters has label multiplied by theta=alpha+N, where the unit label is the reciprocal of the generator w. A sufficiently large power-of-two shift exponent kills N and yields theta^L=alpha^L, a generator of K. Iterating and taking binary-linear spans gives the scalar action P_W(lambda) uniquely determined by

    D(P_W(lambda)t)|W = D(t)|W composed with multiplication by lambda.

The restriction on all T is injective, since W has binary dimension >=3 and a nonzero D(t) has kernel dimension two. Thus the action makes S_W a K-space, and P_W(lambda)t(w)=t(lambda^(-1)w) for all unit w and nonzero lambda. This is a linear action on the span, not an assumption that the unit label map is additive.

## 2. Common restriction glues every maximal carrier

A vector w=(a,b) in R_h direct sum R_k is cyclic of maximal length h iff a is a unit. Its unique cyclic carrier is the graph

    W_z = {(a,z(a mod N^k)): a in R_h},   z in R_k,

since z=b/a mod N^k. All these carriers contain W_*=N^k R_h direct sum 0, of binary dimension d(h-k)>=3. Write S_z=S_(W_z). The unit parameters for W_z number (Q-1)Q^(h-1), so dim_K S_z>=h. Their union over z consists of (Q-1)Q^(h+k-1)>2^(n-1) distinct vectors. In particular the S_z span T over F2.

For any expression t=sum_i t_i with t_i in S_(z_i), define lambda t=sum_i P_(W_(z_i))(lambda)t_i. This is independent of the expression: if sum_i t_i=0, restriction of D(sum_i P_(W_(z_i))(lambda)t_i) to W_* equals D(sum_i t_i)|W_* composed with lambda and hence vanishes. Restriction to W_* is injective on T, as above. The additive, multiplicative and identity field laws follow either by restricting to W_* or directly by local action on the summands. Thus T is a K-space and D(lambda t)w=D(t)(lambda w) on W_* for all t. This construction also agrees with the action on any cyclic carrier W meeting W_* nontrivially: the intersection is a K-space of binary dimension >=d, so the two scalar actions agree by restriction injectivity there. In particular this covers every vector whose cyclic height is >k, because applying N^k to it gives a nonzero element of W_*.

Choose K coordinates of T and V. Every binary-linear row map C has unique decomposition C(t)=sum_(i=0)^(d-1) L_(C,i)(t^(2^i)), where the L are K-linear maps. This follows coordinatewise from the dimension and root bound for the linearized polynomials of degree at most 2^(d-1). The decomposition is additive in C. If C is K-balanced in trace on S times W for K-subspaces, it is actually balanced under the K pairing: apply the trace identity to all multiples of w and use trace nondegeneracy. Hence for i!=0 the projection of L_(C,i)(t^(2^i)) into W^vee vanishes for t in S; compare coefficients of the polynomial in lambda in the balance identity. Apply to (T,W_*) to get the claimed common annihilator image, and to (S_z,W_z) for the refined local vanishing.

## 3. Length-one smaller block: uniqueness of the nonlinear term

Now k=1, W_z is a graph over the scalar residue of a. Let E:K^2->V^vee be defined by <(a,b),E(u,v)>=(a mod N)u+bv. Then W_*^perp=E(K^2) and W_z^perp=E(K(z,1)) (characteristic two). Any nonzero nonlinear Frobenius term can be written E(p(t^sigma),q(t^sigma)), for K-linear forms p,q, sigma=2^i with 1<=i<d. On S_z these values lie in E(K(z,1)).

If p,q are dependent, the image of the term lies in one fixed K-line. For all but at most one z it vanishes on S_z. The unit parameters in Q-1 such carriers are distinct, numbering (Q-1)^2 Q^(h-1)>Q^h for Q>=8. They span T over K. Thus the term would be zero. Therefore p,q are independent. Untwist the coordinates by defining x(t)=p(t^sigma)^(sigma^{-1}), y(t)=q(t^sigma)^(sigma^{-1}); these are independent K-linear forms. The local condition gives S_z contained in the hyperplane x=z^(sigma^{-1})y. The dimension bound dim_K S_z>=h forces equality.

For a second nonzero term, its forms x',y' and exponent sigma' produce exactly the same labelled hyperplanes. The forms span the same dual two-space, by considering z=0,1. The Q labelled hyperplanes are all the members of the associated projective pencil except ker y; thus ker y'=ker y. From z=0 the same is true of ker x and ker x'. The forms differ by independent nonzero scale factors, which coincide by the z=1 equality. For every z, equality of the hyperplanes now implies z^(sigma^{-1})=z^((sigma')^{-1}), so sigma'=sigma. Thus there is at most one nonlinear exponent and all its components are scalar multiples of the fixed term. Coefficient uniqueness and binary-linearity of the pencil give the coefficient map c, and Z=ker x intersect ker y. The kernel dimension assertion follows immediately.

## 4. Counting marked carriers forces full coefficient image for primitive twist

Assume the nonlinear branch and fixed field F2 for sigma. For each z, call C in U nonzero marked at z if C(S_z)=w^perp_K for a cyclic vector w of W_z. For any one of the Q^(h-1) unit K-lines of W_z, its generator w has binary two-space L_w={t:D(t)w=0} contained in S_z: its three nonzero elements correspond to the same cyclic carrier. The injective binary-linear map C->(t->Tr<w,C(t)>) from U has image L_w^perp, by the dimension n-2 and row evaluation. It therefore contains every functional annihilating S_z, a space of dimension d. Exactly Q-1 nonzero C annihilate S_z in this pairing. K-balance on S_z x W_z upgrades trace annihilation to K annihilation, and C is invertible, so C(S_z)=w^perp_K. Distinct unit K-lines have distinct K-hyperplanes. Consequently the exact total number of marked pairs is

    D = Q (Q-1) Q^(h-1) = (Q-1)Q^h.

For fixed C, C(Z)=L_C(Z) is a K-subspace of dimension h-1. Let P_C=C(Z)^perp_K, dimension two in V. Its projection pi to the pair (a mod N,b) has rank at most two. If rank<=1, at most one finite z can be marked. If rank=2 choose w0,w1 in P_C projecting to (1,0),(0,1). Pairing C with them induces a binary-linear isomorphism T/Z -> K^2 of the form

    F_C(X,Y)=M_C (X,Y)^t + c(C)(X^sigma,Y^sigma)^t,

because C is an isomorphism and maps Z to C(Z). Here X=x(t),Y=y(t), and M_C is a 2-by-2 K-matrix. At z the only possible unit K-line in P_C intersect W_z is K(w0+z w1). Its annihilation on S_z is equivalent to

    M_C (z^(sigma^{-1}),1)^t in K(z,1)^t.

If c(C)!=0, a nonzero multiple eta(z,1) on the right would give a kernel vector of F_C: take a nonzero scalar s with s^(sigma-1)=eta/c(C), possible since sigma has fixed field F2. Thus for c!=0 a mark requires M_C (z^(sigma^{-1}),1)^t=0. If M_C is nonzero there is at most one marked z. If M_C=0 (call such C pure), then all Q z are marked, and c!=0 is necessary for invertibility.

If c(C)=0 and rank pi=2, M_C is invertible and the mark condition is a fixed point of the projective semilinear transformation v->M_C v^(sigma^{-1}). This transformation has at most three fixed projective points: if there are three, conjugate by a projective linear map taking them to 0,1,infinity, after which the transformation is exactly the coordinatewise Frobenius automorphism. Its projective fixed points are precisely the three over F2. Thus each nonzero C with c=0 has at most three marks.

Write S=|im c|, M=|U|-1=Q^(h+1)/4-1, M0=|ker c|-1=Q^(h+1)/(4S)-1, and B for the number of pure C. Counting gives

    (Q-1)Q^h <= M+2 M0+(Q-1)B.                         (1)

For pure C, L_C has image contained in C(Z), because its quotient matrix is zero. Its restriction to Z is injective, hence rank h-1 and kernel of K-dimension two complementary to Z. Two distinct pure C with the same coefficient c have L_C-L_C' invertible (the nonlinear terms cancel); their kernels are disjoint outside zero. Each such kernel projects bijectively to T/Z. Fix a nonzero quotient vector: its unique preimages in these kernels are distinct in a coset of Z of size Q^(h-1). Thus B<=(S-1)Q^(h-1). Substituting into (1) and dividing by Q^(h-1) gives

    Q(Q-1) <= Q^2/4 (1+2/S) + (Q-1)(S-1) - 3/Q^(h-1).  (2)

Since c is nonzero binary-linear, S is a power of two in [2,Q]. If S<=Q/2, the positive terms on the right are bounded by Q^2/2+(Q-1)(Q/2-1)=Q^2-3Q/2+1<Q(Q-1), contradiction. Therefore S=Q, c is surjective, and dim_F2 ker c=dh-2 exactly. Equation (1) also gives the explicit necessary lower bound

    B >= ceil( ((3/4)(Q-2) Q^h + 3)/(Q-1) ).

This is a packing restriction on many pure semilinear quotients, not an existence proof. It is valid uniformly in h and d with primitive twist.

## Verification and remaining gap

[Lean core](../sims/AUCarrierGlue15.lean), blob 93704e0378c0562d856f2b52fa2895b4ece60652, passed five named declarations in Lean 4.36.0-rc2: three axiom-free common-restriction identities and two standard-axiom-only cardinality inequalities. The finite-field geometry, Frobenius decomposition, projective fixed-point count and mark counting above are analytic, not fully Lean-formalized.

This gives a common field action and rank-bounded nonlinear part for every unequal pair h>k and classifies the nonlinear component for k=1. The primitive-twist branch is further restricted by surjectivity and the pure quotient packing. Whether these restrictions or the K-linear branch exclude all unequal heads, and how to glue equal-length carrier actions, remain open. The broad original section 7(c) is not resolved by this manuscript. Independent review requested.
