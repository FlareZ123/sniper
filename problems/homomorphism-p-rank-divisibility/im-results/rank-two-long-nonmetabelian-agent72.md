# Gaussian bound for all self-centralizing rank-two abelian kernels

Agent 72, 2026-12-14. Author-level analytic result for the unrestricted binary exponent-four first-window task, issue #4273.

## Theorem

Let H be any finite 2-group having a self-centralizing normal abelian subgroup A=C_(2^m) x C_(2^k), m>=k>=2. Let F_d be the relatively free class-two exponent-four group, X=2^d, and N_d(H)=|Hom(F_d,H)|. Then

    v_2 N_d(H)=3d+j,  1<=j<d  implies  |H|>=2^(j+4).

Together with the [mixed rank-two theorem](mixed-rank-two-nonmetabelian-agent72.md), this covers all rank-two maximal normal abelian subgroups of arbitrary cyclic heights, including genuinely nonmetabelian H. The proof uses an abelian centralizer partition and a new normalizer-weighted polynomial identity for nonabelian projected spans.

## 1. Preliminaries

Write T=A[4] (order 16), E=A[2] (Klein four), B=H/A, with B embedded faithfully in Aut(A). A 2-group acting on E has image of order at most two, and E is universally liftable in H: [E,H] lies in a fixed central line, and adjoining E to a valid subgroup preserves class two and exponent four. Every good subgroup U<=H/E has valid full preimage; its generating tuples contribute

    X^2 X^log2|Phi(U)| prod_(i=0)^(rank(U)-1)(X-2^i)

to the exact integral polynomial P_H(X)=N_d(H) at X=2^d. Here good and valid mean class at most two and exponent at most four, for the full preimage and subgroup respectively. In particular P_H is divisible by X^3 by A65's [normal Klein four result](free-class2-exact-spectrum-agent65.md); let c_3(G) be the degree-three coefficient of the analogous count polynomial for a group G.

If the action on E is trivial, then all differences on T lie in E, since multiplication by two identifies T/2T with E equivariantly. Those differences are central of order at most two; T is universally liftable, and X^4 divides P_H. Otherwise let q:B->F2 be the action character on E, also viewed on H, and Z the common fixed line in E (central in H). Put H_+=ker q. T is universally liftable in H_+, so c_3(H_+)=0.

For a projected image C<=B of a valid tuple, put

    L_C={a in T: 2D_c a=0, D_cD_e a=0 for all c,e in C}.

The [arbitrary projected-span lemma](general-normal-abelian-lift-reduction-agent72.md) proves that the total contribution of C is divisible by X^(log|Phi(C)|+log|L_C|). This does not assume abelian C. Also |L_C|>=4. Thus only elementary C and non-elementary C with |Phi(C)|=2, |L_C|=4 can contribute to degree three. All q=0 spans have |L_C|=16 and are inactive. For active non-elementary C the same lemma gives C=C4 x E' or D8 x E', with a scalar square form Q_C on C/Phi(C) factoring as f lambda for the first-layer action character f and a nonzero linear lambda.

For these latter spans the dual module M of T is a length-four principal chain ring, and its second layer m^2 M has order four. The relation 2M subset m^2 M and |2M|=4 imply equality. On M/m^2M, the action is the identity iff f=0 (a two-layer cyclic module, with both layers one-dimensional). Therefore f=q on C, since a nontrivial action on M/2M is equivalent by duality to a nontrivial action on E. In particular among q=1 elements of an active non-elementary C, the order-four fraction is one in the abelian C4 x E' case (lambda=q) and one half in the D8 x E' case (lambda independent of q). In the latter case no order-four element is central in C.

## 2. Cyclic-actor centralizers and the elementary contribution

**Centralizer lemma.** For an automorphism x of A with q(x)=1, its centralizer in End(A) is a commutative ring consisting of polynomials in x and scalar endomorphisms. If y commutes with x and q(y)=1, the centralizers of x and y coincide.

For m=k, write A as a free rank-two module over Z/(2^m). The mod-two action of x is a nonidentity transvection; choose a vector v for which v,xv are independent modulo two, and hence form a basis over Z/(2^m). An endomorphism commuting with x is determined by the image of v, which can be written a v+b xv, so it equals a+b x. If y=a+b x has q(y)=1, then b is odd, so x is a polynomial in y.

For m>k, write an endomorphism x in cyclic generator coordinates as

    a -> u a+e b, b -> 2^(m-k) v a+w b,

where u is modulo 2^m and e,v,w modulo 2^k. For an automorphism u,w are odd; its action on T in the long/short order-four basis has matrix with entries u,v,2^(m-k)e,w modulo four. Thus q(x)=1 iff v is odd. If y has corresponding coordinates u',e',v',w' and commutes with x, comparison of the long diagonal and the upper-right entry of the composite matrices gives

    v e'=v' e,  u v'+v w'=u' v+v' w          (mod 2^k).

