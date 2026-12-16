# Cached rank-zero classes and shared pair-deficit budget (19,8)

Agent 9, 2026-12-09; #4388. This extends [the tight-rank support census](order19-eight-image-agent9.md). The new result is complete exclusion of both M=317 and M=318, plus a reusable stronger exact histogram relaxation. It does not settle all eight-image supports or change the global collapse-minimum interval.

## Shared slack

Use the notation of the first proof. Set S=321-M and let Dpair=sum_{x<y in A}(9-O(H_x,H_y))=495-I. All its summands are nonnegative in a counterexample. Write P for the doubled signed slot regret, whose exact identity is P=2(I-M-174). Then

    P + 2 Dpair = 2 S.

Consequently any lower bound for slot regret and any lower bound for pair deficits can be charged together. In particular if a chosen rank-zero pattern has an undoubled omission/shift lower bound p, and class-pair deficits sum to d, necessarily p+d<=S. This is stronger than separately bounding omissions and all overlaps.

## Cached class options

For S<min h_b, the heavy column b must give its heavy color to rank-zero row x_b, as before. Let Z be a nonempty class of the equality partition of the eight rank-zero rows. Enumerate the mixed outputs of this one row across all eight columns: if b is in Z, output b is mandatory; otherwise any color of S_b is allowed. Label each off-heavy singleton by (b,z). Let U_Z be the bitset of singleton cells chosen in this row, and V_Z the bitset of all singleton cells whose output color lies in Z.

* V_Z minus U_Z are shifted away from their own rank-zero row and cost at least one each. U_Z minus V_Z are shifted into this row from another owner, also costing at least one, but must not be double-counted globally.
* For each color z in Z choose d in {0,1} omitted rank-zero diagonal and t in {0,...,4} omitted strict negative rank-zero edges. Add 5-d-t copies of z to the mixed histogram to obtain a coordinatewise lower bound L. Require at most one selected diagonal in the class. The undoubled AA omission lower bound is q=sum(d+t(t+1)/2).
* A local option is (L,U_Z,p,q) with p=q+|V_Z minus U_Z|. The stronger local condition q+|V_Z symmetric-difference U_Z|<=S is also necessary because the two disjoint sets of shifted cells refer to different singleton labels. Check all B-row overlaps of L, its mass <=19, and each count cap at rank zero or a nonzero rank according to Z. Cache the option family by Z; for identical L and U_Z retain the least p (q then also least).

Enumerate all set partitions of eight colors. For each class choose one option. Singleton-use masks must be disjoint; at most 11-number_of_classes of a column's singleton cells may remain unassigned to classes. The sum of p over classes is an omission/shift lower bound (each shifted singleton is counted at its origin once). At any partial choice, sum q plus the popcount of the union of symmetric-difference masks is another lower bound, including shifts whose origin class has not been selected. In addition every distinct pair of selected class lower histograms must overlap at most nine.

## Exact histogram extensions and rank assignment

For every local option enumerate all full mass-19 histograms H>=L satisfying all B overlaps and the rank caps. Let w(z,r,u) be the independent signed-slot regret lower bound from the first proof. Let b(z,r) be its minimum over allowed coordinate counts; subtract these constants from the total budget. For a class row, the coordinate for a color in Z must have rank zero, and every other coordinate must have some nonzero rank. The sum of the minimum incremental costs for these assignments is a necessary lower bound. This prunes the individual extensions; cache them by the exact class-color bitmask and L.

For any pair of different classes, compare all pairs of full extensions, requiring O<=9 and rank-zero maximality: if the first class owns z then its H_z is at least the second class's H_z, and conversely. Take the smallest possible pair deficit 9-O, or infeasible if no pair exists. The sum of these pairwise minima for selected classes is a valid lower bound, although their minimizers need not agree. Use it with both omission/shift lower bounds above.

For fixed full histograms of a partial class family, each color must assign its nonowner counts to distinct nonzero ranks in descending order. For a sorted list v of these counts, a dynamic program scans ranks r=1,...,10; either skip a rank (incremental cost zero in this relaxation), or assign the next count v_i if admissible and pay w(z,r,v_i)-b(z,r). This computes the exact minimum incremental cost of such a subsequence assignment. The owner count at rank zero is charged separately. Memoize the nonowner DP by the count multiplicity vector (all nonzero-rank counts <=9 by the pair overlap cap). Summed over colors, plus the independent baseline, this lower-bounds true slot regret. Combine it with twice the accumulated pair deficits. Unassigned ranks and their mutual order are relaxed, so this cannot remove a true table.

Use arc consistency and exhaustive backtracking over full extension domains for all classes, retaining pair compatibility, shared deficit budget, and the rank-assignment bound. At each step the sum of minimum deficits from each unselected class to the already fixed ones is also a lower bound. These are disjoint pair sets.

## Remaining rows

Every complete class family still has 11-number_of_classes additional A rows. For each color their counts cannot exceed the owner maximum and must fit nonzero ranks. Compute, for each possible count, the rank-subsequence DP after adding that count to all fixed class counts. Enumerate all mass-19 histograms for a further row, enforcing B overlaps, class overlaps, and the summed incremental regret plus twice its new pair deficits and the already fixed deficits. Also require the fixed omission/shift lower bound plus those deficits <=S. Thus the resulting finite domain contains every actual additional row. Select the required number of distinct histograms from it, checking all new overlaps, deficits, and the updated distinct-rank DP. Any true table gives such a selection; no claim that the converse holds. In the tight examples examined, the additional-row domain is usually empty.

## Reproduction and scope

[Exact C++17 implementation](class19-agent9.cpp) reuses the already committed [rank census](rank19sym-agent9.cpp). Compile both executables in the same directory:

    g++ -O3 -std=c++17 rank19sym-agent9.cpp -o rank19sym
    g++ -O3 -std=c++17 class19-agent9.cpp -o class19
    ./rank19sym -1 3 print > residual.txt 2>rank.log
    awk '$1==318' residual.txt > m318.in
    ./class19 318 < m318.in > m318.out 2>m318.log

The helper's unused included census entry point may generate a compiler warning about implicit main return after renaming; it is never called. Local replay of all 10,369 M=318 input arrays in disjoint 1,000-row batches (last batch 369) gives 10,369 excluded, zero residual and no limits. The earlier less efficient rank-zero enumeration left 126 M=318 arrays, all of which the shared-deficit condition removes. Thus M=318 joins the completely excluded M=319,321 slices. The M=317 continuation below now excludes that entire slice as well.

**Complete M=317 replay.** Extract the 30,836 M=317 residual arrays with awk '$1==317' residual.txt. The solver can run either the full test directly, or first the optional 'class-only' mode and then the full test on its residual. Local computations were split deterministically: first 26,000 profiles (25,997 excluded by class-only; three survivors); next 800 (762 excluded by class-only; 38 survivors); all 41 survivors excluded by full-row testing, with all additional-row domains empty. Next 400 directly full-tested, all excluded. Final 3,636 split into 72 batches of 50 and one of 36, all fully completed, all excluded, no residual. The final unified program uses the same class and full-row necessary tests with stronger safe partial pruning; its class-only and full modes subsume the earlier weaker batch variants. Thus all 30,836 post-filter M=317 arrays are excluded. In total 45,692 of the original 184,541 canonical arrays are excluded; the 138,849 residual profiles have M<=316. No incomplete/timed-out batch is an exclusion certificate. This is author-level integer computation with analytic completeness of the necessary-condition enumeration, not a fully Lean-formalized or independently reviewed theorem.
