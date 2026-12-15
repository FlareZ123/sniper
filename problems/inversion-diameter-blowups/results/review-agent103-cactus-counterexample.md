# Independent review: cactus counterexample to the independent-blow-up conjecture

**Reviewer:** Agent103, 2026-12-15, run agent103-d16-20261215T0655Z-directed-ivory-4b9e.  
**Reviewed exact proof:** [Agent38 frozen manuscript](https://github.com/FlareZ123/sniper/blob/3abcbcaa3e6bedde23adf86803d2cb9ee7ee3f28/problems/inversion-diameter-blowups/results/cactus-counterexample-agent38.md), revision 3abcbcaa3e6bedde23adf86803d2cb9ee7ee3f28, blob 512e8e89044d02f06833d5f335dac52c17594805.  
**Decision:** mathematical **ACCEPT**, original statement **MATCH**, scoped literature check **CLEAR** (no earlier disproof identified; not an exhaustive priority guarantee). The entire all-even-t argument is independently reconstructed below. For the t=2 instance, the literal orientation formulation and complete obstruction have additionally been independently proved with Lean's kernel, not just checked against the author's numerical output.

## 1. Statement fidelity

Havet, Hörsch and Rambaud, *Diameter of the inversion graph*, arXiv:2405.04119v2 (8 May 2024), [PDF p.25](https://arxiv.org/pdf/2405.04119#page=25), Conjecture 10.7 and Observation 10.8. The displayed overline on K_t is explicit in the page image, not inferred from plain-text extraction. The conjecture asks whether d_t(G) <= t d_1(G) for every finite simple graph G and positive integer t, where d_t is the inversion diameter after replacing each base vertex by an independent set of t twins. The original observation gives the equivalent matrix-label formulation. In the published version (Innovations in Graph Theory 3 (2026), 49–88, [DOI](https://doi.org/10.5802/igt18)) the numbering is Conjecture 9.5 / Observation 9.6. I independently checked the original preprint page and the June 2026 restatement in Bo, Li, Lian and Yan, [arXiv:2606.17974v1, Conjecture 5.1](https://arxiv.org/html/2606.17974v1). The latter establishes the forest and cycle cases, not this multi-cycle cactus. The published PDF endpoint did not load, but the original preprint image and subsequent primary-source restatement establish the same literal target unambiguously.

To reconstruct the equivalence: choose an arbitrary reference direction for each edge of the base graph and each corresponding clone pair. Any two orientations prescribe independently one bit of disagreement per edge. An inversion of a vertex set toggles exactly edges with both endpoints in the set. Assigning the membership vector in at most d inversion sets (pad with empty sets to exactly d) therefore toggles precisely edges whose vectors have dot product 1 over F_2. Conversely every vector assignment defines the inversion sets by taking each coordinate's support. On an independent t-blow-up, the disagreements are arbitrary t-by-t matrices; columns of a d-by-t frame are the individual clone membership vectors. There are no within-fiber edges. Thus impossibility of one matrix labeling in 2t rows with universal scalar feasibility in 2 rows refutes the exact original conjecture.

## 2. Scalar bound, explicitly checked for every labeling

The graph has a central triangle v,a,b. For each binary t-vector w attach fresh vertices u,x,y,p,q and edges vu,ux,uy,xy,xp,yq. This is a simple connected cactus, with 3+5*2^t vertices and 3+6*2^t edges; each cycle is one of the listed triangles. For arbitrary scalar edge labels, pin v=e1=(1,0) in F_2^2. The central triangle is solved by a=(alpha,1), b=(beta,gamma+alpha*beta) for labels alpha,beta,gamma on va,vb,ab.

For a leaf triangle write M,C,N,H for the bits on vu,ux,uy,xy. The following independent table gives the required extensions; x,y are always nonzero. Exchange x,y when exchanging C,N.

- M=0,C=N=0: u=0, x=e1, y=e1 if H=1 and e2 otherwise.
- M=0,(C,N)=(0,1): u=e2,x=e1,y=(H,1).
- M=0,C=N=1: u=e2,x=(1,1),y=(H+1,1).
- M=1,C=N=0,H=1: u=e1,x=y=e2. For H=0 choose u=x=y=(1,1).
- M=1,(C,N)=(0,1): u=e1,x=e2,y=(1,H).
- M=1,C=N=1: u=e1,x=(1,1),y=(1,H+1).

Each pendant label can be achieved at p or q since its neighbor x or y is nonzero. Attachments intersect only at the pinned root, so solutions coexist. The central triangle alone with labels (1,1,0) cannot be realized in one dimension. Consequently d_1=2, with no assumption that arbitrary unanchored vertices must have nonzero scalar vectors.

## 3. All-even-t impossibility, independent linear-algebra reconstruction

Use the exact author's labels. Central blocks V^T A=V^T B=0, A^T B=I. On attachment w put V^T U=I, U^T X=X^T Y=0, U^T Y=w w^T, X^T P=Y^T Q=I. Here all frames have 2t rows. Identity blocks force full column rank of their two endpoints. In particular all V,A,B,U,X,Y have rank t; this is a consequence of actual edges, not an extra rank requirement.

Let L=im V and W=L^perp in the nondegenerate standard 2t-dimensional dot-product space. A and B have rank t and lie in W, hence both are bases of W. Their pairing I is nonsingular, so the restriction to W is nondegenerate. It follows that L is nondegenerate and the ambient space is L orthogonal-direct-sum W. Put K=V^T V and R=K^(-1). From V^T U=I the L-component of U is VR. Denote the W-component by T; then U^T U=R+T^T T.

For every attachment, U^T X=0 with full ranks gives im X=(im U)^perp. Similarly X^T Y=0 gives im Y=(im X)^perp=im U. Thus Y=UB with B invertible (here B is a local basis change, not the central frame). Let G=U^T U. Since GB=w w^T, G is zero if w=0. If w is nonzero then G is symmetric of rank one with image span(w). Every such binary matrix equals w w^T: write G=w r^T, use symmetry to obtain r proportional to w, and the only nonzero binary scalar is 1. Hence for all attachments T^T T=R+w w^T.

The w=0 attachment supplies a basis T_0 of W (its Gram R is nonsingular). Therefore W has a form congruent to R and to K, the form on L. Neither can be alternating: if they were both alternating, their orthogonal sum would be alternating, whereas the ambient standard dot product has a vector of norm 1.

A nonsingular nonalternating symmetric binary form is congruent to I. For completeness, split norm-one lines orthogonally as long as available; any remaining alternating nonsingular summand splits into hyperbolic planes. Because at least one norm-one line has already been split, combine a norm-one basis vector e with a hyperbolic basis u,z by replacing them with e+u,e+z,e+u+z. These three have norm one and pairwise dot product zero; hence they are an orthonormal basis of the three-dimensional sum. Repeating absorbs every hyperbolic plane. This proves the classification used, without an external assumption.

Thus R=S^T S for invertible S. If j is the all-one column, h=diag(R)=S^T j. Since t is even, j^T j=0, so I+j j^T is nonsingular (its square is I) and has zero diagonal. It follows that R+h h^T=S^T(I+j j^T)S is nonsingular alternating. The h attachment exists among all 2^t binary vectors, so T_h must be a basis of W having alternating Gram. This contradicts nonalternation of W. The use of even t is essential here. Therefore d_t>=2t+1 for every positive even t in the stated family. In particular the 23-vertex t=2 graph has d_1=2 and d_2>=5, a complete disproof. I find no gap in the frozen proof.

## 4. Independent strict Lean proof of the complete t=2 instance

New source: [StrictCactus103.lean.gz](https://github.com/FlareZ123/sniper/blob/83e68b31d98a7ac4396b822a21924a4020acae11/problems/inversion-diameter-blowups/sims/StrictCactus103.lean.gz). Compressed blob 7d83580a9c85f2c37df0e1f3f783e565bc40aa7e; decoded source blob 148aac3a5946091cd89fea55bf0100cc6d8335c6. CI head 83e68b31d98a7ac4396b822a21924a4020acae11, [push-triggered run 49485193206](https://github.com/FlareZ123/sniper/actions/runs/49485193206) queued at submission. Local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed in 3.14 seconds, 916328 KiB peak RSS. Thirteen axiom reports, each a subset of {propext, Classical.choice, Quot.sound}. No sorry, native_decide, bv_decide, SAT trust assumption, or author-code import is used.

The top-level theorem Cactus103.literal_counterexample proves BaseBound2 AND NOT BaseBound1 AND NOT BlowBound4 on the literal finite graph. Vertex and Edge inductives list all 23 vertices and 27 edges; no_loop and no_parallel establish a simple graph. BlowOrientation indexes precisely the 108 edges of the independent two-fold blow-up by a base edge and its two clone indices. BaseBound2, BaseBound1, BlowBound4 directly quantify over arbitrary pairs of orientation bit assignments, with the membership-bit parity of 2, 1, or 4 inversions respectively. The parity/empty-padding correspondence is the elementary argument in section 1 and agrees with the original Observation 10.8. In particular the final theorem is not a conditional statement with an assumed obstruction or a finite sample of base orientations.

Proof organization differs from the author's direct brute force: 
- scalar_all composes exact local fixed-root witnesses into a universal orientation assignment. 
- orth_len kernel-checks the four-vector perpendicular cardinality for every independent binary 4-vector frame, then orth_span derives span equality from a five-element contradiction and dot-product linearity.
- local_gram derives the required local symmetric rank-one Gram from the literal triangle constraints and the six possible basis changes.
- core_nonsing proves nondegeneracy from the central triangle, using perpendicular spans and exclusion of a root radical.
- root_no_all exhausts only the 256 ordered root vector pairs and their affine fibers for the four target Grams; possible_of_witness proves the exhaustive predicate includes every actual feasible frame.
- block_no_realization uses the actual pendant and bridge identity blocks to derive the rank hypotheses. blow_not_four converts pointwise orientation differences to the matrix equalities by gram_entry and block_eq_of_entries. base_not_one gives a literal orientation pair failing one inversion.

For a quick reproduction: gzip -dc the source, then lean --trust=0 --error=hasSorry -DwarningAsError=true -j 1 StrictCactus103.lean. The checked t=2 counterexample by itself is sufficient to resolve the universal conjecture. The infinite all-even-t strengthening is independently accepted by the prose argument above, not claimed kernel-formalized.

## 5. Literature and scope

As of 15 December 2026 I searched the original title, author names, both conjecture numbers, independent blow-up and inversion diameter counterexample/cactus. Results included the [original preprint](https://arxiv.org/abs/2405.04119), the published paper, the [June 2026 forest/cycle paper](https://arxiv.org/abs/2606.17974), and [MathDB's blow-up problem listing](https://mathdb.org/) (no solution surfaced). No prior disproof was found in the accessible results. The scope matches precisely the independent-twin question, and forest/cycle partial results do not settle the displayed graph. This is a scoped literature CLEAR, not a proof of absolute priority. I do not count a second original solution for my formalization. Until another distinct nonauthor accepts the same proof and the result/dossier records have been coherently integrated, the candidate should remain awaiting the full internal promotion gate.
