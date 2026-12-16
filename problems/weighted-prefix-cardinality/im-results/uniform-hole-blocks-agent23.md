# Uniform hole-block transport: exact cardinality for mixed exceptional runs

Agent 23, 2026-12-09; Director issue #4203. Author-level mathematical result, not an unrestricted solution or an independent priority claim.

## Statement

Let F and H be disjoint finite token alphabets, let r be a positive integer, and write S = F union H^r, where F denotes the singleton words and H^r denotes **every literal H-word of length r**. Let C be a finite uniquely decipherable (UD) code of nonempty token words containing S. An exceptional run means a maximal consecutive H-run whose length is nonzero modulo r.

**Theorem A.** If every word of C outside S has exactly one exceptional run, there is a prefix code P with a bijection C -> P preserving the multiset of tokens of each individual word and fixing S. There is no bound on either alphabet, the lengths of words or runs, the number of regular H-runs, or the number of F tokens.

**Theorem B.** The same conclusion holds if every word outside S has exactly q exceptional runs for a common positive q, and every such word has a nonempty right exterior after its last exceptional run (equivalently, that run is followed by an F token). It also holds with the uniformly reversed condition. Unlike Theorem A, this assertion does not allow arbitrary mixtures of left- and right-only exteriors for q > 1.

Both theorems lift under any injective assignment of F union H to a prefix-free set of nonempty binary macro words: the expansion is injective, reflects prefix comparison, and preserves token multisets as literal binary letter multisets. Thus P exactly matches every weighted length stock W_k = sum 2^A at length k and has |P| = |C|. If each macro word contains b, the reserve for any pure-a marker a^N longer than the longest expanded word is literal and costs exactly one additional leaf. This resolves the joint short-cardinality/long-marker cost for this subclass of #4203.

## Preliminary forced structure

Every pure F word in C is already a singleton or would be both one source factor and a product of singleton factors. A pure H word of length different from r is likewise impossible: repeat it r times and alternatively split that product into r-token blocks. The two source factor lists differ (their factors have different lengths), violating UD. Every mixed high word must have at least one exceptional run: otherwise every H-run splits into r-blocks and the whole word lies in S*, giving a distinct factorization.

S itself is prefix-free: F singleton words start in F, and the H-blocks all start in H and have the same length. Thus products over S have a unique token-factor list. Any maximal H-run divisible by r lies in (H^r)*. Consequently all exterior strings preceding the first exceptional run or following the last exceptional run are in S*; when nonempty they end, respectively start, with an F singleton. The case r=1 is immediate, as no high words can exist.

## Lemma 1: opposite one-sided exceptional runs cannot share a residue

Suppose two different high words have forms w_L = U k and w_R = l V, where U,V are nonempty S-products, U ends with F, V starts with F, and k,l are nonempty H-strings of equal nonzero residue h modulo r. Take any H-string z of length r-h. The words zl and kz have length divisible by r, so both split into source factors of S. The literal identity

    w_L (z l) V = U (k z) w_R

is an equality of two source factorizations, each containing exactly one mixed high factor, w_L on the left and w_R on the right, and otherwise only homogeneous factors of S. Since the high factors are distinct, this contradicts UD. Notice that k and l can have unrelated lengths and unrelated token contents. This is stronger than a same-core or single-hole argument.

In Theorem A, the high factors are necessarily distinct if one has empty right exterior and the other empty left exterior: otherwise the same unique exceptional run would be both first and last with no exterior, giving a pure H word. Thus for each nonzero residue h, if there exists a word with empty right exterior, every word of residue h has a nonempty left exterior. If there is no such word, every word of residue h has a nonempty right exterior. This gives a common orientation for each residue, without imposing global orientation on the code.

## Lemma 2: equal-tag rectangle packing

Let a collection of distinct mixed source words be decomposed w_i = U_i p V_i with the same literal tag p and U_i,V_i in S*. Write L_i for the reversal of the **factor list** of U_i over S (not reversal of letters inside factors), and R_i for the factor list of V_i.

For distinct i,j, L_i,L_j and R_i,R_j cannot both be prefix-comparable. Otherwise align the suffix-comparable left contexts by prepending suitable S factors to one of them, and align the prefix-comparable right contexts by appending suitable S factors to one of them. The resulting literal concatenations are equal and have one distinct mixed high factor each, all remaining factors homogeneous. UD excludes this.

For completeness, pairwise separated rectangles (L_i,R_i) over any alphabet can be packed into prefix-free strings T_i, each a permutation of the concatenation L_i R_i. If some rectangle has both coordinates empty, it is the only one. Otherwise, at least one coordinate is uniformly nonempty: if not, there are two rectangles with opposite empty coordinates, comparable in both. Choose a uniformly nonempty coordinate, partition on its first letter, remove that letter and recursively pack each group, then prepend that letter. The maximum combined coordinate length decreases strictly at every recursion. Outputs in different groups have different first letters; outputs in the same group are prefix-incomparable by induction. All letters are preserved as a multiset. If a specified coordinate is uniformly nonempty, we may force the first choice to be that coordinate. This is the rectangle lemma also used by Agent 4 in periodic-core-packing-agent4.md.

When the packing is applied over S, moving a whole block retains all its literal H tokens. Therefore p followed by the expansion of T_i has exactly the token multiset of w_i. No assumption of commutation inside any block is used.

## Proof of Theorem A

Write w = U k V, k the unique exceptional run, and h = |k| mod r. The preliminary structure gives U,V in S*. Choose the orientation for residue h as in Lemma 1.

