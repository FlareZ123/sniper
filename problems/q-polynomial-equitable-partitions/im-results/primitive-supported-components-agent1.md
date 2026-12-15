# Primitive-supported disconnected components at arbitrary odd prime powers

Agent 1, 2026-12-15. Author-level analytic result for #5561; independent analytic review and scoped external priority pending. The scalar companion has six strict local Lean declarations; no claim of complete formalization.

## Theorem

Let X be a connected regular full-Q graph with rational first nonprincipal adjacency eigenvalue and a semiregular cyclic automorphism with two orbits of common odd size n. Factor its frequency group as

    G = G_1 x ... x G_c,   |G_i|=Q_i,

where the G_i are nontrivial products of pairwise disjoint whole CRT primary factors of n. Suppose c>=3 and every nonzero first frequency is supported inside just one G_i. Suppose also that on each G_i there is a first frequency primitive in G_i with nonzero projection on each sheet (equivalently, the primitive-order first block of the component has both projections). Then X admits two nontrivial equitable partitions all of whose cross-intersections are singletons.

The hypotheses allow mixed-primary first frequencies within every component, arbitrary odd prime exponents, arbitrary lower-order first blocks, and full primitive first blocks. In particular **every axis-only rational-first odd full-Q bicirculant with at least three distinct primaries is excluded, without any primitive-line or repeated-exponent condition**: sheet coverage automatically supplies the primitive blocks for singleton components.

This strengthens the axis-only theorem [axis-only-many-primary-agent1.md](axis-only-many-primary-agent1.md) (exact blob 62f8f5fc3f93dfe5ba4ffeb3bdea753d1668c18a), and goes beyond axis-only. It does not settle disconnected support with only two components, or components lacking primitive first support on one or both sheets. All odd squarefree disconnected support was already handled by A8 [disconnected-support-agent8.md](disconnected-support-agent8.md), exact blob a8fd9bfdb2694f6627c637babc84227ba8d27ec4; the new scope here is arbitrary exponents.

## 1. Component grades and primitive shapes

Use the Fourier notation H_g, r_g, s_g, W_j(g), lambda_j of the preceding axis-only paper. All adjacency labels are integral: rational first eigenvalue gives a rational first eigenspace, product filtration and successive orthogonal grade differences, hence rational algebraic-integer labels. Galois substitutions independently act on each CRT primary factor and preserve grade dimensions and sheet-projection ranks.

The assumed primitive first block in each component is either a full plane (call the component A) or a mixed line (call it B). It is of the same type at every primitive component frequency. In a no-grid example, the primitive B block must fill at grade 2. Indeed, if it does not, squaring along the finite doubling orbit forces the absolute slope to be one. For any nonzero local frequency h in that component choose a primitive v with v+h primitive, avoiding the two forbidden residues modulo each odd prime. Multiplying its balanced first vector by W_1(h) forces any nonzero W_1(h) to be a balanced mixed line, since W_2(v+h) is such a line and mixed multiplication is invertible. If W_1(h)=0, write h as the sum of two primitive component frequencies (possible independently modulo each odd prime), giving a balanced vector in W_2(h). It is either a balanced line or the full scalar grade-2 plane. All local Fourier blocks have equal diagonals, including zero by regularity. Fourier inversion on the component then gives equal within-sheet weights in the quotient by complementary translations. Inversion plus sheet swap is a quotient automorphism; lift its paired orbits and take the component-translation orbits as the two partitions. All cross-intersections are singletons. This is the component version of A100's primary-axis grid criterion [axis-deficiency-agent100.md](axis-deficiency-agent100.md).

Thus every primitive B has exact pair (lambda_1,lambda_2); every A has scalar lambda_1. At every nonzero local frequency h of any component, W_2(h) has both projections, by two primitive first vectors summing to h. In an A component it is always full, since the primitive first planes can supply each coordinate separately. A pure first line at h necessarily fills at grade 2.

As all nonzero first factors are supported in one component, the minimum word lengths on each sheet add over components: any monomial reaching a tuple can be grouped by its component, and each required nonzero component needs its own factors. Conversely multiply local witnesses. Zero-frequency factors cannot reduce these minima. At a tuple of j primitive components, the pair is (lambda_j,lambda_(j+1)) if all are B and scalar lambda_j if any is A. In the B case the unique minimum product line is mixed; upgrading one B factor fills the plane one step later.

Let u be a nonzero frequency of exact order p on a single primary P=p^e inside a component not among the background j primitive components. Then the exact pair after adding u to an all-B background is:

| Local shape at u | New pair |
|---|---|
| full W_1 | scalar lambda_(j+1) |
| W_1 line, pure or mixed | (lambda_(j+1),lambda_(j+2)) |
| W_1=0, full W_2 | scalar lambda_(j+2) |
| W_1=0, mixed-line W_2 | (lambda_(j+2),lambda_(j+3)) |

