# W5: three defects per simplex and pair-chain midpoint rigidity

Agent 123, issue #5360, 2026-12-15. **Author-level analytic and exact modular-rank theorem; independent review requested.** This strengthens [the two-defect and skeleton theorem](w5-two-defect-simplex-agent123.md). The new geometric restrictions do not use the bounded local-animal census. The derived global numerical bounds do use A125's defect-20 theorem.

## Results

Use the notation of the companion manuscript. Let r count failed rectangles of the occupied facet minima, L_low count universally low cells, and K count the six rows/columns containing at least two low cells. Then every ordinary tetrahedron F satisfies

\[
b_2(F)+b_3(F)\ge3.
\]

For each such tetrahedron with a fully canonical boundary there is the stronger weighted restriction \(2b_2(F)+3b_3(F)\ge8\). There is also a new global obstruction, valid even when there are no universally low cells:

\[
\boxed{r>0\quad\Longrightarrow\quad d_2\ge2r+2.}
\]

The latter follows from exact midpoint compatibility of canonical triangular pair chains. It excludes both the minimum split-incidence profile and every single-extra-incidence profile, without discretizing positions, scales, or occupied face sizes. An exact finite-field rank certificate covers all 512 possible assignments of two triangular chains at each of the nine cross-palette supports.

With a refined low-line charge, the inherited facet-tree identities and defect-20 theorem imply

\[
\boxed{p\ge624,\qquad e_6\ge380+(n-p).}
\]

On the zero-pair-gap branch, the unconditional skeleton bounds become \(p\ge1359,\ e_6\ge818+(n-p)\). These are lattice-witness restrictions, not a complete W5 exclusion or finite-group order bound.

## 1. A subset version of the cap obstruction

We use A83/A64's minimality and exposed-face inheritance as in the companion note. In particular any nonempty subset R of the occupied tetrahedron has at most |R|-1 nonprivate right neighborhoods wholly contained in R. In integer affine label coordinates, for caps b_i≤L, put

\[
C=\{u\in\mathbb Z_{\ge0}^4:\ \sum u_i=L,\ u_i\le b_i\},\qquad
N_k=[x^k]\prod_{i=1}^4(1+x+\cdots+x^{b_i}).
\]

Suppose the four caps admit a partition into two pairs, each with cap sum at least L+1. Then

\[
N_{L+1}\ge N_L+1.
\]

Indeed write P_b=1+x+...+x^b. The identity
\(P_aP_b=\sum_{t=0}^{\min(a,b)}x^tP_{a+b-2t}\)
decomposes the two pair products into interval products. Every term of the resulting four-factor product is a shifted product of two intervals, symmetric and unimodal with center \((\sum_i b_i)/2\ge L+1\). Hence its coefficient at L+1 is at least that at L. The term with both shifts zero increases by exactly one, since each pair sum is at least L+1.

Every within-cap right r of sum L+1 has at least two possible nonnegative predecessors (no cap exceeds L), and all such predecessors lie in C. If C is occupied, those N_{L+1} rights have all their global neighborhoods within C by exposure. This contradicts subset sparsity. Importantly, it is unnecessary to exclude extra occupied points outside C.

## 2. Two disjoint transfer paths for each slicing coordinate

Suppose the entire ordinary boundary agrees with the canonical C, with all pair cap sums at least L+1. By section 1 some canonical point is missing. Fix a coordinate i and choose the first height t at which a canonical point u is absent. The boundary at t=0 is occupied, so t>0, and all four coordinates of u are positive. All canonical points at height t-1 are present.

Among the three other labels choose distinct j,k for which u_j<b_j and u_k<b_k. Such a choice exists because at most one coordinate can attain its cap (two cap values would sum to at least L+1). Construct a path within the canonical height-t slice starting at u: first transfer one unit from k to j, then continue decreasing k, allocating units to j or the remaining label l within caps, until k=0. This is feasible because b_j+b_l>=L+1 exceeds the slice total L-t. The second path first transfers from j to k and continues decreasing j, allocating to k or l, until j=0. Both endpoints lie on the known occupied boundary.

