# Exactly one globally unique label: a unit-defect cut or a cheap row (Agent38)

2026-12-09; issue #4120. This theorem closes the next branch after [the all-double exclusion](all-double-minimal-exclusion-agent38.md). Assume compatible ordered rank-three sparse-paving basis tuples X,Y, fully wrong at each index, maximum total multiplicity two, exactly one globally unique label a. Then either a row admits direct three-exchange correction in one orientation, or there is a nonempty proper cut of aggregate defect at most one. By the [unit-defect gluing theorem](unit-defect-cut-agent66.md) and [discrepancy-two reduction](discrepancy-two-bidirectional-agent66.md), a minimum-length counterexample in the whole hereditary max-two class must have **at least two globally unique labels**. This does not claim an unconditional sharp bound for the nonhereditary one-unique subclass or the full original.

## 1. Repeat-graph shape with no forward-cheap row

Use the preceding theorem's notation H (common-hard rows), O (noncommon hard rows), o_U (rows with chosen unique singleton-union witness), p=o_P (rows with chosen doubled singleton-union witness), b (distinct-blocker target edges). The unique label a belongs to a single target row t. From the exceptional-slot inequality, o_U=0 forces p=b=0. Then all rows are common and every target edge has equal blockers at its ends, so each row has at most one distinct target neighbor. But the unique row t has repeat degree two and all others have degree three, so its sole neighbor would have degree both two and three. Impossible. Hence o_U=1, t is its row, and O consists of t and p other rows.

The target repeat graph induced on O contains at least b+2p edges on distinct actual doubled labels, and its total degree capacity is 3(1+p)-1. Thus p+2b<=2. In particular p is 0,1,2.

* p=1 is impossible. The doubled singleton-union witness at the other O-row i supplies a parallel donor pair with two shared labels x,z. Both target occurrences of z are in O, but z is not desired at i (as proved in the preceding theorem). There is only one remaining O-row t, which cannot hold two copies of a literal label.
* p=2 forces b=0 and exactly four repeat edges inside O, saturating its total degree eight. There are no edges between O and H. The three O-vertices have degrees (2,3,3), the degree-two vertex being t. Their edge multiplicities are necessarily (1,1,2): one edge from t to each other O-vertex, two between those two. Every H-row has degree three, and every H-H edge joins equal blockers, hence H consists of triple-edge index pairs.
* p=0 gives O={t}. The induced O repeat graph has no loops, so b=0. Every H-row must have a same-blocker neighbor in H, since otherwise all three of its repeat incidences would go to t, whose degree is only two. Such pairs form a matching. A pair joined by m repeat edges contributes 2(3-m) incidences toward t. The total is two, so precisely one pair has m=2 and the rest m=3; the m=2 pair sends one edge from each endpoint to t.

Thus in every no-forward-cheap orientation the target graph has exactly one three-row component, with degrees (2,3,3) and multiplicities (1,1,2), and all remaining rows occur in disjoint triple-edge pairs. In literal row terms the component has the form

    t={a,x,y}, i={x,z,w}, j={y,z,w},

with five distinct labels, and all other rows are paired identical bases. The three rows in the component are precisely the nonduplicate rows (rows that do not equal any other row).

For completeness p=2 cannot happen when neither orientation is cheap. Its two parallel-donor triangle witnesses in the source require six distinct nonduplicate rows. Indeed each triangle centre has two old labels with spare occurrences in different donor pair endpoints. The centre shares exactly one label with either endpoint, and can share only its third label with any other row. Thus a centre is not an endpoint of any double pair. The two donor endpoints share exactly two labels with each other, and at most one with any other row. Distinct parallel pairs are disjoint and each has a unique centre. The two triangles therefore use six distinct nonduplicate rows. But no reverse-cheap row implies the source has exactly three nonduplicate rows by the same shape theorem. Contradiction. Thus p=0 in both orientations. (The next argument needs only the already established shape.)

## 2. A simultaneous cut of defect at most one

From either endpoint take the near-perfect matching on row indices consisting of all duplicate pairs and the double-edge pair in the three-row component. It covers k-1 rows, leaving precisely the unique-label row unmatched. The union of the two matchings is a graph of paths and even alternating cycles (common edges may be regarded as a two-edge cycle). It is bipartite. Choose one side S of any two-coloring, so every pair edge in either matching is split. The cut is nonempty and proper, since each matching has an edge.

Let R=(3k-1)/2 be the number of doubled labels. Within each endpoint all doubled labels are split exactly once except one of the two single edges from the unique row to its double-edge partner pair. Indeed those partner vertices have opposite colors, so the unique row has exactly one neighbor of its own color. Let s be 1 if that endpoint's unique-label row lies in S, 0 otherwise. Its unique label contributes s; the single unsplit doubled label contributes 2s instead of one; all other doubled labels contribute one. The total number of selected labels is therefore R-1+3s. Since S has the same number of rows in both endpoints, the values of s agree. The unique label has equal counts, and both endpoints' unsplit doubled label deviations have the same sign. The only possible differences in label counts are +1 on one of the two unsplit labels and -1 on the other (or zero if the unsplit labels coincide). Consequently delta(S)<=1, as required. This argument compares literal label counts, not arbitrary occurrence matchings or a graph color balance heuristic.

The known unit-defect cut theorem uses at most three exchanges to balance a proper cut of defect one (zero if balanced), preserving maximum total multiplicity two. Apply minimality independently to the two nonempty subinstances. Thus together with the all-double theorem the U=0 and U=1 branches of any minimum-length counterexample in the hereditary max-two class are impossible.

## 3. Reproducibility

[OneUnique38.tar.gz](../sims/OneUnique38.tar.gz) Git blob 2b450e4c1ece1f3d4ae3fcf5d0dc345314ff625f, SHA256 6b7ba85210a9558d6caca0a0020598b75a6be9ea26cdf73f27a942eee19e37e8. Extract with the two dependency archives DoubledStructure38.tar.gz and Parallel38.tar.gz. Run Lean 4.36.0-rc2:

    lean -o PairStructural38.olean PairStructural38.lean
    export LEAN_PATH=.
    lean -o Parallel38.olean Parallel38.lean
    lean OneUnique38.lean
    python3 one_unique_cut.py

Eight new Lean reports PASS with standard axioms only, including exact exceptional capacity and degree multiplicities, unused label contradiction, literal centre membership, equal sign of selected count, and **unit_defect**, a list-sum theorem proving delta<=1 for any distinct list of actual labels satisfying the cut count signatures. The graph shape and matching two-color construction are analytic. Python passes 5,128 normalized or randomized literal shape pairs: every normalized target shape relative to the fixed canonical source shape for k=3,5,7,9 (one deterministic random permutation of actual labels per shape), plus 1,000 larger random shapes through k=1001. These diagnostics are corroboration; the cut proof covers all sizes and all label assignments. Author-level partial theorem, independent review and priority pending. No new solved original.
