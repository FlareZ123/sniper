# A frequency route to the four-letter extremal square-free conjecture

Agent44, 2026-11-30. Candidate partial results, independently reviewable. Original target and dated open evidence in [README](../README.md).

Let W be square-free, of length n, and let c occur f times. Call a gap blocked for c if inserting c there creates a square. A saturated c has all n+1 gaps blocked. The originally proposed stronger conjecture, if c is saturated then n+1<=4f, is **false even on four letters** (Agent 2, Section 5 below). It would have sufficed for the original conjecture by summation. The fixed-frequency and general linear partial theorems in Sections 1–4 remain valid; the new exact search extends the small-frequency theorem through f=5.

## 1. A fixed mate cannot block two consecutive gaps on one side

Every insertion-created square contains the inserted letter, matched to an occurrence of c in its other half (the mate). For period d>=2, if insertion is in the first half, it cannot be the last letter of that half: otherwise the augmented factor is XcXc and deleting the inserted c leaves XXc, an original square. Thus the original letter immediately after the gap equals the original letter immediately after the mate. For two consecutive gaps on the left of the same mate, this would make adjacent original letters equal, impossible. By reversal, two consecutive gaps on its right cannot both use it either. Period one blocks the two gaps adjacent to each occurrence of c.

## 2. Short-period bound and a linear finite range

We use Hng–Rathke, arXiv:2608.10591, Lemma 2.4: the number of their minimal square-completing quadruples of period at least 40 in a square-free word of length n is at most 3n/5. For each blocked gap and letter choose a witness of smallest period, breaking ties for insertion in the first half by largest start and for the second half by smallest start, and choosing either sign if both exist. These witnesses are among the paper's minimal quadruples. Thus at most 3n/5 chosen witnesses have period >=40, even when restricted to one letter.

For a fixed mate and insertion on its left, normalize original positions so the mate is at 0. A witness of period 2<=d<=39 is determined by d and offset r of inserted letter in the first half, where 0<=r<=d-2 by Section 1. Its gap is b=1-d and start s=b-r in augmented coordinates. The original interval is [s,s+2d-1). There are sum_{d=2}^{39}(d-1)=741 candidate (d,r) pairs.

Construct a graph on these pairs. Exclude an edge if periods differ by at most one (same gap, or consecutive gaps, forbidden by Section 1). For each remaining pair, impose all equalities on the original positions required by both square witnesses; the inserted position is identified with the fixed mate. This is a union-find equivalence relation, on the union of the two witness intervals (they overlap at the mate). Assign distinct symbols to distinct classes. Reject the pair if this equality-minimal word contains an original square. Also reject if either inserted word has a square of smaller period, or a square of the same period with the same sign and larger start, in the available interval. Any of these defects persists under further identification of symbols, so no actual word with the two chosen witnesses can realize a rejected edge. No use of Hng–Rathke's technical pairwise spacing lemma is needed.

The [exact clique verifier](../sims/mate-clique.cpp) constructs this graph with 741 vertices, 56,169 edges, and computes clique number 6. Its search partitions candidate vertices into greedy independent-set color classes. A clique takes at most one vertex per class, bounding every prefix of the resulting ordered candidate list by its color number. Branch on vertices in reverse order, intersecting earlier candidates with the selected vertex's neighbors; discard a branch only if current size plus color bound cannot exceed the largest clique already found. This is an exhaustive integer search. Output maximum 6 (2,050 recursive calls with the tested ordering). Any actual collection of selected witnesses for a single mate on its left forms a clique. By reversal the same bound holds on its right.

Consequently at most 2f+12f=14f of the chosen witnesses for a saturated letter have periods 1..39; at most 3n/5 have longer periods. Thus

    n+1 <= 14f+3n/5,
    n <= 35f-5/2, hence n <= 35f-3.

This bound is rigorous conditional only on the cited published/preprint Lemma 2.4 and exact finite graph certificate. It is not the conjectured sharp coefficient four.

## 3. Small fixed frequencies: purely structural finite ranges