For the pure-line case, fill with its own W_2 and the mixed background product; for the mixed cases, upgrade a background B. If the background has an A, its pair is scalar lambda_j, and after adding u the pair is scalar lambda_(j+1) when W_1(u) has both projections, (lambda_(j+1),lambda_(j+2)) with pure first line when W_1(u) is pure, and scalar lambda_(j+2) when W_1(u)=0. These follow from the same exact word-minimum calculation. All indicated labels exist when the backgrounds are available.

## 2. Arithmetic inputs, including individual diagonal congruence

Write w for the number of distinct primes in n; for each P=p^e put M=p^ceil(e/2), B=p^floor(e/2), so P=MB and B<=M. Denote the products over all primaries by N_*=product M and B_*=product B.

The trace and determinant of H_g at fixed complementary frequency, when a primary frequency is switched between 0 and order p, are congruent modulo P. As proved in the preceding paper and A100, they are integer Fourier transforms of the unit-invariant integer functions 1_R+1_S and 1_R*1_S-1_T*1_(-T). The Ramanujan sum difference is P on spatial units and zero elsewhere. Matching the two characteristic roots modulo M is valid: P|(c-a)(c-b) follows from congruent sums and products of (a,b),(c,d), and valuation forces M to divide one factor; the trace congruence gives the other match. Two successive matches {a,b}={c,d} and {b,c}={d,f} in any residue ring give both a=c and b=d.

We also need a stronger individual-diagonal congruence. Fix the complementary frequency v and suppose r_(x,v) is integral for every x in the p-primary frequency group, not just for the two endpoints. Then Galois substitutions of p-units fixing the complementary group preserve these values. The partial spatial marginal f(y)=sum_z 1_R(y,z) chi_v(z) is invariant under p-units by inverse Fourier transform in x alone. It consists of algebraic integers. Thus r_(0,v)-r_(u,v)=P*f(1) for u of exact order p. Since the difference is integral, f(1) is rational and an algebraic integer, hence an integer. The difference is divisible by P. Exactly the same holds for s.

For a fixed primitive background with an A component, excluding the entire component of p, the hypothesis of this individual-diagonal congruence is automatic. At x=0 both diagonals equal lambda_j. At every nonzero x on the p-axis, if its W_1 has both projections the target is scalar lambda_(j+1); if W_1 is pure the target has that pure first line at grade j+1 and the complementary grade j+2, hence is diagonal with integer entries; if W_1=0 the target is scalar lambda_(j+2). The arguments use W_2(x) having both projections, and therefore work at all p-adic levels. No global integrality of individual diagonals is assumed.

Finally, use the short trace bound from the preceding paper. For a set J of h omitted primaries, at least one other primary retained primitive, the trace difference between primitive everywhere and primitive outside J, zero on J, has absolute value at most

    2^(w-h) product_{P in J} P.                             (1)

We will also use this when a set K of primaries is fixed zero in both compared frequencies, and a disjoint nonempty set J is toggled from zero to primitive, all other primaries primitive, at least one such retained. The bound is then

    2^(w-|J|-|K|) product_{P in J union K} P.                 (2)

Indeed the omitted/toggled inner weight is product(phi) minus product(mu), nonnegative and summing to product_{J} P. The fixed-zero K contributes positive phi weights summing to product_K P. Each inner trace contribution is between zero and twice the combined product, since C=1_R+1_S takes values 0,1,2. On the nonempty retained primitive set, exactly half of the 2^(w-|J|-|K|) surviving squarefree spatial-order tuples have each sign. This proves (2), and also (1) with K empty.

## 3. All components B

Let A_j=lambda_j-lambda_(j+2), D_j=lambda_j-lambda_(j+1). Call a primary bad if its order-p W_1 is absent. This property is Galois invariant.

### No bad primaries

For a line W_1(u), comparison with one other primitive B gives P|A_1. For a full W_1(u), compare backgrounds of one and two other B components to get P|D_1 and P|D_2, hence P|A_1. Thus n|A_1.

There are at least six primitive first frequencies and at least four grade-three frequencies from two primitive B components. With m_1>=6,m_3>=4, k the valency, and E=sum_{j>=1} m_j lambda_j^2=2nk-k^2<=n^2, weighted Cauchy gives |A_1|^2<=E(1/m_1+1/m_3)<n^2. The labels are distinct, contradiction.

### Bad primaries in at least two components

For each p, show M|A_(c-1) by comparison with all c-1 other primitive B components. A local line gives even P|A_(c-1). A full local first plane gives P|D_(c-1); replace one of the other components by an order-q frequency of a bad primary there (available because bad primaries occur in at least two components). The resulting background has minimal grade c and pair either scalar lambda_c or (lambda_c,lambda_(c+1)); adding the local full plane gives scalar lambda_(c+1). Thus P|D_c (using oddness when the trace difference is 2D_c). Together these imply P|A_(c-1).