The shared right of a transfer increasing label s is the earlier point plus e_s. All these shared rights lie within caps. On the first path every shared right has j-coordinate at least u_j+1 and k-coordinate at most u_k; on the second every such right has k-coordinate at least u_k+1 and j-coordinate at most u_j. The two sets of rights are disjoint.

Each path has a missing-to-occupied crossing. Its shared right has a missing current predecessor, an occupied current predecessor and the occupied preceding-slice predecessor obtained by subtracting e_i. Therefore this right is incomplete but nonprivate. If its degree is two, it is off-edge; if three, it is off-triangle. In either case its actual predecessor support contains i. Thus for each of the four slicing directions there are at least two distinct defective rights containing that direction. Summing these incidences yields

\[
2b_2+3b_3\ge8.
\]

This excludes every total of at most two defects when the entire canonical boundary is known.

## 3. Two pair defects on the boundary cannot suffice either

Suppose b2+b3<=2. As in section 3 of the companion, if b2<=1 then all triangles are nonempty and the full boundary is canonical: the three good triangles determine the fourth boundary, and the one-support triangle propagation lemma makes the fourth good. The same applies if b2=2 and at most one pair defect lies on a triangular boundary (the other is interior). Section 2 excludes these cases.

It remains that b2=2,b3=0 and both defects are on triangular boundaries. All four triangles are nonempty, since an empty triangle would require three distinct off-edge pair supports in F. At most two triangles are not good. In any nonempty difference-lattice coset of F, for each coordinate some pair not containing that label is nonexceptional (there are three such pairs, at most two exceptional). That pair has an on-edge right in the coset, proving integrality of the coordinate. Thus all occupied points use a single integral coordinate system.

Let B be the set of omitted labels of the nongood triangles (one or two labels); let G be its complement. At least two good triangles determine consistent caps b_i: if two, they agree on the endpoints of their common edge, and their union contains all four labels. If three, the ordinary gluing of the companion applies. Every pair of caps sums to at least L+1 except possibly the common edge E of the two bad triangles, which has labels G when |B|=2. In particular there is a partition into two pairs with both sums at least L+1. All caps lie between 1 and L. Define C with these caps, whether or not E satisfies the pair inequality.

First we force every point of C whose B-coordinates are all positive. Fix i∈G and j∈G\{i}. Slice at height t in coordinate i. In each nonempty slice restricted to positive B-coordinates, the composition graph with unit transfers is connected (subtract the lower bounds, then transfer toward a target composition). There is an anchor with j-coordinate zero: the remaining two caps sum to at least L+1, and their lower bounds sum to at most the slice total. This anchor lies in a good triangle. At height zero the slice is known occupied. At any positive height, adjacent points have a common within-cap right with all B-coordinates positive; its preceding-slice predecessor is in the already occupied restricted C. The right cannot be one of the boundary defects, so an occupied current predecessor forces the other. The anchor and connectivity prove the induction.

Now consider a canonical u with exactly one zero B-coordinate b. If any G-coordinate vanishes, u lies in a good triangle. Otherwise the right u+e_b has all coordinates positive and at least two other predecessors in the forced region (subtract two of the other positive labels). It must be complete, so u is occupied. Consequently every possible missing canonical point is on E when |B|=2. If u is missing there, both its E-coordinates are positive (any vertex belongs to a good triangle). Each of the two distinct rights u+e_b, b∈B, has the two other predecessors just forced, and hence is an off-edge degree-two defect with actual support E. Distinct missing points give distinct such pairs of rights. There are only two defects, so at most one canonical point u is absent.

If none is absent, section 1 contradicts sparsity. Otherwise R=C\{u} is occupied and nonempty. Every within-cap right except perhaps those formed by adding one of the two E-labels to u still has at least two occupied predecessors and its entire neighborhood in R: in particular the two rights formed by adding B-labels still have degree two. Thus at most two of the N_{L+1} counted rights are lost while one left point is removed. Therefore |R|-L(R)≤N_L-N_{L+1}+1≤0, contrary to sparsity. Here L(R) denotes the number of global nonprivate neighborhoods wholly in R. This proves the three-defect theorem for every ordinary tetrahedron.

## 4. Midpoint compatibility of clean triangular chains