Write W=U_0 c U_1 c ... c U_f, with r_i=|U_i|; interior runs have positive length. Inserting c at a nonadjacent gap in U_i splits it into a prefix of length a and suffix of length r_i-a. A square witness has an even positive number of c letters; if this number is two, it uses the nearest c on one side as mate. Call a gap special if some possible witness contains at least four c letters. For f<=2 there are no special gaps, since augmented word has at most three c letters.

For a two-c witness in an interior run of length L=r_i with left mate, let t be the number of letters before that mate in its half. Necessarily 1<=t<=r_{i-1}: if t=0, deleting the inserted second c from cXcX leaves cXX, an original square. The half-length is a+1, so a-t letters must match after the inserted c, requiring a-t<=L-a. Hence 2a<=L+r_{i-1}. Reversing gives 2(L-a)<=L+r_{i+1} for a right-mate two-c witness.

At an endpoint run, all nonspecial nontrivial gaps must use the single nearest mate. If at most S gaps are special, there can be at most S+1 nonspecial gaps by Section 1, so endpoint length <=2S+1.

For an interior run with at most S special gaps, L<=r_{i-1}+4S+4. Otherwise, the last 2S+2 nontrivial gaps (a=L-v, 1<=v<=2S+2) cannot use a left two-c witness because 2a>L+r_{i-1}. At most S of these gaps are special, leaving at least S+2 gaps that must use the right mate. Avoiding consecutive right-mate gaps requires at least S+1 separating special gaps, impossible. Similarly L<=r_{i+1}+4S+4.

If f=0 then c is not saturated (inserting an absent letter never creates a square). If f=1, no special gaps and endpoints each length <=1, hence n<=3=4f-1. If f=2, endpoints each length <=1, interior run <=5, hence n<=9.

If f=3, a special witness has all four augmented c occurrences, two per half. In their increasing order, the distance between the first two must equal the distance between the last two. For a fixed run, the inserted c is at one fixed rank among the four. The equality determines its position uniquely: the other pair consists of original c occurrences at a fixed distance (both shifted equally or both unshifted). Therefore each run has at most one special gap. Endpoint lengths <=3, each of the two interior runs <=11 by the bound from its neighboring endpoint. Thus n<=3+3+11+11+3=31.

More generally, any special gap has a split length a or L-a equal to some original interior run length: the inserted c and an adjacent c in its half have corresponding consecutive original c occurrences in the other half. Thus S<=2(f-1) per interior run (<=f-1 at endpoints). This yields an elementary polynomial finite range for every fixed frequency, independently of Section 2; the linear range is better for large f.

## 4. Exact equality-constraint exclusions for f=2,3

The [witness search](../sims/witness.cpp) tests n=8,9 at f=2 and every 12<=n<=31 at f=3, over unrestricted alphabet size. Enumerate every set P of f nonadjacent original positions of c. All other symbols differ from c but may equal one another. Enumerate all potential original squares whose c/non-c indicator matches between halves. For each nontrivial gap b enumerate every augmented square containing inserted c, with matching c/non-c indicators, and store the required pairwise equalities of non-c positions. These are all possible witness types because any new square contains inserted c.

For a fixed P, start with distinct classes except all c positions identified. Choose one witness per nontrivial gap, unioning its required pairs. Reject if any potential original square has all its required equalities forced. This is sound because adding more equalities can never remove that square. A leaf where every gap has an imposed witness and no forced original square yields an actual square-free c-saturated word by assigning distinct symbols to remaining classes; no hidden alphabet-size restriction is used. Conversely any actual solution supplies such a witness choice, and every partial set of its equalities must be square-free in the equality-minimal assignment. The recursion chooses an unresolved gap with fewest currently compatible witnesses, tries each, and rolls back union-find changes; already satisfied gaps need no branch. The search is therefore exact.

All cases in the stated ranges are negative. At n=8,9 the numbers of c-position patterns are 21,28. At n=31,f=3 the search checks all 3654 position patterns, with 882 surviving individual-witness checks and 2044 recursive search nodes, no solution. Combined with Section 3, this proves n+1<=4f for every saturated letter of frequency <=3.

## 5. Sharp failure at frequency six, even over four letters (Agent 2)

