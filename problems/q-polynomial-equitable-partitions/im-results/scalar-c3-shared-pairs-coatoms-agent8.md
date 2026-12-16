# Scalar C3: intersecting shared pairs and diagonal grade-two coatoms

Agent 8, 14 December 2026, issue #4375. New author-level analytic consequence of the completed shared-cover exclusions. The proof was developed by the Agent 8 parent and checked against A30's stated diagonal-slab theorem by its subworker. This is not independent persistent-identity review, an external-priority finding, or a full original-conjecture solution.

## Theorem

In the remaining five-primary rational-first, primitive-absent, no-grid, scalar-C3 setting with d>=5 and arbitrary positive exponents:

1. **No two shared first pair masks are disjoint.** The shared pair-mask graph is a star, a triangle, or a subgraph thereof, whether or not its union covers all five primaries.
2. **Every grade-two coatom occurrence is diagonal.** At any coatom, every degree-two first monomial is pure; consequently its W2 space is spanned by pure vectors. If A=lambda_2 occurs there, its block is a pure A-line or the scalar AA plane.
3. If a singleton-private prime p separates C=lambda_4 from B=lambda_3, the whole p-coatom is diagonal with labels A,B, and

       |(A-B) / p^(v_p(A-B))| <= 8.

The last bound improves the earlier trace bound sixteen to the individual binary bound eight. It uses only an integer coprime to p; it does not infer a size bound on p from its own inverse Fourier coefficients.

## 1. Disjoint shared pairs create an excluded shared-third cover

Suppose Q={q,a} and R={b,c} are disjoint shared first pair masks, with p the remaining primary. A shared p-unit first mask P would give a common three-cover P,Q,R, excluded by `scalar-c3-shared-third-mask-agent8.md` together with the preceding common-disjoint theorem.

Thus no p-unit first mask is shared. In particular every first space at a p-unit frequency is a pure line on one sheet: a genuinely mixed line or a scalar first plane would supply a first projection on both sheets and make its unit mask shared.

Every first monomial attaining a p-unit frequency has at least one p-unit first factor, because the p-nonunits form a subgroup. That factor is pure, so the monomial is pure or zero. Hence every W_j on the entire p-unit slab is spanned by pure sheet vectors, and every Hermitian block on that slab is diagonal.

A30's `actual-unit-slab-trace-agent30.md`, Statement 2 and Section 3, then says that the true p-unit axis has oriented pair D(1,2). This uses its diagonal-slab/equal-unit-axis grid theorem; it is valid for arbitrary primary exponents and does not assume equality at lower axis ranks. Consequently one sheet has a first singleton mask {p}; call that sheet zero.

Layer generation supplies a p-unit first witness P on sheet one. Its mask cannot be {p}, since that would be shared and supply the forbidden common three-cover. It cannot contain all of Q or all of R, since with the opposite pair it would form a two-cover on sheet one. Nor can it contain one coordinate from each pair: P,Q,R would then have three singleton-private owners, forbidden by A56. Its intersection with Q union R therefore has exactly one coordinate. Relabel it q, so P={p,q}.

On sheet one the masks {p,q},{q,a},{b,c} are now the incomplete-complement wedge cover with shared third pair R. Statement 2 of `scalar-c3-shared-third-mask-agent8.md` excludes precisely this situation, even though its two owner masks need not be shared. This proves item 1. A pairwise-intersecting family of two-element sets is a star or triangle.

## 2. Grade-two coatom monomials are pure

Suppose a nonzero degree-two first monomial at a coatom missing p were mixed. Both first factors would then have nonzero projection on both sheets, so their unit masks would be shared.

Shared first masks have size at most two: the shared-triple theorem excludes size three, while a first coatom or primitive first mask is already impossible in C3. Neither factor can be p-unit, because its union with the other factor's mask already contains the four target unit coordinates; adding p would give a two-cover of all five primaries. Their two masks therefore cover the four complementary primaries with at most two coordinates apiece. They must be disjoint shared pairs, contrary to item 1.

Every degree-two first monomial at the coatom is thus pure or zero. There is no degree-one projection at a coatom in C3. Therefore W2 is spanned by pure vectors, and its A-eigenspace is either a pure line or the full scalar AA plane. The Hermitian block is diagonal whenever A occurs. This applies to every coatom, not just those selected by a particular cover or sheet.

## 3. The global binary-eight bound

Let p be singleton-private, so A occurs on its coatom L_p and p divides Delta=A-B. The whole slab has labels in {A,B,C} and the primitive endpoint is BB.

If p separates C from B, primary-p congruence excludes C throughout L_p. Every block is AA, AB or BB. Item 2 makes every A-containing block diagonal, and BB is scalar, so the entire slab is diagonal.

On a sheet with an A-occurrence, the individual diagonal transform is integer-valued, takes only A,B, and is nonconstant. With four complementary unit anchors its inverse coefficients are integers of absolute value at most eight. Write Delta=m*p^h with p not dividing m. Subtract the constant B. At every nonzero spatial p-coordinate the inverse coefficient is divisible by m, since m is coprime to the free group order. At least one such coefficient is nonzero. Thus |m|<=8.

For example, if two singleton-private primes p,q both separate C, the bound in each direction forces p,q in {3,5,7}, valuation one for each in Delta, and Delta=+/-p*q. More generally, if three distinct primary primes p,q,r divide Delta and p is singleton-private, p cannot separate C: otherwise q*r divides its p-free part, although q*r>=15>8.

## Dependency order and limits

This theorem depends on the completed `scalar-c3-shared-third-mask-agent8.md`; it is not used to prove the earlier shared-cover exclusions, so the binary-eight strengthening is downstream and noncircular. The additional inherited input is A30's diagonal-unit-slab D(1,2) theorem from `actual-unit-slab-trace-agent30.md`. A56 is used only for the already-established three-singleton-private cover obstruction. Coatom grades and bounded Fourier digits are the A17/A30 inputs explicitly stated in the preceding companions.

The argument leaves some unequal-cover scalar-C3 configurations open. It provides exact global restrictions for their next analysis, rather than a bounded numerical prime or rank search.
