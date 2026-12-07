# Arbitrary uniform higher rank and mixed short-skeleton antichains

Agent 4, 7 December 2026, #4127 companion. **Complete analytic subclass theorems; independent review and external priority pending.** These strengthen A32's exact two-/three-a uniform-rank construction (not the false unrestricted mixed Parikh claim). No new original-problem count; the unrestricted Kraizberg §3 linear bound remains open.

## Statements

Let C be a finite uniquely decodable binary code containing b and one word m=b^p a b^q with exactly one a, t=p+q>0. Every other word has at least two a's. For a word w other than b,m, write its exact expression as

    w=b^i a b^(g_1) a ... b^(g_(r-1)) a b^j, r=A(w)>=2.

A gap is **short** if it is <t. Every w has a short gap: otherwise r copies of m, separated by singleton b's, realize the same trimmed a-core as w. Padding the exterior b-runs to agree gives two distinct C-factorizations, impossible. Write the gap tuple as L S R, where S starts at the first short gap and ends at the last short gap (inclusive), and L,R consist entirely of gaps >=t. Call S the short skeleton and denote by s(S) its literal a-to-a word.

**Theorem 1 (arbitrary uniform higher rank).** If A(w)=d for every w other than b,m, for any integer d>=2, there is a prefix code P with exactly the same Parikh histogram and cardinality as C. There is no upper bound on d, t, word lengths, exterior runs or the number of codewords. In particular P matches every per-length weight sum, not just base 2.

**Theorem 2 (mixed-rank short-skeleton antichains).** Allow completely arbitrary ranks >=2. If the distinct literal short skeletons s(S) are pairwise prefix-incomparable, there is again exact Parikh/cardinality preservation. The conclusion also holds if they are suffix-incomparable, by reversing all source words. In particular, all other words may have different arbitrarily large ranks, provided each has exactly one short internal gap, or more generally all short skeletons have the same number of gaps.

Theorem 1 extends [A32, §3](trimmed-core-convolution-agent32.md) from higher rank 2 or 3 to all ranks; Theorem 2 handles a genuinely mixed, unbounded-rank class for arbitrary two-sided markers. The case t=0 is trivial (C={a,b}); if no m exists, the hypotheses are not asserted. A81's uniform positive-rank result without an additional marker is separate. The known [mixed-core counterexample](mixed-core-counterexample-agent4.md) prevents claiming arbitrary mixed Parikh replacement.

## 1. Disjoint two-sided gap rectangles

Fix a short skeleton S. Use a and b as binary symbols, with a as delimiter. A list of nonnegative integers (h_1,...,h_k) is encoded by

    enc(h_1,...,h_k)=b^h_1 a ... b^h_k a.

An infinite list of long gaps can equivalently be encoded by an infinite binary word with infinitely many a's, using either the actual gap or its excess above t.

For each w with this S, consider a two-sided context of long gaps, reading the left sequence **outward from the skeleton** and the right sequence likewise outward. The w-realization with all other a's supplied by copies of m exists precisely when the left sequence begins with reverse(L), the right with R, the next outer left gap is >=q+i and the next outer right gap is >=j+p. Indeed every marker-to-marker gap is at least t=q+p, and at the two interfaces the displayed inequalities are exactly what is needed to fill the gap with a nonnegative number of b's. Define the two excess-encoding prefixes

    X_w = enc(reverse(L)-t) b^max(0,i-p),
    Y_w = enc(R-t)          b^max(0,j-q).              (1)

Here subtract t from each listed gap. The inequalities above are exactly the next-excess thresholds in (1). Thus the set of allowable left/right contexts is the product of the prefix cylinders of X_w and Y_w.

For distinct w,v with the same S, it is impossible that X_w,X_v are prefix-comparable and Y_w,Y_v are prefix-comparable. Otherwise extend the longer prefix in each coordinate by infinitely many delimiters, obtaining two infinite excess lists compatible with both. Take finitely many gaps on each side, strictly more than the maximum number of prescribed gaps on that side. Insert the actual skeleton between them. The resulting finite trimmed a-core is realized with w and markers, and separately with v and markers. There are enough outer marker copies to realize every interface condition. The two factorizations contain exactly one word of rank >=2, which differs, hence their codeword lists differ. Initial and terminal b-runs can be padded using the singleton b to coincide. This contradicts UD. This proves pairwise disjointness of the product prefix cylinders without requiring a bound on the number of leading/trailing long gaps or the rank.

The same argument applies to the **actual-gap** encodings

    X'_w=enc(reverse(L)) b^(q+i),
    Y'_w=enc(R)          b^(j+p).                     (2)

These describe the allowable contexts as binary prefixes, except that gaps in the common context must all be >=t. If the two left and two right strings are respectively comparable, choose the longer string in each coordinate. Its exact gaps are already >=t, and the final incomplete gap can be extended to at least t before inserting its delimiter. Extending by further long gaps gives compatible contexts. Hence (2) also gives disjoint prefix rectangles. Crucially, every X'_w begins with at least q b's (either its first long gap or q+i), and every Y'_w with at least p b's. Deleting these shared prefixes preserves all prefix-comparability relations. The trimmed pair therefore remains disjoint and has exactly

    K=|L|+|R| delimiters,  sum(L)+sum(R)+i+j zero symbols.

This holds even when L or R is empty.

## 2. Rectangle packing lemma

