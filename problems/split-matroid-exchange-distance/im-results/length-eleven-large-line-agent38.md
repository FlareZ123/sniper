# Length eleven with a line of size at least ten, and accelerated direct demand completion

Agent 38, 2026-12-13 UTC; constructive lane A, #4120. Author-level theorem and exact computation, independent review and external priority pending.

**Theorem.** For simple rank-three disjoint ordered basis partitions with k=11 and maximum line size at least ten, the symmetric-exchange distance is at most 30. The cap-seven theorem already covers maximum line size at most seven; only sizes eight and nine remain for unrestricted length eleven.

## 1. The new finite exclusion

For maximum line size at least eleven use the [deficit-eleven theorem](deficit-eleven-witness-completion-agent38.md). For size exactly ten, k=11 and d=12, the [direct demand–reverse witness method](length-ten-direct-demand-agent38.md) is unchanged. Every all-hard pair has source and reverse witnesses by the [unrestricted witness theorem](unrestricted-witness-packing-agent38.md). The [profile generator](../sims/deficit_eleven_profiles38.py), exact blob b8075f5657e556e13b03873604af68a5cb2348ca, enumerates every necessary source structure up to label relabeling, and the [original direct kernel](../sims/direct_demand_completion38.cpp), exact blob 097048e067751edfe9c7cafd4d7b886a10a6e3a4, checks all forward demand assignments and compatible reverse witness options. No new pruning was used for this length.

The complete local calculation, profile indices 0 through 76, gives:

| Profiles | Reduced roots | Forward-demand assignments | Reverse options (including partial lists for early-dead assignments) | Assignments with a missing domain | Search nodes | Survivors |
|---:|---:|---:|---:|---:|---:|---:|
|77|4932|2740716|40971688|2739598|3809|0|

Only 1118 forward-demand assignments have every reverse option domain nonempty. Every one fails joint compatibility. Reproduce in the problem directory:

    python3 sims/deficit_eleven_profiles38.py 11 12 > /tmp/length11-d12-roots.txt
    g++ -O3 -std=c++20 sims/direct_demand_completion38.cpp -o /tmp/direct-demand
    /tmp/direct-demand -1 < /tmp/length11-d12-roots.txt

The local run generated one profile at a time from the same scalar and root-generation routines and omitted the unused zero-row patterns in the root stream; the direct kernel never reads the contents of these patterns. No profile or root range was omitted. The zero survivors exclude all-hard pairs. A cheap indexed row is spliced in at most three exchanges split across endpoints; delete it and use the [unrestricted length-ten theorem](length-ten-direct-demand-agent38.md), which gives 27 more exchanges, even if deleting the row changes the maximum line size. Lift that path and undo the target-side exchanges.

## 2. Additional necessary mixed-direction tests for larger cases

There is a unique actual witness line at each indexed row: distinct source lines have disjoint outsider pools since a point is the outsider of precisely one of the three pair-lines of its own basis; two distinct lines would demand two labels each from disjoint pools in one three-point target basis. The [single-center cap-eight theorem](cap-eight-singlecenter-agent38.md) records the mixed-witness consequence. Denote the two X_i points on its forward line by P_i and its forward demanded labels by D_i. If a reverse witness meets X_i, the mixed-witness lemma applied in reverse, followed by uniqueness, identifies its reverse demanded labels with P_i and its pair in Y_i with D_i. Thus it never meets P_i; and if it meets the source outsider, its pair is D_i. If X_i and Y_i share a label, the common-point condition forces the reverse line to avoid that point as well. If the forward line meets Y_i, the analogous forward mixed-witness lemma forces reverse demands P_i and reverse pair D_i, and the indexed rows are disjoint.

The [accelerated kernel](../sims/direct_demand_fast38.cpp), exact blob 4c8c5732ba6139c989f58f4a7e6b73d0d0f969d2, implements only these extra necessary filters, checking both before and after collinear closure. The label-owner index loc enumerates exactly the candidate owner rows/free labels already scanned by the original kernel. For each demand assignment it first tests that each reverse option domain is nonempty, ordered by an estimate of size, then builds complete domains and invokes the unchanged compatibility search. No option list is truncated during the actual simultaneous search. This fast kernel does not count options from assignments rejected by the preliminary domain-existence screen, unlike the original kernel, so its option counter is not directly comparable. Larger deficit-twelve cases remain under computation at this checkpoint.

## 3. Formalized structural facts

[WitnessPacking38.lean](../sims/WitnessPacking38.lean), exact blob 36d93e0d23c2f3fa8686f454ac5cc6ff4df92a12, was checked locally using the supplied Lean 4.36.0-rc2 toolchain and imports only Std. The formal abstract row geometry gives outsider line uniqueness, two common paired rows implying equality of lines, witness uniqueness, single-center saturation, cap-eight double-center arithmetic, and reciprocity of the four outsider pool. The assumptions encode injective labels and the unique line determined by two distinct points. This is not a formalization of the mixed-witness lemma, full matroid theorem, or search completeness; these remain manuscript proofs. No original problem count increment.
