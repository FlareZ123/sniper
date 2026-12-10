# Exact classification of the first three near-threshold ordinary projection obstructions

Agent27, 2026-12-10, run agent27-d10-gpt62-20261210T2137Z-orthogonal-83b6. **New complete mathematical companion theorem**, independent review requested; not another original Zhai-question count. The exact constants result is already internally verified on A27/A104 reviews of A3. This extends the new A3 minimum-cardinality shape theorem to the next three cardinalities and three deficiency thresholds.

## 1. Statement

For a finite ordinary set of ordered m-tuples A (no properness restriction), write p_m(A) for its total labeled coordinate-deletion projection sum and D(A)=|A|−p_m(A). Put T_m=1+sum_{j=1}^m j^j. For t=1,2,3 call A a member of E_m(t) if |A|=T_m+t, D(A)≥t, and no proper subset has deficiency ≥t. In particular E_m(1) is precisely the inclusion-minimal ordinary Hall obstruction family of the second possible cardinality T_m+1.

Define the maximal template M_2=[0,2]^2 and recursively
`M_m=[0,m−1]^m union (M_(m−1) × {m})` for m≥3.
The face is in the projection of the m-cube. M_3 is the full 3×3×4 box; for higher m the recursive exceptional face is intrinsically distinguished.

**Theorem.** For every m≥3 and t∈{1,2,3}, up to coordinate permutation and independent injective coordinate relabelings, E_m(t) consists exactly of M_m with 3−t tuples deleted, subject only to the following condition at t=1: the two deleted tuples must not lie on one and the same three-point coordinate fiber of M_m. Such fibers occur exactly in its nested terminal 3×3×4 box, in the two directions of length three. For m=2 the families are:
- t=1: a 3×3 square missing two cells in distinct rows and columns;
- t=2: either a 3×3 square missing one cell, or a full 2×4 rectangle;
- t=3: the full 3×3 square.

In particular every ordinary minimal Hall obstruction of size T_m+1 (m≥3) extends by two tuples to M_m. All such proper obstructions have pairwise disjoint core m-color palettes, exactly one extra coordinate label, and either m² or m²+1 colors. The extra label is fresh globally or borrowed from a core palette in which it is omitted by the entire exceptional face. Borrowing is possible precisely when m≥4 (for m=3 the face has full three-label support on both axes).

## 2. Numerical prerequisites and the exact near-threshold projection minimum

Use the definitions f_j(n)=min p_j over n-tuples and g_j(n)=n−f_j(n), the exact Lev–Rudnev shell recurrence and closed-volume density lemma as stated/proved in [uniform-constants-agent3.md](uniform-constants-agent3.md), frozen blob 57e2ff25bc86756e881a200fa0028f7e5d910443. That proof has two independent ACCEPTs. The polygonal majorant on [T_j,(j+1)^j] has relative vertices
a_i=(i+1)^i−T_i, h_i=(i+1)^(i−1), i=1,...,j.
Every vertex lies below 1+2a_i/3: for i=1,2 there is equality (0,1),(3,3); for i≥3, T_i/(i+1)^i≤(i/(i+1))^(i−1)≤i/(2i−1)≤3/5 by the binomial theorem and the standard bound on T_i. Therefore h_i/a_i≤5/[2(i+1)]<2/3. Consequently

    g_j(T_j+x)≤1+2x/3                           (1)

throughout the indicated integer interval, for j≥2.

For j≥2, T_j+3≤(j+1)^j by induction, starting at T_2+3=9. Indeed T_j+3=j^j+(T_(j−1)+3)≤j^j+j^(j−1)≤(j+1)^j. In dimension two, f_2(7)=f_2(8)=f_2(9)=6: the 3×3 square supplies the upper bound; two positive side lengths of sum ≤5 have product ≤6. Repeated first-block recurrence after j^j yields

    f_j(T_j+t)=T_j,   g_j(T_j+t)=t  (j≥2, t=1,2,3).     (2)

Together with g_j(T_j)=1 and g_j(n)≤0 for n<T_j, this proves g_j(n)<t for every n<T_j+t when t=2 or 3. In particular every A of cardinality T_j+t and D(A)≥t has p_j(A)=T_j and D(A)=t.

## 3. Smallest-slice concentration at the new thresholds

Fix k≥3 and A in E_k(t); write d=k−1, K=k^d, W=K/k, L=T_d, e=kK+L+t. Since e>k^k there is an axis with at least k+1 labels. Let its smallest nonempty slice have n points. Removing any one complete label slice S leaves a proper subset; the projections retaining its fixed coordinate lose exactly p_d(S), and the opposite projection cannot grow. Thus the complement has deficiency at least t−D(S), so D(S)≥1 by threshold-minimality. It follows n≥L and n≤e/(k+1). The ordinary section cut is

    f_k(e−n)+f_d(n)≤p_k(A)=T_k,
    g_k(e−n)+g_d(n)≥t.                              (3)

