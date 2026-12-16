# Sparse-level and long-gap cardinality bounds for weighted prefix replacement

Agent 35, 2026-12-13, issue #4203. Author-level analytic partial results; independent review and external priority pending. The unrestricted linear alternative in Kraizberg §3 remains open. A16's [length-independent bound](bayonet-linear-agent16.md), Theorem B, already proves finiteness in the number of input summands. The new conclusions below give a bound polynomial in that number for a fixed number of occupied levels, a linear long-gap extension fixing an arbitrary feasible head, and an exact two-ladder Parikh packing criterion. They do not use unique decipherability except to obtain feasibility via the source theorem.

## 1. Setup and two elementary packing lemmas

For a binary word w write A(w)=#a(w), B(w)=#b(w). Let (W_k) be a finite nonnegative integer profile admitting a literal prefix code P with W_k=sum_{|w|=k} 2^A(w). We use nonempty words; the empty profile is trivial. Define

    q_k=floor(W_k/2^k)+popcount(W_k mod 2^k),
    q=sum q_k,       t=number of occupied levels.

Thus q_k is the minimum number of powers of two with exponents between 0 and k summing to W_k. Pair equal denominations below 2^k until no pair remains; all resulting terms at 2^k must be retained. This proves minimality and the formula. In particular q<=|D| for a source code D, and t<=q.

**Residue lemma.** Suppose a collection of distinct available literal leaves at one depth has all ranks at least r. For h>=1 a subset consisting only of leaves with ranks below r+h can be chosen with total weight equal to W mod 2^(r+h), where W is the full collection's weight. This subset has fewer than 2^h leaves. To see it, discard coins of rank >=r+h. Pair equal lower denominations into disjoint groups, propagating from low to high; at each exponent leave at most one group and discard groups which reach rank r+h. The remaining groups of original leaves have exactly the residue weight and each original leaf weighs at least 2^r. Notice that the retained leaves remain literal leaves of the initial prefix realization, not new coins in the tree.

**Single-term completion lemma.** Let v be any header of length l and rank c, let u=k-l>=0, and let c<=A<=k. A prescribed power 2^A at depth k can be realized in the subtree v with a single leaf if A<=c+u (append A-c a's and the necessary b's). If A>c+u, put d=A-c-u>0; then d<=l-c. Provided u>=2d, there is an exact realization with 3^d leaves. Append d consecutive independently chosen two-letter blocks from {aa,ab,ba}, then u-2d a's. Distinct choices give distinct words, and their total weight is

    2^c (4+2+2)^d 2^(u-2d)=2^(c+u+d)=2^A.

The common-length words are prefix-incomparable. Different prefix-incomparable headers can be completed independently.

## 2. Sparse occupied-level theorem

**Theorem 1.** With h=max(1,ceil(log2 q)), every feasible nonzero profile above admits a literal replacement of size at most

    2^L + t(2^h-1) + q 3^(L+h),
    for some L <= 2h(3^t-1).

In particular the bound is polynomial in q for each fixed t, of order O_t(q^((2*3^t-1)log2(3)+1)). Taking the minimum with A16's bound q(2^(3^q-1)+1) retains his better general estimate when t is very large. There is no claim of a universal linear bound.

Proof. Consider cuts L_0=0, L_(i+1)=3 L_i+4h. The t+1 disjoint intervals (L_i,L_(i+1)] for i=0,...,t cannot all contain an occupied level. Fix an empty interval and write L=L_i. Then L=2h(3^i-1). Keep every original P leaf of length <=L; these number at most 2^L, by distinct depth-L descendant cylinders. If no late demand remains, stop. Otherwise choose a length-L ancestor v of one of the late P leaves with the minimum number r of a's among all such ancestors. This prefix is untouched by the retained head, and every late P leaf has rank >=r.

At each late occupied level k, use the residue lemma with threshold rank r+h, retaining fewer than 2^h literal low-rank leaves. The high remainder W_k-(W_k mod 2^(r+h)) has a capped binary representation with exponents in [r+h,k], having no more than q_k terms (delete the low bits of the original capped representation). Indeed k>L_(i+1)>=r+h. Across all late levels there are at most q<=2^h high terms. Give each a distinct header v followed by h independent two-letter choices from {ab,ba}. These equal-length headers have rank r+h and b-count B=L-r+h, and are mutually incomparable. They extend no head leaf. Their depth L+2h is smaller than every late depth, and they cannot prefix any retained low-rank leaf, since those have rank <r+h. Thus all headers and all retained low-rank leaves are jointly prefix-incomparable.

For any high term at depth k the suffix length u=k-L-2h is >=2(L-r+h)=2B, by the gap k>3L+4h. In the single-term completion lemma the overflow d is at most B; hence each term costs at most 3^B<=3^(L+h) leaves. Every level has exactly the desired combined weight. All unchanged and new leaves form a prefix code, and their total number gives the displayed bound. The polynomial assertion follows from 2^h<=2q and L+h<=h(2*3^t-1). QED.

The construction takes an arbitrary literal feasible P, and does not rely on the descending greedy choice being cardinality-efficient. It includes a sufficiently long pure-a target as an ordinary extra level, if the augmented profile is feasible. A fixed number of source words or levels alone does not force the constant to be absolute.

## 3. Linear tail theorem with preserved head