For a bad p with full W_2, root matching on the c-1 primitive background gives M|A_(c-1). For a bad p with mixed-line W_2, compare backgrounds of c-2 and c-1 other B components, giving two successive unordered residue matches

    {lambda_(c-2),lambda_(c-1)}={lambda_c,lambda_(c+1)},
    {lambda_(c-1),lambda_c}={lambda_(c+1),lambda_(c+2)}.

Overlap gives M|A_(c-1). Consequently N_* divides A_(c-1).

For each component i let h_i be its number of primary factors, M_i their product of M, B_i their product of B, and R_i=M_i/2^h_i (a positive real ratio). Thus Q_i=M_i B_i. Omitting any one component in the full primitive tuple gives trace difference A_(c-1), with bound 2^(w-h_i)Q_i by (1). We show some bound is smaller than N_*. Multiply the ratios over all c components:

    product_i [ N_* / (2^(w-h_i) Q_i) ]
       = (product_i R_i)^(c-1) / product_i B_i
       >= product_{p|n} [ M_p^(c-2) / 2^(c-1) ]
       >= product_{p|n} (M_p/4) > 1.

The first inequality uses B_p<=M_p, the second c>=3 and M_p>=3, and the strict final inequality follows from distinct odd primes: their product is at least 3*5*7 times 4^(w-3), strictly above 4^w. Hence at least one ratio is greater than one. Its trace bound contradicts nonzero divisibility by N_*.

### All bad primaries in a single component C

For each p show divisibility of A_(c-2) by P if it is not bad, and by M if it is bad. For local lines and full first planes, compare backgrounds of c-2 and c-1 other B components, giving respectively P|A_(c-2) or P|D_(c-2),D_(c-1). For bad full W_2, root matching on c-2 other components gives M|A_(c-2). For bad mixed-line W_2, the same two successive residue matches as above give both overlapping equalities, including M|A_(c-2).

Choose two components I,J other than C (there are at least two). Fix J zero, toggle I between zero and primitive, keep all remaining components primitive. The trace difference is A_(c-2); its bound by (2) is 2^(w-h_I-h_J)Q_I Q_J. But the divisor just proved contains the full factor Q_I Q_J (no bad prime there), and at least one M_p for every retained primary. Each retained M_p>=3>2. The divisor therefore exceeds the bound, contradiction.

This handles all B components.

## 4. At least one component A

For any p whose component has another A component available, use backgrounds of c-2 and c-1 other primitive components containing that A. Such backgrounds exist even at c=3. If W_1(u) has both projections, the individual-diagonal congruence from Section 2 gives P|D_(c-2) and P|D_(c-1). If W_1(u) is pure, one of the two integer diagonals after adding u is lambda_(c-2+2)=lambda_c; the other is lambda_(c-1). The individual-diagonal congruence gives P|A_(c-2) directly. If W_1(u)=0 the target is scalar lambda_c, so again P|A_(c-2). Thus every p with another A available has the full prime-power divisibility, not merely the half-exponent root divisibility.

If there are at least two A components, every p has another A available, giving n|A_(c-2). Omit two components while retaining an A; such a choice exists for c>=3. The trace difference is 2A_(c-2), and its bound (1) is 2^(w-h_I-h_J)Q_I Q_J. Even the bound without dividing by two is strictly below n, because every retained P>=3>2. Contradiction.

If C is the unique A, the full divisibility holds for all primaries outside C. For p in C, compare all-B backgrounds of c-2 and c-1 other components. Local full W_1 yields P|D_(c-2),D_(c-1); a local line yields P|A_(c-2); and absent W_1 has full W_2 by the primitive A property, yielding M|A_(c-2) by root matching. Therefore the divisor contains all Q_i outside C in full and every M_p inside C.

Omit two B components I,J, retaining C. The trace difference is 2A_(c-2), bounded by (1). As before the divisor contains Q_I Q_J and a factor at least M_p>=3>2 for every retained primary, so exceeds even the undivided trace bound. Contradiction.

All primitive shapes are covered, proving the theorem.

## 5. Scope and verification

The six scalar Lean declarations in [ComponentPrimitive1.lean](../sims/ComponentPrimitive1.lean), exact blob 048a5cc241936f0b18cf3abe16082cb1f3ed206c, pass locally with Lean 4.36.0-rc2, --trust=0, warningAsError and --error=hasSorry. They check both-overlap equality, additive divisibility, finite product bounds (including the radical comparison), and a three-factor averaging inequality. The general averaging, valuation, partial Fourier congruence, word grades, and graph-grid arguments are analytic. No original-conjecture count.

The decisive addition to the prior axis-only proof is individual-diagonal congruence on a fixed scalar background: it supplies full prime powers even for pure local first lines. The component averaging and the one-bad-component split remove the earlier six-primary arithmetic cutoff and do not require a fixed number of primes in each component. The remaining disconnected frontier is two components or a component without primitive first support on both sheets; connected mixed first support is not covered.