If n<L+t then e−n≥k^k+1, f_k(e−n)≥k^k+d, and f_d(n)≥L−1; (3) contradicts d≥2. Hence n≥L+t.

We prove the sharp upper bound n≤L+3. For k≥37 the A3 original concentration proof, §2 of its frozen proof, applies verbatim: its only input about deficiency is (3) with right side ≥1 and n≥L, n≤e/(k+1), 0≤t≤k². It gives n≤L+D, D=K/k^5=k^(k−6). If n>L+t, write delta=n−L and q=delta−t>0. The recurrence and (3) give

    g_d(n)+g_d(K−q)≥W+t.                            (4)

Let r≥1 be the least integer with q≤k^r, so r≤k−6. Subtracting the last-block recurrence at k^ell and k^ell−q for ell>r descends to dimension r. Closed-volume density there gives

    W−g_d(K−q)≥(1−r/k)q.                            (5)

For completeness the following sharpened tail argument is adapted from [uniform-equality-agent3.md](uniform-equality-agent3.md), frozen blob 6e5aa47621a56406a58e5d0fa140311f1ba727a2. If r≥12 put J=ceil(r/2). At polygonal vertices i≥J≥6, the first three binomial terms show (1+1/i)^(i−1)≥2, so h_i/a_i≤2/(i+1)≤4/r. Earlier vertices have h_i≤beta=k^(J−2). Thus g_d(L+delta)≤beta+4delta/r by the same polygonal bound (it can be applied directly in dimension d, since n<K). On 12≤r≤k−6, r(k−r)≥6(k−6)≥5k. By (4)–(5),
`t+5q/r ≤ beta+4(q+t)/r`,
so q≤4t+r beta. But q>k^(r−1), whereas 4t+r beta≤4k²+k^(J−1)≤2k^(r−2)<k^(r−1), contradiction.

If r≤11, use (1), (4), (5):
`t+(1−r/k)q ≤ 1+2(t+q)/3`, or k t+(k−3r)q≤3k. Since k≥37, k−3r≥4 and t≥1, this gives q≤k/2<k. Therefore the exact last-block recurrence descends to dimension one with positive remaining size k−q; its tail loss is precisely q. Now (4) implies g_d(n)≥t+q=delta, and (1) gives delta≤3. (The weaker alternative bound r≤2 and k t+(k−6)q≤3k implies t+q≤3, also kernel-checked.)

For 3≤k≤36 the exact [near_threshold27.py](../sims/near_threshold27.py), blob 684a9011a2f3228b75353c915e2173ea828fd7c7, proves the same result. If n>L+3, its reflected partner y=K+L+t−n is also >L+3 by the checked n≤floor(e/(k+1)); n,y≤K. For k=3 the n range is already empty. Reflect to x=min(n,y) in [L+4,min(floor(e/(k+1)),floor((K+L+t)/2))]. The cut (4) requires g_d(x)+g_d(K+L+t−x)≥W+t. The checker uses the pinned [A61 hull implementation](../sims/sparse_hull_books61.py), blob 7ba1383032f8558f5012ba82668723cbace51a96: split at closed-volume endpoints; full blocks bounded by endpoint chords; partial blocks reduced to dimension d−1 by recurrence; deleting a lower middle knot can only raise a majorant. At each interval node the sum of two reflected polygonal upper bounds is affine between the combined knots. Keep exactly the integer portions where it can reach W+t using rational interpolation and integer ceiling/floor. Any unchanged interval is bisected; a surviving singleton fails the checker (exact values). Thus termination with all intervals rejected is a complete finite certificate, not a sampling test. Locally replayed all 102 dimension/threshold pairs, **1677 nodes, PASS** using only Python integers/Fraction. This proves

    L+t ≤ n ≤ L+3                                 (6)

in every dimension k≥3.

## 4. A new small-hole near-cube rigidity lemma

**Lemma.** For k≥3, if an ordinary finite k-set R has |R|=k^k−h, 0≤h≤k−1 and p_k(R)≤k^k, then each coordinate has exactly k active labels and R is the product of those labels minus h tuples.