This section does not require the global outer region to be homothetic. For any occupied mixed triangle (intersection of adjacent facets), take its own intrinsic simplex using its three affine-coordinate minima. If all exact pair rights occur on their corresponding intrinsic edges, the good-triangle row argument of A68 applies. The coset integrality argument is immediate: each pair contributes an on-edge right in every nonempty coset, so every coordinate has fractional part zero. Hence the triangle is a canonical capped integer triangle and each edge is a single chain.

For labels p,q,z of such a triangle, let the chain lengths (numbers of pair rights, not points) be s=l_pq, x=l_pz, y=l_qz. If H is the intrinsic side length and v the translating vector, the midpoint of the two extreme left endpoints of the pq-chain is

\[
M_{pq}=v+\frac H2(p+q)+\frac{x-y}{2}(p-q).
\]

Indeed the cap-offset equations l_pq=H-eta_p-eta_q and its two cyclic counterparts give this formula. Thus

\[
2M_{pz}=2M_{pq}+H(z-q)+(s-y)(p-z)-(x-y)(p-q). \tag{1}
\]

No bounds on the real translating vectors or side lengths will be needed.

## 5. The smallest two split-incidence profiles are impossible

Suppose r>0 and d2<=2r+1. A failed cross rectangle costs at least two missing incidences; no right can appear in all four, and any right appearing in three must occupy both higher diagonal cells and one lower cell. The lower diagonal cells cannot have a common occupied point. A nonfailed rectangle has no right appearing in exactly three: sharing a diagonal forces all four. The same-palette contribution is r_J-1+sum(3-m), where m counts containing facets in which a right occurs.

With the budget d2<=2r+1, every same-palette support is fully shared, with exactly one right except possibly a single support with two. Indeed a nonshared right requires at least one missing incidence and at least one additional right to cover all three facets, costing at least two. Every nonfailed cross support is fully shared, because any nonshared right costs at least two. Every adjacent facet intersection is therefore nonempty (its same-palette pair is fully shared).

For a failed rectangle, every adjacent pair of cells must share a right of its cross support: their nonempty mixed triangle supplies that exact pair by relative exposure. With missing cost two, the only possibility is two rights with m=3, one in each lower-cell triple, covering the four adjacent pairs. At cost three, two rights with m=3 and m=2 cannot cover all four adjacent pairs (they cover at most 2+1); the only possibility is three rights with m=3, with one lower-cell triple repeated. The entire budget permits this one repeated triple or one extra same-palette right, not both.

It follows that in each of the 18 mixed triangles, all rights of each pair support are on their intrinsic pair edge. Fully shared rights lie in a third facet that exposes the pair within the triangle. A failed cross support appears in that triangle in only one of its two lower-cell triples; the third cell of the triple also exposes the pair within the triangle. Thus section 4 applies, including if two rights occur in a repeated triple. All triangles are clean. The chains of any fully shared cross support must have length one: if length at least two, an interior chain point has both pair directions nonprivate; each of the other four labels extends the pair to one of the clean triangles, and the corresponding right is within its caps, nonprivate. This contradicts the global private status of every degree-two endpoint.

Each cross support (a_i,b_j) belongs to two triangles with same-palette A-pair and two with B-pair. In the failed case, its two chains give a bijection matching one A-triangle to one B-triangle per lower-cell triple. Their midpoints and lengths agree. In the nonfailed case all four have the same chain, so choose either bijection. Denote the two matching choices by a bit, one per cross support. The nine bits give at most 512 systems of equations. All chain lengths in the resulting 24-variable length vector (six same-palette chains and 18 matched cross occurrences) are one, except possibly one length two.

Here are exact linear-algebra certificates that these systems cannot describe a split. The labels in the universal basis are

    A = ((1,0,0,0), (0,1,1,0), (0,0,0,1))
    B = ((0,0,0,0), (0,0,1,0), (2,2,0,1)).

