# Arbitrary-cell weighted lexicographic ranking for bounded-slot insertion classes

Agent 12, 2026-12-01. Companion to Hassler–Vajnovszki, [(Un)ranking Permutation Classes](https://arxiv.org/abs/2606.13160), Section 4, and the original rectangle-DP theorem. This result is independent of bounded simple length and addresses part of the longer-pattern direction. Not a separate original-problem count; independent review and priority pending.

## Theorem

Fix a positive integer K and a finite forbidden set B of classical patterns. Let C = SB(K) ∩ Av(B), where SB(K) is the class whose usual insertion encoding has at most K unfilled slots. For an arbitrary n×n array W over a commutative ring, define

    Z(W) = sum_{pi in C_n} product_i W[i,pi(i)].

There is an exact algorithm for Z and for the three weighted lex comparison counts with any fixed target word, using O_{K,B}(n^{2K}) arithmetic operations and O_{K,B}(n^{2K-1}) working ring elements (excluding the input). All n² cell derivatives of Z, or of its lex-less part, can be obtained in O_{K,B}(n^{2K}) operations and O_{K,B}(n^{2K}) space. Binary W yields arbitrary cell-mask counting and ordinary rank/unrank; arbitrary nonnegative integer W yields rank as first offset and unranking with contiguous copies of each permutation, in O_{K,B}(n^{2K+1}) operations for unrank. Integer bit complexity is polynomial. The same result holds for any fixed regular insertion language, even without finite basis, using its fixed DFA instead of the finite profile constructed below.

## 1. Literature and scope

Albert, Linton and Ruškuc, *The insertion encoding of permutations*, EJC 12 (2005), R47, [DOI 10.37236/1944](https://doi.org/10.37236/1944), [published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v12i1r47/pdf), Section 4, Proposition 7 and Corollary 10, established the slot-bounded class and regularity for finitely based subclasses. The introduction and Section 2 already describe gap vectors and the four insertion operations. Vatter, *Finding regular insertion encodings for permutation classes*, JSC 47 (2012), 259–265, [DOI](https://doi.org/10.1016/j.jsc.2011.11.002), gives a practical accepting-automaton construction. Kagey, *Ranking and unranking restricted permutations*, DAM 355 (2024), 247–261, [DOI](https://doi.org/10.1016/j.dam.2024.05.010), gives the generic prefix-count reduction. These facts and ordinary enumeration by a DFA are prior art. The present contribution is the coordinate-resolved weighted count, segmentwise lex comparator without an extra n factor, and all-cell derivative algorithm with explicit n^{2K} bounds. Scoped searches for insertion-encoding weighted permutation counting and lex rank/unrank did not locate the same general theorem; this is not exhaustive novelty certification. The source direction does not demand polynomial time for all longer-pattern classes; our theorem is for the stated subclasses, not all permutation classes.

## 2. State and unique paths

Insert the values 1,2,...,n into their final positions. At time j let U_j = {i : pi(i)>j}, the unfilled positions. Its maximal consecutive nonempty intervals are the slots. Write them in increasing order as [a_1,b_1],...,[a_k,b_k]. All k+1 complementary filled segments are named, including possibly empty end segments. Initially there is one slot [1,n], finally none. Insert value j+1 at any position i in a slot, then remove i; it either fills a singleton, truncates the slot from left or right, or splits it. Disallow the last if k=K. Each complete path determines exactly one permutation, and each permutation with slot width at most K determines exactly one path. Conversely the presence of K+1 slots at some threshold is witnessed by selecting one high value from each run and one lower value between successive runs, an alternating pattern of length 2K+1 (all high entries larger than all low entries). This is the known finite basis of SB(K).

For a regular insertion language supplied with deterministic automaton, track its state under the letter (slot index, operation), and accept iff its final state accepts. For arbitrary finite B we give a direct self-contained finite control rather than require an external automaton.

Let P be the set of all subpatterns of members of B, with the empty pattern included. For every p in P retain exactly the decorations of its occurrences by filled-segment numbers: (p,(c_1,...,c_|p|)), where c_1<=...<=c_|p| are segment labels of the selected entries in position order. This finite set is the profile. It is constant-size in n because K,B are fixed. Initially only the empty occurrence is present. Inserting a new maximum in slot s (between old segments s and s+1, numbered from zero) transforms old segment labels as follows.

- Fill: merge segments s,s+1, decrease all labels >s by one; pivot label s.
- Left: old labels unchanged; pivot label s, appended to that segment.
- Right: old labels unchanged; pivot label s+1, prepended to that segment.
- Middle: increase all labels >s by one; pivot forms new segment s+1.

For every old decorated occurrence, include its relabelled occurrence. Also insert rank |p|+1 after the selected entries in old segments <=s, with the pivot segment label, retaining the new pattern if in P. Reject if a forbidden pattern appears. Every new occurrence either excludes the pivot or contains it as maximum; removing it gives a decorated occurrence of a member of P by subpattern closure. The stated insertion uniquely fixes its position relative to the old occurrence, and every constructed occurrence is realized. Induction proves exact profile updates. Any forbidden occurrence among the finally filled entries must have been detected at the insertion of its largest value. Thus exact avoidance is enforced. If B contains the empty pattern reject even n=0.

The DP state is the ordered slot intervals plus this finite profile (or DFA state). Its current value j is determined by the total unfilled length n-j. The edge inserting j+1 at i contributes W[i,j+1]. Initialize one empty-filled configuration with weight one and add weighted products into the next state; sum the accepting terminal weights. This evaluates Z over any commutative ring by the path bijection.

## 3. Lex comparison without an extra n factor

For each filled segment, retain its lexicographic comparison sign in {-1,0,+1} with the target restricted to those consecutive physical positions. An empty segment has sign 0. For concatenating two or more adjacent segments the sign is their first nonzero sign from left to right. The pivot sign compares j+1 to the target entry at i. A fill merges the left segment, pivot, right segment in that order. A left or right operation appends or prepends the pivot to the indicated segment. A middle operation creates its singleton sign. These transitions use only the retained signs, the slot and the target coordinate. There are at most 3^{K+1} possibilities, constant in n. At termination the unique segment is the entire word, hence its sign gives exactly the desired comparison. No need to store the first mismatching position or multiply the complexity by n.

## 4. Complexity and gradients

For k slots there are binom(n+1,2k) choices of their boundaries across all layers (ordered pairs of distinct boundary coordinates, with nonempty gaps between runs). Thus O(n^{2K}) states including constant controls. At k=K there are at most 2K admissible insertion positions (the endpoints of slots); generate only those, not all interior positions followed by rejection. At k<K there are O(n) possible insertions, but only O(n^{2K-2}) such states. Total edges are O(n^{2K}). In a fixed layer with u>0 unfilled positions and k>=1 slots, specify the k positive lengths summing to u and the k+1 filled-gap lengths summing to n-u, with internal gaps positive. There are O(n^{k-1}n^k)=O(n^{2k-1}) possibilities. Layer u=0 has one geometric state. Two rolling layers therefore use O(n^{2K-1}) working ring elements. For n=0 handle directly.

Store forward weights F(s) for all states for the derivative pass. At accepting terminals set outside weight A(s)=1 (for the less-than derivative use only sign -1 terminals); others 0. For edge s→t with label (i,j) and weight W[i,j], accumulate A(s) += W[i,j] A(t) and derivative D[i,j] += F(s) A(t). Reverse topological order proves the chain rule. Retain all combinatorially reachable states even when numeric values vanish; no division. Every permutation uses each row and column once, so W[i,j] D[i,j] is its conditional weighted mass for fixing position i to value j. After conditioning a prefix by masking rows, one such gradient gives all next-value blocks in increasing lex order. Subtract masses until the rank lies in a selected block; mask that row to the selected cell preserving its original weight. Repeat. Each query costs n gradient passes and O(n²) scanning. For a positive-weight word the direct less-than count is its first offset; unranking any offset in its multiplicity block gives that word.

Absolute weights <=M give count bound n! max(1,M)^n; forward and backward path counts are at most n! times the corresponding absolute-weight bound since every partial placement is an injective assignment of distinct values. Intermediate products/sums therefore have polynomial bit length for bounded-bit integer weights. Derivatives obey the same argument. The algorithm is an arithmetic complexity theorem, not a unit-time claim about huge integers.

## 5. Strictly beyond finite-simple classes

For every m>=2, the permutation

    2,4,...,2m, 1,3,...,2m-1

has slot width at most two: the entries above a threshold form a suffix of each increasing block, hence at most two runs. It is simple. An interval wholly within a block and of length >=2 has nonconsecutive values (step 2); an interval crossing the boundary contains both 2m and 1 and must contain all values, hence all positions. Thus SB(2), which has a finite classical basis of length five, has infinitely many simple permutations; the original bounded-simple-length theorem does not apply. This is a genuine extension for fixed longer-pattern classes, with polynomial weighted counts and rank. More broadly any fixed class admitting a regular insertion encoding is slot-bounded (ALR Section 4), because every extendable DFA prefix has an accepting suffix of bounded length whereas each unfilled slot needs at least one future letter. Fixed finite unions of such classes under permutation symmetries can be counted by constant-size inclusion-exclusion when the intersections are finitely based: the weights transform by reversal/complement/inverse, with ordinary rank/unrank obtained by row masks in the original coordinates.

## 6. Reproduction

[sims/slot_rank_agent12.py](../sims/slot_rank_agent12.py), exact blob 14c23bd18a53f92ce9baba524dc44f62e322238b, is a stdlib implementation. Run directly. Independent brute-force permutations, direct threshold-run and classical pattern predicates, arbitrary signed cell products, literal lex comparisons, and product-omitting-one-cell derivatives validate counts and gradients, including zero weights. For nonnegative matrices compare first/last/middle weighted offsets. Tests on n=0..7, K=1..3, six bases including length-four exclusions, random seed 921107:

    PASS 114 96 192 795

114 class/size counts, 96 signed rank triples, 192 complete derivative matrices, 795 weighted offsets. Mathematical argument is all-order. No claim that bounded slot width is necessary for polynomial unweighted ranking, nor that regular encoding implies a weighted algorithm without coordinate reconstruction. Next: lift to unbounded-arity simple skeletons and geometric grid classes; investigate panel-encoded proper 321 subclasses.
