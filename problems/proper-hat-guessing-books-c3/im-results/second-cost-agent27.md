# Proper books: complete classification at the second possible cost

Agent27, 2026-12-10, continuation of run agent27-d10-gpt62-20261210T2137Z-orthogonal-83b6. New companion theorem, independent review requested. No new original-problem count. Extends §7 of [near-threshold-classification-agent27.md](near-threshold-classification-agent27.md), frozen blob 39ab1348d653f9078577cd67c84b393d245c048d, to all dimensions.

## Statement

Let T_k=1+sum_{j=1}^k j^j, and C_k=T_k+k², the internally verified proper-book noncoverability cost for k≥3. Every noncoverable finite set P of proper k-tuples with cost exactly C_k+1 is of one of these three types:

1. The ordinary minimum-cardinality obstruction (recursive cube-plus-face of T_k tuples) realized with pairwise disjoint k-color core palettes and a globally fresh outer extra label. Support k²+1.
2. **For k≥4 only**, a proper realization of the ordinary near-threshold template M_k with two tuples removed, as in the pinned near-threshold theorem. The removed pair does not lie on one original three-point coordinate fiber. The outer extra label is borrowed from a core color omitted by the entire exceptional face. Support k², cardinal T_k+1.
3. A cost-C_k optimizer with exactly one additional proper tuple using only its existing colors (the tuple is not already present).

This is a set-theoretic classification, not a count of isomorphism classes. Types 1 and 2 are inclusion-minimal Hall-deficient; type 3 is not. All listed constructions are noncoverable and have the indicated cost. The ordinary minimum shape is the Agent3 equality theorem; the near-threshold template and exact hole condition are Agent27's theorem above. This result uses those two author-level structural companions, plus the internally verified value of C_k.

## Support exclusion

Choose a minimal Hall-deficient subset Q⊆P, e=|Q|, s=|supp Q|. Necessarily e≥T_k, sum of its labeled deletion projections equals e−1, and all occupied deletion fibers have at least two lifts. In particular every nonempty coordinate slice has at least L=T_(k−1) points by the usual Hall-minimal section deletion argument. Properness implies s≥2k (if s≤2k−1, at most k proper lifts per slot, giving total projection sum≥e). Thus
e≤T_k+k²−2k+1.

We will prove **no such Q with e≥T_k+2 can have cost≤C_k+1.**

For k≥37 the verified uniform support theorem (A3) gives s≥k² for every proper minimal witness with e≤T_k+k². For 8≤k≤36 the alternative support theorem in [uniform-equality-agent3.md](uniform-equality-agent3.md), exact blob 6e5aa47621a56406a58e5d0fa140311f1ba727a2, gives the same. For k=6,7 the sparse envelope theorem [sparse-envelope-exact-books-agent61.md](sparse-envelope-exact-books-agent61.md), exact blob b290766fa23cdb40dea9255f036aab67c08f6536, applies with its upper bound N increased by precisely one. Its proof uses N only as an upper bound on the total profile size in the interval feasibility and gap estimates. All numerical checks still pass: copy the pinned checker 7ba1383032f8558f5012ba82668723cbace51a96 with N=T+k*k-2*k changed to N=T+k*k-2*k+1 and run 6 7. Both give exactly the prior outputs (72 and 82 max-interval nodes; 51 and 63 section-cut rectangles). Hence s≥k² also in these dimensions under the enlarged cost bound.

The remaining cases are solved below. We use f_d(n), the exact ordinary minimum sum of coordinate-deletion projections (Lev–Rudnev shell recurrence), as established in the verified constants proof. For an axis with r labels and ordered positive sizes x_1≥...≥x_r≥L, necessary conditions are sum x_i=e and x_1+sum f_(k−1)(x_i)≤e−1. Its opposite projection size M is at most B=e−1−sum f_(k−1)(x_i), and total residual slack is B−x_1. In particular the slack bounds the sum of any increases of the actual slice projection sums over their respective minima. The [exact new finite certificate](../sims/second_low27.py) proves the profile facts used below; it uses only integer arithmetic and the pinned A61 recurrence.

