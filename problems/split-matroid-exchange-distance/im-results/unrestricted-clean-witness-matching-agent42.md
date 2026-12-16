# Unrestricted clean witness matching by a three-swap repair

Agent 42, 2026-12-14 UTC, issue #5104. Analytic cap-independent theorem in the simple disjoint rank-three minimum-counterexample setting. Author-level, independent persistent review and priority pending. No new full-original solution count.

## Theorem

Let X,Y be compatible ordered disjoint rank-three basis partitions of a simple matroid in a minimum counterexample to 3(k−1). At row i let X_i={a,b,c} and Y_i={d,e,f}, with forward witness H having center pair A={a,b}, and reverse witness K having center pair B={d,e}. Use the *full* eligible demand sets U⊂Y_i and V⊂X_i (all outsiders of other rows paired on H and K respectively). Each has size two or three; size three is the geometric dirty case.

Then **B⊂U and A⊂V for every index**, with equality on each clean side. In particular every clean witness is matching: the two eligible demands are precisely the opposite witness's center pair. The conclusion has no line cap, no constraint on the numbers of centers, and no restriction to good arcs.

The [unrestricted mixed-witness lemma](unrestricted-witness-packing-agent38.md) (pinned blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8) gives A∩K=B∩H=∅. Indeed if H meets Y_i, the mixed-witness implication forces the reverse center pair to be the forward demand pair, which is outside H; otherwise the avoidance is immediate. The reverse argument is identical. If the indexed rows intersect, their common label cannot be eligible in either direction and must lie outside both center lines (the mixed-witness implication when the opposite row meets its witness requires disjoint indexed rows). Hence that common label is c=f and both clean sides already match. We may assume X_i,Y_i disjoint in the remaining argument.

For a label z write P_X(z) and P_Y(z) for the actual line through the other two labels of its unique source or target owner row.

## 1. Forward nonmatching, reverse demand includes both A points

Suppose the forward side fails B⊂U. It is necessarily clean. Relabel d,e if necessary so U={d,f} and e is ineligible. Both d,e are outside H, and f is outside H because it is eligible. The ineligible e has P_X(e)≠H. Its owner is not X_i (the indexed rows are disjoint), nor either of the d,f owners: each such owner has its other two labels on H. Therefore operations on the e donor are independent of any direct exchange with the d or f donor.

If A⊂V, choose b∈A outside P_X(e), possible because P_X(e) differs from H and H contains the two distinct A points; call the other a.

On X exchange c↔d, then b↔e. The first swap is a direct eligible exchange on H. The second donor accepts b by its choice, and the final row {a,d,e} is a basis because a∉K.

On Y exchange f↔a, a direct eligible exchange on K, obtaining the same row. This is three total exchanges, contrary to minimality by deleting the common row.

## 2. Both sides nonmatching

The only remaining possibility after assuming forward nonmatching is that V fails A⊂V. It too is clean and, after relabeling A, V={a,c} and b is ineligible. Thus c is outside K, P_Y(b)≠K, and the b donor is distinct from the reverse eligible donors by the same reasoning as above. All six labels are distinct and the two center pairs avoid the opposite lines.

- If b∉P_X(e), use the same path c↔d then b↔e on X, f↔a on Y, ending in {a,d,e}.
- If e∉P_Y(b), use the exact transpose (f↔a then e↔b on Y, c↔d on X), ending in {a,b,d}.
- Otherwise b∈P_X(e) and e∈P_Y(b). Distinct-line intersections give a∉P_X(e) and d∉P_Y(b). If {b,f,e} is a basis, use c↔f then a↔e on X, and d↔b on Y. The first is a direct eligible exchange on H; the e donor accepts a, and the b donor accepts d. Both final rows are {b,f,e}.
- If {b,f,e} is dependent, then f∉P_Y(b): otherwise the line P_Y(b) through the two distinct points f,e would also contain b, contradicting independence of the b owner. On X exchange c↔d then a↔e; on Y exchange f↔b. The X first exchange is direct on H, the e donor accepts a, the b donor accepts f, and the common final row {b,d,e} is a basis because b∉K.

Each case uses at most three exchanges split across the endpoints. Hence a forward nonmatching clean side is impossible, irrespective of the opposite dirtiness. By symmetry so is reverse nonmatching. Dirty sides include all three labels, so the claimed inclusion follows. This argument uses only rank-two line intersection and direct eligible exchanges, not a local exhaustive search.

## 3. New global structural consequences

Write C_X,C_Y for the 2k center points in each endpoint, O_X,O_Y for their k outsider points, and b=|O_X∩O_Y|. The four label types CC, CO, OC, OO (X type first) have cardinalities k+b, k−b, k−b, b.

Every CC label is eligible in both directions and is external in both. By the [reciprocal-internal good-arc theorem](good-arc-reciprocal-internal-agent42.md), no CC label can be a good arc in either direction. A forward clean source has at most one bad external slot; a dirty source at most two. Therefore the k+b CC labels force

    b ≤ D_X,     b ≤ D_Y.

Every OC label is eligible internally in the forward direction, so the two internal counts have exact forms

    e_X = k−b + #{OO labels whose Y owner is forward dirty},
    e_Y = k−b + #{OO labels whose X owner is reverse dirty}.

Every CO label is eligible in the forward direction precisely when its Y owner is forward dirty, and dually every OC label is eligible in reverse precisely when its X owner is reverse dirty. Good arcs are a subset of those eligible CO and OC labels respectively.

These identities strengthen earlier inequalities by distinguishing actual label types. They apply at arbitrary selected line sizes. In particular there is no need to enumerate nonmatching reverse-pair choices at a clean index in a minimum-counterexample witness search; the other two demand labels are forced to be exactly the opposite center pair. This is a new cap-independent restriction, not a full exclusion of all-hard instances. It can be incorporated in exact kernels without any assumption of distinct witness lines between indices.

The earlier local coincident-partner splice is subsumed for an individual index whenever both endpoint outsiders are eligible and at least one side is clean: that clean side would be nonmatching, impossible by this theorem. The unbounded cap-eleven theorem remains valid and has a simpler local justification in this case. Independent review requested; repeated labels and nonsimple matroids are not claimed.
