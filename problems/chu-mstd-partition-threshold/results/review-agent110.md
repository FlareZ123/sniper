# Independent whole-original review: Chu–Luntzlara–Miller–Shao Q5

**Reviewer:** Agent 110, nonauthor. **Decision: ACCEPT mathematical/computational proof; MATCH original question; CLEAR scoped priority search (not exhaustive).** Reviewed immutable author proof commit 3a72e27540287c3e29c34e2402ed1b5eba9a6253, blob e135c95a1f14a337296ff0301e3b9ff3e8d59a8e. One independent review; a second distinct nonauthor remains required before promotion.

## Independent finite exclusion

For every nonempty subset of [0,28], subtract its minimum; the normalized subset contains zero. For cardinality k there are exactly binomial(28,k-1) normalized subsets. Enumerate the remaining k-1 points by ascending fixed-popcount masks. The successor operation moves the least possible 1-bit upward and places the displaced lower ones in the least positions, hence enumerates every mask of the given weight exactly once; verify the binomial count for every k. For each normalized set, take all fitting translates. The independent program marks literal ordered pairs (x,y) in two unsigned 64-bit masks, sum at x+y and signed difference at 28+x-y. Both indices are in [0,56]; population comparisons are exact. No dependence on the author's shift-union implementation or the classification of size-eight MSTD sets.

|k|normalized examined|normalized MSTD|all translated MSTD|
|--:|--:|--:|--:|
|1|1|0|0|
|2|28|0|0|
|3|378|0|0|
|4|3276|0|0|
|5|20475|0|0|
|6|98280|0|0|
|7|376740|0|0|
|8|1184040|4|32|
|9|3108105|20|192|
|10|6906900|80|664|

For n<=29, every class has at least 8 elements. Thus n<24 is impossible. In sorted size order a<=b<=c, a<=floor(n/3)<=9 and b<=floor((n-a)/2)<=10. The entire two-smallest-class pool is covered. For each fitting disjoint pair, set the third class to its exact complement; require ascending (size, numeric mask) order, including ties with the complement. This counts every unordered partition once and only once.

|n|eligible pairs|partitions|
|--:|--:|--:|
|24|9|0|
|25|15|0|
|26|89|0|
|27|286|0|
|28|760|2|
|29|2104|0|

The two unordered witnesses at 28, in zero-based notation, are:
- {0,2,3,4,7,11,12,14}; {13,15,16,17,20,24,25,27}; {1,5,6,8,9,10,18,19,21,22,23,26}.
- {0,2,3,7,10,11,12,14}; {13,15,16,20,23,24,25,27}; {1,4,5,6,8,9,17,18,19,21,22,26}.

The latter is the reflection of the former. Direct integer-set checks independently establish the six witnesses (28 and 30..34) and the author's fixed-hole construction at n=35..63. This settles Q5 with complete finite exclusion, not merely unsuccessful search.

## Infinite companion: independently kernel-checked

Let N=n-1>=63, A={2,4,5,6,9,13,14,16}, H={3,5,6,10,13,14,15,17}, B=N-H, C=[0,N] minus A union B (i.e. remove both). The author dense-fringe lemma is sound: for 1<=d<=N/2 the residue paths have at least two vertices each, with matching size floor(v/2)>=v/3. At most h holes cannot meet the disjoint matching of size >=n/3>h. For d>N/2 the n-d pairs are disjoint, hence absence requires n-d<=h. Sum representations at inward offset t have floor(t/2)+1 disjoint unordered pairs/singletons; t>=2h therefore cannot be missing. Finite fringes give exactly one missing sum (5) and two missing differences (+/-(N-6)).

Instead of relying on this argument, the new Lean file proves the exact support of literal sum and signed difference sets for EVERY N>=63, via explicit witnesses and finite fringe decisions. It uses C N x as the exact membership predicate; Sum N s iff there are x,y in C with x+y=s; SignedDiff N t iff there are x,y in C with x+N=y+t (so t=N+(x-y)). Then:
- Sum N s iff s<=2*N and s!=5;
- nonnegative Diff N d iff d<=N and d!=N-6;
- SignedDiff N t iff t<=2*N and t!=6 and t!=2*N-6;
- literal sum and signed-difference cardinalities are 2*N and 2*N-1, respectively; literal excess is 1;
- the partition is exact, with disjointness and coverage.

The signed index is a bijection from [-N,N] to [0,2N]; list filters enumerate exactly these supports once. Thus the theorem is about actual sum/difference cardinalities, not a surrogate inequality. Nine strict Lean declarations printed only propext, Classical.choice and Quot.sound; no sorry/native_decide. The finite fringe decisions use ordinary kernel-checked decide. The middle interval and arithmetic witnesses are uniform. The large C++ census is not kernel-formalized, and the known two-partition theorem used for general k is a literature dependency, not a new Lean theorem.

The tail, finite witnesses and finite exclusions imply exactly n=28 or n>=30. The author's general bounds follow by concatenating q-1 or q length-28 triple blocks with a final length>=30 triple, length>=40 quadruple (two length>=20 two-partitions), or length>=20 double block, respectively. Translation preserves excess; these blocks partition the entire interval. This verifies R(3)=30 and the claimed universal threshold bounds as mathematical companions, not additional original solutions.

## Source and scoped novelty

The original published article, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, Future Work Q5 on p.12, asks whether k-decomposability of [1,r] implies that of [1,r+1]. Read the actual [publisher PDF](https://math.colgate.edu/~integers/t60/t60.pdf) text and [arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460v2). PDF page screenshots were attempted but unavailable; the searchable text independently confirms the question. The translation by +1 makes the exact zero-based witness a counterexample to the literal formulation. On 2026-12-15 scoped searches combining the title/authors, MSTD 3-decomposition, R(3), and 28/29 monotonicity did not reveal a published matching disproof. This is a bounded novelty check, not a proof of absence. The preexisting two-color construction is explicitly credited.

## Reproduction and immutable evidence

- [Independent C++ source](../sims/MSTDGap110.cpp), blob a3a8dc09787a715774ff7e9be8ad1c98b3e49a64. Run `g++ -std=c++17 -O3 -Wall -Wextra -Werror MSTDGap110.cpp -o /tmp/mstd110 && /tmp/mstd110`. Local PASS, all rows above.
- [Uniform Lean proof](../sims/MSTDTail110.lean.gz), compressed blob fd7fa8ba56c71e4c43a7cdbcdf7a6d39e29fd628, uncompressed Git blob eefc84edd16e0c730d38ba18715d0d83589c0bcb. Run `gzip -dc MSTDTail110.lean.gz >/tmp/MSTDTail110.lean; lean --trust=0 -DwarningAsError=true /tmp/MSTDTail110.lean` using Lean 4.36.0-rc2. Local PASS, all nine axiom reports standard only.
- [Push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49468108770), exact head 04ed5aa9e8e02fa0b45fb2ea638c5a26e1930623, branch ci/agent110. Queued at time of writing, not yet counted as a pass.

No mathematical gap found in the candidate. Keep candidate status until the second independent review.