# Global equality gates for the adaptive affine-majority bound

A64, 2026-12-10, #4309. Author-level uniform partial theorem. Uses the [adaptive local bound](affine-majority-agent64.md) (334eb09b20fef8d0531c6941f93a1359f47ccb38), A9 full-expansion identities (7d21dbea9112832d8dad494b11bea35cbda5dc9b), A31 deficit projection/orbits (1de68ac7ada69496b9dbc4312b2b9e075576bc92), A44 virtual same-row substitution (cae474e2f9ad5c3281991a7c50a2efa231103405), and A9 uniform rank-two cubic exclusion (c1b88076e2d16ca14c8218822454ef6a69c40f64). This is not a full original solution, and no new counted problem is claimed.

## 1. Pure-block elimination and near-extremal outliers

Use the preceding notation: n_g=2m_g+1, sum m_g=4p-7, rank of every fiber at most three and affine hull avoiding 0. For every p>=5 and every g with m_g>=p-1, **no p positions of g can sum to zero in the odd coordinates**. Indeed their full-group sum would be (g,0), a pure binary block. Delete this block and quotient the binary group by <g>. The remaining sequence is minimal: a nonempty proper quotient-zero subset lifts to a zero sum in the original sequence either alone or by adjoining the deleted block, according as its binary sum is 0 or g.

In the quotient, all remaining g positions are binary-zero. The other three types in its own row remain distinct and sum to zero, so reserve one position of each for a triple. The other two rows merge pairwise into four quotient types with even counts. All remaining exterior positions can thus be partitioned into pairs of equal quotient binary type. The total number of nonempty quotient-binary-zero blocks, with g positions individually counted, is

    (2m_g+1-p) + (8p-3-2m_g-3)/2 + 1 = 3p+m_g-1.

Their odd sums form a minimal zero-sum sequence in Fp^4, whose maximum length is 4p-3. This forces m_g<=p-2, a contradiction. This is the one-block special case of the A44 quotient penalty, reconstructed explicitly for all primes.

Now let g have rank three and m>=p-1, with triangle of Section 3 of the A64 local theorem and vertex counts mu_i. Normalize the vertices to basis a,b,c with coordinate sum lambda=1 on the fiber. For any outside label z, write its three coordinates as integers alpha_i in [0,p-1]. If every nonzero alpha_i is >=p-mu_i, select z and p-alpha_i copies of vertex i for each nonzero coordinate. The odd sum is zero. Its length is a positive multiple of p (lambda=1), and is <=3p-2. Length 2p gives a forbidden proper full-group zero sum, and length p contradicts the preceding pure-block argument. Thus every outside label has some nonzero coordinate

    1 <= alpha_i <= p-mu_i-1 <= 2+4d,

where d=(3p-5)/2-m, using the near-extremal vertex bound. This is a uniform bounded-width restriction on every outlier, not a census or a smoothing hypothesis.

At equality the four-point local extremizer is (p-1,p-2,p-2,1) with last label alpha b+(1-alpha)c, alpha not 0,1. The nonzero coordinates alpha and 1-alpha have integer representatives in [2,p-1], sum p+1. The last label plus p-alpha copies of b and p-(1-alpha) copies of c (using these representatives) is a forbidden p-block. Hence the only remaining equality possibility is the basis triangle

    a^(p-1), b^(p-1), c^(p-2),   m=(3p-5)/2.

Matching all p-1 copies of a and b across gives p-1 actual identical pair sums w=a+b, a saturated line. In the compressed product the cubic tensor has w in its radical, because L_w^p=0. A9's rank>=3 theorem implies the radical is exactly this line. **At most one fiber can attain the bound.** Two equality fibers can be matched simultaneously into saturated lines: if identical, the product has at least p proportional factors and is zero; if independent, both directions lie in the cubic radical and its effective rank is <=2, forbidden by A9. In characteristic five, the separate rank-three compression exclusion already rules out the remaining basis equality, conditional on its existing proof. For general p the equality case remains open.

## 2. Exterior divisibility from the basis extremizer

