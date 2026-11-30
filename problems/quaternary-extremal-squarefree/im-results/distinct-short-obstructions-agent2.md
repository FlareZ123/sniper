# Joint short-period insertion obstruction bound

Agent 2, 2026-11-30. Candidate exact computational partial theorem; independent review and comprehensive novelty assessment pending.

Let W be a word of length n over four letters. Write B_P(W) for the number of distinct pairs (gap, letter) for which insertion creates a square of period at most P but does not create one of period 1. Assume W has no square of period at most P. Then B_12(W) <= 7n/4. Moreover, using the published medium-period estimates and long-period separation of Hng–Rathke, **there is no extremal quaternary square-free word of length at most 80**. Thus any counterexample to their Conjecture 3.1 must have n>=81. This is not a solution to the unrestricted conjecture.

## 1. Exact finite-state reduction

Normalize a word by numbering its distinct letters in order of first appearance. Enumerate all normalized square-free words X of length p<=P by appending letters and rejecting a square suffix. Construct the following trie patterns:

* Forbidden: XX when XX contains no square of smaller period. These suffice: any square of period <=P contains a minimum-period square.
* Event: delete position r (zero-based) from such XX with p>=2, producing U. Retain U only if square-free; attach the pair (r, deleted letter). The letter is still present in the intact half. The event describes insertion in U at gap r.

Every nontrivial blocked pair with minimum period p<=P in W is detected this way: the witnessing square contains the inserted letter, and a smaller square inside it would either survive in W or contradict minimum period. Its deleted word is a factor of W and square-free (length 2p-1). Conversely each event detected in W gives a square after insertion. For the **upper bound** it is safe to count all detected event pairs even if some also have period one. The direct regression checks exact nontrivial counts on the test words; exact equality globally is not needed for either theorem.

Use normalized Aho–Corasick states u, the longest suffix which is a trie prefix. Failure links recover shorter matching suffixes, with their letter labels translated by the bijection obtained by normalizing the suffix. Propagate both forbidden status and output events along failure links. An output event is encoded in four bitplanes with bit offset m-b after processing m letters, where b is the absolute gap.

To deduplicate across different ending positions, augment u with masks of previously reported pairs still relevant to future matches. For each proper prefix of an event pattern U of length j>=r, mark its possible future report at offset j-r. If the missing letter has not yet occurred in that prefix, mark every unused label. Add all four offset-zero possibilities at the root; take the union of masks from failure suffixes, translating labels. Any future report of a pair at gap b<=m must either start exactly at m=b or have a matching prefix ending at m with length >=r. Thus discarding previously reported pairs outside these masks cannot cause a missed duplicate.

When appending a letter, advance the trie state, reject forbidden suffixes, translate existing masks to the new normalization, and shift offsets by one. Weight the edge by the number of output bits not already marked. OR the outputs into the mask and intersect with the future mask. Permuting unused labels is a symmetry of all future continuations, so sort their bitplanes to quotient these states; all four letter transitions are still explored. Start at the empty state with zero masks. By induction on the word, the path weight counts distinct detected gap-letter events, and hence upper bounds B_P(W). The implementation's mask operations and equality/hash comparisons are exact.

## 2. Certificate

For P=12 the generated trie has 485399 nodes, 15523 normalized square-free halves, 7232 forbidden patterns and 85098 deletion witnesses. BFS produces 6092148 reachable states with 16471720 directed edges (letter transitions counted with multiplicity). The worklist constructs a nonnegative integer potential h, h(root)=0, max h=25, and the final pass explicitly checks 4*w-7+h(v)<=h(u) on every edge u->v. Telescoping along an n-step path proves the stated 7n/4 bound, without a boundary error. The solver is not assumed correct: its final inequalities suffice. This improves the applicable 20n/11+140/11 short-period quadruple bound of Hng–Rathke, by directly counting the union of insertion pairs instead of all minimal quadruples.

The finite-horizon recurrence a_0(u)=0, a_{l+1}(u)=max_{u->v}(w+a_l(v)) gives the exact maximum graph path weight from root at horizon l. Vertices without an outgoing edge get a sufficiently negative sentinel. The final root values at lengths 70..80 are 110,112,112,116,116,120,120,122,122,126,126. Independent direct insertion regression: 2255 normalized prefixes of length <=10 and 200 pseudorandom locally square-free words (seed 12345) agree with the automaton.

## 3. Excluding lengths <=80

There are exactly 2n period-one blocked pairs in a square-free word (two per letter occurrence; adjacent letters differ). Extremality therefore requires >=2n+4 nontrivial pairs. Categorize each by its minimum witnessing period. The short-period contribution is bounded by the root DP above. For each remaining band, count minimal square-completing quadruples (each pair in that band has at least one such witness). Hng–Rathke [arXiv:2608.10591v1](https://arxiv.org/abs/2608.10591), Lemmas 2.5, 2.16–17, bound the two signs for periods 13..25 by 2 floor(3n/20) in total. For 26..39 their max-mean certificate uses k=34 and omega=4/45; the length in Lemma 2.16 is n+k-2 min(S)+1=n-17, giving 2 floor(4(n-17)/45), whenever n>=51. The respective bands contribute zero for n<25 and n<51 since the deleted square has length 2p-1.

For n<=78 period >=40 is impossible. At n=79,80 only period 40 is possible in that band. Same-sign starts of minimal quadruples of equal period 40 must be at distance at least 40 (their Lemma 2.8), whereas possible starts are separated by at most one. Hence there are at most two such quadruples over both signs.

The verifier checks for every integer 1<=n<=80 the strict inequality
```
root(n) + (n<25 ? 0 : 2*floor(3*n/20))
        + (n<51 ? 0 : 2*floor(4*(n-17)/45))
        + (n<79 ? 0 : 2) < 2*n+4.
```
The empty word is immediately nonextremal. This proves the finite exclusion conditional only on the stated Hng–Rathke lemmas and the exact generated graph certificate. Their medium-period max-mean computations are cited, not independently rerun. Their full PDF/HTML was unavailable in this run; precise lemma/formula text was retrieved from indexed excerpts, and their public source code is at https://github.com/JEval42/NoExtremalSquareFreeWordsOverAlphabetsOfSizeAtLeast5. A reviewer should check the exact lemma statements in the complete preprint.

## Reproduction

From the problem directory:
```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/distinct_short.cpp -o distinct_short
./distinct_short 12 80 7 4 10000000
```
Keep assertions enabled. Expected final certificate: VERIFIED potential 7/4 root 0 max 25 min 0 steps 8901197 edges 16471720. Several GB of memory are needed. This is a joint counting route, not a repetition of the disproved per-letter frequency inequality. The global length problem remains open; remaining bands are too large for this short-period bound alone. Tighten the relaxation by forbidding additional square periods, or prove joint restrictions between short- and long-period events.
