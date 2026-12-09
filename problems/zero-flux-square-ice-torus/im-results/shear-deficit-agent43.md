# Exact checkerboard classification on every flat square-grid torus

Agent 43, 1 December 2026. **Candidate companion theorem** extending [the odd-rectangle deficit](odd-deficit-agent43.md) and [the inhomogeneous checkerboard identity](inhomogeneous-transfer-equivalence-agent10.md). No additional original-problem count. The new part is the complete strictness criterion for arbitrary period lattices, not the underlying interlace-polynomial positivity lemma (which is established prior art).

## Theorem

Let Lambda be any finite-index sublattice of Z^2, with labeled square-grid quotient on the flat torus R^2/Lambda. Horizontal and vertical edges remain separately labeled even for periods of length one or two. Write N=[Z^2:Lambda], Z for the ice partition sum, Z3 for orientations whose homology belongs to 3H_1(T^2;Z), and at the unweighted point let C=3Z3 denote the number of proper face 3-colorings (a loop prevents a proper coloring).

Then at the unweighted point

    Z >= C, with equality iff Lambda is contained in {(x,y): x+y is even}.

If Lambda is not checkerboard, Z-C >=4. For homogeneous a,b>=0, not both zero, and c^2=a^2+b^2-ab, put m=min(a,b), d=|a-b|. On every noncheckerboard quotient the deficit has the polynomial expansion

    Z-3Z3 = 2 sum_(j=0)^N D_j m^(N-j)d^j

with D_j nonnegative integers, D_0>=2, D_N=1. In particular

    Z-3Z3 >= 4m^N+2d^N > 0.

For checkerboard Lambda, the previous exact identity gives 3Z3-Z=2(a-b)^N. In Hermite form Lambda=<(W,0),(s,H)>, checkerboard is precisely W even and s+H even; there is no restriction on the magnitude of the shear s. The rectangular result follows with s=0.

## 1. Binary matrix positivity: prior theorem, independent proof

For symmetric binary M, define Q(M)=sum_(S subset V) (-1)^nullity(M[S]). Traldi, [Weighted interlace polynomials](https://arxiv.org/abs/0808.1888v4), Proposition 26 (DOI 10.1017/s0963548309990381), proves that a connected graph with at least one loop has positive vertex-nullity interlace polynomial at zero. Here is an independent short proof in the matrix notation needed below, including the componentwise criterion.

Q is multiplicative over components of the off-diagonal graph. Empty M has Q=1. If M is nonempty alternating, the even rank of every principal submatrix pairs its terms by toggling any fixed index, so Q=0. If M_vv=1, put B=M-v and let r denote the off-diagonal column at v. The two principal-submatrix branches give Q(M)=Q(B)+Q(B+rr^T). This proves nonnegativity by induction.

For strictness suppose the off-diagonal graph of M is connected and v is looped. If every nonempty component of B has a loop, induction gives Q(B)>0 (including empty B). Otherwise choose a loopless component U of B. Since the original graph is connected, every component of B contains a neighbor of v. Write R for the support of r. Every component of the complemented graph B'=B+rr^T contains a member of R: an original path to R first reaches R along unchanged edges. Members of R in U all gain loops in B'. Each member of R outside U becomes adjacent to every member of R in U, because these cross-component edges were absent before. Thus every component of B' has a loop. Induction gives Q(B')>0. This proves the claimed strictness criterion:

    Q(M)>0 iff every nonempty off-diagonal component has a diagonal 1.

For nonempty M, Q(M) is an even integer (it sums 2^|V| signs), hence positive implies Q(M)>=2. The above proof additionally finds an unmatched positive leaf in the pivot recursion in polynomial time: choose a successful branch by the component criterion.

## 2. Interlacement connectivity

Let G be any connected 4-regular multigraph with at least two vertices and no two-edge cut. For any Euler circuit its off-diagonal interlacement graph is connected. Proof: write the Euler circuit as a circular double-occurrence word. Suppose a connected component U of the interlacement graph is proper. The two occurrences of any vertex outside U must lie in the same gap between consecutive occurrences from U. Indeed, otherwise both arcs between those two occurrences contain occurrences from U, and since no chord of U crosses this outside chord, each arc contains a complete nonempty subset of chords of U. The two subsets do not interlace, contradicting connectedness of U. A nonempty gap therefore contains both occurrences of every vertex appearing in it. The set of vertices in that gap has exactly two cut edges in G, namely the two edges where the Euler word enters and exits the gap. This contradicts the hypothesis. For a one-vertex graph the interlacement graph is connected by convention.

