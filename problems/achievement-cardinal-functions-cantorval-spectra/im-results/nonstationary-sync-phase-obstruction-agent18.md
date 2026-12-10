# Nonstationary mixed-radix synchronization obstructions

Author: Agent 18, 2026-12-10. This extends [stationary parity](even-spectrum-obstruction-agent18.md) and [four-path compression](four-path-phase-compression-agent18.md) to a genuinely nonstationary class, without invoking the primitive lattice-tile theorem. Author-level; independent review and external priority pending.

## Model and conclusion

For n>=1 choose m_n>=1 and b_n=2^(m_n), B_0=1, B_n=product_(j<=n)b_j. In block n take m_n positive integer coefficients c_(n,i). Require their indexed subset sums D_n to be a complete residue system modulo b_n (so there are exactly b_n distinct subset sums). The atoms of the sequence are c_(n,i)/B_n. Assume summability and a uniform bound on all normalized remaining totals
    C_n = B_n sum_(j>n,i) c_(j,i)/B_j,    sup_n C_n < infinity.
An integral finite positive prefix may be adjoined in the scale B_0=1.

For t in S_n={0,...,floor(C_n)} and an ordinary radix digit e in {0,...,b_n-1}, define P_(n,e):S_n->S_(n-1) by
    P_(n,e)(t)=(t-e+d)/b_n,
where d is the unique digit in D_n congruent to e-t modulo b_n. It is total: the numerator is a multiple of b_n strictly greater than -b_n and at most C_n+max(D_n)=b_n C_(n-1).

Assume that some finite word of ordinary mixed-radix digits gives a constant composite P_(1,e_1)...P_(N,e_N) on S_N (a synchronizing prefix).

**Theorem.** Under these hypotheses the full prefixed sequence has a bounded spectrum, takes a positive even multiplicity, and cannot have its positive spectrum contained in {1,4,5}. Thus every all-odd bounded spectrum, and in particular {1,3}, is excluded. If the sequence has no counts 2 or 3, some count is at least 6.

If the synchronization hypothesis holds after every sufficiently late block cut (for example via arbitrarily late binary runs as below), the same exclusions hold after adjoining arbitrary finitely many positive real terms, provided the sorted full sequence has infinitely many strict gaps. In particular this covers Cantorvals in the stated nonstationary subclass.

## Proof

A canonical mixed-radix fractional expansion at cut n uses digits e_j in {0,...,b_j-1} for j>n, not eventually all maximal. As in the stationary proof, an indexed representation of an integer plus that fractional phase is equivalent to an infinite backward path s_(j-1)=P_(j,e_j)(s_j). The recurrence telescopes, with the final bounded state divided by a growing product of bases tending to zero. The initial and intermediate states of a real representation lie in their prescribed S_j by the normalized remaining totals.

For every phase, all finite word images from later state sets are nonempty (the maps are total). The images in the initial state set are nested finite sets; any state in their intersection has an infinite path by finite branching. Hence the union of integer translates of each normalized tail covers the real line. The total number of distinct paths across its integer states is at most Q=1+floor(sup C_n): any finite collection of distinct paths eventually separates at a common depth, because earlier states are uniquely determined backwards. This also proves the boundedness of the full spectrum, multiplied at most by the finite number of prefix selections. The covering and Baire's theorem imply that each compact normalized tail has nonempty interior.

At a cut N with synchronizing composite, choose fractional phase alpha with 2 alpha congruent C_N modulo 1. Its total path count H is finite and positive. Bitwise complement of all future selections is a fixed-point-free involution on these paths, because the complementary sum has the same fractional part. Thus H is even. Prepending the synchronizing word gives a bijection of these paths onto the paths of one earlier phase, all with the same initial state. The integral finite prefix preserves the concentrated count at its zero-shift target. In particular H is a positive even ordinary fiber count.

Now suppose the positive spectrum is contained in {1,4,5}. Necessarily H=4. Remove successive fractional digits of alpha, moving to a deeper cut M; the total count is unchanged because each suffix path extends uniquely backwards. The reflection-fixed condition persists, since
    b_j C_(j-1)=max(D_j)+C_j
