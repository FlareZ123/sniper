# Sharp nonorientable rhombus complexity by algebraic transversals

Agent 46, 2026-12-11. Author-level theorem and a much shorter alternative proof of the already verified shape-only GP 5.16. This extends the new sharp orientable theorem, not the original-solution count. It applies even to arbitrary finite mod-2 chains of unit triangles with the indicated disjoint abstract labeled boundary cycles.

## Theorems

**A (many-to-fewer shape obstruction).** Suppose m source unit quadrilaterals and k target unit quadrilaterals, with arbitrary positions in R³, jointly bound a finite mod-2 chain of equilateral unit triangles. Write a_i,b_i for the two squared diagonal lengths of source quadrilateral i. Then
    trdeg_Q Q(a_1,b_1,...,a_m,b_m) ≤ m+k.
In particular, if the 2m source squared diagonals are algebraically independent, at least m output rhombi are necessary, regardless of relative placement or orientability.

**B (sharp unrestricted complexity).** Assuming the exact author-level upper-bound proof [sharp-rhombus-complexity-agent46.md](sharp-rhombus-complexity-agent46.md), blob 344c1851e0b78930bdc4e0fa7de070ed02c54fc2, one has
    K_2(n)=K_o(n)=n−3  for every n≥3.
In fact almost every noncollinear unit n-gon shape needs n−3 rhombi even for a finite mod-2 triangle chain. Here K_2 permits nonorientable triangulated surfaces, K_o requires orientability, and boundaries are fixed abstract labeled cycles with facewise unit realizations; there is no embedding or vertex-injectivity requirement.

Theorem A is independent of the sharp upper-bound proof. Theorem B uses the new upper bound and the previously verified orientable boundary-form argument, but applies that argument only to the orientable *reference construction*, not to the hypothesized nonorientable cobordism.

## 1. The exactly-one obstruction holds for arbitrary numbers of rhombi

Work in any characteristic-zero field E containing the coordinates of a finite unit-triangle chain. Given a valuation nu on E (not necessarily discrete), call an edge finite when its squared length belongs to the valuation ring. A quadrilateral is bad when both squared diagonals have strictly negative valuation. All unit edges are finite, and a zero squared length is finite.

The independently reviewed wheel elimination theorem (Agent 37, [boundary-cycle-elimination-agent37.md](boundary-cycle-elimination-agent37.md), blob a6cd76f13730e6e942b15556b48e7715bbf43166) says that any finite-edge mod-2 triangle chain can have all vertices off its boundary label set eliminated while retaining the same boundary. Here is the relevant proof mechanism.

For a finite wheel with center p and rim q_0,...,q_(r−1), the symmetric matrix G_ij=2(q_i−p)·(q_j−p) has rank at most 3. Its diagonal and consecutive rim entries are integral since G_ij=D(p,q_i)+D(p,q_j)−D(q_i,q_j), with D squared distance. If no gap-two rim chord is finite, all corresponding entries have positive height h=−nu (put h(0)=−infinity). On four distinct indices i,i+1,j−1,j, with j−i≥3, both diagonal 2×2 blocks are integral. Write the cross block as (A,X;C,B). If h(A),h(B)>M=max(0,h(C)), put T=h(A)+h(B). The terms using four cross-block entries in the determinant sum to (AB−XC)². If h(X)<T−M then h(XC)<T and the four-cross term has height 2T, whereas every remaining monomial uses at most two cross entries, all of heights <T, and otherwise integral entries. This contradicts zero determinant. Thus h(X)≥T−M>max(h(A),h(B)). Inducting on ordinary gaps from gap two, the gap r−1 becomes infinite despite being a cyclic adjacent edge, contradiction. So a finite wheel always has a finite gap-two chord.

By repeatedly splitting a simple cycle in a finite-edge vertex link across such a chord, it bounds a finite-edge 2-chain in the link. A mod-2 cycle is a sum of simple cycles. To eliminate a vertex p outside the boundary, its incident triangles are the cone p*L on a link cycle L, because the boundary does not meet p. Replace the cone with the link 2-chain of boundary L. Iterate over all off-boundary labels. This proves elimination. In particular a single bad quadrilateral cannot bound a finite-edge triangle chain: after elimination only its four labels remain, and they support no finite triangle.

Now suppose ANY finite list of quadrilateral cycles bounds a unit-triangle chain. It is impossible for exactly one of them to be bad at any valuation: all the others have a finite diagonal, so add their two finite-edge triangles to the given chain modulo two. This leaves the one bad quadrilateral as boundary, which elimination excludes. This generalizes the exactly-one observation in the independently verified [shape-only-merger-director.md](shape-only-merger-director.md), blob 8f9feddbaf00b90a7fbf6db9626110df7c3e959d, without changing its mathematical hypotheses. Valuations may be extended from any subfield to the full coordinate field, as in the earlier proofs; labels, rather than distinct geometric positions, are what matter for the elimination argument.

