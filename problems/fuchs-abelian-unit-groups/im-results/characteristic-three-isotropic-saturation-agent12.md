# Strict isotropic-subspace bounds, square-zero near equality, and saturated product maps

Agent 12, 2026-12-02, continuation of Issue #1631. Builds on the [coisotropic kernel theorem](characteristic-three-coisotropic-kernel-agent12.md) and Agent 2's [embedding correction](characteristic-three-embedding-action-agent2.md). New analytic partial theorems; independent review and external priority pending.

## 1. Statements

Let A be finite-dimensional commutative associative nilpotent over a perfect field k of characteristic three. Let d=dim A, F(x)=x^3, K=ker F, R=F(A), r=dim R, s=dim R^2, a=dim(R intersect Ann A). Over the generic separably closed field E, use H(x,y)=lambda(xy), radical N of dimension n, P=K_E^perp, V=K_E/P of dimension rho, and g=dim(((A_E^2 intersect K_E)+P)/P), as in the predecessor.

**A. Strict isotropic bound.** Suppose F(R)=0 and R^2 !=0. For every ground-field subspace U of R with U^2=0 and containing R intersect Ann A,
    rho >= dim U-a+1,
    d >= 3r-c+1+(n-a), c=codim_R U.
In particular, the full Eggert inequality holds whenever R^2 is nonzero and R contains a square-zero hyperplane, with no bound on s or r. One can first extend the perfect ground field algebraically, e.g. to take common isotropic subspaces of multiplication forms.

**B. Square-zero equality and near equality.** Suppose R^2=0. If d=3r, then K=A^2, Ann A subset R, N=Ann A, A^3_E subset P, and A^5=0. More generally if A is an ideal in a commutative associative nilpotent ground-field algebra B, then B A^4=0 and F(bA) subset Ann A for each b in B. If d=3r+1, then A^6=0. In this near-equality case, if B A^4!=0, necessarily n=a, rho=g=r-a+1, K=A^2, and (F^{-1}(Ann A)_E)^2 subset P. For b,c in B such that F(bA), F(cA) subset Ann A, the induced action satisfies M_b M_c=0 on V and bc A^4=0. These statements concern actual ground-field products.

**C. Saturated product-map exclusion.** Suppose R^3=0, s>0, the generic scalar multiplication form H on R has radical exactly Z_E where Z=Ann_R R, and N intersect R_E=(Ann A intersect R)_E. Suppose either R^2 subset Ann A or the common isotropic scheme of the s scalar coordinate quadratic forms of multiplication on R (pulled back to a root complement of Ann A) is generically reduced. Then
    g+s >= r-a+1,
    d >= 3r-s+1+(n-a)+(rho-g).
Without the condition on N intersect R_E, still d>=3r-s+1: equality in the earlier bound d>=3r-s would force n=a and hence the missing condition. In particular for s=2 this excludes d=3r-2 for every regular multiplication pencil (generic scalar radical equal to common radical) with R^2 subset Ann A, or every such pencil whose nonzero scalar members all have rank >=3 on R/Z.

**D. A non-cube-zero-image rank-two case.** Suppose dim R^2=2 and R^3!=0. Then R^3 is a line, R^4=0, and ker(F|R) is a hyperplane D of R. If D^2=0, then d>=3r-1 by Section 6, strengthened to the full d>=3r by Theorem E in Section 8. 

**E. Ambient ninth-power obstruction.** If S is an ideal of a commutative nilpotent ambient algebra B, F(S)^2=0 and dim S<=3dim F(S)+1, then any b in B with b^2 in S has b^9=0. The proof uses the slack-one flat product radical and a unital algebra whose square-zero locus is a line.

The full rank-one-square theorem is already proved in Section 8 of the coisotropic manuscript; the present results advance the s>=2 frontier but do not claim its complete resolution.

## 2. A flat-form regularity lemma over the actual generic field

We will use the predecessor facts P subset K_E, P^2=0, P K_E subset N, d=2r+n+rho. The detector lambda(v x^3)=0 => v x^3=0 is used only over E for fixed ground v. The prime-to-three homogeneous zero lemma over E gives a nonzero common zero of fewer homogeneous quadratics than variables.

Let W,V be equal-dimensional vector spaces over an infinite field of characteristic three, V with a nondegenerate symmetric form H. Suppose beta:W x W -> V is symmetric bilinear, its products span V, beta(w,w)=0 only for w=0 in this field, and
    H(beta(x,y),beta(z,w))=H(beta(x,z),beta(y,w)).
