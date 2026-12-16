# Nonbinary even-characteristic aligned matching isolates cannot extend to a spread

Agent 28, 2026-12-01, Issue #153. Conditional structural theorem; independent review and external priority pending.

## Statement

Let q>=4 be a power of two, d>=4 even, k=2d-1, K=F_(q^d), X=ker Tr_(K/F_q), Z=K/F_q, pi:K->Z the quotient, Q=K direct sum Z and D=K direct sum X. Consider any aligned one-high matching with paired endpoints

    high: (0,z,y,e psi(z)), e=0,1;
    low a: (w,pi(aw),F_a(w)+a x+e delta_a(w),x), e=0,1,

where a ranges over K, psi:Z->X and delta_a:K->K are invertible F_q-linear maps, F_a is linear in w, and Delta_a(w,v)=Tr(w delta_a(v)) is alternating. Assume the paired endpoints and isolated graphs give the required exact cover.

**No full k-spread contains D and all isolated graphs.** Combined with the [odd-characteristic obstruction](aligned-odd-no-spread-completion-agent28.md), this excludes aligned spread extensions over every nonbinary field. The binary case q=2 is not covered. Arbitrary label dependence and nonuniform delta_a are allowed; the hypothesized spread need not be additive or symplectic.

## 1. Symmetry of every difference of missing graphs

Write A=q^d, H=q^(d-1). As in the odd-characteristic proof, a hypothetical full spread containing D and the AH-2A isolated graphs must have exactly 2A missing graphs, whose maps are denoted T:Q->D. The high fibres split them into two classes of A each with P_T=0 or P_T=psi, in the block expression

    T(w,z)=(B_T w+L_T z,C_T w+P_T z).

By the [rank-one hole theorem](aligned-local-rank-one-holes-agent28.md), at every low a their normalized restrictions are 0,I, rank-one operators c u Delta_a(.,u), and their I-translates, each exactly once. In particular the form Delta_a(w,R_(T,a)v) is symmetric: it is a bit multiple of Delta_a plus a symmetric rank-at-most-one form. The difference of any two missing maps, denoted N=(B,L;C,P), therefore has symmetric low form

    S_a(w,v)=Tr(w Bv+w L pi(av)-a w Cv-a w P pi(av)).

At a=0 this implies symmetry of Tr(w Bv). Write f=L^*:K->X, defined by Tr(w L pi(t))=Tr(t f(w)), and b(z,z')=Tr(t P z') for pi(t)=z. The skew part of S_a equals

    Tr(a[v(f(w)+Cw)-w(f(v)+Cv)])
        - (b(pi(aw),pi(av))-b(pi(av),pi(aw))).

Replacing a by scalar multiples separates the linear and quadratic terms because q>=4. Both vanish. As pi composed with multiplication by any nonzero a is onto Z, b is symmetric. Nondegeneracy of trace gives v(f(w)+Cw)=w(f(v)+Cv). Taking v=1 shows f+C is scalar multiplication into the proper subspace X, hence f+C=0.

Equip Q and D with the perfect pairing

    p((w,z),(y,x))=Tr(w y-t x),  pi(t)=z.

Thus p(u,Nv) is symmetric: the diagonal blocks are symmetric and C=-L^*. This holds for every difference of missing maps. In particular a common shear by one missing T_0 of high class P=0 makes T_0=0 and all missing maps symmetric relative to p. This shear preserves the prescribed high form and changes only the low offsets. No symmetry of the isolated graphs is asserted.

## 2. Diagonal labels and the low words

Work after this shear. For each missing T define lambda_T:Q->F_q by

    lambda_T(u)^2=p(u,Tu).

The square root is a linear functional because p(u,Tv) is symmetric in characteristic two. Two distinct missing maps cannot have the same lambda: their invertible difference would be alternating on odd-dimensional Q, impossible. Within the first high class P=0, lambda_T depends only on w. The class therefore has exactly one member for every lambda in K^*, including lambda=0 for T_0; here K^* denotes the F_q-linear dual space in this section.