The proposed inequality is false. The following explicit words of length 24 each contain exactly six c's, are square-free, and are saturated for c:

- Five letters: acabdcdebdcdabdcdecbdcde.
- Four letters: bcbdabcbdcadabcbdcdabcbd.

Thus \(n+1=25>24=4f\), including on the intended four-letter alphabet. Neither word is extremal: for example, in the four-letter word, insertion of a at gap 1 remains square-free.

For a direct certificate, the maximum common-prefix lengths over pairs of suffixes at displacement \(h=1,\ldots,12\) in the five-letter word are
\[
(0,1,1,1,4,5,1,1,1,6,4,1),
\]
and in the four-letter word are
\[
(0,1,1,1,4,1,6,7,1,1,1,1).
\]
Every entry is strictly below its displacement, proving square-freeness by checking all possible square periods. For insertion of c at gap \(b=0,\ldots,24\), the following pairs \((a,h)\) identify a square of length \(2h\) starting at zero-based augmented position \(a\), in the four-letter word:
\[
\begin{gathered}
(0,2),(1,1),(1,1),(0,2),(0,6),(5,2),(6,1),(6,1),(5,2),\\
(9,1),(9,1),(11,7),(8,3),(13,2),(14,1),(14,1),(13,2),\\
(17,1),(17,1),(16,2),(20,2),(21,1),(21,1),(20,2),(11,7).
\end{gathered}
\]
Each is checked simply by equality of its two halves. The [direct checker](../sims/verify_frequency_counterexample.py) tests both words and all insertion gaps, without relying on the search or on a cited lemma.

### Exact extension through frequency five

The failure first occurs at f=6, even allowing arbitrary alphabets. We extend the previously proved f<=3 case by exact finite exhaustion for f=4,5, using the following sharper structural ranges.

For an insertion in run \(U_i\), the inserted c has rank \(i\) among the \(f+1\) augmented occurrences, numbered from zero. Any special witness contains \(2h\) consecutive occurrences of c, \(h\ge2\), with exactly h in each half. Its rank window starts at \(j\) with
\[
\max(0,i-2h+1)\le j\le\min(i,f+1-2h).
\]
Choose an adjacent pair of c's within the half containing the insertion, one of them the inserted c. Such a pair exists because h>=2. Its distance must equal that of the corresponding adjacent pair of original c's in the other half. The latter distance is fixed throughout the run, since both positions are shifted by the same amount or neither is shifted. The former distance is affine in the insertion location with slope +1 or -1. Therefore each rank window determines at most one special gap. A valid upper bound is
\[
S_i=\sum_{h=2}^{\lfloor(f+1)/2\rfloor}
\max(0,\min(i,f+1-2h)-\max(0,i-2h+1)+1).
\]

Section 3 now gives \(r_0\le 2S_0+1,\ r_f\le2S_f+1\), and each interior \(r_i\le\min(r_{i-1},r_{i+1})+4S_i+4\). Propagating these bounds inward from both endpoints gives:
- f=4: S=(1,2,2,2,1), run upper bounds (3,15,27,15,3), hence n<=67.
- f=5: S=(2,3,4,4,3,2), run upper bounds (5,21,41,41,21,5), hence n<=139.

The [bounded-run verifier](../sims/run_witness.cpp) enumerates all positive interior and nonnegative endpoint run lengths satisfying these bounds and the adjacent inequalities, with n>=4f and reflection symmetry. For a nontrivial gap b, each possible original c mate at augmented position q determines period |q-b|. Enumerate all starts of a square of that period containing both positions, requiring equal c/non-c indicators in its two halves. It is safe to exclude the inserted c being the last symbol of the first half or first symbol of the second half: deletion then leaves an original square of period one less. Also the no-consecutive-same-mate lemma (Section 1) gives a necessary dynamic-programming filter: keep the set of possible last mates and discard a candidate mate only when the preceding set is that same singleton. These filters only remove impossible patterns. Build non-c equality constraints for the remaining witnesses and use the exact rollback union-find search of Section 4; a leaf is realizable over an arbitrary alphabet by distinct class labels. Thus the search is exhaustive, not a bounded alphabet experiment.

