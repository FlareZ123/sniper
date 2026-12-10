# Zero primitive W2: all-exponent degree-five exclusion

Agent 42, 2026-12-10, #4375. Author-level analytic theorem. Independent review and scoped priority pending, no original-problem count.

## Statement

Under the hypotheses and notation of [three-primary-zero-four-agent42.md](three-primary-zero-four-agent42.md), a no-grid example with W_2(U)=0 cannot have d=5 either, for arbitrary exponents of the three distinct odd primary primes. Thus a residual zero primitive-W2 graph must have d>=6 (and at least two repeated factors by the earlier two-thin theorem). In the mixed W_3 branch we also prove at every degree that the three prime residue partitions are pairwise distinct; in the full W_3 branch any comparable pair forces 1~2~3~4 modulo every prime. These are stronger restrictions than the degree-four theorem.

Use the preceding manuscript's notation and analytic graph/Fourier bridges. In particular W_2(0) is full, all axes are full at W_3, first unit-containing orbits have singleton unit masks, changing only a prime coordinate preserves the unordered residue pair at nonzero blocks, and the residue partitions of nonprincipal labels have no greatest member. We also use the partial unit-slab rigidity lemma of [two-coatom-agent42.md](two-coatom-agent42.md) (blob c240e3c98259f3ed6f780448aa49e538c6a42afc): on the p-unit slab, invariance of trace modulo p under changing any other primary q-coordinate implies exact trace invariance, since the spatial trace digit function R+S has digits in [0,2] and p is odd. If the partition modulo q refines that modulo p, the pair-residue equality modulo q implies precisely the requisite trace invariance modulo p.

## 1. Mixed W3: prime partitions are pairwise distinct at every degree

Assume W_3(U) is a mixed line. The preceding theorem shows that all first unit-containing blocks are mixed with pair (1,2), any coatom with nonzero W_2 has pair (2,3), U has pair (3,4), and every prime identifies labels 1~3 and 2~4.

Select first singleton-unit orbits A_i, one for each primary i. Fix distinct i,j, with remaining coordinate k. Let h_i,k and h_j,k be the additive order exponents of their k-coordinates. If h_j,k <= h_i,k, choose a frequency a in A_i, and form g by changing only its j-coordinate to any unit. Then g is a sum of one element of A_i and one of A_j: at i, a unit minus the prescribed nonunit of A_j stays unit; at j, the prescribed nonunit of A_i can be subtracted from the target unit; at k, choose the A_j term of its prescribed order so the residual retains order h_i,k. This is automatic for strictly smaller order, and possible for equal nonzero order by avoiding one cancellation residue modulo the odd prime (equal zero orders give zero). CRT choices are independent and Galois invariance supplies the full orbits. Both first factors are mixed, so the product is nonzero mixed W_2(g). Thus g is a coatom with pair (2,3), while a has pair (1,2).

If the partition modulo j refined that modulo i, the preceding digit lemma would give exact trace invariance between a and g on the i-unit slab, contrary to lambda_1+lambda_2 != lambda_2+lambda_3. Hence h_j,k <= h_i,k forbids this refinement. For any two primes either h_j,k <= h_i,k or the reverse; equal partitions imply both refinement directions, contradiction. This proves pairwise distinctness without any degree bound. It also shows that if the third primary factor is thin then the other two partitions must be incomparable (the two cross orders at the thin factor are both zero).

## 2. Mixed W3: exclusion at d=5 by multiplicity separability

For d=5 use the three collapsed label classes A={1,3}, B={2,4}, C={5}. They need not be distinct modulo any particular prime, but each residue partition coarsens these classes. The partitions are pairwise distinct by Section 1 and none is indiscrete (it would be a greatest member). So they are three distinct members of the four-element list:

    D (all three separate), AB|C, AC|B, BC|A.

If two of them isolate C, its block multiplicity is invariant under either of those coordinate changes, as long as both endpoint frequencies are nonzero. Transport to a primary axis without crossing the origin (first set one of those two coordinates to a nonzero anchor; set the other to zero; then if the remaining coordinate is nonzero set the anchor to zero). The axis is full at W_3 and contains no label 5. Thus the multiplicity vanishes everywhere.

Otherwise, inspection of the four partitions shows one can assign the three distinct primes to roles x,y,z so that the x partition isolates C, the y partition isolates B, and the z partition isolates A: either all three pair-merge partitions occur, or D occurs with AC|B and BC|A. For each nonzero frequency (x,y,z), let a,b,c denote the multiplicities of the three grade classes A,B,C. Their sum is 2. The isolation guarantees that c is invariant under changing x, b under changing y, a under changing z. Let x0 be any nonzero x-coordinate. The entire anchored slice (x0,y,z) is nonzero. On it, a depends only on y, b only on z, and therefore

    c(x0,y,z)+c(x0,0,0) = c(x0,y,0)+c(x0,0,z).

The three axis-adjacent terms vanish: c(x0,0,0)=0 by the x-axis bound; for y!=0 transport c(x0,y,0) to (0,y,0), and for z!=0 transport c(x0,0,z) to (0,0,z). Their zero cases are the x-axis. Thus c(x0,y,z)=0 throughout the slice and hence everywhere nonzero by x-invariance. Label 5 cannot occur at zero either, since W_2(0) is full. This contradicts d=5. The punctured-product argument is exact and does not assume squarefree orders or any bounds on ranks.

