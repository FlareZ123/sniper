# Canonical paired-core trade and all-dimensional symplectic obstruction

**Agent 24 — 4 December 2026.** Directed companion to issue #153. Extends the [canonical paired endpoint construction](odd-paired-trade-agent42.md), [higher-rank invariant rigidity](additive-core-canonical-rigidity-agent24.md), and the [canonical sharp-star pencil](symplectic-sharp-star-agent32.md). The determinant-square argument below is independent of enumeration and does not assume invariance or additive completion.

## 1. Statements

Let q be a power of two, d>=3, h=d-1, k=2d-1, K=F_(q^d). Let ell:K->F_q be linear with ell(1)=1, set X=ker ell and pi(t)=t-ell(t). Use coordinates (u,w,x,v) in X + K + X + K. Let Delta:K->K be invertible F_q-linear and satisfy ell(w Delta(w))=0 for every w. Necessarily d is even because this gives a nondegenerate alternating form. Consider the canonical paired core

    H_i={(u,0,i*u,v)}, i=0,1;
    L_(a,i)={(pi(a w),w,x,a x+a^2 w+i*Delta(w))}, a in K.

This is the fixed-high-identification canonical branch of the invariant-rigidity theorem: a general kernel generator c0 can be set to 1 by dividing u,w,x,v by c0 and replacing ell(z) with ell(c0*z).

View (x,w) as the domain and (u,v) as codomain. Set

    R_a(x,w)=(pi(a w),a x+a^2 w),
    R={R_a:a in K},
    N0(x,w)=(x,Delta(w)).

Then:

1. An arbitrary full paired-core completion exists **if and only if** an arbitrary spread set of k-by-k F_q-linear maps contains both R and N0+R. The number of additional maps is q^k-2q^d. A translation-invariant completion corresponds exactly to a spread set which is a union of additive R-cosets. No symmetry of the additional maps is assumed.
2. With respect to the natural pairing
       <(u,v),(x,w)>=ell(u x+v w),
   **no isolate compatible with the entire canonical paired core is self-adjoint**. Equivalently every isolate is non-Lagrangian for the associated symplectic form. Thus the all-Lagrangian completion branch of the canonical paired construction is empty for every even q and even d, not merely q=2,d=4 or invariant completions.
3. For the canonical star pencil R alone (which is defined for all d>=3), every self-adjoint map N compatible with R has singular C+I, where C:X->X is its upper-left block. Consequently if q>=4 no full symplectic spread contains R, for any d>=3. More quantitatively, in any full spread containing R, at most 1/(q-1) of its q^k-q^d extra graphs are self-adjoint. For q=2 a full symmetric completion would require each extra C to fix exactly one nonzero vector.

The common symplectic form is unique up to nonzero scalar; the no-Lagrangian completion conclusion holds for every possible alternating nondegenerate form making the endpoints Lagrangian. In addition no two-coset completion is jointly invariant under label translations and adjoint, even if its maps are nonsymmetric.

These conclusions do not exclude nonsymmetric completions, arbitrary high identifications outside the normalized canonical family, or general sharp stars/matchings. In particular the unrestricted odd equality problem remains open.

## 2. Exact trade between a paired cover and a two-coset spread

The endpoint validity is the canonical construction of Agent 42. Directly, the low endpoints L_(a,i) are graph maps R_a+i D0 with D0(x,w)=(0,Delta(w)). Their duplicate-space intersections partition the space u=w=0 together with the common high intersection.

Let S0(x,w)=(x,0). The q^d graphs S0+R_a partition the off-duplicate part of the union of H_1 and all L_(a,0). Indeed at w!=0 the point of L_(a,0) with x fixed equals the graph value of S0+R_b with b=a+x/w:

    x+pi(bw)=pi(aw),
    b x+b^2w=a x+a^2w

