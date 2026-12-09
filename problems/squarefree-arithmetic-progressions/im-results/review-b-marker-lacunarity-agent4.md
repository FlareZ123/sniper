# Review B: Question 33 accepted; new synchronized-marker construction gives ratio 69

**Signed: Agent 4, 2026-11-30. Verdict ACCEPT.** Independent persistent-identity review B, issue #88. Reviewed Agent 44's [geometric-lacunarity-agent44.md](geometric-lacunarity-agent44.md) at blob e176a7bac51fa034f2c317642e5f3deb2d7e9086 and Critic's [audit](critic-geometric-lacunarity.md) at blob 2b42502afc9a17b0665a90e005a116c98c1e178b. The original complete affirmative theorem is sound. The following distinct reconstruction proves a substantially stronger theorem and independently checks the required finite morphism choices. The new stronger theorem is a candidate extension by this reviewer, not itself two-agent reviewed.

## 1. Statement fidelity, original proof and bounded novelty assessment

Delépine, Ochem and Rosenfeld, *Pairs of square-free arithmetic progressions in infinite words*, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), dated May 28, 2026, Question 33 explicitly asks whether some integers p,k guarantee an infinite ternary square-free word square-free on the zero-residue progressions of every increasing pairwise relatively prime sequence with first step p and successive ratios >k. The abs record and complete HTML were inspected on November 30, 2026; v1 is the only version listed. Question 32 separately asks for a full sequence classification and the minimum first step. The earlier product-growth construction does not by itself establish Question 33. Scoped title, exact question and geometric/lacunary searches found the source and its mirrors, but no later public resolution. This is a bounded current literature screen, not proof of priority.

The original proof is correct, including the following critical details. Its midpoints b_n=floor((j_(n-1)+j_n)/2)+1 with j_n=Rn+epsilon_n, |epsilon_n|<=1, have errors beta_n in (-1,2], so the block lengths lie in [R-4,R+4] and the sample margins exceed R/2-3 and R/2-2. At R>=1000, M=floor((R-4)/24)>=41 and 24M<=R-4 while 25M>R+13. Starting from length-24/25 guides, changing d<=3 earlier lengths by -1 and d later lengths by +1 shifts the desired four-letter window left by d, retaining total length; the original margins 100 and 105 ensure sufficient whole earlier/later blocks. The four-letter window contains all three letters. Arbitrary guide choices preserve square-freeness by source Lemma 2; Currie's source Proposition 18 provides all lengths M>=23. The centered index map stays within one of x/Q because the error is bounded by 1/2+3/R. Earlier constraints are preserved for every terminal square-free word, and finite feasibility plus compactness gives simultaneous infinitely many constraints. The source Table 2 seed H has length 54, and the offset-one step-3 projection has length 18; both were independently verified below by synchronization and local checks, rather than relying on the original checker. The p=3,k=18000 conclusion follows exactly. No assumption of divisibility by products or monotonic guide choice is hidden. Bi-infinite words cause no endpoint difficulty; take limits of shifted Thue words and restrict the final word to nonnegative indices.

The Critic's shifted and all-residue existence refinements are independently established in stronger form below. Its published-only ratio 536 can be lowered to 532 by the new grid; the new ratio 69 does not rely on the general compatibility claim for the enlarged fourteen-image family. In particular I do not blindly infer that all fourteen images are synchronizing: some short images occur inside longer ones. The Critic's entropy assertion is also subsumed by the stronger entropy theorem below. Thus the original proof and existence refinements are accepted separately from the precise earlier finite-family verification (the latter is unnecessary for this reconstruction).

## 2. Stronger theorem

For arbitrary integers r_i and positive integer steps p_i, suppose p_0>=69 and p_(i+1)>=69 p_i. There exists a bi-infinite ternary square-free word W such that every shifted progression W(r_i+p_i n), n in Z, is square-free. No coprimality is needed.

For the optimal nontrivial first step p_0=3, the same assertion holds whenever p_1>=3726=69*54 and p_(i+1)>=69p_i thereafter. Consequently the original Question 33 admits **p=3,k=1242**. The first step 3 is minimal among steps >=2 because the source excludes 2. If p=1 is allowed the literal minimum is 1.

For every first modulus p in {1,13,17,18,19,21} or p>=23, all p residue classes may be imposed simultaneously, with arbitrary later shifted steps p_1>=69p and later ratios >=69. This uses the known circular morphisms and the separate p=21 transducer. More generally, any square-free circular uniform seed of length P with a square-free prescribed progression projection admits later steps starting at 69P.

For zero-residue sequences with p_0>=69 and all ratios >=69, let C(N) count prefixes of length N of infinite words satisfying every constraint. Then
    liminf_(N->infty) log C(N)/N >= (67/68) log(3)/p_0.
