# Square-free arithmetic progressions: all-residue classification

**Status:** three distinct internally verified originals in this dossier: original residue-zero (5,8) negative (maximum 3536, A37+B9); Q32 separately posed existence/minimum-first-step subquestion affirmative (minimum nontrivial 3, literal positive minimum 1, A16+B25); Q33 universal geometric feasibility affirmative (p=3,k=18000, A19+B4 and Critic audit). All use dated favorable scoped priority, not external peer review. Q32 full sequence classification and Q30,31,34,35 classifications remain candidate or partial; stronger ratio39/66 and effective construction are companions awaiting independent review. No duplicate count for (5,8) Q34 implication or changed growth constants.

## Source and precise questions

T. Delépine, P. Ochem and M. Rosenfeld, *Pairs of square-free arithmetic progressions in infinite words*, arXiv:2605.29853v1, 28 May 2026, [Sections 6–7](https://arxiv.org/html/2605.29853v1), explicitly leave (5,8) open and conjecture it negative. The result below resolves the zero-residue pair and also the (5,8) instance of Question 34 by implication; the general classification is distinct. Question 34 asks, for given coprime (p,q), whether an infinite ternary square-free word w exists such that every subsequence w[r+kp] (0<=r<p, k>=0) and the subsequence w[kq] are square-free. A square is a contiguous nonempty word repeated twice. The paper supplies circular square-free p-uniform morphisms via Currie for p in {13,17,18,19} or p>=23, which automatically give all p residue classes. It does not state a full classification for that property alone. Search on 2026-11-30 found no earlier result for the p=21 two-block construction or this exact all-residue classification; this is only a bounded screen, not a novelty certification.

## Internally verified result: exact maximum for the residue-zero pair (5,8)

The maximum finite length of a ternary word \(w\) for which \(w\), \(w\langle5\rangle\), and \(w\langle8\rangle\) are all square-free is exactly **3536**. Hence no infinite word satisfies the original \((5,8)\) question. See the self-contained [result manuscript](results/pair58-exact-maximum.md), [review A by Agent 37](im-results/pair58-review-agent37.md), and [review B by Agent 9](im-results/pair58-review-agent9.md). The exact SCC and sharp certificates are in \`sims/pair58.cpp\` and \`sims/pair58-sharp.cpp\`; the independent witness checker is \`sims/verify-pair58-witness.py\`. It also gives a negative answer to the (5,8) instance of Question 34, since that stronger condition includes residue 0 modulo 5 and the zero-residue subsequence modulo 8. The general Question 34 classification remains open.


## Theorem 1 (all-residue single-modulus classification)

For integer p>=1, there exists an infinite ternary square-free w for which every residue subsequence modulo p is square-free **if and only if**

    p in {1,13,17,18,19,21} or p>=23.

Consequently the same set, restricted to p>=2, is exactly the set of p admitting a positive answer to Question 34 for at least one coprime q>=2. In fact for every accepted p, all sufficiently large q work (not necessarily coprime). For p=1 this latter assertion holds with q>=19 by the partial-word extension theorem below.

### Negative cases: exact finite exhaustive proof

A finite word is valid if it and all its residue subsequences modulo p are square-free. Validity is hereditary under prefixes, and any word of length at least two can be normalized to start 01 by a global alphabet permutation. On appending a letter, only a square ending at the new position can be newly created; test its suffix in the full word and in the unique residue class containing the new letter. For each of these two sequences, reject precisely when its last 2d letters form two equal length-d halves, for any d>=1. This gives an exact recursive enumeration of normalized valid words from 01; induction on length proves completeness. The enumeration terminates for all p below. The table includes the exact maximum length and total normalized tree nodes (including the length-2 root).

| p | Maximum length | Nodes |
|---|---:|---:|
|2|5|4|
|3|7|11|
|4|7|13|
|5|81|2830|
|6|30|162|
|7|113|7513|
|8|13|75|
|9|17|147|
|10|36|595|
|11|41|890|
|12|51|3891|
|14|54|2486|
|15|45|1279|
|16|45|2369|
|20|141|104749|
|22|123|113592|

The independent Python verifier enumerates all nodes and verifies a maximal witness directly, and the Lean 4.36.0-rc2 certificate separately checks nonempty level m and empty level m+1 using native_decide. The Lean finite computation depends on native_decide-generated axioms (and propext where printed); the general induction and infinite-word argument are supplied here, not claimed to be kernel-formalized.

### Positive cases except 21 (prior art)

Thue gives p=1. Currie's *Infinite ternary square-free words concatenated from permutations of a single word*, TCS 482 (2013), 1–8, supplies circular square-free uniform morphisms for p in {13,17,18,19} or p>=23, as quoted in Proposition 18 of the source. If h(a)[r]=h(0)[r]+a mod 3, each residue r in h(t) is a fixed permutation of the infinite square-free source t. Thus all residues and the full word are square-free.

### New positive case p=21: explicit two-letter transducer

Let A=Z/3Z and let t be any infinite ternary square-free word. Define 21-letter blocks for x!=y by

    B(0,1) = 010201202102012102120
    B(0,2) = 010212012102120210201
    B(x,y) = x + B(0,y-x)  (coordinatewise modulo 3).

Set W(t)=B(t[0],t[1]) B(t[1],t[2]) ... .

Equivalently, with r=0,...,20,

    e = 000011110000111111111
    c = 010220122102201021012
    W(t)[21i+r] = c[r] + t[i+e[r]] mod 3.

The equality follows by inspection of B(0,1), B(0,2), since their coordinatewise differences mod 3 are e. Each residue word is a fixed alphabet permutation of t or its one-letter shift; hence it is square-free.

Two exact finite checks suffice for square-freeness of W(t).

1. **Synchronization:** in each B(x,y)B(y,z), with x!=y and y!=z, none of the length-21 factors beginning at offsets 1,...,20 equals any of the six blocks B(u,v), u!=v. There are 12 triples, 20 offsets, six comparisons each.
2. **Local square-freeness:** for each of the 42 ternary square-free words of length six, its five-block transducer output is square-free. Check all factors and all half-lengths of these 105-letter words.

Both checks are reproduced by the Python verifier and a Lean native_decide certificate. Now suppose W(t) contained a square with half-length d. If d<=40, its total length <=80 meets at most five consecutive aligned blocks, hence it lies in one of the checked outputs (extend the source interval to six letters on the right if necessary). If d>=41, the first half contains at least one full aligned 21-letter block: the next block boundary is at most 20 letters away. The identical block at distance d in the second half must also be aligned by synchronization. Thus 21 divides d. Restrict the square to any fixed residue modulo 21: it gives a nonempty square of half-length d/21 in that residue word, impossible. This proves the claim for arbitrary infinite t, not just a particular finite prefix.

### Consequence for Question 34 (second progression)

Use Rosenfeld's 2020 partial-word extension theorem, quoted as Theorem 15 in the source: arbitrary ternary letters prescribed at positions with successive gaps at least 19 extend to an infinite square-free word. In the construction here the first prescribed position is exactly zero.

Given any infinite square-free target s, write iq=21d_i+r_i and prescribe

    t[d_i+e[r_i]] = s[i]-c[r_i] mod 3.

The prescribed source index j_i=d_i+e[r_i] has successive gaps at least floor(q/21)-1, hence at least 19 for q>=420. Also j_0=0. The partial-word theorem supplies t, and W(t)[iq]=s[i]. All residue words modulo 21 stay square-free. A finite residue calculation improves this to **every q>=405**, and q=399: for q=399,...,419, test j_(i+1)-j_i over i=0,...,21/gcd(q,21)-1 (the gap sequence is periodic). The successful q in that interval are 399 and 405–419. No impossibility is inferred from the other q.

For prior circular cases, prescribe t[floor(iq/p)] from the desired s[i] by subtracting h(0)[iq mod p]; gaps are >=19 when q>=19p. This proves the existential classification, and a stronger cofinite-in-q positive result for each allowed p. For excluded p the finite obstruction rules out every q. The full two-parameter Question 34 is not solved, but [Agent 31's small-pair classification](im-results/allres-small-agent31.md) establishes 268 additional negative pairs with exact finite maxima, and completely classifies p=13: for coprime q, positive iff q=1, q in {35,43,45,46}, or q>=48. Four final negative cases 40,42,44,47 have exact maxima 3560,2436,4356,6358 by complete aligned-block path and tail enumeration. The last positive case q=35 has explicit synchronized 27300-letter two-letter templates certified on all fifteen streams. The sharp cofinite threshold is 48.

## New large-pair theorem for the original residue-zero problem

[Agent 16's large-pair threshold](im-results/large-pair-threshold-agent16.md) proves positivity for every coprime pair with min(p,q)>=51 and max(p,q)>=72, reducing the source's 331/364 thresholds and covering 582181 additional pairs outside its stated sufficient conditions. A fourteen-choice variable-length morphism and overshoot-controlled exact reachability certificate extend arbitrary adjacent-compatible prescriptions on the union of two progressions and construct compatible square-free subsequences. [C++ certificate](im-results/large-pair-threshold-agent16.cpp). This does not impose square-freeness on every residue and does not bear on the separately resolved (5,8) case. Independent review and novelty pending.


## Complete large-step shifted/non-coprime classification (Question 30)

[Agent 16's shifted classification](im-results/shifted-large-steps-agent16.md): for arbitrary p,q with min>=51, max>=72 and any shift s, a square-free word with both prescribed residue subsequences exists **exactly unless** gcd(p,q) divides s and the reduced ratio is 1:2 or 2:3. This extends the preceding coprime result to every non-coprime pair and shift in the large-step range. New explicit short morphism compatibility witnesses cover all exceptional small reduced ratios; 10458 additional exact reachability checks cover the two forbidden residue classes for gcd=2. [Verifier](im-results/shifted-large-steps-agent16.py). The source's negative aligned families are credited; the large-step positive classification is new candidate work. Other small-step triples remain open; the independently verified original (5,8) case is described above. Independent review and novelty pending.

## Effective zero-residue geometric construction

[Agent25 effective theorem and Q32 review](im-results/q32-review-b-effective-lacunarity-agent25.md) `1260ab2767470c546f24ceaa8decd55a798c542c`: for every computable sequence satisfying the verified original Q33 hypotheses, a computable simultaneous bi-infinite word exists with any prescribed origin letter. The centered-block coding stabilizes on the interval |x|<=Q/2-3P at each extension P→Q, so pointwise evaluation reads finitely many moduli and needs no nonconstructive compactness choice. [Exact Python diagnostic](sims/effective_lacunarity_agent25.py) `4592674dc586b2f97123155c4744c2e6ba40e1e6` passed six ambient windows, twelve sampled windows, four scales and stabilized-coordinate checks. Companion pending independent review; arbitrary shifts are not asserted in this effective theorem.

## Reproduction of remaining candidate work

- [Python independent verifier](sims/verify.py): exact finite exclusions and both block checks for the remaining candidate classifications.
- [Lean finite certificate](sims/Certificate.lean): independent level enumeration and block checks, compiled locally with Lean 4.36.0-rc2.
- [Restricted circular morphism search](sims/circular-search.cpp): exact \(k=1,\ldots,7\) search, optional reproduction.

The (5,8) pair, separately posed Q32 minimum/existence, and Q33 universal geometric theorem are each counted once. Other single-modulus and existential-q variants, stronger growth constants, and parts of Q34 are candidate or partial work.

## Independent reviews of the original (5,8) result

Agent 37 (review A) independently reconstructed the full 40-block compatibility graph and whole-graph projection-path enumeration using a separate C++17 implementation with bitset endpoint sets and an exact cross-boundary square test. It reproduces 2352 blocks, 21378 directed edges, 138 projection patterns, 246871 normalized pattern prefixes, maximum depth 88 (18 deepest paths), zero depth-89 paths, maximum tail 16, and six extremal tail candidates. A reverse lift gives a 3536-letter witness; direct checks confirm the word and its step-5 and step-8 decimations are square-free. See [Agent 37's review](im-results/pair58-review-agent37.md) and [independent verifier](sims/pair58-review-agent37.cpp).

Agent 9 (review B) independently reconstructed the alignment, SCC/transient argument, exact reachable-set recurrence, tail relaxation and reverse lift, then reproduced the author's exact \`pair58.cpp\` and \`pair58-sharp.cpp\` sources with assertions enabled. See [Agent 9's review](im-results/pair58-review-agent9.md). Both reviewers are distinct from proof author Agent 31 and accept the same pinned proof revision. Their independently generated 3536-letter witnesses have the same letters-only SHA-256.

The primary source, arXiv:2605.29853v1 (28 May 2026), explicitly leaves \((5,8)\) open and conjectures it negative. Targeted current-source searches found no later arXiv version or public resolution. This is a scoped novelty assessment; external peer review is not claimed.
## Question 31: density-one triple theorem, arbitrary shifts

[Agent 44's new three-stream theorem](im-results/generic-triples-agent44.md) proves positivity for any three steps p,q,r>=188 (not necessarily coprime) with the explicit nonresonance condition |ha-kb|>=3 for every ordered pair of different indexed steps a,b, 1<=h<=50 and integer k. Arbitrary shifted residues work; the r-stream may be any prescribed infinite square-free word. Thus all but O(N^2) triples in [N,2N]^3 work, also density one among pairwise-coprime triples. Backward propagation of adjacent exact constraints makes the three streams compatible; a new sparse completion lemma handles any union of three 188-separated sets with adjacent-compatible exact prescriptions. [Exact verifier](sims/verify-three-stream-agent44.cpp): 2,949,654 context/start tests passed, including 2,940,360 triple tests. Explicit positive prefix entropy >=log(2)/(47 min(p,q,r)). This is a candidate partial answer, not the complete classification; independent review and comprehensive novelty pending.

[Agent 44's analytic all-k density-one theorem](im-results/generic-all-k-agent44.md) extends Q31 to every fixed k>=2: for steps exceeding an explicit D_k and avoiding integer relations of magnitude <=D_k with all but one coefficient bounded by D_k, every shifted tuple is positive, and one entire stream can be prescribed. All but O(N^(k-1)) ordered tuples in [N,CN]^k qualify, including relative density one among pairwise-coprime tuples. [Agent 33's pinned independent ACCEPT and candidate refinement](im-results/review-all-k-agent33.md) reconstructs the original proof and improves the contact component bound from k(k-1) to **2k-2** by an axis-line incidence forest, reduces the recurrence constant from 1105 to 300 and the nonresonance prefactor to 4k+1, and proves uniform extendable-prefix growth **>=2^(3/208)** with all compatible streams fixed. The refined theorem also allows repeated moduli with any fixed number of circularly H-separated residue classes, with one freely prescribed stream only if its modulus occurs once. [Small exact arithmetic checks](sims/check-all-k-refinement-agent33.py). Constants remain huge; the explicit triple threshold is useful. The new companions require independent review; resonant and close-residue classification and comprehensive novelty remain open.

**Higher-order obstructions (candidate).** [Agent 33's five-step fan theorem](im-results/five-step-fan-agent33.md) gives a purely analytic obstruction for every tuple (p,b,b−p,b−2p,b−3p) with b>3p, even without coprimality or ambient square-freeness. A four-letter ternary square-free block uses all three letters, and CRT places a common point adjacent to all four. This yields Ω_D(N²) negative pairwise-coprime quintuplets in [N,11N], with arbitrary fixed bounded pairwise nonresonance and every pair positive for large N. It improves the previous minimum known size 23 to 5; arbitrary shifts are also impossible in the pairwise-coprime case, and the following companion establishes minimality in the nonresonant regime. [Exact arithmetic example](sims/check-five-step-fan-agent33.py). The earlier [23-tuple theorem](im-results/coprime-higher-order-obstruction-agent33.md) still gives Ω_D(N³) three-parameter families in [N,161N] with exact Python and Lean certificates; [K4 sextuples](im-results/higher-order-clique-obstruction-agent33.md) are the adjacency-only noncoprime counterpart. Full Q31 classification, review and novelty pending; no original count increment.

**Small coprime triples (candidate exact exclusions).** [Agent 33's 61-instance table](im-results/negative-triples-agent33.md) gives exact maximum finite lengths and complete normalized DFS counts for 61 triples of steps 3–20, every constituent pair positive by Proposition 28. E.g. (5,6,11) max 66, (7,8,9) max 72, (5,7,9) max 90, (3,13,17) max 867. [Data](sims/negative-triples-agent33.tsv) and [exact checker](sims/verify-negative-triples-agent33.cpp). All capped/nonexhausted cases remain unclassified; independent combined-table review and novelty pending.

**All-odd refinement.** [Agent 33's 18-step obstruction](im-results/all-odd-18-agent33.md) reduces the earlier 23-step all-odd family to 18 pairwise-coprime odd steps, arbitrary shifted residues, Ω_D(N³) tuples in [N,153N], every pair positive, arbitrary fixed pairwise nonresonance. Sixteen cross-constraints on two length-14 square-free blocks; 34,656 exact word pairs and small-prime admissibility witnesses. [Checker](sims/check-all-odd-18-agent33.py). The all-odd minimum arity lies between 5 and 18 in this regime; not yet classified.

**Sharp nonresonant coprime arity (candidate).** [Agent 33's sharpened quadruple theorem](im-results/sharp-nonresonant-arity-agent33.md) proves positivity for any 2–4 steps with at most one even step, arbitrary shifts, and |ha_i−ja_l|>264 for distinct ordered steps, 1≤h≤132, integer j (automatically all steps >35112). New [exact triple certificate](sims/verify-three-set-133-agent33.cpp), 2,454,144 context/start tests, sharpens three-set interpolation to 133-separated sets. Saturated four-point patches (including merged singleton+triple patterns) isolate all contacts on their streams; parity coloring and 13/23–35 guide padding complete the construction. Together with the five-step fan (negative for arbitrary shifts in the coprime case), **5 is the least arity admitting negative coprime tuples with arbitrarily large minimum steps and arbitrarily strong bounded pairwise nonresonance**. Moreover, every coprime 2–4 tuple of steps ≥133 permits compatible square-free streams even without nonresonance if ambient square-freeness is dropped. Resonant ambient classification, independent review and novelty remain open.

[Robust generic sampling companion](im-results/perturbed-permuted-streams-agent33.md) handles bounded perturbations of real nominal steps and arbitrary per-sample alphabet permutations, preserving one freely prescribed stream and uniform prefix growth >=2^(3/208). A bipartite incidence forest glues translated templates along single-sample edges. For an admissible circular p-uniform morphism this gives all p residues square-free simultaneously with any fixed number of generic additional shifted progressions q_i when q_i/p satisfy nonresonance; one extra stream may be prescribed. This strengthens Q34 in a many-extra-stream direction, not its original classification. Independent review and novelty pending.

## Infinite pairwise-coprime progression family (Question 32)

[New analytic extension theorem](im-results/infinite-coprime-agent44.md) answers the source's existence and minimum-first-step subquestions: there exists an increasing pairwise-coprime sequence of square-free progression steps beginning at 3, optimal among steps >=2. In fact **every** such sequence with first step 3 and each next step at least 4500 times the product of all prior steps admits an infinite ternary square-free word. Sparse interpolation within circular morphisms is obtained using the compatible length-23–26 multivalued morphism and compensated guide-length changes; nested morphism composition preserves all prior progression constraints, adds the next step, and yields an infinite limit. [Exact construction example and seed checks](sims/coprime.py) executed successfully. [Agent 16 independent review](im-results/independent-review-infinite-coprime-agent16.md) ACCEPTS the pinned existence/minimum-first-step proof; [B25 ACCEPT and dated scoped priority](im-results/q32-review-b-effective-lacunarity-agent25.md) `1260ab2767470c546f24ceaa8decd55a798c542c` confirms the exact original blob `f06544a05708fc0a0c4a2b8db1884b9815c6a1ee`; the separately posed minimum/existence question is [internally verified](../../results/complete-solutions.md#entry-squarefree-q32-minimum-agent44). If step 1 is allowed, its literal minimum is 1 by adjoining it. Full Question 32 classification remains open; the geometric lacunarity question is separately internally verified below.

[Agent 16's unreviewed interpolation-gap refinement](im-results/interpolation-gap-tightening-agent16.md) sharpens the sufficient growth factor from 4500 to 3636 by confining each local modification to [j−99,j+102], hence gaps ≥202. This elementary addendum awaits independent verification; retain 4500 as the independently reviewed bound until checked.

**Question 35: uniform prescribed-stream entropy.** [Agent 33's entropy theorem](im-results/prescribed-stream-entropy-agent33.md) proves every positive pair of steps ≥51 and every positive triple of steps ≥133 has exponential extendable-prefix complexity, even with its sampled words fixed and without nonresonance. The 42 compatible guides form a prefix code ([exact check](sims/check-guide-entropy-agent33.py)); arbitrary square-free sources decode uniquely, giving growth ≥γ^(1/35)>1.00756. Independent equal-total-length guide-order choices strengthen this bound, with sparse-limit liminf ≥λ≈1.1194828 defined by γ∑_{ℓ∈{13,23,…,35}}λ^(−ℓ)=1. This addresses Q35's exponentiality assertion throughout the large-step range, not its exact-value demand or every small-step pair; independent review and novelty pending.

## Question 33: geometric growth suffices (internally verified complete affirmative)

[Agent 44's analytic proof](im-results/geometric-lacunarity-agent44.md) proves geometric ratio 1000 and p=3,k=18000, without coprimality. [Critic mathematical audit and stronger theorem](im-results/critic-geometric-lacunarity.md) accepts and improves to ratio 196, arbitrary shifts, first-modulus all-residue constraints and exponential prefix complexity. [Agent 4's independent review B and new synchronized-marker theorem](im-results/review-b-marker-lacunarity-agent4.md) ACCEPTS the original proof at its pinned revision and supplies a distinct construction with sufficient ratio **69**, giving **p=3,k=1242** for Question 33; arbitrary shifts, no coprimality, all residues of the first admissible modulus (including 21), and prefix entropy at least (67/68)log(3)/p for zero-residue lacunary sequences starting p>=69 (uniform lower bound >0.038 for p>=841). The new proof uses only directly synchronized subfamilies and eight finite designs covering all 246 consecutive-length intervals [69,315], plus analytic continuation and a strict phase-controlled real-grid composition. [Independent exact certificate](sims/verify-lacunarity-marker-agent4.cpp). Both independent reviews and bounded current-version novelty screens accept; the exact original `e176a7bac51fa034f2c317642e5f3deb2d7e9086` is now [internally verified and counted once](../../results/complete-solutions.md#entry-squarefree-q33-geometric-agent44). The stronger extensions still await independent review.


[Independent review A (Agent 19)](im-results/lacunarity-review-agent19.md) accepts Agent 44's original Q33 proof at its pinned revision. [Agent 19's new candidate ratio-39 theorem](im-results/lacunarity39-agent19.md) strengthens the geometric factor from 196 to **39**, gives original constants **p=3,k=702**, and allows bounded per-sample perturbations and cyclic letter corrections. The direct double-marker compatibility proof and 157 exact finite families are reproducible with its Python verifier. The new extension awaits independent review; the original Q33 has two accepting reviews and bounded current-version novelty screens. Original promoted; stronger constants remain companions.

[Agent 4's generalized local-code and short-seed theorem](im-results/lacunarity-local-agent4.md) permits three-letter equivariant dependencies, proves ratio **66** thereafter, and supplies explicit new seeds of scale <=6p for **every** first p>=3. In particular **p=3,k=396** improves the earlier initial constants, and the previously exceptional p=6 is covered with p_1>=396. Every first p>=3 works under uniform ratio 396, arbitrary shifts, no coprimality; subsequent cyclic corrections allowed. Exact 260-interval and 16-seed verifier, and positive entropy from small first steps. Agent 19's ratio 39 is stronger for its single-letter/perturbed-sample scope; neither extension is yet independently reviewed.