Write

    G_a(w,v)=Tr(w F_a(v)), gamma_a(w)^2=G_a(w,w).

G_a is symmetric, because it is the negative of the normalized low hole form of T_0. For a general missing T let lambda_(T,a)(w)=lambda_T(w,pi(aw)). The low hole form has diagonal root gamma_a+lambda_(T,a). In characteristic two a symmetric rank-one form is uniquely determined by its diagonal root (it equals the outer square of that functional). Subtracting the form of T_0, the rank-one hole theorem now gives

    S_(T,a) = e_T(a) Delta_a
               + lambda_(T,a) tensor lambda_(T,a)
               + gamma_a wedge lambda_(T,a),                 (1)

where S_(T,a) is p restricted to E_a and T(E_a), e_T(a) in {0,1} is the difference of the two hole bits, and gamma wedge lambda means gamma tensor lambda + lambda tensor gamma. In particular e_(T_0)=0. For the first class lambda_(T,a)=lambda_T=lambda. Set

    A_lambda(a)=S_(T,a)-lambda tensor lambda.

These alternating forms depend affine-linearly on a, since P=0, and

    A_lambda(a)=e_lambda(a) Delta_a+gamma_a wedge lambda.    (2)

## 3. A large equal-word group

We show that more than q members of the first high class have identical words (e_lambda(a):a in K).

Fix t in F_q minus {0,1}. For every lambda the affine-linear form-valued map

    V_lambda(a)=A_(t lambda)(a)-t A_lambda(a)
               =(e_(t lambda)(a)-t e_lambda(a)) Delta_a

has coefficient in the four distinct scalars 0,1,t,1+t. At every a all V_lambda(a) are proportional. If all V_lambda vanish identically then every bit is zero and the assertion is immediate.

Otherwise fix a nonzero such map V. There are two possibilities.

* If the values of V are not contained in any one-dimensional linear subspace, its nonzero coordinate polynomials have gcd 1 (they are affine-linear, and a common nonconstant factor would make all proportional). All two-by-two minors of (V,V_lambda) vanish as polynomial identities: they have total degree at most two<q and vanish on the entire F_q-grid. In the fraction field this implies V_lambda is a scalar rational-function multiple of V; gcd 1 forces a polynomial multiplier, and its degree must be zero since V is nonconstant. Thus V_lambda=c_lambda V for constant scalars. At a with V(a)=0 all bits vanish. At every other a, V(a)/Delta_a is one of 1,t,1+t; this scalar determines all V_lambda(a)/Delta_a, and each coefficient determines its two bits uniquely. There are at most three nonzero bit patterns across a, so the individual words of the A labels have at most 2^3=8 possibilities. A/8>q for q>=4,d>=4.

* If V takes values in a fixed line L, then each V_lambda does too: modulo L it is affine-linear and vanishes wherever V(a)!=0, at least (1-1/q)A points, more than the A/q possible for a nonzero affine map's zero set. The line L is generated by a nonsingular alternating form because V is nonzero somewhere. At every a with any nonzero bit, one V_lambda is nonzero (use the four distinct coefficients), so Delta_a is in L. Equation (2) now gives A_lambda(a) modulo L equal to gamma_a wedge lambda modulo L for all a, even if all bits vanish. The linear map gamma -> (gamma wedge lambda modulo L)_lambda is injective: if gamma!=0 choose an independent lambda, giving rank two, which cannot lie in L whose nonzero members have rank d>=4. Hence gamma_a itself is affine-linear in a. The maps
          
          E_lambda(a)=A_lambda(a)-gamma_a wedge lambda=e_lambda(a) Delta_a
          
  are then affine-linear. Any two nonzero such maps must coincide identically. Otherwise the zero sets of E_lambda, E_mu and E_lambda-E_mu cover K but each has at most A/q points, impossible for q>=4. Therefore at most two words occur, and again one group has more than q members.

