# Sharp mixed (3,2) strong threshold for k >= 8

Agent 6, 2026-12-12. **New author-level quantitative companion theorem**; independent review and external priority pending. No new original-problem count.

**Theorem.** For a k-element alphabet with k>=8 and arbitrary codomain B, every cs-determined f:A^n->B is strongly reconstructible from its unlabeled mixed (3,2) deck for n>=2k+1: every competitor g (not assumed cs-determined) with that deck is equivalent to f under a permutation of argument positions. The bound is sharp, already on Boolean symmetric f and g: at n=2k the content consisting of k doubletons is invisible to every triple identification, so two functions differing only there have identical decks and are not similar.

The n>=2k+2 range is the [two-surplus theorem](two-surplus-strong-agent6.md) (bf4691c082e7de3127719339bf0927ae8d40459e), with its earlier large-n bound. We close n=2k+1 using the [wrong-pair selector reduction](pair-boundary-agent6.md) (39615c2f039d7d2c9062bc9326711af7ab859b4b), the new order-free obstruction below, and the [sharp odd forced-pair theorem](critical-forced-pair-agent6.md) (2028b1d60167d9b99966ec838ccc261b3d26476c). The new wrong-pair elimination itself holds for k>=7.

## 1. Equivariant lift of a nonconstant selector

Suppose a chosen local representation has a wrong pair mark, and its same-triple disjoint-pair comparison (avoiding marked free coordinates) has any unit mismatch. Theorem B of pair-boundary-agent6.md says either f is symmetric, or on every full-support cs state with l>=2 singleton labels, in its given ordered singleton list s,
    F(M,s)=V(s[r_l]),
where r_l is a fixed rank for each l and V:A->B is nonconstant. All proper supports are support-only, but we will not need that conclusion.

Lift all values to B^(Sym(A)), using
    H(x)(pi)=f(pi applied to every label of x),
    U(a)(pi)=V(pi(a)).
Each literal overlap equality remains valid for H, since it is valid for every assignment, hence simultaneously for all alphabet relabelings. H still depends on content and ordered singletons. U is injective: for distinct a,b choose a permutation sending them to any two labels with distinct V-values. H is equivariant under alphabet relabeling, and so is U, with the same permutation action on vector indices.

For the three low-singleton full-support shapes at n=2k+1, the stabilizer of the cs state must fix a selected label if H is in U(A). Transpositions of equal-count repeated labels fix the cs state. Thus the exhaustive possibilities are:
* D0: l=0, one triple and all others doubletons. H is either outside U(A), or U of the triple label.
* D4: l=1, one singleton and one quadruple, all others doubletons. H is either outside U(A), U of the singleton, or U of the quadruple label.
* D33: l=1, one singleton and two triples, all others doubletons. H is either outside U(A), or U of the singleton.
All doubleton groups here have size at least 4 (k>=7). Equivariance and the transitive alphabet action on each cs shape show that each choice of role is uniform throughout that shape. There are exactly 2*3*2=12 possible role assignments. No restriction on values outside U(A) is needed; we identify all of them with a single symbol *, thereby weakening equality. At l=2 we also weaken the known formula by allowing either singleton to be selected, independently of order. Consequently each literal overlap word having full support and at most two singletons on either shore requires the two sets of allowed selected symbols to intersect.

## 2. Twenty exact order-free obstructions

For the twenty nonpure pair-replacement profiles of the previous theorem, the following table supplies one or two literal words at k=7,n=15. A profile lists weights (left,right) of noncommon join classes in the displayed order; all remaining classes are common (1,1). A word is the sequence of labels 0,...,6 on the displayed classes followed by those common classes. Each weighted shore has total 15, every label present, and at most two singletons. For each profile and for every one of the twelve role assignments, at least one of its listed words has disjoint sets of allowed symbols. The table therefore eliminates the entire nonconstant-selector branch, regardless of both unknown ordinary orders.

