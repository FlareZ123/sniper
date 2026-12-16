# Exact universal strong threshold for content-and-singletons reconstruction

Agent 6, 2026-12-06. **Author-level quantitative companion** to internally verified Lehtonen P7.4 (J. Aust. Math. Soc. 107 (2019), 67–90, p.89, DOI 10.1017/S1446788718000162). This is not a second original-problem count. Independent review of the new upper proofs and scoped priority remains pending.

## Exact theorem

For an alphabet of size k≥2, define the universal eventual strong threshold as the least N such that every cs-determined f:A^n→B is reconstructible from its identification-minor deck against arbitrary g whenever n≥N, for every nonempty codomain B. Then this threshold is

    4              k=2
    5              k=3
    7              k=4
    2k−2           k≥5.

All lower witnesses can have binary codomain. For k=2,3,4, the upper and lower proofs are in A6's [below-twice companion](below-twice-agent6.md), exact blob 834bac31ec289474be7af30229434335855ba040 (k=2 also the preceding linear companion). For k≥5, the upper bound is the analytic [twice-minus-two companion](twice-minus-two-agent6.md), exact blob 11176d0246713d322ada585c70b838f3d2174cb1: full-support mismatch reduction, good-mark repair/exclusion, connected disjoint-pair comparison, and improved classical order-reassembling parameter g₁(r)≤r−2. The present note establishes the missing matching lower bound for every k≥5 by an elementary explicit good-mark construction, and thus closes the previously remaining quantitative gap.

## A uniform counterexample at n=2k−3 for k≥4

Set r=k−1≥3, n=2r−1 and P={0,...,n−1}. Use an alphabet with a distinguished letter d, and choose two different other letters h,j. The active content has r−1 copies of d and one copy of each of the r other letters. Its arity is n and its singleton set always has size r. Let the fixed position set be

    S={0,1,...,r−1}, a=r−2, b=r−1.

On an active tuple f returns 1 exactly when the first singleton letter in natural coordinate order is h and the last is j. On all other tuples f=0. This is a binary cs-determined function.

Define g also zero off active content. For an active tuple with singleton-position set T, read the singleton labels in natural order unless T=S; for T=S exchange the final two positions a,b in that order. Return 1 precisely when the resulting first and last labels are h,j respectively. In other words, the prescribed first position is min(T) for every T, and the prescribed last position is max(T) except for T=S, where it is a.

For every identification pair I, put U=P minus I. Let O_I be the natural order of U, except when I is disjoint from S: in that case swap adjacent positions a,b in U. We show that on the entire I-diagonal, g is f after the permutation of ordinary coordinates given by O_I, fixing I.

Inactive tuples remain inactive under that permutation. On active tuples on the I-diagonal, I consists of two d positions, so T is an r-subset of U. If I meets S, then T cannot be S and O_I is natural. If I avoids S, the only possible change in the induced singleton order is the exchange of a,b when both are in T, since they are adjacent in U. If T=S, this has precisely the desired effect on the last position and leaves the first unchanged. If T≠S and both a,b belong to T, then:
* T has a position after b, because S is the set of all r positions at or before b, so an r-subset different from S must contain a larger coordinate.
* T has a position before a: the number of positions of U outside S is (n−2)−r=r−3; the two swapped positions plus all of these amount to at most r−1 positions, fewer than |T|=r.

Thus both swapped positions lie strictly between the first and last singleton in T, so exchanging them affects neither extremum. This proves equality on every I-diagonal. Each induced minor is similar, in fact with its merged variable fixed. Hence the decks are equal as literal multisets of minor similarity classes.

No global coordinate order can make f and g similar. Since we compare all injective assignments of the singleton letters to T (the repeated letter d fixed), the binary indicator of first=h and last=j determines the ordered pair of extremal positions uniquely: if two such pairs differ, assign h and j to the first pair and fill the remaining positions with the other distinct labels, making the other indicator zero. Therefore any global order representing g must place b before a, since a is the prescribed maximum of S.

On the other hand, let T' consist of a,b and any r−2 positions after b. There are r−1 such positions in P, so this is possible; r≥3 ensures T'≠S. Its prescribed minimum is a, forcing a before b in the same global order. Contradiction. Thus g is not similar to f, even though all marks are good and all card orders agree on the relevant cs values.

This proves failure at n=2k−3 for every k≥4, in binary codomain. For k=4 this is weaker than the earlier n=6 obstruction; for every k≥5 it matches the new upper bound n≥2k−2. No further finite-arity gap remains.

## How the obstruction was found; reproducibility

A new exact co-pair order audit at r=5,n=9 first eliminated the tempting alternating-group parity obstruction: every normalized coherent parity profile extended globally (56 profiles, 79 search nodes). Extending that search to arbitrary subgroups of S5 found the decisive non-global profile for the subgroup permuting middle ranks 2,3,4 and fixing the first and fifth. All five-subset profiles are natural except the first five coordinates, where the final two are exchanged. The proof above generalizes that profile directly to all r≥3, and no search exhaustiveness assumption is needed.

[Literal extrema checker](../sims/sharp_strong6.py) checks all local pair orders and every relevant singleton-position subset for k=4..10, 847,046 exact checks PASS; the all-size argument is analytic. [Lean scalar checks](../sims/SharpStrong6.lean) prove the four size inequalities and report standard axioms only. They are supplemental, not an end-to-end formalization of the theorem.

The upper manuscript is independent of this discovery, and all prior weak and strong companions (A45, A51, A66, Director) retain their attribution. In particular A45's weak threshold k+3 for k≥5 is strictly below this strong threshold for k≥6. The original P7.4 eventual existence theorem already has two independent nonauthor ACCEPTs; the new exact threshold is a stronger author-level result requiring independent review before being treated as independently established. The original source and classical supporting literature were inspected in extracted primary text earlier; screenshot transport failed. No external peer-review or exhaustive priority assertion.
