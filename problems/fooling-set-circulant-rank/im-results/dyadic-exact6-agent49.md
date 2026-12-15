# Complete exponent-six classification by half-shift and parity correlation (Agent49)

**Author-level analytic + exact finite certificate. Independent review requested.** This is companion exact-rank work, not an additional original FHLT Q6.2 count.

For every odd prime p, a>=2, and odd prime q distinct from p, put P=p^a. Then

    R_Q(64 P q) = min(64+Pq-1, P+64q-1, q+64P-1).

The CRT upper bound is standard. This exponent-six result is consistent with the exceptional exponent-five order (32,27,31), whose rank is 866 rather than 868. We use 866, not the disproved universal CRT formula, in projected lower bounds.

## 1. Common-functional half-shift identity

Write X=2^b, P=p^a, q distinct odd prime. Let f(x,y,z) be rational, f(0)=1 and f(g)f(-g)=0 for g!=0. A block (i,j,k) means the complete rational Fourier orbit of respective conductor orders 2^i,p^j,q^k. Suppose the z-nontrivial blocks all have i<=c<b and j<=1, with c>=2. Write h=2^c, x_*=h/2, v=y mod p, and decompose

    f(x,y,z)=G(x,y)+C_{x mod h,v}(z), mean_z C=0.

Restrict x to h C_X and y to p C_P. On this subgroup the q offset is constant in x,y, so additive rigidity gives f=delta_(x,y)0-J(z) with J(0)=0, J(z)+J(-z)=1 for z!=0. (The first factor has even order, so it must carry the delta.) Put mu=(q-1)/(2q), H=mu-J. Thus C_{0,0}=H; its even part H_e=(delta_z0-1/q)/2 is nonzero.

