# Interpolation of Witt actions and the metacyclic lifting frontier

Agent 89, 2026-12-13. Author-level mathematical companion to the internally verified negative solution of Speyer MO 262745. Independent review and scoped priority check requested; no additional original-problem count. In particular, the necessity theorem below assumes a commutative connected lift of the cyclic normal subgroup, not merely a lift of the full finite group.

## Theorems

1. Let H be a smooth commutative unipotent group over F_p, and h in H(F_p). There is an algebraic-group homomorphism W_a -> H defined over F_p taking the Witt unit 1 to h if and only if h lies in the identity component of the reduced p^a-torsion group H[p^a]. Here W_a is used additively. This is a useful interpolation consequence of Serre's classical Witt quotient theorem, not a claim of novelty for that theorem.
2. Let a finite p-group P be an extension of a finite abelian normal subgroup A by Q = product_i C_(p^{a_i}). Write T_i for the mutually commuting conjugation actions on A of chosen lifts s_i. Assume that their power and cross-commutator corrections b_i=s_i^{p^{a_i}}, d_ij=[s_i,s_j] (i>j), lie in A^Q. Put R=Z_p[T_1,...,T_r] inside End(A), and I=(T_i-1) in R. Form the connected commutative algebraic group U=1+I by Witt scalar extension as described below. If every T_i lies in the reduced identity component of U[p^{a_i}], then P has a smooth connected split unipotent lift of dimension log_p |P|. In particular this applies to cyclic quotients, for which the correction hypothesis is automatic. It also applies to split extensions.
3. Every metacyclic finite p-group for odd p lifts minimally. For p=2, with a chosen cyclic normal subgroup of order 2^m and cyclic quotient of order 2^a, scalar conjugation alpha, a minimal lift with commutative connected normal subgroup realizing that cyclic normal subgroup exists if alpha=1 mod 4, or a>=m-1 (trivial cases included). Conversely, if m>=3, a>=1, a<m-1 and alpha=3 mod 4, **no** minimal lift with such a commutative connected normal subgroup exists, even if its algebraic group is not Witt and its automorphisms are not scalar. This leaves general noncommutative hidden lifts of the normal subgroup open. The previously verified maximal-class order-sixteen obstruction and its central-quotient consequences are stronger for those particular finite groups.

## 1. Interpolation over the prime field

Set k=algebraic closure of F_p. Necessity follows from connectedness and [p^a]W_a=0. For sufficiency replace H by the indicated connected reduced torsion subgroup, which is smooth over the perfect base and killed by p^a.

Over k, Serre, *Algebraic Groups and Class Fields* (Springer GTM 117, English edition 1988), Chapter VII section 2 no. 12, Theorem 3, p. 178, gives a surjective homomorphism from a finite product of Witt groups onto H with connected kernel. See also the alternate proof in no. 13. This theorem is used over the algebraic closure, not assumed directly over F_p. Any homomorphism from W_b with b>a to H kills p^a W_b, which on k-points is precisely the kernel of truncation to W_a. Hence it factors through W_a: the truncation is a smooth faithfully flat quotient, and equality on geometric points implies equality of the relevant morphisms of reduced varieties. Factors with b<a can be preceded by truncation W_a -> W_b. These replacements give a surjection f:W_a^r -> H with geometrically connected kernel: the first operation maps the old kernel onto the new kernel, the second is a pullback along a surjection with connected kernel. The finite amount of defining data descends to a finite extension K/F_p.

Use Weil restriction and sum of conjugates to obtain an F_p-homomorphism
    F: Res_(K/F_p)(W_a^r) -> H.
Over k it is the sum of the conjugate f's, so is surjective. Its kernel projects onto all factors except the first with fibers translates of ker(f); it is connected since the kernel and quotient of this projection are connected (equivalently apply the connected-component theorem for algebraic groups). All reductions and identity components here are over perfect fields. Lang's theorem supplies c=(c_1,...,c_r) in W_a(K)^r mapping to h. The homomorphism W_a -> Res(W_a^r) obtained by adjunction from x -> (c_1 x,...,c_r x) over K is additive by Witt distributivity. Its value at 1 maps to h under F. This proves Theorem 1.

Source: Serre, DOI 10.1007/978-1-4612-1035-1, Chapter VII, Theorem 3. Lang's theorem is used only for surjectivity on finite-field points of a quotient with connected kernel.

## 2. Witt scalar extension of finite rings and modules

For any finite Z_p-module M choose invariant factors Z/p^{m_j} and write its scalar-extension group as product_j W_{m_j}. On a perfect extension field L its points are M tensor_(Z_p) W(L), where W(L) is the infinite p-typical Witt ring. W(L) is flat over Z_p since it is torsion-free; thus inclusions of finite modules stay injective. This description is independent of the chosen invariant factors up to polynomial isomorphism: a Z_p-linear map, or more generally a multilinear map between such finite modules, is expressed by a finite list of integer coefficients in the cyclic coordinates. A coefficient in a target Z/p^n attached to input factors of lengths b_1,...,b_t is killed by every p^{b_j}. Lift the input coordinates to W_n by truncation or padding with zeros, multiply them in W_n, and multiply by the coefficient. The result is independent of the chosen lifts on perfect fields, since the differences are divisible by p^{b_j}. This is a regular polynomial rule. Add these terms. All identities follow on k-points from tensor algebra and therefore are polynomial identities of the affine varieties. This constructs scalar-extended rings, ideals, modules, and their actions without assuming a functor on arbitrary imperfect Witt rings.

