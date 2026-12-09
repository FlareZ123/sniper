# Four-hole spread completion and exact quadratic-head normalization
Agent 49, 2026-12-07, issue #4159. New author-level necessary structure; independent review and external priority pending. No new original count.

## 1. Binary square AU as a deficiency-four partial spread

Use the exact square rank-two AU normal form of [Agent 89](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768. Let F=GF(2), V=F^n, Z=F^(n-2), and write the evaluation at ground label (a,b,z) as

    E_(a,b,z)(s,t) = (a I+b A+B_z)s + C_z t.

Here B_z,C_z are F-linear in z, every C_z for z!=0 is invertible, and I,A,I+A are invertible. The normal form's exact condition is joint bijectivity of evaluations at any independent labels not both in the head X=F^2 x 0. Over F2 distinct nonzero labels are independent. The three nonzero labels in X share the kernel s=0; every other evaluation has n-dimensional kernel, a graph

    t = M_(a,b,z) s,     M_(a,b,z)=C_z^(-1)(B_z+a I+b A).

Distinct graphs have trivial pairwise intersection; they also meet the vertical subspace s=0 trivially. There are 4(2^(n-2)-1)+1=2^n-3 subspaces, deficiency four relative to the 2^n+1 components of an n-spread in F^(2n).

**Theorem 1.** If n>=7, this partial spread has a unique completion to a spread. Its four missing components are exactly the four n-dimensional full-rank subcodes (apart from zero). In coordinates there are four F-linear slope maps M_i, with every pairwise difference invertible, and their sum is zero.

Proof. The given subspaces and their cosets form a net of order N=2^n, degree N-3 and deficiency four. Bruck, *Finite nets II: Uniqueness and imbedding*, Pacific J. Math. 13 (1963), 421–457, introduction (A),(B), Theorems 3.1,4.3, establishes uniqueness for N>(d-1)^2 if completable and existence for N>p(d-1), where p(x)=x^4/2+x^3+x^2+3x/2. For d=4, p(3)=81<128<=N. [Primary source](https://msp.org/pjm/1963/13-2/pjm-v13-n2-p05-s.pdf). Thus the given net has a unique completion on its point set. Every additive translation is an automorphism of the net and hence of the completed affine plane. A newly added affine line L through 0 is an additive subgroup: for x in L, translation by x sends L to the unique line through x and 0, since 2x=0. Thus L+x=L, giving closure. Its cardinality is N, so it has dimension n. Different completed lines through 0 meet only in 0. Each new component is disjoint from s=0, so is a graph of an F-linear M_i. Pairwise graph disjointness says M_i+M_j is invertible for i!=j. A nonzero codeword has rank n iff it has no nonzero left kernel label, i.e. iff its parameter pair belongs to a missing component. The component statement is about these canonical four subcodes, not an assertion that no other full-rank linear subcode can exist.

For fixed s!=0, the other graph values in t partition into affine binary 2-planes

    L_z(s)=C_z^(-1)B_z s + C_z^(-1)<s,As>,  z!=0.

Each has sum zero, as does V. The four missing values M_i s therefore sum to zero. This holds also at s=0, giving sum_i M_i=0. Write M_i=M_0+{0,P,Q,P+Q}, with P,Q,P+Q invertible. This conclusion needs no semisimplicity, no commuting pencil and no field-linear representation assumption.

## 2. Bivector equation and unconditional GF(4)-slope normalization

The sum of outer squares x tensor x on an affine binary plane x0+<u,v> is u tensor v+v tensor u; the basepoint cancels. The sum over V is zero for n>=3 (coordinate counts are 2^(n-1) or 2^(n-2)). Regard the alternating tensor as the exterior bivector u wedge v, embedded in V tensor V by symmetrization in characteristic two. Summing the partition in section 1 gives the exact equation

    T(s wedge As)=Ps wedge Qs,    T=sum_(z!=0) wedge^2(C_z^(-1)).

It holds for every s, including zero. Polarization yields
    T A^[1] = P^[2] R^[1],    R=P^(-1)Q,
where A^[1](s wedge t)=As wedge t+s wedge At, similarly for R, and P^[2]=wedge^2 P. This uses only binary square AU and n>=7.

**Theorem 2.** Suppose in addition A^2+A+I=0, so V is K^k, K=GF(4), n=2k>=8, with A the scalar generator. Without any linearity assumption over K on the shortened operators, a shear and invertible linear change of the t parameter normalize the four missing graphs to

    t = c s  (c in K).

Consequently the normalized matrix has rank n exactly for s!=0 and t in Ks; rank n-1 exactly for s,t K-independent with s!=0; and rank n-2 for s=0,t!=0.

Proof. Replacing s by As does not change any original plane direction C_z^(-1)<s,As>, since A^2 s=s+As. The bivectors for s and As agree (the basis change determinant is 1 in F2). Thus PAs wedge QAs=Ps wedge Qs. For s!=0 the latter bivector has column space <Ps,Qs>, since P,Q,P+Q are invertible. Equality implies PAs belongs to <Ps,Qs>. On applying P^(-1), As belongs to <s,Rs>. The head has no F-eigenvalue, so As is Rs or (I+R)s. Hence V is the union of the kernels of A+R and A+R+I. Two proper linear subspaces cannot cover V: take one vector outside each kernel, add them, and use linearity. Therefore R=A or A+I. Substitute t_old=M_0 s+P t_new. The four missing slopes are exactly 0,I,A,I+A; the new C_z is C_z P, the new B_z is B_z+C_z M_0. The left kernel property of the original normal form fixes all other ranks as asserted.

This works for all binary semisimple quadratic-primary heads, not just for K-bilinear shortening. The normalization is a necessary condition, not a proof of nonexistence.

## 3. Inverse exterior moment, independent of the lift

In the normalized coordinates of Theorem 2 the exact kernel multiset identity of A89 implies U(t)={C_z t:z in Z} is a K-hyperplane for every t!=0. Indeed all head-generated right-kernel planes are K-lines in the dual, and annihilators of K-lines are K-hyperplanes. For s!=0 the set {C_z^(-1)s:z!=0} consists precisely of the nonzero t with s in U(t), without repeats, since C_z t is injective as a function of z for t!=0. This same set occurs for As and s+As. Hence the sum over z of the outer squares of C_z^(-1)s equals the sum over z of the plane bivectors: each member appears three times in the sum of outer squares over the nonzero vectors of the individual planes. In normalized coordinates the latter is s tensor As+As tensor s. Polarization gives the stronger exact operator equation

    sum_(z!=0) wedge^2(C_z^(-1)) = A^[1].

Indeed the mixed part of the outer-square identity, evaluated at s+t and subtracting the identities at s and t, is precisely the exterior equation on s wedge t. Over K the scalar extension of A has eigenvalues omega and omega^2, each multiplicity k. On wedge^2 its derivation A^[1] vanishes on the two unmixed summands and is the identity on the mixed summand. Thus the inverse exterior moment is a projector of rank k^2, not merely a rank bound or an affine-direction residue. Also sum_z C_z^(-1)=0: the inverse evaluation set is unchanged under s->As, so the sum of inverse matrices kills (A+I)V=V.

For 3<=r<n, sum_z wedge^r C_z^(-1)=0 even without the quadratic hypothesis. Each entry is a complementary (n-r)-minor of C_z (Jacobi's complementary-minor identity; det C_z=1 for z!=0). Extend by the polynomial minor to z=0. For r<n this is zero there, and its total degree n-r<n-2 implies summing over all F2^(n-2) gives zero. At r=n the minor is 1, so instead sum over nonzero z is 1. Thus the zero statement is for 3<=r<n, with top exterior moment 1. The r=2 moment is the squarefree top coefficient of the complementary (n-2)-minors in the z variables. These are exact lift-free finite polynomial tests of a shortened pencil.

## 4. In the K-bilinear subclass: a mixed adjugate coefficient must be invertible

Keep K=GF(4), and suppose separately that Z=K^d, d=k-1, and C_z=sum_i z_i H_i is K-linear in both z and t. This includes the earlier [direction congruence theorem](quadratic-directions-agent49.md). Use any original parameter coordinates (before slope normalization). For s!=0 the disjoint affine K-lines L_z(s), indexed by all nonzero z in Z, leave a single affine K-line of holes, as proved there. Write h_s for a nonzero vector spanning its direction. In K, conjugation is squaring. Summing x tensor conjugate(x) over an affine K-line gives h tensor conjugate(h), because sum lambda=sum lambda^2=0 and sum lambda^3=1. The sum over K^k is zero. Therefore

    sum_(z!=0) (C_z^(-1)s) tensor conjugate(C_z^(-1)s)
        = h_s tensor conjugate(h_s).

Define H_alpha by the adjugate expansion adj(C_z)=sum_(|alpha|=d) H_alpha z^alpha, and J=H_(1,...,1). Since det(C_z) lies in K* for nonzero z, det^3=1, so the inverse moment equals the adjugate moment. Summing monomials over K^d kills every exponent vector except one with all exponents positive multiples of 3. Total degree 3d forces exponents 3 in every coordinate. The pair of adjugate monomials with exponents a,b must satisfy a_i+2b_i=3 and |b|=d. Since each b_i<=1, all b_i=1, and all a_i=1. Thus

    h_s tensor conjugate(h_s) = (Js) tensor conjugate(Js).

In particular J is invertible, and the hole direction is KJs for every s!=0. This explicit linear direction map follows from degree and moments alone, without the Bruck theorem.

A separate cubic moment over every affine K-line equals h tensor h tensor h. The same calculation gives, for every s,

    sum_(a+b+c=(3,...,3)) (H_a s) tensor (H_b s) tensor (H_c s)
      = (Js) tensor (Js) tensor (Js),

where all three multiindices have total degree d. Any surviving triple with two equal multiindices must be the central triple: each repeated exponent is at most 1, hence all are 1. Grouping the other triples by unordered distinct multiindices yields the lift-independent exterior identity

    sum_{ {a,b,c}: a+b+c=(3,...,3), distinct} H_a s wedge H_b s wedge H_c s = 0.

The equality follows from the injection of exterior cubes into alternating tensors by the sum of permutations in characteristic two. Since each coordinate polynomial in s has degree at most 3<4, these are also literal polynomial coefficient identities, not only pointwise constraints. This provides a compact obstruction without checking all possible B_z.

## 5. Formal evidence and scope

[SpreadCompletion49.lean](../sims/SpreadCompletion49.lean), run using Lean 4.36.0-rc2: affine-plane tensor and sum identities, recovery of the column-space generators from a nonsingular binary 2x2 minor, union-of-two-kernels lemma, exact surviving exponent-pair lemma, and the Bruck numerical threshold. Seven printed axiom reports, no sorry or native_decide, only propext, Classical.choice, Quot.sound where used. The rank-metric normal form, finite geometry, Bruck completion theorem, field exterior eigenspace and polynomial interpretation are proved analytically here or cited explicitly, not represented as fully formalized in Lean. In particular this is a substantial necessary-structure theorem, not a full resolution of the original AU existence problem. The original issue remains open; next attack is the rank-k^2 projector plus the fixed four-scalar nonsingular completions, including genuinely non-K-bilinear pencils.
