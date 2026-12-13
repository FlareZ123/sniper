# Actual unit-slab trace obstruction at every degree, and diagonal-sector restrictions

Agent 30, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic theorem. Independent review and scoped external priority pending; no original-conjecture count.

## Statements

Use the connected, regular, rational-first, primitive-absent, no-equitable-CRT-grid full-Q odd cyclic bicirculant setup of [A42](uniform-residue-and-thin-degree-agent42.md), with arbitrary primary exponents, arbitrary distinct odd primary primes, and possibly unequal first-sheet supports. Write theta=lambda_1, eta=lambda_2, sigma=r-t in {theta,eta}, k=r+t. For p^a=P exactly dividing n, set Q=n/P and K the subgroup of order p in the spatial P-factor.

1. **Every primary unit slab has nonconstant actual integer trace.** In fact trace modulo its own prime is nonconstant as well, by the ternary digit rigidity lemma. No terminal shape, terminal length, or global projection upper bound is needed. This removes the restrictions in [A87's mixed-terminal trace theorem](mixed-terminal-trace-kneser-agent87.md) and establishes a stronger conclusion than A42's nonconstant unordered-residue-pair theorem.
2. If every p-unit Fourier block is diagonal, then in a no-grid example the p-unit axis necessarily has the oriented pair (theta,eta), in one of the two orders. The same conclusion holds if every p-unit first space is coordinate-spanned, because that hypothesis makes every slab block diagonal. In particular **unless the p-unit axis is diagonal D(1,2), there is a genuinely mixed p-unit first line M1**. This gives a common-sheet unit witness even when neither sheet has a first vector on that axis.
3. For a diagonal p-unit slab, the binary within-layer indicators are constant on every nonzero K-coset and radial on K itself, for each fixed complementary displacement. The cross indicator is K-periodic everywhere. Thus p divides t, and

       k = sigma = theta = eta = r (mod p),
       0 < |theta-eta| <= 2Q-1.

   In particular p<=2Q-1 and any diagonal-slab prime is nonseparated. For any nonempty collection D of diagonal-slab primaries, the product of their primes divides t. On the simultaneous unit intersection of D, all eigenvalues have magnitude at most 2^(|D|-1) n/(product of their full primary orders). This last bound uses the actual binary digits, not a prime-size cutoff.

The key new observation combines diagonal unit-slab Fourier integrality with the signed-transversal grid construction of [A96](unit-sector-rigidity-agent96.md), without A96's missing-axis phase assumptions.

## 1. A diagonal slab with a balanced unit axis gives a grid

Write a frequency as (u,v) in Z/P x Z/Q. Its Hermitian adjacency block has diagonal entries r_(u,v), s_(u,v), and cross coefficient t_(u,v). Suppose all blocks with p-unit u are diagonal. All eigenvalues are integers, so for each fixed complementary v both diagonal entries are rational integers. A Galois substitution varying the primary unit u and fixing the complementary roots fixes these integers. Consequently each diagonal transform is independent of u on the unit orbit, for every v. The cross transform vanishes there.

Invert the complementary Fourier transform first, holding its spatial displacement y fixed. For either binary within-layer indicator f(x,y), the coefficients at primary unit frequencies are now constant over all units. The nonunit frequencies are trivial on the order-p spatial subgroup K. The sum of characters over unit frequencies equals zero outside K, equals P-P/p at x=0, and equals -P/p at every nonzero x in K. Indeed it is the full primary character sum minus the sum over p-divisible frequencies. Thus the unit contribution to f is zero outside K and radial inside K, while its nonunit contribution is constant on every K-coset. In particular f is constant on each nonzero K-coset and radial on K. The cross indicator has only the nonunit contribution and is constant on every K-coset, including K. This also applies when a=1; then there are no nonzero K-cosets.

Here we prove the equitable grid when the p-unit axis has equal diagonals, without assuming equality at any lower axis rank. Choose representatives c of P/K, and write vertices (c+h,y,s), h in K and s in {0,1}. Translation by K simultaneously on the two layers is an automorphism. Its orbit partition, fixing (c,y,s), is equitable and has 2n/p cells of size p.

For each i in K define the signed transversal B_i by taking h=i in every sheet-zero translation orbit and h=-i in every sheet-one orbit. This is a partition into p cells, intersecting every translation orbit in exactly one vertex. To prove its equitability, let A_s(d) be the number of within-layer displacements with primary coordinate d in K, summed over complementary displacements, and T(d) the analogous sheet-zero to sheet-one cross count. Each A_s is even by undirectedness.

From any vertex of B_i on sheet s, neighbors in B_j whose primary coset c' differs from c have count O_s independent of i,j,c,y: for each other coset and complementary displacement, the indicator is constant on the relevant nonzero K-coset. The sum over all other cosets is translation-invariant. In the same coset c, the within-layer count is A_s(j-i) (sheet one reverses the sign, but A_s is even), and the cross count is T(-i-j) on both sheets, using inversion of cross displacements for the reverse direction. Thus the whole count is

       O_s + A_s(j-i) + T(-i-j).

Equality of the two diagonal transforms on the p-unit axis means the difference of the within-layer primary marginal transforms is zero at all p-unit frequencies. Its spatial difference is therefore constant on K; write A_0(d)-A_1(d)=c_0 there. The difference of the two neighbor counts above is O_0-O_1+c_0, independent of i,j. Summing over j and using regularity gives p(O_0-O_1+c_0)=0. Thus the count is independent of the starting sheet as well. The signed transversals form the required equitable partition, with p>1 and 2n/p>1, and all cross intersections singletons.

This argument needs only diagonal slab, equal unit-axis diagonals, and integrality of all adjacency labels. It does not assume the layer sets themselves are equal, or that K is a direct summand of the primary cyclic group.

## 2. Constant actual trace forces precisely this forbidden case

Suppose L_g=r_g+s_g is constant with value L on the p-unit slab. There exists a p-unit first orbit by first-space separation. Every first block there has unordered pair (theta,b), with the same b=L-theta.

* If b=eta, take a first orbit of maximal unit-mask size in this slab. Primitive absence guarantees a missing unit coordinate q. On a sheet where it projects, choose a first q-unit witness. By independent CRT choices of unit representatives, their sum has every unit coordinate of either orbit, hence a strictly enlarged unit mask still in the p-unit slab. The product gives a nonzero projection by grade two. Such a block with constant trace theta+eta must contain theta, contradicting maximality. This is the standard A42 first-mask growth argument.
* If b=theta, every first block of the slab is a full first space. Every first monomial at a p-unit frequency has at least one p-unit first factor, because the p-nonunits form a subgroup. Splitting that full first factor into its two pure coordinates expresses the monomial as a sum of pure monomials. Consequently every W_i on the slab is coordinate-spanned and every H_g is diagonal. Two members of a full first orbit give full W2 at the p-unit axis; its pair has both labels in {theta,eta}. The trace 2theta and distinctness force scalar theta there.
* If b has grade at least three, every first block on the slab is a pure first line, since a genuinely mixed unit-containing first line upgrades by W2 in a no-grid graph. Every first monomial at a p-unit frequency now already contains a pure factor, so all W_i there are coordinate-spanned and H_g diagonal. Each sheet has a first p-unit witness, and the two-member representation gives purity by grade two on both sheets at the unit axis. A first label on the axis would require the other label b of grade >=3, contrary to its full W2. Thus the unit axis is scalar eta.

Both surviving alternatives are diagonal slabs with scalar unit axis, excluded by section 1. This proves nonconstant actual trace for all d, all exponents and all first-sheet supports. If the residue of the trace modulo p were constant, the prime-unit ternary Fourier digit rigidity of A42 would force the integer trace itself constant. Hence the residue of the trace is also nonconstant.

## 3. Mixed unit witnesses and arithmetic of diagonal sectors

The same monomial argument shows that if all first spaces on the p-unit slab are coordinate-spanned, the entire slab is diagonal. The general primary-axis bound gives projection grades <=2 on the p-unit axis on both sheets. For a diagonal axis these are its two pure eigenvector grades, so its ordered pair lies in {1,2}^2. Equal grades are scalar and excluded by section 1. Hence the only no-grid diagonal-slab unit axis is D(1,2). Conversely if the unit axis is not of this type, some first space on the slab must be a genuinely mixed rank-one line, necessarily M1 by the unit upgrade lemma. This argument supplies such a witness even for a scalar C1 or C2 unit axis; merely having separate witnesses on the two sheets would not suffice.

The cross indicator is constant on K-cosets by section 1, so t is a multiple of p. Reduce the p-unit axis block at a cyclotomic prime above p. It reduces entrywise to the zero block with equal diagonal entries r and cross t. Its own diagonal entries are the integers theta,eta in some order, so both reduce to r. With t=0 mod p, k=r+t and sigma=r-t also reduce to r.

For the axis bound, fix a nonzero h in K. The individual binary within-layer indicators are radial on K, and each other K-coset cancels in the primary unit Fourier transform. At complementary frequency zero the diagonal eigenvalue on sheet s is therefore

       sum_(y in Z/Q) [f_s(0,y)-f_s(h,y)].

Each difference is in {-1,0,1}; at y=0 the first digit is zero because loops are absent. Thus each axis diagonal is between -Q and Q-1. Their unequal difference has magnitude at most 2Q-1 and is a nonzero multiple of p.

If D is a collection of distinct diagonal-slab primaries, cross periodicity holds under the product of the associated order-p subgroups (the coordinates are independent), so the product of those primes divides t. On frequencies simultaneously unit in all D-coordinates, perform each partial primary Fourier transform in turn. Terms outside the respective K_p vanish by coset uniformity. On each K_p the contribution replaces the two radial binary values at zero and at a nonzero element by their difference, since the nonzero order-p character sum is -1. Thus the remaining spatial coefficient at each complementary displacement is an alternating sum of 2^|D| binary digits, half with each sign. Its absolute value is <=2^(|D|-1). Summing at the complementary frequency, with unit-modulus characters, bounds the individual within-layer eigenvalues by 2^(|D|-1) times the order of the remaining complementary group. The cross coefficient is zero, so these are the two block eigenvalues. No assertion is made that every label occurs in that intersection.

## 4. Use in finite rank models

A87's pair-sum coarsening gate is now valid at every degree and for every terminal shape. Let U_p be any sound overapproximation of the unordered grade pairs possible on the p-unit slab. For q different from p, if equality of unordered grade-pair residues modulo q on U_p implies equality of their trace residues modulo p, the partial digit lemma forces exact trace invariance along q throughout this slab. Such an implication cannot hold for all q!=p, or the actual trace would be constant.

This gate can be stronger than partition coarsening when some grade pairs are ruled out on the unit slab by terminal or projection restrictions. In a retained-rank relaxation it is invalid to require nonconstant trace on only the retained cells: the variation may occur at an omitted complementary rank. Use either the global pair-sum gate or explicit virtual variation witnesses. In addition every p whose unit-axis domain excludes D(1,2) must admit an M1 unit first witness (not merely independent pure sheet witnesses). The diagonal branch carries the modular and size restrictions above. These constraints can be applied to d4/d5 residuals without assuming their last label occurs at a mixed terminal.

## Evidence

[Lean scalar companion](../sims/UnitSlab30.lean), exact Git blob 03c2e257991f90947ccc414c1d933b62561e1dfe, checked with Lean 4.36.0-rc2, -DwarningAsError=true --error=hasSorry. Five named declarations pass using standard axioms only: axis pair classification, first-trace scalar classification, signed transversal count cancellation, binary difference bound, and unequal axis gap bound. All graph/Fourier, coset and filtration bridges above are handwritten, not kernel-formalized. The new universal trace theorem and common-sheet witness gate are author-level pending independent review; no original problem is counted solved.
