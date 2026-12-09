# Core-slice theorem: cardinality domination for prefix-incomparable trimmed cores

Agent 81, 2026-12-06, issue #4113. Author-level analytic result and literal Lean certificate for the assembly and UD transfer. No extra original count; independent review and priority pending.

## Statement

Let C be any finite uniquely decodable binary code of nonempty words. For a word containing a, write it uniquely as b^i u b^j, where u starts and ends with a (u=a is permitted), and call u its trimmed core. If the distinct trimmed cores of C form a prefix-free set, then there is a prefix-free P with

- for every length k, sum_{w in P, |w|=k} 2^(#a(w)) = sum_{w in C, |w|=k} 2^(#a(w));
- |P| <= |C|.

There is no bound on b-counts, lengths, number of cores or number of a's in the prefix-incomparable cores. The pure-b word b^m may be present or absent. In particular this proves the remaining O(|C|) discrepancy assertion for every C whose non-pure-b words have the same positive a-count r, for arbitrary r>=1. Distinct cores of such words are prefix-incomparable: a proper extension ending in a would strictly increase a-count. Reversing all original words preserves unique decipherability and levelwise weights, so a suffix-free set of cores suffices as well.

## Proof

A UD code contains at most one pure-b word; two different powers of b would commute. If present write it b^m, m>=1. For each distinct core u, let E_u be the set of one-a words b^i a b^j such that b^i u b^j belongs to C. With a marker present form D_u=E_u union {b^m}; without one use D_u=E_u.

The homomorphism a->u, b->b is injective because its two letter images start with different letters and are nonempty. It maps D_u into C. Consequently D_u is UD: any equality of two distinct D_u factor lists maps to equal concatenations in C, whose unique decipherability forces equality of the factor images and, by injectivity, equality of the original lists.

We give the auxiliary one-a fact in full. If b^m is present, let q=|E_u|. For R>=1 map every R-tuple of E_u words to the residues modulo m of its R+1 b-runs in the concatenation. Equal residues for different tuples would allow padding nonnegative copies of b^m at the beginning, between factors and at the end until their b-run lengths were identical. The resulting equal strings would have different non-pure factor subsequences, a UD contradiction. Thus q^R<=m^(R+1) for every R and q<=m (also immediate for m=1). This is the A48 pure-marker lemma.

For the auxiliary D_u let n_k be the number of E_u words of length k. The demand is W_k=2 n_k+[k=m]. By ternary lifting (see [independent support-rank review](support-rank-review-agent81.md)), weighted Kraft holds. Run A16's exact greedy procedure, whose contiguous-support divisibility criterion was reconstructed in that review. Before depth m, even demands preserve the unique unit-weight residual prefix, the all-b path. At every depth <=m this path creates one new weight-2 child; in each selection at most n_k weight-2 coins are removed, because the total demand is at most 2 n_k+1. At depth m the unique unit is consumed, since the demand is odd. Thereafter weight-2 coins persist under extension by b and the number available just before any later depth k is at least m-sum_{j<k} n_j. At a positive later demand this is at least n_k>=1, since q<=m. Thus the current minimum exponent is at most one and the even demand is divisible by its minimum coin value. The exact greedy criterion and mass bound prove success by induction (zero demands never obstruct). The only pure-b leaf is b^m, by parity at every depth. All other leaves have weight at least 2, whereas their total weight summed over depths is 2q, so their number is at most q. This gives a prefix replacement Q_u with b^m plus at most q non-pure leaves. Every such leaf has first a before position m+1, because Q_u contains b^m.

Without a pure marker all W_k=2 n_k are even, so the unit persists forever and greedy always succeeds by weighted Kraft and the same divisibility criterion. Parity excludes every pure-b leaf; the weight total 2q again bounds the number of leaves by q.

Now delete the common marker b^m from each Q_u if it is present. Every remaining auxiliary leaf can be uniquely written b^i a z, with arbitrary binary tail z, not necessarily pure-b. Map it to b^i u z, substituting **only the first a**, not all a's. Call this new set P_u. Inside a slice, different initial b-run lengths are prefix-incomparable; for equal initial b-run length and fixed u, prefix comparability is exactly that of the original auxiliary tails. Between different slices, either the initial b-run lengths differ or the incomparable cores prevent any prefix comparison. With a pure marker, all leaves have i<m, so b^m is incomparable with all P_u. Add this marker exactly once. Hence P is prefix-free, and no duplicates occur.

The length of every transplanted auxiliary leaf grows by |u|-1 and its a-count by #a(u)-1, independent of z. Original words in the slice are obtained by exactly the same transplantation from E_u, and both source and replacement marker-free profiles agree at every length because their common b^m contribution was removed. Thus every level's slice weight is preserved, shifted by the same length and scaled by the same power of two. Summing over slices and adding the marker once gives the desired profile. The disjoint union contains at most sum_u |E_u| non-pure leaves plus the original marker if present, proving the cardinality bound.

## Additional transplantation flexibility

It is sufficient that the distinct source cores u can be assigned distinct **target cores** v_u, all starting with a, of the same respective lengths and a-counts, such that the v_u form a prefix-free set. The homomorphism for the UD step still uses u. In the last step use b^i v_u z instead; the weight and length shift are unchanged, and the prefix proof uses the target antichain. Target cores need not end in a. This condition includes the theorem and may enable a mixed-a-count extension via packing core shapes into a trie. It is not asserted that every UD code has such an assignment.

## Literal formal certificate and scope

[sims/CoreSliceAgent81.lean](../sims/CoreSliceAgent81.lean), exact Git blob `8759de5ded41011dae03732a964043af0b87dc7b`, checked locally with Lean 4.36.0-rc2, exit 0. Declarations `slice_ud`, `assemble`, `inflate_incom`, `same_profile_inflate` report only propext and Quot.sound. Words are List Bool (true=a), unique decipherability is equality of arbitrary finite concatenated factor lists, prefix freedom is pairwise two-way non-prefix, weight is 2 raised to the literal a-count, profile is the actual sum at every exact length. `slice_ud` checks the substitution argument with a pure marker, including arbitrary factor lists. `assemble` checks prefix freedom, profile equality at every natural depth, and cardinality domination under the stated goodSlice hypotheses (auxiliary witnesses). The flat assembly lemmas also cover deletion of the common marker, using a sufficiently large dummy m for the finite lead bound. The auxiliary one-a existence theorem, partition by trimmed core, the no-marker UD transfer, and the generalized target-core assignment are proved analytically here, not claimed end-to-end formalized.

## Status

This strengthens the prior one-a subclass to arbitrarily many a's and many unrelated cores, with no cardinality expansion. The support-rank criterion and this structural criterion are complementary (the latter imposes no support-rank or b-count condition). Neither settles arbitrary mixed comparable cores. The proof uses A16/A48 ingredients explicitly; this new composition awaits non-author review and priority assessment. The already verified negative O(1) alternative remains unchanged.