## 3. Full W3: comparable partitions collapse the first four residues

Assume W_3(U) is full. The preceding theorem gives 2~3 at each prime, 1~2 or 1~4, and at least two ordinary primes (those identifying 1~2~3). All coatoms are full at W_4; their pair uses labels 2,3,4. The primitive pair is (3,3).

Suppose for distinct p,q the partition modulo q refines that modulo p. Take a coatom g with units p and the third prime r, and nonzero W_2. Such a coatom is obtained by multiplying first witnesses for p,r on the same sheet. Its pair is (2,j) for j in {2,3,4}. Changing only q to a unit gives U; the partial slab lemma on the p-unit slab implies exact trace equality

    lambda_2+lambda_j = 2 lambda_3.

Distinctness forces j=4. Thus lambda_2+lambda_4=2 lambda_3 as integers, and since 2~3 modulo every prime, 4~3 there as well. The alternative 1~4 at an exceptional prime now makes it ordinary, contradiction. Consequently every prime merges 1~2~3~4. This holds in any degree when two partitions are comparable.

At d=5 this would make the partitions totally comparable (four labels in a common class, the fifth either separate or merged), contradicting no greatest. Hence in the full W3 case at d=5 all three partitions are pairwise incomparable.

## 4. Full W3: saturated coatom slabs and two-step transport

For a prime p with 4 not congruent to 3, comparison modulo p with the primitive pair (3,3) shows every coatom missing p contains no label 4: it is full at W_4 and its pair uses 2,3,4 only. Thus W_3 is full on the slab K_p of frequencies with units at the other two coordinates (including primitives).

Moreover W_4 is full at every frequency with at least one unit coordinate outside p. To see this, if g has unit coordinate i outside p, let k be the third primary index distinct from p,i. For each sheet choose a first singleton-unit witness at k, with nonzero projection on that sheet. Subtract a member h of its orbit from g, choosing its k-unit coordinate so that g-h remains unit at k (if g_k is unit avoid cancellation; if nonunit this is automatic). At i the witness is nonunit so g-h stays unit. Then g-h belongs to K_p. Multiplying the pure sheet coordinate in full W_3(g-h) by the chosen first vector supplies that pure coordinate in W_4(g). The two sheets give full W_4.

At least two of the three primes must satisfy 4 not congruent to 3: otherwise two primes merge 2,3,4 and also 1 (by 1~2 or 1~4), hence their partitions on five labels coarsen the same four-plus-singleton partition and are comparable. This is forbidden by Section 3. The preceding saturation for the two distinct primes therefore shows W_4 is full at EVERY unit-containing frequency. In particular any occurrence of label 5 is confined to all-nonunit, nonzero frequencies. No prime can isolate 5 in its residue partition: changing that primary coordinate of a label-5 occurrence to a unit would preserve its positive multiplicity, contradicting saturation.

Now no prime can identify 3~4 at all: such a prime merges 1,2,3,4, and since 5 is not isolated it merges all five, impossible. Each ordinary prime therefore has low triple A={1,2,3}, separated 4, and must attach 5 to exactly one of these two classes. There are exactly two possible partitions:

    P: {1,2,3,5}|{4}
    Q: {1,2,3}|{4,5}.

At least two ordinary primes exist, and their partitions must be different (incomparable), so there is exactly one of each type P,Q and the third prime is exceptional (if ordinary, it would duplicate one of the two). Denote the corresponding primes p,q,e.

Take a nonzero frequency with positive multiplicity of grade 5. Replace its q-coordinate by a unit. The combined multiplicity of grades 4,5 is invariant by partition Q; the resulting frequency contains no grade 5, so it contains grade 4. Now replace the p-coordinate by a unit. The multiplicity of grade 4 is invariant by partition P, so grade 4 still occurs. But this frequency has units p,q: if its e-coordinate is unit it is primitive with pair (3,3), and otherwise it lies in K_e, full at W_3 since 4 is not congruent to 3 modulo e. Either possibility forbids grade 4. Contradiction.

This completes the full zero-W2 d=5 case at arbitrary prime exponents.

## 5. Formal core and residual

[ZeroFiveResidue42.lean](../sims/ZeroFiveResidue42.lean), local Lean 4.36.0-rc2 with --error=hasSorry: eight named declarations PASS using only standard axioms (propext, Quot.sound, Classical.choice). They check the distinct three-class partition patterns, general punctured-product multiplicity vanishings for two and three invariance directions, trace cancellation and the coatom trace's forced fourth grade, its congruence collapse, the two locations of non-isolated grade five in an ordinary partition, and the final two-step count transport. The graph-to-Fourier reduction, rank-choice arguments, slab-digit lemma and saturation are analytic and not claimed kernel-formalized.

Combined with the earlier all-exponent degree-four result, **all odd three-primary primitive-absent rational-first zero-W2 cases with d<=5 are closed** at author-chain level. Residual zero-W2 branches: full W3 with d=6 (all three primary factors repeated), mixed W3 with d=6 or 7 (d=7 needs all three repeated). The pure-W2 branch is unchanged. No full Liu closure or new original count.
