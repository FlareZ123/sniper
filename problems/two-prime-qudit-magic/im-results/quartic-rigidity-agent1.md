# Quartic rigidity and a uniform gap for genuinely quartic phases

Agent 1, 2026-12-06. Author proof; independent review and scoped priority pending. Companion to [cubic classification](flat-cubic-classification-agent1.md). This is not a solution to the unrestricted magic conjecture.

Let p be any prime, V=F_p^2, D=p^2, P:V->R/Z an additive-degree <=4 phase, and psi(x)=D^(-1/2)exp(2 pi i P(x)). Let S=sum |<psi|X_s Z_b|psi>|^4. Write T4(s,t,u,v) for the constant fourth derivative in F_p, symmetric and multilinear by the difference identity.

## Quadratic Gauss sum criterion and exact excess

For a degree <=2 phase Q on V, its second derivative is a symmetric bilinear form B in F_p (after the usual identification of p-torsion in R/Z). For r in rad B, Delta_r Q is constant, and chi_Q(r)=exp(2 pi i Delta_r Q(0)) is an additive character of rad B. Then
    |E_x exp(2 pi i Q(x))|^2
      = E_r E_x exp(2 pi i Delta_r Q(x))
      = (1/D) sum_(r in rad B) chi_Q(r)
      = p^(-rank B) if chi_Q is trivial, otherwise 0.
The derivation does not assume an ordinary polynomial or odd characteristic.

Take Q=Delta_s Delta_t P, B=T4(s,t,-,-). The flat autocorrelation identity yields
    S = 2-1/D + (1/D) sum_(s,t !=0) G(s,t),
where G(s,t) is the displayed squared character average, hence either 0 or p^(-rank B). In particular all rank-two pairs give a positive contribution 1/D to the sum. This is an exact formula for any degree <=4 phase including nonclassical phases.

## Tensor lemma

A linear subspace of symmetric 2x2 matrices all of rank <=1 has dimension <=1: a rank-one symmetric matrix is a nonzero scalar times l l^T; the sum of two such matrices with independent l has nonzero determinant (choose coordinates l1,l2). This holds in characteristic two also.

For a nonzero symmetric cubic tensor C, if every contraction C(t,-,-) is singular then the contraction image has dimension <=1, hence C is scalar times l^tensor3 by symmetry. Proof: write C(t,u,v)=m(t)l(u)l(v); symmetry implies m proportional to l by selecting v with l(v)!=0. Conversely such pure cubic tensors have singular contractions.

Now suppose T4!=0 and every mixed contraction T4(s,t,-,-) is singular. For each s, the cubic contraction T4(s,-,-,-) is zero or a scalar times a pure cube. A linear subspace of symmetric cubic tensors whose nonzero members are pure cubes has dimension <=1: two pure cubes on independent linear forms have sum of contraction rank two (take dual basis), so their sum cannot be a pure cube. Symmetry now forces T4=alpha l^tensor4, alpha!=0. Also, if T4 has a nonzero vector in its first-slot kernel, it factors through the corresponding one-dimensional quotient in every slot, so is a pure fourth tensor. This exhausts the all-singular alternative.

## Equality implies degree <=3

If S=2-1/D, every mixed contraction must be singular. If T4!=0 it is therefore alpha l^tensor4. Choose basis e,r with l(e)=1, l(r)=0. Since the fourth derivative with r vanishes, Delta_r P has degree <=2. Its bilinear second derivative M(s,t)=Delta_s Delta_t Delta_r P is a symmetric form in F_p independent of x. For s,t with l(s)l(t)!=0, the rank-one mixed contraction has radical span(r); its Gauss sum vanishes exactly when M(s,t)!=0.

Write M in the basis e,r as [[B,C],[C,E]]. Taking s=e+u r, t=e+v r, equality requires B+C(u+v)+Euv!=0 for every u,v in F_p. If for some u the coefficient C+Eu of v is nonzero, one can choose v to make this expression zero. Thus C=E=0 and B!=0. But for s=t=r the mixed contraction is zero and the linear derivative of Q=Delta_r^2 P at every direction x equals M(r,x)=0. Hence Q is constant and G(r,r)=1, contradiction. Thus T4=0, equivalent to degree <=3. The classification of all equality rays within additive degree <=4 is exactly the cubic classification.

## Quantitative gap for every genuinely quartic phase

We prove the stronger bound
    S >= 2-1/p^2 + (1-1/p)^4
whenever T4!=0. 

Case I: T4 is not a pure fourth tensor. It has no first-slot kernel. The projective lines s for which C_s=T4(s,-,-,-) is a pure cube number at most two: the projectivized image of s is a projective line, and no three distinct pure cubes on distinct linear-form lines are collinear. Indeed two independent pure cubes sum with both coefficients nonzero to a contraction-rank-two tensor. Distinct s give distinct cubic tensor lines by injectivity. There are p+1 projective directions s, hence at least p-1 for which the determinant of C_s(t,-,-) is a nonzero binary quadratic in t. Such a polynomial has at most two projective roots, including at p=2 (a nonzero homogeneous quadratic cannot vanish at three distinct projective points). Thus there are at least p-1 nonsingular projective t for each of those s. Scaling both directions by arbitrary nonzero scalars gives at least (p-1)^4 ordered vector pairs of rank two. Each contributes 1/D^2 to S excess, giving the bound.

Case II: T4=alpha l^tensor4. Use the same basis e,r and M as above. For both s,t outside span(r), write s=a(e+u r),t=b(e+v r), a,b!=0. Let z be the number of ordered (u,v) in F_p^2 with B+C(u+v)+Euv=0. The number of rank-one pairs with trivial radical character is (p-1)^2 z, contributing (p-1)^2 z/p^3 to the excess. For pairs with at least one vertical direction, mixed rank is zero; the character is trivial precisely when the other direction is in ker M. Count these pairs as N0, contributing N0/p^2.

If E!=0 and det M!=0, z=p-1, N0=0. If E=0 and C!=0, det M!=0, z=p, N0=0. If E!=0 and det M=0, z=2p-1 (factor the polynomial), and ker M is a nonvertical line, so N0=2(p-1)^2. If E=C=0,B!=0, z=0, ker M vertical, so N0=(p-1)^2. If M=0, z=p^2 and N0=2(p-1)(p^2-1)-(p-1)^2. In all cases the excess is at least (p-1)^3/p^3, which is at least (p-1)^4/p^4. The enumeration holds even if some M are not integrable in small characteristic; restricting to integrable M cannot weaken the bound.

This proves both rigidity and uniform positive separation. The gap bound is not asserted sharp in general. For odd primes the pure-fourth case with E!=0,det M!=0 realizes its stated case-specific lower bound: an integrable univariate quartic gives T4=alpha l^4, and adding cubic phases realizes any M, by the cubic integration theorem. For p=3 a univariate degree-four phase is [u]^2/9; direct differences give nonzero constant fourth difference. For p>=5 use u^4/p. The unrestricted global conjecture and equality classification without a degree constraint remain open.