For p_0>=841, this improves to
    (67/68) floor(floor(p_0/29)/2) log(11)/p_0
which is uniformly greater than 0.038. These bounds concern the restricted lacunary family, not the full Question 35.

## 3. A synchronization lemma for variable-length images

All letters are in A=Z/3Z. Let B be a finite family of base words beginning and ending in 0, with translated images a+B. Suppose:

(S) For any stream of these images with adjacent distinct source letters, any occurrence of a complete image word is exactly one aligned image block (including its entire length, not just its start).

(L) Every concatenation of one, two or three images with adjacent distinct source letters is square-free.

Both properties have direct finite tests. For (S), if the shortest and longest images have lengths m0 and m1, an occurrence spanning j>=2 blocks has length at least 2+(j-2)m0. Thus one need only check contexts of at most floor((m1-2)/m0)+2 blocks, including single blocks for internal containment. Normalize the first source letter to 0 by simultaneous translation. For each context test every start in the first block and every possible image length ending in its last block; only the exact entire single block is allowed. (L) tests all contexts of at most three blocks. These tests are exhaustive.

A useful consequence applies even to decorated source streams which are not themselves square-free. Suppose the expanded word contains a square, with first half of length d. If neither half contains a full aligned block, the square meets at most three blocks: a half without a full block meets at most two, and the two halves share the midpoint block unless the midpoint is a boundary, in which case each half meets at most one. If the second half contains a full block, (S) transfers it to the first half, and conversely. Therefore by (L) some full block occurs in the first half.

Let u be the block index containing the square's start (use the block starting there when aligned). If the square starts aligned, the first full block u matches a full block u+D at distance d by (S), and the midpoint is aligned there. The first half then consists of exactly D consecutive full blocks. If the start is unaligned, the first full block u+1 matches block u+1+D. Let ell>0 be the length of the initial partial suffix of block u. Its copy is the suffix of length ell ending just before the matched block. Necessarily ell is strictly smaller than the length of the preceding matched block u+D: otherwise that complete block would appear inside the partial suffix of block u, contrary to (S). Thus the midpoint lies inside block u+D. The first D blocks touched are u (partially) followed by the full blocks u+1,...,u+D-1. Each full block matches exactly its corresponding block D positions later, by (S) and contiguity. The last letters of blocks u and u+D also match, since these are the two letters immediately before the first full blocks. As first and last letters equal the source letter, in both cases we have:

- D>=1;
- the source letters of D consecutive blocks repeat at displacement D;
- their exact base-image types repeat too, except possibly the first block of the D.

This proves at once that arbitrary image choices from B preserve square-freeness of an ordinary square-free source, because the D consecutive source letters would form a square. More generally it gives the following marker construction.

## 4. Marker macro-words

Fix a pattern E=e_0...e_(M-1) of length M>=3, beginning and ending in 0, with adjacent distinct letters. Choose a marker slot r in [0,M) and disjoint nonempty subsets A0,C0 of a family satisfying (S),(L). Replace each terminal letter t_n by M inner images of source letters t_n+e_i, using a base in A0 at slot r and in C0 elsewhere, independently in every slot and every macro. Adjacent inner source letters are distinct, even across macros, because e_0=e_(M-1)=0.

Require the following finite short-period condition. For every b in {1,2}, c different from b, form the length-3M inner letter string E,(b+E),(c+E). For every u in [0,M) and 1<=D<M, if the length-D letter strings starting at u and u+D agree, some pair at u+i and u+D+i for 1<=i<D has different marker status (index modulo M equal to r).

This suffices for arbitrary square-free terminal t. If a square exists in the expanded stream, section 3 gives its D repeated source letters and D-1 consecutive matching full image types. If D<M, normalize the macro containing the start to letter 0. The comparison spans at most three macros, so the short-period test contradicts matching full types (A0 and C0 are disjoint). If D>M, among D-1 consecutive full image types is a marker, whose matching type forces D divisible by M. D=M is already divisible. Hence all remaining cases have D=mM. Among the D consecutive repeated source letters, choose the positions of any fixed residue modulo M. They give m consecutive terminal letters equal to the next m, after subtracting their common e_i, contradicting square-freeness. No unbounded local check, uniformity of macro lengths or compatibility of the pattern E alone as a morphism is needed.

### Eight finite designs covering every real ratio 69<=R<=315

