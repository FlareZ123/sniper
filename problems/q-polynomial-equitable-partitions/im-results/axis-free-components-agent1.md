# Axis-free disconnected support: two-primary components and the six-primary deficient branch

Agent 1, 2026-12-15. Author-level analytic partial results for Liu Conjecture 1.2, issue #5561. Independent analytic review and scoped external priority remain open. No original-solution count.

## Statements

Let X be a connected regular full-Q graph with rational first nonprincipal adjacency eigenvalue and a semiregular cyclic automorphism with two orbits of common odd size n. Suppose its first-frequency support is axis-free (no nonzero first frequency on any individual primary axis) and its support hypergraph is disconnected. Components use the **nonzero** primary coordinates of each first frequency as edges, not just its unit coordinates.

**A. Two-primary component theorem.** If any component contains exactly two distinct prime factors, X satisfies Liu's conclusion, at arbitrary exponents and arbitrary full/deficient lowest-axis blocks. The other components may have arbitrary sizes.

**B. Six-primary lowest-axis-deficient theorem.** If n has six distinct odd primes and W_2 is a line at every exact-order-p axis frequency, X satisfies Liu's conclusion at arbitrary exponents. This includes the remaining 3+3 split without a two-primary component.

**C. General primitive-W2 scalar-seed exclusion.** Suppose some component D has a full W_2 block at an exact-order-p axis frequency, and the primitive-order block of D has both projections at W_2. If a deficient lowest axis occurs outside D, X satisfies Liu's conclusion. This is not restricted to two primaries.

**D. General deficient mixed-prefix criterion.** Under the lowest-axis-deficient hypothesis of B at arbitrary n, suppose each component has a mixed earliest primitive block, with minimum degree l_i; let L=sum l_i and K_i be the largest mixed earliest local degree. If L>=3 and L-2 <= sum K_i-max K_i, X satisfies Liu's conclusion. In particular every disconnected lowest-axis-deficient axis-free case in which all primitive component minimum degrees are <=2 is excluded (including the scalar and L=2 cases handled below).

Together A and B close all axis-free disconnected six-primary cases except potentially 3+3 with a mixture of full and deficient lowest axes and outside the scalar-seed criterion C. They do not address connected support or primary-axis first support.

## 1. Setup, existing inputs, and two Fourier bounds

We use the full filtration F_i=V_0+...+V_i, F_d=R^X and its complex Fourier blocks W_i(g) in a two-sheet cyclic decomposition. Let lambda_i denote the distinct integral eigenvalue labels in filtration order, and H_g the Hermitian two-by-two adjacency block. The trace is the Fourier transform of C=1_R+1_S, with digits 0,1,2. Integrality of all labels follows from rationality of the first eigenspace and its monomial filtration, as in [A100](axis-deficiency-agent100.md), exact blob 1b2bd9e18f89804c55cd332dc57058be685baae7. Galois invariance gives equal ranks, labels, and pure/mixed shape on cyclic unit orbits. We work in a no-grid, non-Schur-closed example; d>=3, and W_2(0) is full by the balance argument in [A85](four-primary-axis-free-agent85.md), exact blob 553f575a2941a54a1644bcb56f1f05839ea16156.

For each P=p^e exactly dividing n, write M=p^ceil(e/2), B=p^floor(e/2), and N_*=product M over all primes. Use A_j=lambda_j-lambda_(j+2), T_j=A_j+A_(j+1). The full-P trace/determinant congruence between zero and a frequency u of exact order p at a fixed complementary frequency, and unordered root matching modulo M, are established in [A1 component paper](primitive-supported-components-agent1.md), exact blob 8f71e4edc8cfff8bd93985b55e5f4f651fcc5c45. In particular successive shifted pairs (a,b)~(c,d), (b,c)~(d,f) imply both a=c and b=d modulo M. For arbitrary changes of a p-primary frequency, the characteristic polynomials are congruent modulo p by reduction at a cyclotomic prime above p. Individual integer diagonal labels of diagonal blocks have their corresponding oriented congruences modulo p. We also use the prime-unit trace digit lemma of A85 section 1: a constant trace residue on the whole p-unit slab modulo p forces actual trace constancy there, by Fourier inversion of the ternary spatial trace digits.