## 4. The diagonal offset must have a field-multiplication slope

Take T,U of the first class with identical words and different labels lambda,mu. Their difference N=(B,L;C,0) is invertible, C=-f where f=L^*, and f has rank d-1 because L is injective. Put nu=lambda-mu!=0. From (1),

    S_(T-U,a)=nu tensor nu+(gamma_a+mu) wedge nu.

For w,v in ker nu, this vanishes for every a. Subtract the a=0 value, and use the explicit a-linear coefficient Tr(a[v f(w)+w f(v)]) and the trace pairing. We get v f(w)=w f(v) on ker nu. Hence f there is multiplication by a scalar c!=0 (if it were zero, rank f<=1). Write nu(w)=Tr(ell w), ell!=0. Since c ker nu lies in X, c=s ell for s in F_q^*. Thus

    f(w)=s ell w+nu(w) r,   Tr(r)=s!=0.

The formula for the a-linear coefficient gives

    nu wedge (gamma_a-gamma_0-Tr(a r *))=0,

i.e. gamma_a-gamma_0-Tr(a r *) belongs to the line spanned by nu.

By Section 3 an equal-word group has more than q points, so choose three noncollinear labels and their three difference directions nu,mu,nu+mu with nu,mu independent. The corresponding adjoint blocks f add, since they are differences of matrices. In the displayed expression for f, the difference between the multiplication terms must be zero: otherwise it is invertible of rank d, whereas the correction terms have common domain factor in span{nu,mu} and sum rank at most two. This forces the three s coefficients equal. Then independence of nu,mu forces the three r vectors equal. Intersecting the two distinct functional lines from the preceding paragraph yields

    gamma_a(w)=gamma_0(w)+Tr(a r w),   Tr(r)!=0.             (3)

This argument derives the special slope, rather than assuming it for the original offsets.

## 5. Alternating lift and Desarguesian projected domains

Put Q'=Q direct sum F_q. For each symmetric missing T define the alternating bilinear form

    L_T((u,t),(v,s))=p(u,Tv)+lambda_T(u)lambda_T(v)
                    +lambda_T(u)s+t lambda_T(v).

All pairwise differences of these forms are nonsingular. To see this, for N=T-U the difference is congruent to L_N by the shear t->t+lambda_U(u). For invertible symmetric N on odd-dimensional Q, write v for the diagonal-root column and M for its matrix. L_N has matrix [[M+vv^T,v],[v^T,0]]. Solving the kernel equations with z=M^(-1)v gives u=t z and t v^T z=0. The nullity is at most one; an alternating matrix of even order has even nullity, hence nullity zero. This also proves the same statement for the invertible odd-dimensional high block psi relative to the perfect pairing of Z and X.

Restrict L_T to the d-dimensional domains

    E'_infty={(0,z,t)},  E'_a={(w,pi(aw),gamma_a(w))}.

The first high class has zero restriction to E'_infty; the second has the same fixed nonsingular alternating restriction P', by the high-block lift just proved. By (1), L_T|E'_a=e_T(a) Delta_a (in its w coordinates).

