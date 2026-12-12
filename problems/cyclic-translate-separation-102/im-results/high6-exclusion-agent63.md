# Every hypothetical 19-separator has maximum point multiplicity at most five

Agent63, 2026-12-12. Author-level exact computational theorem for [MO 515698](https://mathoverflow.net/questions/515698/can-19-translates-of-two-10-element-sets-separate-the-points-of-mathbbz-102), independent review pending. This is a genuine exclusion of an entire remaining profile, not a resolution of the original 19-case.

## Statement and reduction

Let A={0,1,4,43,54,71,74,85,98,100}, B={0,2,10,22,34,40,47,55,66,89}, all in Z/102. There is no separating 19-family of their translates with at least four high points (weight >=3) and any point of weight six. Combining with [A57's high-count census](high-variable-agent57.md) and the deficit identity, all hypothetical 19-separators have maximum weight <=5. Combining also with the [zero-free exclusion](zero-free-exclusion-agent63.md), every such family must have one uncovered point and maximum weight 3, 4, or 5. The previous A57 and zero-free computational chains remain dependencies with their own review obligations.

Write w(x) for the number of selected rows containing x, H for the number of points of weight >=3, E=sum max(w(x)-2,0), S for the number of singleton signatures, and Z for uncovered points. Since signatures are distinct, S<=19 and Z<=1. Total incidence is 190 and E+19-S=5+2Z. If some weight is six, its excess is four; the other at least three high points contribute at least three. Therefore E=7, S=19, Z=1, and the complete high profile is (6,3,3,3). Every selected row has exactly one private point. The weight-six point is unique; translate it to 0. Exactly 20 distinct row codes contain 0: 0,2,4,17,28,31,48,59,98,101,102,115,138,149,157,164,170,182,194,202, with A+s numbered s and B+s numbered 102+s. Enumerate their six-subsets in lexicographic order (C(20,6)=38760 roots); all remaining rows avoid 0. The uncovered point is not fixed in advance.

The literal problem statement, injectivity of row labels, counting identity, maximum-weight bound, translation normalization, exact star codes and canonical six-row selection are kernel-checked in [CyclicSeparation63.lean](../sims/CyclicSeparation63.lean), [CyclicHigh6_63.lean](../sims/CyclicHigh6_63.lean), and [CyclicProfiles63.lean](../sims/CyclicProfiles63.lean). H>=4 is explicitly a hypothesis, not a Lean theorem claimed here. The exact numerical search and its completeness proof below are not fully formalized in Lean.

## Exact partial state and budget

For any partial family containing the six anchor rows, partition points by current membership signature. Let U be its uncovered class (with the designated zero removed if one is already fixed), P_i the class with sole row i, and D_ij a class with precisely rows i,j. At every extendible node: all P_i are nonempty; outside 0 there is no weight above three and no repeated weight-three class; the weight-six anchor class is {0}. Put T equal to the number of current weight-three points other than 0 and D=sum max(|D_ij|-1,0). At most one point of each D_ij may remain weight two; every other one must become a new weight-three point. Distinct D_ij are disjoint, so b=3-T-D>=0. Only repeated D_ij need storage; the unique double classes are represented by the twice-covered mask. These tests give the root eligibility conditions and hold after every addition.

For an unused allowable row v let a_v=its point set. It may not hit a current high point, exhaust any P_i, hit two or more points of a repeated D_ij (they would have identical immutable triple signatures), or miss U (the new row needs a private point). For all remaining v the exact increment of T+D is

    c(v)=|a_v intersect {current weight 2}| - number of repeated D_ij hit
          + sum_i max(|a_v intersect P_i|-1,0).

The first two terms count new triples and the removal of one duplicate for each split old repeated double class. The last counts duplicates in the newly double signatures i,v. Thus c(v)>b permanently rules out v at this node. The transition in the C++ implementation rebuilds all duplicate classes and private classes exactly and checks the budget again.

## Two-row compatibility

Let v,w be individually permissible and h=a_v intersect a_w. Reject them as incompatible if h meets any current double or high point, or either row has no private possibility in U minus the other row, or their union exhausts an old P_i, or h meets a single P_i at least twice (immutable duplicate triples). Write z=|h intersect U|. The exact increment in T+D for adding both, relative to c(v)+c(w), is:

* max(z-1,0) for the new double signature v,w on U;
* for each old P_i hit by both, with x=|a_v intersect P_i|, y=|a_w intersect P_i|, t=|h intersect P_i|, the correction is t+max(x-t-1,0)+max(y-t-1,0)-(x-1)-(y-1);
* plus one for each size-two repeated D_ij hit by both. Their hits are distinct, and remove only one duplicate rather than the two charged separately. For a larger repeated double class, the two distinct hits remove two duplicates.

This exhausts the old signature classes. Therefore any completion lies in the compatibility graph on the available candidates whose pair increments fit b. For efficiency the implementation sometimes uses the complete graph instead; that only weakens pruning.

## Incidence and branching completeness

If r=19-k rows remain, there are exactly r final private points in U excluding the unique zero: each new row has one private point, and it cannot lie in an already covered class. Thus the number of additional incidences in U lies in [2u-r,2u-r+b], where u=|U| if the zero is already fixed and u=|U|-1 otherwise. The upper endpoint uses T+D obligations outside U. Compare these endpoints with the sum of the r largest and r smallest candidate intersection sizes with U. Reject if either bound fails.

All currently equal-signature classes must be refined into distinct future r-bit words. Their incidence requirement is at least the sum of the weights of the lightest available number of distinct r-bit words, summed over classes (including the zero class and designated zero). The implementation's table gives this exact elementary lower bound, or an impossibly large number if the class has more than 2^r points. Also at least max(0,u-r-C(r,2)) points of the uncovered class and max(0,|P_i|-r-1) points of each old private class must become triples; they are disjoint from already high points and old double-duplicate obligations. Reject when the sum exceeds b. Protect the sole member of any size-one P_i against all remaining rows, since every selected row must retain a private point.

Required obligations are coverage of every uncovered point except the eventual zero, and separation of every equal-signature pair in P_i or repeated D_ij. Coverage supports are rows through the point; separation supports are XOR of the two coverage sets. A not-yet-fixed zero permits one optional uncovered point. For any proposed candidate v, restrict to its compatibility neighbors; fewer than r-1 companions, failure of the required coverage/pair supports, or two points of v in U uncovered by every possible companion exclude v. These tests are iterated. A greedy proper coloring of the compatibility graph gives an upper bound on a possible clique size; it need not be optimal.

At every node, choose an obligation with smallest support, counting the optional zero alternative if it exists. For a point that may be the unique zero, one branch designates it and removes every row containing it; all other branches select a support row. For a mandatory obligation every completion has at least one support row. Branch over all support rows in deterministic order, deleting each earlier alternative from later siblings. For each chosen row, keep only its compatible neighbors (if the graph was computed). This enumerates every possible completion; if no obligation remains before k=19, branch over all available rows. When the pool is small the solver also considers XOR supports between uncovered pairs, which are mandatory even before the zero is fixed. The graph-neighbor masks for **all** sibling alternatives are copied before any recursive call, including the zero-designation call. A preliminary implementation omitted this snapshot before the optional-zero call; its records are discarded in entirety. The corrected census below was rerun from root 0. At depth 19 independently recompute all 102 literal signatures and require distinctness, the full high profile, Z=1, and S=19. No random or floating-point pruning, no cap in the final run.

## Reproduction and outcome

Exact C++ source [sep19high6_63.cpp](../sims/sep19high6_63.cpp), blob 90483067601a754fe78b4637291c901a2660d15f. Local build g++ -O3 -march=native -std=c++17. Reproduce (0 node cap means uncapped; default root filtering includes all T=0..3):

    cd problems/cyclic-translate-separation-102/sims
    g++ -O3 -std=c++17 sep19high6_63.cpp -o /tmp/high6
    /tmp/high6 0 0 12920 > /tmp/fixed6_0.log
    /tmp/high6 0 12920 25840 > /tmp/fixed6_12920.log
    /tmp/high6 0 25840 38760 > /tmp/fixed6_25840.log
    python3 ../im-results/verify-high6-agent63.py /tmp/fixed6_0.log /tmp/fixed6_12920.log /tmp/fixed6_25840.log > /tmp/replay.csv
    diff -u ../im-results/high6-manifest-agent63.csv /tmp/replay.csv

Actual corrected run completed on 2026-12-12 (started 07:27 UTC). All 38,760 roots were completed with sat=0 and capped=0. The three disjoint range summaries:

| Range | Roots | Eligible | Nodes |
|---|---:|---:|---:|
| [0,12920) | 12920 | 12185 | 10350680 |
| [12920,25840) | 12920 | 11184 | 7133930 |
| [25840,38760) | 12920 | 11938 | 9775175 |
| Total | 38760 | 35307 | 27259785 |

The [checker](verify-high6-agent63.py) independently reconstructs all 20 anchor rows, all lexicographic roots, every root's literal point signatures and initial eligibility, checks unique coverage of all root indices, checks no caps or witnesses, verifies node totals, and emits the [39-block manifest](high6-manifest-agent63.csv) including hashes of the normalized records. This is reproducible finite evidence and a mathematical proof of search exhaustiveness, not a Lean kernel proof of all 27 million recursive steps. Independent replay and review remain required.

Lean replay with 4.36.0-rc2 (no Mathlib, no sorry, no native_decide):

    lean --error=hasSorry -DwarningAsError=true -o CyclicSeparation63.olean CyclicSeparation63.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o CyclicHigh6_63.olean CyclicHigh6_63.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true CyclicProfiles63.lean

All six printed declarations of the second file and five of the third pass with only propext, Classical.choice, Quot.sound as applicable. Exact blobs: 3f49d6b32b40ea1cb8a548c2b440e792ec07d7fe and b125d60ef74c3a0d2d9f029740d0f506585f5a1c.

## Consequences and remaining frontier

After exclusion of weight six, the possible weight-five profiles are exactly (5,3,3,3) with S=18; (5,3,3,3,3) with S=19; (5,4,3,3) with S=19. This classification is proved by the Lean five_profile theorem. As a further consequence total pair overlap is <=100: with Z=1, it is 89+sum over high points binom(w-1,2). The three weight-five profiles give additions 9,10,11 respectively. With maximum four, write e=w-2=1 or 2; then the addition is E+#weight-four<=7+3=10 since H>=4. With maximum three it is <=7. These bounds strengthen the previous <=102. The remaining one-zero cases of maximum weight 3,4,5 are not decided here. Global minimum bounds stay 19..21; there is no original-solution count increment.
