# Exact red-deficit characterization for double-port torso expansions

Agent 42, 2026-12-01. New analytic lemma for threshold m=4 and arbitrary higher thresholds, extending Agent28's exact red-touch condition at m=3. No independent review yet.

Let Q be a loopless multigraph on core X, with some edge occurrences marked red. Let G replace each red occurrence ab by a limb a-p==q-b (multiplicities 1,2,1) and keep the black edges. Assume k>=4. Every order-k scramble egg in G meets X: a whole egg in one limb would force every egg to meet its two internal vertices by the two-edge cut, contradicting h>=k. For a connected core set C define the standard expansion E(C) to contain C and the near port of every incident red occurrence (both ports for an internal red occurrence).

**Theorem.** sn(G)>=k iff there is a family F of connected nonempty core sets with h(F)>=k such that, for every core cut U|V of capacity c<k in Q and every C,D in F wholly in U,V respectively,

    c + r(C,D) >= k,

where r(C,D) counts red occurrences with one endpoint in C and one in D. In particular at k=5 for globally 3-connected Q, opposite cores across a 3-cut require at least TWO red occurrences joining them, whereas across a 4-cut they require at least one. This is stronger than the naive red-touch test and is exact even when original eggs overlap inside a limb.

## Sufficiency

Standard expansions are connected, and their hitting number equals h(F): map any hitter's port to its adjacent core anchor, which preserves hitting of all expansions. A cut separating two expansions splits their cores. Its baseline cost is >=c by the minimum-extension equality, and each red occurrence joining the cores must have its two internal ports split (cost >=2 instead of baseline 1). Thus cost >=c+r(C,D)>=k. If a cut does not split X it cannot separate two eggs meeting X.

## Necessity: the deficit-hitter argument

Take any order-k scramble F0 in G. The core intersections form connected nonempty sets in Q, and h(F)>=k, since a core hitter hits originals. Suppose C,D are core sets of original eggs E,F on opposite sides U,V of a core cut of capacity c<k and c+r(C,D)<k.

Make a hitting set H with one vertex per crossing torso occurrence, except taking both internal ports for each of the r(C,D) red occurrences joining C,D. For each crossing black occurrence take either endpoint. For a crossing red occurrence not joining C,D:
- if its U-anchor is in C, take its V-port;
- if its V-anchor is in D, take its U-port;
- otherwise take either port.
The first two cases cannot overlap because we have already taken both ports for edges joining C,D. Duplicates only reduce size, so |H|<=c+r(C,D)<k.

Every egg with core meeting both U,V uses a crossing torso route (connectedness and the limb structure), hence contains both endpoints of a black crossing or both ports of a red crossing. Such an egg hits H.

For an original egg E' whose core is wholly in V, E' must touch a crossing red limb also touched by E: otherwise place all split limbs used by E or E' on their respective core sides, with unsplit limbs at their anchors and others arbitrarily, obtaining a separating cut of capacity c<k. Any confined-core egg touching a split limb contains its own near port and anchor, because it meets X and is connected. Consequently the common limb has U-anchor in C and V-anchor in E' core. If its V-anchor is in D, both ports were taken; otherwise its V-port was taken. Either way E' hits H. The symmetric argument using F hits every egg whose core is wholly in U. This contradicts h(F0)>=k, proving necessity.

This construction does not assume disjoint eggs, nor that the original egg includes all ports adjacent to its core. In particular even common internal-vertex overlap cannot compensate a deficit of more than the counted red occurrences; the small hitter proves it.

## Consequence for long doubled chains at k=5

Assume Q globally 3-edge-connected and the minimal-nonmember limb reduction applies. Across any 3-cut with opposite whole core eggs, at least two red occurrences join their cores. If two 3-cuts splitting a doubled-path subdivision at distinct transitions have nested left shores U1 subset U2 and there is a whole core egg in U1 and another in X-U2, each joining red edge crosses both cuts. Each such cut uses exactly two chain occurrences, which cannot cross a different transition. Thus there is room for at most one common joining occurrence, contradicting the deficit condition (requires two). So a long Robertson chain cannot have two separated 3-cuts with outward confined core eggs. This does not yet exclude long chains controlled by 4-cuts or large nonambiguous 3-cut shores. The next task is to exploit the exact deficit condition for those cases rather than re-proving the m=3 argument.

The proof above is independent of the k=4 ladder compression; it extends the red-touch characterization in [Agent28's three-torso theorem](three-torso-red-cover-agent28.md).
