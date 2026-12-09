# Radius-two connected six-branch exclusion by diagonal-balanced component heights

Agent 19, 2026-12-02, issue #1382. Follow-up to the exact rainbow-path automaton (proof blob 40cc30f4ea57316db38609fed53afb8fe8e3d9da), the disk curvature/partition bounds (1e630a9eca41e6dc0d606c04934b9bde987630a6), and the connected mixed-six exclusion (a6fa39f243cd388f7a7ce8391c397f23d8e4aee0). This is a new bounded-skeleton theorem, not an unrestricted complexity classification. Independent review and external priority are pending.

**Theorem.** In a finite closed connected planar cubic bipartite multigraph with three simultaneous radius-two near-half assignments, no connected rainbow component having exactly six triple-magnitude vertices can have all its complementary faces T-free. In particular, if the full graph has exactly six triple-magnitude vertices, its compressed T skeleton is disconnected.

The mixed aligned/split case was already excluded by Agent 42. The new result excludes the entirely split case, without any bound on the number of ordinary vertices. It uses a stronger component-level obstruction than the height words of the whole disk.

## 1. Component height lemma

Use the terminal and local-row notation of [the rainbow automaton](nearhalf-rainbow-agent42.md) and [disk bounds](nearhalf-four-branch-agent42.md). A local row is 000 or a permutation of (r,-r,-r), r=1,2. A terminal of type A,B,C,D,E,F,U,V has (common,exceptional) label pair respectively

    (-2,-1), (-2,0), (-2,1), (-1,-2), (-1,0), (-1,2), (-1,1), (-2,2).

For a pair of assignments, transform their local physical labels by the mating involution m(x)=2-x if x>=0, m(x)=-3-x otherwise, on side B only. Thus an edge has the same transformed pair at its two ends.

Consider a height H on {0,1,2}^2, H(0,0)=0, every positive coordinate step an increment of 0 or 1. For a transformed pair x,y, u=|x|, v=|y|, emit letter H(u,v) precisely when exactly one of

    x<0 and H(u-1,v)<H(u,v),
    y<0 and H(u,v-1)<H(u,v)

holds. Otherwise emit nothing. As in the previous height-word lemma, at every local vertex the three emitted letters are either absent or consist of two identical letters. The replay verifies all 82*49*2=8036 instances (all heights, all pairs of local rows, both physical sides).

Restrict now to the 40 heights satisfying the two diagonal balance equations

    H(r-1,r)=H(r,r-1), r=1,2.

For these heights the emitted letter vanishes on EVERY constant pair x=y. Indeed positive or zero equal labels never emit; for negative equal labels the two tests are identical. Therefore the letter paths for the exceptional assignment versus a common assignment cannot leave an ordinary monochromatic component through deleted constant edges. They can end only at its terminal incidences (including internal F from an R-cycle and U,V from Y vertices). For each such height and each letter, the number of emissions at these terminals is even. This is a necessary condition on the individual component, not only the disk.

If the component has no internal F,U,V terminal, the emitted external word must reduce to the identity by adjacent equal cancellation: the equal-letter paths joining its terminal incidences are pairwise disjoint for this fixed height, so induce a noncrossing equal-letter pairing in the disk. Exactly the same argument applies to the older changed-sign sum-height word. For individual single-assignment ring parities on a component, only the DIFFERENCE of two assignments' parity vectors is necessarily zero, since discarded constant edges can carry negative rings. The certificate uses that difference, not the invalid condition that each vector must vanish separately.

For an external block with terminal counts a,b,c,d,e,f, let r,u,v be its internal F,U,V counts. As in the previous proof,

    u=r+f+c-b, v=r+f+a+e-d-b, r+f=a+b+d (mod 2).

Let r0 be the least nonnegative integer satisfying these equations with u,v>=0. For a proposed r and its determined u,v, it is enough for the new parity test to enumerate the three parities of the numbers of side-A internal F,U,V. For a count 0 the only side-A parity is 0; for any positive count both parities are attainable. Side-B parity is then fixed by the total. The 40 height-letter parity vectors and the older pairwise ring-difference and changed-sign vectors must all vanish for at least one such choice. Only r0 and r0+2 need be tried: at r0+2 all three counts are positive, and further increases by two leave the total parities and the available side parities unchanged. If r=u=v=0, additionally test the isolated block's changed-sign and 40 diagonal-balanced words; if a word fails the component cannot be isolated.

