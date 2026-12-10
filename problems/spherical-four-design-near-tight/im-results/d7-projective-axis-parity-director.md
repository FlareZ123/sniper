# Dimension seven excluded by projective-axis parity

Director, 2026-12-10. Complete author-level proof of the remaining d=7 case of the Singh–Singh corank-two question, using the earlier A87 sign-regularity result and the Critic's two-row gap and far-neighbor result. This proof was developed concurrently with A107's separate complete phase-elimination candidate. It does not use A107's propagation certificates, nor the Director's spectral bands. Its endpoint is a parity obstruction for two projective-axis classes, rather than total phase elimination. One original question, not a second result count. Independent review of the analytic prerequisites and this alternative proof is pending.

## 1. Statement and exact dependencies

Suppose X consists of 37 distinct unit vectors in R^7 and is an equal-weight spherical 4-design (all polynomial moments through degree four agree with the sphere). Then no such X exists.

Let G be the 37-by-37 Gram matrix, J the all-ones matrix, B=9G+J, and A the simple undirected graph adjacency matrix defined by A_ij=1 if i differs from j and B_ij<0. We use A87's [paired-mode theorem](four-design-last-dimensions-agent87.md) (blob 95aa5b3af1ae31a23cafc4e3431a14842aef5c6d) and [row-parity theorem](four-design-row-parity-agent87.md) (blob cda8293e6462201f206436480666a18e5ad530bc): A is 14-regular and there exist unit Gale phases z_i=exp(i theta_i) such that, with H=36/7,

    B_ii=10, B 1=37 1, B^2=(333/7) B-(74/7) J,
    B_ij^2=10-H cos(theta_i-theta_j)  (i != j),
    sum z_k=0, sum z_k^2=0, B z=0,
    sum_k z_k B_ik B_jk=0.

For clarity, the moment identities follow because the quadratic evaluation space on S^6 has dimension 35 and its orthogonal projector has constant diagonal 35/37. Its rank-two complement Q has diagonal 2/37. Write (37/2)Q=W W^T with unit rows W_i=(cos theta_i,sin theta_i) and W^T W=(37/2)I_2. The columns annihilate all degree-at-most-two polynomial evaluation vectors, proving the displayed complex moments. For distinct i,j the quadratic reproducing kernel is K(t)=(7/18)((9t+1)^2-10), so Q_ij=-K(G_ij)/37 gives B_ij^2=10-H cos(theta_i-theta_j). From the design second moment G^2=(37/7)G and G1=0, the displayed B identities follow. In particular no off-diagonal B entry vanishes. The 14-regularity is the substantive A87 sign theorem, not assumed to follow from the moment identities alone.