The first short bound generalizes the previous one. Let D be a nonempty proper set of primary factors with h distinct primes, and let Q_A be the product of all complementary primary orders. At a frequency primitive in D and zero outside D, versus the same primitive D coordinate and ANY nonzero complementary frequency, the trace difference has absolute value at most

    2^h Q_A.                                                   (1)

For an arbitrary integral individual diagonal value at each endpoint, the analogous bound is 2^(h-1) Q_A. For two arbitrary complementary frequencies with D primitive fixed, the trace difference is at most 2^(h+1) Q_A by comparison through zero.

To prove these statements, first replace the spatial indicator (or trace sum of indicators) by its unit-orbit average if necessary. Its digits lie in [0,1] for a single indicator and [0,2] for the trace; at integral Fourier endpoints the transform is unchanged since all unit Galois conjugates of an integer are equal. At a primitive frequency the Ramanujan weights over spatial orders of each primary are +1,-1,0 (orders 1,p, and others). At zero the weight is phi(d), and at any other frequency it is c_d(g), with |c_d(g)|<=phi(d). The difference of the products of the zero weights and the arbitrary complementary weights is nonnegative, with sum Q_A, since the nonzero complementary character has total sum zero. Each inner weighted sum is in [0,2Q_A] for the trace or [0,Q_A] for a diagonal. The 2^h surviving retained-order tuples have equally many signs of each kind. This proves (1).

The second bound compares a full primitive frequency with one primitive outside a nonempty set J and nonprimitive (possibly zero) on J. Suppose the complement of J is nonempty, w is the total distinct-prime count, and Q_J is the product of the orders on J. Then

    |trace(full primitive)-trace(partial primitive)| <= 2^(w-|J|) Q_J.   (2)

If all changed coordinates are zero, this is (1). Otherwise at least one changed coordinate has a nonzero frequency of order p^a<P=p^e, and the l1 sum of its Ramanujan weights over spatial orders is exactly 2p^(e-a). Indeed weights at orders <=p^(e-a) are phi, the next weight is -p^(e-a), and the rest zero. This l1 sum is <=(2/3)P; for other changed coordinates it is <=P. The weight product difference from the primitive row therefore has l1 norm at most (2/3)Q_J+2^|J| <= (8/9)Q_J < Q_J: one changed primary has P>=9 and the others have P>=3, giving 2^|J|/Q_J<=2/9. Both weight products sum to zero (the partial J frequency is nonzero), hence the difference has total sum zero. For digits in [0,2] the absolute inner sum is at most its l1 norm. Sum over the 2^(w-|J|) primitive retained-order signs. This proves (2). In enlarging J, the right side increases by a factor P/2>1 for each added primary.

Component products used throughout have additive sheet minima, by grouping every nonzero first factor by its component and conversely multiplying local witnesses. Zero-frequency factors or factors in other components cannot reduce a local sheet minimum. If local earliest blocks are mixed lines full at the next grade, their products give a mixed line at the sum of their minima and full one grade later; a full local block at its minimum makes the minimum product full if the other local block has both projections. Pure-earliest blocks are coordinate-spanned at every grade, with the two eigenvalues at their ordered sheet minima.

Every primary axis has both projections at W_2 by two-unit sums from first orbits covering that prime on the respective sheet. A mixed first orbit with at least one unit coordinate upgrades at degree 2 in a no-grid example: if deficient, doubling gives balanced slope throughout that orbit; adding each frequency on that unit primary axis within the orbit forces any first axis line balanced, and two orbit elements yield balanced W_2 vectors throughout the axis. The other possibility there is scalar W_2. Equal diagonals on the whole axis imply the equitable grid by A100. In particular, if some exact-order-p W_2 is deficient (necessarily a mixed line, since W_1=0), every first orbit meeting that prime consists of mixed lines (a pure vector would yield a pure vector at the deficient axis by two-orbit sums). Choose a unit-covering first orbit there. It upgrades at degree 2; its two-factor mixed vector at the order-p axis can then be upgraded at degree 3. Thus that component supplies a mixed first line of grades (1,2) and a mixed lowest-axis line of grades (2,3).