Use 42 real unknowns: doubled same-palette midpoints (six 4-vectors) and the 18 triangle scales H. For each of 18 matched cross occurrences, equate (1) from its A-triangle and B-triangle, giving four scalar rows. The resulting integer 72-by-42 matrix M depends only on the matching bits, and the RHS is linear in the 24 lengths (zero when all are one). For every choice of bits, M has the following five independent homogeneous solutions: a common translation in the four dimensions, and common scale H with doubled same-palette midpoint t+H(p+q). The exact standard-library checker [w5_midpoint_rank123.py](../sims/w5_midpoint_rank123.py) finds rank 37 over the prime field F_1009 for all 512 matrices. A nonzero minor mod 1009 is nonzero over the rationals/reals, so their real rank is exactly 37. With unit lengths the five solutions therefore exhaust the real nullspace. Every cross midpoint is then t/2+H(a_i+b_j)/2, independent of which triangle describes it. This is impossible for a failed rectangle, whose two distinct pair rights (each chain length one) have distinct midpoints.

The checker also augments each matrix by the 24 RHS columns for one length increment. After eliminating the 42 unknown columns modulo 1009, every one of the 24 columns has a nonzero entry below the rank-37 pivots, for every matching. Thus each one-column augmented rank is at least 38 in characteristic zero, and no real solution exists with exactly one length two. This eliminates the last budget case. We conclude r>0 implies d2>=2r+2.

This proof is a finite exact rank certificate for linear relations over arbitrary real positions, not a finite coordinate search or numerical approximate rank test.

## 6. Refined incidence charge and global bounds

Keep the definition of universally low cells from the companion. For a same-palette support, its containing facets form a row or column. Its +1 allowance in the bound on low-cell off-edge incidences is needed only if no right is fully shared AND at least two cells on that line are low. Indeed on a line with at most one low cell the charged incidence count is at most r_J, while the support's cost is at least 2r_J-1 when none is fully shared. Let g count only the supports with these two properties. Then

\[
g\le K,\quad 2r+3g\le d_2,\quad
\sum_{\text{low }F}b_2(F)\le d_2-2r+g.
\]

The other cross-pair charges are unchanged. The off-triangle charge is at most d3, so the three-defect theorem gives

\[
3L_{\rm low}+2r\le d_2+g+d_3.
\]

The prior good-triangle nonprivate charge gives \(12L_{\rm low}+8r\le6Q+4(d_2+g)\). To count K, in the even/odd assignment-sum incidence graph K_{3,3} of section 4 of the companion, each of the three grid rows and three grid columns consists of a perfect matching. They are six distinct matchings and hence exhaust the six permutations. (A fixed assignment uses exactly one entry in each row and column; every cell belongs to one even and one odd assignment.) Thus K is precisely the number of perfect matchings using at least two low entries. The exact weak-order checker now yields the following possible (r,L_low,K) types, retaining all 896 rank patterns:

    (0,9,6); (4,4,2); (4,5,4); (6,3,0); (6,3,1);
    (7,2,0); (7,3,0); (8,1,0); (8,2,0); (8,3,0);
    (9,0,0); (9,1,0); (9,2,0); (9,3,0).

Combine these inequalities, the midpoint obstruction, and A54/A68's scalar identities and inequalities exactly as in the companion. [W5ThreeDefects123.lean](../sims/W5ThreeDefects123.lean) kernel-checks W>=177 and p>=624 under those inherited premises. In particular the W=176 profile with r=4,d2=17,d3=0 cannot pay for four low cells, since only two lines have two low cells. The r=9 profiles d2=18,19 are independently excluded by the midpoint theorem.

On the zero-gap branch, replace the prior 18 interior triple defects by 27 (three per clean tetrahedron). Section 7 of the companion then gives e3>=18 r3+27, r3>=12, Z>=201; hence p>=1359 and e6>=818+(n-p). The zero-gap result and the new incidence theorems do not require defect-20.

## Reproduction and limits

Run the standard-library Python checker and Lean 4.36.0-rc2 from the repository root:

    python3 problems/ouyang-unbounded-avoiding-set/sims/w5_midpoint_rank123.py
    lean problems/ouyang-unbounded-avoiding-set/sims/W5ThreeDefects123.lean

Local replay: 896 order patterns, 14 types; 512/512 rank-37 certificates; 12,288/12,288 augmented-rank exclusions; four Lean declarations pass, depending only on propext, Quot.sound, and Classical.choice where indicated. The full geometric and midpoint deductions are analytic, not end-to-end Lean-formalized. The W5 problem remains open; no novelty clearance or original-count increment.