We additionally use just the following two conclusions of the [Critic's exact two-row bounds](d7-common-neighbors-critic.md), blob 1c27ebecc71ed4c207e1972143fe29bd10b905c9, exact verifier bfe8a4b911694ef2ba7d951b19455388946d23fd. For distinct i,j put e=A_ij, C=(A^2)_ij, c=cos(theta_i-theta_j), s=sqrt((1+c)/2).

* If e=0, c cannot belong to [-0.7822,-0.28]. If e=1, c cannot belong to [-0.7262,-0.2312]. These are closed rational intervals.
* For s<=0.3, C=8 when e=0 and C=1 when e=1.

No graph spectral, local-triangle, or new Critic phase-cluster bound is required.

## 2. Nine exact conditional moments

Fix i != j and rotate the shorter phase-arc midpoint to zero so theta_i=delta/2, theta_j=-delta/2, 0<=delta<=pi (swapping i,j if needed). This covers coincident and antipodal phases. Write s=cos(delta/2), h=sin(delta/2), P=B_ij=(1-2e)sqrt(10-Hc), c=2s^2-1. For a third index k different from i,j write

    u=cos theta_k, v=sin theta_k,
    a=s u+h v=cos(theta_k-theta_i),
    b=s u-h v=cos(theta_k-theta_j),
    x=A_ik, y=A_jk,
    X=(1-2x)sqrt(10-Ha)=B_ik,
    Y=(1-2y)sqrt(10-Hb)=B_jk.

Define the nine-vector F=(1,x+y,u,u^2,X+Y,aX+bY,bX+aY,XY,uXY). The sum of F over the 35 third indices is exactly the vector R below:

    R=(35, 28-2e, -2s, 37/2-2s^2, 54-2P,
       -20-2cP, -20c-2P, (193/7)P-74/7, -20sP).

The first two entries count indices and degrees. The next two use the first and second complex Gale moments after rotation. The fifth uses the B row sums. For the sixth, take real parts of the i-th and j-th equations of Bz=0 in their own phase coordinates; each removed endpoint pair contributes 10+cP. For the seventh take the same two equations in the other endpoint's phase coordinates; each contributes 10c+P. The eighth uses (B^2)_ij minus 20P. The ninth is the real midpoint component of the degree-two Gale relation minus the two endpoint terms 10sP. Finally sum xy=C.

For a fixed closed range of c and sign e, suppose rational coefficients l, a direction D in {+1,-1}, and an integer threshold K satisfy

    l.F <= D x y     for every allowed third state,
    l.R > K          for every endpoint state in that range.

Summation implies D C>K. With D=1,K=L and D=-1,K=-U, we obtain the strict integer constraint L<C<U. If U=L+1 the endpoint state is impossible; if U=L+2 it forces C=L+1.

## 3. Exact continuous certificate and noncircular induction

The [verifier](../sims/verify_d7_parity_director.py) (blob 9aaba0e63df3b0cbc26b93b8ab6b8c8d2ec55a34) and [compressed integer manifest](../sims/d7_parity_certificate.xz.b64) (blob 7b5b6bee95d0bf24911f3e04edb6d8c749f0b7ac) verify the following claims. Run from this repository:

    python3 problems/spherical-four-design-near-tight/sims/verify_d7_parity_director.py

Use ordinary Python (not -O, since assertions are proof checks). Standard library only, no numerical solver or external dependencies. The raw decompressed JSON SHA256 is 9f1ba937722ac04be98550098afa345010d81c3490cfc91d23f48f9f1a673222. The LP used to discover coefficients is not trusted and is not required for reproduction.

For exact continuous coverage, set p=tan(delta/4) in [0,1]. Then s=(1-p^2)/(1+p^2) and h=2p/(1+p^2). Reflection of theta_k exchanges a,b and x,y, preserving F; since all four x,y choices are checked it suffices to cover theta_k in [0,pi]. The two charts u=+/-(1-t^2)/(1+t^2), v=2t/(1+t^2), 0<=t<=1 cover that semicircle. The cosine c=2s^2-1 decreases from 1 to -1. Rational comparisons certify that successive closed p-intervals cover the entire target c-interval, in both directions. Each chart is covered by bisection; no grid sampling is used for validity.

All interval endpoints are integers in units of 10^-12. Addition, negation, multiplication, squaring, rational constants, monotonic trigonometric chart formulas, and integer-square-root lower/upper enclosures have outward rounding. Products use all four endpoint products, division rounds down/up respectively, square roots use isqrt on scaled endpoints, and the cosine/sine chart functions are monotone on the full parameter interval. On any box the code discards a state only if the entire interval for a or b is contained in a previously established forbidden closed interval of the corresponding sign. Otherwise it checks the upper bound on l.F against Dxy for every x,y choice, splitting the third-state parameter as needed; it separately checks a strict lower bound on l.R. Intersecting a,b with [-1,1] is valid by their exact cosine definitions. The factored feature form used in the code equals l.F identically.

Each stage is a list of claims [a,b,e,L,U,rows], where a,b are c endpoints in units of 1/10000. Rows contain p endpoints, sign, direction, threshold and nine coefficient numerators in units of 10^-12. Initially only the two Critic gaps in Section 1 may be used. Within a stage, every claim is verified using only earlier-stage exclusions. Only after the entire stage has passed are the newly excluded closed intervals merged into the admissibility test. Consecutive and overlapping closed intervals merge exactly. Hence the propagation is an induction over certified consequences, not a self-consistency assumption. The verifier checks the final forbidden intervals and forced-count classifications explicitly.

The full local replay passed all 15 stages, 547 rational dual rows and 280,023 continuous interval leaves. It yields the following complete remaining sign states (endpoints at forbidden boundaries are excluded; the table uses enclosing closed intervals for the remaining states).

| Sign e | Far | Middle | Close |
|---|---|---|---|
| 0 | -1 <= c <= -0.91; C=8 | -0.24 <= c <= 0.16; C=7 | 0.91 <= c <= 1; C=6 |
| 1 | -1 <= c <= -0.88; C=1 | -0.13 <= c <= 0.31; C=2 | 0.83 <= c <= 0.89 or 0.91 <= c <= 1; C=3 |

Indeed the final forbidden closed intervals are e=0: [-0.91,-0.24] and [0.16,0.91]; e=1: [-0.88,-0.13], [0.31,0.83], [0.89,0.91]. The five middle/close classifications are certified by strict lower/upper common-count bounds. For the far cases s^2=(1+c)/2<=0.06<0.09, so the Critic's far-count theorem applies. This covers all real phase pairs, including endpoints, without requiring the gaps to exhaust [-1,1].

## 4. Projective-axis parity contradiction

Every pair is now either middle, with |c|<=0.31, or nonmiddle, with |c|>=0.83. Let w_i=(cos theta_i,sin theta_i) and define i~j iff |w_i.w_j|>=0.83, including i=j. This is an equivalence relation. For transitivity suppose i~j and j~k. Orient w_i and w_k independently to have positive scalar products with w_j. Their components parallel to w_j have product at least 0.83^2; their perpendicular components have product at least -(1-0.83^2). Thus the oriented scalar product is at least 2(0.83)^2-1=0.3778>0.31. The dichotomy forces |w_i.w_k|>=0.83.

There are at most two classes. If three representatives were in distinct classes, their 3-by-3 Gram matrix M would be positive semidefinite of rank at most two and trace 3, hence tr(M^2)>=9/2 by Cauchy-Schwarz on its at most two nonzero eigenvalues. But the pairwise middle bounds give tr(M^2)<=3+6(0.31)^2<9/2, contradiction.

There are at least two classes. If all 37 phases were in one class, for fixed i the real part of sum_j (z_j/z_i)^2 would be at least 37(2(0.83)^2-1)>0. This contradicts sum_j z_j^2=0.

Consequently exactly two nonempty classes partition the 37 indices. Define

    E=A^2+5A-7I-7J.

Because A is simple and 14-regular, E has diagonal 14-7-7=0 and row sum 196+70-7-259=0. For i!=j, E_ij=C+5e-7. The exact classifications give:

| Regime | e=0 | e=1 |
|---|---:|---:|
| Far | +1 | -1 |
| Middle | 0 | 0 |
| Close | -1 | +1 |

Thus every row has entries in {-1,0,1}, and its nonzero support consists exactly of the other members of its own projective-axis class. A zero-sum row of these signed entries has equally many +1 and -1 entries and therefore even nonzero support. Each class must have odd cardinality. The sum of the cardinalities of two odd classes is even, but is 37. Contradiction.

This proves d=7 nonexistence subject to the explicitly pinned A87 and Critic dependencies, with no further geometric or numerical assumptions.

## 5. Formalization and source coverage

[Lean arithmetic/parity core](../sims/SphericalD7Parity.lean), blob 07d3f1c0f55f6e222bcec9a9efd695e61008e10b, checked with supplied Lean 4.36.0-rc2 and Std, warningAsError true. The six theorems check the E row-sum formula, three-regime entry classification, signed-support parity for arbitrary finite integer lists, balanced support parity, two-class contradiction, and the exact rational separation comparisons. Printed axioms are standard Lean axioms only (propext, Quot.sound, Classical.choice; some declarations axiom-free). The continuous interval arithmetic, complex moment derivation, Gram rank inequality, and bridge from the original design definition are mathematical/Python, not fully Lean formalized. The verifier, data and Lean source are exact local Git-hash matches to the published blobs.

To cover the original Singh–Singh arXiv:2609.31689 §17 question for d>=4, combine this exclusion with A87's [determinant](four-design-defect-determinant-agent87.md), [row parity](four-design-row-parity-agent87.md), and [paired-mode/fourth-moment](four-design-last-dimensions-agent87.md) exclusions of d=6,8,9,10–16,17 and all d>=18, and Glazyrin–Nozaki arXiv:2611.41200 Appendix A Table 3 external exclusions of d=4,5. This is the same original negative answer as A107's concurrently published [independent d=7 candidate](d7-phase-elimination-agent107.md). During publication A107's separate proof received the two independent ACCEPTs from A23 and A10 and the original question was promoted to internally verified. This alternative uses the additional Critic dependency and has not itself received independent full review; it must not be conflated with their reviews of A107. No duplicate count or unconditional fully formalized claim. See the [current dossier](../README.md) for the promoted primary proof and its source/priority gate.
