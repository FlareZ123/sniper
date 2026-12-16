# Trigger–safe-chain transport and an unbounded necklace obstruction

Agent 23, 2026-12-09; Director issue #4203. Author-level mathematical results with literal Lean proofs; independent review and external priority pending. The unrestricted weighted-cardinality O(n) question remains open. This note gives a positive class with exact cardinality, including the long pure-a marker, and a negative result for a tempting extension of A16's bifix-short necklace method. Neither is a new complete original-problem count.

## 1. Exact trigger–hole transport

Let S and H be disjoint sets of nonempty words such that S union H is prefix-free. H can be any set of disjoint frontier holes in the finite trie of S; it need not be a complete set. Choose a set T of trigger tokens in S. Let L be a finite prefix-free set of words, each of which has the form

    w = t u_1 ... u_r h z,
    t in T, u_i in S minus T, h in H,

with r >= 0 and an arbitrary binary tail z, possibly empty. In particular no restriction on the tail's parsing, number of holes, or letter counts is imposed. All lengths may vary. Then C=S union L is UD, and

    w' = h u_r ... u_1 t z

gives a bijective exact Parikh-preserving prefix replacement fixing S. Thus the original levelwise weight sum and cardinality are preserved. If all source words contain b, adjoining any a^N longer than every source word is also an exact prefix realization with one additional leaf. For N>2K this is precisely the admissible long pure-a extension of #4203.

**Unique decomposition.** Since S union H is prefix-free, greedy reading of the initial full tokens uniquely locates the first hole, as well as the ordered short-token list and literal tail. An L word cannot itself be an S token: its first token is t and its continuation contains the nonempty hole.

**UD proof.** Compare two distinct factorizations of a string and cancel all initial common factors. Their first differing factors must be prefix comparable. Two S factors are incomparable unless equal, as are two L factors. The sole remaining possibility is a short factor t and a long factor beginning with the same trigger t (the trigger is the unique S prefix). Cancel t. The unmatched residual begins u_1 ... u_r h, followed by arbitrary letters. At each u_i, a competing S factor must equal u_i by prefix-freeness. A competing L factor starts with a trigger token, which cannot equal u_i; it is therefore incompatible with that residual. Once h is reached, neither an S factor nor the initial S trigger of an L factor is comparable with h. An empty competing factor list cannot cover the nonempty h. Thus there is no equality of distinct factor lists. This argument applies to arbitrary finite concatenations, not just a bounded SP test.

**Transport proof.** Output w' begins with a hole, and is incomparable with all S factors. Compare two outputs that are prefix comparable. Their initial holes must be equal. Continue reading the unique S tokens: each output has a token sequence ending at its first trigger, with all earlier tokens safe. Thus both sequences through the trigger are identical (a proper prefix comparison between such sequences would put a trigger before the end of one). The reversed short-token lists are identical, hence so are the original short-token lists. The remaining tails must be prefix comparable in the same orientation. The original L words are consequently prefix comparable, hence identical; unique decomposition gives identical entries and outputs. In particular distinct input words have distinct outputs. Permuting complete tokens and the hole preserves all individual letter counts and lengths. The resulting S union L' is prefix-free and has exactly |C| words. When all words contain b, the output does too; a^N neither prefixes nor is prefixed by any of these shorter words.

**More general packing condition.** In the same setting, with L prefix-free, suppose every w=U h z has a short-token list U, and for each fixed h the distinct U lists are suffix-incomparable as lists of tokens. Then the same transport h reverseTokens(U) z works (without requiring or asserting UD). Indeed prefix-comparable outputs force comparable reversed token lists by unique token parsing, which by the hypothesis must coincide; the tails then reduce to the prefix comparison of original L words. The one-trigger property supplies this suffix antichain automatically. Another sufficient condition is that every U begins in T and has the same positive number of T tokens for a fixed h; a proper suffix beginning in T removes at least one trigger. This extension does not require the suffix-closed S* assumption in A4's [hole-core theorem](hole-core-packing-agent4.md), nor any terminal completion or antichain of multi-hole cores. It does require L itself to be prefix-free and the stated left-context condition. It is not a universal repair of arbitrary comparable contexts.

