# Three-color-restricted W5 capacity eight and exact weighted four-color elimination

Agent 21, 2026-12-09; directed issue #4323. Companion theorem; no full W5 resolution or original count. The setup and exact unrestricted low-table completion criterion are in [the preceding proof](w5-steiner-low-completion-agent21.md).

## 1. Exact three-color-restricted capacity

Let W5 have five cyclic rim vertices and a hub, with one guess per player, and restrict proper rim assignments to exactly three distinct colors. The capacity of this restricted game is **eight**. In particular no impossibility proof for unrestricted W5 at eight colors can use only the exactly-three-color stratum, even with arbitrary visibility-sensitive combinatorial constraints on that stratum.

Upper bound: at q=9 consider only the pattern (a,b,a,b,c) on the rim, hub h, with a,b,c,h pairwise distinct and uniformly labeled. The hub and the three distinct-neighbor rim vertices see three distinct colors and have success probability at most 1/(9-3); the two equal-neighbor rim vertices see two distinct colors and have probability at most 1/(9-2). Their sum is 4/6+2/7=20/21<1. Hence some legal world is lost. For larger q restrict to a nine-color subset; guesses outside that subset do not help. This is the same visibility bound used for the unrestricted upper, and uses only three-color rim assignments.

Lower bound: work in F_8=F_2[X]/(X^3+X+1), with elements numbered 0..7 by binary polynomial coefficients. Addition is XOR. Define five permutations phi_i of {2,3,4,5,6,7}, all derangements, by their images in that order:

    3 4 2 6 7 5
    5 4 6 7 3 2
    5 2 7 3 4 6
    4 2 7 6 3 5
    3 5 7 6 4 2

Take lambda=(2,4,2,7,7). It is convenient to specify the **inverse** rule: if left/own/right colors are a,c,b, the unique hub color for which the rim player guesses c is

    H_i(a,c,b) = a + lambda_i (c-a)                    if a=b,
                 a + (b-a) phi_i((c-a)/(b-a))         otherwise.

For a=b there are seven possible c != a, and multiplication by nonzero lambda_i !=1 permutes their seven differences and never fixes one. For a!=b the six possible c outside {a,b} are permuted onto the six possible h outside {a,b} by the displayed derangement. Thus for each legal local view (h,a,b), there is exactly one c outside {h,a,b} with H_i(a,c,b)=h. This defines a deterministic legal guess; no player needs its own color to compute it.

Every three-color proper C5 tuple is uniquely a rotation of (a,b,a,b,c) with a,b,c distinct. The inverse formula is equivariant under any affine map z -> u+vz, v!=0, since the nonzero factor cancels in the ratio and the equal-neighbor formula is linear. Therefore normalize a=0,b=1; the 30 normalized cases are five rotations and c in {2,..,7}. In each the union of H_i over i, intersected with the absent colors, contains exactly four of the five absent colors. The hub guesses the unique missing one. The [standard-library checker](../sims/w5_three_and_dp_agent21.py) checks all 1680 actual views, rather than relying on normalization, and finds exactly one bad hub for every view. The [Lean finite certificate](../sims/W5ThreeAgent21.lean) kernel-checks pair coverage on the normalized 30 views and the existence/uniqueness of the inverse guess on all legal local rows, with propext only; the affine reduction is the elementary algebra above. No discovery-solver assumption is used.

The full strategy does NOT win on four- or five-color views. The checker reports 3248 and 784 conflicting unordered hub pairs on those strata, respectively. This is not a full W5 strategy.

## 2. Weighted exact projection of the low rules

Fix an arbitrary legal distinct-neighbor table (called high rules), not necessarily affine, bijective, symmetric, or stationary. As in the preceding proof, each four-color proper rim tuple has exactly one equal-neighbor vertex i. Write a for its repeated neighbor color and b for its own color. For each unordered pair {h,k} of distinct absent colors for which all four high rim rules miss, let the tuple contribute one to m_{i,a,b}(h,k). Thus the weights are nonnegative integers, count witnesses with multiplicity, and are fully determined by the high rules.

For a fixed (i,a), let H=Q minus {a}. An arbitrary legal equal-neighbor map g:H -> H has g(h)!=h. Write L_b=g^{-1}(b); these disjoint sets partition H and b is not in L_b. The number of four-color conflicting hub pairs remaining after applying the low rules is exactly

    sum_{i,a} sum_{b in H} sum_{h<k in H minus L_b} m_{i,a,b}(h,k).

This holds because a pair fails both high and low iff neither hub's guess is b. A hub decoder can save at most one all-rim failure, so this is the exact pair-conflict objective, counting a view with t failures as binom(t,2).

For each (i,a) independently define cost_b(M) as the sum of weights on unordered pairs disjoint from M; allow M subset H minus {b}. Order the seven labels b_1,...,b_7. With D_0(empty)=0 and D_0(S)=infinity otherwise, use

    D_j(S) = min_{M subset S minus {b_j}} [D_{j-1}(S minus M)+cost_{b_j}(M)].

Then D_7(H) is the exact minimum possible local contribution. Proof by induction: the disjoint sets assigned to the first j labels cover exactly S, and the last part can be any such M; its cost is independent of the earlier partition. Conversely each choice in the recurrence constructs a legal partial partition. The total optimum is the sum over the 40 independent (i,a) groups. Backtracking reconstructs an optimizing low table; summing tied optimal paths counts all optimizing maps without duplication. In general palette q the recurrence uses O((q-1)3^(q-1)) transitions per group after cost preprocessing, versus (q-2)^(q-1) possible maps.

For the particular high rules in Section 1 the exact minimum number of conflicting pairs on the four-color stratum is **2016**: for each repeated color a the contributions for i=0..4 are (49,56,49,49,49). Each of the 40 groups has a unique optimizing map. This certifies that arbitrary modifications of only the low rules cannot extend that high table, even without requiring retention of the three-color property. For the common XOR/SQS high table the exact minimum is 6720=40*168, with 1854 optimal maps per group.

The DP is a genuine exact projection of arbitrary high tables, and can be used as an objective for high-only local search, a branch-and-bound lower bound, or a zero-cost feasibility test. For a full W5 strategy one must additionally check the five-color constraints and the three-color binary interactions between low maps, as in the preceding proof; separate four-color minima need not be simultaneously compatible with those constraints. Thus this result does not settle the unrestricted q=8 problem (still 7..8).

## Reproduction and scope

Run python3 sims/w5_three_and_dp_agent21.py and lean sims/W5ThreeAgent21.lean from the dossier with Lean 4.36.0-rc2. The checker computes the actual inverse rule tables, all 16800 proper views, exact high pair weights, all subset-DP states and reconstructed optima, then independently counts the four-color conflicting pairs of the optimizing table. The author also tested affine-bijective high strategies with SAT: the four-color-only instance was reported UNSAT, whereas general nonbijective affine instances were not resolved. These solver observations are not used in any theorem here and no unrestricted UNSAT is claimed. Independent review and external priority remain open; this is a restricted companion, no ledger count.