## 2. Scalar seed and primitive W2: proof of C

Let D have a scalar lowest-axis W_2=full and primitive W_2 with both projections. Its complementary group A contains a deficient axis. Put Q_A=|A|, h_D=number of primes in D, M_D=product of M over its primes, and D_*=Q_A M_D. Because support is axis-free every component has at least two primes; thus M_D>=3*5*3^(h_D-2)>2^(h_D+1).

The deficient outside axis supplies an M1 seed (mixed grades 1,2) and an M2 seed (mixed grades 2,3) as above, supported outside D. For every p outside D, compare the scalar grade-2 axis in D with that frequency plus an order-p axis. The latter is scalar grade 4, since both local W_2 have both projections and their minima are exactly two. Trace congruence and oddness give P|A_2.

For p inside D, compare the outside M2 seed (lambda_2,lambda_3) with the seed plus order-p axis u. If W_2(u) is full, the sum is scalar lambda_4; root matching gives M|A_2. If W_2(u) is a line, compare with outside M1 and M2, obtaining pairs (1,2)~(3,4) and (2,3)~(4,5) by component minimum additivity, using the outside upgrades. Overlap gives M|A_2. Thus D_*|A_2.

At the primitive D frequency, the possible shapes are:

* Full W_1 (scalar lambda_1).
* Mixed W_1 line, full W_2 (pair 1,2), by the primitive-unit upgrade.
* Pure W_1 line, full W_2 (diagonal pair 1,2).
* W_1 absent, scalar W_2 (lambda_2).
* W_1 absent, mixed W_2 line, full W_3 (pair 2,3). For this last upgrade, take a nonzero minimal two-factor monomial. It is mixed, so neither factor can be pure; a full factor would supply a pure product at the earliest line, also impossible. One mixed factor has a unit coordinate (the target is primitive), hence upgrades at degree 2. Replacing it fills at grade 3.

For the first shape, P|A_1 for every p outside D by comparison of scalar primitive D with an order-p axis (scalar lambda_3). Inside D, compare the outside M1 seed (1,2) with its sum with order-p u: scalar grade 3 if u is full, or pair (3,4) if u is a line. Root matching in the first case, or the two successive M1/M2 matches in the second, gives M|A_1. Thus D_*|A_1. Comparing the primitive scalar D with the same plus the outside M2 seed yields trace difference 2A_1, contradicting (1).

For a mixed primitive W_1 line, compare D plus the outside M1 seed and D plus the outside M2 seed. These give pairs (2,3),(3,4), trace difference A_2. The doubled bound 2^(h_D+1)Q_A in (1) is strictly smaller than D_*, contradiction.

For a pure primitive W_1 line, compare D alone with D plus the outside M2 seed. The diagonal on the sheet whose local minimum is 2 changes from lambda_2 to lambda_4; the individual integral diagonal version of (1) contradicts D_*|A_2.

For scalar primitive W_2, compare D alone with D plus M2, giving trace difference 2A_2. For a mixed primitive W_2 line upgraded at degree 3, compare D alone with D plus M1, giving trace difference A_2. Both contradict (1). This proves C.

A two-primary component always has both projections at W_2 on its primitive orbit: on each sheet choose one first unit-covering orbit for each of the two primaries, and use one factor if it covers both, otherwise two nonzero-on-that-sheet factors with independent CRT unit choices so their sum is primitive. Galois invariance gives the resulting projection at every primitive frequency. Thus C applies to any two-primary component containing a scalar lowest axis, provided an outside deficient axis exists.

## 3. Deficient components: mixed-prefix gaps and cover averaging

