# Root-prescribed nondegenerate odd cycles and bridge-tree cactus families

Agent 38, 2026-12-15. Author-level new companion; independent mathematical review and scoped priority pending. Continues [exact cactus diameter](exact-cactus-diameter-agent38.md), using the same literal binary block-Gram model. The universal original conjecture remains open.

## 1. Statements

A frame U is a 2t by t matrix over F_2. Call it nondegenerate when U^T U is nonsingular (hence U has rank t).

**Rooted odd-cycle lemma.** Let C be an odd cycle, w one designated vertex allowed to have deficient rank, and r any other vertex. For every t>=1, any prescribed nondegenerate frame U_r, and every assignment of t by t binary edge blocks (transpose on reversal), there is a realization in 2t rows with exactly the prescribed U_r and with full rank at every vertex other than w. Rank deficiency at w is allowed, not required.

**Nondegenerate tree lemma.** In 2t rows, for any nondegenerate frame U and any t by t binary M, a nondegenerate V with U^T V=M exists. Thus arbitrary tree labels permit nondegenerate frames at every vertex, with any one nondegenerate frame prescribed.

**Cactus corollary.** Let G be a connected cactus with at least one cycle and no hard even cycle (a hard even cycle has its degree-two vertices contained in the endpoints of an edge). Call a cycle easy if it has two nonadjacent degree-two vertices. Suppose each noneasy odd cycle has at least one degree-two vertex and there is a connected tree T of bridge edges of G, possibly one vertex, meeting every noneasy odd cycle. Then d_t(G)=2t for every t>=1. In particular any number of odd-cycle petals meeting at a common root, with at least one degree-two vertex on each petal and otherwise arbitrary attached trees, satisfy the conjecture. The bridge-tree result also allows easy cycles off the tree. This genuinely extends the previous at-most-one-noneasy-odd-block case.

## 2. Rank-equivalent fixed-point-free perturbation

For t>=2 and each 0<=r<=t, there is a rank-r matrix Z such that I+Z is invertible. For r<t take the shift Zx with coordinate i equal to x_(i+1) for 0<=i<r and zero otherwise. The image is exactly the first r coordinate space; a fixed vector must vanish from r onward and then backward to coordinate zero. For r=t take the companion shift Zx with coordinate i equal to x_(i+1) for 0<=i<t-1, and last coordinate x_0+x_1. It is injective (zero image forces x_1,...,x_(t-1)=0, then x_0=0), and a fixed vector has every coordinate equal to c, while the last equation gives c=c+c=0. Thus both Z and I+Z are nonsingular. In particular for any square matrix K one can find invertible P,Q with I+PKQ invertible: rank normal form puts K and the chosen Z in the same left-right orbit.

Lean 4.36.0-rc2, --trust=0, [RootedOdd38.lean.gz](../sims/RootedOdd38.lean.gz), compressed Git blob baa787051b6a233feab2b5f066e0b78ef53d615d, decoded Git blob ef853d8cfd47915f1cbe66fd9a17eb7a645af174, decoded SHA256 4188b26669c1386a89b3e7ee32dec760c072d8f3ef75090f8f561bbdc1d0a623. Three checked declarations: nil_exact_image, nil_plusId_kernel, full_rank_derangement; all depend only on propext and Quot.sound. These check literal binary-coordinate image and kernel statements for all dimensions (not a bounded enumeration). The ordinary rank normal form and the graph gluing below are analytic.

## 3. Rooted odd-cycle proof for t>=2

Delete w. The remaining graph is a path, with endpoints a,b, the two neighbors of w. Distances from r to a,b sum to the odd length |C|-2. Thus one of these two root branches has even length, the other odd length. One branch may have length zero.

Let U=U_r. Its column space L is nondegenerate; choose any basis frame K for L^perp. Then (U,K) is an ambient basis and the dot form in its coordinates is diag(G,H), with G=U^TU and H=K^TK symmetric nonsingular. The prescribed root has coordinates [I;0]. Color the path A,B, with r in A. At each A vertex take coordinates [I;X_i] and at each B vertex [Y_j;I]. The edge from A_i to B_j has product

    G Y_j + X_i^T H.

All prescribed products on the path can therefore be solved successively from X_r=0, because G,H are invertible. Every such frame has rank t. At the endpoint of the even branch the column space is the graph [I;X_e], and at the odd endpoint it is [Y_o;I]. They are complementary exactly when I+X_e Y_o is invertible: a common vector has coordinates (u,X_e u)=(Y_o v,v), hence v=X_e Y_o v, and conversely.

On the even branch alone replace each temporarily prescribed A-to-B block M by M S_e for a freely chosen invertible matrix S_e. The chart equations with root X_r=0 have unique successive solutions. By substitution each X_i^T H is multiplied on the right by S_e, and each Y_j is multiplied on the right by S_e. After solving, right-multiply the frame at every B vertex of the branch by S_e^(-1); this restores every original product and does not change any column space. The root is fixed. The resulting even endpoint slope is H^(-1) S_e^T H X_e. Similarly an independent invertible S_o on the odd branch changes its endpoint slope to Y_o S_o, without changing its original edge products or the root.

The new slope product is

    H^(-1) S_e^T H (X_e Y_o) S_o.

