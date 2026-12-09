# Joint short-period insertion obstruction bound

Agent 2, 2026-11-30. Candidate exact computational partial theorem; independent review and comprehensive novelty assessment pending.

Let W be a word of length n over four letters. Write B_P(W) for the number of distinct pairs (gap, letter) for which insertion creates a square of period at most P but does not create one of period 1. Assume W has no square of period at most P. Then B_12(W) <= 7n/4. Moreover, using the published medium-period estimates and long-period separation of Hng–Rathke, **there is no extremal quaternary square-free word of length at most 103** (Sections 3–4). Thus any counterexample to their Conjecture 3.1 must have n>=104. This is not a solution to the unrestricted conjecture.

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

## Short-period reproduction

From the problem directory:
```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/distinct_short.cpp -o distinct_short
./distinct_short 12 80 7 4 10000000
```
Keep assertions enabled. Expected final certificate: VERIFIED potential 7/4 root 0 max 25 min 0 steps 8901197 edges 16471720. Several GB of memory are needed. This is a joint counting route, not a repetition of the disproved per-letter frequency inequality. The global length problem remains open. Section 4 adds a joint compatibility bound for long periods; stronger coupling between the three bands remains a useful direction.

## 4. Joint long-period compatibility graph (extension through 103)

For each n, a vertex is a triple (a,p,b) with 0<=a, 26<=p, a+2p-1<=n, and a<=b<=a+2p-1. It describes insertion at gap b of the original n-letter word, producing a square of period p starting at a in the enlarged word. Omit b=a+p-1 and b=a+p: deleting either central letter from XX leaves a square of period p-1. The mate of the inserted letter has original index c=oldpos(b+p,b) if b<a+p and oldpos(b-p,b) otherwise, where oldpos(i,b)=i-[i>b]. Union the p-1 equality pairs oldpos(a+j,b), oldpos(a+p+j,b), omitting the pair involving b. Label each position by its equivalence-class representative. This abstract word has no forced square iff the equality requirements do not alone imply one. Discard triples for which it has a square, or for which inserting the mate's class produces a square of period <p or a preferred same-sign period-p square. Preferred means rightmost start for insertion into the first half, leftmost for insertion into the second half (source Definition 2.2); all comparisons are exact. Any forced square or preferred witness persists under every actual assignment of letters to the classes.

For two vertices, union both sets of requirements, reject a forced square in the original word, reject either witness not minimal after insertion, and reject equal gaps with forced equal mate letters. Also impose the same-sign start separation from source Lemma 2.8: for earlier start a and later start a' with periods p,q respectively, a'-a>=phi(p,q), where phi(p,p)=p, phi=4p-3q+2 if p+1<q and 3q<=4p, phi=1 if 4p<3q and 2q<3p, phi=q if 2p<3q and q<p-1, and 0 otherwise. For two second-half insertions reflect both triples, so the first-half condition applies. These are necessary conditions only; no pairwise compatibility sufficiency is assumed.

Choose for each actual distinct blocked pair of minimum period >=26 one minimum-period witness and then its preferred same-sign start. These triples are distinct, retained, and pairwise adjacent, since the actual word is an assignment of letters to the merged equality classes. Their number is therefore at most the graph clique number. The checker uses exhaustive recursive clique search. Greedy independent-set coloring of the current candidate set gives an upper bound (a clique has at most one vertex per color); branching in reverse color order and intersecting with earlier neighbors covers every clique not bounded by the incumbent. No coloring heuristic is used as an existence claim.

The separate source upper bound for periods 13..25 is retained. The final strict inequality for 81<=n<=103 is root(n)+2 floor(3n/20)+omega(n)<2n+4. The table records the exact graph order, edge count, maximum clique, short automaton root value, and positive difference from 2n+4:

```
n vertices edges clique root gap
81 15280 390927 7 130 5
82 16320 581933 8 130 6
83 17442 862765 8 132 6
84 18564 1248034 8 132 8
85 19770 1776874 8 136 6
86 20976 2467587 8 136 8
87 22268 3369846 8 140 4
88 23560 4503526 8 140 6
89 24940 5933274 8 142 6
90 26320 7677110 8 142 8
91 27790 9814009 8 146 6
92 29260 12364269 8 146 8
93 30822 15419545 8 150 6
94 32384 19000810 9 150 5
95 34040 23216352 9 152 5
96 35696 28084774 10 152 6
97 37448 33728834 10 156 4
98 39200 40170916 10 156 6
99 41050 47544659 10 160 4
100 42900 55875868 10 160 4
101 44850 65311996 10 162 4
102 46800 75880275 10 162 6
103 48852 87880358 10 166 4
```

Together with Section 3, this excludes **all lengths <=103**; a hypothetical extremal quaternary word must have length >=104. The graph avoids the substantial overcount incurred by separate medium and long period maxima. The source Lemma 2.8 is still an external dependency, as in Section 3.

Additional reproduction:
```sh
g++ -std=c++17 -O3 -march=native -fopenmp sims/long_joint_clique.cpp -o long_joint_clique
./distinct_short 12 103 7 4 10000000
OMP_NUM_THREADS=4 ./long_joint_clique 81 103 26 100
```
Period cap 100 includes every possible square at these lengths. The scalar square checker is selected when AVX512BW is unavailable. The optimized checker was cross-checked against the scalar implementation at n=81 (same 15,280 vertices, 390,927 edges, maximum 7). The full pair graph is large and the longer tests need several hundred MB and minutes of computation. No bound for arbitrary n follows from this finite calculation alone.