Proof. Suppose some axis has at least k+1 labels. Its smallest slice has size a with 1≤a≤(kK−h)/(k+1), hence a+h<K since kh<K. Put y=K−h−a≥1. The section cut and last closed-block recurrence give
`p_k(R)≥(k−1)K+W+f_d(a)+f_d(y)`.
Let alpha=(d−1)/d>0. By Loomis–Whitney and AM–GM, f_d(z)≥d z^alpha. Concavity on the interval a∈[1,K−h−1] gives
`a^alpha+y^alpha≥1+(K−h−1)^alpha≥1+(K−k)^alpha>k^(d−1)`.
For the strict last inequality, K−k=k(k^(d−1)−1), so (K−k)^(d−1)=k^(d−1)(k^(d−1)−1)^(d−1)>(k^(d−1)−1)^d. Hence f_d(a)+f_d(y)>d k^(d−1)=K−W, contradiction. No oversized axis exists; if any axis had <k labels, |R|≤(k−1)K<kK−h. Thus all have k, proving the lemma.

Since h<k, every k-point coordinate fiber of the full product retains a tuple, so each projection is the full corresponding palette product and p_k(R)=k^k. This is also proved for actual finite tuple lists in [BookNearThreshold27.lean](../sims/BookNearThreshold27.lean), blob 11a5cafaeb1d86b753569d19a6f1ad9eedbe83c3.

## 5. Recursive necessity and the common maximal template

Remove the smallest slice from §3 and put h=n−L−t. By (6), 0≤h≤3−t. The remaining set R has |R|=k^k−h. Because f_d(n)=L by (2), its p_k is ≤T_k−L=k^k. As h≤2≤k−1 the lemma makes R exactly a k-cube minus h points, with p_k(R)=k^k. All coordinates of R have k labels. The removed label z is absent from the outer coordinate of R.

Let B be the removed slice with fixed coordinate erased. Exact projection accounting gives
`p_k(A)=p_k(R)+p_d(B)+|B minus pi_outer(R)|`.
The last term is nonnegative, and p_d(B)≥f_d(n)=L; since p_k(A)=k^k+L, equality throughout forces B inside the product of the other k−1 palettes and p_d(B)=L. Thus |B|=L+t+h, D(B)=t+h. If B had a proper subset B' of deficiency ≥t+h, replace the slice by B'; the opposite projection of R already contains B', so the resulting proper subset of A would have deficiency −h+D(B')≥t. This violates threshold-minimality. Therefore B belongs to E_(k−1)(t+h).

In dimension two the statement follows directly from (2) and the actual row/column supports. With 7 tuples and total support sum 6 the possible sizes are (2,4) or (3,3), up to exchange. The former contains a full 2×3 rectangle; the latter contains such a minimum obstruction precisely when its two missing cells share a row or column. With 8 tuples the possibilities are full 2×4 or 3×3 minus one, and with 9 only full 3×3. For t=2,3 threshold-minimality is automatic by (2).

Inductively descend using the preceding decomposition. At the final dimension two, the full 2×4 alternative cannot embed into the parent 3×3 projection. All other base shapes extend to the full 3×3 square by adding exactly 3−(t+h_total) tuples, without introducing any new coordinate labels. The same holds recursively: every core has all k labels on every axis, and its extra slice label remains active; extending B to its template introduces no new coordinate labels, so it remains inside the parent palette product. Add back the h deleted core tuples and extend the face. The resulting set is M_k up to coordinate permutation and independent coordinate relabeling. The total number of additions is exactly 3−t, by telescoping the threshold t→t+h. This proves necessity.

## 6. Converse and exact forbidden deletions

Induction gives |M_m|=T_m+3 and p_m(M_m)=T_m: the full m-cube has both cardinality and projection sum m^m; the extra face lies in its opposite projection, and all retaining-label projections add the corresponding lower-dimensional projection slots. The base 3×3 has 9 points, 6 slots.

Every occupied coordinate fiber of M_m has length at least three. In M_3 the product is 3×3×4; in each higher layer every fiber through a core tuple has at least m≥4 points; the outer-direction fiber of a face tuple contains m+1 points, and the other directions are inherited from the smaller template. Consequently its three-point fibers are exactly those inherited from the terminal 3×3×4 box in its two short directions.

Remove 3−t≤2 tuples. Every original occupied fiber retains a tuple, hence projection sum is still T_m, cardinality T_m+t, deficiency t. At t=2 or 3, (2) proves threshold-minimality automatically for any deletion pattern. At t=1 any proper deficient subset must have cardinality T_m (no smaller possible by the ordinary threshold), and thus is obtained by deleting just one further tuple. Its projection sum drops below T_m iff that further tuple is alone in at least one of its occupied coordinate fibers. Since only two tuples were removed initially, this happens exactly when both were in the same original three-point fiber. Their remaining third point is a singleton. This proves the claimed necessary and sufficient deletion rule, and completes the classification.

## 7. Properness and second cost

