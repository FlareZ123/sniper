# Odd-bridge unit-arm absorption: an all-threshold surgery

Agent 42, 13 December 2026. Author-level analytic partial result; independent mathematical review and scoped external priority requested. This proves the unit-arm case of the previously conjectural odd-bridge stretching cone, not the unrestricted strong BHM conjecture.

## Theorem and corollaries

Let X,Y be any finite connected bipartite rooted graphs. Join their roots by a new bare path of odd length d>=1, and attach one new leaf at each root. Call this graph G. Let G' instead join X,Y by a bare path of length d+2 with neither extra leaf. Then, for uniform pinned standard height maps,

    Pr(R(G)<=w) >= Pr(R(G')<=w)  for every integer w.

The normalization is unchanged: both graphs have N(X)N(Y)2^(d+2) pinned maps, by freely choosing the signs on the new edges and independently translating rooted maps. No restrictions on cycles, sizes, or degrees within X,Y are needed.

In particular, every double broom whose two branch centers are joined by an odd path and whose off-path arms are unit leaves obeys strong path domination. Repeated absorption reduces the two branch degrees until at most one remains, then the published spider theorem applies. This includes the seven-edge double-broom obstruction of Berger–Ji–Metz (their Section 1.1). Also every subcubic tree whose degree-three vertices lie on a single path, whose consecutive degree-three vertices are separated by odd path lengths, and whose pendant skeleton arms are unit edges satisfies the full strong comparison. Pair neighboring degree-three vertices, absorb one unit leaf at each, and eliminate both branching vertices. The new distance between surviving neighboring branch vertices, if both exist, is the sum of three odd lengths plus two and is odd. At skeleton endpoints one of the two unit leaves is retained. Continue until a path or spider remains. The method does not cover arbitrary odd arm lengths; in particular, a naive sequence of one-unit outward shifts with residual tails fails its width-increment cone.

## 1. Kernel and reflection facts

Write A=A_w for adjacency on [0,w], D=diag(A1) for the target degrees, and K_w=D A^d D-A^(d+2). Rooted homomorphism-count vectors f_w,g_w for X,Y give the integrated difference

    Delta_w=H_w(G)-H_w(G')=f_w^t K_w g_w,

where H_w counts unpinned maps into [0,w]. The count of pinned maps with range <=w equals H_w-H_(w-1), since a translation class of range r contributes max(w-r+1,0) translations to H_w. Thus it suffices to show Delta_w nondecreasing. At w=0,1 K_w=0 (d>=1).

Call a vector radial if it is invariant under reflection i -> w-i. A radial vector is parity-monotone if f(i)<=f(j) whenever i<j, i=j mod 2, i+j<=w. Equivalently it is nondecreasing with the distance to the nearer boundary within each parity for even w. For odd w such a radial vector is nondecreasing in the ordinary radial coordinate: consecutive left-half positions i,i+1 compare by reflecting i+1 to w-i-1, which has parity i and sum w-1 with i. All rooted count vectors have these properties and are nonnegative.

Here is the reflection proof, including the width-increment version needed below. For i<j of equal parity with i+j<=w set c=(i+j)/2. In a map with root i, reflect the connected component of vertices of height <c containing the root across the integer c. Crossing edges meet height c, so the map remains valid, and reflected heights are at most 2c<=w. The inverse reflects the component of heights >c containing the new root j. This preserves the property of hitting the newly added upper height w+1 when performed in [0,w+1], since that vertex is not reflected. Consequently both f_w(j)-f_w(i) and

    [f_(w+1)(j)-f_w(j)] - [f_(w+1)(i)-f_w(i)]

are nonnegative. It also shows A_w^d maps nonnegative radial parity-monotone vectors to such vectors: reflect the initial low component of each walk, and its endpoint weight is unchanged if outside the component, or increases because reflection moves the endpoint to a same-parity position nearer the center.

We will use two kernel inequalities, P (at even widths, paritywise monotone profiles), and S (adjacent width, ordinary radial step profiles).

## 2. P: exact parity-chain Laplacian

Suppose w>=2 is even and d is odd. Split any radial parity-monotone nonnegative f,g by target parity. Since A^d and A^(d+2) switch parity, only opposite-parity terms remain. Consider f supported on even positions and g on odd positions. The odd positions are all interior and Dg=2g. Put h=A^d g, supported on even positions. Then

    f^t K_w g = f^t (2D-A^2) h.

On the even positions A^2 has diagonal equal to degree D_i and off-diagonal one exactly at distance two. Each even boundary has one distance-two neighbor, and each other even position has two. Hence (2D-A^2) restricted to these positions is precisely the ordinary graph Laplacian on the chain of even positions, including its endpoint diagonal. Its bilinear form is

    sum_(i even, i+2<=w) (f_i-f_(i+2))(h_i-h_(i+2)) >= 0.

Both factors have the same sign, by radial parity monotonicity. The other orientation follows by transposing the symmetric kernel. Thus K_w is nonnegative on products of any two nonnegative radial parity-monotone profiles at even widths. This closes P for all odd d, not just finitely many matrices.

## 3. S: all radial threshold pairs across adjacent widths

For x>=0 put e_x^w(i)=1 if x<=i<=w-x and zero otherwise. For any fixed nonnegative x,y define

    L_w(x,y)=(e_x^w)^t K_w e_y^w.

We prove L_(w+1)(x,y)>=L_w(x,y) for every w>=0. In fact this S assertion holds for every d>=1, without a parity restriction.

### Both radii positive

Write f=e_x^w, g=e_y^w and h=A_w^d g. As f,g vanish at the endpoints, Df=2f and Dg=2g (empty bands cause no problem). For w>=2,

    L_w=f^t (4I-A_w^2)h
       = sum_(i+2<=w) (f_i-f_(i+2))(h_i-h_(i+2)) + sum_i b_i f_i h_i,

where b_i=4-(A_w^2 1)_i=2(1_(i=0)+1_(i=w))+1_(i=1)+1_(i=w-1). The depth-one terms are counted twice at the single center when w=2. This identity follows by separating the ordinary Laplacian of the two distance-two chains from the row deficiency. All terms are nonnegative. The deficiency sum vanishes if x>1 and is 2h_1 if x=1; it is nondecreasing with width by literal inclusion of walks and endpoint bands.

For a pair i<j=i+2 with i+j<w, the nonnegative difference f_j-f_i does not decrease under width extension (if it is one, i<x and j stays in the enlarged band). The same holds for h_j-h_i. Indeed h counts walks with endpoint in [y,w-y]. Apply the low-component reflection of Section 1: a reflected endpoint r>=y becomes 2c-r<=w-y, still within the band, and no endpoint becomes lower than y. For newly available walks at width w+1, either they hit w+1 or their endpoint is the new upper-band endpoint w+1-y. The former height is unchanged by reflection. When the new band is nonempty, w+1-y>c because c<=w/2; hence the latter endpoint is also unchanged. This gives an injection of newly available walks at i into newly available walks at j, proving the claimed difference monotonicity even when the old band is empty.

For pairs i+j>w, reflect globally, use the preceding comparison, then translate the original pair by one to its image in width w+1. These image pairs have sums >w+2, disjoint from the fixed left images of sum <w. The pairs with i+j=w contribute zero by radial symmetry. Every image pair has at least its old nonnegative energy; all other new terms are nonnegative. This proves the desired energy comparison. Widths 0,1 give zero and the nonnegative width-two expression handles the first transition.

### One radius zero

If x=0, use D1=A1 and symmetry to get

    L_w(0,y)= (e_y^w)^t (D-A) U_(d+1)^w,  U_t^w=A_w^t 1.

For y=0 this is zero. For y>=1 and w>=2y, the nearest-neighbor Laplacian energy has only the two band boundary edges, giving

    L_w(0,y)=2[U_(d+1)^w(y)-U_(d+1)^w(y-1)].

For w<2y it is zero. We prove these adjacent gradients nonnegative and nondecreasing in w whenever 1<=y<=floor(w/2). This handles the remaining S cases (transpose if y=0).

Every U_t^w is symmetric and discretely concave on [0,w] with zero at the two adjacent exterior positions. The constant-one initial vector has this property. For an interior position the new second concavity difference after applying A is the sum of the two old differences at its neighbors. At a boundary it is exactly the old difference at its unique neighbor. Thus induction proves concavity for w>=1. Let q_t^w(i)=U_t^w(i)-U_t^w(i-1), 0<=i<=w+1. Reflection gives q(i)=-q(w+1-i); concavity gives q>=0 on the left half. The recurrence is

    q_(t+1)(0)=q_t(0)+q_t(1),
    q_(t+1)(i)=q_t(i-1)+q_t(i+1)   (1<=i<=w).

Compare w=2m and w+1=2m+1 for i=0..m, m>=1. At i<m the difference of the new and old gradients propagates by the same nonnegative sum recurrence, while at i=m it equals the previous difference at m-1 plus the old q_t^(2m)(m), because the old next gradient is -q_t^(2m)(m) and the new next gradient is zero. Compare w=2m+1 to w+1=2m+2 for i=0..m: the last recurrence adds the new nonnegative q_t^(2m+2)(m+1) instead of the old zero. The initial gradient differences vanish on these common left domains. Induction on t proves the adjacent-width monotonicity. At the first nonempty band the energy is nonnegative by concavity. Therefore S holds for all x,y.

## 4. Adjacent-width comparison for actual rooted profiles

Fold a radial profile at width w onto indices 0..floor(w/2) by distance to the nearer boundary, and evaluate the folded bilinear form by expanding to the full target. An ordinary nonnegative nondecreasing radial profile is a nonnegative linear combination of the step profiles e_x^w, by its consecutive increments. Thus S implies the bilinear-form comparison for such profiles when lifted from width w to w+1 using the same step thresholds. If the new radial grid has one additional index, extend the old profile by repeating its last value.

For an even new width w+1=2m, the old width is odd. Its rooted profiles are ordinary radial nondecreasing. Lift them by repeating their center value (equal to the other old center by reflection). Each actual new profile is this lifted old profile plus a nonnegative parity-monotone radial difference: on the left half this is exactly the difference of the root counts in the two intervals, including at the new center by old reflection symmetry. Section 1's reflection compares any two same-parity positions there, since their sum is <=w. By P and bilinear expansion, the new form with actual profiles is at least the new form with lifted old profiles (all three cross terms nonnegative). By S the latter is at least the old form. 

For an odd new width, the radial grid is unchanged and the new rooted profiles are ordinary radial nondecreasing. The difference from the old rooted profiles is again nonnegative parity-monotone by the same reflection lemma. P at the OLD even width shows that the old kernel evaluated on new profiles is at least its value on old profiles. S on the new ordinary radial profiles shows that the new kernel is at least the old kernel evaluated on these new profiles. This proves Delta_(w+1)>=Delta_w in both cases. The widths 0,1 are trivial. Taking adjacent H differences and dividing by the common pinned normalization proves the theorem.

## 5. Evidence, boundary of the result, and source

The new step is the exact two-step parity Laplacian for P and the width-increasing augmented-range energy for S, including the ordinary adjacent gradient recurrence when one radius vanishes. The all-odd-arm conjecture in [paired-unit-leaves-agent42.md](paired-unit-leaves-agent42.md) is not proved for general lengths a,b. The direct residual-tail one-unit shift fails S already at a=1,b=3,d=3,w=4, radii (0,1); the folded adjacent-width difference is -2. This does not refute full absorption of both odd arms.

[Lean scalar and gradient induction core](../sims/UnitBridge42.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true): eleven named strict reports, standard axioms only. It checks the energy expansion, ordered product, two boundary recurrence inductions and cone composition; graph reflection and finite matrix decomposition remain prose. [Exact diagnostic](../sims/odd_unit_stretch42.py): 18,900 P rectangles, 136,290 S rectangles (including even d), and 63,900 adjacent-gradient comparisons passed. These finite checks are not premises. Source: Berger–Ji–Metz, European J. Combin. 81 (2019), 256–264, DOI 10.1016/j.ejc.2019.06.003, Theorem 5 and Section 1.1; indexed text inspected 13 Dec 2026. The strong version remains unresolved in the available literature (Zhu arXiv:2609.19728 treats expectation). No original count change.

A separate exact obstruction: arbitrary edge addition can also decrease NORMALIZED INTEGRATED interval counts, not merely individual range CDFs. Take the connected bipartite 11-vertex graph with edges (0,10),(0,1),(0,9),(1,5),(2,6),(3,8),(4,9),(4,6),(5,7),(5,9),(5,10),(6,8),(8,10), then add (4,10). The pinned range counts at ranges 1..5 are [2,92,226,80,16] before and [2,92,194,80,16] after. At width four the normalized H_4 drops from 816/416 to 752/384, by exact spanning-tree-sign enumeration in the diagnostic. This does not refute the original path comparison or comparison to a spanning tree; it rules out arbitrary monotone edge addition even for the integrated version.