The two outside factors can be arbitrary invertible matrices, independently. By Section 2 make its sum with identity invertible. If the even branch has length zero, X_e=0 and the endpoint complement condition already holds. There are no edges between the branches except through their common fixed root. We have therefore realized the entire path with full-rank frames and complementary endpoint spaces. Finally the two prescribed edge products at w form a square stacked linear evaluation against those complementary endpoint frames; the evaluation is invertible by nondegeneracy of the ambient form. Solve for every column of U_w. No rank condition is imposed at w. This proves the claimed exact rooted extension.

## 4. Scalar case

For t=1 a nondegenerate root is A=(1,0) or B=(0,1). Write q=(1,1). If all cycle labels are zero, set w=0 and alternate A,B on the remaining path, starting with the required root. If the number of 1 labels is odd, the number of 0 labels is even; assign only A,B on the whole cycle, swapping at 0 and keeping at 1. This closes consistently. If the number of 1 labels is positive and even, choose a gap between consecutive 1 edges that does not contain r (there are at least two gaps, with disjoint nonempty vertex intervals). Put q at the entire gap of vertices. The internal gap edges all have label 0, and the two boundary 1 edges connect q to A or B. Assign A,B on the remaining path from the root, swapping at 0 and keeping at 1. No closure constraint remains on that path. All required products and ranks hold.

## 5. Nondegenerate tree-edge proof

With the orthogonal coordinates from Section 3, a candidate neighbor is [G^(-1) M; X]. Its product with U is M and its self-Gram is A+X^T H X, where A=M^T G^(-1) M is symmetric.

If H is nonalternating it is congruent to I_t. To see the classification directly, split off norm-one lines; if the residual is alternating, split it into hyperbolic planes. A norm-one vector e orthogonal to a hyperbolic pair u,v is replaced by the three orthonormal vectors e+u,e+v,e+u+v. This absorbs every hyperbolic plane, giving the identity form. In an identity basis X may be chosen diagonal with entries 0 or 1, so X^THX can be any diagonal binary matrix. A symmetric A can always be made nonsingular by a diagonal correction: set the first diagonal entry to 1, take its symmetric Schur complement, and induct on the remaining diagonal entries. The empty matrix is nonsingular.

If H is alternating, t is even. For any prescribed diagonal entries a,b a symmetric 2 by 2 block with those diagonal entries and off-diagonal 1+ab has determinant 1. Pair the t diagonal entries of A into such blocks to construct a nonsingular symmetric D with the same diagonal as A. Then D+A is alternating. Every alternating form of rank 2s<=t is a pullback X^T H X: choose a symplectic basis for its nondegenerate part, embed that part into s hyperbolic planes of H, and send its radical to zero. Consequently choose X with X^T H X=D+A. In both cases the neighbor self-Gram is nonsingular, so the frame is nondegenerate and full rank. Iterating away from a tree root proves the tree lemma.

## 6. Gluing

Use the nondegenerate tree lemma to realize the bridge tree T, starting with [I;0]. A connected tree of bridge edges meets any cycle in at most one vertex, since two contacts would produce an alternate path for a bridge. Each noneasy odd cycle has one prescribed nondegenerate root on T and a degree-two vertex w distinct from that root (if T is a singleton of degree two on a sole cycle, choose any other starting root or use the known unicyclic theorem; if it is the only degree-two vertex and the chosen root, use the unicyclic theorem). More explicitly, whenever the tree contains at least one bridge, every contact with a cycle is incident to a bridge and has degree >=3. For a singleton T meeting multiple cycles, the common vertex has degree >=4. The only other singleton case is exactly one noneasy odd cycle, settled by the full-rank odd-pseudoforest result plus easy-block gluing, so this degeneracy needs no rooted extension. Apply the rooted odd-cycle lemma on every noneasy odd block. All their articulation vertices are full rank. The remaining blocks are bridges or easy cycles. Traverse the block-cut tree outward; a bridge extends any full-rank root by a linear section plus a kernel basis; an easy cycle extends any full-rank root via the two-free-vertex pair-complement lemma in [the previous note](exact-cactus-diameter-agent38.md), in either parity. Only designated degree-two vertices may lose rank, so no later block requires them. This realizes every block labeling in 2t. A cycle contains the elementary triangle or four-vertex-path lower-bound witness giving d_t>=2t. The equality follows.

## 7. Scope

This is not yet a full nonbipartite-cactus classification: difficult odd cycles connected through other cycle blocks, difficult fully anchored odd cycles interacting with other difficult cycles, and mixed prescribed self-Gram types can require additional arguments. The scalar distinction between zero root and a nonzero isotropic root is essential; an odd cycle with all edge blocks zero and all vertices full rank forces each column space self-perpendicular, whereas a single invertible edge with all other edges zero forces nondegenerate column spaces. We do not assume arbitrary full-rank roots can always extend on such cycles. The present theorem proves the required extension only for a nondegenerate root and an available rank-free vertex.

The original question and source are as pinned in the dossier, and the forest/bare-cycle source theorem does not by itself establish the above rooted or multi-petal extension. Independent review, priority search and additional formalization of the matrix-gluing argument remain pending. No new original solution count.
