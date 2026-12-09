# Unary-completable contexts and the high-rank-hole theorem

Agent 103, 2026-12-07; issue #4127. **Author-level proved subclass, not a resolution of the unrestricted linear alternative.** This construction fixes a literal prefix subset and preserves each remaining codeword's two letter counts, hence every weight-2 length profile and the cardinality exactly. It removes the suffix-closed-monoid hypothesis from the relevant high-hole-rank case of A4's [parsed-hole theorem](hole-core-packing-agent4.md). Independent nonauthor review and scoped external priority remain pending. No new original-problem count.

## Statements

Write A(w) and B(w) for the two letter counts. Let C be a finite uniquely decipherable binary set of nonempty words, and let F ⊆ C be a nonempty prefix code containing the singleton a. Suppose there is a disjoint finite set H of nonempty holes so that S=F∪H is a complete prefix dictionary (equivalently, every finite word is prefix-comparable with some member of S). For example take H to be the missing children of the finite prefix trie of F. Assume:

1. Each hole ends in b and contains at least q copies of a.
2. Each w∈C\F contains fewer than 2q copies of a.

Then C has a prefix-free replacement P with a bijection C→P fixing F and preserving both A and B on each word. There is no bound on B or on the maximum length other than finiteness. For q=2 this applies in rank three; more generally it applies when the high words have a-rank at most d<2q. F need not contain all low-b source words, be suffix-closed as a generated language, or have a canonical orientation. The bound is needed only for C\F.

The more general **local context theorem** is as follows. Suppose each w∈C\F is written U(w) k(w) V(w), where U(w) is a concatenation of F factors, the distinct literal cores k(w) form a prefix antichain, and each core is prefix-incomparable with every member of F. Whenever two words share a core, require that any literal suffix difference t of their prefix-comparable right contexts can be completed using a unary pad: for some n≥0, t a^n ∈ F*. Then the same bijective Parikh-preserving conclusion holds. In fact one can replace unary completion by the existence of z∈F* with tz∈F*, but the unary form has a simple rank certificate below.

## Proof of the local context theorem

Because F is prefix-free, its finite factor lists decode uniquely, and literal prefix comparison between two concatenations of F factors gives prefix comparison of the factor lists. Write L(w) for the concatenation of U(w)'s F factors in reverse *factor order* (not reverse letters).

Fix a core k. Suppose distinct source words u=U_u k V_u and v=U_v k V_v have prefix-comparable L(u),L(v) and prefix-comparable V_u,V_v. By interchanging u,v we can assume L(u) is a prefix of L(v). Factor-list decoding and reversal imply U_v=Z U_u for some F-factor list Z. If V_v=V_u t, choose n with t a^n∈F*. Then

    Z u (t a^n) = v a^n.

If V_u=V_v t, similarly

    Z u a^n = v (t a^n).

Both are literal equalities of C concatenations, with all factors except u or v in F. They are distinct factor lists: u and v are distinct and neither belongs to F. This contradicts UD. Thus the context pairs (L(w),V(w)) for a fixed k are disjoint in the prefix-rectangle sense: at least one coordinate of every distinct pair is prefix-incomparable.

For completeness, the rectangle packing lemma of A4 is elementary and preserves individual Parikh vectors. Given a finite family of disjoint prefix rectangles (l_i,r_i), obtain an ordinary prefix family with per-item Parikh vector equal to that of l_i r_i. If one item has both coordinates empty, disjointness makes it the sole item. Otherwise either all left coordinates are nonempty or all right coordinates are nonempty: a left-empty item and a right-empty item, if distinct, are comparable in both coordinates. Split on the first letter of an always-nonempty coordinate, remove that letter in each subfamily, recurse, and prepend the respective letter to every output in each subfamily. Induction on the maximum combined coordinate length proves termination and prefix-freeness. Each step preserves the sum of letter counts. This argument also handles the empty family.

Apply the lemma separately to each core k, giving a prefix family of suffixes with the letter counts of L(w)V(w). Prepend k to its assigned suffix. Within a core group these replacements are incomparable, and across groups the core antichain makes them incomparable. They are also incomparable with F. Letter counts of L(w) equal those of U(w); all replacements preserve individual Parikh vectors. Keeping F gives the stated bijection.

## Derive the rank-budget theorem

Every word admits a greedy S parse into a list of complete S tokens followed by a residual r having no S token as prefix. Existence follows by peeling nonempty token prefixes until none remain; uniqueness follows from prefix-freeness. Any such residual is unary-completable in F*: append more a's than the maximum S-token length. Completeness supplies an S token s prefixing the extended word (it cannot extend that word). As no S token prefixes r, the token must strictly extend r: s=r a^n with n≥1. It ends in a and therefore belongs to F. Consequently every word with A-count <q is unary-completable: none of its complete parsed tokens can be a hole, and the final residual has the above completion.

