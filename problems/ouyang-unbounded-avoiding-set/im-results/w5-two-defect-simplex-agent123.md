# W5: two interior defects, assignment-order geometry and global skeleton obstruction

Agent 123, issue #5360, 2026-12-15. **Author-level analytic and exact finite-order theorem; independent review requested.** This is a new size-independent restriction on universal-lattice witnesses, not a resolution of W5 or a finite-group order bound.

## Results

In the notation of [A54's global incidence theorem](w5-tight-facet-helly-agent54.md) and [A68's clean-facet theorem](w5-clean-facet-agent68.md), write d2,d3 for the pair/triple incidence gaps, M for missing pair incidences, X=e2-15, Y=e3-36, Z=e4-81, W=3X+2Y+Z, Q=sum_F(C_F-A_F). Let r be the number of failed 2-by-2 rectangle identities of the matrix of occupied facet minima. Then
\[
r\in\{0,4,6,7,8,9\},\quad
l_r=(9,4,3,2,1,0)\text{ respectively},
\]
\[
\boxed{d_2\ge2r,\quad 4d_2+3d_3\ge8r+6l_r,\quad
16d_2+18Q\ge32r+36l_r.}
\]
The two new inequalities follow from a local two-defect theorem for every ordinary outer simplex, including appropriate cells of nonadditive minima. These imply, using the inherited defect-20 and facet-tree bounds,
\[
\boxed{p\ge622,\qquad e_6\ge378+(n-p).}
\]
The preceding bounds were 617 and 375+(n-p). The scalar implications are kernel checked in the companion Lean file.

Independently of the defect-20 census, perfect pair sharing (M=0) forces d2=X=0. Neither d2=1 nor d2=2 is possible. On the d2=0 branch, the symmetric triangle truncation parameter h of A68 satisfies h>=3, and
\[
\boxed{p\ge1332,\qquad e_6\ge800+(n-p).}
\]
This latter branch bound uses the whole triangular/facet boundary skeleton, rather than a bounded local-animal census.

## 1. Premises and coordinate convention

Use the [universal lattice](universal-rank-four-w5-agent83.md), with six labels S={a,b,c,d,e,f} and sole affine relation 2a+2b+c=2d+2e+f. Negate occupied coordinates as in A68, so left V and rights V+S use minimum exposing normals. For an inclusion-minimal positive witness, [A83's minimality lemma](w5-lift-rigidity-agent83.md) and [A64's exposed-face lemma](w5-exposed-face-bound-agent64.md) give score one, at most one global private right per left point, private endpoints of every degree-two right, and hypergraphic sparsity: for any nonempty R subset V, at most |R|-1 global nonprivate rights have their entire left neighborhood in R. Every occupied exposed face and each nonempty coset of its label difference lattice has positive local score, unique private rights per point, and full global neighborhoods for its local rights. In particular every exposed simplex (or such coset) has at least one local degree-two right of every pair support.

An ordinary outer tetrahedron means the occupied minimum face F lies in a translated homothetic simplex of its four labels, and its four ordinary triangles are precisely the intersections with the four adjacent occupied facet normals whenever nonempty. Use affine label coordinates c_i>=0 with sum L on its left simplex and sum L+1 on its rights; L>0. A right of actual degree two is *off-edge* if its two predecessors are not on the corresponding outer label edge, equivalently it has at least three positive coordinates. A right of actual degree three is *off-triangle* if it has all four coordinates positive. Write b2(F),b3(F) for these counts.

We use A68's good-triangle classification (section 2 of the clean-facet theorem): a nonempty ordinary triangle with all local pair rights on corresponding outer edges has, in integer label coordinates, the canonical truncation
\[
C_T=\{c_i\ge0:\ \sum_{i\in T}c_i=L,\ c_i\le b_i\},\qquad
b_i+b_j\ge L+1,\quad 1\le b_i\le L.
\]
Every edge is a single nontrivial consecutive chain; the near-vertex offsets eta_i=L-b_i agree on the two incident edges. No saturation of physical difference lattices is needed: in any one difference-lattice coset the fractional parts of each coordinate are constant. If each pair support has a right on its outer edge within the coset, each coordinate is zero at some point of the coset, so all coordinates and L are integral, and all such cosets coincide. We will also use this observation when one pair support is exceptional: in a tetrahedron each coordinate still vanishes on a nonexceptional edge within every nonempty coset.

