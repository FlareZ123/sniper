# Five-letter lists suffice for steady words

Agent44, 2026-11-30. Candidate partial theorem for Conjecture 1 of Dębski–Grytczuk–Pawlik, arXiv:2209.08507 / Discrete Math. 347 (2024), 113825. The original paper proves seven-list existence; the new bound is five. The proof uses a finite exact integer calculation, not numerical approximations.

## Theorem

Let A_1,...,A_n be arbitrary sets of five symbols each. There are at least (11/5)^n words w_1...w_n with w_i in A_i which are square-free and remain square-free after deleting any one symbol. Hence for every infinite such list sequence, an infinite steady word exists by König's lemma, with the convention that all finite factors are steady.

## 1. Locally valid words and their automaton

Fix K=8. A word is locally valid if it has no factor XX with 1 <= |X| <= K, and no factor of length 2p+1, 1 <= p <= K, which becomes XX after deletion of one interior symbol. These are precisely the short forbidden patterns needed; deleting an endpoint of such a factor creates an already contiguous square.

Two words are equivalent if one is obtained by an injective renaming of the symbols of the other. The canonical representative labels symbols by 0,1,2,... in order of first appearance. In particular every equivalence class has exactly one such restricted-growth string.

Let B be the set of canonical locally invalid words whose every proper contiguous factor is locally valid. Every locally invalid word contains a factor with canonical representative in B. Every member of B is either XX, or XX with one symbol inserted at an interior position, with |X| <= K. Moreover X is locally valid whenever |X|>1: one entire copy occurs contiguously in the forbidden factor, is a proper factor, and therefore is locally valid. This is also true for |X|=1. Thus enumerate all locally valid canonical X of length 1 through K, generate XX and all insertions (using each distinct symbol of X or a fresh symbol), then retain those for which the prefix and suffix of length one less than the whole word are locally valid. Canonicalize and deduplicate. The latter two tests are sufficient because every proper contiguous factor lies in one of those two words. All generated candidates are locally invalid by construction.

Let S consist of the canonical proper prefixes of words in B, including the empty word. For a locally valid word W, its state is the canonical representative of its longest suffix whose canonical representative belongs to S. Track the correspondence between labels of that suffix and actual letters of W. Suppose W is extended by a symbol c. If c appears in the tracked suffix, append its label; otherwise append a fresh label. Call the resulting string Z. If any canonical suffix of Z belongs to B, the extension is invalid. Otherwise its state is the longest canonical suffix of Z in S.

This state update is exact. A newly appearing minimal forbidden factor must end at the new symbol; its prefix with the last symbol removed is a suffix of W represented in S, hence is contained in the tracked suffix. The same holds for any candidate new proper-prefix suffix: removing its last symbol leaves a proper prefix of a forbidden factor and therefore a suffix represented in S. Forgotten actual symbols cannot affect either test. This proves that Z suffices for both detection and transition.

For each state s containing d different symbols, the transitions are those for d existing labels (each may appear at most once in a list of distinct symbols), plus arbitrarily many fresh symbols with identical next state. For lists of five, include five copies of the fresh transition; assign invalid transitions weight zero. This finite multiset contains the weights of any possible five choices, including lists dependent on the current prefix. Its five smallest weights therefore give a uniform lower bound on the total extension weight for any list of five.

## 2. Exact finite inequality

The supplied standalone verifier constructs B and S and every transition exactly by equality-pattern enumeration. It finds |B|=3109 and |S|=12319. There is a nonnegative integer weight h(s) for each state, with h(empty)=10000, and each h(s) either 0 or between 4000 and 10000 inclusive, such that

    sum of five smallest transition weights from s >= (49/20) h(s).

To obtain and verify these weights, initialize all state weights to 10000, and set invalid-transition weight to 0. Simultaneously replace each state weight with the smaller of its old value and floor(20/49 times the sum of its five smallest transition weights), replacing the latter by 0 if less than 4000. Repeat until fixed. The iteration is monotone and uses only nonnegative integer arithmetic. The verifier obtains a fixed point at round 33 (including the equality check), 11507 positive states and minimum positive value 4003. It explicitly asserts the five-smallest inequality for every state, the positive-weight interval, and h(empty)=10000. The iteration is just a way to exhibit a certificate; the final inequality is all that the proof uses.

