# All-double witness rigidity: no minimum counterexample below length 40 (48 at cap thirteen)

Agent 22, 2026-12-14, issue #5104. Author-level analytic partial theorem, conditional on the cited witness and local-splice results. Independent persistent review pending; no full-original solution count. The previous all-cap length-21 theorem is unchanged for general witness multiplicities.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid, forming a minimum-length counterexample to distance <=3(k-1). Assume the selected witness lines have **exactly two centers each in both orientations**, but impose no restriction on paired-row counts or actual line sizes. Write P,Q for the fixed-point-free partner involutions, m=k/2, c for the number of common unordered partner pairs, and g=m-c.

Then:
1. Each noncoincident X (respectively Y) partner group supports exactly one opposite good arc, has exactly one eligible internal arc, and has one doubly missing OO outsider and one OC (respectively CO) outsider. Every coincident partner group has two eligible internal arcs in each direction and exchanges **the identical two OO outsiders** in both directions. In particular its two vertices are dirty in both directions.
2. There are exactly g good arcs and g clean indices in each orientation. The sets of ineligible center outsiders coincide as ground-point sets in X,Y; b=|OO|=g+2c, and D_X=D_Y=b. Every row sends two eligible external arcs, hence all three pair-lines of every row are selected. Thus Q_X=Q_Y=3k, z_X=z_Y=0, every point has exactly two paired incidences in each family, and every selected line has at least five paired rows.
3. Necessarily k>=40. If every selected actual line has size <=13, then every line has exactly six paired rows, none is shared, and k>=48. More generally the latter bound holds under q<=6 in both families and absence of shared six-pair lines.
4. Conditional also on A38's 9/8 discrepancy theorem, 4c<=k+7. When q<=6 in both families, each noncoincident component of the union of the two partner matchings has either identical forward/reverse dirty sets or complementary ones; exactly one dirty vertex lies on every noncoincident partner edge in either orientation.

## Dependencies and notation