Then there is e for which beta(e,-):W -> V is an isomorphism. In particular, if the field is E and beta is square-zero-free, the span condition follows from the quadratic zero lemma.

Proof: choose e maximizing rank of beta(e,-), put I=im beta(e,-), T=ker beta(e,-). For t in T and w in W, beta(t,w) belongs to I: in bases adapted to the rank-r matrix of beta(e,-), the coefficient of u in a rank-(r+1) minor of beta(e+u w,-) is the corresponding entry of the map T -> V/I; all such minors vanish identically because the field is infinite. Flatness also gives H(beta(t,w),beta(e,z))=H(beta(t,e),beta(w,z))=0. Thus beta(T,W) lies in the totally isotropic radical I intersect I^perp. For t in T, H(beta(t,t),beta(u,v))=H(beta(t,u),beta(t,v))=0 for all u,v. Since products span V, beta(t,t)=0 and t=0. This proves regularity. This is the standard regular-element argument for flat forms, proved here over the field actually in use, without a positivity or algebraic-closure assumption.

Normalize a product on W by u*v=beta(e,-)^(-1) beta(u,v). The pulled-back metric is nondegenerate; flatness makes the unital commutative product invariant and associative, since the four-variable paired product is fully symmetric. Square-zero-freeness makes the algebra reduced, even if the field is imperfect (a nonzero nilpotent gives a nonzero square-zero power).

In our application beta(u,v)=bar(uv) with all products in K_E. Let b be any nilpotent multiplier preserving A and K, including b from a larger ground-field nilpotent algebra B containing A as an ideal. Multiplication preserves P by H-invariance and is selfadjoint on V. If beta spans all V as above, transfer M_b to W by the isomorphism beta(e,-). The twisted pairing G_b(u*v,w)=lambda(b u v e w) is symmetric. Using invariance of the original metric, this implies the transferred operator commutes with every multiplication of *, and is therefore multiplication by its value at the unit. It is nilpotent and the normalized algebra is reduced, so it is zero.

We also need a version for an invariant subspace L of V with possibly degenerate restricted metric. Suppose beta:W x W -> L is square-zero-free over an algebraically closed extension and dim W=dim L. Its homogeneous square map is finite surjective of degree 2^dim W by the standard homogeneous finite-map/complete-intersection argument in Section 8.1 of the predecessor. It is generically separable, giving a regular e as above. Normalize the product; invariance shows the radical D of the pulled-back metric is an ideal, and associativity holds modulo D. The quotient is square-zero-free: if u outside D squares into D, all squares of the subspace k u+D lie in D, so the ordinary homogeneous zero theorem gives a nonzero square-zero element upstairs. Thus the quotient is reduced. A nilpotent selfadjoint multiplier preserving L preserves its metric radical. Its twisted pairing is again invariant, so on the quotient it is multiplication by a nilpotent and vanishes. Consequently
    M_b L subset L intersect L^perp.                       (1)
This argument does not require the quotient metric on all of C=A/P; only on V or its subspace L.

## 3. Strict isotropic-subspace theorem

Assume F(R)=0, R^2!=0. For U as in A choose a ground subspace W of roots with cubes forming a complement to R intersect Ann A in U. Then dim W=dim U-a. Products of W lie in K because U^2=0. The map beta(w,v)=bar(wv) into V is flat and square-zero-free over E: if w^2 in P, then for every ground r_0 in R, H(r_0,w^3)=H(r_0 w,w^2)=0 since A R subset K (F(R)=0). The generic detector implies w^3 R=0, hence wA subset K, so H(a_0,w^3)=0 for every ground a_0, and the detector gives w^3 in Ann A. Independence of the chosen cube directions forces w=0. No claim that these implications with the detector hold over an algebraic closure is needed.

Thus dim W<=rho by the quadratic zero lemma. Suppose equality. If rho=0 then H|K=0 implies H(R,R)=0 because R subset K, contradicting R^2!=0 by generic independence on fixed ground products. Otherwise the equal-dimensional flat lemma shows all A-actions M_b on V vanish. For x in W and y in F^{-1}(U), products xy lie in K and
    H(y^3,x^2)=H(M_y bar(xy),bar(xy))=0.