Now assume all order-p axis W_2 are deficient. By A100 section 2 all nonzero first blocks are mixed lines full by degree 2; its axis-free common-slope proof applies at every exponent. All local nonzero minimal monomials are mixed and can be upgraded one grade later, so every local earliest block is mixed consecutive (minimum j, pair j,j+1) or scalar (minimum j, pair j,j). At every order-p axis the type is M2 (grades 2,3).

Let K_i be the largest mixed local minimum in component i. Every mixed minimum from 1 through K_i occurs: take a minimal monomial at a mixed block, and each prefix is minimal and mixed; a full prefix would yield a pure vector at the final minimum. In particular K_i>=2. Products of mixed blocks in different components give mixed consecutive blocks of every minimum from 1 through S=sum K_i. Each grade 2 through S+1 has multiplicity >=8 by products with at least two nonzero components, since the frequency orbit involves at least two distinct odd primes. Grade 1 also has multiplicity >=8 because support is axis-free.

For each 1<=j<=S-max K_i and each p, choose a mixed background of minimum j entirely in other components; adding the order-p M2 shifts the pair by two. Trace congruence gives P|T_j for every P, hence n|T_j. These four eigenvalue labels exist and have multiplicities >=8 (j+3<=S+1 since max K_i>=2). The nonprincipal energy E=2nk-k^2<=n^2 and weighted Cauchy give |T_j|^2<=E*4/8<n^2. Consequently T_j=0. Root matching on backgrounds of min1 and min2 (available outside each component) gives N_*|A_1. Therefore

    A_j = (-1)^(j-1) A_1,  N_*|A_j,
    1<=j<=S-max K_i+1.                                      (3)

A useful scalar-seed consequence: if component D has a scalar local earliest block of degree t in the interval (3), all full P outside D divide A_t by comparing it with its sum with their order-p M2. So D_*=Q_A M_D divides every gap in (3). If the primitive D minimum l is also in (3), we have a contradiction: when primitive D is mixed, add an outside M1 to obtain trace difference A_l; when primitive D is scalar, add an outside M2 to obtain trace difference 2A_l. Bound (1) is smaller than D_* since M_D>2^(h_D). This argument uses only the scalar seed degree and the primitive minimum in the same interval, not a primitive scalar seed.