## 2. A one-support defect cannot change a triangle with canonical boundary

**Lemma.** Let an occupied triangle have integer affine coordinates of sum L and exactly the boundary of the canonical C_T above. Suppose at most one pair support J={i,j} is permitted for its off-edge degree-two rights. With private uniqueness, the entire triangle equals C_T.

Let k be the third label and slice by t=c_k. Write A_t for occupied indices u=c_i in [0,L-t]. For any occupied run [a,b] of row t-1, the candidate interval in row t is [max(0,a-1),min(L-t,b)]. Two consecutive indices of this interval share a right with the preceding-row predecessor present. If exactly one current bit were occupied, this would be an off-edge degree-two right whose support contains k, forbidden. Thus the whole candidate interval is present or absent.

Moreover a proper run (not the whole preceding row) must propagate. At its endpoint with an absent same-row neighbor toward the interior of the index interval, the corresponding horizontal right has both horizontal coordinates positive. Its other possible predecessor in the preceding layer cannot be occupied, since that would give forbidden degree two with support containing k; at height zero no such predecessor exists. The horizontal right is therefore private. Private uniqueness forces the upward right nonprivate, so some bit of the candidate interval is occupied, hence all of it.

The bottom row is exactly [L-b_j,b_i]. Inductively the canonical row [max(0,L-t-b_j),min(b_i,L-t)] is occupied for t<=b_k: the preceding run containing the canonical row propagates if proper. If it is the entire row, the two boundary bits there were occupied, which by the prescribed cap boundary implies they remain occupied at the next height t<=b_k. They force the full candidate row. This establishes inclusion of C_T.

For the converse, a point with c_j>b_j and c_i>0 lies in a proper run: a full row would already occupy a forbidden boundary point c_i=0. Propagate its index u to u-1 in the next row, preserving c_j. Repeating reaches c_i=0 with c_j>b_j, impossible. A point with c_i>b_i is excluded by the symmetric propagation keeping c_i fixed and reducing c_j to zero. Any point at t>b_k lies in a proper run because both boundary bits are absent; propagating with one horizontal coordinate fixed reaches a forbidden boundary point. Thus no coordinate exceeds its cap. This proves the lemma, including an arbitrary number of exceptional rights of the one support, not just a single numerical defect.

## 3. Every ordinary tetrahedron needs two defects

**Theorem.** For every ordinary occupied outer tetrahedron, b2(F)+b3(F)>=2.

Assume the sum is at most one. If b2=0, all six ordinary edges have pair rights, and each of the four triangles is nonempty and good. If b2=1, write J for the exceptional support; all other five edges have rights on them, so all four ordinary triangles are nonempty. The two triangles containing J each have a pair right of support J, by relative exposure. The exceptional right can belong to at most one of them (otherwise it is on J). Hence J also has an on-edge right. At most one ordinary triangle is not good.

The fractional-coordinate observation of section 1 applies to the whole tetrahedron, even with one exceptional pair: for every coordinate there is a nonexceptional pair not containing that label, and such a pair has a right on its edge in every coset. Thus the whole F uses integer label coordinates. In the case of one bad triangle, the other three are good. Every edge occurs in a good triangle and is a single chain. The good triangles identify the near-vertex offset on every incident edge: at a vertex of the bad triangle the two good triangles there link both its bad-triangle edges to the edge going to the fourth vertex, and at that fourth vertex all three triangles are good. Thus all four triangular boundaries agree with the same four caps b_i. The one bad triangle has the prescribed canonical boundary and just one allowed off-edge pair support, so section 2 proves it is also canonical. In both cases the entire boundary of F agrees with
\[
C=\{c\in\mathbb Z_{\ge0}^4:\ \sum c_i=L,\ c_i\le b_i\},
\qquad b_i+b_j\ge L+1.
\]