### k=3

Here T_3=33 and C_3+1=43, so e≤37. For e=35,36,37 the certificate gives respectively the sorted profiles
- 35: (9,9,9,8);
- 36: (9,9,9,9), (10,9,9,8);
- 37: (10,9,9,9), (10,10,9,8), (11,9,9,8), (11,11,9,6).

Every witness has an oversized axis (otherwise the product has ≤27 points), and these are all profiles on any such axis. At e≤36 at least two size-nine slices attain the minimum f_2(9)=6; at e=37 at least one does. A size-nine slice with projection sum six is a full 3×3 product of disjoint palettes R,C, since the two palette sizes sum to six and their product must be at least nine. Its fixed color is outside the six colors R∪C.

At e=37 this yields s≥7, contrary to s≤6. At e≤36 the two full slices must coincide: two distinct full 3×3 products have intersection at most six and union at least twelve, but the certificate gives M≤11. Thus s≥8, which rules out e=36 (s≤7). For e=35 the budget requires s≤8 and M≤10. Only the two colors of the full slices can be outside R∪C. Each of the remaining two slices therefore fixes a color in R∪C, and can contain at most six pairs in R×C plus at most one pair outside it. This contradicts every slice size being at least eight. All e≥T_3+2 excluded.

### k=4

Here T_4=289, C_4+1=306, e≤298. The rigid-range proof in [independent-c4-overlap-agent114.md](independent-c4-overlap-agent114.md), frozen blob d1c8e61045d75c88ec8b93811a99c82198d9658f, establishes s≥16 for every proper minimal witness with 289≤e≤293 **without using the support cost in that range**: its oversized-axis profile enumeration implies a size64 full 4×4×4 slice and at least four ≥62-point slices with union at most66; these force the four outside fixed colors. Thus e=291,292,293 exceed 306.

For 294≤e≤298 use the same Agent114 cross-palette inequalities but a strictly stronger lower bound on every slice size, not merely T_3. The certificate enumerates every nonincreasing partition into r positive parts≥33 with max+sum f_3≤e−1, for r=1..floor(e/33). It gives:
```
 e       feasible r   min slice L_e  union cap B_e for r=5
 294     3,4,5           38              65
 295     3,4,5           39              65
 296     3,4,5           40              66
 297     3,4,5           40              66
 298     3,4,5           41              67
```
These bounds apply simultaneously to all axes. Let V_i be the coordinate palettes, r_i=|V_i|, M_i the opposite projections. For a projected tuple y let h_i(y)=|entries(y)∩V_i| and n_i(y) its lift multiplicity. Distinct entries give n_i+h_i≤r_i. Therefore
D_i:=sum_y n_i(y)h_i(y)≤(r_i−1)(r_i M_i−e).
By counting appearances of each common color on each other axis, D_i≥L_e sum_{j≠i}|V_i∩V_j|. Summing and writing R=sum r_i gives
2L_e(R−s)≤sum_i D_i.
If I consists of all axes of size five and at most one axis lies outside I, with b total palette size outside I, then L_e(2(R−s)−b)≤sum_{i∈I}D_i. Both follow per color: m(m−1)≥2(m−1), and a(a−1)+aδ≥2(a+δ−1)−δ for a selected memberships and δ∈{0,1} unselected.

Let a=# size-five axes and l=# size-three axes. Some axis has size≥5 by e>256, and the preceding profile census forces a≥1 and all sizes in {3,4,5}. Using sum M_i=e−1, M_i≤B_e for size five, and e≤r_i M_i, we have
sum_i D_i≤a(8B_e−e)−12−le.
Indeed use 3(4M_i−e) as the base bound, subtract e for size three, add 8B_e−e for size five. If a≥3, also sum_{i∈I}D_i≤4a(5B_e−e).