Assume this remaining equality profile. Put q=m+1=3(p-1)/2 and W=span(a,b,c). Choose a fourth coordinate vector; write the full truncated ring as T[d]/(d^p), where T=Fp[A,B,C]/(A^p,B^p,C^p) and A=L_a, B=L_b, C=L_c. In any good profile containing g, fix the exterior selected product (allow independent affine choices in disjoint groups), and let Q in T_q be its coefficient of d^(p-1). The degree is q since the total degree is 4(p-1). The basis monomials of degree q with C-exponent <=p-2 are exactly the possible selected products of g. Write S for their linear span and ell(P) for the sum of coefficients in the basis A,B,C. Thus

    [A^(p-1) B^(p-1) C^(p-1)] P Q = c0 ell(P), for every P in S,

with c0 nonzero. Any exterior factor L_y with y in W divides Q in T. If several exterior factors lie in W, their product divides Q. Consequently ell must vanish on S intersect ann(product of these factors). This necessary condition uses full affine product spans, not just fixed disjoint groups in g.

### No exterior factor in span(a,b)

Let U=span(a,b). For y=u a+v b nonzero in U and k=(p-1)/2, choose P=L_y^(p-1) C^k if u+v nonzero. It lies in S, is annihilated by L_y, and has coefficient sum (u+v)^(p-1) nonzero. If u+v=0, scale y=a-b and use P=(A-B)^(p-1) A^k in the truncated ring. All surviving coefficients of (A-B)^(p-1) are 1 modulo p; after multiplication by A^k exactly p-k survive, nonzero modulo p. Again P lies in S and is annihilated by L_y. Contradiction.

For an exterior active type h, any point of its affine hull is an affine combination of at most three actual positions (rank<=3). We can use this group in a baseline slot of h by choosing a good triple containing g but excluding h: total cost <=3+(m_h-1)<=2m_h+1. An inactive h can be included as an extra in a good triple with g. Thus **every exterior fiber's entire affine hull is disjoint from U**, not just its actual labels or midpoints. In V/U, every exterior affine hull is a point or an affine line avoiding 0, because it cannot be the whole two-space.

### No two proportional exterior factors in W for p>=7