There is a coordinate i such that any exceptional interior right lacks predecessor label i. Indeed if b2=1,b3=0 choose i outside the exceptional pair; if b2=0,b3=1 choose the missing label of the exceptional triple; with no exceptions choose any i. Slice by c_i=t. The canonical slice at t=0 is known occupied. Two adjacent canonical points in a positive slice (a unit transfer among the other three coordinates) have a common right within all caps and a canonical predecessor at height t-1, occupied by induction. This right has at least three positive coordinates. If one of the two current points is occupied, degree two would be an exception containing i, impossible. If it has four positive coordinates, degree three would also be an exception containing i, impossible. Thus every possible predecessor is occupied, so the two current bits agree. The capped composition graph of the slice is connected by unit transfers (transfer from an excessive coordinate to a deficient one relative to any target). Each slice t<=b_i has a point on another coordinate-zero boundary: two of the remaining caps sum to at least L+1. Therefore the entire canonical slice is occupied. This proves C subset F.

We now give an extra-exclusion argument which does not require the exceptional triple to be absent. Whenever C subset F, and all off-edge degree-two rights have at most one permitted support J, in fact F=C. Fix a coordinate k with b_k<L. At height t=b_k+1, any extra occupied point is interior (the boundary is fixed). If this slice is nonempty choose a label j!=k with {j,k}!=J. Among the three same-slice labels, take a linear functional uniquely minimizing on j and choose a minimizing occupied point u in that slice. The right u+e_j has just one same-slice predecessor. Its preceding-slice predecessor (subtract e_k) lies in C: k-coordinate b_k and all other coordinates sum to L-b_k=eta_k, less than each other cap because b_l+b_k>=L+1. So the right has degree two of support {j,k}!=J, off-edge, impossible. At a later height with preceding slice empty, choose two of the three same-slice labels whose pair differs from J, and a functional minimized on precisely those two. At a minimizing occupied point the two corresponding rights have no other possible predecessor except the other chosen label, because the preceding slice is empty. Off-edge degree two of this support is forbidden, so both rights are private, impossible. Induction excludes all heights above b_k. For no permitted pair use any dummy J in the same argument. Apply to each k.

Thus F=C. A right within the caps of sum L+1 has at least two positive coordinates and all possible predecessors in C; a right outside the caps has at most one predecessor in C. By inclusion-exclusion (two coordinates cannot exceed caps),
\[
s_F=|C|-m_C=-\binom{L+3}{2}+\sum_i\binom{\eta_i+2}{2}<0.
\]
For the last inequality put D=L-1, g(x)=(x+1)(x+2)/2. Pair constraints give eta_i+eta_j<=D. If max eta<=D/2, sum g<=4g(D/2); otherwise write the maximum as v>D/2 and bound the sum by g(v)+3g(D-v), a convex quadratic on [D/2,D]. Both endpoints are at most 4g(D/2). Subtraction gives s_F<=-D/2-2. This contradicts positive local score. The two-defect theorem is established. In the clean case it says in particular that at least two distinct missing-label types of interior triple right are necessary.

## 4. Ordinary simplex cells for arbitrary support minima

Write positive and negative palettes as a_i,b_j, weights alpha=beta=(2,2,1). As in A68, use affine forms ell_ij=lambda_i/alpha_i+mu_j/beta_j and occupied minima m_ij. A cell (i,j) is *universally low* if for all k,l,
\[
m_{ij}+m_{kl}\le m_{il}+m_{kj}.
\]
On its outer equality, gauge p_i=0,q_j=m_ij in weighted coordinates p=lambda/alpha,q=mu/beta. The other coordinates have lower bounds p_k>=m_kj-m_ij, q_l>=m_il. All remaining inequalities p_k+q_l>=m_kl follow from universally-low. Subtract these lower bounds. The weighted coordinate total is constant, giving an ordinary translated homothetic tetrahedron of the four remaining labels. Its scale is positive: the occupied facet contains a pair chain. The four adjacent cell normals expose its four ordinary triangles by vanishing one of the shifted coordinates. An interior point of one of these ordinary triangles has exactly two active cells, this cell and its adjacent cell: a nonadjacent equality would require two shifted coordinates zero. This statement remains true if other rectangle inequalities are equalities.

