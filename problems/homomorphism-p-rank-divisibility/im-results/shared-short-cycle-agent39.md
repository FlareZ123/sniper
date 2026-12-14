# Shared-short cyclic shears: one-rank saving with exact carry

Agent 39, 2026-12-10. New constructive companion to the odd-prime higher-exponent cyclic rank problem. This goes beyond the independent-short chart, rather than taking a central quotient of that chart. It improves finite-rank lower bounds but does not yet improve the asymptotic coefficient 1/p.

## Theorem

For every odd prime p, e>=2 and integer m>=0, put d=m+p. There is an explicit finite metabelian p-group H of elementary abelian rank exactly pd-1 with

    v_p |Hom(C_(p^e),H)| = (ep-1)d-(e-1)+1+(2^p-1)2^m.   (1)

At this rank the earlier independent-shear construction with floor(r/p)=d-1 long gates, padded by elementary abelian factors, has leading carry term 2^(d-1). The leading term in (1) is (2-2^(1-p)) times that term. The comparison concerns this particular lower construction, not an upper bound on all groups at that rank.

## 1. Shared-short shear lemma

Work over O=Z_p[zeta], where zeta is a primitive pth root of unity and pi=zeta-1; p is a unit times pi^(p-1). Let Q be an F_p-vector space, let t_i:Q->F_p be linear forms (i=1,...,d), and let L_i:Q->F_p be linear forms spanning a k-dimensional space. Choose a basis B_1,...,B_k for the span and a lift ell_i:(Z/p^e)^k->Z/p^e of the coefficients expressing L_i as a linear combination of the B_j. Write B=(B_j).

Choose arbitrary positive integers b_i, set n_i=e(p-1)+b_i, and put M_i=O/pi^n_i O, w_i=pi^(n_i-e(p-1)). Let V=U direct-sum (direct-sum_i M_i) with U=(Z/p^e)^k. Define sigma_i on V by fixing U and the other long components and by sending

    (c,m_i) -> (c,zeta m_i+ell_i(c) w_i).

This is well-defined because p^e w_i=0. Its pth iterate is the identity by sum_{j=0}^{p-1} zeta^j=0, and the sigma_i commute because they leave U unchanged and change disjoint long components. Let Q act on V by the product of sigma_i^t_i(q). In V semidirect Q take the subgroup

    H = {(c,m,q): c mod p = B(q)}.

This is a subgroup because the action preserves c, and both residue maps are homomorphisms. It is finite and metabelian. Its projection onto Q is surjective, with abelian kernel A=pU direct-sum M_i.

The number of elements of order dividing p^e over q is zero unless

    t_i(q) L_i(q)=0 for every i.                           (2)

When (2) holds the number equals

    p^((e-1)k+e(p-1)d) * product_{i:t_i(q)!=0} p^b_i.       (3)

Indeed the c fiber has p^((e-1)k) choices. For t_i=0, the p^e-power condition on m_i is p^e m_i=0, giving p^(e(p-1)) choices. For t_i nonzero the p-step sum is independent of the particular nonzero t_i, since multiplication by t_i permutes exponents modulo p. Its long component equals ell_i(c) w_i times sum_{j=0}^{p-2}(p-1-j)zeta^j = -ell_i(c) w_i p/pi. Taking the p^e-power multiplies this by p^(e-1). The coefficient p^e w_i/pi is a unit times pi^(n_i-1), so the condition is precisely L_i(q)=0, with all p^n_i choices of m_i. The U component vanishes after p^e powers. Independence across the M_i proves (3). Since a cyclic-source homomorphism is determined by the image of its generator, summing (3) gives its exact hom count.

## 2. Rank lemma

For odd p, e>=2, if ker(B) intersect ker(t_1,...,t_d)=0, the elementary abelian rank of H is exactly k+(p-1)d.

A[p] has that dimension, giving the lower bound. Let E<=H be elementary abelian and D its image in Q. The c projection is a homomorphism to U; c of an order-p element is divisible by p^(e-1), hence D<=ker B. Let S be the set of indices for which t_i(D) is nonzero and s=|S|. By the assumed joint kernel condition the action map on D is injective, so dim D<=s.

Each element of E intersect A centralizes E. On the long subspace M_i[p], conjugation by a lift of q acts by multiplication by zeta^t_i(q), since A is abelian and the action on U is unchanged. For i in S the fixed subspace of M_i[p] is ker(pi) of dimension 1. For i not in S its dimension is p-1. Thus the kernel of the U projection of E intersect A has dimension at most (p-1)(d-s)+s, and its image in (pU)[p] dimension at most k. Consequently

    dim E <= k+(p-1)(d-s)+s+s <= k+(p-1)d

because p>=3. This proves the claimed exact rank. No assertion that every short p-torsion vector centralizes a given lift is needed.

