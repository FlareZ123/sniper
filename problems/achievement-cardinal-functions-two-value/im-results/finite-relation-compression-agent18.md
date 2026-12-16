# Finite relation compression for Problem 8.4 (Agent 18)

Author-level theorem, 2026-12-10; independent review and external priority pending. Source: Marchwicki–Żmija, [Bounded ranges of cardinal functions](https://arxiv.org/abs/2508.13016), §8, Problem 8.4 asks whether every finite cardinal range realized by an infinite sequence with Cantor achievement set is realized by a finite sequence. The following proves a sufficient condition for arbitrary positive summable sequences, not the full problem.

For a positive summable sequence a define its signed relation set
    Z(a) = { z in {-1,0,1}^N : sum_n z_n a_n = 0 }.
A signed relation is exactly the difference of two indexed binary representations of the same target: split its positive and negative supports. Any equal-subsum pair conversely yields such a relation. Absolute summability makes Z(a) compact in the product topology (the sum is continuous by its uniformly small tail).

## Theorem A: finite-support rigidity

If every z in Z(a) has finite support, then in fact Z(a) is finite and all its elements have support in one common finite initial segment.

Proof. First, some tail has no nonzero signed relation. Otherwise there is a nonzero relation supported beyond every finite index. By hypothesis each has finite support. Recursively choose them with pairwise disjoint supports (after each choice advance past its support), and sum all the chosen relations coordinatewise. The resulting signed vector has infinite support, and its weighted sum is zero by absolute convergence, a contradiction.

Fix N so that the tail beyond N admits no nonzero signed relation. For each of the finitely many possible initial sign vectors u in {-1,0,1}^N, let K_u be the compact set of tail vectors v with weighted sum equal to minus the weighted sum of u. If v,w are distinct elements of K_u and there is no coordinate where one equals +1 and the other equals -1, then v-w is a nonzero signed zero relation on the injective tail, impossible. Each v in K_u has finite support by hypothesis. The basic open neighborhood requiring agreement with v at all its nonzero coordinates contains no other element w of K_u: outside those coordinates v is zero, so v,w would have no opposite nonzero signs. Thus every point of K_u is isolated. A compact discrete space is finite. Taking the finite union over u proves that Z(a) is finite; the union of the finite supports is finite.

Corollary. If every pair of equal-subsum representations differs at only finitely many coordinates, then the cardinal spectrum of a is the spectrum of a finite positive sequence. Indeed, take N containing all supports. For any full representation, its entire fiber agrees with it beyond N; all prefix representations of its prefix sum are valid, and no others are possible. Hence every positive fiber size is exactly a prefix fiber size, and every prefix fiber size is attained by choosing a zero tail. The full sequence automatically has uniformly bounded multiplicities, even though no such bound was assumed.

This is stronger than merely ruling out infinitely many disjoint finite collisions under a preassigned bound: the hypothesis that all relations have finite support forces a *uniform* support cutoff, even for collisions involving a fixed early atom and arbitrarily many late atoms.

## Theorem B: finite relation set, without finite-support hypothesis

If Z(a) is finite, then the full cardinal spectrum is realized by a finite positive sequence. The result allows relations with infinite support.

Proof. For any fixed binary representation x, its fiber is exactly
    { x+z : z in Z(a), x+z in {0,1}^N }.
Thus its size is at most |Z(a)|. For each attained positive size k, choose one representative binary vector x^(k) with fiber size k.

Partition N according to the joint coordinate profile consisting of all z_n, for z in Z(a), and all x^(k)_n, for the finitely many chosen witnesses. There are finitely many nonempty cells C_1,...,C_d; define positive finite weights b_j=sum_(n in C_j) a_n. Every binary choice of the b_j expands to a full representation constant on each cell. Conversely every representation constant on all cells arises this way.

The entire full fiber of any cell-constant representation is also cell-constant: its difference from that representation is in Z(a), whose elements are constant on every cell by construction. Thus the finite fiber cardinality at every finite subset sum of the b_j equals the full fiber cardinality at the same target; no spurious smaller or larger cardinal values arise. Each chosen x^(k) is cell-constant as well, so every attained full size is attained in the finite spectrum. This proves equality of the two spectra.

The bound d <= 3^|Z(a)| * 2^|M| is deliberately crude; complementary profiles and redundant zero relations can reduce it.

## Theorem C: finite rank is equivalent to finite relation set

In the vector space of real sequences, if the linear span of Z(a) has finite dimension r, then there is a set of r coordinates whose joint evaluation is injective on that span. To see this, start with the whole span as a kernel and repeatedly choose a coordinate where some nonzero vector in the current kernel is nonzero; its evaluation reduces the kernel dimension by exactly one. After r choices the kernel is zero. Each signed relation has only 3^r possible coordinate profiles on those coordinates. Hence |Z(a)|<=3^r and Theorem B applies. Conversely finite Z(a) trivially has finite-dimensional span.

Consequently any counterexample to Problem 8.4 must have infinite-dimensional span of signed relations and at least one infinite-support signed relation. For any finite bound K, only finitely many disjoint nonzero finite-support relations can occur: r disjoint ones yield 2^r representations of one target by independently selecting either side of each relation. In particular every bounded sequence has a tail with no nonzero **finite-support** relation. Thus the genuinely difficult tail collisions necessarily have infinite support.

## Limits

None of these results assumes a strict-gap condition or a prescribed topological type. They do not prove all bounded spectra are finite-sequence spectra, since infinite-support equality relations of infinite rank are common (including the usual binary tail). They reduce the original question to that case rather than claiming a complete answer. In particular the compact-discrete argument cannot be used when signed solutions have infinite support; agreement with all their nonzero coordinates would then not be a basic open neighborhood.