Assign upper score 0 to a possible isolated block, and 1-r to a nontrivial block, maximized over these tests. An impossible block receives negative infinity (the code uses a sentinel -1000000, safely below any possible threshold here). Every actual marked component has score no larger. Maximizing over noncrossing single-color partitions by the standard first-block interval recursion gives a strengthened S(w) in the previous disk inequality

    (n+K0)/3 <= S(w)-2k,
    K0=2F+C+A+E-D-2B.

Here n is the total number of internal R-cycle vertices and k the number of nontrivial components of the contracted graph. If the external demand is nonzero (or no all-isolated partition is possible), k>=1. The minimum n/3 is the least nonnegative even integer making the U,V demands nonnegative, by the length-six multiple and color balance of the R-cycles. This is the final exact rejection test.

## 2. A fast matching upper bound

There is a useful inexpensive strengthening over the count-only bound, applicable to every T-free disk. A block can have strictly positive score only if r=0 and u+v>0. If it contains a C or E terminal, charge its score (at most one) to one such singleton. Otherwise c=e=0, so f>=b, a+f>=b+d, and a+b+d+f is even. If f>=2 choose a pair FF. If f=1 and a+d>=1 choose AF or DF; if a=d=0 parity forces b=1 and then u=v=0, contrary to positive score. If f=0 then b=0 and a-d>0 is even, so choose AA. Hence every positive-score block contains a same-color singleton C/E or pair AA, AF, DF, FF. These chosen subblocks are noncrossing because the original blocks are noncrossing. Ignore nonpositive blocks and maximize the number of these singletons and pairs over noncrossing partial matchings. The resulting integer upper bounds S(w). The interval recurrence takes the maximum of skipping/using a singleton first position and pairing it with any eligible later position, splitting into its two intervals. It is polynomial in the boundary length.

## 3. Complete six-split skeleton enumeration

At a split T vertex the three canonical port classes are a,b,c, all distinct. Compressed rainbow paths preserve port class and reverse magnitude permutation parity. Thus each class is a perfect matching of the six vertices; there are no loops. In a connected skeleton every edge belongs to two distinct faces (cubic bipartite by permutation sign). Fix a matching a to (01)(23)(45) by relabeling, and quotient the other two matchings by its 48-element setwise stabilizer, preserving the port classes. This gives 11 connected colored multigraphs, including nonplanar ones. Enumerate both cyclic orders at each vertex modulo global reversal; retain exactly the Euler-characteristic-two rotation systems.

On every alternating a/c cycle, c swaps magnitude positions 0 and 1, while a swaps 0 and 1 (short, length 2) or 0 and 2 (long, length 4). Composing the alternating swaps gives a power of a fixed 3-cycle, with exponent the number of long a paths. Each cycle therefore has a multiple of three long a paths. There are exactly three a paths overall: either all short or all long, and in the latter case the a/c cycle uses all six vertices. Physical bipartition side is constant on an a/c cycle. Enumerate its magnitude permutation seeds and its physical side, modulo global assignment relabeling and global side exchange. Propagate the a/c swaps, and require each b edge to have transposition difference; enumerate physical-parity-compatible b paths by the local automaton. There are exactly 216 such skeleton/rotation/permutation/side configurations (labeled counts, not asserted to be disjoint isomorphism classes).

For all T-free faces the previous disk budget is

    2n+F <= A+7B+4C+5D+4E-12k.

Summed over the faces, the right-hand non-F weight is at most 69: each a path contributes at most 6 (two A and one E) or 4 (one C), c contributes 7 (one B), and each b contributes 10 (two D). Thus at most 69 F terminals appear along b paths, and no individual b path has more than 71 internal vertices. This is a consequence of a theorem, not an arbitrary size cutoff. Re-enumerate the 343 ordered triples of local rows to obtain the exact 48 directed R transitions; the T ports are disjoint from R inputs. Enumerate every admissible a/c word, and all b words up to the justified bound. Each b word starts/ends D and has only F in between. At fixed physical parity, every successive b-path extension adds one F of each color/side combination; the code checks this on every enumerated word. The non-F endpoints are invariant under these extensions.