As beta squares span V and U subset K, we deduce U_E subset P. Then H(U,R)=0, hence U R=0 by generic independence on ground products. Therefore for x in W and now arbitrary y in A, xy lies in K. The same identity yields R_E subset P, and H(R,R)=0 contradicts R^2!=0. This proves strictness and the stated bound after substituting d=2r+n+rho.

## 4. Square-zero equality and slack one

Assume R^2=0; then A^2 subset K. Put h=r-a, nu=n-a, sigma=rho-g, tau=g-h. All are nonnegative except h which is itself nonnegative, by the earlier bound and dimension count. The slack is
    d-3r = nu+sigma+tau.
For W roots of a ground complement to R intersect Ann A, beta on W takes values in L=(A_E^2+P)/P subset V of dimension g. Its square map has no E nonzero zero, since wA subset K always and w^2 in P implies H(A,w^3)=0, followed by the detector. When n=a, N=Ann A contained in R, the same square-zero-freeness holds even over an algebraic closure, because H(A,w^3)=0 directly gives w^3 in N, a fixed ground-field space.

If slack is zero, nu=sigma=tau=0. Then N=Ann A subset R, P subset A^2+N=A^2 by the embedding theorem, and g=rho implies K=A^2. The equal-dimensional flat lemma gives all nilpotent multipliers b from B acting zero on V (including when V=0). Hence b A^2_E subset P, and lambda(b A^4)=H(b A^2,A^2)=0. For fixed ground b and ground products this gives b A^4=0. Taking B=A gives A^5=0; also A^3_E subset P. For x in A, (b x)^2=b^2 x^2 is in P, and (b x)A subset K, so H(A,(b x)^3)=0. Since N=Ann A, this puts (b x)^3 in Ann A. This proves B's equality claims.

If slack is one, consider the three possible nonzero corrections.

* nu=1: g=rho=h, so the equal-dimensional E-flat lemma again kills all multipliers on V. Consequently B A^4=0.
* sigma=1: n=a, g=h, rho=h+1. The square map on W into L of dimension h is geometrically square-zero-free and L is invariant under B. Apply the possibly degenerate flat lemma (1) on L to get H(b A^2,A^2)=0 and again B A^4=0.
* tau=1: n=a, rho=g=h+1, K=A^2 as in the equality argument. If every B-action on V is zero, B A^4=0. Otherwise put S0=F^{-1}(Ann A), a ground subspace since Ann A subset R. Over an algebraic closure, suppose v in S0 has v^2 not in P. Then W+Omega v has dimension h+1=rho and geometrically square-zero-free square map into V: any square-zero class has cube in N=Ann A, so the W component vanishes, and v^2 was assumed nonzero. The equal-dimensional flat lemma would kill all B-actions, a contradiction. Thus S0^2 subset P by polarization. In particular A^4=K^2 subset P after scalar extension, so lambda(A^6)=H(A^4,A^2)=0 and A^6=0. If F(bA),F(cA) subset Ann A, then bA and cA belong to S0 and (bA)(cA) subset P. Thus M_b M_c kills C^2=V, and lambda(bc A^4)=0, giving bc A^4=0.

These arguments also cover h=0, where a zero-dimensional flat space needs no normalization. The nilpotence conclusions are sharp: in the positive ideal of k[x,y]/(xy,x^5,y^4,y^3-x^4), d=6,r=2,R^2=0 and A^4!=0; replacing x^5 by x^6 and y^3-x^4 by y^3-x^5 gives d=7,r=2,R^2=0 and A^5!=0. In both, the independent cube images are x^3 and the common socle power.

## 5. Saturated product map for higher square dimension

Assume the hypotheses of C and suppose g+s=h=r-a. Work after scalar extension to an algebraically closed field Omega containing E, without using the generic detector there. Put C=A/P, W a root complement of R intersect Ann A, and define the symmetric vector-valued form q on A by taking coefficientwise cube roots of the coordinates of F(u)F(v) in a ground basis of R^2. Its common radical on W is W_Z, the root subspace of Z modulo Ann A.

As in Section 8.1 of the predecessor, Q:W -> C^2, Q(w)=bar(w^2), is square-zero-free: if w^2 in P, then w^3 in P, H(w^3,R)=0 because R subset K, and the scalar multiplication-form radical is exactly Z_E. Hence w^3R=0, wA subset K, and H(A,w^3)=0, so w^3 belongs to N intersect R_E=(Ann A intersect R)_E after extension. Thus w=0. The target dimension is g+s=h, so Q is finite surjective of degree 2^h.

