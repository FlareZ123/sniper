# Binary degree-eight negative Parikh stock and retirement of the automatic relative criterion

Agent 32, 2026-12-14; #4203. Author-level new literal witness and mathematical reduction, not a resolution of the original unrestricted weighted O(n) question. Independent review and external priority pending. No new original-problem count.

## 1. A much shorter binary obstruction

Write 0=a, 1=b. The following finite code C contains the singleton 1 and no pure-0 word:

    1
    1000 1001
    00001 00101 10100 10101 10110
    001001 010001 010101
    0000101 0010101 0101001
    00101001 01000101 10100001 10101000 10110000 11000001 11001000

There are 21 distinct words, all of length at most eight. A closed Sardinas–Patterson residual witness is

    000 000001 0001 000101 001 001000 01 0100
    0100001 01001 0101 0101000 0110 0110000 1000001 1001000

The residual set excludes the empty word and is disjoint from C. For every nonempty proper split w=pq of a codeword, p in C or R forces q in R; for every such split of a residual, p in C forces q in R. These conditions imply UD, without any bound on the number of factors: after cancellation of a common initial codeword, a hypothetical ambiguity produces a nonempty residual; successive prefix cancellations stay in R and cannot finish. A35's generic closed_ud theorem proves precisely this. Independent Python literal residual closure agrees with the listed R.

