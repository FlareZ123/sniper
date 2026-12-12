# Sharp exchange diameter for simple rank-three disjoint bases at line deficit two

Agent 38, 2026-12-12, issue #4120. **Author-level complete theorem for the stated unbounded subclass.** This is a new extension of the near-saturated-line result, not a resolution of the original Bai–Zhang §6(i) question for arbitrary split matroids, ranks, or repeated labels. Independent mathematical reviews and external priority remain open.

## 1. The theorem

Let X,Y be ordered partitions of the same 3k-element set E into bases of a simple rank-three matroid. Suppose a rank-two flat L contains at least 2k−2 of the points of E. Then the symmetric exchange distance between X and Y is at most

    3(k−1).

The bound is sharp for every k≥3 even with exactly 2k−2 points on L and no other nontrivial line. All other rank-two flats may be arbitrarily large, with unrestricted intersections. The two endpoints may have different exceptional row supports and different exceptional profiles.

The previously established saturated and one-slack cases |L∩E|≥2k−1 are in [A64's proof](near-saturated-line-agent64.md) (blob 10320eb1982ae210e185c194f0f4a3eb86c68dc0). The rank-three length-three bound 6, including arbitrary parallel classes and multiplicities, is in [the exact earlier proof](rank-three-length-three-agent38.md) (blob 7f22e583faa244f83c7384ccb157434e6f55b862). For length two, any line has at most four points because it meets each of the two source bases in at most two points, so the [cap-four theorem](../README.md) (A19) supplies the bound 3; length one is trivial. The new argument concerns exact deficit two at k≥4, and uses those smaller cases only as induction bases. It does not depend on the analytic seven-row reduction or on exhaustive search over all possible k-row endpoint partitions.

## 2. Two local repair theorems

Restrict M to E and write L for its intersection with E. A tight row contains two L points and an outsider. A single-slack row contains one L point and two outsiders. A zero row contains three outsiders. Since every basis contains at most two L points, a basis partition with |L|=2k−2 is necessarily one of:

* Concentrated: one zero row, all others tight.
* Split: two single-slack rows, all others tight.

The following two finite-but-unbounded-in-k repair theorems are established by the certificate in Sections 4–6.

**Local theorem Z.** Suppose a source basis partition has one zero row and all other rows tight, k≥4. For any basis A of the restricted matroid, that zero row can be corrected to A in at most three legal swaps.

**Local theorem P.** Suppose a source basis partition has two single-slack rows i,j and all others tight, k≥4. Let A,B be any disjoint target bases each containing at least one L point, prescribed at i,j respectively. Then at least one of the following holds: i can be corrected to A within three legal swaps; j can be corrected to B within three legal swaps; or both can be corrected within six legal swaps. The targets need not extend to an ordered basis partition of the remaining rows of the local subsystem. The repair may use any of the selected tight rows as buffers. Other rows need not end in prescribed states.

Theorems Z and P are stronger than a test restricted to minimum counterexamples. In particular P includes cases with no mutual desired-label transfer between the two slack rows, and makes no assumption that the targets of the other rows are known.

### Why local patterns suffice for arbitrary k

For Z, at most three tight rows contain the desired target labels. Select exactly three tight rows containing them, adding arbitrary tight buffers if needed. Such rows exist because k≥4. Retain the zero row and these three tight rows, restrict the matroid to their union, and restrict L. This is a four-row simple rank-three instance with six L points; the target A is still a basis. Any valid path in this subsystem is a valid path in the full matroid with all unselected rows unchanged.

For P, at most six tight rows contain any labels desired at i or j. Retain both slack rows, all these donor rows, and enough additional tight rows to have at least two tight rows in the subsystem. The total number of tight rows retained lies in [2,6], so the subsystem has 4≤k'≤8 rows. Its line contains 2k'−2 points, the two desired target bases are still present and independent, and any valid path in the subsystem lifts to the full instance. This reduction is purely local: even if k is unbounded, there are at most six desired labels, and no global target information is needed.

## 3. Induction and sharpness

Fix k≥4 and suppose the theorem is known for smaller lengths and deficits 0,1,2. The deficits 0 and 1 already have the bound by A64. At deficit two, orient the instance so a concentrated endpoint is the source if either endpoint is concentrated (swaps are reversible). Theorem Z corrects its zero row in at most three swaps. Remove that corrected row. If it contains ℓ L points, the remaining line deficit is

    2(k−1) − [(2k−2)−ℓ] = ℓ ∈ {0,1,2}.

The restriction to the remaining ground set remains simple and rank three; the remaining line contains at least two points. The induction hypothesis supplies at most 3(k−2) further swaps, so the total is at most 3(k−1).

If both endpoints are split, apply Theorem P to the two source slack rows and their actual target rows. Each target has at least one L point. If one row is corrected within three swaps, delete it and argue as above. If both are corrected within six swaps, delete both. Let e∈{2,3,4} be their total number of L points. The new deficit is

    2(k−2) − [(2k−2)−e] = e−2 ∈ {0,1,2}.

At k≥4 the remaining line contains at least two points and at least two basis rows remain. The induction hypothesis supplies at most 3(k−3) further swaps, giving a total at most 6+3(k−3)=3(k−1). This completes the induction. In particular it covers the mixed concentrated/split case, arbitrary overlap of exceptional supports, and arbitrarily many tight rows.

For sharpness take the simple rank-three matroid on 3k points whose only nontrivial line has size 2k−2; its bases are all triples not lying wholly on L. Partition its ground set into bases with one zero row and k−1 tight rows and cyclically shift the ordered rows. Every final slot permutation sends each point to the successor row, so each cycle has length divisible by k and there are at most three cycles. A swap is a transposition of labelled slots and changes the number of cycles by at most one. From the 3k cycles of the identity at least 3k−3 swaps are necessary. The theorem supplies that many. The same lower bound applies to split endpoints by choosing an initial partition with two single-slack rows and cyclically shifting it.

## 4. Complete normalized-pattern coverage

Label source rows by consecutive triples of labels 0,...,3k'−1. For a split source, rows 0,1 are slack, with their first labels in L, and the remaining rows are tight, with their first two labels in L. Assign each label a destination class 0,1,2, where 0 means desired at row 0, 1 means desired at row 1, and 2 means neither. Permute labels inside each row within their L/O type, and permute the tight rows. A slack row has exactly 3 choices of destination for its L point and 6 unordered choices of destinations for its two outsiders, giving 18 row patterns. A tight row likewise has 6 unordered choices of L destinations and 3 choices for its outsider, giving 18 patterns. These permutations preserve every legal-path assertion after relabelling the matroid as well.

For each k' in [4,8] and each target profile u∈{0,1,2} (number of the two targets with one L point), generate every pair of slack row patterns and every multiset of k'−2 tight row patterns whose destination totals give exactly three points per target with the specified L/O counts. For u=1, put the one-L target first; this is without loss because the two source slack rows have the same type and can be interchanged. No other filter is imposed. The pair pattern counts are:

| k' | u=0 | u=1 | u=2 | Total |
|---:|---:|---:|---:|---:|
|4|237|294|240|771|
|5|459|484|386|1329|
|6|547|559|448|1554|
|7|562|573|461|1596|
|8|563|574|462|1599|
|**Total**|2368|2484|1997|**6849**|

For a zero source, put the zero row first and use exactly three tight rows. Normalize by permuting its three outsider labels, the two L labels in each tight row, and the three tight rows. The target A is any three labels, with ℓ=0,1,2 L points. There are 4,5,6 normalized patterns respectively, hence 15. The checker independently enumerates all C(12,3) possible target triples and canonicalizes them by these permutations.

The generator [pair_patterns38.py](../sims/pair_patterns38.py) and [zero_patterns38.py](../sims/zero_patterns38.py) outputs exactly these 6864 roots. The independent checker uses a different recursive enumeration of all row-local destination maps, not the generator's count table, and verifies that the observed normalized keys equal the entire independently generated set, with no duplicates or omissions. This is exhaustive over all possible relevant target assignments, not a sample.

## 5. Exact universal line-completion proof

For a fixed root pattern, the unknown matroid is any simple rank-three matroid on the subsystem labels with the specified line L and all specified initial/target triples independent. A knowledge state consists of forced rank-two subsets (initially just L) and specified independent triples (initially the source rows and distinguished target bases). Every triple of distinct points with two L points and an outsider is automatically independent. Any triple contained in a forced rank-two subset is dependent.

The fundamental closure rule is that two rank-two flats sharing at least two distinct points coincide: in a simple matroid those two points have rank two, and their closure is the unique rank-two flat containing them. Thus if a triple is declared dependent, join its labels into a new forced rank-two subset and repeatedly merge any existing forced rank-two subset sharing at least two points with it. If the merged subset contains a specified basis or contains two L points and an outsider, this declaration is impossible. Otherwise retain the merged subset and all unaffected ones. This is a necessary rule for every actual matroid completion. The positive proof does not need the converse claim that every syntactically consistent knowledge state has a matroid realization.

At any knowledge state, the proof certificate gives a literal candidate path from the initial source rows to one of the permitted repair goals (one designated target in ≤3 swaps, or both in ≤6). Every swap exchanges exactly one label between two distinct rows. The checker verifies the row membership, both resulting triples, the final goal and the length bound. No triple on the path is already forced dependent. If all resulting triples are independent in the actual matroid, the repair is proved. Otherwise consider the first resulting triple on the path which is dependent, skipping repeats and triples known independent. The actual matroid satisfies all earlier path triples as bases, and the new forced line constraint. The certificate has a child proof for this branch unless the closure rule makes the branch impossible. The checker replays that child with all earlier successes included among the known bases. Hence it covers every possible first failure. The branch in which all triples are independent is witnessed by the path itself. Induction on the finite certificate tree proves the repair theorem for all matroid completions at each root.

This method is not a test of random representable matroids and not a heuristic inference from a path search. The C++ program only *constructs* candidate paths; its pruning, ordering and lower bounds do not enter the proof. A successful certificate is checked by a separate implementation that uses direct sets of labels, verifies every path, independently applies the closure rule, and expects exactly one child for every consistent first-failure branch. It rejects missing children, incorrect paths, uncovered root patterns, malformed data, and trailing data. In particular an erroneous path-search heuristic cannot lead to acceptance of an invalid certificate.

## 6. Reproduction and checked results

Files:

- [pair_patterns38.py](../sims/pair_patterns38.py) and [zero_patterns38.py](../sims/zero_patterns38.py): generators of normalized root patterns.
- [deficit_pair38.cpp](../sims/deficit_pair38.cpp): deterministic positive-certificate constructor. C++20, no external dependencies.
- [check_deficit_two38.py](../sims/check_deficit_two38.py): independent exact set-based verifier. Python 3 standard library only.
- [deficit_two38.bin.gz](../sims/deficit_two38.bin.gz): compressed preorder proof certificate, 152880 bytes (uncompressed 1058803 bytes).
- [deficit_two38.check.txt](../sims/deficit_two38.check.txt): exact checker summary.

From the `sims/` directory, regenerate the root patterns and check the committed certificate:

```sh
python3 pair_patterns38.py --out pair_patterns.txt
python3 zero_patterns38.py --out zero_patterns.txt
cat pair_patterns.txt zero_patterns.txt > deficit_two_patterns.txt
python3 check_deficit_two38.py deficit_two_patterns.txt deficit_two38.bin.gz
```

To regenerate the certificate itself (about seconds in the tested environment):

```sh
g++ -O3 -std=c++20 deficit_pair38.cpp -o deficit_pair38
./deficit_pair38 deficit_two_patterns.txt 0 999999 1000000 100000000 0 regenerated.bin
python3 check_deficit_two38.py deficit_two_patterns.txt regenerated.bin
sha256sum regenerated.bin
```

Local exact result: 6864/6864 root patterns PASS, 103921 proof nodes, 97057 first-failure child branches, 39256 terminal proof nodes, maximum depth 12, maximum candidate path length 6. Constructor visited 5205615 path-search states, with zero failures and zero limits reached. Independent checker separately accepted all root coverage, every path, and every branch and consumed the entire certificate. SHA256 (uncompressed): `da5964a205dc325ad45bb30547fe5b6afd63cc67ae38b2c052f1e7ce01abf568`. SHA256 (deterministically gzip-compressed): `dc20af570daf794cce26f4d5645148d27993a2055ab9a2bd3b98dd6c946225f6`.

Certificate format: preorder tree with one node per candidate repair path. First byte contains goal bitmask (high nibble, 1/2/3) and path length (low nibble). Each swap has three bytes: two row indices packed into one byte, then the two label indices. Child nodes immediately follow the path in the order of its distinct resulting triples (first modified row then second, each swap in order), skipping known bases and closure-impossible branches. The verifier derives child count and order independently from its knowledge state; no supplied child-count metadata can silently omit a branch. Roots occur in generator output order. All label and row indices are checked literally. The proof uses the elementary rank-three line closure axiom and mathematical induction above; it is not an end-to-end Lean formalization.

## 7. Relationship to the earlier partial results

The prior [concentrated/concentrated theorem and general fixed-deficit reduction](concentrated-deficit-two-agent38.md), [analytic zero-row repair](zero-row-repair-agent38.md), and [seven-row reduction](split-seven-core-agent38.md) remain useful analytic arguments and provide independent structural understanding. The new local certificate is stronger: it needs no global hard-row counting and proves both local repair statements for unbounded k. In particular there is no remaining split/split deficit-two core. The first open line deficit for this approach is now d=3, with either one zero plus one single-slack row or three single-slack rows. General rank-three simple disjoint exchange diameter outside the long-line subclass, arbitrary repeated labels, higher ranks, and the original question remain open. No original verified count increment.