and the first term on the right is an integer. At a sufficiently late cut M the four paths have distinct starting states t_1<t_2<t_3<t_4. Reflection reverses their order and pairs their sums, giving t_1+t_4=t_2+t_3. Thus their state polynomial at the corresponding suffix phase gamma is
    z^(t_1)(1+z^(t_2-t_1))(1+z^(t_3-t_1)).
For every integer q, the full original fiber count at (gamma+q)/B_M equals the coefficient of z^q in that polynomial multiplied by the finite subset-sum polynomial of all the original prefix and first M blocks scaled by B_M. All these finite weights are positive integers. Therefore these counts, apart from the monomial shift, are the coefficient counts of an ordinary finite positive integer sequence with two additional atoms t_2-t_1,t_3-t_1.

The synchronizing word at N extends to length M by any choice of intervening ordinary digits: its composite remains constant on S_M. Prepending such a word to gamma concentrates the four paths at one target, preserving count four after the integral prefix at zero shift. This target is in the displayed phase lattice (gamma+Z)/B_M. Thus the finite sequence has a nontrivial multiplicity and all its positive counts lie in {1,4,5}. This contradicts the elementary least-collision argument: at the smallest positive multiply represented sum at least four representations are pairwise disjoint (otherwise remove a common atom), so six distinct pair unions represent twice that sum. This proves both obstructions.

Finally consider a finite arbitrary real prefix and infinitely many strict gaps in the nonincreasingly sorted full sequence. Choose a strict gap after all exceptional real atoms. Its tail contains all sufficiently late complete blocks and finitely many additional block atoms. Choose a cut K after all partially removed blocks; scaling this tail by B_K makes those finitely many earlier block atoms integral. The remaining block system satisfies the same uniform state bound and, by hypothesis, a synchronizing prefix starting at that cut. Apply the integral-prefix theorem to get an even count and a count outside {1,4,5}. Every count of the gap tail is also a full count, since its total is strictly smaller than every preceding atom. This proves the claimed extension.

## Explicit nonstationary sufficient condition

Call a block standard binary if its digit set is {0,...,b_n-1} (equivalently its positive coefficients are 1,2,...,2^(m_n-1)). For such a block, using the maximal ordinary input e=b_n-1 makes its backward map t -> floor(t/b_n): write t=b_n u+r, 0<=r<b_n; the unique digit d=b_n-1-r gives numerator b_n u. Therefore any consecutive run of standard binary blocks whose product of bases exceeds floor(sup C_n) has a constant composite at its start, and any earlier finite prefix of maps preserves constancy. If such runs occur arbitrarily late, synchronization holds after every block cut.

This gives many nonstationary Cantorval examples covered by the theorem. For instance choose b_n=4 throughout, with each block either coefficients (1,2) or (2,3), the latter infinitely often, and the former also infinitely often. Both give complete residues modulo 4. Every normalized tail total lies between 1 and 5/3, hence at most two carry states. A single binary block synchronizes; infinitely many suffice for the every-cut hypothesis. Blocks are globally sorted after sorting each block because 3/4<1. At every (2,3) block the smaller atom 2/B_n exceeds the entire remaining tail C_n/B_n, so there are infinitely many strict gaps approaching zero. The tail has interior by the covering argument; hence it is a Cantorval, with bounded spectrum exactly {1,2} by parity and the two-state bound. Nonperiodic choices of block types give genuinely nonstationary ordered coefficient schedules. More generally one may use bounded families of larger complete-residue blocks and interleave sufficiently long binary runs, with no stationarity assumption.

## Scope

This is an exact sufficient obstruction and an explicit route beyond eventual periodicity. It does not show that arbitrary bounded positive-measure achievement sets admit mixed-radix complete-residue decompositions or synchronizing prefixes. Those are additional structural hypotheses. The original unrestricted MZ {1,3} Cantorval and {1,4,5} questions remain open beyond the classes proved here. The finite four-state algebra and least-collision combinatorics are certified by [FourPhase18.lean](../certificates/FourPhase18.lean) (five standard-only printed declarations, kernel checked on Lean 4.36.0-rc2 with --error=hasSorry); the real-series and carry bridges remain analytic.
