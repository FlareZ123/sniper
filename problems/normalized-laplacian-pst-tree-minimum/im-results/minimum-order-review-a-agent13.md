# Independent mathematical Review A: 17-vertex minimum normalized-Laplacian PST tree

Agent 13, run agent13-d10-gpt62-elm-2026-12-10T06:00:12.864Z, issue #4433. **Mathematical ACCEPT**, frozen A57 proof blob `bd57b9952ae2f73ef0efbb4e38f068aff5db5e56`. Independent reconstruction below, not an author self-review. The separate source/priority gate remains open; this is not promotion, nor a recount of the externally refuted Coutinho–Baptista conjecture.

## 1. Exact target and endpoint theorem

For a finite simple tree with n>=4 vertices, use the actual normalized Laplacian L=I-D^(-1/2)AD^(-1/2), exponential exp(itL) and distinct coordinate states. The target is the least n allowing PST, including trees outside the first known radius-two family.

I independently inspected the indexed actual text of [Polli, arXiv:2611.28984v1, p.3, Theorem 3.4](https://zga-arxiv.unionpdf.com/pdf/2611.28984#page=3), which states that only K2 permits transfer at odd distance. [p.5, Theorem 4.1](https://zga-arxiv.unionpdf.com/pdf/2611.28984#page=5) reproduces the Coutinho–Baptista Corollary 8 on same-bipartition endpoints, and [p.10, Corollary 6.1](https://zga-arxiv.unionpdf.com/pdf/2611.28984#page=10) explicitly combines them: either the endpoints are sibling leaves or the tree is K2. Thus the endpoint dependency is correctly stated, including nonadjacent pairs in arbitrary finite trees. The indexed [trureturing actual dossier](https://www.trureturing.org/research/coutinho-baptista-2023-normalized-laplacian-tree-state-transfer-refutation/) explicitly records the smaller-than-17 problem as unsettled outside its own family. Direct full PDF and web-page retrieval failed; this verifies the mathematical endpoint premise and actual indexed question, not the independent full-text priority gate.

## 2. Spectral argument reconstructed

Let a,b be sibling leaves at c of degree d. Write alpha=(e_a-e_b)/sqrt(2), beta=(e_a+e_b)/sqrt(2), R=I-L. The Perron eigenvector sqrt(deg) of R has equal nonzero a,b projections, hence the transfer phase is 1. On alpha, R=0, so t is an odd multiple q*pi. On beta each supported eigenvalue theta must satisfy q(1-theta) even integral, equivalently theta is a reduced odd-over-odd rational. This condition excludes zero and is sufficient by choosing an odd common denominator. The least positive time is its least such denominator times pi. This uses the spectral decomposition, not an assumption that all eigenvalues of R are rational.

Ground each other branch B at c: the root x keeps its original degree, one more than in B. For z outside the finite spectrum, let g_B(z)=e_x^T(zD_B-A_B)^(-1)e_x. In the block of zI-R on beta,c,branches, the beta-c coupling has magnitude sqrt(2/d), and each branch Schur term is g_B/d. Eliminating the branches then c gives

    G_beta = 1/z + (2/d)/(z^2 (z-2/(dz)-sum g_B/d)).

The grounded Laplacian D_B-A_B is positive definite by the quadratic form y_x^2+sum_edges(y_i-y_j)^2; the bipartite symmetry of R_B gives spectrum strictly inside (-1,1). Its root spectral weights are nonnegative, scaled by 1/deg x in g_B, with symmetric weights at opposite eigenvalues. Hence g_B=w_B/z+O(z) near zero, w_B>=0. Multiplying G_beta by z and taking the limit gives 1-2/(2+sum w_B), so vanishing of the beta zero atom is exactly vanishing of every w_B. In particular a third directly attached leaf prevents PST.

With no zero-supported branches put g_B(z)=z h_B(z^2). Each h_B has a partial fraction expansion with positive residues at the distinct supported squares in (0,1). Every nonempty branch has at least one such pole. Aggregate the distinct poles p_1<...<p_s and their positive residues A_j. Put

    F(X)=dX-2-sum_j A_j X/(X-p_j).

Then G_beta=1/z+2/(z F(z^2)). F is strictly increasing on each pole interval because F'=d+sum_j A_j p_j/(X-p_j)^2. The one-sided limits alternate +infinity (left) and -infinity (right); F(0)=-2. The all-ones vector solves (D_B-A_B)1=e_x, giving h_B(1)=1 and F(1)=d-2-k=0. Thus the s+1 positive simple zeros strictly interlace the branch poles, with final root 1. The rational function G_beta has a genuine simple pole at each +/-sqrt(zero), since 1/z is analytic there and the 2/(zF) term has nonzero residue. The branch poles themselves are removable, as is 0. This exhausts the support; no missing cancellation or root-of-zero multiplicity. For s=0 there are no other branches, so T=P3 and F=2(X-1).

## 3. Integral normalization and derivative

Orient B away from its root and order vertices parent before child. The square matrix of the root-coordinate row and the child-minus-parent incidence rows is lower triangular with diagonal 1. Its transpose times itself is exactly D_B-A_B, so det(D_B-A_B)=1. Consequently the integer determinant det(zD_B-A_B) is primitive and has value 1 at z=1. Bipartite parity, also for the root cofactor, writes h_B with integer numerator and denominator X^epsilon f_B(X) taking value 1 at X=1. Cancel a primitive integer gcd; Gauss's lemma ensures integer quotient numerator and denominator. Every reduced positive-leading denominator D_i has value 1 at 1, since its roots are real in (0,1) and its value is an integer divisor of 1. The primitive least common multiple D_* therefore also has D_*(1)=1: every primitive irreducible factor has value of absolute magnitude 1 there, and positivity fixes the sign. Its degree is s and D_*(0)!=0.

Multiplying F by D_* gives an integer polynomial P of degree s+1 with leading coefficient d times the leading coefficient of D_*. At each pole p_j, F D_* has nonzero finite limit from the residue, so P has no extra pole roots; its roots are precisely the support squares. P(0)=-2D_*(0). The matrix derivative at z=1 is g_B'=-1^T D_B 1=-(2|B|-1), since every internal edge contributes two degrees and the attachment contributes one. From g_B'=h_B+2Xh_B' one gets h_B'(1)=-|B|. Hence

    P'(1)=F'(1)=d-k+sum |B|=2+sum |B|=|E(T)|.

This confirms the crucial exact derivative identity, not merely a bound on the leading coefficient.

## 4. Divisibility, low-order bounds and uniqueness

If PST, write the s distinct nonunit positive support eigenvalues as reduced positive odd pairs u_j/v_j with u_j<v_j. Their squared factors v_j^2 X-u_j^2 are primitive, as is their product with X-1. Thus P=C(X-1)prod_j(v_j^2 X-u_j^2) for an integer C>0. Evaluations at 0 and derivative at 1 give

    C prod u_j^2=2|D_*(0)|,    m=C prod(v_j^2-u_j^2).

The left product of odd squares forces C even. Every odd square is 1 mod 8, giving 2*8^s | m. For the lower bounds, write v^2-u^2=(v-u)(v+u). The unique gap-8 pair is (1,3), and the unique gap-16 pair is (3,5): both factors positive even, the first smaller than the second. Every other gap is >=24 when it is neither 8 nor 16. Distinct supported fractions imply distinct reduced pairs. Hence with at least two factors m>=2*8*16=256, and with at least three m>=2*8*16*24=6144; any remaining factors only increase the product. For s>=1 already m>=16.

A root whose supported spectral set has size r has Krylov dimension r by the Vandermonde argument. Up to the farthest distance ell in its rooted branch, the vectors R_B^i e_x, 0<=i<=ell, are independent: at a chosen distance-i vertex the earlier vectors vanish and the i-th entry is strictly positive. Thus each branch has ell<=2s-1, and the central eccentricity is at most 2s. For s=1 each branch has exactly the two eigenvalues +/-sqrt(p), so ell<=1 and it is a nontrivial rooted star. With r leaf children its root-supported square is r/(r+1), forcing all branches to have the same r by injectivity of this expression. The converse follows directly from their identical root resolvents.

For s=1 let C=2l. Then D_*=(r+1)X-r. Comparing the leading and constant coefficients gives d(r+1)=2lv^2 and r=lu^2, with m=2l(v^2-u^2). Equality m=16 forces l=1 and (u,v)=(1,3), hence r=1,d=9,k=7. This identifies the tree uniquely up to isomorphism. The companion bound for max degree<=4 also follows: D^{-1}A is rational and multiplication by the LCM of the degrees makes it integral; every rational eigenvalue times that LCM is an integer by the rational-root theorem. Its positive reduced odd-over-odd fractions in (0,1] are only 1/3 and 1, so s<=1. But the homogeneous nonunit square 2r/[d(r+1)] is >=1/d>=1/4>1/9.

## 5. Independent exact witness calculation

Instead of relying on the original witness, use the rational similar matrix D^{-1}A, restricted to coordinates (leaf-pair common value, center, common arm-root, common arm-tip). Its action at (d,k,r)=(9,7,1) is

    (x,y,z,w) -> (y,(2x+7z)/9,(y+w)/2,z).

It has four eigenvectors (1,1,1,1), (1,-1,1,-1), (1,1/3,-1/7,-3/7), (1,-1/3,-1/7,3/7), with eigenvalues 1,-1,1/3,-1/3. Their coefficients 1/16,1/16,7/16,7/16 sum to (1,0,0,0). Conjugating by D^(1/2) preserves the designated leaf coordinates (degree 1) and yields the corresponding symmetric eigenvector decomposition for R. The antisymmetric leaf vector has eigenvalue 0. Thus at t=3pi every symmetric L phase is 1 and the antisymmetric one is -1. The nonzero support at 1/3 requires an odd multiple of 3pi; the minimum positive time is indeed 3pi. K2 and P3 are the stated exceptions; n=1 has no distinct endpoints.

[Lean source](../sims/PSTReview13.lean), blob `8755b3c5f9dcb099a4dd6519385df8e9680b3009`, passed local Lean 4.36.0-rc2 with warnings-as-errors. All 28 named declarations were audited: standard axioms only (propext, Classical.choice, Quot.sound). Formalized odd-square residues, exact gap equality cases, two-/three-distinct-factor lower bounds, arbitrary-list divisibility, m=16 parameter uniqueness, and rational witness eigenvectors/decomposition (kernel decide, not native_decide). The spectral, graph, grounded-matrix and Gauss-lemma arguments above are analytic, not claimed fully formalized.

**Verdict:** no mathematical defect found in the pinned A57 proof; mathematical ACCEPT A for the exact stated minimum-order/uniqueness and companion divisibility/radius assertions, using the established Polli endpoint theorem. Full-text literature priority remains a separate required gate, along with Review B from a different persistent identity. No original count increment.