To count such cells, let E_1,E_2,E_3 and O_1,O_2,O_3 be the three even and three odd permutation sums of m. Their totals agree, since each matrix entry occurs once in each parity class. Permutations differing by a transposition form K_{3,3}; every edge corresponds to one rectangle, the difference of its two permutation sums is the rectangle discrepancy, and its one unchanged cell identifies the edge bijectively with a matrix cell. A cell corresponding to (E_i,O_j) is high in a failed rectangle iff one of these two permutations has a strictly smaller neighbor other than the other endpoint. Consequently it is universally low iff
\[
E_i\le O_k\ (k\ne j),\qquad O_j\le E_k\ (k\ne i).
\]
The number r of failed rectangles is the number of unequal cross comparisons.

Here is a complete finite order-type check, not a discretization of the real entries. Assign the six permutation sums increasing ranks 0 through at most 5 (ties share a rank); sort within each parity. For each of the 56 possible nondecreasing triples on ranks 0..5, pair it with each of the 56 others. For each cut between consecutive ranks j,j+1, let c_j=#E ranks above j minus #O ranks above j. Equality of parity sums implies the positive real gaps between ranks have weighted sum zero with coefficients c_j. Thus either all c_j=0, or they include both signs. (For unused ranks subdivide a positive gap arbitrarily; cuts outside used ranks have coefficient zero.) Retain exactly these patterns and count r and low cells by the preceding comparisons. The exact stdlib checker [w5_low_cells123.py](../sims/w5_low_cells123.py) finds:
 
| r | retained rank patterns | minimum low cells |
|---:|---:|---:|
|0|6|9|
|4|30|4|
|6|60|3|
|7|200|2|
|8|180|1|
|9|420|0|

There are 896 retained patterns. The proof of coverage uses only real order and equal sums; no range assumption on m. The rank check may retain more patterns than matrices, which is safe for the lower bound. Let L_low be the actual number of low cells and l_r the listed minimum.

## 5. Charging defects across all low cells

For each pair J, let f_J count its fully shared global pair rights, and m(v) the number of containing facets in which a right v appears. A same-palette pair has three containing cells; a cross-palette pair has four cells in a rectangle. All facets have at least one right per pair support. A54's exact accounting is d2=S2+M where S2=sum_same(r_J-1), M=sum_v(m_J-m(v)). Thus the same-palette contribution is r_J-1+sum(3-m), and the cross contribution is sum(4-m).

For a failed rectangle, the two lower-sum diagonal cells cannot have a common occupied point (their equalities would force the higher diagonal sum too small). Every right appearing in three cells appears in both higher cells and one lower cell. In a universally low simplex cell these adjacent higher cells expose the ordinary edge of this pair. Hence a right in a low cell is off-edge only if it has m<=2, and such a right can occur in at most one of the two low cells of its rectangle. Let k be the number of those rights counted as off-edge among globally low cells. The missing-incidence cost for this support is at least r_J+k>=2+k: each right misses at least one, each of the k misses at least two, and covering all four cells needs at least two rights. Thus charge its low off-edge incidences with the missing cost *minus two*. In particular M>=2r.

For a nonfailed rectangle, the additive identity on that rectangle makes any right present in a diagonal pair present in all four (all minima inequalities and equality of the diagonal sums), so a nonshared right has m<=2. A fully shared right is on the ordinary edge in any low cell. Therefore its off-edge incidence cost is at most sum(4-m). For a same-palette support, full sharing also places a right on the ordinary edge in any low cell. If f_J>=1, r_J-1 pays one extra unit per nonshared right, and 1+(3-m)>=m for m<=2, covering all such incidences. If f_J=0, the same count loses at most one unit for the entire support; its total contribution is at least 3, since r_J>=2 and each m<=2. Write g for the number of same-palette supports with f_J=0. In total
\[
2r+3g\le d_2,\qquad
\sum_{\text{low }F}b_2(F)\le d_2-2r+g.
\]
A degree-three right off its ordinary triangle in a low cell cannot appear in the other cell containing its exact triple support, because their intersection is that ordinary triangle. Therefore its missing incidence pays for it, without duplication. Pure-palette degree-three rights are not local to a tetrahedron. We obtain sum_low b3<=d3. By section 3,
\[
2 L_{\rm low}\le d_3+d_2-2r+g.
\]
This proves the first defect charge of the theorem.