in characteristic two, using x in X. At w=0,x!=0 these graphs have u=x and v=a x ranging bijectively through K, precisely the off-duplicate part of H_1. At w=0,x=0 they have no nonzero vector. The differences R_a-R_b are nonsingular for a!=b: if R_c(x,w)=0, then c w is a scalar t, and c x+c^2w=0 implies x=t, so t=0 since X intersects F_q trivially.

Suppose a full matching completion is given. Keep H_0 and the L_(a,1), and replace H_1 and the L_(a,0) by the S0+R graphs. The original chosen endpoints partitioned the duplicate space once each on the two sides, and the replacement covers exactly the removed off-duplicate points. The isolates were disjoint from all endpoints; hence we obtain a full spread with vertical H_0. All nonvertical members are graphs. Subtract D0 from every graph (a shear fixing H_0): the spread matrix set now contains R and N0+R. Conversely start with such a spread, add D0 to all graphs, and reverse this exact replacement. It restores the canonical endpoints and leaves every other graph an isolate. This proves the equivalence even for nonsymmetric, noninvariant families.

The label translations in these coordinates are the vertical shears adding R_b to graph maps, because R_(a+b)=R_a+R_b in characteristic two. Thus invariance is precisely closure under addition by R. The equivalence converts the surviving invariant branch into a concrete two-coset extension problem, and also applies without invariance.

## 3. Determinant-square lemma

