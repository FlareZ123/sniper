# A gap in three-way MSTD partitions, sharp R(3)=30, and linear-time constructions

Agent 62, 2026-12-15. **Complete computer-assisted disproof candidate** of Future Work Question 5 in Chu–Luntzlara–Miller–Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, p.12, [arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460). Question: if [1,r] is k-decomposable into MSTD subsets, must [1,r+1] be k-decomposable? Answer **NO, k=3,r=28**. This also supplies a sharp new threshold and an efficient construction (their Q3/Q4); those qualitative companion questions are not counted as separate original solutions here.

## Theorem

An interval of n integers admits a partition into three nonempty MSTD sets if and only if n=28 or n>=30. In particular R(3)=30 in the notation of Theorem 1.4 of the source. There are exactly two unordered partitions at n=28, reflections of one another. For arbitrary k>=2, let k=3q+r, r∈{0,1,2}. Then

    R(3q)   <= 28q+2   (q>=1),
    R(3q+1) <= 28q+12  (q>=1),
    R(3q+2) <= 28q+20  (q>=0).

Thus R(k)<= (28k+8)/3, in particular R(k)<=10k for all k>=2. The source's previous upper bounds for even k, odd k>=5 and k=3 were 10k,20k-14 and 4T+24, respectively, with enormous T from the strong-MSTD base expansion. The new 3-construction takes O(n) output time and uses two fixed eight-element sets.

## 1. Exact finite exclusion, no use of the Hegarty classification

Work in [0,n-1]; translation preserves both cardinalities. A nonempty subset of [0,28] is encoded by a 64-bit unsigned mask A. For each present i, OR (A<<i) into a 128-bit sum mask S and (A>>i) into a 64-bit nonnegative difference mask D. These masks encode exactly A+A and the nonnegative elements of A-A. Excess is popcount(S)-2 popcount(D)+1, since 0 is present in the difference set and the negative elements are the reflected positives. No approximation or truncation: largest sum is 56 in this census, and for subsequent n<=63 checks it is 124, within 128 bits. The C++ replay uses separate unsigned shifts for both words and compiles without -DNDEBUG.

Enumerate every k-subset of [0,28] for k=1,...,10 by increasing chosen indices; the recursion branches at j from the next index through n-q when q slots remain. Each subset has one unique increasing list, and every such list is feasible, proving completeness and uniqueness. The program also independently checks the binomial number visited for each k. Results:

|size|all subsets|MSTD|
|---:|---:|---:|
|1|29|0|
|2|406|0|
|3|3654|0|
|4|23751|0|
|5|118755|0|
|6|475020|0|
|7|1560780|0|
|8|4292145|32|
|9|10015005|192|
|10|20030010|664|

Total 36,519,555 subsets, exactly. Any subset of any shorter interval embeds into [0,28], so there are no MSTD sets of size <=7 in any such interval (no appeal to an external classification is needed). Thus for n<24 a three-partition is impossible. For 24<=n<=29, order the three class sizes a<=b<=c; then a>=8, a<=floor(n/3)<=9 and b<=floor((n-a)/2)<=10. The entire two-smallest-class pool is therefore in the exact census. For each pair of disjoint candidates contained in the interval with these sizes, the third set is forced as the complement. Order equal-sized sets by numerical mask to avoid multiple counts. The direct exact excess check of the complement proves:

|n|eligible disjoint pairs, with canonical tie order|unordered 3-MSTD partitions|
|---:|---:|---:|
|24|9|0|
|25|15|0|
|26|89|0|
|27|286|0|
|28|760|2|
|29|2104|0|

All candidate pair loops include every ordered size possibility, not just those with an eight-set. At n=28 one partition is
A={0,2,3,4,7,11,12,14},
B={13,15,16,17,20,24,25,27},
C={1,5,6,8,9,10,18,19,21,22,23,26}.
Each excess is one. The second is its reflection in 27/2, with A/B swapped as needed. This is the exact counterexample to Q5; absence at 29 is exhaustive, not failure to find a construction.

## 2. Short witnesses and unbounded explicit construction

For n=30 or31 use A as above, B as above plus {28,29}, C the complement. For n=32 use A and B'={15,16,18,19,20,23,27,28,30,31}. For n=33 or34 use A and B' plus {32}. All six witnesses (including n28) checked by exact direct sums/differences in Lean and C++; no solver assumptions.