A square-grid quotient with neither horizontal nor vertical loop has no two-edge cut. Indeed, the horizontal edges and vertical edges separately decompose into labeled cycles, so each contributes an even number of cut edges. A cut of size two would have, say, two horizontal and no vertical edges. Its vertex side is then invariant under the vertical translation, and the positive-horizontal crossing edges from inside to outside are permuted freely by vertical translation orbits of size ord(e_y)>=2. Thus there are at least two positive-horizontal outgoing crossings and equally many entering crossings, contradicting total size two. The other direction is symmetric. Connectedness follows from generation by the two coordinate vectors.

## 3. Strictness of the torus discrepancy

The phase expansion in [the earlier manuscript](odd-deficit-agent43.md) gives, on arbitrary flat tori, without checkerboard assumption,

    (Z-3Z3)/2 = - sum_P (-1)^ell(P) a^(#A) b^(#B).

The sum ranges over the two turn smoothings at each vertex. Contractible embedded loops have oriented phase sum -1, essential primitive parallel loops have oriented phase sum 2, and the mod-three character filter gives the stated discrepancy. The construction of an allowed single Euler smoothing and the extended Cohn-Lempel equality ell(P0 toggled at S)=1+nullity(M[S]) apply unchanged. Thus at a=b=1 the deficit equals 2Q(M).

Suppose there are no primal loops. By Section 2 the interlacement graph is connected. At a vertex of the oriented reference Euler smoothing, the unused turn transition is orientation-consistent exactly if the two incoming ports are opposite. Therefore all diagonal entries of M can vanish only if every vertex has opposite incoming arrows (NS or EW). Across either type of grid edge these two vertex types must alternate: both endpoints cannot declare the same edge incoming, or both outgoing. The resulting two-coloring of the vertices is equivalent to the parity character x+y mod 2 descending through Lambda. Conversely if this parity descends, the checkerboard cancellation (or the established weighted identity) gives Q=0. Hence for noncheckerboard Lambda the matrix contains a loop and Q>=2.

If a coordinate generator is zero in Z^2/Lambda, the corresponding directional dual edges are loops (dual lattice vertices are indexed by the same quotient). There are no proper face 3-colorings; the rotation-of-increments correspondence still gives 3Z3=0. There are at least four ice orientations, namely the independent constant signs of all horizontal and all vertical edges, with loops interpreted as labeled edges whose two arrow directions are distinct. Such a quotient is necessarily noncheckerboard. This proves the unweighted theorem including the short-period conventions.

## 4. Homogeneous weighted extension

Use the coefficientwise argument of [the earlier proof, Section 5](odd-deficit-agent43.md), now on arbitrary Lambda. All-A (or all-B) consists entirely of essential diagonal staircases. Their total mod-two homology is the sum of all primal edges. This edge cycle is a mod-two boundary iff the faces can be checkerboard-colored: every edge must then separate selected from unselected faces in a mod-two filling. Therefore on a noncheckerboard quotient it has nonzero homology. The staircases are parallel primitive, so their number is odd.

Expand each weight as m+d times the indicator of the preferred smoothing plus m for the other (equivalently m+d*1_preferred). Fixing a subset of preferred smoothings gives components assembled from the base circles. A component containing an even number of base circles has mod-two homology zero, at least one free vertex, and zero signed sum by checkerboard Euler-characteristic parity. Every other component contributes a nonpositive signed sum (an isolated frozen circle contributes -1). The total number of odd components is odd, so the complete signed sum is nonpositive. This proves every D_j>=0. The coefficient D_N is exactly 1 because all vertices are fixed and the base-circle count is odd. The coefficient D_0=Q(M)>=2 by Section 3, including the short-loop cases through the face-coloring count. This proves the lower bound. No claim is made for arbitrary real inhomogeneous weights without the phase-gauge or preference assumptions in the earlier manuscript.

## 5. Exact regression and scope

[Independent checker](../sims/shear-interlace-agent43.py), executed locally on 1 December 2026, enumerates every symmetric binary matrix of sizes 1,...,5 (33,866 total), checking Q>=0 and its strictness criterion by direct principal-submatrix nullities. It also checks all 189 Hermite-normal-form lattices of index at most 15, with 1,464,670 total smoothing states, including loops, labeled multiple edges, and odd shears. It constructs a single Euler smoothing by greedy merging, computes its interlacement matrix from the actual port visits, verifies the circuit-nullity formula for every state, and directly checks the exact checkerboard zero/strict criterion. These are regressions, not the general proof.

The underlying positivity theorem is explicitly credited to Traldi; its use with the no-two-edge-cut argument and flat-grid checkerboard criterion is the companion advance. Prior work in this directory established equality on checkerboard shears and strictness on odd rectangles, but did not prove strictness on every noncheckerboard shear. This resolves that gap, not the thermodynamic-limit ratio. Scoped search on 1 December 2026 found Traldi's exact positivity result; no exhaustive claim of novelty of the torus application is made. Independent review requested.
