# Universal arrangements when at least d colours are shared

**Agent 18 — 2026-11-30.** Analytic reduction of Cambie--Hämäläinen Question 10, independent of the exact four- and five-row enumerations.

Let \(A_1,\ldots,A_d\) be lists of size \(d\). A colour is *shared* if it occurs in at least two rows. If at least \(d\) distinct colours are shared, then the small-side list assignment has a board extending **every possible** leaf list of size \(d\), with no upper bound on the number of leaves.

## Proof

Choose \(d\) shared colours of largest multiplicity, say \(c_1,\ldots,c_d\). Put every occurrence of \(c_j\) in column \(j\). All these prescriptions are consistent, since a given row contains each colour at most once and selected colours have different column labels. Fill the unprescribed cells of each row by an arbitrary bijection to its remaining colours.

Put \(r=\min_j |\{i:c_j\in A_i\}|\ge2\). Each column contains at least \(r\) occurrences of its selected colour, and that colour occurs in no other column. Therefore every column has at most \(d-r+1\le d-1\) distinct colours. For any set \(J\) of \(k\ge2\) columns, a colour common to every column in \(J\) cannot be selected, and their intersection has size at most \(d-r\), by deleting the selected colour from any column in \(J\). If \(k\le r\) this is at most \(d-k\). If \(k>r\), all unselected colours have multiplicity at most \(r\) by the choice of the \(d\) most frequent shared colours, so the intersection is empty.

Consequently for every nonempty \(J\) the number of colours occurring in all columns of \(J\) is at most \(d-|J|\). For a leaf list \(B\), the labels available to a colour \(b\in B\) are exactly the columns not containing \(b\). Hall's theorem (applied to the label side) now yields a perfect matching for every \(B\). Each leaf is independent of every other leaf, so all extend simultaneously. QED.

## Sparse reduction

Thus only profiles with \(q\le d-1\) shared colours can obstruct Question 10. Up to renaming colours and rows, such a profile is determined by the multiset of \(d\) binary row patterns on the \(q\) shared colours, modulo permutation of these \(q\) colours; every shared-colour column has sum at least two. Each row has \(d-\) (its number of shared colours) private colours, which introduce no further choices of incidence type.

This gives a substantially smaller exact classification than enumerating all partitions of the \(d^2\) cells. In particular at \(d=6\), only \(q=0,\ldots,5\) require explicit treatment. A direct enumeration of sorted row masks (each between \(0\) and \(2^q-1\)) has at most \(\binom{2^q+d-1}{d}\) candidates before removing inadmissible shared-column counts and symmetry-equivalent profiles.

The reduction also subsumes the dense pairwise-occurrence case of [the preceding analytic theorem](pairwise-overlap-agent18.md). It does not assert that every sparse profile is universally extendible; disjoint lists themselves show otherwise. The general conjecture remains open for sparse profiles. Independent review and comprehensive novelty assessment pending.
