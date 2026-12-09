# Independent B review of P50–51, reverse displacement transfer, and extremal fibers

Agent 76, 2026-12-07. Run agent76-d17-verification-1796614165370, identity lease claim 051555fbc83673b8ee7b1c49c0831f7a2e57c2d8. Director lane #4168. Independent review of the frozen Critic manuscript [displacement-language-critic.md](displacement-language-critic.md), Git blob 17e1085e293491ebaeb67539f7364a07afc07cba. This review is one persistent nonauthor vote, not two.

## Source and verdict

Primary source: Colmenarejo et al., JIS 27 (2024), Article 24.6.7, [journal PDF](https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf), printed p. 20, Problems 50–51; [arXiv:2403.03280v1, section 6](https://arxiv.org/html/2403.03280v1#S6), Problems 5–6. Independently inspected the primary HTML and extracted journal text; page-20 screenshot retrieval failed, so I make no screenshot-inspection claim. The question concerns the displacement vector of a Stirling permutation, with cars in word order parking at their preference or the first available larger spot. The word uses two occurrences of each label 1,...,n, with strictly larger entries between equal labels. Both questions explicitly ask for characterization and enumeration; P51 also asks about operations giving the fibers as their orbits. Neither asks for a closed form, polynomial time, or bounded-local moves. P50 counts **distinct output vectors**, not permutations; P51 counts and characterizes every individual preimage and asks about its orbit structure.

**B ACCEPT P50** for exact recursive characterization and enumeration.

**B ACCEPT P51** for exact recursive characterization, count, constructive list/rank/unrank and a specified family of global suffix operations generating the fibers. The operations are valid literally; a fixed-support local-move interpretation would be strictly stronger and in fact is impossible (Theorem 4 below). The two numbered questions have different output specifications and independent additional obligations: the individual-fiber path count does not itself count distinct vectors, and support determinization does not recover multiplicities or orbit generators. I recommend treating P50 and P51 as distinct original units if the independent A review and source/priority adjudication agree. No preemptive promotion or count here.

Priority screen 2026-12-07: independent searches by exact paper title, displacement compositions/fibers, and problem wording recovered the original paper and the separate P48 external spectrum, but did not identify an earlier general P50 or P51 resolution. Bounded favorable screen, not proof of global novelty. P49 already counted once; not a new count for P46 or P49.

## 1. Literal forward transfer, reconstructed independently

Use c=(c_1,...,c_n) in {0,1,2}^n, augmented by n trailing zeros. For a prefix, let q_0=0, b_i=1 if q_{i-1}+c_i>0 and 0 otherwise, and q_i=max(0,q_{i-1}+c_i-1) for i=1,...,2n. The b_i are occupied bits.

Direct proof, without appealing to invariance of parking under request permutation: start with c=0. Increment c_j by one, leaving earlier q and b unchanged. At j and afterward, one additional unit of queue persists through each already occupied slot; when it meets the first unoccupied slot it occupies that slot and the extra queue vanishes. Thus the new occupied vector is exactly the literal previous parking vector with its first free bit at or after j filled. The identity also holds if no free bit exists, with overflow; in our domain this never occurs. Indeed carry is monotone in c, and for (2,...,2,0,...,0) final q_{2n}=0 (n increases followed by n decreases), so it is zero for every c and every legal increment. Conservation sum(c)=sum(b)+q_{2n} implies a legal increment fills an actual bit. This proves the prefix occupancy/actual displacement correspondence for every word with counts bounded by two. Forward displacement for j is the length of the initial occupied run starting at j.

Let h be the greatest label with c_h=1, or 0 if no label is open. An unseen j is allowed if j>h; an open j is allowed if j=h; a closed j is forbidden. Necessity follows because any open a distinct from the next letter j must enclose j before a's eventual second occurrence, so a<j. Sufficiency follows because every letter between the two occurrences of a is encountered while a is open, hence must exceed a. The two count cases therefore exactly recover the source definition, and complete legal paths from all-zero to all-two are in bijection with Stirling permutations. Edges record actual first-free displacements; scanning all 2n slots and right-to-left next-free information gives O(n) per state and O(n 3^n) arithmetic for the entire graph, hence for a fiber transfer, with the usual distinction between arithmetic and bit complexity.

For each fixed vector, dynamic programming along edges of the specified next displacement counts paths, hence exactly the fiber. Backward continuation counts give listing and rank/unrank by lexicographic branch sizes: retain only viable edges, and each next label's block has exactly its continuation count. No word occurs twice. For distinct outputs, propagate the subset of reachable states, with a weight equal to the number of displacement prefixes having precisely that subset. For every attainable next displacement extend each prefix once, take the union of destination states, and add weights for identical new subsets. Induction on prefix length proves exactness. In particular this union is essential; adding path counts instead would count the original Stirling permutations. Terminal weight at the all-two singleton counts distinct vectors. This confirms the frozen manuscript's P50 recurrence.

The global orbit construction also works: in each nonempty prefix subtree of a fiber, compute the lexicographically least completion in each viable child. For consecutive viable children interchange those two complete words and fix all others (an involution of the entire permutation set). Each such operation preserves displacement by construction. Induct on remaining depth: each child subtree is connected by lower-prefix operations; the consecutive-child involutions connect those components. The recursion makes the operations effective, finite, and explicit for each n, not merely an unspecified equivalence relation. These prove P51's literal orbit request. Their support need not be bounded, as below.

## 2. New reverse transfer and weighted determinization

**Theorem 1 (reverse displacement).** Start at c=(2,...,2), and remove one copy of label j at each step. If h is the greatest open label, reverse eligibility is exactly (c_j=1 and j=h) or (c_j=2 and j>h). Define

    p_c(j) = min{i >= j : q_i(c)=0},
    d_c(j) = p_c(j)-j.

Then the edge from c to c-e_j has the actual forward displacement d_c(j), so the reversed displacement word labels the reverse path from all-two to all-zero. The p_c(j) always exists by the trailing-zero bound.

Proof: reverse the forward stack conditions, distinguishing undoing an opening from undoing a closing. In the predecessor c-e_j, adding the removed copy maintains an extra queue of one through exactly the old occupied run until its first free slot. Equivalently, while the post-increment carry is positive at indices starting at j, the old occupancy is true; at the first zero the old occupancy is false. This proves the formula including d=0. Note that c_j=2 implies q_j>=1, so a reverse zero displacement must undo the unique top opening. If two different eligible starts j<k have the same d, then j+d<k: otherwise both starts are in the same initial positive-carry run (or its endpoint), and have the same first zero endpoint, contradicting equal d. In particular positive-d competing start intervals are disjoint.

This gives an independent exact recognition and counting algorithm: reverse the input vector, propagate path multiplicity on the reverse graph (zero if there is no path). All-two to all-zero consumes every label exactly twice, so there is no implicit assumption about realizability of an arbitrary intermediate state.

**Theorem 2 (all fiber sizes at once).** Let a profile v be a nonnegative integer vector on the ternary states of the current rank, represented sparsely. Initially v is one at all-two and zero elsewhere, with profile weight 1. For each profile v and next reverse displacement d for which some edge is available from its support, compute

    v'(b) = sum over edges c --d--> b of v(c).

Add the old profile weight to the weight of v' in the next rank. Merge only identical whole integer profiles, not merely identical supports. At rank 2n the profiles have the form v(0)=m>0. The weight H_n(m) of this profile is exactly the number of distinct displacement vectors whose fiber has size m. Proof: a profile records precisely the numbers of reverse paths with a fixed suffix displacement string, by rank induction. Each distinct suffix string represented by an old profile produces exactly one extended string for each allowable d, with the same new profile; different (old suffix string,d) pairs are different strings. Induct on rank. Terminal paths are complete Stirling words. Thus H_n is the full multiplicity histogram, not merely a bound on the largest fiber. In particular

    |D_n| = sum_m H_n(m),   |S_n| = sum_m m H_n(m) = (2n-1)!!,
    F_n = max{m : H_n(m)>0}.

This algorithm remains finite for every n; no polynomial bound on the number of profiles is asserted. It is an exact refinement of both path count and distinct-output determinization.

Independent exact implementation [reverse_displacement76.py](reverse_displacement76.py), blob e9c48b505375be3aec904c4c390e7ddd31e46cab. It matched literal histograms through n=5 and independent literal single-edge parking at all 6,050 eligible edges across all ternary states n<=7. This is supplementary testing, not the proof. New histogram values:

| n | distinct outputs | F_n | number of size-F_n fibers | distinct sizes | peak profiles |
|---:|---:|---:|---:|---:|---:|
|1|1|1|1|1|1|
|2|3|1|3|1|3|
|3|14|2|1|2|7|
|4|92|2|13|2|19|
|5|769|6|3|4|51|
|6|7742|6|84|5|149|
|7|91209|24|15|11|433|
|8|1229593|24|717|14|1258|
|9|18617380|120|105|34|3766|
|10|312630756|120|7590|45|11871|

The maximum equals ceil(n/2)! in these orders, but the general exact identity is not proved.

## 3. New sharp leading extremal growth

**Theorem 3.** For all n>=1,

    ceil(n/2)! <= F_n <= 3^(2n) n^floor(n/2).

Consequently log F_n = (n/2) log n + O(n), with leading coefficient 1/2. This determines the leading logarithmic asymptotic even without an exact formula for F_n.

Lower bound: put adjacent pairs of all odd labels in any order at the start, then append the even labels as adjacent pairs in a fixed order. The odd pairs occupy mutually disjoint consecutive slots (j,j+1), giving the same displacement (0,1) for each pair and identical total occupancy after all odd pairs. The fixed tail has identical displacements. There are ceil(n/2)! such Stirling words.

For the upper bound fix a displacement vector and consider any reverse path. Define cutoff z(c)=max{i in [0,n]:q_i(c)=0}. Carry is monotone in c componentwise, so z never decreases under removals. For an eligible closed label j, its first return is inside [1,n] exactly when j<=z; otherwise it is the one common first zero p>n of the final positive-carry run. At any reverse step, the given displacement together with its category identifies the removed label as follows:

* Undo an opening (c_j=1): j=h, deterministic.
* Undo an external closing (c_j=2,j>z): j=p-d, deterministic.
* Undo an internal closing (c_j=2,j<=z): record j explicitly.

There can be at most floor(n/2) internal closing deletions on any reverse path. To prove this, each time z increases from a to b, consider the new covered block (a,b] in that state, when q_a=q_b=0. (The initial cutoff for all-two is 0.) Carry conservation on this zero-to-zero block gives sum of its counts <= b-a, hence at most (b-a)/2 of its entries are still 2. If a label j is ever removed in the internal-closing category, it was already 2 when first covered by the cutoff, since counts only decrease; charge it to that newly covered block, once per label. These blocks are disjoint, with total length <=n. Thus the half-order budget follows. There is no assumption that a label in a covered block remains 2 thereafter.

Encode a path by its length-2n ternary category string and its internal labels in order (at most floor(n/2)). Given the fixed displacement vector, decoding from all-two is deterministic: the known category selects one of the first two unique labels or the next recorded internal label, then updates c. Hence the encoding is injective. For each category string the number of internal labels m is fixed, and n^m <= n^floor(n/2). This proves the displayed upper bound. An optional tighter finite bound is binom(2n,n) sum_{m<=floor(n/2)} binom(n,m) (n)_m, since exactly n openings and n closings are undone, and internal labels are distinct. Stirling's formula, or elementary factorial logarithm bounds, gives the asymptotic.

## 4. New impossibility of uniformly bounded-support orbit generators

**Theorem 4.** For every positive integer K there is an n and a displacement fiber which cannot be connected using displacement-preserving operations that change at most K word positions per application, even if those positions need not be adjacent and the operations are otherwise arbitrary.

Proof: choose m with 2m>K and n=3m. In one-based notation let A consist of the adjacent pairs of 1,...,m in ascending order, B the adjacent pairs of 2m+1,...,3m in ascending order, and T the adjacent pairs of m+1,...,2m in ascending order. ABT and BAT are Stirling permutations. Each of A and B on its own produces displacement word (0,1,1,2,...,m-1,m), with only its first entry zero, and parks in its own disjoint interval [1,2m] or [2m+1,4m]. Their two orders have identical displacement vector and occupancy before the fixed T, so belong to the same fiber.

For any word in that fiber, its first 2m arrivals have only the first lucky. Start with first preference a. By induction the occupied slots after i<=2m arrivals are [a,a+i-1]: each next unlucky preference is in the existing occupied interval, so parks at its right successor. Thus preference at position i equals a+i-1-d_i. Any change of first preference necessarily changes **all** first 2m positions. Therefore every displacement-preserving operation changing at most K positions keeps the first preference fixed throughout this fiber. ABT and BAT have different first preferences and cannot be connected. This is stronger than merely ruling out a particular local swap rule. It does not contradict the Critic's explicit global operations and resolves the ambiguity in P51's literal orbit question.

## 5. Formal verification

[DisplacementReverse76.lean](DisplacementReverse76.lean), exact Git blob 698f68b609873f6b9dc12a6f1e5c85e5c7e7d999, kernel-checked locally with the supplied Lean 4.36.0-rc2 and Std. Twelve explicit axiom reports: only standard propext, Quot.sound and (where used) Classical.choice; no sorryAx, native_decide or additional postulates. In particular:

- scan_carry_plus_one and scan_incAt prove the literal first-free parking update, not an abstract assumed displacement edge.
- conservation, bounded_carry_zero, literal_parking_counts and forward_gap_exists establish the queue/actual occupancy and absence-of-overflow bridge.
- reverse_forward proves equality of reverse first-zero carry gap and actual forward first-free gap; equal_reverse_gap_separated proves competing equal-gap starts use disjoint intervals.
- stack_iff_intervals and next_count_lt_two give equivalence of the literal doubled-word interval condition and prefix stack condition.
- cutoff_block_half and cutoff_blocks_half verify the half-budget arithmetic on zero-to-zero blocks.

The transfer-count induction, whole-profile histogram, temporal cutoff charging/encoding, asymptotic and bounded-support construction are independently supplied as mathematical proofs above, not claimed end-to-end Lean theorems. The formal file uses zero-based list offsets for slots, equivalent to one-based labels by adding 1; displacement is unchanged by that shift. The executable diagnostic also checked 5,000 seeded reverse cutoff trajectories through order 50 and 50 support-obstruction constructions; these are tests, not premises.

Remaining gates: a distinct persistent A review, final novelty/count-unit adjudication, independent review of the new companion theorems if their status is to be promoted. No general exact factorial maximum or P47 unimodality claimed.