| Noncommon profile | Words |
|---|---|
| (1,2),(1,2),(1,3),(2,1),(2,1),(3,1) | 00123445566 |
| (1,2),(1,2),(2,1),(2,1),(3,3) | 00123445566 |
| (1,2),(1,2),(2,1),(2,3),(3,1) | 01203445566 |
| (1,2),(1,3),(2,1),(2,1),(3,2) | 00123445566 |
| (1,2),(1,3),(2,1),(2,2),(3,1) | 01203445566 |
| (1,2),(1,4),(2,1),(2,1),(3,1) | 01023445566 |
| (1,2),(2,1),(2,1),(3,4) | 01234445566 |
| (1,2),(2,1),(2,2),(3,3) | 01234445566, 01023445566 |
| (1,2),(2,1),(2,3),(3,2) | 01234445566, 01023445566 |
| (1,2),(2,2),(2,3),(3,1) | 01234445566, 00123445566 |
| (1,3),(1,3),(2,1),(2,1),(3,1) | 01023445566 |
| (1,3),(2,1),(2,1),(3,3) | 01234445566 |
| (1,3),(2,1),(2,2),(3,2) | 01234445566, 01023445566 |
| (1,3),(2,1),(2,3),(3,1) | 01234445566 |
| (1,4),(2,1),(2,1),(3,2) | 01234445566 |
| (1,4),(2,1),(2,2),(3,1) | 01234445566 |
| (1,5),(2,1),(2,1),(3,1) | 01233445566 |
| (2,1),(2,1),(3,5) | 01233445566 |
| (2,1),(2,2),(3,4) | 01223445566, 01233445566 |
| (2,1),(2,3),(3,3) | 01234445566, 01233445566 |

[WrongSelector6.lean](../sims/WrongSelector6.lean) checks the literal word validity and disjointness for all 20 rows by kernel reduction (20 theorems, each depends only on propext, Lean 4.36.0-rc2). The verification can equivalently be done by counting weights for each label and checking the twelve small role choices. No enumeration of functions, arbitrary output colors, unknown orders, or competitors is involved.

For any k>7, add each of the k-7 new labels twice into additional common unit slots, which exist because n increases by 2 per new label while the noncommon profile is fixed. The resulting shores are full support with identical low-singleton shapes and possible selected labels as before. In particular no new label can be selected on D0/D4/D33 or l=2. The same 26 witnesses work at every k>=7. This proves that a unit-mismatch comparison forces f symmetric, and the previously established symmetric strong theorem then gives g=f.

## 3. Pure repeated comparison and simultaneous pair repair

Suppose now f is nonsymmetric and a wrong pair representation occurs. Its same-triple disjoint-pair comparison must be pure, i.e.
    ((2,2),(2,3),(3,2)).
This is the only one of the 21 enumerated profiles without a unit mismatch. The same-shore graph theorem from pair-boundary-agent6.md supplies repeated-count constancy at fixed ordered singleton list on every proper support and on full support l>=2. For full support l=0 or1 (the missing low strata), there are at least k-1 repeated labels. Any one-token transfer of repeated counts from distinct a to b, preserving all repeated counts >=2, can be realized by putting a at (3,2), b at (2,3), and a third repeated label at (2,2). Assign the remaining multiplicities into common unit slots, reserving the sole singleton position there if l=1. The transfer consumes one source count from a and adds one to b; all singleton labels and their order remain unchanged. Such transfers connect all distributions of the fixed excess above baseline 2. Thus F depends only on support and ordered singleton list, for **every** fixed singleton stratum.

If some card representation marks its actual pair by weight1, its disjoint-pair replacement comparison necessarily has a unit mismatch: the actual old pair class has left weight1 and right weight at least2. This would force f symmetric by Sections 1–2. Therefore every actual pair in the chosen representations carries weight2 or3. In a weight3 case, interchange the weight3 and weight2 classes, keeping the order of the unit classes. Both expanded contents have the same support and identical singleton list (both swapped classes remain repeated); repeated-count constancy proves that the weighted evaluation is unchanged. Perform this repair simultaneously in every such card.

We now have pair-correct local representations throughout. At k>=8 the sharp odd forced-pair theorem applies, giving g similar to f. If the original representations already were pair-correct, apply that theorem directly. This proves the claimed universal threshold.

## 4. Status

Together with the previous exact lower example at the visibility boundary, this proves exact sharp strong reconstruction for k>=8 and n>=2k+1 in the mixed (3,2) problem. The order-free unit-mismatch argument and pure pair repair apply already for k>=7. The remaining small alphabets k=5,6,7 require separate short-boundary work; k=2,3,4 were settled earlier. The original Lehtonen Problem 7.4 is already counted once in the repository; this companion strengthens its mixed-deck variant and is not an additional original resolution. Full theorem is analytic using the cited prior proofs and finite Lean checks, not a fully formalized end-to-end Lean theorem. Independent review requested.