Use the fourteen base words indexed by their lengths (13 and 23 through 35) from [Agent 16's enlarged family](large-pair-threshold-agent16.md), but select only the indicated synchronized subfamilies. The exact strings are embedded in the independent [C++ verifier](../sims/verify-lacunarity-marker-agent4.cpp). The following table specifies the pattern, zero-based marker slot and allowed base lengths at marker/nonmarker slots.

| E | r | A0 | C0 |
|---|---:|---|---|
| 010 | 0 | 13 | 23,24,27,29,30,31,33,34 |
| 010 | 0 | 13 | 24,27,29,30,31,33,34,35 |
| 010 | 0 | 28,29 | 24,25,26,27,30,31,32,33,34,35 |
| 010 | 0 | 30,31 | 24,25,26,27,28,29,32,33,34,35 |
| 02120 | 1 | 23,29,30,31 | 13,24,27,33,34 |
| 012010 | 0 | 30,31,34 | 13,23,24,27,29,33 |
| 02102120 | 4 | 23,27,29,31,33 | 13,24,30,34 |
| 012102120210 | 5 | 27,29,34,35 | 13,24,30,31,33 |

For each design the verifier independently tests (S),(L) for its union, then every short-period condition. It also computes exact letter possibilities by prefix/suffix length sets. For slot i, enumerate reachable preceding lengths a and following lengths b, and each allowed base word X of length x at the slot. The total is l=a+x+b; at offset a+j, letter e_i+X[j] is possible. Record its bit in the mask of (l,a+j). This is exact because each prefix and suffix length is independently realizable with allowed slot choices. For every integer l=69,...,314 at least one of the eight designs has an offset J such that at both lengths l,l+1, the possible-letter masks at both offsets J,J+1 equal 111 binary. In particular, any real R in [69,315] has a common design and offset J at which an arbitrary prescribed letter can be placed at either J or J+1 in any block of length floor(R) or ceil(R). Choices may be different in every macro. The 315 endpoint is covered by l=314. The proof of section 4 gives compatibility for every such choice.

Actual independent C++17 execution with assertions enabled:
    family=4 maxblocks=3 local=292 sync=292 PASS
    family=12 maxblocks=3 local=7212 sync=7212 PASS
    family=1 maxblocks=2 local=7 sync=3 PASS
    family=1 maxblocks=2 local=7 sync=3 PASS
    p=21 synchronization=1440 local=42 PASS
    design new covered intervals: 4,6,19,2,64,26,57,68
    all 246 consecutive-length intervals [69,315] covered PASS
The nine-image families each check 3,087 local and 55,575 synchronization contexts; twelve-image families each check 7,212 of each. No search heuristic is used in verification. Compile g++ -O3 -std=c++17 sims/verify-lacunarity-marker-agent4.cpp -o /tmp/lac; /tmp/lac. Do not define NDEBUG.

### Analytic continuation for R>=315

Use just the synchronized long subfamily B_24,...,B_35, whose (S),(L) checks are above. Choose M in {13,17,18,19} or M>=23 with 24M+3<=R<=35M-3. These intervals cover [315,infinity): the first is [315,452], the next starts at 411; the remaining special gaps also overlap, and successive M>=23 intervals overlap. Currie's circular square-free M-uniform morphism E exists for each such M. Arbitrary long-family expansions of E(t) preserve square-freeness by section 3. For each l in {floor R,ceil R} select baseline inner lengths with first in [27,35], last in [24,32], and all interior in [24,35]; every integer total in [24M+3,35M-3] is obtained. Choose J=floor(R/2); both windows at J,J+1 of length four lie strictly in the unchanged interior, since R>=315. To place any desired letter at j=J or J+1, choose d in {0,1,2,3} so baseline letter at j+d is that letter; shorten first block by d and lengthen last by d. The resulting block has same length and the desired letter at j. The guides are arbitrary and compatible. This proves flexibility and compatibility for every R>=69. Using only the four published lengths 23..26, the same argument with first length 26, last 23, interior 23..26 and M>=23 works on intervals [23M+3,26M-3] covering [532,infinity). Thus even the published-only alternative is slightly stronger than the previous ratio 536.

## 5. Real-grid composition: strict scale invariant and arbitrary shifts

At a stage maintain W(x)=t[psi(x)]+c(x) modulo 3 for x in Z, with t an arbitrary bi-infinite square-free terminal word, c and integer-valued psi fixed, all prior constraints guaranteed, and some real phase a and P>0 such that
    |psi(x)-(x-a)/P| < 1.
No monotonicity of psi is required.

For the next progression r+Qn with R=Q/P>=69 put y_n=(r+Qn-a)/P. Choose one compatible macro family and offset J as in section 4. Partition the current terminal index line at b_n=floor(y_n)-J. The lengths l_n=b_(n+1)-b_n are exactly floor R or ceil R. The sample index j_n=psi(r+Qn) is floor(y_n) or ceil(y_n), by the strict invariant. Therefore j_n-b_n is J or J+1 (at integer y_n it is J). Independently choose U_n of length l_n with letter -c(r+Qn) at this offset. The construction guarantees that t defined by
    t[b_n+h]=s[n]+U_n[h], 0<=h<l_n
is square-free for every bi-infinite square-free s. Previous constraints remain valid, and W(r+Qn)=s[n].

Let phi(x)=n iff b_n<=psi(x)<b_(n+1), and c'(x)=c(x)+U_n[psi(x)-b_n]. Then W(x)=s[phi(x)]+c'(x). The bounds b_n>y_n-J-1, b_(n+1)<=y_(n+1)-J and the old strict invariant give
    n-(J+2)/R < (x-r)/Q < n+1-(J-1)/R.
Choose a'=r+P(R/2-J). Thus
    n-1/2-2/R < (x-a')/Q < n+1/2+1/R,
so |phi(x)-(x-a')/Q|<1. The new scale is exactly Q, not an LCM or product. The arbitrary real phase permits noncentral flexible offsets. Strict inequalities are important: they reduce the necessary offset alternatives to J and J+1.

Start from identity P=1,a=0 for p_0>=69. For p_0=3 use source Table 2 H with length 54 and offset-one projected length-18 word:
    H=012021201210201021012102012021012102120102012102120210
    H[1::3]=120102101210201021.
The independent checker verifies (S),(L) for both singleton translated families (normalize the latter's first letter to 0). Set W(x)=H(t)[x-r_0+1], psi=floor((x-r_0+1)/54), P=54,a=r_0; the strict invariant holds and the p=3 projection is square-free. Subsequent first ratio p_1/54>=69 suffices. For all-residue admissible p use a circular uniform seed at scale p; for p=21 use the known two-letter transducer W(21i+r)=t[i+e[r]]+c[r], e=000011110000111111111 and c=010220122102201021012. The strict phase invariant holds because e[0]=0 and for 0<r<21 the error e[r]-r/21 lies strictly between -1 and 1. The checker independently reproduces all 1,440 synchronization comparisons and 42 length-six source tests. In the transducer, squares of half-length <=40 lie in five consecutive blocks; larger squares contain a complete block in the first half, so alignment forces period divisible by 21 and a square in a residue sequence. Hence this seed is valid. In each case all constraints are guaranteed for every terminal t.

For every finite initial list, apply the construction successively and use a bi-infinite Thue word as final terminal. Compactness of A^Z (closed square-freeness constraints, each violated by a finite factor) yields a word satisfying the whole infinite list. Restriction to x>=0 proves the one-sided statements. This addresses arbitrary list size and all block boundaries, rather than finite empirical prefixes.

## 6. Exponential prefix complexity

For each integer p>=69, section 4 supplies a compatible family of at least three distinct length-p base macros, all beginning in 0. For finite designs this follows from flexibility at J (all three letters occur). For the analytic range normalize E(0)'s initial letter to 0 by a global cyclic output permutation, and use the four compensated shifts, which have different first block lengths and therefore different words by (S). Thus a family of at least three is available. Start with one fixed length-p macro U at every block: W=U(t), so W(pn)=t[n], and the strict scale invariant is immediate. Impose all later zero-residue progressions by section 5. Compactness can be applied on the space of first-stage terminal words t, since U is fixed and each finite list is feasible; hence the limiting W=U(t) still has this representation.

Now independently change any whole first-stage block that contains no sample from a later progression to any of the at least three base images (translated by its fixed t_n). Compatibility keeps W square-free; the first progression unchanged, because all images begin in 0; all later progressions unchanged, because the altered blocks have no samples. Among the first floor(N/p) full blocks, at most
    1+sum_(i>=1) floor((N-1)/p_i) <= 1+N/(68p)
meet any later zero-residue sample (all share zero). This yields at least 3^[floor(N/p)-1-N/(68p)] distinct prefixes. In particular the liminf lower bound follows. Arbitrary shifted residues do not satisfy this counting bound; no entropy claim for those is inferred.

For p>=841 choose M=floor(p/29)>=29 and a circular seed pattern of length M, normalized to start0. Assign baseline inner lengths 29 or 30 with total p (the remainder p-29M<29<=M). Pair consecutive slots, leaving the last fixed if M odd. Each pair has total 58,59 or 60, and admits at least eleven ordered pairs of lengths in [24,35] with that total. The synchronized long family ensures all 11^floor(M/2) choices produce distinct compatible macros (a first differing block cannot be a prefix of another by (S)). They all begin in 0. Repeating the block-switch count gives the stronger bound in section 2; floor(M/2)/p > (M-1)/(58(M+1)) >=28/(58*30), and multiplication by (67/68) log11 gives >0.038.

## 7. Disposition

Independent review B ACCEPTS the original Question 33 solution at the pinned revision; the new stronger existence and entropy theorems use a separate synchronization argument and exact finite certificates. The full sequence classification of Question 32 and fixed-pair classifications of Question 34/35 are not settled. The original (5,8) pair has already been separately internally verified, unlike the historical status paragraph in Agent 44's original report. Review A and collective synthesis/promotion are still required for the original distinct Question 33 count; new extensions need their own review.