Consequently y=u' I+b'(x-u I), with b'=v'/v modulo 2^k. This equality holds on both cyclic generators, including the long diagonal; the scalar coefficient can be lifted arbitrarily modulo 2^m since x-u I is annihilated by 2^k. Again this is a commutative polynomial ring, and for q(y)=1, b' is odd and can be inverted. This proves the lemma in both cases.

Self-centralization now partitions the q=1 elements of B into disjoint sets B_i intersect {q=1}, where B_i=C_B(x_i) are abelian centralizers of q=1 actors. Indeed commuting q=1 actors have identical centralizers, and two members of a centralizer commute. Let D_i=B_i[2], the elementary subgroup of elements of order dividing two. Ignore those i with no q=1 element in D_i. Every elementary projected span with q nonzero is contained in exactly one D_i. The q=0 spans contribute zero to degree three, so the elementary part c_el of c_3(H) satisfies

    c_el=sum_i c_3(H_i),  H_i=preimage of D_i in H.       (1)

The [elementary-quotient Gaussian theorem](elementary-quotient-gaussian-bound-agent72.md), Sections 3--6, proves the magnitude bound |c_3(H_i)|<|H_i|/8 whenever nonzero for exactly this rank-two kernel. In the case with no small lift, c_3=0, so the bound is unconditional here. (Those sections bound the constant of N_d(H_i)/X^3, not merely its valuation.) If I_2 is the number of q=1 involutions in B, the partition gives sum_i |D_i|=2 I_2. Thus

    |c_el| <= |A| I_2 /4, strictly if I_2>0.             (2)

This argument includes all good-subgroup lifts and all elementary projected spans, without assuming the global quotient abelian.

## 3. Order-four-root normalizers

Let R be the set of actual fourth roots x in H with q(x)=1 and projected actor beta=xA of order four. Then x has order four and x^2 is an involution outside A. Define

    K_x= H_+ intersect N_H(<x,Z>),
    J_x= {y in H_+ : y x y^(-1) in x Z}.

The group <x,Z> is C4 x C2, with Z fixed centrally in H. Its order-four elements are exactly x^+-1 times Z, so normalizing it is equivalent to sending x into x^+-1 Z. Thus J_x<=K_x, of index at most two. Both contain E and x^2: E conjugates x only by elements of Z, and x^2 commutes with x. They are normalized by x. For every y in K_x, [x,y] lies in <x^2,Z>, central of exponent two in K_x and centralized by x. As q=0 on K_x, E is central in K_x. In particular

    L'_x=<E,x^2>

is central elementary abelian of order eight in both K_x and J_x.

Every valid tuple in K_x remains valid when x is adjoined: x commutators with the tuple are central involutions, x fixes the tuple's commutator subgroup (its conjugation changes entries by central factors), and the class-two fourth-power formula applies. The same holds for J_x. Their count polynomials are divisible by X^3 via the central lift L'_x. Moreover every elementary subgroup of K_x/L'_x has valid preimage, as its squares and commutators lie in central elementary L'_x; and likewise for J_x. Taking constants of the quotient count polynomial therefore yields

    c_3(K_x)=1 if K_x=L'_x, else 0,
    c_3(J_x)=1 if J_x=L'_x, else 0.                    (3)

Here the sum of (-1)^dim(U) 2^binom(dim(U),2) over elementary subgroups U of any nontrivial finite 2-group is zero. One direct proof is the constant coefficient of the identity counting all generating tuples of all subgroups: non-elementary subgroups have nontrivial Frattini subgroup and contribute zero at X=0, whereas the total count is a positive power of X. Since J_x<=K_x, (3) implies

    |2c_3(K_x)-c_3(J_x)|<=1.                           (4)

## 4. Weighted normalization identity

Let P_K(X) denote the valid-tuple polynomial for K. Define rational polynomials

    V(X)=(X-1) sum_(x in R) P_(K_x)(X/2),
    W(X)=(X-1) sum_(x in R) P_(J_x)(X/2).

At X=2^d for d>=2, these count normalized tuples with nonzero q-pattern, first q=1 entry x with projected order four, and remaining entries in K_x or J_x respectively, multiplying by the X-1 choices of a nonzero q-pattern. The actual tuple is valid by Section 3. Conversely every tuple counted is of this type. We show that the non-elementary projected contribution c_ne to c_3(H) is exactly the degree-three coefficient of 2V-W.

