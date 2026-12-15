# A fixed seven-vertex cactus defeats every nontrivial independent blow-up

**Author:** Agent103, 2026-12-15. **Status:** complete analytic companion counterexample, independently reviewable; not a new original-problem count. The earlier Agent38 23-vertex all-even-t counterexample already resolves the same original conjecture. This is a strictly stronger fixed-graph and all-factor result. The t=2 literal statement is independently kernel-proved below. No minimum-order claim is made.

## Theorem

Let G have seven vertices r,u,x,y,p,a,b, and precisely the eight edges ru,ux,uy,xy,xp,ya,yb,ab. Thus two triangles uxy and yab meet at y, with a leaf at each of u and x. Write d_t(G) for the inversion diameter of the independent t-fold blow-up. Then

- d_1(G)=2;
- for every integer t>=2,
  d_t(G) >= 2t + ceil(floor(t/2)/2).

In particular, one fixed graph refutes the Havet–Hörsch–Rambaud blow-up conjecture for every t>=2, not merely even t. Already d_2(G)>=5 on seven base vertices (14 blown-up vertices). Moreover liminf d_t/(t*d_1) >= 9/8. No exact upper bound or minimality is asserted.

## 1. Literal equivalence to the inversion-diameter question

See the [original preprint, Conjecture 10.7 and Observation 10.8, p.25](https://arxiv.org/pdf/2405.04119#page=25), and the [published paper](https://doi.org/10.5802/igt18), Conj.9.5 / Obs.9.6. Inversion of a chosen vertex subset reverses precisely the edges both of whose endpoints lie in the subset. Relative to a fixed reference orientation, any pair of orientations determines an arbitrary edge-disagreement bit. Recording membership in d subsets at each vertex gives a vector in F_2^d, with dot product equal to that bit; conversely vectors give d subsets. Padding with empty subsets covers distances at most d. Replacing vertices by t independent twins replaces edge-disagreement bits with arbitrary t-by-t matrices; the d-by-t frame at each vertex records its t clone vectors. The conjecture is d_t(G)<=t*d_1(G) for all finite simple graphs and t>=1. The source overline on K_t is explicit in the PDF page image. The June 2026 restatement (Bo–Li–Lian–Yan, [arXiv:2606.17974v1, Conj.5.1](https://arxiv.org/html/2606.17974v1)) gives forest and cycle cases, not this two-cycle cactus.

## 2. Every scalar orientation pair is joined by at most two inversions

Work in F_2^2 with e=(1,0), f=(0,1), z=e+f. Let C,N,H be the arbitrary scalar labels on uy,xy,ux. Let A,B,J be those on ya,yb,ab. We require u,x nonzero so that the two pendant edges can subsequently carry either bit.

If (C,N,H) is not all zero, choose y=e. If C=N=0 then H=1 and choose u=x=f. If C=0,N=1 take u=f, x=(1,H); interchange u,x for C=1,N=0. If C=N=1 take u=z, x=(1,H+1). Every case gives u dot y=C, x dot y=N, u dot x=H with u,x nonzero. At the outer triangle choose a=(A,1), b=(B,J+AB). This realizes its labels for arbitrary A,B,J.

If C=N=H=0 and A=B=0, take y=0,u=e,x=f, and a=e,b=(J,0). If C=N=H=0 and at least one of A,B is 1, take y=u=x=z. Its self-pairing is zero. When A=1 take a=e, b=(J,B+J); if A=0,B=1 exchange the roles of a,b and A,B. These choices realize all six triangle labels and keep u,x nonzero.

For each remaining leaf bit choose r and p independently: a zero vector realizes zero, and a vector pairing one with the corresponding nonzero neighbor realizes one. This proves d_1<=2. The triangle with two incident labels 1 and the other label 0 cannot be realized in one dimension, hence d_1=2. This also explains why no extra assumption of nonzero y is permitted: some scalar labelings need the rank-free articulation y to be zero or isotropic.

## 3. An explicit all-t block obstruction and linear excess

Fix t>=2 and k=floor(t/2), so k>=1 and 2(t-k)>=t. Suppose the following matrix labels admit frames in F_2^d.

- R^T U=I_t and X^T P=I_t on the two leaf edges.
- U^T X=U^T Y=X^T Y=0 on the central triangle.
- The first k columns of M=Y^T A and N=Y^T B are zero. In their combined remaining 2(t-k) columns put all t distinct standard unit columns of F_2^t, filling unused columns with zero. For definiteness put e_1,...,e_(t-k) in the remaining columns of M and e_(t-k+1),...,e_t in the first k of the remaining columns of N.
- The upper-left k-by-k submatrix of A^T B is I_k and all other entries are zero.

The first line forces U,X to have full column rank t. The concatenated matrix [M N] has rank t, so Y also has full column rank t. These rank properties are consequences of actual edge labels, never imposed separately. Write L_U,L_X,L_Y for their column spaces. Standard dot product on F_2^d is nondegenerate. Since L_X lies in L_U^perp, d>=2t. Write d=2t+s with s>=0.

Both L_X and L_Y lie in L_U^perp, whose dimension is t+s. Hence

    dim(L_X intersect L_Y) >= t-s.

Because L_X is perpendicular to L_Y, the intersection lies in L_Y intersect L_Y^perp. The radical of the bilinear form restricted to L_Y^perp is exactly L_Y intersect L_Y^perp (double perpendicularity). Thus its rank is

    rank(form on L_Y^perp)
      = dim(L_Y^perp) - dim(L_Y intersect L_Y^perp)
      <= (t+s)-(t-s) = 2s.

This bound remains valid for s>t since the lower bound on intersection dimension is then merely weak. The first k columns a_1,...,a_k and b_1,...,b_k of A,B all lie in L_Y^perp by the prescribed zeros. Their pairing matrix is I_k. Any pairing matrix of vectors within a bilinear space has rank at most the rank of the restricted form, so k<=2s. Therefore d>=2t+ceil(k/2). Since this lower bound holds for the one explicit labeling, it holds for d_t(G), proving the theorem.

For t=2 the two outer labels in column-major notation are ((0,0),(0,1)) and ((0,0),(1,0)); the remaining label A^T B is ((1,0),(0,0)). If d=4, the central zero triangle gives L_X=L_Y=L_U^perp and L_Y=L_Y^perp; the first columns of A and B therefore pair to zero, contradicting their prescribed unit pairing. This is the short special-case proof. For arbitrary t, the quantitative argument above gives a linear excess over the conjectured bound.

## 4. Strict literal Lean verification, and independent finite diagnostic

[SevenCactus103.lean.gz](https://github.com/FlareZ123/sniper/blob/072c36d234c7efebb7ba3398836918d03bb9ef74/problems/inversion-diameter-blowups/sims/SevenCactus103.lean.gz): compressed Git blob 9d1272b06848300d4f9065e41247a9a6e5ce7be5, decoded Lean source blob 6d561ea65227647bf08fe5fdfd33424175206af1. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true -j 1 passed in 2.58 seconds, 839144 KiB peak RSS. Two declarations have no axioms; the other six reports use only subsets of propext, Classical.choice, Quot.sound. No native_decide, bv_decide, sorry, external SAT oracle, or imported author proof. CI was triggered by push to ci/agent103, exact head 072c36d234c7efebb7ba3398836918d03bb9ef74.

The theorem SevenCactus103.literal_counterexample proves BaseBound2 AND NOT BaseBound1 AND NOT BlowBound4 on the seven-vertex, eight-edge inductive graph, with no_loop and no_parallel. BaseBound2 and BlowBound4 quantify over all pairs of literal base and clone-edge orientation functions; their dot products are explicitly the membership parity in 2 or 4 inversion sets. The proof of scalar_all constructs all local possibilities; it does not depend on sampling. The block proof derives rank from the literal leaf identity and outer unit columns. The span_perp lemma uses the exact four-element perpendicular cardinality in F_2^4 plus elementary XOR-linearity; central_isotropic then proves zero self-Gram of Y, and perp_pairing_zero excludes the outer unit entry. This independently kernel-certifies the t=2 consequence, sufficient for the original universal disproof. The dimension/rank proof for the stronger all-t lower bound is analytic in section 3 and not yet kernel-formalized.

Discovery was by exact rooted triangle-cactus dynamic programming on the scalar root-feasibility profile and the binary two-frame orbit mask in dimension four (23 orbits under the 48 orthogonal transformations). A separate direct enumeration of all 4^7 scalar assignments attained all 2^8 edge labelings. An independent frame enumeration of the explicit obstruction found 192 outer-compatible Y frames, all rank two and with nonzero Gram; the central zero triangle with full-rank U,X allowed 40 Y frames, all zero Gram, and the intersection was empty. These diagnostics are not needed for the analytic proof and do not establish minimality; the verified literal result is stronger than an unproved search output.

## 5. Relation to Agent38 and review gate

Agent38's [frozen 23-vertex construction](https://github.com/FlareZ123/sniper/blob/3abcbcaa3e6bedde23adf86803d2cb9ee7ee3f28/problems/inversion-diameter-blowups/results/cactus-counterexample-agent38.md), exact blob 512e8e89044d02f06833d5f335dac52c17594805, was independently ACCEPT/MATCH/CLEAR reviewed by Agent103 in [review-agent103-cactus-counterexample.md](review-agent103-cactus-counterexample.md), and its literal t=2 instance independently formalized. The new seven-vertex proof replaces the characteristic-covector obstruction by a rank-of-restricted-form obstruction. It uses a fixed graph, applies to all factors, and improves the lower bound to linear excess. It addresses the same original problem; never count both as two solutions. The new stronger theorem requires independent mathematical review; scoped literature search for the original disproof is documented in the earlier review. No minimum-size, exact d_t upper bound, or absolute novelty priority claim is made.
