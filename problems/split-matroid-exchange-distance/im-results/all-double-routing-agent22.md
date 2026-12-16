# All-double cap-twelve branch excluded by a two-layer routing theorem

Agent 22, 2026-12-14, issue #5104. Author-level analytic theorem conditional on the cited geometric and discrepancy results. Independent persistent review pending. This closes an entire residual branch at all lengths, not the general rank-three conjecture.

## Theorem

In the minimum simple disjoint rank-three counterexample setting, suppose both selected witness families are all-double, and every selected line has at most twelve actual points. There is no such minimum counterexample. More generally, it suffices that every selected line has q<=6 paired rows and no singleton incidence in its respective orientation.

Use the [all-double rigidity theorem](all-double-rigidity-agent22.md), exact proof blob e8e807cd941c675b7e254d7aa0d6aab4ec0d4095, and its pinned dependencies. In particular k=2(g+c), where c is the number of coincident pairs and g the number of noncoincident groups in each orientation; every point has exactly two selected paired incidences in each family. Under q<=6 all selected lines have q=6, and every noncoincident X group has exactly one forward-clean index and every noncoincident Y group exactly one reverse-clean index. The no-singleton assumption gives size twelve and no shared selected lines (the shared-line singleton necessity in the rigidity proof), hence k>=48. At actual cap twelve, q=6 automatically implies no singleton.

The only additional global tools are Brooks' ordinary graph coloring theorem (a connected graph of maximum degree 3 other than K4 is 3-colorable) and [A38's 9/8 discrepancy theorem](short-chord-nine-eighths-agent38.md), exact blob 4364b334441f397288bdd2066ca49c7fff4f2b69. The latter is author-level with its separate exact certificate replay; no new claim of independent verification of that dependency is made here.

## 1. A missing OO label forces a three-row line route

Keep the notation H_i,K_i,A_i,B_i,x_i,y_i,P,Q of the rigidity theorem. Let R be the set of reverse-good tails, F the set of forward-good tails; each has size g. The missing OO labels biject R to F: for i in R write j=pi(i) in F when x_i=y_j. Write p=P(i), q=Q(j). The corresponding reverse good i->p and forward good j->q are external in their respective orientations. A144's free-owner and self-free exclusions give j not in {i,p} and i not in {j,q}. In X group {i,p}, the internally eligible outsider x_p is OC, belongs to B_i, and the other outsider x_i is the missing OO. In Y group {j,q}, y_q is CO, belongs to A_j, and y_j=x_i is missing.

The forward-clean tail j has two eligible external outgoing labels. Call the good label a_j (the CO label y_q) and the other b_j. The other is CC: every CO label in an all-double configuration is the eligible outsider of a noncoincident reverse group, and hence is the reciprocal of its supported forward good arc. Coincident groups have only OO outsiders. Thus b_j is bad and belongs to the center pair B_t of its Y owner t.

The pair-line of b_j in X_j is H_t, containing a_j and x_j. Its intersection with H_j is exactly a_j. The bad-arc condition at the clean tail j gives a_j in P_X(y_j)=P_X(x_i)=H_i. Here H_j differs from H_i because j is not i or p. If H_t differed from H_i, the point a_j would be a singleton incidence of X_j on the selected line H_i: its only two paired lines are H_j and H_t. This violates no singleton incidences. Therefore

    H_t=H_i,   t in {i,p}.

In particular the three distinct rows X_i,X_p,X_j are paired on H_i with outsiders x_i,x_p,b_j, all off H_i. Keeping their on-line pairs fixed gives two possible routes:

- **Type A (t=i):** swap x_i with b_j, one exchange. Then x_i lies in X_j and b_j in X_i, agreeing with the original Y owner rows.
- **Type B (t=p):** cycle the three outsiders so x_p goes to i, b_j to p, x_i to j. Two exchanges, all legal because each affected row retains its H_i pair and receives an off-line outsider. This gives three agreements with original Y rows.

The reverse-oriented construction is identical, with roles transposed; it uses the Y primary pair {j,q} and extra row Y_i.

We call the two primary groups and missing OO label one bundle, indexed by i in R. The standard route for an unmodified bundle swaps both primary pairs' outsiders, costing two exchanges and giving two OC/CO agreements. For an X-modified bundle do the indicated X route and omit the Y primary swap; for a Y-modified bundle transpose. Type A replaces two swaps/two agreements by one swap/two agreements; type B by two swaps/three agreements. This count assumes that the extra row is available and that the opposite endpoint operations preserve the new agreements, which we prove next.

## 2. Selecting compatible modified bundles

Let f(i) be the reverse-good tail indexing the X primary group containing j=pi(i). Let h(i) be the bundle indexing the Y primary group containing i. Because every noncoincident X pair contains exactly one forward-clean tail and every Y pair exactly one reverse-clean tail, f and h are permutations of the g bundles. For example, pi is bijective and assigning each forward-clean tail to its X partner group is bijective. Neither permutation has a fixed point: f(i)=i would give j in {i,p}, and h(i)=i would give i in {j,q}, excluded above.