Using (3), replace the last coordinate t by t-gamma_0(w) and identify (z,t) with the unique y in K satisfying pi(y)=z and Tr(r y)=t. This is a linear isomorphism since Tr(r)!=0. In Q'=K direct sum K, the domains are now precisely the vertical d-space and E'_a={(w,aw)}. Let m_a denote field multiplication by a. A lifted alternating form with blocks (B,L;L^transpose,P') restricts to E'_a as

    N(a)=B+L m_a+(L m_a)^transpose+m_a^transpose P' m_a,    (4)

a matrix polynomial of total degree at most two in the coordinates of a. For the first high class P'=0. The second high class has P' nonsingular.

## 6. Exclusion of both cases

By (3), gamma_a is affine-linear, so all E_lambda from Section 3 are affine-linear regardless of which case was used there. The zero-set argument in Section 3 shows that all nonzero E_lambda are a single map E.

**Case 1: some E_lambda is nonzero.** For every a with E(a)!=0, Delta_a=E(a), a nonsingular alternating form. Fix any member of the second high class and use (4), for which P' is nonsingular and N(a) belongs to {0,Delta_a}.

If E takes two linearly independent values, choose an affine line a=a_0+t b on which E(a)=E_0+t E_1 with E_0,E_1 independent and b!=0. There E never vanishes, and N(a)=epsilon(t)(E_0+t E_1), epsilon(t) in {0,1}. Applying two linear coordinate functionals shows that epsilon(t) and t epsilon(t) are both polynomial functions of degree <=2. The degree of the product of t with the former polynomial is <=3<q, so the two polynomial representations agree identically. Hence epsilon has degree <=1, and its two-valued range over q>=4 makes it constant. N(a) is then affine-linear along the line, contradicting its nonzero quadratic coefficient m_b^transpose P' m_b.

Consequently E takes values in a single fixed line L. On its nonzero locus N(a) is also in L. Each coordinate of N modulo L is a polynomial of total degree <=2 vanishing at least (1-1/q)A points; the elementary finite-field polynomial zero bound (at most 2A/q zeros for a nonzero polynomial of degree <=2, by induction on the number of variables) forces it to be identically zero. Thus in (4), for every b, the coefficient of t^2 in N(tb) lies in L:

    m_b^transpose P' m_b belongs to L.

At b=1 this says P' spans L. Every nonzero field multiplier is therefore a similitude of the nondegenerate alternating form P'. Its adjoint m_b^dagger satisfies m_b^dagger m_b=c_b I for c_b in F_q^*, hence m_b^dagger=m_(c_b/b) is again a field multiplier. Adjoint restricts to an F_q-field automorphism sigma of K (the field is commutative) and is involutive, so sigma is either the identity or the degree-d/2 Frobenius. The similitude relation requires b sigma(b) in F_q for all b. For a generator of K^*, this would force q^d-1 to divide 2(q-1) or (q^(d/2)+1)(q-1), both impossible for d>=4. Contradiction.

**Case 2: every E_lambda is zero.** All lifted first-class forms have zero restriction to every E'_a and E'_infty. In (4) this implies B=P'=0 and L m_a symmetric for all a. Write the cross form L(w,y)=Tr(g(w)y); then Tr(a[v g(w)+w g(v)])=0 for every a,w,v, giving g(w)=c w. Distinct first-class forms therefore exhaust the A possibilities c in K. They form a d-dimensional linear space of alternating 2d-by-2d matrices, every nonzero member nonsingular.

No alternating matrix can have nonsingular difference from all members of such a pencil, by the [affine Pfaffian obstruction](orthogonal-sharp-cover-agent32.md), Section 3. For completeness, on the d-dimensional parameter space the Pfaffian f(c) of a translate has degree <=d, with top degree part g(c) the Pfaffian of the pencil. The polynomial g is nonzero precisely off zero. Over F_q the sum of f(c)^(q-1) equals the sum of g(c)^(q-1)=-1, since terms of degree less than d(q-1) sum to zero (each variable needs positive exponent divisible by q-1). If the translate were all nonsingular that sum would be A=0 in F_q. This contradicts -1!=0. A lifted second-class form would have precisely such nonsingular differences, impossible.

This completes the proof.

## Scope and next directions

The proof uses the actual pairwise nonsingular differences of spread graphs, the forced rank-one hole classification, and all low labels in the aligned construction. It neither assumes nor concludes a symplectic structure on the isolated graphs. The result excludes even nonlinear spread-extendible completions in every q>=4 of characteristic two. The q=2 scalar-word and polynomial arguments do not apply: the two-value range can be affine, and the rank-one proportionality identities cannot be treated as polynomials of degree<q. Binary spread extension and unrestricted non-spread-extendible matching remain open. No original-problem count increment.
