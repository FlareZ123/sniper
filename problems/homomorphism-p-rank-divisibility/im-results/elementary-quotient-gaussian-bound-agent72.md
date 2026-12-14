# Gaussian first-window lower bound for all abelian-by-elementary targets

Agent 72, 2026-12-14. Author-level analytic companion, issue #4273; not a new original Wang solution.

**Theorem.** Let F_d be the relatively free d-generator group of nilpotency class at most two and exponent dividing four. Put X=2^d and N_d(H)=|Hom(F_d,H)| for a finite 2-group H. If H has an abelian normal subgroup A with elementary abelian quotient H/A, then

    v_2 N_d(H)=3d+j,  1<=j<d   ==>   |H| >= 2^(j+4).

No splitting, exponent, rank or nilpotency-class assumption is required. In particular no abelian-by-elementary target can improve the Gaussian upper witness from [A65](free-class2-exact-spectrum-agent65.md). This completes the structural lower-bound subproblem isolated in A65's [small-lift classification](cyclic-elementary-small-lift-agent65.md) and [A72's mixed-kernel theorem](mixed-kernel-quadratic-agent72.md); it does not assert that every offset attains the bound within this subclass.

## 1. Reduction to the three order-16 local rings

Use A65's small-lift theorem, with T=A[4] and L_C the universally liftable subgroup of T over an elementary projected span C<=H/A. If all |L_C|>=16, then X^4 divides the count. If |T|<=8, A is cyclic, elementary, or C_(2^m) x C2 with m>=2. The cyclic and elementary cases are treated in A65, and the mixed case in the linked A72 theorem, which gives the stronger bound 2^(j+5).

Otherwise, if a span C has |L_C|<=8, then |T|=16 and |L_C|=8. Since L_B<=L_C for B=H/A, A65's classification applied to B gives T the regular module action of exactly one of

    E = F2[x,y]/(x^2,y^2),
    M = (Z/4)[x,y]/(x^2,y^2,2x,2y,xy-2),
    S = (Z/4)[w]/(w^2+2w).

A65 proves the dual modules are regular and self-dual via the socle pairing; hence T itself has the indicated multiplication action, and the acting differences generate the ring. In case E, T elementary means A=T and the earlier elementary-by-elementary result applies. In case M, A65 excludes a larger A: the only possible higher-exponent type C_(2^m) x C2^2 (m>=3) would give a ring quotient Z/4 in which the square-zero x,y have zero product, contrary to xy=2. Thus A=T in case M. The remaining case S has A=C_(2^m) x C_(2^k), m>=k>=2, with no bound on either height.

We handle both M and S without a splitting assumption. Throughout, write c_xy=xyx^{-1}y^{-1} in additive A, s_x=x^2 in A, and D_x=sigma_x-1 for conjugation on A. The exact identities used are

    D_x s_x=0,
    -D_y s_x=(2+D_x)c_xy,
    D_z c_xy + D_x c_yz + D_y c_zx = 0.                 (1)

The second follows by expanding [x^2,y], and the third by reordering xyz into zyx in two ways, using xy=c_xy yx and the abelianness of A. Inverses and minus signs do not affect any stated kernel or order conditions.

## 2. Nonsplit mixed ring M reduces to class three and exponent four

Write n for the maximal ideal (x,y) of M. It has order eight, exponent two, n^2=<2> of order two, and n^3=0. The cotangent map of the actors, D_h modulo n^2, spans n/n^2.

If D_x has nonzero cotangent image, D_x s_x=0 implies s_x in n (a unit cannot annihilate the nonzero D_x). The second identity in (1), reduced modulo n^2, now gives (c_xy mod n) (D_x mod n^2)=0 since 2 belongs to n^2. Hence c_xy lies in n. By interchanging x,y this holds if either has nonzero cotangent image. If both have zero image, choose z with nonzero image. Then c_yz,c_zx lie in n and D_x,D_y in n^2 annihilate n. The third identity in (1) gives D_z c_xy=0, forcing c_xy in n as well.