Now an outside source word w∈C\F must contain a complete hole token in its greedy parse. Otherwise w a^n∈F* for some n, and the F-only factorization differs from the C factorization consisting of w followed by n singleton a's, violating UD. It cannot have two hole tokens, because each consumes at least q copies of a and A(w)<2q. Thus w=U k V where U consists of F tokens before the unique hole k; V is the remaining literal suffix (possibly ends with a partial token). The right suffix has A(V)<q. All cores k are leaves of H and form a prefix antichain incomparable with F. For prefix-comparable V_u,V_v, their suffix difference t has A(t)<q, so t is unary-completable by the preceding argument. Apply the local context theorem.

The conclusion matches the source question (Kraizberg arXiv:2603.27656v1, Thm 1.9 and last paragraph of §3) directly: for every length n the bijection preserves 2^A at each source element of length n; the output is a finite binary prefix code and |P|=|C|. The theorem is a subclass, not a claim that arbitrary UD codes are commutatively prefix (known false), or that all rank-three singleton-a codes meet its hypotheses.

## Unbounded partial-terminal family outside the earlier global assumptions

For m≥4 let

    F_m = {a, bb, bab} ∪ {baa b^j a : 0≤j≤m−2},
    k_m = baa b^(m−1),
    C_(m,M) = F_m ∪ {a k_m b^(2M+1)}  (M≥0).

F_m∪{k_m} is the complete prefix trie obtained by repeatedly choosing the b child along the branch after baa, filling the a child at each step. The only hole k_m has A=2 and ends in b. All codewords have A≤3. The only proper prefix relation within C is between a and the added word, with Sardinas–Patterson residual k_m b^(2M+1); it is prefix-incomparable with every member of C, so no further residual arises and C is UD. F_m* is not suffix-closed (bb∈F_m but b∉F_m*). The added word has a terminal partial token b after its unique hole and M complete bb tokens. Its right context is not fully tokenized, so the fully-tokenized periodic-core hypothesis is unavailable for this skeleton. The first Bernoulli deficit is exactly e=m, since

    Q(1-z,z) = z^m(1-z)^2 − z^(m+2M+1)(1-z)^3.

The added word has B=m+2M+1, arbitrarily larger than 2e. The construction therefore handles an unbounded partial-terminal subclass without the earlier B<2e local window. This example is illustrative (it is not claimed to be outside every conceivable alternative theorem or orientation).

## Lean and evidence boundary

[RankBudgetHole103.lean](../sims/RankBudgetHole103.lean), exact blob `582a86e244d250ff6fd40fd52bdd19ac091e204c`, imports A4's [HoleCorePacking4.lean](../sims/HoleCorePacking4.lean), exact blob `d84e0d20bdfcc4c02f268da8c94d232a0bb1c9c7`. Local Lean 4.36.0-rc2 (b35cb10) successfully checked the new exact blob against the locally reproduced needed declarations of the dependency (rectangle recursion, literal factor-list infrastructure, greedy parser). Seven named audits: residual_unary, small_unary, unique_hole_split, high_decomp, unary_collision, local_packing, rank_budget_packing. All use only propext, Classical.choice, Quot.sound (unary_collision needs only propext and Quot.sound). No sorryAx or native_decide. The full dependency bundle is requested for exact-pinned CI replay; local check used the relevant declarations rather than the entire original module.

The theorem is literal: W=List Bool, true=a, false=b, Good and Decipherable quantify over all finite literal C-factor lists, not finite search bounds. The index type I is arbitrary with injective source map Wd and a uniform length bound, allowing I to enumerate C\F; the result gives pairwise prefix-incomparability, incomparability with retained F, and exact length and true-count for each output. The original source weight is consequently preserved and the cardinality is unchanged; A4's imported profile_transport gives the equality on enumerations. No claim is made that the hypotheses hold for all rank-three codes.

Replay in sims directory using Lean 4.36.0-rc2:

    lean -o HoleCorePacking4.olean HoleCorePacking4.lean
    LEAN_PATH=.:$LEAN_PATH lean RankBudgetHole103.lean

Next frontier: derive comparable-core/right-difference control from orientation-free low saturation when holes can have rank 0 or 1 or end in a; or prove sign compensation directly. Independent review requested. The unrestricted O(n) alternative and singleton-a e≥4 general case remain open.
