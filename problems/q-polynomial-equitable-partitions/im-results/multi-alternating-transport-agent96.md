# Multiple fully alternating missing axes: trace-radial parity-chain transport

Agent96, 2026-12-10, #4375. Author-level analytic result. Independent review and scoped external priority pending; no new original-problem count.

## Theorem

Use the primitive-absent, rational-first common-sheet-support odd cyclic bicirculant setup and notation of [prime-power scalar transport](prime-power-scalar-transport-agent96.md) and [low-cut transport](low-cut-transport-agent96.md). Assume every nonzero first mixed line upgrades to full W2. Let E be the nonempty set of missing unit primary axes (no first support at their maximal-order orbit). Assume:

* At every p in E the residues of all nonprincipal grade labels alternate between two distinct classes, i.e. lambda_i mod p depends exactly on parity of i.
* Every other primary unit axis has state M1. At most one missing primary factor has exponent greater than one; present factors may have arbitrary exponents.

Then a no-grid example of depth d>=4 is impossible. There is no bound on |E|, the number or sizes of the present primes, or the one repeated missing exponent. The single-missing-axis theorem already establishes its full alternation in the lane of one repeated factor with every thin axis present. The present theorem treats **arbitrarily many fully alternating missing axes**, in particular the squarefree common-support branch where every absent prime is fully alternating. This is a conditional exclusion, not an assertion that all absent axes are necessarily fully alternating.

There is also an arbitrary-exponent subtheorem: under the first two assumptions (upgrade, all missing axes fully alternating, all present unit axes M1), if either some first orbit contains unit coordinates at every missing primary, or lambda1+lambda2 differs from lambda3+lambda4, then no-grid d>=4 is impossible, without the restriction on the number of repeated missing factors.

## 1. Standing Fourier reductions

All nonzero states are C_i=(i,i) or M_i=(i,i+1), with minimum word length l and first full degree h. Unit orbit invariance, pair congruences, mixed products and the ternary digit lemma are as in the cited manuscripts. Write R=l+h. At every missing p, all nonzero axis states are M1 or M2 and the unit one is M2: the general axis bound h<=3 follows by two members of a unit-containing first orbit and one upgrade, and a scalar unit axis would force the entire nonzero axis scalar of even parity C2, hence equal diagonals and a grid. No frequency with unit coordinate at any missing p can have state C1, since two members of its first orbit would fill W2 at the missing unit axis. Every primary has a first orbit containing a unit coordinate by terminal separation.

Every present prime is nonexceptional: if a present q had the same fully alternating partition as a missing p, the partial digit lemma on the respective unit slabs would make the traces at their respective axes equal by evaluating both at a frequency with unit p and q. But the two traces are lambda2+lambda3 and lambda1+lambda2, distinct. The all-equal residue type is excluded by nonconstant prime-unit trace. Thus each present prime has an A_t or S_t cut, with respective threshold R>=2t-1 or R>=2t-2. Call A3/S3 low and t>=4 high. The present unit-step bound is one in l,h; at a missing axis any switch with nonzero endpoints has bound two, since W2 of every axis frequency contains a mixed vector.

## 2. Low-region singleton bounds and full missing cover