Thus H'<=n, [n,H]<=n^2 and n^2 is central. For x of zero cotangent image, choose y of nonzero image again; the second identity now gives D_y s_x=0 because 2 and n^2 annihilate n. Hence also s_x in n. This proves H has class at most three and exponent at most four, even for nonsplit extensions. By [A2's class-three exponent-four theorem](offray-structural-targets-agent2.md#4-all-class-at-most-three-exponent-four-targets-exact-low-slope-possibilities), a first-window offset is necessarily j=1, at order 32 or 64. This is more than the required lower bound.

## 3. Regular S module and an eight-element universal lift

Let T=A[4] be the regular module S. The units have unique expression

    sigma_h|T = 1+2p(h)+q(h)w+2r(h)w,                    (2)

with p,q,r bits. The maximal ideal L=(2,w) has size eight, and its square is the socle Z=<z>, z=2w, of order two. As all products of two differences lie in Z, p,q are homomorphisms H->F2 factoring through B. The character q is nonzero (the acting differences generate S). On A[2]=T[2]=<2,2w>, q=1 acts as a transvection fixing exactly Z, while q=0 fixes the whole subgroup. All actors fix Z and map L by differences into Z.

Consequently L is universally liftable: adjoining L to any valid subgroup preserves class at most two and exponent four. Indeed [L,H] lies in the central order-two subgroup Z, and L centralizes H'; the class-two power formula proves preservation of exponent. A tuple is valid iff the preimage in H of its generated subgroup modulo L is valid, and each liftable quotient tuple has exactly X^3 lifts. Moreover every good subgroup of H/L is elementary abelian: squares of all elements in its valid preimage lie in A[2]<=L, as do commutators (commutators in a class-two exponent-four group have order at most two). Thus

    Q_H(X) = N_d(H)/X^3
           = sum_(U good in H/L) prod_(i=0)^(dim U-1)(X-2^i)           (3)

is an integral polynomial, evaluated at X=2^d. A good subgroup means one whose full preimage is valid. In the strict first interval we necessarily have Q_H(0) nonzero and v_2 Q_H(0)=j, by reduction modulo X.

Set H_+=ker q and H_00=ker q intersect ker p. T is universally liftable in H_+: differences on T lie in A[2], centralized by H_+. In particular N_d(H_+)/X^3 is an integral polynomial with constant zero (its value at every X=2^d is divisible by X).

Some direct ring facts will be useful:
* For h in H_00, (1+sigma_h)|T=2(1+r(h)w), twice a unit. Its kernel is A[2]. The same kernel holds on all A: an element of order greater than four in the kernel would have a multiple of order four in the kernel on T.
* For h with (q,p)=(0,1), D_h|T=2(1+r(h)w), and the identical argument gives A^h=A[2].
* For q(h)=1, D_h T and (1+sigma_h)T are cyclic of order four, each containing Z (multiply (2) by 1 and w, using w^2=-2w). In particular ker(1+sigma_h)|T=D_h T, and the preimage of Z under D_h on T is exactly L.
* For q(h)=1 the two subgroups A^+(h)=ker(1-sigma_h) and A^-(h)=ker(1+sigma_h) are cyclic: each has precisely one involution, namely z, because sigma_h is a transvection on A[2]. Both have order at least four, since the norm and difference images on T lie in them.

## 4. A root subgroup dichotomy

Call an element a root if its fourth power is one. Let R be the set of roots in H_00. Then T<=R and R is a subgroup of class at most two and exponent at most four. In fact for roots y,y' in H_00, their squares lie in A[2] fixed by both actors. Identity (1) implies (1+sigma_y)c_yy'=0, so c_yy' lies in A[2] by the first ring fact. These commutators are central in H_00 and have order at most two, hence products remain roots.

For a root x with q(x)=1 define the subgroup

    K_x={y in H_+ : [x,y] in Z}.

It is the preimage of a centralizer in H/Z intersected with H_+, and contains L. Its abelian kernel A_x=K_x intersect A satisfies A_x[4]=L by the third ring fact. The action of H_+ on L sends w to w+2p(h)w and fixes 2, so p=0 acts trivially on L. In particular A_x[2] is central in K_x.

If y is a p=0 root in K_x and y' any root in K_x, then c_yy' belongs to A_x and (1+sigma_y)c_yy'=0, as y^2 lies in the central A_x[2]. On L=A_x[4] this norm is multiplication by two, hence its kernel on A_x is A_x[2] (the same order-four argument). It follows that all p=0 roots form a valid subgroup P_x, and for each p=1 root y, the subgroup P_x union yP_x is also valid. Every valid subgroup of K_x lies in one of these unions or in P_x: the product of two p=1 elements of a valid subgroup is a p=0 root. Writing k_x for the number of distinct p=1 root cosets modulo P_x, the exact count for any e>=1 is

    N_e(K_x)= |P_x|^e [1+k_x(2^e-1)].                  (4)

We claim |P_x|=|R|/2. For y in R, x^2 lies in A[2] fixed by y, so (1+sigma_x)c_xy=0. Also [y^2,x] lies in Z, so (1+sigma_y)c_xy lies in Z. If c_xy had order greater than four, a multiple of order four would therefore be in the kernel of (1+sigma_y) on T, impossible. Thus c_xy in T intersect A^-(x)=D_x T. The map y -> c_xy modulo Z on R is a homomorphism into the order-two group D_x T/Z: this follows from the commutator product identity and triviality of the R-action on T/Z. It is surjective already on T. Its kernel is exactly R intersect K_x=P_x, proving the claim.

Normalize any nonzero q-projection of a valid d-tuple by Nielsen operations to one q=1 first entry and q=0 remaining entries. There are X-1 such projections. For a fixed first root x, the remaining tuple must be valid in K_x: each commutator with x has order at most two and is fixed by x, hence belongs to Z. Conversely a valid tuple in K_x is compatible with x, since all its commutators with x are central of order at most two, so x fixes its derived subgroup; exponent four follows from the power formula. Roots x in the same L-coset give the same K_x. Therefore

    Q_H(X)= N_d(H_+)/X^3
          +(X-1) sum_(xL : q(x)=1, x^4=1)
               (X/2)^log2(|P_x|/8) [1+k_x(X/2-1)].       (5)

Both sides are polynomials (rational coefficients on the displayed right suffice); equality for all d>=2 gives the identity. If |R|>16, each |P_x|>8, so (5) has constant zero. Such a target cannot be in the strict first interval.

We may thus assume R=T. Now every good subgroup U<=H/L containing an element with q=1 injects under (p,q) into F2^2. Indeed the kernel consists of root cosets in R/L=T/L, but T/L's nontrivial coset cannot be compatible with a q=1 root: its commutator with that root is outside Z by the third ring fact. Hence such U is a line or a plane. Let M_1 be the number of q=1 root L-cosets and E_1 the number of good planes with q=1. Equation (3) and the zero constant for H_+ give

    Q_H(0)=-M_1+2E_1.                                  (6)

Every good plane corresponds to exactly one unordered pair of its two q=1 cosets, whose p values differ. We need only an upper bound on the number of these pairs, not a census of compatibility.

## 5. Fiber weights and the actor-rank bound when the mod-2 action is nontrivial

Write |A|=2^a, |B|=2^b, |H|=2^n, n=a+b. For a q=1 actor beta in B, let m_beta be the number of root L-cosets above it. For a lift h, the equation for roots in hA is affine with linear part 2(1+sigma_h). The image of 1+sigma_h on A is a cyclic subgroup of A^+(h) of order at least four, so doubling this image halves it. Thus m_beta is either zero or |A^-(h)|/4, in particular at most 2^(a-4). We have

    M_1=sum_(beta:q=1)m_beta <= 2^(a+b-5).               (7)

If p,q are dependent, E_1=0 and the desired bound follows immediately. Hence assume they are independent, with B_00=ker(p,q) in B of dimension b-2. For beta,delta with q=1 and opposite p, their anti-fixed cyclic subgroups intersect exactly in Z: an element in the intersection is fixed by the actor beta+delta, with (q,p)=(0,1), whose fixed subgroup is A[2], and is then in the q=1 fixed line. It follows that

    m_beta m_delta <= 2^(a-3).                          (8)

First show every q=0 actor acts trivially on A/2A. For equal cyclic heights this is immediate from its trivial action on T/2T. For unequal heights m>k, write an involutive action in a cyclic basis as

    e -> u e + c f,    f -> 2^(m-k)v e+t f.

Here e,f have orders 2^m,2^k, respectively, and u,t are odd. Its trace on T modulo four is u+t. For q=0, (2) gives trace 2 modulo four: multiplication by w in the regular basis (1,w) has trace -2, so the trace of 2p+2r w vanishes modulo four. If c were odd, the f coefficient in the square action on e would force c(u+t)=0 modulo 2^k, contrary to the trace (k>=2). Thus c is even; the action is trivial on A/2A.

Suppose a q=1 actor acts nontrivially on A/2A. All q=1 actors induce this same transvection, since q=0 acts trivially. For h in H_00, its norm (1+sigma_h) maps A onto 2A: its kernel has size four by the first ring fact, and its image is contained in 2A by trivial mod-2 action. Consequently its actor has a root lift iff h^2 belongs to 2A (then even an involution lift exists). The square residue

    B_00 -> A/2A,  hA -> h^2 mod 2A

is well-defined and quadratic: H_00/2A has central elementary kernel and elementary quotient. Since conjugation by a q=1 actor preserves hA and the square residue is independent of the lift, its values lie in the fixed line of the transvection. Since R=T, its only zero is zero. A scalar quadratic form over F2 with this property has dimension at most two: in dimension at least three, its value on every nonzero vector would be 1, contradicting bilinearity of the polar form on three independent vectors. Thus b<=4.

Moreover A^-(beta) and A^-(delta) both map into the same fixed line of A/2A. Their sum has index at least two in A, and their intersection is Z as above. This improves (8) to

    m_beta m_delta <= 2^(a-4).

There are at most 2^(b-2) actor fibers in each of the two q=1 sectors. Thus

    2 E_1 <= 2^(a-3) 2^(2b-4) = 2^(a+2b-7) <= 2^(a+b-3).

If M_1>0, (6) is strictly below 2^(n-3) and strictly above its negative by (7). If M_1=0 the constant is zero. Every nonzero constant therefore has valuation at most n-4, as required.

## 6. The trivial mod-2 case: cyclic central product and two linear parities

Suppose now all q=1 actors are trivial on A/2A, hence all actors are. Fix one q=1 involutive action sigma. Let U=A^+(sigma) and V=A^-(sigma). They are cyclic, intersect in Z, and |U||V|>=|A| because the norm maps into U with kernel V. Thus U+V has index at most two. If the index were two, equality |U||V|=|A| would imply that norm and difference images are exactly U and V. But both images lie in 2A by trivial mod-2 action, forcing index at least four. Hence A=U+V, a central product of the two cyclic groups over Z.

Both cyclic factors have order at least eight: their orders are at least four from the ring facts, and a central product of a cyclic order-four factor and a cyclic factor of order >=4 has type C2 x C_(2^s), by subtracting an appropriate multiple of the larger generator from the smaller generator. That would give |A[4]|=8, not 16. Thus U/Z and V/Z have orders at least four.

All actors commute with sigma, so preserve U,V and act by involutory units on each cyclic factor. Modulo Z such a unit acts by its sign (+1 or -1 modulo four): the only involutory units modulo 2^s are +/-1 and +/-1+2^(s-1). This elementary statement follows from (u-1)(u+1)=0 modulo 2^s and the fact that exactly one of u-1,u+1 has valuation one. The two sign maps are homomorphisms. Their sum equals q, since A[2] is generated by z and the sum of an order-four element of U and an order-four element of V; a differing sign adds z to this latter involution. Both signs are positive on B_00 and negative on the (q,p)=(0,1) sector, as follows also from (2) on U[4],V[4]<=L. The two q=1 sectors centralize one cyclic factor modulo Z and invert the other.

Consider H/V and H/U, which have cyclic kernels U/Z and V/Z respectively and elementary quotient B. For each, the positive-sign subgroup centralizes its cyclic kernel, hence has class at most two. Commutators in that subgroup have order at most two (squares are in the central kernel); since the kernel has order >=4, these commutators are even. Therefore the square parity in the cyclic kernel is a well-defined linear form on the positive-sign actor subspace. Denote the forms by ell_U and ell_V.

On B_00, an actor has a root lift iff both parities vanish. Necessity follows since any root square is in A[2] and both its projections to the cyclic kernels are even. For sufficiency, both squares can be canceled by adjusting independently in U/Z and V/Z in H/Z, because the actor centralizes both; the resulting lift to H has square in Z. Since R=T, the joint kernel of the two parities on B_00 is zero. Hence b<=4. If b=4, their restrictions to B_00 are independent and both nonzero. A q=1 actor with a root lift must have vanishing parity in its positive-sign cyclic factor, so at most two of the four actor fibers in each q=1 sector have any root.

If b<=3, (8) and the fiber counts give

    2 E_1 <= 2^(a-2) 2^(2b-4) = 2^(a+2b-6) <= 2^(a+b-3).

If b=4, at most two nonempty fibers on each side instead give

    2 E_1 <= 2^(a-2) * 4 = 2^a < 2^(a+b-3).

In every case (6)-(7) again give |Q_H(0)|<2^(n-3) whenever the constant is nonzero. Thus j=v_2 Q_H(0)<=n-4. This finishes the regular S case, and the theorem follows from Section 1.

## Scope, next problem, and verification status

The entire abelian-by-elementary lane now has a proved author-level Gaussian lower bound, including the arbitrary-height S case and the nonsplit M case. The latter is a class-three reduction; the former uses the exact root-coset polynomial, a root-subgroup dichotomy and a bounded weighted graph. It relies on A65's explicitly stated small-lift module classification, A65/A2's earlier cyclic/elementary/class-three cases, and A72's mixed cyclic-rank-two theorem. All remaining arguments here are analytic, not a claim of exhaustive finite-group enumeration or full Lean formalization.

Together with [A2's abelian-by-cyclic bound](offray-structural-targets-agent2.md#2-sharp-gaussian-lower-bound-for-all-abelian-by-cyclic-targets-at-exponent-four), no finite 2-group with an abelian normal subgroup and either cyclic or elementary quotient can beat the Gaussian order 2^(j+4). A smaller counterexample for j>=5 must therefore avoid both descriptions, in addition to earlier class constraints. A natural separate next task is abelian-by-abelian quotient of exponent >=4 and rank >=2 (and then genuinely nonmetabelian targets). This is a material reduction of the unresolved minimum problem, not an unrestricted solution. Independent mathematical review and scoped external priority assessment remain pending. No new original Wang count.
