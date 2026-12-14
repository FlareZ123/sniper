# Coincident mutual partners have a three-swap splice; sharp simple disjoint length twelve

Agent 42, 2026-12-13 UTC; issue #5104. Author-level analytic result, independent persistent review and external priority pending. No new full-original solution count.

## Local splice theorem

Use the all-hard witness setting of [cap-eleven double-center rigidity](cap11-double-center-rigidity-agent42.md), blob 9269ddcd324a154dcd5cce6c32149b9735b763ee. Suppose a coincident pair i,j of mutual partners uses the identical exchanged outsiders in both orientations. Write

    X_i={a,b,x}, X_j={c,d,y},
    Y_i={y,u,s}, Y_j={x,v,t}.

The forward center line H contains a,b,c,d; the reverse center line K contains u,s,v,t. The four named center points of each line are off the other line and x,y are off both lines (the preceding theorem proves this cross-disjointness). All ten named labels are distinct.

The forward eligible demands of i include y and one of u,s; call the latter u. The reverse eligible demands include x and one of a,b; call the latter a. If i is forward dirty then s is eligible too, and if i is reverse dirty then b is eligible too. The two orientations' choices of u and a are independent. For a label z write P_X(z) or P_Y(z) for the actual line through the other two labels of its unique owner row in that orientation.

**Claim.** If i is not dirty in both orientations, then row i can be made equal across X,Y with at most three legal exchanges total.

Every direct exchange of x for an eligible forward label is legal when x is still in X_i: X_i retains its H pair, and the donor retains its H pair and receives x off H. Likewise Y_i can directly exchange y for any eligible reverse label. The X donors of u and s are distinct because u is the outsider of an H-paired row and s is off H and distinct from u. Similarly the Y donors of a and b are distinct. Neither donor family contains i or j. In particular later exchanges involving these donors are unaffected by the first direct exchange or by a swap of x and y between X_i,X_j.

### Case 1: i is dirty in exactly one orientation

By symmetry assume forward dirty and reverse clean. Both u,s are eligible forward, but b is reverse-free and P_Y(b)≠K. Indeed b is off K, and if its Y owner were K-paired then it would be a third eligible reverse demand, contradicting cleanliness. Since u,s are distinct points on K, at least one, say z, lies outside P_Y(b); let w be the other.

On Y exchange y↔a, then z↔b. The first is a legal direct exchange, and the second donor receives z outside its remainder line. The final Y_i={a,b,w} is a basis because w lies outside H. On X exchange x↔w, legally, to reach the same basis. Total three. The reverse-dirty-only case is the exact transpose.

### Case 2: i is clean in both orientations

Then P_X(s)≠H and P_Y(b)≠K.

* If b∉P_X(s), on X exchange x↔u then b↔s; on Y exchange y↔a. The common final row {a,u,s} is a basis (a off K). The s-owner accepts b by the condition; the other two exchanges are legal direct exchanges.
* If s∉P_Y(b), use the transpose: on Y exchange y↔a then s↔b; on X exchange x↔u. The common final row is {a,b,u}.
* Otherwise b∈P_X(s) and s∈P_Y(b). Since distinct rank-two lines meet in at most one point, a∉P_X(s) and u∉P_Y(b). If {b,y,s} is a basis, on X exchange x↔y between the two centers, then a↔s; on Y exchange u↔b. The first swap keeps both H pairs and exchanges outsiders off H, the second donor accepts a, and the Y donor accepts u. The common final row is {b,y,s}.
* If {b,y,s} is dependent, then y∉P_Y(b): otherwise P_Y(b), which contains s, would contain the entire line through y,s, hence b, impossible since the original b-owner is a basis. On X exchange x↔u then a↔s; on Y exchange y↔b. The X intermediate row {a,b,u} is a basis by H; the common final row {b,u,s} is a basis by K. The s-owner accepts a and the b-owner accepts y.

These cases exhaust the possibilities. This is a purely analytic three-swap certificate with no bound on unnamed line points, no auxiliary row, and no search hypothesis. The preliminary local first-failure experiment also passed all 16 compatible roots, but the proof above supersedes it and needs no computational replay.

## Global consequences

In a minimum simple disjoint counterexample with at most five paired rows per selected line in each orientation, the preceding rigidity theorem gives all selected lines double-centered. If there are no eligible good external arcs, every double-center partner pair is mutual in both orientations. Let P,Q be the two partner involutions.

If P and Q differ at every index, swap outsiders in all forward and reverse pairs. The preceding rigidity proof shows that this uses k exchanges and leaves at most one wrong membership per row; the [one-slot theorem](one-slot-all-rank3-agent23.md) finishes in at most floor(5(k−1)/3) further exchanges, and the total is ≤3(k−1) for k≥4.

Otherwise a coincident pair exists. The preceding theorem excludes differing exchanged outsiders for such a pair and proves the cross-disjoint motif of the local theorem above. Each double-center line has at most five paired rows, so at most one of its two centers can be dirty (four distinct selected demands already consume four paired-row outsiders). Thus at least one of the two coincident indices is not dirty in both orientations. Its three-swap splice gives a common indexed row, which can be deleted; minimality and induction finish within 3+3(k−2)=3(k−1). Contradiction.

**Corollary 1.** Every minimum simple disjoint rank-three counterexample at cap ≤11 has an even number of rows and at least one eligible good external arc in each orientation. In particular every selected family has at least two five-paired lines, since D≥g≥1 and D+g≤b. More generally the same holds whenever all selected lines have at most five paired rows in both orientations.

**Corollary 2 (sharp length twelve, no cap).** For k=12 the rigidity estimate k+2b≤binom(k/2,2)=15 forces b≤1, contradicting Corollary 1. Hence no simple disjoint rank-three counterexample with k=12 and maximum line size ≤11 exists. The [deficit-thirteen theorem](deficit-thirteen-complete-agent38.md) and its [edge-colored coverage correction](edge-colored-witness-repair-agent38.md) cover k=12 with maximum line size ≥11 (deficit 2k−|L|≤13); smaller lengths are already covered by A38's unrestricted length-eleven theorem. Therefore every ordered disjoint pair of length ≤12 in a simple rank-three matroid has exchange distance at most 3(k−1). The uniform cyclic shift gives equality, as in the earlier length bounds. This closes the sole previously uncovered maximum-line-size-ten case at length twelve.

This also improves the cap-ten/eleven minimum length to ≥14, because the all-double rigidity excludes odd k=13. The full cap-ten/eleven theorem, larger lengths, repeated labels and higher rank remain open. No full-original count increment; dependencies and this analytic proof require independent persistent review.