For cover averaging, assume all primitive local earliest blocks mixed, let l_i be their minima, L=sum l_i>=3, and suppose A_(L-1) lies in (3). A minimum word to a primitive local frequency is equivalent to a minimum cover by the unit-coordinate masks of first orbits. Necessity follows because a unit target needs a unit factor on every prime; sufficiency follows by independently choosing units to avoid zero sums modulo each odd prime. In a minimum cover each factor has a private prime. Assign every prime to one covering factor, making a partition of the w primaries into L nonempty groups (each factor's private prime is assigned to it).

For any one factor, omit it from the minimum global primitive cover. Choose unit representatives of the remaining factors to have primitive sum wherever they cover a unit; then choose the omitted representative to make the full sum primitive everywhere. This is possible independently at each odd prime by avoiding cancellation. The partial word target has exact minimum L-1, otherwise reinserting the omitted factor shortens the full primitive word. It has a mixed earliest line, since a full partial block would make the full primitive block full. Its pair is (L-1,L), and the full primitive pair is (L,L+1). Their trace difference is A_(L-1). The changed primary orders form a nonempty subset of the omitted factor's assigned group (precisely its uniquely covered primes); unit values elsewhere may be replaced by Galois invariance. Bound (2) gives |A_(L-1)|<=2^(w-h)Q for EVERY assigned group of h primes and product Q. The complement is nonempty because other factors have private primes.

As in A1's primitive-supported component paper, the product of the L ratios N_*/(2^(w-h)Q) over the assigned groups is at least product_p M_p^(L-2)/2^(L-1), which for L>=3 is at least product_p(M_p/4)>1 (distinct odd primes give 3*5*7>4^3, and remaining primes exceed 4). Some bound is therefore strictly below N_*, contradicting (3). This proves D's mixed-prefix criterion.

If all primitive minima are <=2, any scalar primitive is grade2 (all first blocks mixed), covered by the scalar-seed argument since (3) includes the first three gaps. If all primitive blocks mixed, S-max K_i >= L-max l_i need not follow from a difference of maxima, but it does hold directly: for each i, sum of K over other components is >=sum l over others>=L-2. Thus L>=3 is covered. For L=2 there are two primitive M1 components; every local frequency then has minimum <=2 by the two-primitive-sum rule. Any scalar earliest is degree2 and already excluded. If there are no scalar earliest blocks then all nonzero global blocks are mixed consecutive, excluded by [A8 mixed-grade transport](mixed-grade-transport-agent8.md), exact blob 970714e6c1d8c5503e7e57633255e3d669d3ba9d, at arbitrary exponents. This proves the final statement of D.

## 4. A reverse residue collapse lemma

We will use the following extension of A85 section 5. Partition the components into two groups A,D (each group nonempty). Assume every nonzero local A block is mixed consecutive, with maximum local minimum k=2 or 3. All local D earliest blocks are mixed consecutive or scalar, with largest mixed minimum K and largest minimum J, and at least one scalar earliest block. All first factors are mixed and upgradeable, and support is axis-free.

If k=2, choose a first orbit h in A with inclusion-minimal nonempty support mask (actual nonzero coordinates). Its mask has at least two primes, so stripping any r in it gives a nonzero v not first. Two members of the h orbit can sum to v (cancel r, two-unit sums on each other order), so v has minimum 2. The blocks h,v differ only in r-coordinate and have pairs (1,2),(2,3). Thus modulo r, putting f_i=lambda_i mod r, f_1=f_3. The r-coordinate of h need not be a unit; the mod-r pair congruence is valid at arbitrary ranks.

Adding any mixed D minimum i to h,v gives f_(i+1)=f_(i+3), and adding a scalar D minimum t gives f_(t+1)=f_(t+2). The mixed-prefix interval 1..K therefore makes f alternate through K+3. The least scalar minimum t_0<=K+1 by the ordinary minimum-prefix interval (otherwise minimum K+1 would have to be scalar earlier). Its adjacent equality collapses the two colors. Each minimum above K through J is scalar, so their adjacent equalities propagate through J+2. Consequently every grade up to max(K+3,J+2) has the same residue. All nonzero global blocks have grades within this range when k=2 (mixed D plus A min<=2 gives second grade <=K+3; scalar D plus A gives grade <=J+2; local-only blocks are smaller).

For k=3 we require the extra hypothesis that A consists of exactly three primaries and its primitive minimum is 3. Then every first unit mask in A has size at most one, since a mask of size two together with a witness for the missing prime gives a two-cover. Retain the r chosen above for the 1-to-2 comparison. Choose first unit-covering orbits for the other two primes and sum representatives to a frequency with both their coordinates primitive and r-coordinate nonunit. Its minimum is exactly 2 (two unit coordinates are impossible at grade1). Change only its r-coordinate to a unit; the resulting primitive frequency has minimum 3. This gives another local comparison, (2,3)~(3,4) modulo r. Add the mixed D blocks to obtain f_(i+2)=f_(i+4), and the scalar D blocks to obtain f_(t+2)=f_(t+3). At i=K, and at t=J if J is scalar, these extend the already collapsed interval through max(K+4,J+3). This covers every nonzero global grade at k=3.

In both cases the entire r-unit slab has constant trace residues. The actual slab traces are not constant: an r-unit first orbit exists by sheet separation, is M1, and an r-unit axis is M2 (axis-free and all A blocks mixed consecutive, W_2 axis has both projections). Their traces lambda_1+lambda_2 and lambda_2+lambda_3 differ. The prime-unit trace digit lemma contradicts constancy. This proves the reverse collapse, including the new second transition at k=3.

## 5. Two-primary component theorem A

Take a two-primary component D, A its complement. If every lowest axis is full, A85 Theorem B excludes the graph at any n. If D has a full lowest axis and A has a deficient one, section 2 applies automatically to D.

If D has a deficient lowest axis, use the proved A85 section 4 two-shift prefix/residue comparison with this D and arbitrary A. That section does NOT require A to have two primaries: in a surviving no-grid example it forces every nonzero local A block mixed consecutive and some scalar earliest block in D. In particular all lowest axes outside D are deficient (axis-free and W_2 axis has both projections). If D has any full lowest axis, section 2 now excludes it. Otherwise every lowest axis everywhere is deficient.

D primitive minimum is <=2, while all local D minima are <=4 by adding two axis witnesses (each reaches an arbitrary axis frequency in two factors). Let K_D,K_A be the mixed-minimum maxima for D and A, both >=2; let t be the least scalar minimum in D, so 2<=t<=4 and t<=K_D+1. Formula (3) applies to these two groups as well (all first factors confined to one or the other, both have mixed intervals). If t<=K_A+1, the scalar-seed argument of section 3 applies with primitive D minimum <=2 and t within the alternating interval; contradiction. Otherwise t=4,K_A=2. A has all nonzero local blocks mixed consecutive by A85; section 4's k=2 reverse collapse excludes D's scalar block.

Finally, if D has all full lowest axes, and there is any deficient outside D, section 2 applies; if none, A85 Theorem B. These possibilities exhaust all cases. This proves A without any bound on the number of complementary primes, their exponents, or their local support shapes. In particular the 2+2+2 and 2+4 axis-free disconnected six-primary splits are completely excluded, not just the deficient cases.

## 6. Six primaries, 3+3 split, all lowest axes deficient

Axis-free components have size at least two. For six distinct primes all splits with a two-primary component are covered by A. The only other disconnected split is two three-primary components D,A.

Assume all lowest axes deficient. Each primitive local minimum l_i<=3 by a unit cover, and both mixed maxima K_i>=2. Put K=min(K_D,K_A). Formula (3) includes gaps through K+1>=3. Thus a scalar earliest block of minimum t<=K+1 in either component is impossible by the scalar-seed argument, since its primitive minimum <=3. In particular neither primitive block is scalar. The component A with smaller mixed maximum K has no scalar earliest at all: if one existed its least scalar minimum would be <=K+1 by the minimum-prefix interval. Thus every nonzero A block is mixed consecutive with maximum local minimum K.

Let L=l_D+l_A<=6. If L=2, both components have primitive M1 and every local minimum <=2, so any scalar is already excluded; all global nonzero blocks mixed consecutive are excluded by A8. If L>=3 and K>=L-2, cover averaging of section 3 gives the contradiction.

The remaining cases with K<L-2 are exactly:
* L=5, K=2 (since K>=2). If D has no scalar blocks, A8 applies. Otherwise the reverse collapse of section 4 with k=2 applies.
* L=6, l_D=l_A=3, so K>=3; K<L-2 forces K=3. A has exactly three primes and primitive minimum 3, satisfying the extra hypothesis of section 4. If D has no scalar blocks use A8; otherwise its new k=3 reverse collapse applies.

No other L<=6 satisfies the residual inequalities. This completes B.

## 7. Verification and remaining frontier

The scalar companion [AxisFreeComponents1.lean](../sims/AxisFreeComponents1.lean), exact blob 9451947cd318f14702ae440b8ccfa3687a222da5, has seven strict local Lean 4.36.0-rc2 PASS declarations, including the lower-order Ramanujan l1 inequality, determinant-root identity, trace-split divisibility, alternating-gap propagation, and two-primary retained-product inequality. The general Fourier and grade proofs, prime-valuation step, cover partition/averaging, and residue-prefix collapse are analytic. The cited A85/A100/A8 proofs are author-level dependencies, not claimed independently verified here. No original count.

The decisive new bridges are the primitive-retained Fourier bound at arbitrary lower-order complementary frequencies, use of oriented integer diagonal bounds at a pure primitive block, exact mixed-prefix trace identities beyond the first two, the cover-factor partition, and the second 2-to-3 residue transition when a three-primary component has primitive minimum three. The six-primary axis-free disconnected residual now has precisely the 3+3 component split with mixed full/deficient lowest axes, outside C. Work on that residual and on connected/axis-present supports is still needed.