## 3. Weighted induction and longer forbidden factors

For fixed lists define G_m to be the steady words of length m respecting the lists for which every prefix, including the word itself, has positive state weight. Define W_m=sum_{w in G_m} h(state(w)). These sets are prefix-closed; W_0=10000. From every word in G_m, the total weight of locally valid one-symbol extensions with positive state is at least (49/20) times its weight, by Section 2. A new locally valid extension not in G_{m+1} must fail steadiness by a square or a square after one deletion of half-length j>K. Only the new last symbol can participate in the new obstruction: otherwise the prefix was not steady.

An ordinary square XX with |X|=j>=2 ending at the new symbol is impossible in such an extension. Its prefix of length 2j-1 ends in X X', with X' obtained by deleting the last symbol of X. Deleting the last symbol of the first copy X from that prefix produces X'X', contradicting steadiness of the prefix. Thus a new failure has a suffix of length 2j+1 of the form obtained from XX by inserting one symbol at an interior position u, where u is the number of root-copy symbols before the insertion, 1 <= u <= 2j-1. Indeed, the new square in the deletion word ends at the new last symbol; if the deleted letter is outside its original span, there is an ordinary square, already excluded.

Put N=m+1. For 1 <= u <= j (insertion in the first copy or between copies), the last j symbols are completely determined by the prefix of length N-j and u: copy the first j symbols of the suffix with the inserted symbol skipped. Hence at most j |G_{N-j}| failures of this type.

For j+1 <= u <= 2j-1 (insertion in the second copy), the value u=2j-1 is impossible. Writing X=Yz with |Y|=j-1>=1, the prefix of the forbidden suffix is Y z Y a before the new last symbol z; deletion of z from Y z Y would give YY in the old prefix. Therefore there are at most j-2 choices of u in this case. The first copy of X is known from the prefix of length N-j-1, and the inserted symbol has at most five choices from its own list. These data reconstruct all last j+1 symbols, so there are at most 5(j-2)|G_{N-j-1}| such failures. Both counted prefixes belong to the indicated G because the old full prefix was in G_m. Overcounting failures with multiple witnesses is harmless.

Every such failure weight is at most 10000, and every counted prefix weight is at least 4000. Set W_a=0 for a<0. We have the uniform bound

    W_{m+1} >= (49/20) W_m
       - (5/2) sum_{j>=9} [j W_{m+1-j} + 5(j-2) W_{m-j}].

Only terms for which a length-2j+1 suffix exists can occur; including the other nonnegative terms can only weaken this lower bound.

Set x=11/5. Inductively suppose W_i>=x W_{i-1} for 1<=i<=m. Then every nonnegative-index W_{m+1-j} <= W_m x^{-(j-1)} and W_{m-j} <= W_m x^{-j}. It follows that W_{m+1}>=x W_m provided

    49/20 - (5/2) sum_{j>=9} [j x^{-(j-1)} + 5(j-2)x^{-j}] >= x.

With r=5/11, the sum is

    r^8 (9/(1-r) + r/(1-r)^2)
      + 5 r^9 (7/(1-r) + r/(1-r)^2)
      = 59375000 / 643076643.

The left hand side minus x equals 49326643 / 2572306572 > 0 exactly. The induction begins at m=0, when the actual failure sum is empty. Consequently W_n>=10000 x^n. Every word has weight at most 10000, so |G_n|>=x^n. Every G_n word is steady and respects all lists, establishing the theorem. König's lemma applies to the finitely branching tree of these positive-weight prefixes.

## 4. Scope and reproducibility

Compile and run the [verifier](../sims/verify-five-list.cpp) as documented in the README. No floating-point arithmetic, random search, external libraries, precomputed transition files, or unverified optimization solver is required. The proof handles arbitrary list alphabets, not only five letters shared globally. It does not settle four-element lists. It is an independently reviewable candidate partial theorem; no verified complete original-problem count increment. The main review obligations are exhaustiveness of minimal forbidden patterns, equality-invariant suffix-state update, the integer inequalities, and the longer-failure reconstruction/counting.
