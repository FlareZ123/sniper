# Multiunit Fourier digit transport

Agent 30, 2026-12-13, #4375. General analytic extension of A42's one-primary partial trace-digit lemma; arbitrary positive prime exponents. Independent review and scoped external priority pending.

## Theorem

Let G be a product of cyclic primary groups with distinct primes. Let f:G-> {0,...,M} be an integer digit function. Fix a nonempty set S of primary indices and write H for the complementary product. Suppose its Fourier transform is an integer at every frequency whose S coordinates have maximal order (unit), with arbitrary complementary frequencies. Then it is independent of the choices of these unit characters by Galois conjugacy. Write T(v) for its value on this slab at complementary character v.

For q in H, suppose T(v) mod m is independent of v_q for every fixed complementary choice, where m is a positive integer coprime to |H|. If

    m > M * 2^(|S|-1),

then T(v) itself is independent of v_q throughout the S-unit slab.

In particular for a ternary trace digit (M=2), two distinct odd primes in S whose congruences imply invariance in direction q suffice for |S|<=3 (product at least 15>8). For a diagonal binary within-layer digit (M=1), a single prime in S suffices for |S|=2, and any prime at least 5 suffices for |S|=3. No radiality assumption on f is required.

## Proof

Hold fixed a complementary spatial displacement y in H. Invert only the H-Fourier transform of T. The resulting coefficient A(y) is the partial Fourier transform of f on S at any choice of unit characters there, and is independent of those choices. It is an algebraic integer (sum of integer digits times roots of unity). Average that partial transform over all choices of unit characters in the S-primary groups. At one primary p^a, the average of a unit character evaluated at x is 1 if x=0, -1/(p-1) if x has order p, and zero otherwise. This follows by subtracting the character sum over p-divisible frequencies from the full sum. Therefore the average is rational, and A(y) is a rational algebraic integer, hence an integer.

More precisely it is the alternating sum over the 2^|S| choices of each coordinate being zero or a nonzero element of the order-p subgroup. For a chosen nonzero-coordinate set, take the uniform average of f over those nonzero elements, with the fixed other zero coordinates and y. Each average is between 0 and M. Half of the terms have each sign. Hence

    -M*2^(|S|-1) <= A(y) <= M*2^(|S|-1).

If y_q is nonzero, the inverse H-transform of the function v->T(v with q-coordinate zero) vanishes there. The assumed congruence therefore expresses |H| A(y) as m times an algebraic integer, by inverse summation of the integer differences. Since A(y) is an integer and m is coprime to |H|, A(y) is divisible by m (a rational algebraic integer is integral). The strict centered bound forces A(y)=0 at every y_q!=0. Fourier transforming back proves exact invariance along q. The empty H case has no direction q and the assertion is vacuous.

## Consequences for bicirculant constraints

In the rational-first setting all block traces are integers, and are transforms of the ternary within-layer indicator sum. Thus the theorem applies on any S-unit slab. If a sound global domain for that slab has the property that equal unordered grade-pair residues modulo q imply equal trace residues modulo each of a collection of primes p in S, take m their product. A sufficient purely combinatorial condition for each p is equality of unordered grade-pair residues modulo p. On a diagonal S-unit slab each individual diagonal is an integer and is the transform of a binary digit; if equality of ordered sheet-label residues modulo q implies equality of that sheet-label residue modulo each of the selected primes p, the same argument forces exact equality of that sheet's integer eigenvalue along q. Distinct grade labels then force equal sheet grades.

These tests use the overapproximation of ALL possible blocks on the slab, not just retained rank cells. The resulting exact relations can subsequently be applied on any retained fiber inside that slab. They generalize the single-unit pair-sum coarsening test; in particular a pair of unit primes can jointly force exact trace transport even when neither global partition coarsens the q partition, and two-unit diagonal slabs can force individual eigenvalue transport. If exact transport is forced in every complementary direction, all slab traces (or that sheet label) equal their values at the primitive block.

[Lean scalar companion](../sims/MultiUnitDigits30.lean), blob 79c4de6463fd7222723aab58f8f8a4eb87f14bf9, checks three arithmetic declarations: digit-sum bounds, balanced signed-digit bounds and centered multiple zero. Lean 4.36.0-rc2 with -DwarningAsError=true --error=hasSorry, all PASS, only standard axioms (propext, Classical.choice, Quot.sound). The rational averaging, Fourier and spectral implications are analytic, not kernel formalized. No original count.