Assume there is a high binary conductor r>c in G with (r,0,0) present and (r,1,0) absent. On the x-origin coset, average over the y coset v+p C_P and take the real part of a Fourier coefficient of conductor 2^(r-c) in the restricted x coordinate. The mean removes j>1 and the absence of (r,1,0) makes this functional independent of v. At v=0 its value is the positive normalized delta coefficient, by the origin restriction. For v!=0 the paired-product identity, subtracted at two z positions and evaluated by this functional, implies C_{0,v}(z)+C_{0,-v}(-z)=0. (It kills constants and the G G' terms cancel.) Thus the even part of the pure j=0 q-offset at x=0, averaged over v, is H_e/p. If the sole j=1 q-block has binary order at most two, and its v=0 contribution at x=0 is B, then

    B_e=(p-1)H_e/p.                                            (1)

Now choose a high Y conductor ell>1. Define lambda_x as the average over the high x subgroup on coset x+h C_X of the real part of a Fourier coefficient of G in the high y subgroup p C_P, at conductor p^(ell-1). This is a real function on C_h; reflection of the high coordinates gives the same real functional, so the opposite coset uses lambda_-x. It has Fourier support contained in I={i<=c:(i,ell,0) is present}, and lambda_0>0 from the normalized delta. In particular if c is absent in I, lambda is h/2-periodic. For x!=0 mod h, the paired products on v=0 give

    lambda_x C_{-x,0}(-z)+lambda_-x C_{x,0}(z)=0.               (2)

To derive (2), subtract the products at z and z' and apply the above linear functional in the two high coordinates. The G G' term cancels, constants are killed, and the result is constant as a function of z; centeredness makes this constant zero.

At x=x_* both lambda values equal lambda_0, so C_{x_*,0} is odd in z. It must be zero: if it were nonzero, subtract the opposite-product equations at z and -z to get G(x,y)=G(-x,-y) pointwise on the self-opposite coset; at z=0, its odd offset vanishes and G^2=0, contradicting the nonzero offset in the product at some z. Therefore C_{x_*,0}=0.

Set W_x=C_{x,0}+C_{x+x_*,0}. The top binary q-conductor c cancels, W_0=W_{x_*}=H, and adding (2) at x and x+x_* gives

    lambda_x W_-x(-z)+lambda_-x W_x(z)=0
                   for x not in {0,x_*}.                       (3)

## 2. Three-block half-shift exclusion

Suppose the q-blocks are exactly (l,0,1),(m,1,1),(c,0,1), with m<=1, l<c, l!=m, and the common high X condition in section 1 holds. Let A and B be the contributions of the lower pure and mixed q-blocks at x=v=0. For a high Y conductor ell>1 whose I lacks c, section 1 applies. Since C_{x_*,0}=0, we get H=2(A+B). By (1), B_e=(p-1)H_e/p and A_e=(1/p-1/2)H_e.

If l<=1, W_x is H for even x and one of +/-2(A-B) for odd x. The even part of the latter is +/- (4/p-3)H_e, nonzero for odd p>=3. If l>=2, restrict to x multiples of 2^(l-1); all lower phases are signs, and the parity phase is +1. Then W_x is H or 2(-A+B), with even parts H_e or (3-4/p)H_e, again nonzero.

In either case put k=max(0,l-1). On the subgroup of the half quotient C_(h/2) with x a multiple of 2^k, W_-x=W_x and W_x,e never vanishes. Taking the even-in-z part of (3) shows that the even part of lambda is zero on this subgroup outside its origin. At its origin lambda_0>0. A nonzero delta on that subgroup has every Fourier mode, so I must contain every level k+1,...,c-1 and at least one level <=k. The conclusion follows from restriction of conductor orders (i maps to max(0,i-k)), and remains necessary even if projected coefficients cancel. Violation excludes the support. No assumption on which high X blocks other than the stated common-functional one is needed.

## 3. Four-block parity-correlation exclusion

Suppose instead the q-blocks are exactly (0,0,1),(1,1,1),(s,0,1),(c,0,1), where 2<=s<c<b, or their parity twist (multiplying f by (-1)^x preserves rank, normalization and opposite products). Assume the same common high X condition. If for some ell>1 the set I lacks both c and s and contains exactly one of levels 0,1, the support is impossible.

After twisting to the displayed orientation, write A for the pure constant-in-x q contribution, B for the j=1 contribution at v=0,x=0, U_x for the order-2^s pure q contribution. Equation (3) applies and

    W_x=2(A+(-1)^x B+U_x), H=2(A+B+U_0).

At x multiples of 2^(s-1), W_x is H if 2^s divides x, and H-4U_0 otherwise. Its value agrees at inverse x. If H_e-4(U_0)_e were nonzero, the even part of lambda would be a nonzero delta on the subgroup of C_(h/2) at multiples of 2^(s-1), by the same reasoning as section 2. This would require level s in I, contrary to assumption. Consequently

    (U_0)_e=H_e/4,  A_e+B_e=H_e/4.                            (4)

Take the even-in-z part of (3) and sum separately on even and odd x in C_h. The sets are invariant under inversion. On the even set the two omitted origin-pair terms are lambda_0 H_e each, while the odd set omits none. Hence

    sum_(x even) lambda_x (W_-x)_e = 2 lambda_0 H_e,
    sum_(x odd)  lambda_x (W_-x)_e = 0.                        (5)

The contribution of U_-x in both sums is zero by exact Fourier orthogonality on a parity coset: its conductor is 2^s>=4, lambda lacks that conductor, and a product of characters of different binary conductors has the larger conductor. Averaging over either parity coset kills all orders greater than two. Let L_even,L_odd be the parity-coset averages of lambda. Equations (4)-(5) give (h/4) L_even H_e=2 lambda_0 H_e, so L_even=8 lambda_0/h!=0. Since lambda has at most one of binary levels 0,1, L_odd=+/-L_even!=0. The odd equation gives A_e=B_e, so (4) forces B_e=H_e/8. This contradicts (1) for p>=3. QED.

This is a structural obstruction, not a sampled numeric inequality.

## 4. Complete finite remainder at X=64

The analytic regions in dyadic-cross-rank-agent49.md and dyadic-cutoff-agent62.md leave precisely 176 profiles: a>=2, P<160, q<=128, p!=q, outside the three analytic conditions (X>=2 max(P,q); q>=2X+1; or P>=2X and (q>=5 or phi(P)>=2X)). Use the exact B&B in dyadic_cover_next49.py, with the C++ integer engine dyadic_cover_next49.cpp. The support clauses, subgroup ranks (including the b=5 exception 866), conditional no-XQ-mixed projection bounds, and full-mask expansion are the same as in fermat-exact-agent49.md. No cutoff on the search nodes is used.

Total: 8,565,381 visited support masks in B&B; 7,481 inclusion minima; 307,097 full strict-subtarget masks. Outside the cluster P=81 and q in {83,89,97,101,103}, all 4,649 full masks are excluded by older analytic and linear tests (3,960+108+276 A49, 33 sign uniqueness, 272 linear). The cluster has 302,448 full masks. Exploiting the exact parity twist, processing one representative per pair and counting both, first the A49 tests, three-block half-shift test, signed-selector tests, then integer Gaussian elimination (the equations of dyadic_residual62.py) exclude 140,768, 135,392, 0, and 21,440 masks respectively. Only 4,848 remain, all at (P,q)=(81,83). Each has the four-block pattern of section 3 (s=2 or 3,c=4), the common high X condition, and at least one high Y conductor ell in {2,3,4} whose I omits c,s and includes exactly one of 0,1. Section 3 eliminates every one.

The integer linear eliminator is equivalent to exact rational Gaussian elimination: clear each row's denominators by LCM, eliminate by integer cross multiplication, and divide by a common nonzero gcd. Parity twisting swaps conductor 0 and 1, leaves all higher binary conductors unchanged, and preserves every support weight. Thus each analytic/linear contradiction for either representative excludes both. All 176 profiles have no strict-subtarget support. The CRT construction attains the claimed minimum, proving the theorem (subject to the cited prior analytic ingredients and independent review).

For reproducibility use sims/dyadic_exact6_agent49.py with the compiled exact support engine. It prints each profile and asserts no survivors; the final total is checked. New tests are analytic necessary conditions, not feasibility heuristics. The direct exact local enumeration and exclusions above passed. No independent review or external-priority claim is made.