Fix p in E. At every nonzero frequency supported only on p and the low present coordinates, we have h<=3 and R<=5. Indeed repeat Sections 2-4 of [low-cut transport](low-cut-transport-agent96.md): choose a first orbit A with unit p, retaining all other missing coordinates unchanged in its copy A'. Append/increase target low S3 orders first, preserving M1 because l<2 and C1 is impossible at unit p. Then append/increase low A3 orders, preserving h<=2. The CRT sum of representatives of A,A' can cancel every other missing coordinate and every high coordinate, and reach any target p-coordinate and low tuple. W1(A) times W2(A') fills W3. At p-zero, C3 is impossible by descending low cuts to a unit present M1 axis. If C3 occurred at another p-order with nonempty low tuple, the two lifts at p-zero and p-unit would be C1 and C3. They propagate as a pair under the low unit steps, by the scalar parity, one-step and low-residue check of the cited proof, until the p-zero lift reaches a present M1 axis, a contradiction. Pure p axes have rank<=5. The same proof gives the bound on present-low-only frequencies, which may be viewed as the p-zero part.

If some first orbit contains units on **all** missing axes, the W1 times W2 low-cover argument reaches every E-plus-low frequency at h<=3. In this case C3 is impossible on that entire region, even with arbitrarily many repeated missing factors. For a state C3 with an active missing coordinate, raise one such coordinate to a unit, preserving odd scalar parity. Since h<=3 and C1 is forbidden at a missing unit, it remains C3. Retain the unit anchor, clear all other missing coordinates, again preserving odd scalar parity and excluding C1. This reaches the singleton-missing low region, where C3 has just been excluded. If no missing coordinate is active, the p-zero low bound already excludes C3. Hence R<=5 throughout the E-plus-low region. A maximum state h=d>=4 supported wholly on present primes is impossible by descending present cuts (retain an active anchor, raise it to a unit at its own cut step). Otherwise retain a nonzero missing coordinate and clear all active high present cuts in descending threshold order. The final rank is at least 6 (or the starting rank>=7 if none). This contradicts R<=5. We will call this the full missing cover contradiction.

## 3. Exact trace and parity chains on the missing-unit locus

Fix an arbitrary complementary tuple b of the present coordinates. Consider all E-tuples x with at least one unit coordinate in E, and the states at (x,b); call this the missing-unit locus. Its trace is constant. Indeed for any distinct p,q in E on the p-unit slab, switching q preserves the p-residue eigenvalue pair because the two partitions of nonprincipal labels are identical. The partial ternary digit lemma gives actual trace independence of q on the p-unit slab, including arbitrary orders on q. From any x in the locus retain a unit p anchor, raise/add every other missing coordinate to a unit, and then choose fixed unit representatives by unit invariance. Thus all locus points have the same trace as the all-unit E point, for each b. For |E|=1 the assertion on the locus is just unit invariance.

All locus points are simultaneously scalar or simultaneously mixed by p-parity congruence along these same switches. If scalar, they are all the same C_i by equality of the actual trace 2*lambda_i. If mixed, their minimum lengths have a common parity: each single missing-axis switch changes l by at most two, and a change by one is impossible because traces of M_i and M_(i+1) share lambda_(i+1) and the other labels are distinct.

The minimum is nondecreasing when raising one missing coordinate's order, with another unit E anchor retained, and increases only by 0 or 2. To see the orientation, use the following order-lowering word bound (extending the clearing-to-zero bound in [repeated missing-axis](repeated-missing-axis-agent96.md)). Given a shortest first word for a frequency of p-order p^u, one can reduce the target p-order to any smaller p^v at cost at most one letter, keeping the complement exactly fixed. Let p^r be the maximal p-order of the letters, r>=u. If at least two letters attain p^r, vary their two p-coordinates to obtain any desired total in their subgroup, by the two-unit sum rule, leaving all other coordinates unchanged. If only one attains p^r, replace it by two members of its orbit, preserving its original complementary sum and choosing their p-sum to achieve the new target. This realizes the lower-order frequency with at most l_high+1 letters. With common parity on the locus, l_low<=l_high+1 implies l_low<=l_high. The two-step bound gives the claimed increments.

In particular, for a mixed locus, take any singleton unit missing tuple and adjoin the remaining missing units successively. This is a monotone chain with increments 0/2 from its minimum m to the minimum L at the all-unit E tuple. It attains every index between m and L of their parity, and **all these M_i have exactly equal actual trace**. Any mixed locus point's length is at most L: retain one unit anchor and raise/add the other missing orders to the all-unit tuple.

## 4. Absence of the first mixed trace coincidence gives full missing cover

Suppose lambda1+lambda2 != lambda3+lambda4. Begin with any first orbit having unit p for some p in E; it is M1. While retaining that anchor, add every other missing unit coordinate (raise its order if already nonzero). Each switch preserves shape and actual trace, and increases l by at most two, so the possible new mixed states are M1,M2,M3. M2 cannot have the M1 trace since lambda1!=lambda3; M3 is excluded by the assumed trace inequality. Thus every step preserves M1, giving an all-missing-unit first orbit. Section 2 yields the contradiction.

We may therefore suppose the exact identity

lambda1+lambda2 = lambda3+lambda4.

At a present prime, a first departure t=4 of either type is impossible. For A4 the first three residues coincide and the identity forces f4=f1; for S4 the first three alternate and the identity forces f4=f2. Hence **every high present cut has t>=5**, and threshold at least 8.

## 5. High-cut descent and the parity-flip obstruction

Assume some high present prime exists, and let t>=5 be the smallest first departure/nonalternation index among high present primes. Choose such a prime q*. Choose a block of maximum top degree d. If it has no active missing coordinate, the descending present-cut argument gives a contradiction as in Section 2. Otherwise retain a nonzero missing anchor and clear active high present coordinates in descending threshold order. The final block is in E-plus-low and has R>=2(t-1): the initial rank is >=2d-1>=2t-1, and every processed high threshold is >=2(t-1).

At this point use the hypothesis **at most one repeated missing primary**. If the final E-tuple has no unit, it is supported on at most one missing primary, contrary to the singleton low rank bound R<=5. It is therefore on the missing-unit locus, with present tuple b supported only on low primes. The locus cannot be scalar, because then every singleton has its exact same rank <=5. In the mixed case take a singleton unit missing tuple with minimum m<=2 (Section 2), and the all-unit endpoint with minimum L. By Section 3, L is at least the final block's minimum, thus L>=t-1.

If the chain from m to L includes the index t-1, its trace identity with M_m contradicts the residue partition at q*. For A_t all residues through t-1 equal A, with f_t!=A, so f_(t-1)+f_t != 2A. For S_t the initial residues alternate between A,B, and the first failure f_t!=f_(t-2) implies f_(t-1)+f_t != A+B. In either case M_m, m+1<t, has the initial common pair sum. Therefore t-1 is not of the chain's parity, and L>=t.

Now find a present tuple at which the mixed locus has opposite parity of the minimum. If the current parity is odd, use b'=0, where a unit missing axis is M2. If even, take the present projection b' of a first orbit with a missing unit coordinate, which exists by terminal separation and has M1 there. At each fixed present tuple all mixed locus points share minimum parity, as proved above.

Move from b to b' by present unit steps, keeping the E tuples fixed throughout (each coordinate change can be split into two unit steps if needed). Track the same singleton and all-unit E points. As long as the parity does not change, every mixed minimum remains identical at each step, by its parity and the one-step bound. A scalar locus cannot be the next step: its common scalar index s would have to belong to {m,m+1} by the two grade bounds at the singleton M_m, and to {L,L+1} at the all-unit M_L. These sets are disjoint because m<=2 and L>=t>=5. Thus a first opposite-parity mixed step necessarily occurs, with singleton minimum m'<=m+1<=3 and all-unit minimum L'>=L-1>=t-1.

At this new present tuple, Section 3 gives a chain from m' to L' of the opposite parity, hence containing t-1. But m'+1<=4<t. Its trace identity M_(t-1) with M_m' is again impossible at q*, by exactly the same initial-pair-sum versus first-failure comparison. Contradiction.

Thus no high present prime exists.

## 6. All present cuts low: first-orbit union saturation

Every present prime is now low. Choose a first orbit with a missing unit coordinate, and let b be its present projection. Its mixed locus has odd parity of l. Every singleton missing unit at this b has l<=2 by Section 2; hence each singleton is M1.

At the same present tuple b, the union of any two all-unit-or-zero missing support masks that are first is also first. Choose representatives of those two orbits summing to the union mask with present coordinate b (at each active present coordinate, two elements of the same order sum to the prescribed b coordinate). At the missing coordinates, oddness gives the same union-sum rule; disjoint supports cause no obstruction. Their mixed first product gives W2 nonzero, so the union has l<=2. Its locus is mixed with odd minimum, forcing M1. Induction over the first singleton masks yields a first orbit with **all** missing units. Apply the full missing cover contradiction. If there are no present primes, the same argument already contradicts M2 on every missing unit axis at b=0.

This finishes the theorem, with no numerical-prime or degree cutoff.

## Verification and limitations

[MultiAlternating96.lean](../sims/MultiAlternating96.lean), Lean 4.36.0-rc2 with warningAsError=true, has nine named kernel-checked declarations (standard axioms only) for adjacent trace noncoincidence, monotone 0/2 increments, same-parity step identity, scalar neighbor obstruction, finite chain attainment, cut/flip bounds, and the two grade-four prefix exclusions. The Fourier, word and product bridges and the arbitrary-length path construction are handwritten mathematics.

The only place where at most one repeated *missing* factor is needed is the guarantee that a high-rank final low-region state lies on the missing-unit locus. The full-cover and noncoincident-trace subtheorems have no such restriction. No claim is made for absent residue sequences that are nonalternating, missing factors with multiple repeated nonunit orders outside this argument, unequal first supports, deficient first blocks, present unit C1 axes, or the full original conjecture. The next frontier is to prove that absent axes must all fully alternate (or handle their nonalternating cuts) and remove the residual multi-nonunit obstruction.