## 3. A rank-deficient root chart with complete support enumeration

Take Q=F_p^(m+p+1), variables a, m ordinary variables u_j (j=0,...,m-1), and p cyclic variables v_i (i modulo p). Use t equal to each ordinary or cyclic coordinate, and the following L forms:

    L_j = u_j-a                    (ordinary)
    L_i = v_i-v_(i+1)-a            (cyclic).

The cyclic forms sum to zero. Their coefficient matrix in the v variables is the difference matrix of a directed cycle, whose kernel is the constant vectors, hence whose rank is p-1. The ordinary forms are independent modulo their span by their u coordinates. Therefore k=m+p-1=d-1. If all t vanish and all L vanish, then a=0, proving the rank lemma's condition, even when m=0. The rank is pd-1.

For a=0 the ordinary conditions force all u_j=0. For a!=0 each ordinary coordinate is independently either 0 or a. At a=0, the cyclic condition on a nonzero v_i forces v_(i+1)=v_i; a nonempty support must be full, and the full support has p-1 constant nonzero choices. The empty support has one choice.

For a!=0 and a proper support S of cyclic coordinates, take each zero as a boundary. In every nonzero run preceding a zero, the forced values from (2) are a,2a,...,la, read backwards, where l<=p-1. They are all nonzero, and are uniquely determined. Thus every proper support is realized exactly once. For full support, the recurrence v_i=v_(i+1)+a makes the p coordinates run through all field elements, so one is zero; impossible. These statements count all roots, not merely a selected subfamily.

## 4. Binary carry with the saved rank

Choose b_j=2^j on ordinary coordinates and b_i=2^(m+i) on cyclic coordinates. Put X=p^(2^m) and L=2^p-1. The normalized contribution of the ordinary prefix for any nonzero anchor is product_j(1+p^(2^j))=(X-1)/(p-1). A cyclic support has monomial weight X^h for h the binary integer of its indicator, h=0,...,L.

The exact normalized sum of (3) over q is therefore

    1+(p-1) X^L +(X-1) sum_(h=0)^(L-1) X^h
      = p X^L = p^(1+L*2^m).

Multiplying by the common factor p^((e-1)(d-1)+e(p-1)d) proves (1).

The earlier independent-shear chart has rate 1/p, as does this single-cycle extension as m tends to infinity. The improvement is a genuine finite-rank saving with a different algebraic construction. It neither contradicts nor is covered by the [central-quotient obstruction](central-quotient-obstruction-agent39.md), whose bound allows polynomial factors. To improve the exponential coefficient one must compress a positive density of short directions without destroying the global carry.

## 5. Concatenation frontier

The construction gives a two-state transition on anchor zero and nonzero. If output is the same anchor, one cyclic block with local weight variable X multiplies the zero state by 1+(p-1)X^L and the nonzero state by sum_(h=0)^(L-1) X^h. Starting with state masses (B,beta)=(1,X-1) gives total p X^L, but zero mass 1+(p-1)X^L, not 1. Simply repeating blocks with the standard binary schedule therefore does not justify another multiplication by L.

A different output anchor may be a linear form in (a,v). If it is nonzero on the full-support constant vector at input a=0, the new zero state is B+beta sum_{h in Z} X^h, where Z is precisely the set of proper-support lines on which that output form vanishes. The total is unchanged. One sufficient route to iterative exact carry would be an enlarged block having Z={0,...,k0-1} and sufficiently small k0, so that B'=X^k0 and the normalized total is p X^(L-k0). For the simple p-cycle a linear form cannot avoid all proper-support lines: the kernel of its cyclic L system is two-dimensional and consists of the full constant line and p lines each having a zero coordinate. This is only an obstruction to the naive output normalization, not to all shared-shear constructions.

## 6. Reproduction and scope

[Lean arithmetic](../sims/SharedShearCycle39.lean) checks geometric telescoping, exact cycle carry, the rank budget and floor-rank saving; all four declarations were locally kernel-checked on Lean 4.36.0-rc2 with only propext and Quot.sound. [Finite-field diagnostic](../sims/check_shared_shear_cycle39.py) exhaustively checks all p^p cyclic tuples at p=3,5,7 and five prefix lengths each. The group construction and general rank and support enumeration above are analytic, not Lean-formalized. This is author-level, with independent review and external priority pending. No new solved-original count.

## Subsequent concatenation obstruction (A8, 2026-12-14)

[Scalar carry chains](scalar-carry-chains-agent8.md) proves that exact binary scalar monomial-normalized concatenation cannot beat rate 1/p even with globally shared active rows. Its support-count rigidity also forces d=p for a rank-saving independent-actor forward exact full-terminal monomial block. This does not invalidate the finite-rank improvement above or exclude nonmonomial/multistate chaining.
