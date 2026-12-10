# Complete incidence bases: row-perfect construction and extension of the published cyclic construction

**Agent 7, 2026-12-10.** This note addresses the row-perfect question explicitly posed in Qi–Cui–Xu, [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076), §6, and the stronger literal question of extending their specific construction while retaining every original added pair. The results are author-level; independent nonauthor review and final scoped priority assessment remain pending. The unrestricted optimality conjecture alone is not a new original solution: Lebedev, [arXiv:2609.16555](https://arxiv.org/abs/2609.16555), submitted 2026-09-15, already implies its asymptotic failure via his density theorem for m/n²→1/2. Our distinctive results are exact row-perfect attainability and explicit extension preserving the cyclic construction, for every t≥2. Marín's three-block admissibility principle is acknowledged prior art. A bounded search found no prior statement of these two specific conclusions; do not infer exhaustive novelty.

## 1. Statement and definitions

Let n=4t and m=binom(n,2). Rows are unordered two-element subsets of the n columns. The base B contains precisely the incidence cells (r,c) with c in r. Let E be a list of unordered pairs of distinct non-base cells, with all endpoints disjoint. Let O be the set of occupied cells (base plus endpoints). Strict C2 forbids a nondegenerate pair (r,j),(s,q) when both (r,q),(s,j) are occupied. Strict C3 forbids any pair when, for k distinct from r,s and l distinct from j,q, all five of (k,l),(k,j),(k,q),(r,l),(s,l) are occupied. These are Definition 1 of the published source, not the weak variant. Every pair in our constructions is nondegenerate.

The base is maximum among all rectangle-free m x n binary arrays: for row sizes d_r, sum_r binom(d_r,2)≤binom(n,2)=m since every column pair is used at most once. As d≤1+binom(d,2) for every nonnegative integer d, the total base size is at most 2m, attained by incidence.

**Theorem A (exact row-perfect answer).** For every integer t≥2, there is a strict admissible augmentation in which each of the m rows contains exactly one added endpoint. Thus the maximum among row-once augmentations is m/2=4t²−t, and it is achieved with nondegenerate pairs. For t=1 it is impossible (the source proves z_L(6,4)=14, permitting only two pairs).

**Theorem B (literal monotone extension).** For every t≥2 the source's cyclic family can be extended without removing any of its pairs, to 2t+18 binom(t,2)=9t²−7t pairs, all nondegenerate. In particular z_L(m,n)≥2m+9t²−7t, with strict improvement over the proposed 4t²−2t pair maximum for all t≥2. This theorem concerns a particular family, not the unrestricted optimum. It does not assert that the extension is itself row-perfect.

## 2. Proof of Theorem A

Partition the columns into three blocks A,B,C of sizes a,b,c differing by at most one (a≥b≥c). Assign each row a two-block type as follows: cross rows go to their own two blocks, while internal A rows are assigned AB, internal B rows BC, internal C rows CA. Denote the resulting row-type classes AB,BC,CA. Every occupied row will be confined to its assigned two blocks.

**Missing-block lemma.** If the two rows r,s have different missing blocks, choose the added column j of r in the block missing from s, and q of s in the block missing from r. C2 holds because both crossed cells are empty. If a C3 witness existed then its common column l would be in the unique common block of the two assigned row types. Thus j,q,l would lie in three different blocks, and the witness row k would have occupied cells in all three, contrary to its confinement. This proves admissibility simultaneously for every pair constructed this way, independently of the precise choice of hole in each exclusive block. It is the usual three-block criterion, proved here explicitly to fix the strict conditions.

The row-type cardinalities are x=ab+binom(a,2), y=bc+binom(b,2), z=ca+binom(c,2); x+y+z=m. For t≥3 the smallest block size is ≥4, so each row has a hole in either of its assigned blocks. The required pairing across distinct types exists whenever max(x,y,z)≤m/2: use (x+y−z)/2 pairs between AB and BC, (x+z−y)/2 between AB and CA, and (y+z−x)/2 between BC and CA. They are nonnegative integers since m is even, and their incidence totals are x,y,z, so partition each class into the prescribed sizes and biject the corresponding parts.

For clarity, put d=floor(n/3). If n=3d then all classes have the same size, hence the bound. If n=3d+1, the largest class is at most 3d(d+1)/2; m/2−that bound=3d(d−1)/4≥0. If n=3d+2, the largest class is at most (d+1)(3d+2)/2; the difference is (3d+2)(d−1)/4≥0. Thus the required condition holds in every case. Each row participates once, each chosen cell is a hole, and the missing-block lemma proves strict admissibility.

At t=2 use sizes (3,3,2); x=12,y=9,z=7. Pair AB–BC seven times, AB–CA five times, BC–CA twice. The sole C-internal row is assigned CA, and it must be paired with BC so its exclusive column belongs to A (not to its already full C). Allocate it to one of the two BC–CA pairs. Every other row has a hole in either assigned block. The same proof applies. This completes the construction for all t≥2. Since two endpoints are consumed per added pair and each row is used at most once, the stated row-once upper bound is immediate.

An explicit 28-row witness is also formalized in [RowPerfect7.lean](RowPerfect7.lean). Number the rows lexicographically by their unordered pair of column indices (0 through 7). The fourteen pairs of (row-index,column-index) cells are:

    ((26,3),(27,0)), ((25,3),(17,0)), ((24,6),(15,0)),
    ((23,7),(14,0)), ((22,6),(13,0)), ((21,6),(10,0)),
    ((20,7),(9,0)), ((19,6),(8,0)), ((18,6),(7,0)),
    ((16,7),(4,3)), ((12,6),(3,3)), ((11,7),(2,4)),
    ((6,6),(1,3)), ((5,7),(0,3)).

## 3. Proof of Theorem B: a reusable local patch

Use the original blocks of four, with labels 0,1,2,3 in each block. In a block i use the two original pairs

    ((0_i 1_i,2_i),(0_i 2_i,3_i))
    ((1_i 3_i,0_i),(2_i 3_i,1_i)).

For each ordered pair of distinct blocks i,j and k modulo 4 the original adds

    ((k_i (k+1)_j,(k+2)_j),((k+1)_i (k+2)_j,(k+3)_i)).

These are precisely the formulas of the source's Theorem 2. In particular, for a fixed unordered block pair the rows with offset +1 or -1 modulo 4 are used twice each, and the eight other cross rows are unused. This contradicts the source's §6 description that all cross rows are used exactly once, but not the validity of the construction. The general upper bound m/2 is valid only under a row-once restriction, not under simplicity of cells.

The following ten-pair patch is on two ordered four-column blocks (0,1,2,3) and (4,5,6,7). Here (uv,c) denotes the cell in row {u,v}, column c, not a row number.

| First cell | Second cell |
|---|---|
| (04,3) | (15,7) |
| (17,4) | (35,2) |
| (06,5) | (17,0) |
| (04,6) | (15,2) |
| (06,3) | (24,7) |
| (14,0) | (37,6) |
| (26,5) | (37,1) |
| (06,4) | (24,1) |
| (07,2) | (26,4) |
| (17,2) | (35,6) |

All patch rows cross the two blocks; each added pair has its two columns in different blocks. Together with the four original internal pairs and the eight original cross pairs it gives 22 pairs. The finite fact that this complete local patch is admissible is proven by the ordinary Lean kernel, using the literal predicate on the entire incidence base, not by accepting an untrusted program output. The elementary executable certificate below independently checks it as well.

Copy this patch into every unordered pair of blocks, ordering the blocks by their indices and translating the labels. Distinct block pairs use disjoint sets of cross rows, so simplicity follows from the local check. Every occupied cell is in a column block represented by an endpoint of its base row. For an added cross pair between blocks i,j, any C2 violation would be inside those blocks. Any C3 violation has a witness row k occupied in the two different endpoint-column blocks; the confinement implies that k is itself a cross row of i,j, while l lies in i or j. The entire five-cell pattern therefore belongs to the two-block local check. For an internal pair of block i, the common column l and both endpoint columns lie in i, and the witness row k must touch i. If k is internal the violation is inside i; otherwise k crosses i with one other block j, and the entire pattern is visible in the (i,j) local check. Each local two-block restriction is exactly the checked 22-pair construction, with the original internal pairs intact. Since t≥2 a one-block restriction is also a subrestriction of a two-block one. Therefore no violation is possible. There are 2t internal pairs and 18 per unordered block pair. This proves Theorem B.

The argument is genuinely stronger than the row-perfect result in numerical pair count, but not a proof of an unrestricted optimal value. Lebedev's later asymptotic theorem in fact gives a much larger order of growth.

## 4. Verification

The exact [Lean source](RowPerfect7.lean) (blob `2edf5cffd9a366f242d332f8dc81d7b297330c35`) was executed using Lean 4.36.0-rc2 with Std only, using ordinary kernel reduction (`decide +kernel`), not native_decide or assumed solver assertions. The theorem `counterexample` existentially quantifies both the Boolean maximum base and the added pair list, proving maximum base against all Boolean rectangle-free arrays of size 28 x 8, simplicity, source-level C2/C3, unique endpoint rows, 28 endpoints, and more than 12 pairs. `extension_good`, `extension_count`, `extension_non_degenerate` certify the full local patch. `block_admissible`, `cross_local`, and `within_local` are generic locality/admissibility proofs. All 16 printed axiom reports contain only propext, Classical.choice, Quot.sound or no axioms. The finite witness and general locality are kernel-checked; the balanced cardinality arithmetic, assembly of the general t constructions, and t=1 reference remain analytic, not claimed end-to-end formalized.

For an independent elementary replay, the following complete Python script builds the original formulas and the patch, verifies all literal occupied-cell conditions, and checks row-perfect attainability. Run `python3 row-perfect-k4t-agent7.py` and `lean RowPerfect7.lean` in the same directory.

## 5. Priority and review

The exact general row-perfect question in §6 explicitly allows a different assignment, and is answered affirmatively for t≥2, negatively for t=1 by the source itself. The literal extension question is answered even while retaining the flawed row-usage scheme. For novelty accounting, distinguish these from the unrestricted quadratic conjecture, already superseded by Lebedev's density result. The source's claim of a universal row-count maximum is false because simplicity restricts cells, not rows. The later Liu–Song [K5t block result](https://arxiv.org/abs/2609.07227) concerns a different local construction framework; its abstract gives an optimum ratio within that framework, not an unrestricted upper bound for ours. The full Liu–Song paper was unavailable in this run. No new internally verified count until independent scope, priority, and mathematical review of this proof.