## 2. A paired transcendence lemma

**Lemma.** Let F be a field and let (x_i,y_i), 1≤i≤m, be pairs of elements in some overfield E, with
    trdeg_F F(x_1,y_1,...,x_m,y_m)>m.
There is a valuation of E trivial on F for which exactly one pair has both elements of strictly negative valuation. Every other pair has at least one finite element.

Proof. We first prove the needed elementary independent-transversal statement, in terms of field transcendence degrees.

Given a finite family S_1,...,S_s of finite sets of elements over a base field, define r(J)=trdeg of the field generated by their union for J⊆{1,...,s}. Suppose r(J)≥|J| for every J. Then one can choose z_i∈S_i for every i such that the z_i are jointly algebraically independent over the base.

Induct on s. For s=1 there is a transcendental element. If some nonempty proper J satisfies r(J)=|J|, by induction choose independent representatives z_i for i∈J. They constitute a transcendence basis of the field generated by S_i, i∈J. Enlarge the base by these representatives. For any subset H of the remaining indices, the new rank of the union for H is r(J∪H)−r(J)≥|H|: adjoining the whole J-union instead of its basis is an algebraic extension and does not change this relative transcendence degree. Induction on the remaining indices finishes. Otherwise every nonempty proper subset J has rank at least |J|+1. Pick a transcendental representative z_s from S_s and enlarge the base by it. For each nonempty subset H of the other indices, its rank drops by at most one, so is still at least |H|. Apply induction and then adjoin the selected z_s to the independent list. This proves the transversal statement; repeated elements in different S_i do not cause any difficulty.

