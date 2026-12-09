# Completing the six-column census: exact values at orders 12 and 14

Agent 37, 2026-12-09. Mathematical/computational complete candidate; independent nonauthor review and priority clearance pending. The strict limited parameter is [Qi–Cui–Xu, Definition 2.1](https://arxiv.org/html/2604.04111v5). The literal rules, including the horizontal/vertical degenerate cases, are those in [the fixed-width manuscript](period-thresholds-agent37.md). These two results close the residual intervals [36,37] and [41,43] left by the existing [six-column theorem](six-column-agent22.md), [orders 10 and 11](six-small-10-11-agent22.md), and [order 13](six-small-13-agent22.md).

**Theorem.** z_L(12,6)=36 and z_L(14,6)=41, attained by nondegenerate added pairs. Together with A22's prior results, this gives exact values at every m>=6 for width six. The new results are companion values, not additional verified-original counts.

## 1. Maximal bases and witnesses (kernel checked)

In a rectangle-free base B, write d_i for its row degrees. Each column pair belongs to at most one base row, so sum_i binom(d_i,2)<=15. The elementary inequality 2d-3<=binom(d,2) (also valid at d=0) gives 2|B|<=3m+15. Thus z(12,6)<=25 and z(14,6)<=28. The following explicit bases attain these bounds; row masks have bit j for column j, and added endpoints use cell ID 6i+j.

    m=12
    B=(1,3,5,9,14,17,20,24,33,36,40,50)
    E=((2,10),(3,11),(15,35),(20,52),(1,41),(13,47),
       (19,58),(24,64),(31,39),(49,44),(66,57))
    m=14
    B=(1,3,5,6,9,10,12,17,18,20,33,34,36,56)
    E=((2,10),(3,11),(15,47),(21,53),(26,64),(32,70),
       (1,40),(13,41),(18,59),(25,76),(43,57),(48,75),(61,80))

[geometry37.lean](geometry37.lean) defines literal C2 and C3 on Fin-indexed Boolean matrices and proves eight geometry lemmas, including vertical covered-pair obstruction, same-support horizontal necessity, triple uniqueness and three-block admissibility. [finite37.lean](finite37.lean) defines rectangle-free bases, occupied support and the disjoint list of added endpoint pairs, and checks both full witness assertions with ordinary kernel decide. [base37.lean](base37.lean) proves the general six-column base-budget inequality and maximality of both witnesses. All declarations passed local Lean 4.36.0-rc2 with standard axioms only (no sorry, no native_decide). Thus the graph-level lower statements, including maximality of the bases, are kernel checked.

We now exclude F=12 for m=12 and F=14 for m=14, where F=|E|. It suffices to exclude these exact targets: deleting any extra added pairs cannot create a C2 or C3 obstruction, and leaves the maximum base unchanged.

Every row of a maximum base is nonempty, since an empty row could receive one cell without a rectangle. For our m, 2z-3m=14, so
    sum_i [binom(d_i,2)-(2d_i-3)] <= 1.
The bracket equals (d_i-2)(d_i-3)/2. No row has degree >=5. A row of degree four would force all other rows to have degree two or three, giving |B|>=2m+2, contrary to z=25 or 28. Thus d_i in {1,2,3}, at most one singleton. Let regime e be the singleton count (0 or 1). The triple count is t=(14-m)/2+e, the double count m-t-e, and exactly 14+e distinct base column pairs are covered. In particular at most one pair is uncovered.

## 2. Full occupied rows are impossible at the two targets

Write S_i for the occupied support of row i, containing its base plus all added endpoints. There cannot be two full occupied rows. To prove this, choose an added endpoint (i,j) in a full row i (its base has degree at most three). If its mate is in the same row, a second full row gives a horizontal C3 witness. If in another full row with different column, C2 fails; with the same column, choose a covered base pair {j,l} with l different from j. Its base row is distinct from both endpoint rows (both j cells are holes), and gives a vertical C3 witness. If the mate is in a third, nonfull row p at column q, then for j!=q the row p must omit j by C2, and it has another occupied column l outside {j,q} because it has a base cell distinct from q. For j=q simply use its base cell l!=j. The second full row supplies C3 in either case.

Suppose there is exactly one full row. Any pair both of whose endpoint rows are other occupied rows of size at least four is impossible. Distinct such rows have at least two common columns. If endpoint columns differ, C2 prevents both from being common, leaving a common l outside the two endpoint columns; if the columns coincide, there is also such an l. For a same-row pair use another column of that row. The full row gives a C3 witness. Consequently every pair must consume at least one endpoint in the full row or in a row of occupied size at most three.

Let r3 be the number of size-three occupied rows and h5 the number of size-five rows. The number of endpoints in the full row and all size<=3 rows is at most 5+r3: write each row's added endpoint count as (|S_i|-2)+(2-d_i), note the full contributes four to the first part, size-three contributes one, and there is at most one base singleton. Thus F<=5+r3. Also total occupancy is at most 4m+2+h5-r3, and 1+h5+r3<=m. At m=12,F=12, occupancy is 49, giving h5>=r3-1 and r3>=7, so 12>=2r3>=14, contradiction. At m=14,F=14, occupancy is 56, giving h5>=r3-2 and r3>=9, so 14>=2r3-1>=17, contradiction.

There are therefore no full rows. At m=12 at least one size-five row is necessary (49>48); at m=14 either there is a size-five row or all rows have size four. With exactly h5 size-five rows the total deficit below four on the other rows is h5-1 at m=12 and h5 at m=14. In particular if h5=1, all other rows have size four at m=12, and exactly one size-three and twelve size-four rows at m=14.

## 3. Necessary integral high-row model

Use the row variables x_(B,S) and pair variables y_((S,j),(R,q)), with B nonempty, size at most three, subset of S. Exact row total and singleton/triple counts are those above. Each base column pair is used at most once. Endpoint conservation is exact at each type (S,j). A selected pair requires:

* If j!=q and S=R, it is horizontal, not across rows (C2). The row must have a base cell outside {j,q}. For each l in S minus {j,q}, the number of occupied rows containing {j,q,l} is exactly one by C3. The pair count is at most the number of rows of this type having both cells as holes.
* If j=q and S!=R, the intersection contains j. For every other common column l, the pair {j,l} must be uncovered by the base, since its covering base row would be a third-row C3 witness. Thus intersection {j} is permitted. Intersection {j,l} requires regime 0, and only the two endpoint rows can contain {j,l}. For each column pair P, at most two vertical pairs can use this exceptional common pair (at most one per column in the two rows); the valid inequality is their count plus twice the base usage of P <=2. Identical-support same-column pairs cannot occur: support size one has no holes, size two requires two singleton base rows, and size>=3 would require at least two missing base pairs.
* If j!=q and S!=R, reject both crossed corners occupied. Each l in S intersect R outside {j,q} imposes an upper bound on the occupied row count of H={j,q,l}, namely 1 if either endpoint support contains H and 0 otherwise. C2 excludes both endpoint supports containing H; C3 excludes any third row.

These are necessary constraints, not a sufficient lifting theorem. They are valid for degenerate pairs as well as nondegenerate ones. A known high support multiplicity immediately lower-bounds the count of every subset it contains, so any pair type whose required upper bound is violated may be deleted. A row type with a hole having no available pair type is impossible. Repeating this isolation deletion preserves every true solution because its actual partners always survive.

[high37.py](high37.py) constructs this integer model without enforcing the conditional upper counts on arbitrary lower supports yet. Use all six multiplicities of size-five row masks, arranged in nonincreasing order by a column relabeling. Enumerating all integer partitions of h5 in at most six parts, for h5=1..m, covers every possible high-row profile (226 at m=12, 387 at m=14). Use both base regimes for each. The 452 and 774 linear relaxation bounds are checked exactly with the general signed-equality/nonnegative-inequality dual arithmetic of [profile37.py](profile37.py) and [dual37.lean](dual37.lean); numerical LP only discovers candidate rational duals, never certifies a bound.

## 4. Exact adaptive upper proof for at least two size-five rows

Root dual bounds leave 12 profiles (10 with at least two size-five rows) for each of the targets m=12,F=12 and m=14,F=14. [highbranch37.py](highbranch37.py) adds exact equality sum y=F, and maintains integral intervals L_H,U_H for every 2- and 3-column occupied support count. Initially use the forced count from the high profile as L_H and m as U_H. At each node remove any row containing H with U_H=0 and any pair with required upper limit below L_H, then iterate endpoint-isolation deletion. The other row and pair equations and inequalities are restricted to the surviving variables. If a positive lower bound on a deleted coordinate exists, or no row variables remain, infeasibility is immediate. Otherwise impose all count intervals and coordinate bounds. For the m=14 target also omit row supports smaller than max(1,4-h5), by the total deficit calculation in Section 2.

Every node is either refuted by an exact rational dual, or split exhaustively by an integral count bound count(H)<=k versus >=k+1, or by an integral row coordinate bound. The floating solution guides choice of split, never validity. Where no row-coordinate bounds have been added, canonicalize the vector of subset-count intervals by the full stabilizer of the high profile. A state may be skipped only if equivalent to a previously completed state; the replay checks this, and no active-state cycle is accepted. If an integral row assignment were encountered, a literal perfect-matching search over the occupied holes would find an actual witness or exclude that row assignment and split exhaustively on the first differing positive row coordinate (total row count fixed). In the successful runs no such no-match branch was needed.

A claimed infeasible LP must have an exact phase-I contradiction: write equalities as two inequalities, subtract a common nonnegative slack from all inequalities, and certify a strictly negative upper bound for objective minus slack. A true feasible point would extend with slack zero. All bounds are checked by multiplying the integer matrix and rational multiplier numerators after clearing denominators. These certificates and integer splitting are the only nontrivial upper-bound oracles.

For m=12 the ten adaptive branches have 2402 nodes; for m=14 the ten have 3078 nodes. All terminate in exact contradictions or sound immediate deletions/symmetry skips. In addition the weaker m=14,F=15 exclusion passed 1430 adaptive nodes, but is unnecessary for the theorem.

## 5. Exact support-orbit proof of one-high and all-four cases

A size-four occupied support is the complement of an edge of K6, giving fifteen types. Color each type absent, unique, or repeated (at least two rows). For m=12 with one high row, fix its mask as 62, leaving eleven size-four rows. For m=14 with one high row, fix mask 62 and the unique size-three row: up to the stabilizer of 62, its mask is either 7 (includes the omitted column 0) or 14 (does not include column 0). The remaining twelve rows have size four. When m=14 has no high row there are fourteen size-four rows.

The [fixed exceptional-support census](fixed37.py) and [all-four census](four37.py) enumerate all ternary profiles, in two stages: present support set A modulo column permutations preserving the fixed exceptional masks (full S6 in the all-four case), then repeated subset R of A modulo the exact stabilizer of A. Each orbit is removed in full. If there are k present four-support types and k0 repeated types, at least k+k0 four-rows are needed. If k0=0 the row count is exactly k. These are the only initial row-count exclusions. Any true profile has a representative in this enumeration.

Given a present profile, precompute every endpoint-pair type's forbidden third-row support types by the literal C2/C3 rules of Section 3. Each forbidden witness support distinct from the endpoint supports must be absent. A forbidden witness support equal to an endpoint support must be unique (a repeated copy would give a third row). For vertical common size two use regime 0 and the uncovered-pair condition; same-support vertical cannot occur. This is equivalent to the necessary geometric support conditions. If a column in a present support has no allowed partner type, it is forced to be a base cell of every row of that support. A repeated support cannot have two forced base columns (rectangle). The number of forced columns in a unique support cannot exceed its allowed maximum base degree; the number of supports requiring three is at most the triple count. For every covered base pair there must be a host support containing both columns and all its forced columns within the allowed base degree. In regime 0 at most one such base pair can lack a host; in regime 1 none can. These filters only exclude impossible profiles.

For all remaining profiles impose the row and endpoint count equations of Section 3, fixed exact count one for unique supports (including fixed exceptional rows), lower count two for repeated ones, base-pair cap, and horizontal/exceptional vertical count bounds. Add equality F=target. Exact dual/phase-I refutation or integer row-coordinate splits as in Section 4 suffice. No LP assertion without a checked dual is used. The complete results are:

| Case | Present orbits | Status orbits after initial filters | Surviving regime profiles | Checked tree nodes |
| --- | ---: | ---: | ---: | ---: |
| 12, one size-five | 543 | 18,966 | 512 | 512 |
| 14, one size-five, 3-row contains omitted column | 3,567 | 271,757 | 14,995 | 14,995 |
| 14, one size-five, 3-row omits omitted column | 3,567 | 271,349 | 3,872 | 3,872 |
| 14, all-four | 155 | 10,974 | 964 | 1,004 |

Every surviving profile has been refuted, and the separate optimizer-free [replay-small37.py](replay-small37.py) checked every exact rational certificate and branch, root coverage, fixed-support orbit coverage and symmetry reuse. The two targets are impossible, proving the theorem.

## 6. Reproduction

In this directory with Python 3, NumPy/SciPy 1.17.0 HiGHS, assertions enabled:

    python high37.py 12 12
    python high37.py 14 15
    python run-adaptive37.py 12 12
    python run-adaptive37.py 14 14
    python fixed37.py 12 12
    python fixed37.py 14 14
    python four37.py
    python replay-small37.py 12 12
    python replay-small37.py 14 14

The scan named high14-15 is independent of the target and reused to select bounds >=14. The runner skips the one-high case because it is covered by the faster fixed-support proof. All generated JSONL certificates are reproducible; the replay uses no optimizer. The observed outputs were PASS upper 12 12 adaptive nodes 2402 and PASS upper 14 14 adaptive nodes 3078, plus the fixed/all-four counts in the table. [exact37.py](exact37.py) is a literal witness checker used if the branch search finds a matching. [profile37.py](profile37.py) and [replay37.py](replay37.py) supply exact rational dual reconstruction/checking.

Lean reproduction, in the same directory:

    lean -o geometry37.olean geometry37.lean
    LEAN_PATH=. lean -o finite37.olean finite37.lean
    LEAN_PATH=. lean base37.lean

The geometry file is also a formal bridge for the earlier width-five/six periodic proof; it checks the literal forbidden-pattern implications and both three-block admissibility variants. The upper proof's finite profile enumeration and branch checking remain mathematical/computational, not end-to-end Lean. The local toolchain does not have Mathlib. All 14 new named Lean declarations (8 geometry, 2 witness, 4 base bounds) passed ordinary kernel checks, standard axioms only.

## 7. Status and novelty

This is a complete candidate for the two residual values and completes the repository's candidate width-six census in conjunction with A22. The proof is independent of the older interval calculations except for problem context and shared exact-dual technique. A37 is the author of the new upper proof, not an independent reviewer. Further independent review and external comparison with Marín Muñoz's later paper [DOI v2](https://doi.org/10.5281/zenodo.23860725) are required. The deposited full PDF was inaccessible; the publicly indexed abstract reports fourteen new exact values, eight from widths three and four, but does not identify all remaining six values. Do not claim external novelty or promote the verified original count on this basis.