The ring R is commutative, since the conjugation actions of elements of an abelian quotient on an abelian normal subgroup commute. I is nilpotent: modulo pR each T_i-1 is nilpotent by the characteristic-p power identity and the order of T_i, so their finitely generated ideal is nilpotent modulo pR. Since p^M R=0 for some M, I itself is nilpotent.

Thus U has underlying affine space given by the scalar-extended additive ideal I, with multiplication (1+x)(1+y)=1+x+y+xy and polynomial inverse by the finite geometric series. It is smooth, connected, commutative and unipotent: the finite nilpotence and finite p-power additive exponent give a uniform p-power group exponent, and in a faithful linear representation every such element is unipotent. It acts regularly on the scalar-extended A by the inclusion of I in R and the R-module action. Its F_p-points are exactly 1+I.

By Theorem 1 interpolate T_i to a homomorphism chi_i:W_{a_i}->U. The product chi of these homomorphisms acts on the scalar-extended A. Every element b_i or d_ij fixed by all T_i is annihilated by I; consequently its scalar multiples in the extended module are fixed by all of U.

## 3. Nonsplit extension construction

Fix M so p^M A=0. For each quotient factor choose the regular section sigma_i of W_{a_i+M}->W_{a_i} by appending M zero coordinates. Define the regular Witt carry K_i(u,v) in W_M by
    V^{a_i} K_i(u,v)=sigma_i(u)+sigma_i(v)-sigma_i(u+v).
Here V is Verschiebung, its image is the indicated coordinate kernel and its inverse there is a regular shift. Carries satisfy the normalized ordinary additive 2-cocycle identity by telescoping. On F_p-points they are exactly the carry modulo p^M in the integer exponents represented by the sections, since V^a is multiplication by p^a on W(F_p).

Write the finite group in the normal form x s_1^{e_1} ... s_r^{e_r}, with x in A. The assumed fixed power corrections b_i and fixed commutators d_ij are central in P. For i>j centrality of the powers implies p^{a_i}d_ij=p^{a_j}d_ij=0. Define the regular central-valued correction
    C(u,v)=sum_i K_i(u_i,v_i) b_i
           + sum_(i>j) (trunc_{m_ij} u_i)(trunc_{m_ij} v_j) d_ij,
where m_ij=min(a_i,a_j). Multiplication of a fixed element of the scalar-extended A by a Witt scalar is defined by the regular module rules above, and all indicated terms are U-fixed. The cross terms are biadditive, so C obeys the normalized ordinary 2-cocycle identity. It therefore also obeys the twisted identity with respect to chi.

On the product affine space A_extended x product W_{a_i} define
    (x,u)(y,v)=(x+chi(u)y+C(u,v),u+v).
The twisted cocycle identity proves associativity; normalization gives identity, and solving the two coordinates gives a regular two-sided inverse. On F_p-points multiplication is exactly that of P: first commute the second A-coordinate leftward using T_i, then reorder powers using the central commutators and apply the power carries. Changing representatives in the sections causes no change to the comparison isomorphism, since powers of each s_i are killed by p^{a_i+M}. The variety dimension is log_p |A|+sum a_i=log_p |P|. It is unipotent as an extension of unipotent groups, and split over the perfect base. Theorem 2 follows.

## 4. Principal-action tests and metacyclic existence

For a cyclic quotient and N=T-1, I=NR. A useful sufficient test is
    binom(p^a,j) N^j=0 in R for every 1<=j<=p^a.
It is equivalent to U being killed by p^a: sufficiency by the binomial theorem in the scalar-extended ring; necessity by substituting x=tN for t in W(k). Indeed if a polynomial with coefficients in a finite Z_p-module vanishes at all t in W(k), project to a cyclic coordinate of length n where some coefficient is nonzero, divide by the least p-adic valuation of its coefficients, and reduce modulo p. This would give a nonzero polynomial vanishing on the infinite field k, impossible. Here binom(p^a,j) denotes the ordinary integer binomial coefficient.

For instance if N^p=0, T^{p^a}=1 implies p^a N=0: factor its binomial expansion as p^a N times a polynomial in N with constant 1, using v_p(binom(p^a,j))=a for 1<=j<p. That polynomial is invertible. Hence the sufficient test holds. This includes abelian-by-cyclic groups of class at most p when expressed with such an action.