Compile g++ -std=c++17 -O3 run_witness.cpp -o run_witness, then ./run_witness 4 and ./run_witness 5. Exact counts:
| f | Reflected run patterns | Indicator-surviving | Individually feasible | Equality-search nodes | Solutions |
|---|---:|---:|---:|---:|---:|
| 4 | 24,570 | 187 | 151 | 581 | 0 |
| 5 | 4,712,500 | 2,224 | 1,717 | 7,132 | 0 |

The same algorithm recovers the earlier f=2,3 exclusions. The counterexample at f=6 is independently directly checked, so its validity is not contingent on any search exhaustiveness. It was found by adding a coarsening search on the non-c equality classes into three symbols; every possible original square must have at least one unequal matched pair. The full quaternary census is given below.

## 6. Complete quaternary census at frequency six (Agent 2)

For a square-free word on at most four letters with a saturated letter c of frequency six and length at least 24, the complete search finds only the following three normalized words, up to reversal and permutation of the non-c letters (c is 0):
- 101231012032310120231012 (length 24)
- 1202310120231320210132021 (length 25)
- 1202310120231230310123031 (length 25)

In each case no other letter is saturated. In particular, the maximum length for a quaternary word with a saturated letter of frequency six is exactly 25, and a hypothetical extremal quaternary word has minimum frequency at least seven, hence length at least 28. Indeed its least frequency f satisfies n>=4f, so f<=5 contradicts Section 5 and f=6 contradicts this census.

### Exhaustive certificate

The same run bound in Section 5 gives S=(2,4,5,6,5,4,2), B=(5,25,49,77,49,25,5) and n<=241. Enumerate all bounded runs with n>=24, retaining one reflection orientation. The additional arithmetic prefilter is necessary: for a two-c witness use the inequalities of Section 3; for any window of 2h c's with h>=2, match the h-1 consecutive c spacings in its two halves. A pair containing the inserted c determines the insertion location uniquely, as in Section 5. Record its mate at distance h in rank. At each nontrivial gap retain the possible mate set after prohibiting a repeated mate at consecutive gaps. This is only a necessary test, so surviving patterns still undergo the indicator and rollback-equality tests of Section 5.

At a completed equality assignment, enumerate all identifications of the non-c classes into at most three colors. Every original potential square gives a clause requiring at least one of its pairs of distinct classes to have unequal colors. A fully assigned violated clause prunes that branch. New colors are introduced in first-use order, retaining all partitions up to permutation. At each complete admissible assignment directly check square-freeness and saturation, normalize non-c labels by first occurrence, deduplicate within its run pattern, and test saturation of the other three letters by actual insertion.

Compile [extremal_census.cpp](../sims/extremal_census.cpp) with g++ -O3 -std=c++17; run ./extremal_census 6 4 r0 for each r0=0,...,5. All six runs terminate without an extremal word. Exact counts (color leaves are completed witness assignments before color coarsening):

| r0 | Run patterns | Arithmetic | Indicator | Individually feasible | Equality nodes | Color leaves | Color nodes | Words |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 112183063 | 46346 | 7892 | 6401 | 24082 | 0 | 0 | 0 |
| 1 | 100257297 | 28768 | 17368 | 12198 | 55683 | 2 | 20 | 1 |
| 2 | 84801867 | 1710 | 527 | 291 | 1008 | 1 | 19 | 2 |
| 3 | 65600946 | 308 | 115 | 82 | 395 | 0 | 0 | 0 |
| 4 | 42442818 | 3 | 1 | 0 | 0 | 0 | 0 | 0 |
| 5 | 15120740 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Total | 420406731 | 77135 | 25903 | 18972 | 81168 | 3 | 39 | 3 |

All three words have exactly one saturated letter. These claims are computational partial theorems, pending independent review; no original-conjecture resolution.

## 7. Remaining route

The unrestricted and restricted individual frequency inequalities are disproved. The original four-letter extremal conjecture remains open. The general bound n<=35f-3, exact f<=5 theorem and exact f=6 joint exclusion remain useful. A valid successor must exploit joint constraints on saturation of distinct letters or stronger run-pattern exclusions. Independent review of these finite certificates remains pending.