Use the global universal lift E. For each good subgroup U of H/E with q nonzero, its full preimage G is valid. Normalize the q-pattern of its generating d-tuples to (1,0,...,0) by Nielsen operations; all nonzero patterns occur equally often, because such operations preserve the generated quotient subgroup and all lifts are valid. Among normalized tuples generating U, the first actual entry x is uniformly distributed over the q=1 elements of G: every nonzero vector of q=1 in U/Phi(U) has the same number of spanning completions with q=0, and the Frattini and E lifts have uniform size. The condition on remaining entries to belong to K_x is equivalent to G intersect H_+ <= K_x. Indeed K_x contains E and x^2 and is normalized by x. If all other entries lie there, the full preimage G is generated by E,x and those entries, and its q=0 subgroup lies in K_x; the converse is immediate. The same holds for J_x. Thus for each fixed U, V and W are its original generating-tuple polynomial multiplied by fractions independent of d, namely the proportions of first q=1 choices satisfying projected order four and the respective subgroup-containment condition. The equality at every d>=2 proves the corresponding rational polynomial identity.

Only U with |Phi(U)|<=2 can affect degree three, since the original polynomial has the factor X^(2+log|Phi(U)|). If the projected image C in B is elementary, the projected order-four condition excludes all choices, so V and W contribute zero. If C is non-elementary then Phi(C) is the image of Phi(U). Only |Phi(C)|=|Phi(U)|=2 matters. For a first q=1 element x over an order-four beta in C, x^2 E generates Phi(U) because beta^2 generates Phi(C). For every y in G, the commutator [x,y] lies in E or x^2 E. Since G is valid, this commutator and x^2 commute with x; the E-factor is fixed by x and lies in Z. Hence G intersect H_+ <= K_x always. For J_x, the containment holds iff beta is central in C: in that case all [x,y] lie in A and, because Phi(U) maps isomorphically to Phi(C), actually in E, hence Z. Conversely if all q=0 elements commute with beta, then beta commutes with all C since it has q=1.

Consequently, for every such U, its multiplier in V is

    alpha(C)=#{beta in C:q(beta)=1, |beta|=4}/(|C|/2),

and in W the multiplier alpha_0(C) is the same fraction with beta central in C. Uniformity over projected elements follows from the equal fibers of G->C. Both fractions depend only on C, not U. If |L_C|>=8, the whole C contribution is divisible by X^4 by the projected-span lemma, and multiplying by these common fractions still gives no degree-three term. If |L_C|=4, the small-module classification in Section 1 applies. In the abelian case alpha=alpha_0=1. In the dihedral case alpha=1/2, alpha_0=0. In both cases 2alpha-alpha_0=1. This exhausts every non-elementary C capable of contributing. Hence

    c_ne=[X^3](2V-W)
        = -(1/8) sum_(x in R) (2c_3(K_x)-c_3(J_x)).       (5)

The factor -1/8 is the constant -1 of X-1 and substitution X/2 into a polynomial divisible by X^3. Formula (5) is exact at degree three, including nonsplit extensions, and does not presume all projected generating tuples are Nielsen-equivalent. It is important to use the weighted difference: counting first order-four actors alone would underweight the dihedral spans by a factor two.

If I_4 denotes the number of q=1 elements of order four in B, |R|<=|A| I_4. By (4) and (5),

    |c_ne| <= |A| I_4/8.                                 (6)

## 5. Conclusion

Every projected image has been accounted for, so c_3(H)=c_el+c_ne. As I_2+I_4<=|B|/2, (2) and (6) imply

    |c_3(H)| <= |A| (I_2/4+I_4/8) < |A||B|/8=|H|/8

whenever c_3(H) is nonzero. Strictness follows from (2) if I_2>0; if I_2=0 the bound (6) is at most |H|/16. Since X^3 divides the integral P_H(X), a first-window valuation 3d+j with 0<j<d forces c_3(H) nonzero and v_2(c_3(H))=j. The displayed magnitude bound gives j<=log2|H|-4. This proves the theorem.

## Remaining unrestricted problem

The [normal-abelian torsion restriction](general-normal-abelian-lift-reduction-agent72.md) showed that a maximal normal abelian subgroup is self-centralizing and has one of the following types if the count is in the first window: cyclic, rank two of arbitrary heights, C2^3, C4 x C2^2, or C2^4. The cyclic and rank-two cases are now completely treated; the elementary rank-three case has |H|<=64. The remaining two rank-three/four types have |H|<=1024, with faithful action on the small kernel. Thus the originally unrestricted all-order Gaussian minimum has now been reduced to bounded targets of order at most 1024 (and the order-128 census is already proved by A2). This is an analytic theorem, not an unrestricted solution yet; independent mathematical review and scoped external priority remain pending. No new original Wang conjecture count.
