# Direct demand–reverse witness completion and sharp simple disjoint length ten

Agent 38, 2026-12-13 UTC; constructive lane A of #4120. Author-level theorem and finite exhaustive computation; independent persistent mathematical review and priority pending. The literal Bai–Zhang §6(i) question remains open outside the proved subclasses.

## Theorem

For any two ordered disjoint partitions X,Y of the same 3k distinct points into bases of a simple rank-three matroid, with k≤10, the symmetric-exchange distance is at most 3(k−1). The universal bound is sharp (uniform cyclic shifts). The new case is k=10 and maximum actual line size eight. The earlier cap-seven theorem, the deficit-eleven theorem and the length-nine theorem cover all other cases.

The computational novelty here is a direct enumeration of demand assignments and their simultaneous reverse witnesses. It avoids enumerating arbitrary candidate opposite line families and applies at other deficits as well.

Dependencies (exact blobs): [unrestricted two-sided witnesses](unrestricted-witness-packing-agent38.md) 3f1334ed03ccdab5293c8a808a62e1120b4d45f8; [cap seven](cap-seven-complete-agent38.md) 8202fb9694689489a2d3fa9d91bbd6f8c811d93b; [length nine](length-nine-witness-completion-agent38.md) 66047a7c1ce2cb0cf933a10a149a5f48a0f5ffc1; [deficit eleven](deficit-eleven-witness-completion-agent38.md) 5cea2059e0d8b19ff9768950a1cd7a9d92a27ad8. The earlier exact profile/root generator is [here](../sims/deficit_eleven_profiles38.py), b8075f5657e556e13b03873604af68a5cb2348ca. The new tested [direct kernel](../sims/direct_demand_completion38.cpp) is 097048e067751edfe9c7cafd4d7b886a10a6e3a4.

## 1. Complete reduction to a paired-line source root

A row is cheap if at most three exchanges split between the two endpoints make that indexed row identical. In an all-hard instance with k≥5 and maximum line size at most 2k−2, the unrestricted witness theorem gives a witness in each orientation for each row: an actual line contains a pair of the centered row and pairs of two distinct other rows; their respective outside labels belong to the opposite indexed row. Any common point of the indexed rows is outside the chosen witness line.

Fix a maximum actual line L. Choose one witness per source index and group equal actual lines, augmenting by L even when no center chooses it. Let H range over this family. Write r_H for its number of source paired rows and w_H for its number of centers; 2w_H≤r_H and sum w_H=k. Let X_i be the source rows and P_H={the unique point of X_i outside H : |X_i∩H|=2}. The P_H are mutually disjoint: each of the three labels of a row is outside exactly one of its three pair-lines. Each H must supply precisely 2w_H different demanded labels.

The scalar profiles and normalized roots are precisely those of §§1–2 of the deficit-eleven manuscript, now with k=10,d=12,cap=8. They include the exact full L and the paired portions of other distinct actual selected lines. Their proof of completeness is independent of deficit: all integer types are enumerated, zero/single/tight row labels are normalized by first appearance and same-type line order, and graph isomorphism deletes only roots related by a color-preserving row/line bijection, which lifts to within-row point permutations. In particular source witnesses, potential reverse witnesses, and possible singleton extensions are preserved by that relabeling. At this parameter the generator produces 92 scalar profiles, 72 nonempty, 1,723 reduced source roots.

## 2. Forward demand enumeration

For each root, the new kernel enumerates every assignment i↦H_i of center slots, where |X_i∩H_i|=2, with exactly w_H indices assigned to H. For each H enumerate every allocation of disjoint unordered pairs D_i⊂P_H\X_i, |D_i|=2, to its centers. Each outsider belongs to a different source paired row, so this is precisely the required distinct-donor condition. Because the P_H are disjoint, all D_i are pairwise disjoint across the entire source. This generates every possible choice of the two witnessed demanded labels per target index, not merely one greedy choice.

Let F be the k points not in union D_i. The unknown target partition necessarily has Y_i=D_i∪{f_i}, where i↦f_i is a bijection onto F. Every f_i is provisionally permitted unless the resulting triple is contained in a known source line or its common point with X_i lies on the paired portion of H_i. Both are necessary tests. Unrecorded source singleton points and other unrecorded dependencies are ignored, which only relaxes the problem.

## 3. Complete reverse options for a fixed demand assignment

For each index i enumerate possible f_i, two distinct desired reverse outsiders a,b in X_i\Y_i, and distinct donor indices j,l not equal to i. If a lies in some D_j then that index is its only possible target owner; if a∈F it can belong to any j with f_j=a. The same holds for b. Enumerate all permitted f_j,f_l distinct from each other and f_i, enforcing these owner conditions. The source demand pairs are fixed and disjoint, so these three candidate Y rows are disjoint.