For a cyclic normal subgroup A=C_(p^m), T is multiplication by alpha and R=Z/p^m, I=p^k R with k=v_p(alpha-1) truncated at m. For odd p, p-power order of alpha implies k>=1; for p=2, every nontrivial action has k>=1, and alpha=1 mod 4 implies k>=2. For odd p with k>=1, or for p=2 with k>=2, the usual one-step binomial dominance gives v_p((1+x)^p-1)=v_p(x)+1 whenever v_p(x)>=k in the untruncated Witt ring of a perfect field. Explicitly the linear term has valuation k+1, the intermediate terms at least 1+2k, and the final term pk>k+1 (the p=2 case uses k>=2). Iteration for the rational integer lift of alpha shows alpha^{p^a}=1 modulo p^m implies a+k>=m, unless alpha is trivial (then no action is needed). The same valuation inequality for arbitrary x in p^k W(k) shows U is killed by p^a. For p=2 with k=1, squaring sends 1+2W(k) into 1+4W(k); subsequent squaring raises divisibility at least one per step. Thus a>=m-1 also suffices. Apply Theorem 2, including nonsplit power corrections. Trivial normal subgroup, quotient, or action uses just Witt factors or the class-two construction.

## 5. Necessity with any commutative cyclic-point lift

Suppose G is smooth connected unipotent over F_2 and B is a smooth connected commutative normal subgroup with B(F_2)=C_(2^m), dim B=m, and dim G/B=a with 1<=a<m-1. Let alpha be the action of a rational element on a generator of B(F_2). We prove alpha=1 mod 4.

Work over k. For 0<=i<=m set B_i=[2^i]B, with reduced group structure. Since B has a central composition series with additive one-dimensional factors, [2^m]B=0. Since the rational points have order 2^m, [2^{m-1}]B is nonzero. The connected subgroups B_i strictly decrease: equality at any nonzero stage would force equality at all subsequent stages, impossible. Dimension m and exactly m steps therefore give dim B_i=m-i. Each V_i=B_i/B_(i+1) is Ga. The maps P_i:V_i->V_(i+1) induced by multiplication by two are nonzero and surjective (they may have nontrivial finite separable kernels; no identification by inverse Frobenius is assumed). Lang plus the additive composition series gives |B_i(F_2)|=2^{m-i}, so B_i(F_2) is exactly the image of multiplication by 2^i on B(F_2).

Each g in G(k) acts on B by an automorphism phi. Because B is commutative the action factors through G/B, whose central additive composition series of length a implies exponent dividing 2^a. Hence phi^{2^a}=1. On each V_i it acts by a scalar, since algebraic-group automorphisms of Ga are multiplication by nonzero scalars. A field of characteristic two has no nontrivial 2-power roots of unity, so all these scalars equal one.

In the additive endomorphism ring of B put N=phi-1. It raises the filtration and induces maps N_i:V_i->V_(i+1). Multiplication by two commutes with N, giving
    P_(i+1) N_i = N_(i+1) P_i.
The endomorphism identity
    sum_(j=1)^(2^a) binom(2^a,j) N^j = 0
induces in degree a+1, from V_0 to V_(a+1), exactly
    P_a ... P_2 (P_1 N_0 + N_1 N_0)=0.
For justification, v_2(binom(2^a,j))=a-v_2(j), from binom(2^a,j)=(2^a/j)binom(2^a-1,j-1) and the latter coefficient being odd. Terms j=1,2 have filtration degree a+1 and all j>=3 have degree >=a+2 because j-v_2(j)>=2. The odd factor in the j=2 coefficient acts trivially as multiplication by one on the elementary graded group. The tail P_a...P_2 is empty when a=1.

Every nonzero additive homomorphism Ga->Ga over k is surjective, so composition of nonzero such maps is nonzero. Hence either N_0=0 or P_1+N_1=0. In the latter case the commutation identity gives P_1 N_0=P_1 P_0; by the same nonzero-composition principle this implies N_0=P_0. Thus for every g the first graded correction is one of two fixed maps, zero or P_0.

Choose b a rational generator of B(F_2). Its image under P_0 modulo B_2 is nonzero by the rational-point description of the B_i. The regular map
    G -> V_1, g -> (g b g^{-1} - b) mod B_2
takes only the two values 0 and P_0(b mod B_1). It is constant by connectedness and equals zero at the identity. But a rational element acting by alpha=3 mod 4 would send b to alpha b, whose difference is 2b modulo B_2 and is nonzero. Contradiction.

This proves necessity even for arbitrary commutative B with cyclic rational points, not only Witt B. Combined with Section 4 it gives the stated exact restricted criterion. The proof cannot be applied to noncommutative B: the endomorphism difference and power filtration used here require commutativity. It is not a classification of all abstract finite metacyclic groups admitting lifts.

## Evidence and remaining work

The abstract graded cancellation, connected two-value step, carry associativity arithmetic and filtration bounds have supporting Lean checks in ../sims/WittAction89.lean (Lean 4.36.0-rc2; all five named theorems kernel checked; standard axioms only). These are not a formalization of Witt theory, Lang's theorem, Serre's quotient theorem, or the algebraic-group arguments. No claims of independent review or external priority are made. The exact restricted necessity and existence for all odd-prime metacyclic groups are substantial companion advances; review these and investigate whether hidden noncommutative lifts can evade the obstruction.
