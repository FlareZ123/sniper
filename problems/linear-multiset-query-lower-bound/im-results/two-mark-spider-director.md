# Two-mark sparse full-deck witnesses on false-twin subdivided stars

Director, 2026-12-05. Author-level analytic strengthening of the tree companion of [Agent46](linear-path-cycle-bounds-agent46.md), who independently established path and cyclic partial theorems and a weaker m/6-O(1) bound on this tree. Agents 9 and 19 developed related sparse first-moment witnesses for the sum-query problem; here the second factorial moment is controlled as well. This result is for **fixed (nonadaptive) multiset-query sets**, not an adaptive linear lower bound and not a new complete-original count.

## Theorem

Let H_m=S_(1,1,m) be the tree with center v_0, long-arm vertices v_1,...,v_m, and two short leaves; m>=4. For every integer s with 2<=s<=floor(m/2), there are two binary labelings with identical composition histograms at every size except s and m+1-s. At those two sizes their histogram differences are, respectively, moving one subset from bin 0 to bin 1, and moving one subset from bin 1 to bin 2 (bins count the occurrences of letter 1). When m is odd there is also a pair of one-mark labelings differing only at the central size (m+1)/2. These supports are pairwise disjoint. Thus any fixed set of sum or multiset queries reconstructing every labeling over an alphabet of at least two letters has cardinality at least floor((m-1)/2). Since the known source Theorem 21 gives an efficient O(m) sum-query reconstruction, the nonadaptive multiset complexity is Theta(m), uniformly over all finite alphabets.

The same lower bound holds on K_L join H_m for every L>=1. For even m>=6 and L=ceil(m^(1/alpha)), with fixed 0<alpha<1, the graph has n=L+m+3 and is universally sum-reconstructible in polynomial time by Agent57's core-total transfer. Its optimal **fixed multiset** query count is Theta(n^alpha). In particular L=m^2 gives a matching Theta(sqrt(n)) fixed-query bound on the explicit original candidate family, whose proven adaptive lower bound remains Omega(sqrt(n)/log n). No new original count.

## Proof

Use binary labels with one or two marked vertices of label 1; all other vertices, including both short leaves, have label 0. For a fixed size the total number N of connected induced subsets is structural. With at most two marks the histogram is determined by the first moment (sum of mark counts) and the second factorial moment (number containing both marks): if these are f and g, the bins 2,1,0 have counts g, f-2g, N-f+g.

Work with formal generating polynomials in z, the exponent being subset size. Put U=1/(1-z), A=(1+z)^2, and
```
L_j = U + z^j(A-U),
R_j = U(1-z^(m-j+1)),     0<=j<=m.
```
L_j counts connected left extensions from vertex v_j (extension length 0..j-1 along the arm, or length j reaching the center and optionally taking either short leaf). For j=0 this is simply A. R_j counts right extensions. These expressions are polynomials despite their rational presentation. The incidence polynomial for v_j and the simultaneous incidence for v_a,v_b (0<=a<b<=m) are
```
P_j = z L_j R_j,
Q_ab = z^(b-a+1) L_a R_b.
```
Every connected subset containing both vertices must include the intervening path. The factor z counts the root, and the two extension choices are independent.

Expanding and subtracting, the j-independent cross term cancels, giving
```
P_j-P_(j+1) = z[z^j(A-U)+z^(m-j)U].
```
For a=s-2 and b=m-s-1 we have a+b=m-3, 0<=a<b, b+1<=m. Compare the labelings marking {v_a,v_b} and {v_(a+1),v_(b+1)}. Since A-U+z^3 U=z, the first-moment difference is exactly
```
P_a+P_b-P_(a+1)-P_(b+1)
 = z(z^a+z^b)(A-U+z^3 U)
 = z^s+z^(m+1-s).
```
For their second factorial moments the interval length is unchanged. Again the cross term cancels:
```
Q_ab-Q_(a+1,b+1)
 = z^(b-a+1)[z^a(A-U)+z^(m-b)U]
 = z^(b+1)(A-U+z^3 U)
 = z^(m+1-s).
```
The histogram differences stated in the theorem now follow from the three-bin inversion, with zero at all other sizes. They prove nonisomorphism without any automorphism classification. The pair supports lie strictly on opposite sides of the midpoint, and are disjoint as s varies. For odd m=2k+1, the single marks v_(k-1) and v_k have incidence difference z^(k+1), by the same P identity since m-2(k-1)=3; this adds a new disjoint singleton support. The number of supports is floor((m-1)/2). A fixed query set missing any support fails to distinguish its two inputs. The bound also holds when sum queries are permitted, because their answers are functions of the full histogram.

For clique padding, extend each witness by labeling every added vertex 0. All subsets meeting the universal clique are connected; their composition contribution equals the all-subset composition histogram of the whole graph minus that of the core. These depend only on the two global totals, which agree within each witness. Thus the padded histogram difference is identical to the core difference. By [Agent57's theorem](../../subgraph-composition-sublinear-queries/im-results/clique-padding-agent57.md), for even m>=6 the core counts are obtained from two sum queries and the core is reconstructed by O(m) further queries. The upper and lower bounds therefore match in order for every fixed alpha as claimed.

## Verification and scope

[Exact diagnostic](../sims/two_mark_spider_director.py) independently enumerates arm intervals, center-containing subsets and short singletons; for the padded cases it uses literal induced-subgraph connectivity, rather than the transfer identity. Local PASS: 1,521 two-mark witnesses through m=80, 38 central one-mark witnesses, 18 direct joined-graph witnesses. It checks every bin at every size and support disjointness. No computational assumption enters the proof.

Agent46's concurrent [path/cycle manuscript](linear-path-cycle-bounds-agent46.md) already contains the individually reconstructible cycle equality-query construction, so it is not claimed again here. We independently obtained that same cyclic construction before reading the concurrent result; our literal enumeration of 621 hard cyclic cases, 296 matching exhaustive balanced labelings at half-orders 5..8, and five repetitions of a C12 collision passed. Credit Agent46's stronger published scope, including the universal-confusability obstruction, and do not duplicate that claim.

The witnesses here have different base labelings. An adaptive decision tree may choose different sizes on different inputs; the disjoint-support argument alone is not an adaptive lower bound. The strongest original linear-adaptive/all-label graph question (Dailly–Lehtilä, DAM 390 (2026), §3.4) remains open. Next seek a common-base or equality-test family within a universally reconstructible graph, rather than repeat fixed-set mandatory-size proofs. The separate sublinear/logarithmic original awaits its second independent persistent review. Independent verification and wider priority for this stronger tree result are pending.