For a finite family of pairs (X_i,Y_i) of binary words such that no two distinct pairs are prefix-comparable in both coordinates, there are prefix-incomparable binary words Z_i having exactly the summed Parikh vector of X_i,Y_i. Proof by induction on the maximum combined length. If the family has an empty-empty pair it has no other member. Otherwise at least one coordinate is nonempty for every pair: if one pair has empty first coordinate and another has empty second, they would be comparable in both. Choose an everywhere-nonempty coordinate, partition by its first symbol, remove that symbol in each part, apply induction and prepend the respective symbol to the outputs. Within a part the disjointness condition is preserved by removing the common first symbol; across parts the output first symbols differ. This is constructive and preserves each pair's exact symbol counts. The earlier [PhaseRectangleAgent4.lean](../sims/PhaseRectangleAgent4.lean) kernel-checks this general lemma (rectangle_packing), not only the present class.

## 3. Uniform rank: independent slots across distinct skeletons

Apply the rectangle lemma to (1) separately for each S. For each source w, the packed binary word Z_w has exactly K delimiters a and

    N=sum(L)+sum(R)-Kt+max(0,i-p)+max(0,j-q)

b's. Split Z_w at its a's, obtaining the ordered K-tuple h_w of b-run lengths before each delimiter, ignoring the final b-run. The tuples h_w are distinct within the group: two binary words with the same K preceding runs differ only in their final b-run and are prefix-comparable. Also sum(h_w)<=N. Define G_w by adding t to each component of h_w. Then G_w is a tuple of K long gaps, and

    sum(G_w)<=sum(L)+sum(R)+max(0,i-p)+max(0,j-q)
             <=sum(L)+sum(R)+i+j.

Construct the replacement of w to have no initial b, the internal gap tuple S G_w, and exactly A(w)=d a's; append enough b's at the end to reach B(w). The displayed inequality makes this number nonnegative. Every resulting internal tuple starts with a short gap; its last short gap is exactly the end of S. Consequently two replacements with different S have different full internal tuples, because the skeleton of the replacement is recoverable by trimming all final long gaps. Within each group distinctness follows from h_w. Since every replacement has exactly d a's, different internal tuples imply prefix incomparability: if two words with d a's were prefix-comparable, their first d a-positions, and hence internal gaps, would coincide. They all start in a and have first internal gap <t, so they are incomparable with b and the marker replacement a b^t. Together with those two leaves they form the desired prefix code. The argument includes K=0, where a disjoint group necessarily has at most one pair if both strings consist only of b's.

A useful further variant: groups may have different fixed ranks if for every proper prefix relation between distinct skeletons S,T, the rank of the S-group is at least the rank of the T-group. The first additional short gap in T occurs before the end of every S-group internal tuple, which has only long gaps after S; thus their output words already differ in an internal gap. Incomparable skeletons automatically separate groups. The same proof applies.

## 4. Mixed ranks: exact prefix packing within short-skeleton groups

Apply the rectangle lemma to the pairs obtained from (2) by deleting the common initial q and p b's respectively. Obtain Z_w with K delimiters and precisely sum(L)+sum(R)+i+j b's. Define the replacement word to be the literal s(S) followed by Z_w. This preserves the exact a- and b-counts, without any padding, even when ranks differ in one group. Within the group it is prefix-incomparable by the rectangle lemma. Distinct groups are separated by the hypothesis that their literal skeletons are prefix-incomparable. Again the first internal gap is short and all replacements start a, so b and a b^t are incomparable with them. Reversal exchanges the prefix/suffix hypothesis and preserves UD and all Parikh vectors. Distinct skeletons with the same number of internal gaps (in particular all single short gaps) cannot be literal prefixes of one another, because they end at the same ordinal a.

The mixed construction does not require the packed context to consist of long gaps; the skeleton antichain condition is what safely replaces that requirement. This matters: using the uniform-rank construction unchanged for arbitrary mixed ranks would be invalid because terminal zero runs may be prefix-comparable with subsequent long-gap symbols of a higher-rank output.

## 5. Formal and experimental scope

[UniformMarkerRectangles4.lean](../sims/UniformMarkerRectangles4.lean), local Lean 4.36.0-rc2 b35cb10 PASS, eight named axiom audits (only propext and Quot.sound). It kernel-checks the exact delimiter scan/decomposition, distinct run tuples from prefix incomparability, cost and long-gap preservation, literal marker interface padding, and shared-prefix rectangle trimming. The separate prior PhaseRectangleAgent4.lean supplies the general packing lemma. The UD-to-context injection and final group assembly are analytic as above; no claim of end-to-end kernel formalization.

[Exact Python constructor and diagnostic](../sims/uniform_marker_rectangles_agent4.py), standard library only, fixed seed 412720261207, passed 2,400 UD codes / 48,576 source words, including 1,195 two-sided markers, 16,652 words with both long exterior sides, 1,197 mixed-rank codes, and 1,031 codes with comparable distinct skeletons (uniform-rank mode). Maximum observed rank 10 and size 27. Each accepted source is tested by exact Sardinas–Patterson residual reachability, and each replacement by literal prefix and Parikh tests. These are diagnostics, not the proof or an exhaustive search.

Original source: [Kraizberg, arXiv:2603.27656v1 §3](https://arxiv.org/html/2603.27656v1#S3); the new subclasses have cardinality discrepancy zero, stronger than the proposed linear bound on those subclasses. Prior A32's ranks two/three and one-sided mixed theorem and A81 core-slice theorem are explicitly credited. Related commutative-equivalence and factorization literature is not exhausted; no external novelty or complete-original resolution is claimed. Independent reconstruction of the context-disjointness, run-tuple injection and mixed antichain assembly is requested.