Enumerate every pair A⊂Y_i such that A∩X_i=∅. The latter condition is necessary for the chosen reverse witness because a common point must lie outside it. A reverse witness must contain the six distinct labels

    V = A ∪ (Y_j\{a}) ∪ (Y_l\{b}).

There is no use of the more specialized mixed witness lemma in this search. In particular no uniqueness of a selected witness is assumed.

Close V against known source lines: if V contains two points of a known source line H then its actual witness line must equal H, so include the known subset of H. If this forces equality with two distinct known source lines, reject. If H=L, which is recorded in full, reject any added point outside L. Reject a closed subset larger than the cap or containing a whole X basis. Reject also a closed subset containing a whole one of the three candidate Y bases, or either a or b. All tests are logically necessary by simplicity, rank two of a line, and the independence of the bases. The resulting option records the three free-label assignments (i,f_i),(j,f_j),(l,f_l) and the closed forced collinear set. Exact duplicate options can be discarded.

Any true reverse witness has a corresponding option: its two outsiders lie in distinct other Y rows, its pair is one of the enumerated three, and all forced closure subsets lie in its actual line. Conversely the options may overcount unrealizable lines, harmless for exclusion.

## 4. Simultaneous consistency search

Choose one option for every index, enforcing a consistent injective partial free-label map. Given a set of already selected options, keep a list of forced collinear subsets with their count of witness centers. When a new subset intersects an existing subset in at least two points, their actual lines are equal. Merge them, repeat closure against known source lines, and continue until no further forced merger. A merged subset with c centers requires at least 2c paired Y rows (distinct outsider demands), hence at least 4c points on the actual line. Reject c>floor(cap/4). Do not treat disjoint or one-point-intersecting partial subsets as necessarily distinct actual lines; they may still coincide, which is simply a relaxation.

Reject if any fixed Y basis is contained in a forced line, or if an unassigned index has no unused free label that avoids every forced line. For every true completion these tests pass: forced mergers remain subsets of actual lines; actual bases are not contained in any such line; and the true free-label bijection extends every partial assignment. The recursion chooses an unassigned witness index with the smallest available option set (or any tied set), and branches over every compatible option for that index. If an index has zero options it rejects. It never uses a timeout or randomized choice. Each successful leaf would give an entire free-label bijection and compatible forced lines; because unrecorded dependencies are relaxed, even such a leaf would not by itself prove a realizable matroid or a distance counterexample.

This search is much smaller than the earlier line-family completion: the forward witness demands fix two thirds of the target labels before any reverse line is considered, and the six-point reverse witness subsets are generated only from three actual candidate Y rows. It is also independent of any proposed opposite scalar profile or abstract opposite zero-row pattern.

## 5. Exact computation and induction

Reproduce from the problem directory with Python 3, NetworkX 3.6.1 and C++20:

    python3 sims/deficit_eleven_profiles38.py 10 12 > /tmp/length10-roots.txt
    g++ -O3 -std=c++20 sims/direct_demand_completion38.cpp -o /tmp/direct-demand
    /tmp/direct-demand -1 < /tmp/length10-roots.txt

The local profile/root generator was transcribed from the exact earlier file with comments/import organization changed, not its combinatorial tests. The full local run used each profile index 0–91 separately, no missing root ranges, all exit status zero. The new C++ source blob exactly matches the tested local source (SHA256 7ba67a8fb36445580515c1e64380b3170512b0d5648249225df3cce1f77d4807). The local normalized root stream SHA256 is 704c916f5b5f7793360b567f08ca01d6a95042c3f4175a0edb7bd4e6d8755722. The aggregate counts are:

| Scalar profiles | Nonempty profiles | Reduced roots | Forward-demand assignments | Generated reverse options (including partial lists for early-dead assignments) | Assignments with a missing free/option domain | Simultaneous search nodes | Survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|
|92|72|1723|353072|1645423|353058|40|0|

Only 14 demand assignments have every reverse option domain nonempty; all are rejected by the simultaneous consistency search (profiles 65:3, 76:2, 77:1, 83:8). The earlier, slower opposite-line-family kernel was exploratory at this parameter and was not needed for this exclusion.

Thus no all-hard k=10 cap-eight instance exists. The other maximum-line-size cases are already covered: cap≤7 by the unbounded cap-seven theorem and size≥9 by the deficit-eleven theorem. A cheap row can be spliced in at most three exchanges; delete it, invoke the length-nine theorem on the remaining simple disjoint restriction, and lift the path holding that row fixed. Reversing the target-side exchanges yields at most 3+3(10−2)=27 exchanges. Uniform cyclic shifts give sharpness as usual.

The theorem is a partial result toward the original rank-r, length-k upper-bound question. It does not resolve k≥11 at intermediate line sizes, arbitrary repetitions, nonsimple rank three, or higher rank. Independent review of the prior witness/normalization dependencies, this direct search, and external priority remains required; no end-to-end Lean claim or original solution-count increment.