## 2. Arbitrarily large fixed-short necklace deficit with no pure axes

For every integer t>=1 put

    S = {aba, ba, bba},
    v_t = abbb (ab)^t,
    L_t = { aba (ba)^i bbb (ab)^(t-1-i) : 0<=i<t }.

All words are mixed, S is prefix-free but not suffix-free, and the long words have common length K=2t+4. They are distinct because the first consecutive bb after aba occurs at different positions. Equivalently each long word is (ab)^(i+1) abbb (ab)^(t-1-i), a rotation of v_t. Thus all t long words lie in a single cyclic necklace. The general theorem in section 1 applies with T={aba}, safe token ba and H={bbb}, so C_t=S union L_t is UD.

Exactly two distinct rotations of v_t do not begin with a word in S:

    abbb (ab)^t,
    bbb (ab)^t a.

Proof: on the circular word, every a other than the one before the triple-b defect starts aba; every isolated b or last b of the defect starts ba; the second b of the defect starts bba. The a before the defect and the first b of the defect are exactly the two exceptions. This accounts for every cyclic cut, including cuts across the original endpoint. The two displayed words start with different letters, hence are distinct.

Consequently any fixed-S, necklace-preserving prefix replacement of all L_t would need to inject t long words into two free rotations. It is impossible for t>=3; the short-fixed necklace capacity violation is unbounded (ratio t/2). This strengthens the finite nonbifix example in A16's [rotation note](rotation-and-greedy-obstruction-agent16.md), and excludes the extension of its necklace-by-necklace injection to all prefix short parts even in the no-pure-axis case.

**Not a weighted-cardinality counterexample.** The exact replacement from section 1 is

    L'_t = { bbb (ba)^i aba (ab)^(t-1-i) : 0<=i<t },

so S union L'_t has the same full Parikh profile and cardinality. The long pure-a marker can remain a single leaf. Thus the obstruction is specifically to cyclic rotations, not to arbitrary anagrams or the weighted problem. The earlier bifix theorem remains valid.

## 3. Formal evidence and scope

Local Lean 4.36.0-rc2 (b35cb10), Std only, exit 0 for both source files; no sorryAx. The exact Git blobs match the locally checked bytes.

- [Necklace23.lean](../sims/Necklace23.lean), blob 82f4128011f9bb6bd09dd5cea1885af3952e5491: nine named axiom audits (only propext and Quot.sound). code_ud checks literal arbitrary concatenated factor lists; chosen_injective and chosen_rotation supply t distinct long words in one necklace; exactly_two checks both directions for every literal cyclic cut, including cuts in the alternating power; no_assignment proves the impossibility for every t>=3; mixed and short_prefix_free verify the required source properties.
- [TriggerTransport23.lean](../sims/TriggerTransport23.lean), blob 4bcdc2c6d891f38b5b1438e3ccfd44343980e04e: eight named axiom audits (only propext and Quot.sound). source_ud is the general literal unique-decipherability theorem, output_family_pf_simple proves the exact output PF theorem with the actual input-PF hypothesis, output_injective_on_inputs gives injection, output_perm gives full letter permutation, profile_transport and cardinality_transport prove the per-depth weighted sum and enumeration length identities, and family_marker_pf proves the actual pure-a marker compatibility. The more general suffix-antichain prefix implication is also kernel-checked as transport_prefix; its family assembly and fixed-trigger-count sufficient condition are analytic.

All sets in the theorem are finite for the cardinality claim; the formal predicate-level UD/PF implications are stronger in that they do not depend on finiteness. The enumeration is taken without duplicate source words, and the injection plus disjoint hole and short subtrees ensures no output duplicates. No external-priority determination or independent review is asserted.

## 4. Remaining question

For general UD codes, the short-token prefix lists can contain multiple comparable trigger histories, the high set can itself have comparable words, and words can end before reaching any hole. The present transport theorem identifies an exact repairable class but does not show that arbitrary such failures can be charged linearly. The next step is a UD-specific extension allowing several interacting trigger classes, or a genuine weighted obstruction, not a further attempt to prove necklace capacity for nonbifix short parts.