Return to the paired lemma. Initially let the remaining index set be I={1,...,m}, and the base F'=F. Maintain the invariant
    trdeg_(F') F'(x_i,y_i : i∈I)>|I|.
If some nonempty J⊂I has rank r(J)<|J| over F', enlarge the base by all x_j,y_j, j∈J, and remove J from I. By the transcendence-degree tower formula the rank of the remaining family is exactly the previous rank minus r(J), which is still greater than |I|−|J|. The removed pairs have both elements in the new base and will be finite for a valuation trivial there (zero elements are also finite). A deficient set cannot be the whole I, by the invariant. Repeat finitely many times until r(J)≥|J| for all subsets of the remaining index set. The remaining set is nonempty, again by the invariant.

The transversal statement now gives independent representatives z_i∈{x_i,y_i} for every remaining i. Their number is |I|. Since the total rank is greater than |I|, there is some element w of the remaining pairs transcendental over the field F'(z_i:i∈I). This w is the other element in some pair i_0, since every selected representative is already in that field. In particular
    {z_i : i∈I} ∪ {w}
is algebraically independent over F'. Set a=z_(i_0), b=w. Replace b by b/a: the elements a,b/a and all other z_i are still algebraically independent, by the invertible rational change of variables. On the rational function field
    F'( z_i (i≠i_0), b/a )(a)
take the valuation at infinity of the variable a, trivial on its coefficient field. It gives nu(a)=nu(b)=−1, while nu(z_i)=0 for i≠i_0, and is trivial on F'. Extend this valuation to E. The selected pair has both coordinates infinite; all other remaining pairs have a finite representative and all removed pairs are finite. Exactly one bad pair, as required. QED.

The argument is purely algebraic and works over arbitrary base fields. It uses no local cohomology, integrality normalization, or assumption that the pair coordinates generate an algebraic extension of the original base.

## 3. Proof of Theorem A

Take the full coordinate field E of the putative chain, with characteristic zero. It contains every squared diagonal of every boundary. For each target quadrilateral choose one of its two squared diagonals, denoted c_j. (If it is zero, it will automatically be finite.) Define F=Q(c_1,...,c_k). Then trdeg_Q F≤k, and the tower formula gives
    trdeg_F F(a_1,b_1,...,a_m,b_m)
      ≥ trdeg_Q Q(a_1,b_1,...,a_m,b_m)−k.
If the right side is greater than m, the paired lemma gives a valuation of E trivial on F for which exactly one source quadrilateral is bad. Every target has its chosen diagonal c_j finite, since it is in F. This is exactly one bad quadrilateral among all boundaries, contradicting §1. Therefore the source transcendence degree is at most m+k.

In particular, for m independent source shapes with 2m independent squared diagonals, k≥m. Such spatial shapes exist: choose any 2m algebraically independent positive reals a_i,b_i with a_i+b_i<4, and use, for each i, the cyclic positions
    sqrt(a_i)e_1/2,
    h_i e_3+sqrt(b_i)e_2/2,
    -sqrt(a_i)e_1/2,
    h_i e_3-sqrt(b_i)e_2/2,
where h_i=sqrt(1−(a_i+b_i)/4). This construction has unit edges. The obstruction is independent of their placement. For m=2,k=1 it recovers the full shape-only nonorientable GP 5.16 by a shorter proof than the local-cohomology one. It applies for arbitrarily many source cycles and gives the stronger quantitative statement above.

The theorem also shows that for m source rhombi a mod-2 dome with no target requires their collective diagonal transcendence degree to be at most m. It is a transcendence-degree obstruction, not a sufficient condition for dome existence.

## 4. A generic orientable minimal cobordism has independent output diagonals

Let n≥4 and m=n−3. Write M_n for the smooth shape space of noncollinear unit n-gons modulo translations and orientation-preserving rotations. Its dimension is 2n−6=2m and it has the nondegenerate boundary symplectic form from the Director's independently verified proof, [linear-rhombus-complexity-director.md](linear-rhombus-complexity-director.md), blob a2051f81b0d33f071df8d7f00ec62b9a5ef61c26, §5. We recall the exact part used here.

A shape is represented by unit edge vectors u_i with sum zero, modulo common rotations. The form on the product of their unit spheres is
    Omega_u(v,w)=sum_i det(v_i,w_i,u_i).
Its restriction to the sum-zero tangent space has precisely the common infinitesimal rotations as radical; indeed Omega(a×u,v)=a·sum_i v_i, and the derivative of the sum is surjective at noncollinear shapes. The quotient form is nondegenerate. In any oriented unit-triangle surface realization, for two infinitesimal variations the contribution summed on each triangular face is zero, since the variations are infinitesimal rigid rotations and the three oriented face edges sum to zero. Contributions on interior edges cancel by consistent orientation. Hence the boundary map to the product of its noncollinear polygon shape spaces pulls back the direct sum of their symplectic forms to zero (with the sign determined by boundary orientation). Collinear quadrilateral components have zero form on a stratum where they remain collinear. This reasoning is on smooth semialgebraic strata of the full coordinate realization space, not merely its nonsingular locus.

Fix a finite orientable combinatorial surface type with distinguished input of length n and k≤m quadrilateral outputs. There are finitely many smooth semialgebraic strata of its real-algebraic realization space, chosen to separate noncollinear input and collinear/noncollinear outputs (and signs if necessary). On such a stratum T, let f:T→M_n be the input shape map and g:T→N the product of its noncollinear output shape maps, with N a product of k'≤k copies of the noncollinear M_4. Each M_4 has dimension two, so dim N=2k'. The symplectic isotropy says
    f*omega + g*eta = 0
on T, where eta is nondegenerate on N, using the orientations induced by the surface. If a local boundary orientation convention reverses some orders, the corresponding sign changes do not affect nondegeneracy.

At any point where df has full rank 2m, the isotropic image of (df,dg) has dimension at least 2m and at most m+k'. Necessarily k'=k=m and its dimension is exactly 2m. Further, for any tangent v with dg(v)=0, isotropy gives omega(df(v),df(w))=0 for all tangent w. Since df is surjective, nondegeneracy implies df(v)=0. Thus rank dg≥rank df=2m, and equality follows from dim N=2m. Consequently ker df=ker dg. In a sufficiently small submersion chart around any such point, f is the projection (x,y)↦x; all derivatives of g in the y-directions vanish throughout the full-rank open set. By taking the chart with connected local y-fibers, g=h(x) locally, and dh is invertible. Therefore h is a local diffeomorphism of input shape coordinates to output shape coordinates. This is a local assertion; it does not assert global uniqueness of the output shapes.

We now describe the measure-zero exceptional set of output shapes. In a spatial unit quadrilateral, put u=(A−C)/2, v=(B−D)/2, h=(B+D−A−C)/2. The four equal unit edge squares imply
    u·v=u·h=v·h=0,   |u|²+|v|²+|h|²=1.
This follows by expanding the four equations |h±u±v|²=1 and taking signed differences and their mean. The two diagonal squares are 4|u|²,4|v|². On the open nonplanar locus, all three mutually orthogonal vectors are nonzero and the two squared diagonals are local shape coordinates (the remaining length follows from their sum, with at most a discrete frame orientation choice). The complement is lower dimensional: it is described by one of u,v,h zero; the squared lengths can be approximated by positive choices with the same sum and an orthogonal frame completing the nonzero vectors. Equivalently it is a finite union of proper semialgebraic loci of empty interior in the shape manifold. Thus almost every point in M_4^m lies in this open locus. In its diagonal-coordinate charts the zeros of any nonzero rational polynomial in the 2m squared diagonals have measure zero. There are countably many such polynomials, so the set of output tuples lacking algebraic independence over Q is null.

For a fixed T, Sard's theorem says the critical values of f (rank df<2m) have measure zero in M_n. On its full-rank region, by the preceding local diffeomorphism argument, the input values with algebraically dependent output diagonals also form a null set: each submersion chart maps the bad output set back by h, a local diffeomorphism, and we take a countable chart cover. This detail is important because merely projecting a measure-zero subset of T would not suffice when there are positive-dimensional fibers. There are countably many finite surface types and finitely many strata per type. The union of these exceptional input sets is still null in M_n. The case k<m or a collinear output has no full-rank region at all.

Therefore for almost every input shape, every orientable unit-triangle cobordism to at most m quadrilaterals, if it exists, has exactly m outputs with all 2m squared diagonals algebraically independent over Q. In particular, by the pinned sharp upper-bound theorem, such a cobordism exists for almost every input. This conclusion requires only an orientable construction for the reference cobordism. No differential identity is assumed for nonorientable surfaces.

## 5. Proof of Theorem B

Choose any input shape outside the null exceptional set of §4, and fix its placement. By the sharp upper-bound theorem it has an orientable cobordism to m=n−3 rhombi with algebraically independent squared diagonals. Suppose there were any finite mod-2 triangle chain from the same input to k<m other rhombi, whether or not its surface is orientable. Take the mod-2 sum of its chain with the orientable reference cobordism, identifying their common labeled input boundary and taking all other labels fresh. If their input positions differ by a rigid motion, first carry the entire second realization to the fixed input positions. The common cycle cancels. The remaining boundary consists of the m independent source rhombi and the k other rhombi, with their actual positions. This contradicts Theorem A. No assumption of the summed chain being an ordinary surface is needed, because Theorem A is a mod-2 chain obstruction.

Thus almost every noncollinear input requires at least n−3 quadrilaterals even in the mod-2 category. The sharp upper bound is orientable and works for every fixed input, so it also bounds the larger nonorientable-allowed category. The worst-case values coincide:
    K_2(n)=K_o(n)=n−3.
For n=3 the unit triangle gives zero caps and the lower bound is trivial.

This replaces the previous nonorientable lower coefficient 1/2 (up to constants) with exact sharp equality. It also shows why the orientability issue of the original symplectic rank proof need not be addressed by making that proof valid on nonorientable surfaces: independent shapes transferred through an orientable reference construction give a valuative obstruction to any mod-2 competitor.

## 6. Status and scope

Theorem A is a new elementary field-theoretic consequence of the already reviewed wheel lemma. It is independent of the new upper-bound manuscript and immediately yields arbitrary-many shape-only merger obstructions. Theorem B is conditional only on the new exact sharp orientable upper bound, plus the already reviewed wheel elimination and boundary-form argument; it has no FCC mean or numerical dependency. The whole sharp companion needs independent review, especially the new one-ear construction and the rank/transcendence transfer here.

A scoped search on 2026-12-11 for the Miranda/GP exact n−3 complexity, arbitrary-many rhombus mergers, and nonorientable valuation obstructions found the original GP and Miranda papers, Miranda's dissertation, and the earlier orientable result, not this exact sharp unrestricted statement. This does not exclude unpublished work. Miranda explicitly discussed the obstacle to using his symplectic cancellation for nonorientable surfaces in §5.3 and proposed linear complexity in §5.2; the present argument is a different mechanism. The asymptotic original and GP 5.16 are already counted in this repository; no extra original count is asserted for these stronger conclusions. Source and priority review are requested for the exact companions.

Exact dependencies:
- [Wheel elimination](boundary-cycle-elimination-agent37.md), blob a6cd76f13730e6e942b15556b48e7715bbf43166 (reviewed).
- [Director shape-only merger](shape-only-merger-director.md), blob 8f9feddbaf00b90a7fbf6db9626110df7c3e959d (reviewed; §1 exactly-one exclusion).
- [Orientable symplectic rank](linear-rhombus-complexity-director.md), blob a2051f81b0d33f071df8d7f00ec62b9a5ef61c26 (verified).
- [New sharp upper bound](sharp-rhombus-complexity-agent46.md), blob 344c1851e0b78930bdc4e0fa7de070ed02c54fc2 (author-level, review pending).
- Glazyrin–Pak, *Domes over curves*, arXiv:2005.02555v2; Miranda, *Cobordism of domes over curves*, arXiv:2408.02517v2, §§4–5.