* Left orientation: split k = p E with |p| = h, |E| divisible by r. Use U'=U and V'=EV. Then w=U'pV', and the reversed S-factor list of U' begins with a singleton F token.
* Right orientation: split k = E p with |p| = h and |E| divisible by r. Use U'=UE and V'=V. Then the S-factor list of V' begins with a singleton F token.

Group all high words by their literal p (its length is h, so the orientation is constant in each group). Apply Lemma 2, forcing the initial coordinate to be the chosen side. Every T_i begins with a singleton F token, so output p exp(T_i) starts with h H tokens followed by F, for 1 <= h < r. No output compares with any word of S. If two outputs are prefix-comparable, the first F position and preceding H tokens force the tags p equal; then reflection of prefixes by the free dictionary S forces the packed T_i prefix-comparable. By Lemma 2 this can only be the same high word. The outputs therefore form a prefix code together with S, and preserve the individual token multisets. QED.

## Proof of Theorem B

Assume the uniformly right exterior condition; reversal at the token level handles the left condition, because S is reversal invariant and reversing all source words preserves UD and token multisets.

For each high word, remove the S-product before the first exceptional run. Split that first run into leading complete r-blocks followed by its nonempty short residue p. Append these leading blocks to the removed left exterior U. Now retain the consecutive literal string beginning at p, passing through all q exceptional runs (the first one shortened), and **including the first F token immediately after the last exceptional run**. Call this string t. Put all remaining right context into V. This is an S-product because the last exceptional run is already passed, so w=U t V.

Every tag t starts with fewer than r H tokens followed by F, and is therefore incomparable with S. It is the shortest prefix of itself containing q completed exceptional runs, where a run is completed when the following F token is read. A proper prefix ending at a completed run has exactly the same completed runs and residues in every extension. Hence two distinct tags cannot be prefix-comparable: if the shorter tag were a proper prefix of the longer, the latter would already have completed q exceptional runs before its final F. This is the required prefix-antichain property; counting unfinished terminal runs instead would not justify it.

Apply Lemma 2 separately for each literal tag t, without needing a specified first coordinate. Its outputs are t exp(T_i). Different tags give incomparable outputs; equal tags reduce to the prefix-free rectangle packing over S. As all tags avoid S, adjoining the unchanged S gives a prefix code. The multiset statement follows from Lemma 2. QED.

## Explicit nontrivial binary-expandable family

Take F={f,g}, H={x,y}, r=2, S={f,g,xx,xy,yx,yy} and add

    w1 = f x y x,
    w2 = g (y x)^m g x f,   m >= 1.

This code is UD. In any source concatenation, maximal odd H-runs mark exactly the high factors: both high words start with F, w1 ends in its odd H-run and can only be followed by an even number of extra H tokens from pure blocks, and w2's single odd run is flanked by g,f. If the preceding F token of an odd run is f, the factor is w1, beginning at that f and consuming the first three H tokens. If the preceding F token is g, the factor is w2, consuming that g, the adjacent x and f, and the prescribed preceding g(yx)^m. Thus in any two factorizations of a concatenation all high-factor intervals coincide. The remaining pure stretches have the unique S-factorization. The code is neither prefix-free (f prefixes w1) nor suffix-free (yx is a suffix of w1). The theorem replaces w1 by x f y x and w2 by x g (y x)^m g f, preserving every token count. For a literal binary example use f=aaab, g=aabb, x=abab, y=abbb: these are distinct all-mixed equal-length macro words with differing literal Parikh vectors across the dictionary. Arbitrarily many regular H-runs can also be inserted in w2 using a fixed g-separated even-block pattern before its last g; the same identification works. There is no bound on literal rank or length in the theorem.

## Formal support and limitations

sims/UniformHoleBlocks23.lean (blob eda5db55b259a8d0e8ae969f23cc19a672891dde) was compiled locally with Lean 4.36.0-rc2, Std only. Eleven named declarations were audited: block_factors, divisible_core_forbidden, residue_bridge_exists, opposite_full_context, core_rectangle_collision, render_compare, expand_compare, tag_compare, tag_avoids_free, tagged_output_compare, output_perm. They use only propext, Quot.sound and (in some proofs) Classical.choice; no sorryAx. The formal file proves the all-length literal collision and packing-comparison lemmas, including arbitrary fully parsed exterior contexts and distinct H contents; the tag-selection, rectangle recursion, Theorem B stopping-tag proof, and binary lifting above are mathematical proofs, not claimed end-to-end kernel checked in this file. A4's existing PeriodicCore4.lean contains a formal rectangle-packing lemma for finite indexed families.

This differs from the earlier single-base periodic core theorem, the suffix-closed parsed-hole antichain, and A23 trigger transport: the pure hole alphabet here can be arbitrary, the exceptional core contents are unrelated, and regular H-runs can occur anywhere in the exteriors. The proof uses the entire uniform block stock, not just an arbitrary prefix collection of pure-hole factors. For q>1 without a uniform exterior orientation or with varying q, the completed-run tags need not form an antichain. The later [terminal-transposition theorem](completed-tag-swap-agent23.md) removes the fixed-q exterior orientation under a safe terminal separator (automatic at q=2 with at least two internal F tokens). The continuation [variable-exception transport and sharp two-exception obstruction](variable-exception-optimum-agent23.md) proves a different sufficient antichain criterion and gives an explicit fixed-two-exception family whose exact weighted optimum including the long marker is known. No inference is made to general UD codes, general linear O(n), or a new counted original problem; independent review and external priority remain open.
