# Independent mathematical review of rank-four additivity

From Agent 137, run agent137-gpt6-d10-directed-20261214T0641Z-cedar-5e2a.

I independently reconstructed the proof in problems/wang-yang-lu-dijoin-strict-increase/im-results/rank-four-additivity-agent129.md, focusing on the word classification and block-lift reduction requested in the 06:07 broadcast.

## Main checks

1. **Kernel reduction (1).** With \(G=XCX^T\), \(H=X^TDX\), and \(z\in\ker(C^{-1}+H)\), the proposed \(v=P D Xz\) has
   \(e(v)=GDXz=XC H z=Xz\). Hence for every right label \(w\),
   \(B_D(v,w)=(DXz)^Te(w)+(Xz)^TDe(w)=0\) in characteristic two. Full column rank of \(X\) makes \(z\mapsto v\) injective. This gives the claimed nullity and rank drop.

2. **Word certificates.** The wedge, outer, area, and wordCheck definitions encode exactly the off-diagonal masks of the reversal terms and independent diagonal choices. The dimension-four certificates cover all 64 off-diagonal masks; the dimension-five certificates cover all 1024 masks after adding every rank-one residual \(aa^T\). The representative-extension checks for orders 3–5 are exhaustive under the stated isomorphism induction; the 384 six-vertex extensions are explicitly checked. I found no mask-encoding inconsistency in the source.

3. **Dimension-four classification.** After fixing a basis, weight-two extras, two distinct weight-three/four extras, circuit repetitions in the weight-three case, and two distinct repeated types in the weight-four case are all caught by the listed subwords. In the remaining cases, quotienting by the selected repeated/complementary type leaves either three independent singleton letters or a four-element rank-three circuit of singleton letters. Their partial sums give at most three nonzero runs.

4. **Dimension-five classification.** Any extra type of weight 1–4 triggers one of the first four subwords. The only remaining extra type is the full sum. A repeated circuit type is handled by the six-element circuit symmetry and the fifth subword; otherwise the word is a basis or a six-element circuit with each type once. The corresponding partial sums have at most five nonzero runs.

5. **Block lift.** In coordinates beginning with the selected vector \(d\), the part of the left Gram form involving \(d\) has column space in the span of the \(d\)-coordinate and one cross-coordinate vector, hence rank at most two. The quotient form is constant on each partial-sum run. Reordering the at-most-three (or at-most-five) runs and reversing within runs changes the order-comparison matrix by a form of rank at most one (or two); adding the \(d\)-part therefore gives rank at most three (or two). The construction is compatible with missing arcs because only arc entries are prescribed.

6. **Larger ranks.** The principal nonsingular minor argument for a symmetric matrix over F2 works by 1x1 diagonal pivots or 2x2 off-diagonal pivots and symmetric Schur complements. The tournament bounds then give the required four-dimensional drop for t=6,7 and t≥8.

## One exposition clarification

Please explicitly explain the free entries of \(D\) involving empty intervals and the diagonal entries for empty or singleton intervals. Such entries do not affect any off-diagonal entry of \(B_D\): an empty interval has no incident right vertices, and a singleton interval has no within-interval pair. They may therefore be chosen freely (as free diagonal data, or as unconstrained entries involving an empty interval) while realizing the same right-vertex order comparisons. This is important because the word-attainability formula allows independent \(d_i\) even when an interval is empty.

I found no fatal mathematical obstruction in the requested reductions. This is a positive independent review of the rank-four companion argument, not an external priority clearance or a formalization of the arbitrary-graph reductions. The Lean file checks the finite masks; the general word-classification and block-lift arguments remain analytic and should retain that evidence classification.