There exists x in W with w -> bar(xw) an isomorphism W -> C^2 and x^6 in Ann A. If R^2 subset Ann A, use any regular point of the separable Q. Otherwise, write ell:C^2 -> Omega^s for the linear projection obtained by taking scalar cube roots of the factored Frobenius on C^2; ell Q(w)=q(w,w). The common isotropic scheme is the inverse image of the linear space ell=0. It is a complete intersection of pure dimension h-s (finite surjection and s defining equations), and all its components dominate that linear space. The generic fiber has length 2^h (homogenize the h quadratic equations as in the predecessor). Since the scheme is generically reduced, the sum of the function-field degrees of its components is 2^h; at least one is prime to three, hence separable. At a general smooth point of that component the restriction of Q has full differential rank h-s, and the differential of ell Q has rank s by generic smoothness of the reduced complete intersection over Omega. The full differential of Q is therefore invertible. Choose such an x; q(x,x)=0 means x^6=0. The proof uses the generically reduced hypothesis precisely at this step, not an unproved assertion about all pencils.

Now C^2=bar x W=bar x C. Since R^3=0 gives A^3 subset K, reducing lambda of a product of seven factors by replacing pairs modulo P with x times a factor yields lambda(x^6 c)=0 (each discarded P term pairs with five factors in K). Thus A^7=0 by generic independence on fixed ground products.

Normalize u*v on W by uv=x(u*v) modulo P. Its unit is x and all associators lie in I={w:x^2 w in P}. For any b with x^2 b in P, replace two disjoint pairs among five factors in lambda(b A^5), as in the predecessor. All P remainders pair with four factors in K, and the final x^2 b pairs with three factors in K, so lambda(b A^5)=0. In particular H(b^3,R)=0, and the scalar multiplication-form radical assumption gives b^3 R=0. Thus I subset W_Z. Similarly xb in P implies lambda(b A^5)=0 by one pair replacement.

Taking cubes of uv=x(u*v) modulo P gives q(u,v)=q(x,u*v). Associators lie in I subset W_Z, so q(u*v,w)=q(u,v*w) as a vector identity. Hence W_Z is an ideal of *. Put L=bar x W_Z subset V, dim L=dim W_Z. The two inclusions C^3 subset L and bar(W_Z A) subset L follow exactly as in Section 8.2, with their short arguments repeated:
* For u in W choose w in W with xw=x^2u modulo P. Then x(w-xu) belongs to P, so lambda((w-xu)A^5)=0. Since A^7=0, lambda(w A^5)=0, hence w in W_Z by the scalar-radical condition. This proves C^3 subset L.
* For u in W_Z,b in A choose w in W with xb=xw modulo P. Write ub-uw=xv modulo P. Then x^2v in P, v in I subset W_Z. Also u*w belongs to W_Z, so ub modulo P lies in L.

L is invariant under A and contains bar R. The square map of W_Z onto L is finite square-zero-free, and the possibly degenerate flat lemma (1) yields M_b L subset its metric radical. For x in W_Z,y in A, bar(xy) belongs to L, so H(y^3,x^2)=H(M_y bar(xy),bar(xy))=0. The squares of W_Z span L; thus R is orthogonal to L, which contains R. This contradicts nonzero H|R, since R^2!=0 and lambda is generic. This proves C.

For the stated pencil corollary s=2, over the algebraic closure of the ground field the two independent scalar forms have a regular member on R/Z by hypothesis. Pull back by Frobenius roots; there are only finitely many singular pencil members on this quotient. Every member has rank at least three. In the full root space W, singular points of the common isotropic complete intersection lie in the kernels of these finitely many singular pencil members (the common radical is already included). Each such kernel has dimension at most h-3, whereas each component of the intersection has dimension h-2 by the finite-map argument in the putative saturated case. Thus each component is generically smooth, hence generically reduced, and the preceding proof applies. This establishes the improved correction without assuming R^2 subset Ann A.

## 6. A rank-two case with F(R)!=0

If dim R^2=2 and R^3!=0, nilpotence forces dim R^3=1 and R^4=0. Write R^2=k u+k z with R^3=k z. There is a nonzero linear form ell on R such that v u=ell(v) z; v z=0. If B(v,w) is the coefficient of u in vw, associativity gives B(v,w)ell(t)=B(w,t)ell(v), so B=alpha ell tensor ell with alpha!=0. Consequently v^3=alpha ell(v)^3 z. Thus D=ker ell=ker(F|R), and F(R)=R^3, R F(R)=0.