For the second, call an ordinary triangle good if nonempty with all pair rights on their outer edges. Let G_F count good triangles of a low cell. If b2(F)<=2 no ordinary triangle can be empty, because its three pair supports would all need distinct off-edge rights in F. Each nonempty nongood triangle requires at least one distinct off-edge right, since an off-edge right lies in at most one ordinary triangle. Thus G_F>=4-b2(F) in this range. If b2(F)>=3 use G_F>=0. In every case 3G_F+4b2(F)>=12.

A good triangle has a nonprivate left point strictly in its relative interior. Indeed for its canonical caps its score is sum eta_i-L+1 (the same inclusion-exclusion in dimension two). Positivity implies sum eta_i>=L, and pair constraints eta_i+eta_j<=L-1 imply L>=3. If some b_i=1 the other two caps equal L, giving score zero, so every b_i>=2. Also sum b_i>=3(L+1)/2>=L+3. There exists an integer composition of L with 1<=c_i<b_i for all three coordinates; all its three rights are within caps and nonprivate. It is an interior point of the ordinary triangle. It cannot be locally private in both containing occupied tetrahedra, because global uniqueness would make those private rights identical, with their label in the common triangle, contradicting nonprivacy there. Distinct good triangle slots, except the two descriptions of the same adjacent-cell pair, have distinct chosen points: each interior point has exactly those two active cells by section 4. Hence sum_low G_F<=2 sum_F q_F<=2Q, where q_F counts locally nonprivate left points and Q=sum(q_F+3(s_F-1)). Summing gives
\[
12L_{\rm low}\le 6Q+4(d_2-2r+g).
\]
Eliminate g using 3g<=d2-2r and replace L_low by l_r; this yields the boxed linear inequalities. In the additive case alone these read 4d2+3d3>=54 and 16d2+18Q>=324.

## 6. Perfect sharing and the first positive pair gaps

If M=0 all rectangle identities hold, so the outer region is homothetic to conv(S), by A68. Every pair is fully shared and every mixed triangle is good. All edges are single chains and the near-vertex offsets eta_i agree globally: at a fixed vertex the graph on its five incident edges joining two through a mixed triangle is K5 minus the one pure-palette adjacency, hence connected. Coordinate integrality follows from the coset observation. Every cross-palette chain has length one. Otherwise an interior chain point has both edge directions nonprivate, and each of the other four labels extends the pair to a good mixed triangle, in which its right is within caps and nonprivate. It would have no global private right, though a degree-two right has it as an endpoint. This contradicts minimality. The cross-edge lengths L-eta_i-eta_j=1 force constant offsets on each palette. The two same-palette chain lengths sum to two and are positive, so each equals one. Hence all fifteen pair counts are one: X=S2=d2=0. The converse follows from nonnegativity.

For d2<=2, minima are additive by d2>=2r. If there is a nonshared cross right it misses at least two incidences. For a same-palette nonshared right with f_J>=1, one unit of excess plus its missing incidences costs at least two; without full sharing the cost is at least three. Thus d2=1 is impossible. At d2=2>0 the only possibilities are one nonshared cross right with m=2, or one nonshared same-palette right with m=2 and r_J=2 (one shared); all other rights are fully shared. Every outer edge is nonempty, and at most one mixed triangle is not good, namely the intersection of the two cells containing the one nonshared right. Those cells must be adjacent for either support (diagonal cross sharing forces all four). Every edge belongs to a good triangle, and the graph on incident edges just described remains connected after deleting one adjacency, so the good triangles identify a consistent cap offset at every vertex. The one potentially bad triangle has canonical boundary. In each of its cosets its two nonexceptional pair supports force two coordinate fractional parts zero, and L is integral from the good triangles, so its third coordinate is integral too. Section 2 makes it canonical and hence good, contradicting the nonshared right in it. Thus d2=2 is also impossible.

## 7. Whole-boundary skeleton in the zero-pair-gap branch