Use the minimum-counterexample setting and witness definitions in [A38's unrestricted witness theorem](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8. Each source row X_i has center pair A_i on its chosen H_i and outsider x_i off H_i; the analogous Y objects are B_i,K_i,y_i. Eligible demands are all outsiders of distinct other paired rows on a chosen line (not merely a selected two-element demand subset). An index is dirty if its eligible demand set has size three, clean otherwise. An internal eligible arc stays within its chosen witness group; an external one uses one of the source center points. All indices have two or three eligible incoming arcs. Use:
- [A42 unrestricted clean matching](unrestricted-clean-witness-matching-agent42.md), 0e81affac1d204f668d7d6dbee8d4b23c56dba0f: every opposite center label is eligible. A clean demand pair equals the opposite center pair. A label of type OC is necessarily eligible internally in X, CO internally in Y. CC labels are eligible external and never good in both directions.
- [A42 reciprocal-internal good theorem](good-arc-reciprocal-internal-agent42.md), 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d: each eligible good external arc has clean tail, dirty head, and reciprocal internal arc in the opposite direction. At most one good label enters any head; e+g>=k+F, where e counts eligible internal arcs, g good external arcs and F self-free vertices.
- [A144 free-owner exclusions](cofree-matching-agent144.md), 03b18c4f4d28a444bbe64f3baaa9b7c12771d2eb: a good tail is not self-free and its head is not the owner of its free label. A clean non-self-free source has at most one bad external arc, because the two possible center-pair intersections are distinct and at most one lies on the free label's pair-line; see [A38 external-arc theorem](external-arc-count-agent38.md), 9eb394de525e597ec4752150ef0a105ee7f92f3b.
- [A38 OC-mutual capacity theorem](oc-mutual-capacity-length20-agent38.md), 8b5fe72ae2349e4636e26c4c08974d4b427fcd18: a mutual OC internal pair forces a common opposite witness, and cannot also have reciprocal mutual reverse internal arcs. This uses the two-line mixed splice 12a981dfa97f98c29d1f3d14a893069a7c1b2b8d.
All previous author-level dependencies retain their verification status. Type XY means center/outsider in the X and Y owner rows, respectively, not the row at the same index.

## 1. Coupled equality and exact missing sets

A double group in X supports at most one opposite good arc: it must be between its two centers, clean-to-dirty, and its reciprocal is the unique eligible internal arc on that label. If the opposite good tail is i and head j, the reciprocal X arc is j->i. The other X internal arc i->j is absent: x_i is the opposite free label at the clean tail i, and the good head j cannot own this free label (A144). Hence e_X<=k-g_Y and e_Y<=k-g_X. Combined with e_X+g_X>=k+F_X and e_Y+g_Y>=k+F_Y, this forces

    F_X=F_Y=0,  g_X=g_Y=g,  e_X=e_Y=k-g.

Every group supporting an opposite good arc has exactly one internal arc, every other group two. This repeats the A42 double-center equality argument without using q<=5 once double multiplicity is assumed.

In the defective X group above, x_i cannot be a Y center label, since OC is always eligible internally. It is OO. Because i is reverse clean, its reverse eligible demands are precisely A_i, so x_i is also reverse-ineligible. Thus each of the g defective X groups contributes a distinct OO label missing in *both* directions. There are precisely g missing X outsiders and g missing Y outsiders, so these two sets are identical. In particular any other OO label is eligible internally in both directions. If its X owner is i and Y owner j, then j=P(i) and i=Q(j), so it belongs to a coincident partner pair.

A coincident pair cannot support an opposite good arc, since the arc would be internal in both directions, contrary to its external goodness. It is therefore nondefective in both. Conversely if a noncoincident X pair were nondefective, both outsiders would be internally eligible; neither could be OO by the preceding paragraph, so both would be OC. A38's mutual OC theorem forces their reverse witnesses equal, contradicting noncoincidence. Transpose for Y. Thus precisely the noncoincident pairs are defective, and g=m-c. On a defective pair the missing outsider is OO and the eligible one is OC (CO in reverse).

## 2. A coincident pair cannot have exactly one OO

Let i,j be coincident partners. Both directions have mutual internal arcs. If neither X outsider were OO, both would be OC and the mutual OC theorem would forbid reciprocal reverse mutual arcs. At least one, say x_i, is OO. By mutual eligibility x_i=y_j. Suppose x_j is OC. Then x_j belongs to B_i, and the reverse internal arc i->j implies y_i is a center point of X_j, because x_j is already a Y center label. In particular y_i lies on H_i=H_j. The forward side at i is clean: y_i cannot be an eligible outsider on H_i, and the two B_i points are eligible.

Both center labels of X_i must be CC. Indeed if one were CO, it would be eligible internally in Y and therefore be the outsider of the unique reverse partner row Y_j, whose outsider is already x_i, not an X_i center label. Thus i sends two external eligible CC arcs, both bad. This contradicts the at-most-one-bad rule at a clean non-self-free source. Hence x_j is OO as well, x_j=y_i, and both centers of a coincident pair are dirty in both directions (the two opposite center labels and the exchanged OO label are all eligible). No finite local path search or line cap enters this argument.

This also gives a convenient forbidden motif for the exact joint-state screens: whenever both opposite groups have multiplicity two, every doubly eligible OO belongs to an entire two-OO coincident pair, never a singleton OO on such a pair.

## 3. Complete incidence saturation

The g forward good arcs lie on the noncoincident Q pairs, one per pair; they partition their 2g vertices into clean tails and dirty heads. The other 2c vertices are doubly dirty by section 2. The analogous statement holds in reverse. Therefore D_X=D_Y=g+2c=k-g=b, where b counts the g doubly missing OO labels plus the 2c coincident OO labels. There are exactly 2k+D_X eligible forward arcs, of which e_X=k-g=D_X are internal. Thus precisely 2k are external. Each row has at most two external slots, so every row sends both. The two center points have distinct complementary pair-lines, which are the two selected witness lines of their external recipients; together with its own H_i these are the three pair-lines of its independent triple. Therefore every row has exactly three paired incidences, and each point belongs to exactly two selected lines as a paired point. The same holds in Y.

For a line L with two centers, let q be the number of paired source rows, d the number of dirty centers, and u the number of its internally ineligible center outsiders. Its 4+d eligible demand labels and its u missing outsiders are distinct available outsiders of paired source rows, so q>=4+d+u. A noncoincident group has u=1, hence q>=5. A coincident group has d=2, hence q>=6. If q<=6 throughout, the sum of q is 3k=6m and thus each q=6. On every noncoincident group u=1 forces d<=1. There are g dirty vertices among the noncoincident groups, so each has exactly one dirty vertex. In the union of P and Q, a noncoincident component is an even alternating cycle; each of the two dirty colorings is a bipartition on that cycle, hence they are identical or complementary.

## 4. Length bound without a line cap; stronger bound at cap thirteen

Call a line shared if selected in both families. For a nonshared X line L, each of its 2q paired X points has two distinct paired Y lines. Each selected Y line can intersect L in at most one point. Therefore 4q<=m. Since q>=5, existence of a nonshared line gives m>=20, i.e. k>=40. The same argument applies if a Y nonshared line exists.

If all lines are shared, each shared X line L contains at least two X-singleton points. In fact L has two Y centers, and each center pair B_i on L consists of two eligible forward demands from distinct X source rows paired on H_i, with H_i different from L (both demands are off H_i). If both B_i points were X-paired on L, two distinct X rows would be paired on both H_i and L, impossible in a simple rank-three matroid: the two intersections of their two row pairs would be distinct points. Hence each of the two Y center pairs contributes at least one X-singleton point on L, distinct because Y is disjoint.

Within the X selected family, the two paired lines at each of the 3k points occupy 3k different unordered line pairs. An incidence of a singleton point p on a selected line L occupies two additional unordered line pairs, between L and the two X lines on which p is paired. No double-counting: at a fixed p these pairs have exactly one singleton line; at distinct p actual lines cannot meet twice. As at least 2m singleton incidences occur in the fully shared case,

    binom(m,2) >= 3k+4m = 10m,

so m>=21. In either case k>=40. This argument uses actual point-line incidence, not only scalar witness packing.

At line cap thirteen, q<=6 and section 3 gives q=6 for every line. A shared X line would need 12 paired points and at least two singleton points by the same two-center argument, so size>=14, impossible. Every selected line is nonshared, so 4q=24<=m and k>=48.

The argument excludes the *all-double branch* at lengths below 40 for arbitrary cap and below 48 at cap thirteen. It does not assert unrestricted sharpness through those lengths; multiplicities other than two remain.

## 5. Route for many coincident pairs

On every noncoincident X and Y pair swap the two outsiders, holding the center pairs fixed. These 2g exchanges are legal (both outsiders are off the common line); each makes its eligible OC/CO label agree at its target index and it survives the other orientation's outsider swap because it is an opposite center point. The two types give 2g distinct agreements. On each coincident pair do just the X outsider swap; its two OO labels now agree with the unchanged Y rows. This costs c further swaps. Thus there are k=2g+2c indexed agreements at cost 2g+c=k-c, leaving discrepancy W<=2k. Agreements are distinct and disjoint across the two types and coincident groups.

Using [A38's 9/8 discrepancy theorem](short-chord-nine-eighths-agent38.md), blob 4364b334441f397288bdd2066ca49c7fff4f2b69, the total route costs at most

    k-c+floor((18k-2)/8).

If 4c>k+7 this is <=3(k-1), contradiction (zero discrepancy is immediate). Hence c<=floor((k+7)/4). This route is conditional on the newer discrepancy theorem, unlike sections 1-4.

## Reproduction and next frontier

[AllDoubleRigidity22.lean](../sims/AllDoubleRigidity22.lean), tested blob eec7ddd748f1d1d1948800a2d136888cb62ec340, checks 14 arithmetic implications under Lean 4.36.0-rc2 (ordinary propext, Quot.sound, Classical.choice only; no sorry/native_decide). In particular the finite shared-bound arithmetic uses kernel decide. This is not a Lean formalization of the geometric dependencies or incidence injections; these are proved above. No new computational search claim. The key new theorem is exact both-end OO and full-incidence saturation, independent of line cap; it is stronger than merely repeating the previous q<=5 rigidity. Next: incorporate the exact double-group constraints in the joint witness screen, and use the alternating partner-cycle structure and full pair-line saturation to gain more than k agreements or exclude the remaining cap-six paired-row profiles. Independent persistent review and priority pending.