Assume D^2=0. If d<3r-1 then the earlier bound (s=2,t=0) forces d=3r-2. Let S=F^{-1}(D), a codimension-one ideal of A (D is an ideal). Its Frobenius image is D of rank r-1 and square zero, and dim S=3(r-1), so S is in square-zero equality. Choose y in A whose cube is outside D; then y^9!=0, and y^2 belongs to S because y^6 in R^2 subset D. By the external multiplier equality theorem, A S^4=0, but y^9=y (y^2)^4 is in A S^4, contradiction. This proves D.

## 7. Frontier

The isotropic bound is strict without extra hypotheses on generic scalar radical, and covers all common square-zero hyperplane cases. The saturation argument applies for larger s but requires the scalar-radical and regular-isotropic conditions; it excludes the worst correction, not necessarily every remaining one. Slack-one square-zero structure gives a useful new obstruction to induction by codimension-one ideals. Remaining rank-two problems include the last deficit-one case for regular pencils, singular pencils with additional generic scalar radical, and non-cube-zero images with D^2!=0. Section 8 closes the deficit-one case of Theorem D. The proof of the complete rank-one-square case should be independently reviewed before any verified status; no original verified solution-count increment.


## 8. Ambient ninth-power obstruction at square-zero slack one

**Theorem E.** Let S be a finite-dimensional commutative associative nilpotent algebra over a perfect field of characteristic three, and let S be an ideal of a commutative associative nilpotent ambient algebra B over the same field. Write D=F(S), r_S=dim D. If D^2=0 and dim S<=3r_S+1, then

    b in B, b^2 in S  ==>  b^9=0.

Consequently, in Theorem D above, when dim R^2=2, R^3!=0 and (ker(F|R))^2=0, the full Eggert inequality d>=3r holds.

Proof. Suppose b^2=v in S and b^9!=0. Then b^9=b v^4 lies in B S^4, so Theorem B excludes equality and the cases with B S^4=0. Apply its slack-one nonzero-action case to S, using its own generic functional lambda and not that of the ambient algebra. In the notation of Section 4, we have N=Ann S contained in D, K=S^2, rho=g=h+1 where h=r_S-a and a=dim Ann S, and S0=F^{-1}(Ann S) satisfies (S0_E)^2 subset P. Extend to an algebraically closed field Omega containing E. No generic detector is used over Omega.

Write beta(x,y)=class of xy in V=K/P, for x,y in S_Omega. Products span V. The form H on V is nondegenerate, and the flatness identities follow from associativity. The geometric square-zero locus of beta is exactly S0_Omega: one inclusion is the preceding slack-one conclusion. Conversely, if x^2 lies in P, then xS lies in K (D^2=0), so H(x^3,S)=0, whence x^3 lies in N=Ann S. All ground subspace identities survive scalar extension. In particular S0 has codimension h. In the rest of the proof all vector spaces are extended to Omega unless an actual ground product is specified.

Let L={x: beta(x,S)=0}, the common product radical. It is contained in S0 and preserved by ambient multiplication, since beta(cx,y)=M_c beta(x,y) for c in B and M_c acts on V. Choose e with beta(e,-) of maximal rank, write T=ker beta(e,-) and I=im beta(e,-). The rank-minor argument in Section 2 yields beta(T,S) subset I, and flatness puts it in I^perp. Hence H(beta(t,t),beta(x,y))=H(beta(t,x),beta(t,y))=0 for t in T. Products span V, so beta(t,t)=0 and T subset S0. Thus the maximal rank is either h or h+1.

If it is h, T=S0 for every maximal-rank e. Such e constitute a nonempty Zariski-open set, so beta(S0,S)=0 identically and L=S0. On X=S/L the induced beta is square-zero-free. Ambient multiplication by any c induces a nilpotent operator T_c on X, satisfying beta(T_c x,T_c x)=beta(T_c^2 x,x). If T_c!=0, choose x with T_c^2 x=0 and T_c x!=0, contradiction. Thus all T_c=0, so all M_c=0 because beta spans V. But lambda(b^9)=H(M_b beta(v,v),beta(v,v)) is nonzero: b^9 is a nonzero ground element of S and lambda is generic. Therefore this rank case is impossible.

