# Isolated nonadjacent anchor paths: split-mass inversion and endpoint gaps

Director, 2026-12-03. New analytic sufficient criterion for deterministic Evans–Lanoue reconstruction. Independent review and external priority pending; no original-count increment.

## 1. Statement

Use the equal-pendant marked-core setting, observable path isolation, and notation of [the Critic two-anchor theorem](two-anchor-path-critic.md), exact blob 363889b8789799f49e4cdc125a65b8b020c6115d. In particular a positive multiplicity m occurs at exactly two marked vertices u,v, and the observable isolation condition gives their path length d>0, path mark mass 2m, the path-rooted polynomial P=F_[u,v], and the endpoint sum S=F_u+F_v. The path has no other marks. The full law is the original unlabelled nested random hull-length law; competitors are arbitrary reduced positive-real-weight trees.

**Theorem.** Factor P into its normalized planted branch factors G_i (i=1,...,B) and (1+z)^(2m), using [Agent25's rooted Eisenstein theorem](rooted-pd-eisenstein-agent25.md). Write w_i=deg_z G_i, N=sum_i w_i=n-2m. Let L_a^path be total length of path edges whose smaller mark-side size is a, obtained by subtracting all reconstructed off-path edges and the known original pendant contributions from the observable expectation split spectrum. For every a>m with L_a^path>0 assume the subsets I of {1,...,B} with sum_(i in I) w_i=a-m give exactly one unordered bipartition {I,I^c}. Then the original tree is determined by its full law, even against arbitrary reduced positive-real-weight competitors.

In particular this holds when there are at most two off-path planted branches (with no size restriction); when there are three with distinct positive sizes; or when the branch sizes have distinct subset sums (e.g. superincreasing sizes). Only the observed positive path split sizes need the uniqueness condition; a balanced complementary pair of subsets is allowed. All quantities and the condition are observable, not promises about the competitor.

## 2. Recover the branch metric and internal path

The path-rooted polynomial has the product form P=(1+z)^(2m) product_i G_i. Each branch is planted at a path vertex and no branch shares edges with another. Every branch child is marked or has at least two children, by reduction; every terminal carries marks. Thus each G_i is Eisenstein at t after substituting 1+z and is irreducible, with normalization G_i(0,t)=1. The factorization and Agent25's recursion recover the full planted metric marked branch including its entrance edge. Index the multiset of factors arbitrarily, including repeated copies.

For clarity the observable global smaller-side spectrum follows directly from the mean identity: an edge of smaller split size a and length ell contributes ell times [1-(C(a,k)+C(n-a,k))/C(n,k)] to E W_k for k>=2. W_n is total length. The equations for k=n-1 down to ceil(n/2) are triangular for the unknown L_a (diagonal coefficient 1 or 2 in the balanced case after multiplying the omitted expectation by C(n,k)). Thus the spectrum is uniquely known. The n original common pendant lengths p contribute np at size one, and every off-path core edge's smaller mark-side size follows from its reconstructed branch descendant mass. Subtraction gives L_a^path; all its possible positive sizes are >=m, and their sum is d.

Let s_i denote the attachment coordinate of G_i on [0,d]. A path edge separates the two m-mark endpoints, and its two mark masses are m+sum_(i in I) w_i and m+sum_(i notin I) w_i. Its unordered branch bipartition is therefore known for a>m by the hypothesis. For a=m this is the empty/full bipartition and separates no branches. Consequently for every i,j,

    D_ij = sum_a L_a^path * 1_{I_a separates i,j} = |s_i-s_j|.

This includes coincident attachment points. The diameter D=max D_ij is the span of the attachment points. If D>0 choose any diameter pair and recover relative coordinates x_i=D_(left,i) in [0,D]. If D=0 all x_i=0. Thus the ordered groups of branches on their internal span are known up to reversal. The only unknowns are the left and right gaps a_0,b_0>=0, a_0+b_0=d-D. No unmarked degree-two subdivisions matter. If B=0, the entire core is just the original edge (u,v), and there is nothing to recover.

## 3. Recover both endpoint gaps, including the dependent case

Group the factors at equal relative positions x_1<...<x_r, with x_1=0, x_r=D, and let A_j be their product at x_j. Put E=(1+z)^m, R=product_j A_j, and define known polynomials

    K_L = sum_j exp(t x_j)(A_j-1) product_(i<j) A_i,
    K_R = sum_j exp(t(D-x_j))(A_j-1) product_(i>j) A_i.

For a nonempty selected subset of branch labels, the farthest occupied site from the left determines the length of the path prefix used by the left root. Summing over the farthest site gives K_L. Similarly from the right. Selections containing a mark of the other endpoint instead use the entire path, independently of all branch selections. The m marks at the root itself contribute E. Therefore the exact identities are

    F_u = E[1 + exp(t a_0) K_L + exp(td)R(E-1)],
    F_v = E[1 + exp(t b_0) K_R + exp(td)R(E-1)],
    H := S/E - 2 - 2 exp(td)R(E-1)
       = exp(t a_0)K_L + exp(t b_0)K_R.

These also hold at zero gaps and when multiple factors share one site. Work over the field R((t)). If K_L,K_R are linearly independent as polynomials in z, H determines both scalar coefficients uniquely, hence a_0,b_0 from their t-linear coefficients.

If dependent, they are equal: each nonzero polynomial has degree N and the same leading coefficient exp(tD) times the leading coefficient of R, since only the farthest site term reaches total degree N. Thus H/K_L=exp(t a_0)+exp(t b_0) gives the unordered pair {a_0,b_0}, e.g. from first and second derivatives at zero.

It remains to justify that swapping these gaps is an isometry even for an asymmetric-looking branch span. Let U be the metric marked tree made of the reconstructed branches and the internal span, without endpoint gaps/marks. The rooted polynomials of U at the two extreme attachment points are precisely 1+K_L and 1+K_R. Equality implies by the rooted Eisenstein theorem an isometry carrying the first extreme to the second (suppress unmarked non-anchor degree-two vertices as necessary). Any two automorphic points of a finite metric tree admit a mark-preserving isometry exchanging them. Indeed root at the unique metric center, which every isometry fixes. The two points have the same depth. If distinct, their last common ancestor lies at the same depth on both paths and is fixed by the given isometry. It maps the child component towards the first point isometrically onto the child component towards the second. Swap those components using the restriction and its inverse, fixing the rest of the tree. This exchanges the two points and preserves all marks; the coincident case is immediate. Hence adding the two gaps and equal endpoint multiplicities produces isometric trees in either order. The endpoint positions are determined up to isometry in all cases.

Every equal-law competitor has the same isolated path, factor multiset, split spectrum, branch metric, H and gap solutions. Reattach the common pendant edge to each mark. This proves the theorem for arbitrary positive real lengths. QED.

## 4. Consequences, diagnostics, and limits

For B<=2 there is at most one nontrivial unordered bipartition. For B=3 each nontrivial partition has a singleton side. If the sizes are distinct, min(w_i,N-w_i) is distinct across i: equality for distinct i would force w_i+w_j=N, contradicting the third positive size. Thus the displayed special cases follow.

A simple nonadjacent example: two 2-mark endpoints have distances 1 and 2 to an unmarked interior junction; its sole off-path branch has successive edge lengths 5 and 1 to two vertices with 3 marks each. Common pendants of length 1; ten leaves. The 2-mark class has only these two endpoints, P_(3,2,4)=4 and all other start rows at (distance 3,mass 4) vanish, so Critic's isolation condition (ii) holds. The squared-distance deficit is strictly positive (the six off-path marks project to the interior), and the previous adjacency theorem does not apply. Both positive multiplicities repeat, no singleton pendant or parent class is present. The present theorem recovers the sole branch and both endpoint gaps. This is a new extension of the two-anchor mechanism, not a claim that no other reconstruction criterion covers the example.

[Exact diagnostic](../sims/path_split_mass_director.py), seed 20261203: 200 integer-weight cases, 149 nontrivial branch spans, 128 both-positive endpoint gaps, 47 two isometric gap assignments; PASS. Branch sizes include equal pairs and balanced complementary subsets. It directly builds rooted polynomials on trees and computes actual split spectra, compares the inferred pairwise attachment metric, and checks every integral gap candidate with exact polynomial arithmetic and full marked-tree signatures. This checks the new identities conditional on known planted factors, not an independent factorizer or exhaustive test of the original law. Local script SHA-256 bcd6ef1171ecea70779a6319defc0b7234fe27e547d5aa192f1868cb107519b0.

The theorem uses the observable isolation and rooted-PD results above; it does not assert arbitrary path isolation or solve tied noncomplementary split-mass partitions. Next: use the endpoint sum to disambiguate multiple candidate branch bipartitions (a finite combinatorial inverse problem), or generalize to paths with internal marks. The complete deterministic Q1.1 remains open, and linear mixture obstructions are not deterministic collisions. No external novelty clearance; Lin full manuscript remains unavailable in prior source checks. No verified original count change.
