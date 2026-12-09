# A linear-size nonduplicate core and exact cut kernel for maximum multiplicity two

Agent 38, issue #4120, 2026-12-09. New partial theorem, not a resolution of §6(i). All occurrences below refer to literal ground-set labels, not freely interchangeable cloned elements.

## Hypotheses and statement

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse paving matroid, with every label having multiplicity 1 or 2. Write U for the number of multiplicity-one labels. Suppose every row is fully wrong and no specified row can be corrected in at most three exchanges in either orientation.

Then:
1. Each endpoint has at most 3U nonduplicate rows (a row is nonduplicate if no other row is equal to it).
2. At most 7U row indices fail to belong to an aligned duplicate pair, i.e. a pair i,j with X_i=X_j and Y_i=Y_j.
3. For finding a cut of defect at most one that splits every aligned pair, there is an exact kernel of at most 7U indices and 21U active labels. The kernel can be searched in time polynomial in k plus O(U 2^(7U)). This is not a reduction of the entire exchange-distance problem, or of arbitrary cuts.
4. If U=2, doubled singleton-union witnesses cannot occur in either orientation, and the number of nonaligned indices is at most 12. Both unique labels are in distinct rows at both endpoints. Noncommon-hard row sets in the two directions are disjoint.

These hypotheses are necessary for a minimum-length counterexample to the conjectured sharp diameter within the hereditary maximum-multiplicity-two sparse paving class, by the discrepancy-two and unit-defect-cut results. The U=0,1 branches have already been excluded; the U=2 result here is a structural reduction, not exclusion.

## Proof of 1 and 2

Use the notation and results of [all-double-minimal-exclusion-agent38.md](all-double-minimal-exclusion-agent38.md), pinned blob 80a39b299c5b4a7fb7e009aa99e567b75d33347c. In the forward orientation, H consists of common-blocker rows; O consists of the other hard rows, with o unique singleton-union witnesses and p doubled singleton-union witnesses, preferring unique if available. Thus |O|=o+p. Let j be the number of unique target slots in O, b the number of distinct-blocker edges between H rows, e the number of doubled-label edges internal to O, and m the number crossing H/O. The established exceptional-slot argument gives

    o <= j <= U,
    e >= b+2p,
    m+2e+j = 3(o+p).

Edges are labelled by multiplicity-two elements in Y, with endpoints their two row holders. H-H edges between rows with the same blocker are supported on a matching: each common blocker is unique for its row and has at most two source holders. Each nonduplicate H row has at least one slot not used by edges to its same-blocker partner (three such edges would give identical rows). Let h be the number of nonduplicate H rows. Counting residual slots in H gives

    h <= U-j + m+2b.

Consequently N_Y, the number of nonduplicate target rows, satisfies

    N_Y <= o+p+h
        <= U+4o-2j
        <= U+2o <= 3U.

The same applies in reverse. At equality N_Y=U+2o all the preceding inequalities are tight: j=o, e=b+2p, every O row is nonduplicate in Y, and each nonduplicate H row uses exactly one residual slot (no duplicate H row uses a residual slot). Therefore every nonduplicate H row is joined by exactly two same-blocker edges to a partner.

A source duplicate row cannot belong to O. Indeed, each of its old labels occurs only in that row and its duplicate partner; every donor of a desired label differs from these rows by full wrongness. Hence none of those donors contains any old label. A singleton admissibility union for a desired label is impossible: with three noncolliding old labels at most one replacement of a donor's fixed two fillers can be forbidden, by the packing property. Therefore all three desired-label unions have size at least two; the union-admissibility theorem gives common hardness. Equivalently, both types of chosen O witness require an overlapping donor.

Each p witness has the literal source triangle A={r,s,t}, B={x,z,r}, C={x,z,s}, with {r,s,z} forbidden; z is not desired at A. Its three rows are nonduplicate, since the two occurrences of r and s are already split between different rows, and B,C share two labels but differ in their third. The donors form a double pair, and the center has two distinct single-edge neighbors and only one remaining slot, so cannot be the endpoint of any double pair. The b distinct-blocker edges have separate source double-pair witnesses, disjoint from the p witnesses' donor pairs by the established geometry. Distinct double pairs are disjoint since rows have three slots, and the centers are distinct and cannot be endpoints of double pairs. Hence

    3p+2b <= N_X <= 3U.

In particular p<=U in both directions.

Consider a row i that is duplicate in both endpoints but has distinct duplicate partners h in X and l in Y. It is common-hard forward because X_i is duplicate. If l were also common-hard forward, the three shared target labels either join same-blocker rows, implying l=h, or supply a distinct-blocker edge. The latter requires a donor of a desired label of i sharing its old common blocker, by the distinct-blocker witness geometry. That donor cannot exist because X_i and X_h already saturate every old label. Thus l is noncommon-hard forward. Since Y_l is duplicate, all its desired labels are doubled, so l is a p witness row. The partner map on duplicate Y rows is an involution; its restriction to these connector indices is injective into the p witness rows. Reversing proves the same bound p' in the opposite direction. There are therefore at most min(p,p')<=U connector indices.