The remaining maximal rank is h+1, so I=V and beta(T,S)=0. Thus T=L and dim X=dim V=h+1. The square-zero locus of beta on X is the line J=S0/L. Normalize the bilinear product by the isomorphism beta(e,-): X -> V. This gives a commutative associative unital algebra (X,*) with nondegenerate invariant form, exactly as in Section 2; associativity here uses flatness, not square-zero-freeness. Under this isomorphism beta(x,y) corresponds to x*y. Every ambient operator T_c on X corresponds to M_c on V (apply beta(e,-)) and commutes with normalized multiplication, since beta(cx,y)=M_c beta(x,y). Consequently T_c is multiplication in X by the nilpotent element t_c=T_c(e), and t_{cd}=t_c*t_d. For every s in S, sx belongs to S^2=K subset S0 for x in S. Therefore t_s belongs to J.

We need the following elementary structure fact. A finite-dimensional commutative associative unital algebra over an algebraically closed field of characteristic different from two, whose square-zero elements form a line J, has precisely one nonreduced local factor, either Omega[epsilon]/(epsilon^2) or Omega[epsilon]/(epsilon^3); all other factors are Omega. Indeed each nonreduced local factor has a nonzero square-zero radical element. If the unique nonzero maximal ideal m has nilpotence index q>=4, then m^{ceil(q/2)} is square-zero and has dimension at least q-ceil(q/2)>=2, by strictness of the nonzero powers. So q<=3. For q=2, m=J is one-dimensional. For q=3, m^2=J; multiplication induces a scalar quadratic form on m/m^2. If its dimension is >=2, algebraic closure provides a nonzero square-zero direction outside m^2, contradiction. Thus m/m^2 has dimension one, and m is generated by a lift epsilon with epsilon^2!=0, epsilon^3=0. In both cases the nilradical annihilates J. This proves the fact, including the assertion that every nilpotent element with square zero is in J.

Apply the fact to X. Write t=t_b. For any s in S, t_s is in J and hence t*t_s=0. Thus M_b M_s=0 and

    lambda(b^9 s)=H(M_b M_s beta(v,v),beta(v,v))=0.

The equality for each fixed ground s shows b^9 annihilates S (generic linear independence of lambda's parameters over the ground field), so b^3 belongs to S0. In X this means t*v belongs to J. If t^2!=0, the nonreduced local factor is the cubic truncation and the epsilon coefficient of t is nonzero. The condition t*v in J=(epsilon^2) then forces the local scalar part of v to be zero. It follows that t*v^2=0 (all reduced-factor coordinates of t are zero), which would give M_b beta(v,v)=0, contrary to lambda(b^9)!=0. Therefore t^2=0 and t is a nonzero element of J. Since v=b^2 belongs to S, M_v=M_b^2=0. Each M_s is a scalar multiple c_s M_b, because t_s is a scalar multiple of t. For each s in S,

    c_s lambda(b^9) = lambda(s v^4)
                     = H(M_v beta(s,v),beta(v,v)) = 0.

Hence every internal M_s is zero. Then lambda(S^5)=0, by H(M_s beta(x,y),beta(z,w))=lambda(sxyzw), and on fixed ground products this gives S^5=0.

Now b^8=v^4 belongs to Ann S, which is contained in D. Choose a ground c in S with c^3=b^8, using perfectness. Since c is in S0, c^2 lies in P. Also bc belongs to S and (bc)^3=b^3 c^3=0, since b^3 belongs to S and c^3 annihilates S. Thus bc belongs to K and

    lambda(b^9)=lambda(b c^3)=H(c^2,bc)=0,

contradiction. This proves Theorem E. The same final pairing shows, more generally, that in the slack-one nonzero-action case every ambient b with b^3 in S annihilates Ann S, whether or not b^2 belongs to S.

For the consequence, retain the notation of Section 6. If dim A<3r, take S=F^{-1}(ker(F|R)), an ideal of codimension one. Its image D has square zero and dimension r-1, and dim S<=3(r-1)+1. Pick ground b in A with b^3 outside ker(F|R); then b^9!=0 and b^2 belongs to S since b^6 belongs to R^2 subset ker(F|R). Theorem E is contradictory. Thus d>=3r, closing this rank-two non-cube-zero-image subcase at all image ranks. No assumption on grading, generating rank, or regular multiplication pencils is needed.

Remaining s=2 cases include cube-zero image with no square-zero hyperplane, and R^3!=0 with (ker(F|R))^2!=0. The near-equality normalization above gives a possible method for these cases, but no claim is made here beyond the stated theorems.