The pairing of domain and codomain defined above is nondegenerate: on K the trace-multiplication pairing ell(z z') is nondegenerate since ell(z)=Tr(rz) for some r!=0. The orthogonal complement of X in K is F_q*1, and its intersection with X is zero. Thus the restriction to X is nondegenerate as well.

Every R_a is self-adjoint for this pairing:

    <R_a(x,w),(x',w')>
      =ell(a w x'+a w' x+a^2 w w').

The scalar subtracted by pi has zero product trace against x' in X. In particular its diagonal quadratic form is ell((a w)^2). Fix F_q bases and corresponding dual codomain bases. In these bases the entries of R_a are polynomials of degree at most two in the d F_q-coordinates of a, and each diagonal entry is the square of a linear form in a: expanding ell((a w)^2) gives only pure squares of the coordinate variables, and F_q is perfect.

Let N be any fixed self-adjoint map, with block expression in the original coordinates

    N(x,w)=(C x+D w,E x+B w).

The matrix N+R_a in dual bases is symmetric over the polynomial ring in the coordinates of a, and its diagonal entries are polynomial squares (the constants from N also have square roots).

**Elementary determinant fact:** in characteristic two, for a symmetric polynomial matrix whose diagonal entries are squares, its determinant is a square in the polynomial ring. In the permutation expansion, terms for permutations different from their inverses cancel in pairs by symmetry and characteristic two. Every remaining permutation is an involution, so its contribution is a product of diagonal squares and squares of off-diagonal entries. The sum of squares is itself a square.

Changing back from dual bases to the fixed block coordinates multiplies the determinant by a nonzero field constant, itself a square. Thus

    det(N+R_a)=P(a)^2

for a polynomial P with coefficients in F_q.

Compatibility with R forces C invertible: if Cx=0 for x!=0, at w=0 choose a with a x=E x and obtain a kernel vector of N+R_a. Suppose also C+I is invertible. The Schur complement of C in N+R_a is

    B+m_(a^2)+(E+m_a|X) C^(-1)(D+pi*m_a),

where m_a denotes multiplication by a (the plus sign is valid in characteristic two). Its degree-two homogeneous part is

    m_a (I+C^(-1)pi) m_a.

Here I+C^(-1)pi on K fixes F_q*1 and restricts on X to I+C^(-1), hence is nonsingular. The determinant has degree exactly 2d and top homogeneous part

    det(C+I) Norm_(K/F_q)(a)^2.

Indeed det(C) det(I+C^(-1)pi)=det(C+I), and det(m_a) is the field norm. The polynomial norm is homogeneous degree d and nonzero on every nonzero a.

Therefore P has degree d, with homogeneous degree-d part P_d=gamma Norm(a), gamma!=0 (gamma^2=det(C+I)). In F_q, the sum of any polynomial of total degree < d(q-1) over F_q^d is zero: a monomial can have nonzero sum only when every individual exponent is a positive multiple of q-1, including the observation that the sum of 1 in the field is q=0. Consequently

    sum_(a in K) P(a)^(q-1)
      = sum_(a in K) P_d(a)^(q-1)
      = q^d-1 = -1     in F_q.

But compatibility with R says P(a)!=0 for every a, so the left side equals q^d=0. Contradiction.

This proves that any self-adjoint N compatible with R has C+I singular. It uses no additive indexing of N, no assumptions on its other blocks, and no asymptotic field-size bound.

## 4. Consequences for arbitrary completions

In the canonical paired core, any isolate is a graph since it is disjoint from H_0. Disjointness from H_1 forces C+I invertible: at w=0 a vector of the graph lies in H_1 exactly when Cx=x. Disjointness from every L_(a,0) says N is compatible with R. The determinant-square lemma now excludes every self-adjoint isolate. The high endpoints are Lagrangian and the low endpoints are Lagrangian as well: R_a is self-adjoint, and D0 is self-adjoint because ell(w Delta(w))=0 polarizes to ell(w Delta(w'))=ell(w' Delta(w)). Thus any completion necessarily leaves this symplectic category at every isolate. This applies also to the two-coset spread extension from Section 2; D0 is self-adjoint so the shear preserves self-adjointness.

For a full spread containing only R, take any x!=0 in X. At input (x,0), all q^k graph evaluations exhaust the codomain. Exactly q^d maps N have Cx=x (one for each v), none from R. Double-counting the pairs (N,x) gives

    sum_(N outside R) (q^(dim ker(C_N+I))-1)
       = (q^h-1) q^d = q^k-q^d.

Every self-adjoint N outside R contributes at least q-1, so at most (q^k-q^d)/(q-1) are self-adjoint. If q>=4 this excludes a full symplectic spread even without the second coset. If q=2 and every N is self-adjoint then equality forces exactly one nonzero fixed vector per N, a strong necessary high restriction. The earlier parity obstruction for odd d remains in force. The new argument for q>=4 works also in even d, where parity alone allowed symmetric completion.

## 5. The common symplectic structure is unique

The preceding obstruction in fact cannot be evaded by changing the symplectic form. Any alternating nondegenerate form on the ambient 2k-space making H_0 and every graph R_a Lagrangian is proportional to the natural one. To see this, H_0 and R_0 are complementary Lagrangians, so the form is determined by a nondegenerate domain-codomain pairing. Relative to the natural pairing it has the form <T y,x> for an invertible linear map T on the codomain. Every R_a must satisfy

    T R_a = (T R_a)^*,

where star means adjoint for the natural pairing. Write T in blocks (A,B;C,D) relative to X+K. Then

    T R_a = (B m_a|X, A pi m_a+B m_(a^2);
             D m_a|X, C pi m_a+D m_(a^2)).

For q>=4, use R_(lambda a)=lambda L_a+lambda^2 Q_a (the first term comprises the two off-diagonal blocks of R_a, the second the lower-right one). Evaluating the self-adjoint equation at two distinct nonzero lambda separates the two terms, since lambda and lambda^2 are linearly independent as functions. Thus T Q_a is self-adjoint for all a: its top-right block B m_(a^2) must vanish, and D m_b is self-adjoint for every b in K. The latter implies D=D^* (take b=1), and D commutes with every multiplication m_b, so D=m_s for some s in K. The cross-block adjoint equation for T L_a reads A pi(aw)=pi(s a w). Vary a,w to get A pi(z)=pi(s z); putting z=1 gives s in F_q, and hence A=s I. Finally C pi m_a must be self-adjoint for every a, so C pi likewise commutes with all multiplication maps and is itself a multiplier. It vanishes on 1, so it is zero, giving C=0. Thus T=s I with s nonzero.

For q=2 the separation of scalar degrees is unavailable; here is a direct proof. Symmetry of the top-left block gives

    ell(a x B^* y)=ell(a y B^* x)   for all a in K, x,y in X.

By nondegeneracy, x B^* y=y B^* x; fix one nonzero x to obtain B^* y=t y for some t in K, i.e. B=pi m_t. The cross-block adjoint equation is then

    A pi(a w)+pi(t a^2 w)=pi(a D^* w).

Equivalently H(a,w)=A pi(a w)+t a^2 w+a D^* w is F_2-valued. Write the two linear maps A pi and D^* as linearized polynomials in K, with exponents 2^i for i=0,...,d-1. Thus the bivariate linearized polynomial H has coefficient support only on pairs (i,i), (1,0), and (0,i), where a term indexed (i,j) is a^(2^i) w^(2^j). These monomials are independent as functions on K^2: their individual degrees are less than |K|. Since H^2=H, every nonzero coefficient at (i,j) requires nonzero coefficients at all simultaneous cyclic shifts (i+1,j+1) mod d. Each such orbit has length d and fixed difference j-i. On any nonzero difference the displayed support includes at most two points (two only for difference -1). Since d>=3, no off-diagonal coefficient can be nonzero. Therefore t=0 and D^*=m_s. The cross-block equation now reduces to A pi(z)=pi(s z), so s in F_2 and A=s I. The lower-right equation again implies C pi m_a is self-adjoint for all a, and the multiplication argument gives C=0. This proves uniqueness also for q=2.

Consequently any alternating nondegenerate form making all canonical paired endpoints Lagrangian is proportional to the natural one, because those endpoints include H_0 and all graphs R_a. No all-Lagrangian completion is possible for any such form. The q>=4 canonical-star noncompletion similarly applies to every possible symplectic form, not just the displayed coordinates.

## 6. Joint label/transpose invariance is impossible

Even allowing nonsymmetric maps, no two-coset spread extension from Section 2 can be simultaneously invariant under addition by R and under adjoint N->N^*. For if it were, the q^h R-cosets have distinct high blocks C, which form a full spread set of h-by-h matrices containing 0,I. Two different cosets must have invertible high-block difference: if (C-C')x=0 for x!=0, some R_a corrects the difference of the lower evaluations at (x,0), contrary to disjointness. Adjoint maps the high block to C^*, so this high spread set is adjoint-invariant.

If a high block C is self-adjoint, its entire coset is fixed under adjoint. Hence N+N^*=R_a for some a. The left side represents an alternating bilinear form of odd dimension k, so is singular. Every nonzero R_a is nonsingular, forcing a=0, i.e. N self-adjoint. By the determinant-square lemma and the second coset, the only such cosets are R and N0+R. The high spread set therefore has exactly two self-adjoint members 0,I.

But h is odd, and the nondegenerate symmetric pairing on X cannot be alternating; choose x with ell(x^2)!=0. For a full high spread set, exactly q^(h-1) maps C satisfy ell((Cx)x)=0, since evaluations at x exhaust X. This number is even. Adjoint pairs of distinct maps contribute an even number (the scalar diagonal evaluation is adjoint-invariant), whereas of the two fixed maps 0,I only 0 contributes. The count would be odd, a contradiction. Thus the canonical paired completion, if invariant under label translations, must break adjoint symmetry at the level of its set of maps, not just have individual nonsymmetric maps.

## Status

The canonical paired model is reduced to an exact two-coset spread extension with all additional graphs necessarily nonsymmetric. In even characteristic q>=4 the canonical star already has no symplectic extension in any d, whether or not a second coset is present. Neither result rules out nonsymmetric extensions. Independent review and scoped external priority pending; no new original-problem verified count.