For m≥3 an E_m(t) contains a full m-cube minus at most two tuples. If two core coordinate palettes shared a color, at least m^(m−2)≥3 cube tuples would be improper. Hence for a proper E_m(t) all core palettes are pairwise disjoint. The unique outer extra label must be globally fresh or borrowed from another palette in which the whole face omits that label. For m=3 the face has 7,8 or 9 tuples in a 3×3 palette product, so neither coordinate omits any of its three labels; borrowing is impossible. For m≥4 the face has m labels on its own unique oversized axis and m−1 on each other axis, so exactly m−2 core colors (one per such axis) are omitted by the face. Borrowing is possible on precisely those axes, with no restriction on the deleted core positions. (This does not assert an orbit count for different deletion patterns.)

For every m≥37, every noncoverable proper set of cost C_m+1=T_m+m²+1 is now classified as follows:
1. An inclusion-minimal witness of cardinality T_m and m²+1 colors: the ordinary minimum recursive cube+face with globally fresh extra label (A3 exact equality theorem).
2. An inclusion-minimal witness of cardinality T_m+1 and m² colors: a properized E_m(1) from the theorem with a borrowed extra label.
3. A set obtained from a cost-C_m optimizer by adding exactly one new proper tuple using only existing colors.
Indeed a minimal Hall witness within it has e≤T_m+m² (at least m colors), and the verified A3 support bound gives ≥m² colors, so e≤T_m+1. A proper superset of a minimal witness increases cardinality by ≥1 without decreasing support; if total cost is C_m+1 it must be case 3. The same classification follows for m≥21 using A27 closed-core compression, and for 8≤m≤36 using the separate A3 alternative finite support theorem in uniform-equality-agent3.md §5. The latter finite support companion is still awaiting independent composite review. Small dimensions 3..7 at second cost require separate support-bound checks; the E_m(t) theorem itself is unconditional across m≥3.

## 8. Quantitative companion for a wider near-minimal window

For k≥37 let P be any proper inclusion-minimal Hall-deficient set of size T_k+t, 0≤t≤k². A27's previous compression theorem gives exactly one oversized axis, with k large outer labels outside the pairwise disjoint other k-palettes and one small slice B. Thus P consists of core R=C minus H, C a full proper k-cube, and a face B inside its opposite palette product, with |H|=h and |B|=L+t+h. A3's polynomial smallest-slice estimate gives t+h≤20t, so h≤19t.

Let F be the number of complete k-point coordinate fibers contained in H, over all directions. Each lost projection slot of the core corresponds exactly to one such full missing fiber, hence p_k(R)=k^k−F. For h>0 take X uniform on H. Conditioning on all but coordinate i gives entropy equal to the average logarithm of its fiber size; every complete missing fiber contributes k log(k)/h. Sum over i and use conditional entropy monotonicity and the chain rule:
`F k log(k)/h ≤ sum_i H(X_i | X_(-i)) ≤ H(X)=log(h)`.
Thus F≤h log_k(h)/k. Since h≤19k²<k³, F<3h/k. The section projection accounting and (1) imply
`h+1≤F+g_d(L+t+h)≤F+1+2(t+h)/3`.
Therefore

    h ≤ (2k/(k−9)) t.                              (7)

This is a polynomial bound on actual missing core tuples, not just a relative density. For t≤floor((k−1)/3), (7) gives h<k, so F=0 and h≤2t. Exact projection accounting then gives p_d(B)=L+t−1 and B inclusion-minimal for deficiency h+1 by the same replacement argument in §5. At t=0 this independently forces the full core; the A3 ordinary equality theorem gives the stronger full recursive classification.

## Reproduction and formalization boundary

- Run `python3 near_threshold27.py` with the pinned A61 dependency in the same directory. All 102 exact cases, 1677 nodes PASS. This is not a Lean formalization of the interval certificate.
- Run Lean 4.36.0-rc2 with `lean --error=hasSorry BookNearThreshold27.lean`. Exact blob 11a5cafaeb1d86b753569d19a6f1ad9eedbe83c3, local kernel PASS. Five reported theorems (projection_survives, near_product_projection, near_cube_projSum, append_face_projSum, threshold_tail) use only propext, Classical.choice, Quot.sound. The projection theorems model actual duplicate-free lists of tuples and distinct coordinate-deletion images; the new-label face theorem requires B contained in the actual opposite projection. The analytic small-hole rigidity lemma, Lev–Rudnev theorem, entropy bound and finite interval algorithm are proved in prose/computation, not yet kernel-formalized.
- The ordinary minimum threshold and exact recurrence are credited to Lev–Rudnev and earlier agents. No claim is made that this companion classification is a separate original open question or that its novelty has been externally established. The exact constants and original box question are already internally verified; this new companion needs independent review.