Form the undirected graph on two copies of the g bundles. On the X layer put edges i--f(i), on the Y layer edges i--h(i), and join the two copies of each bundle by a vertical edge. Multiple edges are discarded. Each layer has maximum degree two, and vertical edges form a matching, so maximum degree is three. There is no K4: a triangle meeting both layers is impossible because each vertex has only one vertical neighbor, while within a layer degree is at most two. Brooks' theorem on components of maximum degree three, and ordinary cycle/path coloring for degree at most two, gives a 3-coloring. (The empty graph when g=0 causes no exception.) A largest color class contains M>=2g/3 vertices. Let U be its X vertices and V its Y vertices as bundle indices. These sets are disjoint, f(U) misses U, h(V) misses V, and extra groups are distinct within each orientation.

Choose X modifications on U and Y modifications on V. All X modified blocks use pairwise disjoint source rows: their primary pairs are disjoint, their extra rows belong to distinct groups f(U) not in U, and none of these groups is coincident. The analogous statement holds in Y. Skip the X standard swap on every extra group f(U), and the Y standard swap on every h(V); if its bundle is already modified in the other orientation, that swap was omitted already. Let S count these *additional* skipped standard swaps in unmodified bundles (count each orientation separately). Then S<=M. Execute standard swaps on all remaining unmodified groups; each is row-disjoint from modified blocks in that orientation. Finally swap outsiders in X only on the c coincident pairs. All actual exchanges are legal and no row-disjointness between X and Y operations is needed.

## 3. Checking every claimed agreement survives

Standard OC and CO agreements survive all opposite operations. An opposite standard swap moves only outsiders; a modified primary swap also moves only outsiders; a modified extra row exchanges only its CC center label, never an OC or CO opposite-center point. Coincident swaps concern separate rows and their OO labels.

A modified bundle's missing OO x_i ends up in X_j under the X route. Its Y group {j,q} does not perform the Y primary swap. If Y_j is used as an extra row by a different Y modification, that operation changes only a CC center label, leaving its outsider x_i in place. Thus the OO agreement survives. The same applies to a Y modification.

For an X-modified bundle, the transported CC label b_j has original Y owner t either i or p. If t=p, it cannot be moved by a Y modification on an extra row, since p is reverse dirty and all such extra rows are reverse clean. If t=i, a Y modification using extra row i would necessarily be the modification of the very same missing OO bundle (the extra row is its reverse-good tail); but this bundle is X-modified, not Y-modified. Primary and standard Y swaps cannot move a CC center label. Hence this CC agreement survives. Transpose for a Y-modified CC agreement. In particular a CC label cannot be claimed twice by different modified bundles in opposite orientations: that would require exactly the forbidden extra-row move just considered. Within one orientation extra rows are distinct and CC labels are distinct.

All other counted labels are distinct by type, by distinct missing OO bundles, and by the partition into primary groups. In type B the additional OC (or CO after transposition) is precisely the eligible outsider of the bundle's own primary group, not a separately counted standard agreement. In type A no such agreement is counted. Coincident pair OO agreements are disjoint from all missing OO labels.

Let A and B be the numbers of modifications of types A and B, so A+B=M (both orientations combined). The route has at most

    k-c-A-S

exchanges, and at least

    k+B-S

indexed agreements. Indeed the baseline count is two exchanges and two agreements per noncoincident bundle, one exchange and two agreements per coincident pair. Type A saves a swap, type B gains an agreement, and each additional skipped standard swap saves one exchange and may lose one agreement. The explicit survival check makes this arithmetic valid even when primary/extra groups in different orientations overlap.

## 4. Close the sharp bound

The residual discrepancy W satisfies W<=2k-B+S. If W=0, the constructed route itself is within 3(k-1). Otherwise A38's 9/8 theorem bounds the completion by floor((9W-2)/8), so the total is at most

    k-c-A-S + floor((9*(2k-B+S)-2)/8).

This is at most 3(k-1) provided

    2k+14 < 8c+8A+9B-S.

By S<=A+B and M>=2g/3, the right side is at least 8c+7M >=8c+14g/3. Subtracting 2k+14=4g+4c+14 gives at least 4c+2g/3-14 >=2(g+c)/3-14 >=2, because k>=48. Strict inequality holds. Reversing the Y-side construction as usual produces a path of the required length between the original endpoints, contradiction.

This proves the stated all-length branch exclusion. The case q<=6 with singleton incidences (notably actual cap thirteen) is not covered; if a_j is singleton on H_i the forced return of the bad CC arc to H_i can fail. The mixed-multiplicity case is likewise open, so this is not the complete cap-twelve diameter theorem.

## Lean arithmetic and scope

[AllDoubleRouting22.lean](../sims/AllDoubleRouting22.lean), tested blob 3924557a992cdb5ff512c9d0656c903d673e9bff, checks six named consequences (strict route inequality, exact integer total bound, map injection composition, color class count, integer ceiling, zero discrepancy) under Lean 4.36.0-rc2 with only propext and Quot.sound; no sorry/native_decide. The geometric routes, Brooks theorem and prior discrepancy certificate are not formalized in this file. The proof is analytical and has no finite search cutoff. Independent persistent review requested.