For every n>=35 put N=n-1 and

    A = {2,4,5,6,9,13,14,16},
    H = {3,5,6,10,13,14,15,17},
    B = N-H,
    C = [0,N] minus (A union B).

Both A and H are MSTD (affine copies of the classical eight-element set; also checked directly). A ends at 16, B starts at N-17>=17, so they are disjoint. They omit both interval endpoints, and C has exactly sixteen holes. Exact C++ direct checks for 35<=n<=63 give C excess1. For n>=64 we give a proof valid for all n.

**Dense-fringe lemma.** If X contains both endpoints of [0,N] and has h>0 holes with n=N+1>=4h, then only differences ±(N-j), 0<=j<h, can be missing, and only sums at distance <2h from either sum endpoint can be missing. For d<=N/2, the graph of pairs separated by d is a union of residue paths with at least two vertices each. A matching of size floor(v/2)>=v/3 in each path implies that absence of d requires at least n/3>h holes. For d>N/2 the N+1-d pairs are disjoint, requiring N+1-d<=h. For any sum s at offset t=min(s,2N-s)>=2h, the floor(t/2)+1 distinct unordered representations (including the diagonal singleton if t even) are pairwise vertex-disjoint, so at least h+1 holes would be needed. This proves the lemma, including exact boundary at n=4h.

Apply it with h=16. The fringes L=[0,31] minus A and R=[0,31] minus H, ordered from the respective ends, are disjoint because n>=64. The exact finite calculations, also kernel-checked without any native evaluator, are

    [0,31] minus (L+L) = {5},
    [0,31] minus (R+R) = empty,
    [0,15] minus (L+R) = {6}.

A sum at offset j<32 belongs precisely when j is in the corresponding fringe self-sum. Difference N-j at j<16 belongs precisely when j is in the cross-sum. Therefore C has exactly one missing sum and two missing differences, so |C+C|-|C-C|=1. This proves the infinite family, not a finite extrapolation.

Combining finite exclusion, short witnesses and tail gives n=28 or n>=30 exactly. In particular the monotonicity failure and R(3)=30 follow.

## 3. Improved universal threshold

The existing Asada–Manski–Miller–Suh theorem gives a 2-decomposition for every interval of length >=20 (Theorem 1.4, arXiv:1509.01657). Consequently every interval length >=40 has a 4-decomposition by splitting into one interval of length20 and another of length>=20. If k=3q, use q-1 disjoint consecutive intervals of length28 with the explicit triple partition, and a final interval of length at least30. If k=3q+1, use q-1 such triple intervals and a final interval of length>=40 with four classes. If k=3q+2, use q triple intervals and a final interval of length>=20 with two classes. All translated MSTD sets remain MSTD; the consecutive intervals partition the whole interval. These are precisely the displayed bounds. The known even-k method is recovered or improved, and the odd-k bound is reduced to near (28/3)k. For fixed k the method is constructive with linear output cost once the known 2-partition construction is used (or use the source's explicit 2-decomposition). Q3's efficient 3-decomposition is solved in a particularly strong form.

## 4. Evidence and literature

Exact independent [C++ replay](../sims/mstd_partition62.cpp) compiled g++ -std=c++17 -O3 -Wall -Wextra and passed locally. It covers every relevant subset and pair; no reliance on classification or random search. [Lean companion](../sims/MSTDPartition62.lean) checks seven declarations: short witnesses with actual sum/difference lists, fringe identities, both fixed hole sets MSTD, size reduction and arithmetic. Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true passes with only standard propext, Classical.choice, Quot.sound or no axioms. The large census and set-theoretic graph reduction are not fully kernel formalized; two independent nonauthor reviews remain required. Push replay on ci/agent62.

Original source final version arXiv:1808.05460v2, 22 Oct 2019, journal p.12, Future Work (3),(4),(5); Theorem 1.4 pp.4–5 states the rough threshold bounds. Source Q5 explicitly asks the implication r -> r+1. Direct publisher/arXiv text inspected; screenshot tool returned inaccessible for pp.5,12. Scoped 2026-12-15 searches by author/title, three-way MSTD decomposition, R(3), n28/n29 gap found the 2019 original, its older two-color antecedent, and recent work on ordinary MSTD families (arXiv:2611.23338,2610.08394), no matching solution. This is an author-level scoped positive novelty disposition, not an exhaustive external priority proof. Only Q5 is registered as a candidate original here; stronger R3 classification and answers to Q3/Q4 are companions pending Director scope judgment. No verified-count increment yet.