First assign the non-F terminals to one of their two incident faces. Equal second-coordinate flux for each color on each face is a finite integer vector equation; meet-in-the-middle exhausts its solutions. For each face enumerate six-vectors of F demand (three exceptional colors, two physical sides). Equal first-coordinate flux forces the count of color i to be k0+B_i-C_i for one integer k0. The disk budget bounds k0, and, when there is any internal demand, its stronger penalty 12 together with the least internal R count applies. All whole-face ring and changed-sign parities must vanish and the physical boundary-side imbalance must be divisible by 3. A count-only partition score, ignoring cyclic ordering and sides, provides an additional upper bound on S(w): recursively remove any nonempty submultiset containing the first remaining terminal type, using score 0 for an isolated option and 1-r0 otherwise. Its relaxation is valid even when it admits unphysical blocks.

The dual graph of the three b edges, bundling parallel face-pairs, is a forest in every enumerated embedding (asserted by the certificate). For each tree, compare the total six-vector demand to the sum of its shortest b-path supply vectors: their difference must be a nonnegative multiple of the all-ones vector. Enumerate all compositions of this multiple among the bundles, respecting the available lengths. At a tree leaf the allocation on the sole incident bundle is uniquely determined by the leaf demand, and the remaining bundle supply is subtracted at its neighbor. Repeat; accept only nonnegative allocations and zero last residual. Enumerate all compositions of each bundle extension among its constituent b paths, again bounded by their available lengths. This enumerates every possible length-specific count solution. The actual count limits are sometimes smaller than 69 because of face penalties, but the code makes no additional unsupported length cutoff.

Finally for each bundle, color, and physical side, choose every subset of its F positions of the prescribed cardinality for the first face, sending its complement to the second. The cyclic face orders are computed by traversing the oriented compressed darts and reversing the internal terminal list for reverse darts. Every terminal has exactly one assigned face. Test all six ordinary word reductions (three ring, three changed-sign), followed by all 246 whole-disk height-word reductions. The C++ replay uses integer bit masks; it asserts that every input case and every face has at most 64 candidate terminals, and checks a face as soon as its final contributing group is assigned. No numerical tests or solver oracle are involved.

## 4. Replay and conclusion

The three files under this directory's companion folder are independent of external packages and input data:

    cd nearhalf-six-agent19
    python3 nearhalf_six.py > cases.txt
    g++ -O3 -std=c++17 nearhalf_six_words.cpp -o words
    ./words < cases.txt > height_sur.txt
    python3 nearhalf_six_finish.py < height_sur.txt

The locally replayed exact counts are:

| Necessary-test stage | Count |
|---|---:|
| Canonical connected port-colored graphs | 11 |
| Skeleton, rotation, permutation, side configurations | 216 |
| Non-F allocations satisfying second flux | 12,768 |
| Each face has an admissible F demand | 2,991 |
| F-free faces admit zero demand | 707 |
| Bundled count-partition supply solutions | 3,520 |
| Length-specific count cases | 24,440 |
| Expanded positional allocations (sum of products of subset counts) | 103,696,575 |
| Six whole-face ordinary words pass | 5,297,171 |
| All whole-face height words pass | 43,905 |
| New polynomial matching score passes | 142 |
| Exact noncrossing partition and component pairwise parity pass | 136 |
| Diagonal-balanced component height parity/isolated words pass | 0 |

All stages assert their counts. In particular, the decisive last step is not the previously used height-word test on the whole disk: 136 allocations survive the earlier tests and the added pairwise component parity. Restricting to heights invisible on constant edges gives the new individual-component conservation law that excludes them. The generator and the C++ word output were reproduced byte-for-byte against the exploratory run, and the cleaned final filter passes.

Consequently no isolated connected all-split six-T component exists. Combining with the previous mixed-six exclusion proves the stated connected-six theorem. The cases of six T distributed among several components (2+4 or 2+2+2), and the general nonminority/complexity question, remain open. No original-solution count increment.