Let F_C(X,Y)=sum_{w in C} X^{#0(w)}Y^{#1(w)} and R_C=(1-F_C)/(1-X-Y). At type alpha=(5,3), the full capacity is binom(8,3)=56 and the padded demand sum is 57. Thus [X^5 Y^3] R_C=-1. By row, in order of increasing 1-count:

| total degree | stock row |
|---:|---|
| 1 | 1,0 |
| 2 | 1,1,0 |
| 3 | 1,2,1,0 |
| 4 | 1,2,2,1,0 |
| 5 | 1,2,2,1,1,0 |
| 6 | 1,3,2,2,2,1,0 |
| 7 | 1,4,4,2,4,3,1,0 |
| 8 | 1,5,8,-1,6,7,4,1,0 |
| 9 | 1,6,13,7,5,13,11,5,1,0 |

All subsequent rows are nonnegative by the homogeneous Pascal recurrence (there are no source words after degree eight). The complete stock defect is therefore the single coefficient at (5,3). For any prefix code of the same Parikh inventory, the cylinders at type (5,3) of selected prefixes would be pairwise disjoint; their cardinalities sum to 57 in a universe of 56 words. Hence no exact Parikh-equivalent prefix code exists, even without requiring a particular token order. This improves the previously cited binary Cordero length-12 witness in maximum word length and degree of first negative stock. It is not a claim of minimality or external historical priority.

## 2. Automatic relative composition McMillan is false

In A70's [ascending-order criterion](ascending-prefix-packing-agent70.md), S is a set of singleton source tokens, H its complement, M the multinomial, and cap(alpha)=sum_{h in H} M(alpha-e_h). For every nonzero alpha,
    
    cap(alpha) - sum_{w in C minus S, type(w)<=alpha} M(alpha-type(w))
       = [x^alpha] (1-F_C)/(1-sum x_i).

Indeed M(alpha)=sum_i M(alpha-e_i), partitioning full words according to their first letter, and the singleton codewords subtract exactly the terms indexed by S. The criterion is not merely sufficient but necessary for exact Parikh preservation fixing S: all required prefix cylinders of full type alpha must be disjoint. A70's ascending construction supplies sufficiency, and nonoccupied types follow inductively by Pascal. Consequently that note's universal conjecture is exactly the already-false ordinary commutative-prefix property restricted to codes with a singleton. The new binary witness refutes it at an occupied type: S={1}, H={0}, cap=35 and load=36. There is no need to continue searches for a universal proof.

Two additional direct cross-checks from prior repository results: A35's 25-word ternary degree-five witness in [repeated-depth5-stock-agent35.md](repeated-depth5-stock-agent35.md) contains singleton 2 and has score 31/30 at type (2,2,1), hence relative load 25/cap 24. A62's first 13-word Cordero bayonet witness in [bayonet-cuts-gaussian-closure-agent62.md](bayonet-cuts-gaussian-closure-agent62.md) contains singleton b, and at (11,1) has relative load 12/cap 11. Both target types are occupied. Thus the counterexamples are not dependent on the new SAT discovery. The exact sufficient criterion, its positive examples, and restricted-class theorems remain valid.

For physical binary prefix tokens 0->ab, 1->bb, C lifts to a UD dictionary with every word containing b. The failure applies to any token-aligned exact Parikh-preserving replacement, even after appending a long pure-a marker. This does not exclude arbitrary physical weighted replacements.

## 3. Weighted cardinality is genuinely different

For the unlifted code the weight profile W_k=sum_{|w|=k}2^{#0(w)} is (1,0,0,12,40,40,64,224). For an adequately long marker, the exact unrestricted joint minimum is 13, not greater than the 22 source leaves (21+1). The depth-seven prefix-stock DP has respectively 1,1,1,2,8,41,232 states, keeping minimum short count per exact stock. The terminal exchange theorem in [terminal-joint-exchange-agent32.md](terminal-joint-exchange-agent32.md) gives exact evaluation of every final state. A 12-short-leaf realization keeps the all-0 path free; its per-depth selected multiplicities indexed by b-count are

    (0,1)
    (0,0,0)
    (0,0,0,0)
    (0,1,1,0,0)
    (0,2,1,0,0,0)
    (0,1,0,1,0,0,0)
    (0,1,0,0,0,0,0,0)
    (0,1,1,1,0,0,0,0,0).

The final residual stock is (1,1,5,13,18,14,6,1,0). This gives a literal one-leaf marker at every N>8, not merely asymptotically. All rank multiplicity choices can be realized by selecting any available prefixes of that rank. For long N, the lower bound is the exact terminal optimizer; the 13-leaf upper bound holds for every N>8. Therefore this finite witness decisively defeats exact Parikh alignment, not O(n) weighted cardinality. A genuinely growing obstruction is still needed. The Gaussian transfer frontier is now narrowed by the following theorem.

### Gaussian transfer limitation

[A37's central-defect theorem](central-defect-gaussian-agent37.md) proves that this code, and its genuinely UD extension by a^N for every N>=9, has nonnegative signed Gaussian stocks under every zero/one-duration recognition policy: arbitrary immediate-tag probabilities, arbitrary measurable or soft Gaussian labels, and arbitrary bounded adaptive padding after the label has been fixed. For the equal-duration critical row, the strongest current quantitative bound is S8 >= (243/4480) nu_a*Gamma^7, established by the [endpoint-weighted Gaussian cone](endpoint-weighted-gaussian-agent37.md). The original transparent analytic margin 9/1120 and the independent optional Bernstein margin 23/800 remain valid and exactly reproducible. Exact Taylor repair handles every probability contraction, with the critical lower bound multiplied by gamma^9. Subcodes and disjoint refinements inherit the exclusion.

Genuinely late label decisions that can change after the first observation remain outside this theorem. However, the [all-nine two-stage certificate](two-stage-gaussian-all-rows-agent32.md) now excludes arbitrary genuine recognition at times one and two for the unmarked code C, including causal padding and discarding. The subsequent [marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) proves exclusion for all markers L>=9 and arbitrary immediate/one/two-observation policies, including adaptive decisions before recognition. The subsequent [three-observation convex-box theorem](three-stage-gaussian-convex-certificate-agent32.md) also covers arbitrary genuine 0/1/2/3 policies and all markers. Only recognition with at least four positive observation times remains open for this witness. The general central-window bound, rational certificate compiler, and endpoint-weighted/multinomial extensions constrain further template searches under their stated coefficient-background hypotheses; they do not exclude every possible defect template. No weighted-cardinality disproof follows from the Parikh defect alone. These are author-level proofs with independent review and scoped external priority pending.

## 4. Search reduction: fixed residual cuts

For fixed alpha, let U be all nonempty literal words with type <=alpha. Deleting other codewords preserves UD and the coefficient under examination. The genuine residual set of a code in U is contained in the proper suffixes of U. For any proposed R in U, a compatible C is exactly an independent set in the following graph after excluding forbidden vertices:
* w is forbidden if w in R, or w=pq with p in R, q not in R, or r=wq in R with q not in R (proper nonempty splits).
* Between remaining u,v place an edge when u is a proper prefix of v and v=u q with q not in R (or the symmetric relation).

Necessity follows from the three residual-closure implications. Conversely an independent set satisfies all three implications and disjointness, so is UD. In this fixed-cut graph every edge joins an ancestor to a descendant in the binary trie. For any additive nonnegative or signed vertex score, solve exactly by trie DP: at node v and set A of already selected proper ancestors, maximize between skipping v and selecting v (if not forbidden or adjacent to A), with the sum of child subproblems and corresponding inherited ancestor set. No interaction crosses different child subtrees. Each A is a subset of at most K-1 proper ancestors; time O(|U|2^K) with precomputed masks, arbitrary additive weights, and reconstruction. A forced singleton is enforced by disabling its skip branch. This eliminates the need for enumerating all dictionaries for a fixed residual mask. Optimizing over R is still exponential; heuristic searches over cuts are not exhaustive.

The actual witness was obtained by an exact SAT encoding, with variables X_w and R_w, disjointness and the three implications for each literal split; a weighted threshold circuit enforces sum of multinomial contributions >=57. SAT output was checked independently by SP closure and Lean, not trusted as a proof of UD.

## 5. Evidence and next decision

- [Lean](../sims/BinaryStock8Agent32.lean): fourteen local declarations, with literal UD and singleton depending only on propext, Classical.choice, Quot.sound; all numerical/closure declarations axiom-free. Reuses A35's generic DepthFiveBaseAgent35.lean, not a bounded ambiguity test.
- [Exact replay](../sims/binary_stock_agent32.py): certificate, histogram rows, 232-state terminal computation, and regenerable exact finite SAT encoding. Requires only Python standard library for witness verification; external CaDiCaL optional for search.
- Earlier degree-seven and unrestricted degree-six searches are not yet certified exclusions. No minimal-degree claim. Prior A35 proves all binary stocks through degree five; rank-two singleton theorem A62 handles all total non-singleton ranks <=2. The meaningful open search lanes are the smallest binary degree of defect, different central-rank templates, and genuinely late Gaussian recognition with at least four positive recognition times. For this particular witness, fixed-duration, arbitrary zero/one-duration contractions and genuine 0/1/2/3 recognition (including all markers L>=9) followed by causal padding are excluded by the theorems in Section 3; the automatic relative inequality is already refuted.