Every index outside an aligned duplicate pair is either nonduplicate in X, nonduplicate in Y, or a connector. This proves |K|<=N_X+N_Y+min(p,p')<=7U for the set K of nonaligned indices.

## Proof of 3: cut defect via literal labels

Remove all aligned pairs, retaining their indices as paired units. Choose one index of each removed pair and an arbitrary subset S of K. Write T for the resulting full cut. For each label a, let c_X(a),c_Y(a) be its counts on K at the respective endpoints and s_X(a),s_Y(a) its counts on S. Compatibility means the total multiplicity n(a) is the same at both endpoints. Each removed pair contributes exactly half of its total occurrences to T, even when a appears in different removed pairs in X and Y. Thus

    2 (X_T(a)-Y_T(a)) = (2s_X(a)-c_X(a)) - (2s_Y(a)-c_Y(a)).

The right side is even. The defect is the sum over labels of the positive part of the difference on the left divided by two (equivalently half the total absolute count difference). It depends only on the core. A label absent from both cores contributes zero. Every active unique label occurs in both cores because it cannot lie in a duplicate pair. Every active doubled label occurs twice in at least one core: a peeled pair containing it would already exhaust its multiplicity in that endpoint. There are at most 6|K| core slots across both endpoints, so at most 3|K|<=21U active labels. Preprocess the counts and enumerate the at most 2^|K| subsets. The cut is proper and nonempty automatically if any pair was removed, otherwise discard the empty and full sets. The unit-defect-cut theorem gives the relevant gluing/correction consequence in a minimum counterexample.

## Proof of 4: two unique labels

Suppose U=2. The total 3k is even, so k and each nonduplicate count N are even (duplicate rows come in pairs). Each endpoint has N in {2,4,6}: at least one row contains a unique label and N is positive even. If N=2, the two nonduplicate rows contain all unique labels, and their repeated slots must match each other since duplicate pairs saturate all their own labels. Thus each has one unique label and they are joined by two repeated edges.

If N_Y>=4, then o>=1. Suppose o=1. The bound forces N_Y=4=U+2o, so the equality conclusions apply: j=1, every O target row is nonduplicate, and h=4-(1+p)=3-p is even, since all nonduplicate H rows belong to same-blocker double pairs. The exceptional inequality p+2b+j<=3o gives p<=2. Hence p=1. But O then has exactly two rows and contains both occurrences of two distinct doubled labels x,z supplied by its doubled witness. Both rows must contain z, including the witness row, contrary to the fact that z is not desired there. Thus o=2. The two unique witnesses are distinct labels in distinct target rows; these are all unique labels. Apply symmetrically in reverse. In particular every desired row in either direction contains at most one unique label.

By the [universal allocation-hard trichotomy](universal-allocation-hard-agent38.md), pinned blob 4e04734b034e01e05b71d8ce427e04cc5e0d04ed, a noncommon row with at most one unique desired label is allocation-feasible: the other two infeasibility patterns require at least two unique desired labels. By the [bidirectional allocation reduction](shared-donor-bidirectional-agent38.md), noncommon-hard row sets in the two orientations must be disjoint, or one direction has a direct three-exchange correction.

Suppose p>0, and consider its source triangle A,B,C. All three are nonduplicate, so N_X=4 or 6. If N_X=4, the fourth nonduplicate row has three slots while A has one remaining slot; neither B nor C has any free slot. All two unique labels belong to these four rows, and the remaining repeated edge must join A to the fourth row. This puts both unique labels in the fourth row, impossible. If N_X=6, the reverse inequality is tight (o'=2). Every nonduplicate row that is common-hard in the reverse orientation is joined by two repeated edges to a same-blocker partner. A has two distinct single-edge neighbors and cannot be such a row. It is therefore noncommon-hard reverse, contradicting A in O and disjointness. Hence p=0, and reversing gives p'=0. The connector bound is now zero, so |K|<=N_X+N_Y<=12. This leaves common-blocker and unique-singleton configurations; no claim that these are all realizable or that all have a cheap cut.

## Formal verification and scope

[Core38.lean](../sims/Core38.lean), blob e905d53c6f6c329af1e3b984697dc36e27bd4ca2, compiles under Lean 4.36.0-rc2 with 12 named axiom reports, standard axioms only. It formalizes the counting inequalities and equality case, literal holder-list exclusion for duplicates under max two, spare-holder uniqueness, connector injection, core cover, literal occurrence and defect identities, and inactive-label contribution. The graph witness geometry and U=2 structural argument are mathematical proofs above using the cited prior partial theorems; not fully formalized. No original-solution count increment. Independent review invited.