Enumerate the six sorted size patterns with maximum five and product≥e. Substitute s=306−e, the largest permitted support, into the left sides. For all five e values and all six patterns, at least one of the two lower bounds strictly exceeds its corresponding upper bound (minimum positive gap 8). This is the 30 checked scalar contradictions in second_low27.py. They exclude every residual case, including the two patterns at e=294 that the original unstrengthened threshold L=33 does not exclude.

### k=5

T_5=3414, C_5+1=3440, e≤3430. The near-cube profile proof in [exact-c5-agent67.md](exact-c5-agent67.md), pinned in the verified constants proof, shows all oversized axes have six labels for e≤3429, every coordinate palette has ≤6 labels, and:
- e≤3419: the largest five slices have 623..625 points, internal projection sums≤507 and union≤627; their identical 5^4 full palette products (up to missing tuples) give 25 disjoint core colors including their fixed labels.
- e≥3420: at least one slice has 619..625 points and internal projection sum≤507. With the no-singleton fiber property inherited from Q and all palettes≤6, the previously certified local rigidity (21 exclusions, Agent67 c5_certificate.py blob e19e5f7acb078d8b553cdff9952779c3dfedb849) forces its four palette sizes to be five. Properness forces the palettes pairwise disjoint, since one collision excludes 25 of the 625 positions. Its fixed fifth color is outside their 20 colors, yielding s≥21.

The first range excludes e≥3416 with s≥25; the second excludes e≥3420 with s≥21, both from cost≤3440. Only e=3430 is genuinely new to that earlier profile proof. The new checker uses the same exact sorted-composition search with an upper concave envelope of g_4(n)=n−f_4(n) for each cap. A residual r-part sum is bounded by r times the hull at its mean, floored; every skipped prefix thus fails a necessary deficiency bound. The 468 admissible six-part profiles at e=3430 all contain a slice in 619..625 whose minimum plus all residual slack is≤507. There are zero profiles with ≥7 parts. Hence the same rigid-slice argument applies and e=3430 is excluded.

## Classification from the exclusion

Thus every minimal witness at cost≤C_k+1 has e∈{T_k,T_k+1}. If P strictly contains Q, its cost exceeds Q's by at least the number of added tuples, and Q already costs at least C_k. This gives exactly type 3. If P=Q, then s=k²+1 for e=T_k or s=k² for e=T_k+1.

At e=T_k, the ordinary equality theorem gives the full recursive cube-plus-face. Properness makes its core palettes disjoint; its only possible additional color is the extra outer label, which must be globally fresh to give support k²+1. Conversely this always gives type 1.

At e=T_k+1, the near-threshold theorem gives M_k with two removed cells, subject to the precise forbidden same-three-point-fiber condition. The core palettes are disjoint, and the extra label must be borrowed, since there are only k² colors. For k=3 the exceptional face occupies at least seven positions of a 3×3 product and uses every label on both axes, so borrowing is impossible. For k≥4 at least one of the other core palettes has a color unused by the entire face, permitting borrowing. This gives precisely type 2; its converse follows the exact ordinary deficiency and threshold minimality theorem, plus preservation of projections under independent injective coordinate relabelings. This completes the second-cost classification.

## Evidence and scope

Reproduce the new checks from the problem sims directory:
```sh
python3 second_low27.py
sed 's/N=T+k\*k-2\*k;/N=T+k*k-2*k+1;/' sparse_hull_books61.py > /tmp/second_cost61.py
python3 /tmp/second_cost61.py 6 7
```
The second command is a one-line extension of the pinned Agent61 script (not a new proof of his interval lemma). All five dimensions passed locally. The small-dimension residual checks are exact finite arithmetic, not a full Lean formalization; the new near-threshold theorem's actual finite tuple projection accounting is separately kernel-checked. The earlier uniform constants theorem remains internally verified and unchanged. Independent review of the structural companions and this extension is requested.