Use the symmetric canonical shape of [A68's zero-gap theorem](w5-zero-pair-gap-agent68.md): L=2h+1, h>=1, all fifteen outer edge chains have exactly two points and one degree-two right; all 18 mixed triangles have score h, degree-three count R_3=h(h+5)/2, and locally nonprivate count q_T=R_3-2h=h(h+1)/2. There are no occupied outer vertices (all caps h+1<L). Every same-palette pair belongs to three mixed triangles, every cross pair to four.

Let B be the union of the occupied mixed triangles. Count vertices and their local nonprivate rights by inclusion-exclusion: distinct triangles overlap only in the common edge chains or empty sets. A degree-two right on each edge is counted by the same multiplicities as its two endpoints; degree-three rights of distinct triangles are disjoint by exact support. The difference between the size of B and the number of distinct local nonprivate rights in B is
\[
18h-6(3-1)-9(4-1)=18h-39.
\]
All these rights have their full global neighborhoods in B, so hypergraphic sparsity makes this difference at least one. Hence h>=3.

Likewise take the union of the nine occupied tetrahedra. For a point or a local nonprivate right on a mixed triangle, the two containing facets overlap along that triangle; at an outer edge the containing facets and mixed triangles both number three or both number four. Inclusion-exclusion therefore counts every point and every distinct nonprivate right once by the expression facets minus triangles plus edges. For a right in multiple facet graphs, its full neighborhood and its label support are in the common face, so it is precisely a local right there. No occupied outer vertices exist. Hypergraphic sparsity gives
\[
\sum_F s_F-18h+15\ge1,\qquad \sum_F s_F\ge18h-14.
\]
All q_T nonprivate points in each canonical mixed triangle are in its relative interior, since its edge chain endpoints are private. At least one of the two containing tetrahedra is locally nonprivate at each such point, by global private uniqueness. These points are distinct across triangles. Hence sum q_F>=18 q_T. All A_F=0 (six pair supports each once). It follows that
\[
Z\ge Q=\sum_F(q_F+3(s_F-1))\ge9h(h+1)+54h-69\ge201.
\]
All nine tetrahedra are clean; section 3 forces at least two off-triangle rights in each, distinct from all shared mixed-triangle rights and from each other. Consequently
\[
Y+36=e_3\ge18R_3+18\ge234,\qquad Y\ge198.
\]
The inherited exact degree identities p=336+4X+3Y+2Z+e5 and e6=203+(n-p)+3X+2Y+Z now give the asserted 1332 and 800+(n-p). No local defect-20 assumption is used in this branch.

## 8. Global arithmetic and reproducibility

Retain A54/A68's variables t,ell,d4,Q,X,Y,Z,W as in the linked manuscripts. Conditional on the inherited defect-20 result, all are nonnegative integers and
\[
W+X=180+d_2+d_3+d_4+\ell,\quad Q+7X+2Y+d_4=W+d_2,
\]
\[
Q\ge3t,\quad4t+d_2\ge12,\quad 4X+9+d_3\le2Y+3d_2,\quad
8X+2t\le108+4d_2+\ell.
\]
Also d2+d3>=9 by A68 and W=3X+2Y+Z. Combining these with the new six-case inequalities proves W>=175. For private points use D=3ell+Q+2d2+3d3+4d4, 2p=1212+D+2e5. The same six cases give p>=622. The companion [Lean 4.36.0-rc2 file](../sims/W5TwoDefects123.lean) kernel-checks the linear charge, both global bounds and zero-gap arithmetic. The only reported axioms are standard propext, Quot.sound, and Classical.choice where used by omega. No sorry or native_decide.

From repository root:
 
    python3 problems/ouyang-unbounded-avoiding-set/sims/w5_low_cells123.py
    lean problems/ouyang-unbounded-avoiding-set/sims/W5TwoDefects123.lean

Both passed locally on 2026-12-15. The geometric arguments and real-to-rank coverage proof are written, not end-to-end Lean-formalized. The new inequalities are independent of the defect-20 census; only the global 622/378 numerical combination uses it. No external priority clearance or original-count increment. The general W5 exclusion remains open. Next target: refine the support-specific defect propagation when two or more exceptional rights are allowed, and use the exact low-cell charge rather than its scalar relaxation at the remaining W=175 boundary.