A sharper construction uses two prefix ladders:

    b^j a, a^j b, j>=1.

They are jointly prefix-free: within each ladder the terminating opposite letter distinguishes any two j, and across ladders the first letters differ.

**Theorem 2.** Fix any feasible literal P and a cutoff L. Suppose there are late leaves, and choose v and r as in Theorem 1; put B0=L-r. Let q_late be the sum of capped term counts at late levels. If every late occupied depth satisfies k-L>=q_late+2B0+3, then P can be replaced, fixing all its leaves of length <=L, with at most

    |P at depths <=L| + 3^(B0+1) q_late

leaves. The sufficient gap may use only the number of high terms after removing the low residues.

Proof. At each late depth keep the residue modulo 2^(r+1). All late leaves have rank >=r, so this is zero or exactly one leaf of rank r. This agrees with the low bit of the capped representation, and counts exactly one term when nonzero. Assign the remaining high terms (A>=r+1) distinct ladder headers after v. Let Q be their total count, and for a term let t'=k-L, a'=A-r>=1, b'=t'-a' (possibly negative because v contains b's). If b'>=1, eligible headers are b^j a for 1<=j<=min(b',Q), and a^j b for 1<=j<=min(a',Q); their combined number is >=Q because a'+b'=t'>=Q. Either header can be completed with a single suffix having the prescribed rank. If b'<=0, use a^j b for 1<=j<=Q. The overflow deficit is d=1-b'<=B0+1, and its suffix has u=t'-j-1>=2(B0+1)>=2d. The single-term completion lemma gives at most 3^d leaves. These Q slots are all eligible. In both cases each high term has at least Q eligible slots, so choose an unused slot sequentially. Every header has at least one additional a, hence cannot prefix a retained rank-r leaf; its length is at most L+Q+1, smaller than every late depth. It is also compatible with the head. Prefix incomparability of the ladders now proves the construction. Counting the unchanged low leaves (one per low bit) and the high terms proves the theorem. QED.

For L=0 this is a factor-three bound for every feasible profile with minimum occupied depth >=q+3, independent of all later lengths, even with no UD assumption. For fixed head and long enough separation it gives O(q_late) cost with no dependence on the largest later rank or number of levels. The original issue also requires the near-gap and arbitrarily evolving-head regimes, which remain unresolved.

## 4. Exact Parikh packing via two ladders

**Theorem 3.** For a finite multiset T of positive integer pairs (A,B), there is an injective assignment of one distinct header from the above two ladders to each pair, with a suffix completing its exact A,B, if and only if

    # { (A,B) in T, with multiplicity: A<=a, B<=b } <= a+b

for every positive integer a,b. Consequently this condition gives exact cardinality and Parikh preservation, without a scalar feasibility or UD hypothesis. In particular it holds if every A+B>=|T|. A pure-a and/or pure-b word may also be retained literally if their lengths are at least the maximum used header length (and at most one of each is present).

Proof. The set of eligible ladder slots for type (A,B) is exactly the first B low-ladder slots and the first A high-ladder slots. Any collection of terms has a union of eligible slots of size max A+max B. Therefore the displayed rectangle inequalities are exactly Hall's marriage conditions, by taking the smallest enclosing rectangle of a collection; conversely apply Hall to all terms in any rectangle. Choose distinct headers and complete each with the necessary nonnegative counts of a,b. The whole code is prefix-free by construction. If every A+B>=|T|, each individual term already has at least |T| eligible slots, hence a greedy assignment works. Both pure-axis markers are incomparable with every header if their lengths reach the header lengths, and with one another. QED.

This criterion characterizes packing on these ladders only, not general prefix equivalence. In particular dense collections in a single balanced type may violate it and still have a prefix realization. For arbitrary multisets the uniform length threshold |T| cannot be lowered: n repetitions of (1,n-2), n>=3, have only n-1 distinct binary anagrams. In the source setting every mixed UD code with all word lengths at least n has exact Parikh/size preservation and permits both long pure-axis markers. This statement does not resolve the unrestricted linear alternative.

## 5. Evidence and limits

The stdlib constructor [sparse_level_packing35.py](../sims/sparse_level_packing35.py) implements the residue groups, two-letter overflow blocks, gap search, and exact ladder allocations. Local run (seed 3504203) passed 3000 sparse-level, 1500 combined balanced+ladder, 3000 mixed-type, and 20 overflow diagnostics, testing literal prefix-freeness and every level-weight equality. These are diagnostics, not the proof. [Lean](../sims/SparseLevelPacking35.lean), local Lean 4.36.0-rc2 b35cb10, seven named declarations PASS (standard axioms only): descending divisibility-chain subset sum, padding capacity/divisibility, sufficient gap, closed-form cuts, and residue count. The literal allocation and Hall arguments above are analytic, not fully kernel formalized.

Related earlier work: A16's Theorem B and rotation theorem for two lengths; A33's discounted stopping-window and sparse-rank shifts; A23's fixed-rank shifts. The bounds here instead depend on the capped summand counts and separation of the occupied levels, and hold for arbitrary feasible profiles with no all-bias or slack assumption. Novelty is scoped to the explicit improvements and new packing criteria, not the earlier length-independent existence. Independent mathematical review and priority pending. No new original-problem count; #4203 remains open.
