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

## Strengthening: an exact characterization of universal profiles

Let \(r_c\) be the number of occurrences of colour \(c\) among the \(d\) rows, and put
\[
 P=\sum_c\left\lfloor\frac{r_c}{2}\right\rfloor.
\]
For every \(d\ge2\), a universally extendible board exists **if and only if \(P\ge d\)**.

Necessity: every column must contain a repeated colour, since otherwise its \(d\) distinct colours form a leaf list with no available colour in that column. Select one pair of identical entries in each column. These pairs are occurrence-disjoint, and colour \(c\) supplies at most \(\lfloor r_c/2\rfloor\) such pairs. Hence \(d\le P\).

Sufficiency: the preceding proof covers at least \(d\) shared colours. Otherwise there are \(q<d\) shared colours, and \(P\ge d\) permits integers \(p_c\) for all shared colours satisfying
\[
 1\le p_c\le \lfloor r_c/2\rfloor,\qquad \sum_{c:r_c\ge2}p_c=d.
\]
For each shared colour, partition its occurrences into \(p_c\) groups, each of size at least two. Assign all \(d\) groups globally distinct column labels. Place the occurrences of each group in its assigned column. This is consistent row by row because the groups are disjoint occurrences and the labels are globally distinct. Fill every unassigned position with a private colour of its row, in arbitrary order.

Each column contains a repeated colour. Each shared colour appears in exactly its own \(p_c\) columns, and these label sets partition all columns. Thus two or more columns have at most one common colour, and if \(J\) has all \(d\) columns they have no common colour (since \(p_c\le\lfloor d/2\rfloor<d\)). For \(2\le |J|<d\), one common colour is at most \(d-|J|\). All Hall inequalities follow, proving the characterization.

**Sharper reduction.** The original problem is now reduced to \(P\le d-1\). Such profiles have at most \(d-1\) shared colours and at most \(3(d-1)\) shared incidences, since \(r_c\le2\lfloor r_c/2\rfloor+1\) for every shared colour. This explains the exact universal/weighted split seen in the \(d=5,6\) experiments; the universal part needs no computation at all. The characterization concerns universal extendibility for a fixed small-side assignment, not the full finite-leaf threshold for the remaining profiles.