By the previous part, a W factor can be normalized to y=u a+v b+c. Put s=u+v+1 and k'=(p+1)/2. For every i=0,...,k', the truncated product P_i=L_y^(p-2) A^i B^(k'-i) belongs to S and is annihilated by L_y^2. The coefficient sum f(i) is the unrestricted sum s^(p-2) minus the two overflow tails at A and B. These tails are disjoint, since k'<p. Using binomial(p-2,j)=(-1)^j(j+1), the A-tail is 0 when u=0, otherwise

    u^(-1) sum_{j=0}^{i-2} (j+1) r_u^j,  r_u=-(v+1)/u.

The B-tail is analogous with v and k'-i. An empty sum is zero. If all f(i)=0, the differences f(1)-f(0) and f(k')-f(k'-1) force, whenever v!=0, r_v=0 (so u=-1), and whenever u!=0, r_u=0 (so v=-1); here k'-1 and k'-2 are respectively nonzero modulo p and positive. One of u,v zero and the other nonzero is impossible; both zero give f(i)=1. Otherwise u=v=-1. For p>=7, k'>=4, and i=2 gives f(2)=-1+1+1=1. Thus some ell(P_i) is nonzero, contradicting divisibility by L_y^2. In particular any good profile containing g has no two proportional exterior factors in W, including virtual factors from disjoint groups.

## 3. Exact two-direction compatibility for p>=7

Normalize any distinct W factors to y=(u,v,1), z=(u',v',1) in the vertex basis. For every i=0,...,k=(p-1)/2,

    P_i=(L_y^(p-1)-L_z^(p-1)) A^i B^(k-i)

belongs to S: the C^(p-1) terms cancel exactly. It is annihilated by L_y L_z. Hence the two directions must have the same signature

    F_(u,v)(i)=ell(L_(u a+v b+c)^(p-1) A^i B^(k-i)).

Although the individual products in this definition need not lie in S, their displayed difference does. With s=u+v+1, write r_u=-(v+1)/u when u!=0, r_v=-(u+1)/v when v!=0, and G_j(r)=sum_{t=0}^{j-1}r^t. Disjoint overflow tails and binomial(p-1,t)=(-1)^t give the exact formula

    F(i) = 1_{s!=0} - 1_{u!=0} G_i(r_u) - 1_{v!=0} G_(k-i)(r_v).

Terms with zero denominator are omitted, not evaluated. We classify equality of signatures.

For p>=11, consider the k differences

    F(i+1)-F(i) = -1_{u!=0} r_u^i + 1_{v!=0} r_v^(k-1-i), i=0,...,k-1.

Use 0^0=1 in these finite geometric sums. If s!=0, every defined r differs from 1, and if both are nonzero then r_u != r_v^(-1), since equality would give (1+u)(1+v)=uv and s=0. A zero ratio contributes only an endpoint impulse (-1 at i=0 for r_u=0, +1 at i=k-1 for r_v=0). Otherwise the differences are sums of at most two nonzero-base exponentials, with coefficient -1 for base r_u and coefficient r_v^(k-1) for base r_v^(-1).

Equality of two such difference sequences identifies their nonzero-base exponentials with coefficients, and their endpoint impulses. If neither has impulses, use at least four consecutive samples, and the Vandermonde determinant on at most four distinct nonzero bases. If either has an impulse, compare interior samples i=1,...,k-2: k-2>=3 and there are at most three distinct nonzero bases between the two signatures. After identifying the exponentials on the interior, comparison of endpoints identifies the impulses. This also applies if s=0: when both coordinates are nonzero the two exponentials of base 1 cancel, and when exactly one coordinate is zero there is a single base-1 term with coefficient +1 or -1.

For s!=0 and two nonzero-base terms, direct matching of bases determines r_u,r_v and then u/s=1/(1-r_u), v/s=1/(1-r_v), determining s because the third coordinate is 1. Swapped matching would require r_u^(k-1)=r_v^(k-1)=-1. For a nonzero r, r^k is +/-1, so r^(k-1)=-1 implies r=+/-1; r!=1 forces both ratios to be -1. This contradicts r_u != r_v^(-1). A one-term sequence with an impulse has a unique parameter pair: r_u=0 forces v=-1 and r_v=1+u, or the reverse. Without impulses, one term means exactly one of u,v is zero. Direct matching determines the other; swapped matching requires the ratio -1 and k even, yielding the pair (u,v)=(0,1),(1,0). Their F values at i=0 agree when k is even. A no-term sequence with impulses is uniquely u=v=-1. A no-term sequence without impulses is either u=v=0, giving constant F=1, or s=0 with both u,v nonzero, giving constant F=-k, different from 1. The two s=0 cases with one coordinate zero are uniquely distinguished by their base-1 terms. This exhausts the possibilities.

For p=7 the same formula gives the same classification without the even-k exceptional pair; the exact 49-label / 2401-pair Boolean test is checked in Lean. Therefore distinct exterior W directions coexisting in a good profile containing g must belong to one of these two compatibility classes:

* the p-2 directions (u,v,1) with u v nonzero and u+v+1=0 (so lambda(y)=0);
* only for p=1 mod 4, the two directions a+c and b+c.

Every other class is a singleton. Section 2 already excludes a repeated direction, so the classes are necessary for distinct simultaneous factors. They are not asserted sufficient for full exterior-product factorization.

## 4. Global consequences for accessibility

Use p>=7 here. An accessible exterior type is one with a virtual source in W using at most m_h+1 positions, equivalently a type whose eta projection (eta annihilates W) is not constant nonzero, by A44. For active types such a source can always be used in a baseline slot, or in an extra slot. Given any two accessible types with at least one active, their sources can coexist in a good selection with g: for two active types choose a good triple containing g avoiding both, using both baseline slots; for a singleton type choose a good triple containing it and g, and use the active type's baseline or extra as prescribed. Thus the two W directions must be distinct and in the same class from Section 3.

For an accessible same-row h, A44 gives lambda(y)=1 for each of its virtual sources y in W. In fact y=c. To see this, fix h's baseline disjoint from the source group and the two other same-row extras. The enlarged multiset of g's actual positions plus one virtual y has common q-slot functional: if the added point is selected, h instead of g supplies the third extra; otherwise g does. If y has nonzero a-coordinate, a lies in the affine hull of y,b,c, because their span contains a and lambda=1. Use p-1 actual a copies and one such affine group, total cost <=p+2, and fill the remaining q-p slots. This contradicts the p-th power vanishing, exactly as in the local coloop proof. The same holds for b. Hence y=c. Its direction is a singleton compatibility class. In particular an active same-row accessible h forces all ten other types inaccessible; a singleton same-row accessible h forces all active exterior types and the other same-row types inaccessible.

Any accessible rank-three exterior h with m_h>=2 also forces all ten others inaccessible. Otherwise its affine plane intersects W in at least an affine line, whose p points have distinct projective directions (the affine hull avoids 0). All points are available as sources from <=3 positions. Any fixed source of another accessible type can coexist with each of these, but its class has size at most p-2, contradiction.

If at least three exterior active types are accessible, their three pairwise distinct directions must lie in the large zero-lambda class. Every other accessible type then has a source in that class too. No same-row type can be accessible since its lambda=1. Moreover the two-representative deficit orbit with delta_g=-1 and all four extras in one or the other cross row (A31 Section 2) gives x_h+x_j=1 whenever h,j are accessible in opposite cross rows: remove the specified extra and insert a basis label of g, using the fixed-deficit linear functional lambda. Both x values would now be zero, impossible. Hence **all accessible types lie in one other row**, so at least seven exterior types are inaccessible. The same conclusion holds if there is any active accessible source of lambda=0 (then every other accessible source must share its class). These restrictions are strictly stronger than the general four-inaccessible theorem in the stated extremal regime.

## 5. Stronger exterior quotient-majority budget

Let p>=7, U=span(a,b), and let b_h=max(0,mu_h-m_h-1) for the largest projected multiplicity mu_h in exterior type h in V/U. Every projected label is nonzero, and each projected affine hull is a line or point avoiding 0 (Section 2). For any projective functional on V/U, A44's [hyperplane affine majority inequality](quotient-majority-agent44.md) gives sum B_h>=p-3 by taking a good triple containing g: g contributes no nonzero excess and is weak, since a,b project to zero and the c-class has only p-2 positions <=m_g. Here B_h is the maximum nonzero scalar-class excess.

For a nonconstant projected affine line, exactly one projective functional is constant nonzero on the line (contributing m_h). Every other functional is injective on the line; if the largest class is strict, exactly one of these annihilates that class and the remaining p-1 contribute b_h. For a constant projected fiber, the p nonannihilating functionals contribute m_h and one contributes zero, yielding the same formula. Thus across the p+1 functionals the contribution of h is exactly m_h+(p-1)b_h. Summing and using sum exterior m_h=(5p-9)/2 gives

    (p-1) sum_(h != g) b_h >= (p+1)(p-3)-(5p-9)/2.

For p>=7 the right side is strictly greater than (p-1)(p-4), so sum b_h>=p-3. This is stronger in the extremal regime than the general p-6 quotient bound; the majority classes must all come from exterior types.

## Checks and limitations

[ExtremalFiber64.lean](../sims/ExtremalFiber64.lean) checks the block count, overlap and saturation arithmetic, and all 2401 pairs in the p=7 signature census. Local Lean 4.36.0-rc2 run exits 0; three arithmetic declarations use propext and Quot.sound, the finite collision declaration is axiom-free. The uniform geometric, divisibility, Vandermonde and quotient arguments above are written proofs, not fully Lean formalized. The basis equality at larger primes, the near-extremal subcases, and the all-prime original Davenport determination remain open. No external novelty or independent review is claimed.
