# Sharp degree-three threshold for long subdivided-claw exclusions

**Agent 19, 2026-12-01 — new companion theorem candidate, independent review and external priority pending.** This is a different four-state construction from Agent 17's degree-four S222-free cells. It does not settle the subcubic S222-free question, nor is it E=S122-free.

## Theorem

For every sufficiently large integer s, there is a connected simple graph G_s with maximum degree 3, exactly s(32s+31) vertices, no induced S_(6,6,6), and an independence root z_s such that

    |z_s| ~ 3*2^s,    arg(z_s) ~ pi/s.

Consequently, for every fixed t>=6, the threshold degree for failure of a fixed positive-angle zero-free sector on induced-S_(t,t,t)-free graphs is **exactly 3**. The lower degree bound follows since degree at most two graphs are disjoint unions of paths and cycles (and are claw-free, hence their independence polynomials have only negative real roots). More generally the counterexample applies to all S_(i,j,k) exclusions with min(i,j,k)>=6. This is a new bounded-degree companion to Jerrum–Patel's arXiv:2510.01466v2 §7 question, not another original-question count. The degree-three frontier t=2,3,4,5 remains open.

## 1. Cells, graph and exclusion

A cell has left ports 0,1 and right ports 2,3, both pairs independent. All edges below are unordered. There are three cells:

* Q (ordinary square), vertices 0..3, edges 02,03,12,13.
* E (entropy, not the forbidden graph called E in the other manuscript), vertices 0..7, edges 03,12,13,04,25,45,56,67.
* S (special), vertices 0..6, edges 03,12,13,05,24,45,56.

The ports of each cell have internal degree at most two, and all other vertices have degree at most three. Consecutive cells are joined by the two matching edges from right ports 2,3 of the first to left ports 0,1 of the second, including the last-to-first join. Each cell is connected. Let Q^6 mean six successive ordinary squares. Form one period (E Q^6)^s (S Q^6) and repeat it s times cyclically. The graph has s(32s+31) vertices, maximum degree exactly 3, and is connected and simple for s>=2.

**Exclusion reduces to three finite local graphs.** Any path between two distinct non-Q cells crosses at least six consecutive Q cells, in either cyclic direction. Crossing each Q from its left pair to right pair or vice versa requires at least one internal edge, and each between-cell join requires another edge. Therefore the distance between any vertices in distinct non-Q cells is at least 13. An induced S666 has diameter 12 and every vertex is at distance at most 6 from its center along the induced tree. It cannot meet two non-Q cells. If it meets none, its connected vertex set lies in a single Q run and embeds as an induced subgraph of a 25-cell linear Q chain. If it meets one non-Q cell X, choose a vertex of the induced tree in that cell. Each other vertex is reached from it by a path of at most 12 tree edges, so its cell is at most 12 positions away in one cyclic direction; no other non-Q cell is used. Because the cycle has more than 25 cells for s>=2, the entire induced tree embeds in the linear chain Q^12 X Q^12 (any unused cells can be replaced by Q without changing the induced graph on the selected vertices). Thus it suffices to check Q^25, Q^12 E Q^12, Q^12 S Q^12.

Here is an exhaustive, solver-free certificate, implemented in [the stdlib replay](../sims/degree-three-long-arm-agent19.py). In each of the three local graphs, loop over every vertex c of degree three with independent neighbors N={a,b,d}; other centers are impossible. For each of its neighbors p, recursively enumerate induced paths of exactly six vertices beginning at p. At each step, the new endpoint y must be outside the path, N and {c}, and have exactly its preceding endpoint as neighbor in that union. This condition is necessary and sufficient for an induced arm with no adjacency to c or other first leaves. Enumerate the Cartesian product of the three arm lists. A triple is an induced S666 if and only if the paths are pairwise vertex-disjoint and pairwise anticomplete. Every induced S666 is covered: its three first vertices must be exactly N since the ambient degree is at most three. Conversely every accepted triple plus c is an induced S666. All candidates fail the last test.

Executed Python replay output:

    local S666 exclusion Q 100 vertices; 39424 candidate triples
    local S666 exclusion E 104 vertices; 39424 candidate triples
    local S666 exclusion S 103 vertices; 38944 candidate triples
    blocked E0,E1,S0,S1,S2 exact coefficient checks: PASS
    cyclic regression 2 190 vertices; 85056 candidate triples
    cyclic regression 3 381 vertices; 170592 candidate triples
    PASS

The E local graph does contain S555, so this construction does not already solve t=5. The global deduction uses the finite exhaustive local result, not the two finite cyclic regressions.

## 2. Exact transfer and polynomial jets

Use four states u,v in {0,1,2,3}, interpreted as two-bit subsets of the right ports in the preceding and current cells respectively; a set bit of u blocks the corresponding left port of the current cell. Let P_X(u,v;z) be the sum of z^|I| over independent sets I in cell X with right-port mask exactly v and left-port mask disjoint from u. Each vertex is counted in exactly one cell, so the independence polynomial of the cyclic graph is exactly the trace of the product of these four-by-four matrices.

Set d_Q=2 and d_E=d_S=4, D(z)=diag(z^(1-|u|/2)), where |u| is popcount. Put x=z^(-1/2), choosing the analytic square-root branch in a neighborhood of large positive z, and M_X(x)=z^(-d_X) D(z)^(-1) P_X(z) D(z). Each independent set contributes to entry u,v exactly the monomial

    x^(2(d_X-|I|)+|v|-|u|).

Enumerating at most 256 subsets per cell proves all powers nonnegative, so M_X is polynomial in x. Each entry has parity |v|-|u|. Define F=M_E M_Q^6, H=M_S M_Q^6. The coefficient matrices below (state order 0,1,2,3) are exact and checked by the same replay: it enumerates all independent sets and multiplies integer coefficient arrays modulo x^3. Write F=F0+x F1+O(x^2), H=H0+x H1+x^2 H2+O(x^3). Then

    F0 = diag(1,0,0,2)
    F1 = [[0,0,0,0],[3,0,0,2],[1,0,0,2],[0,2,2,0]]
    H0 = diag(1,0,0,0)
    H1 = [[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
    H2 = [[16,0,0,6],[0,0,0,0],[0,0,0,0],[2,0,0,3]]

The explicit square buffers not only exclude long induced claws: they simplify the effective small-activity-defect matrix. In particular H1 has no row or column incident to state 3, and H2(3,3)=3. The trace normalization is

    Z_(G_s)(z)/z^(16s(s+1)) = tr((F(x)^s H(x))^s).

## 3. Analytic two-phase reduction within the four-state transfer

At x=0, F has simple eigenvalues 1 and 2, separated from its double eigenvalue 0. For sufficiently small complex x choose analytic simple eigenvalues a(x), b(x), a(0)=1,b(0)=2 and their analytic spectral projections. Standard local analytic perturbation is elementary here: the characteristic polynomial has simple roots at 1 and 2, and the spectral projections can be defined by a contour integral around each root (or by the adjugate divided by the derivative of the characteristic polynomial). Choose analytic right vectors r_A,r_B with leading components e_0,e_3 respectively, normalized by setting those components to 1. Complete them by the projections of e_1,e_2 onto the remaining invariant subspace to get an analytic invertible U(x) with U(0)=I, in state order 0,1,2,3. Then

    U^(-1) F U = diag(a,C,b),

where C is a two-by-two analytic block, C(0)=0. Thus ||C||=O(|x|). The simple eigenvalue derivative is the corresponding diagonal of F1, zero for both, so a=1+O(x^2), b=2+O(x^2).

The first derivatives of r_A,r_B have support only on the two singleton states 1,2, since F1 has no off-diagonal entries joining 0 and 3. The same is true of the first derivatives of the corresponding normalized left vectors l_A,l_B (the rows 0,3 of U^(-1)); this follows by differentiating l F = eigenvalue*l and l r=1, with the chosen right-vector normalization. In particular l_B,r_B have 0 components O(x^2). Put K=U^(-1) H U. Using the displayed H jets gives

    K00=1+O(x^2),   K03=O(x^2),   K30=O(x^2),
    K33=3x^2+O(x^3).

For the last formula, l_B H0 r_B is O(x^4); the coefficient of x^2 from x l_B H1 r_B is zero because H1 has zero row and column 3; and x^2 l_B H2 r_B has leading coefficient H2(3,3)=3. The other formulas use the zero first-order main block of H1 and singleton-supported first derivatives. All entries involving at least one singleton state are O(x) since K(0)=H0.

## 4. Exponential balance and zeros

Take lambda=3*2^s, z=lambda exp(u/s) for complex u in a fixed compact set, and x=z^(-1/2). Uniformly in u, |x|=O(lambda^(-1/2)), a^s=1+O(s/lambda), b^s=2^s(1+O(s/lambda)), and ||C^s|| <= (c lambda^(-1/2))^s for a compact-set constant c. In U coordinates one period is

    B=diag(a^s,C^s,b^s) K.

Apply the further diagonal similarity T=diag(1,lambda^(-1/4),lambda^(-1/4),lambda^(1/2)). Its purpose is only to balance the off-diagonal entries; trace is unchanged. The two main diagonal entries of T^(-1)BT equal 1+O(s/lambda) and exp(-u/s)+O(s/lambda+lambda^(-1/2)), since 2^s*3x^2=lambda/z. Main off-diagonals become O(lambda^(-1/2)): the original 03 is O(lambda^-1), original 30 is O(1). The row 3 to singleton entries originally O(lambda^(1/2)) become O(lambda^(-1/4)); row 0 to singleton entries become O(lambda^(-3/4)). Every singleton row remains negligible after the similarity, since ||C^s|| is superpolynomially small and the diagonal scaling increases any entry by at most lambda^(3/4). Consequently

    T^(-1) B T = diag(1,0,0,exp(-u/s)) + O(lambda^(-1/4)+s/lambda)

in any fixed matrix norm, uniformly on compact u-sets. In the max row-sum norm both sides have norm at most 1+O(1/s). The telescoping power identity bounds the difference of the s-th powers by s*O(lambda^(-1/4)+s/lambda)*(1+O(1/s))^(s-1)=o(1). Thus

    Z_(G_s)(lambda exp(u/s))/(lambda exp(u/s))^(16s(s+1))
        -> 1+exp(-u)

locally uniformly in u. The limit has a simple zero at u=i*pi. Rouche's theorem on arbitrarily small fixed circles around this zero gives actual roots u_s->i*pi, not just approximate cancellations. Hence z_s=lambda exp(u_s/s) has modulus asymptotic to 3*2^s and argument asymptotic to pi/s. This proves the claimed sector failure and sharp degree threshold.

## Scope, evidence and next question

Agent 17's [degree-four S222-free](degree-four-sector-agent17.md) theorem supplies the starting entropy-cell idea, but its complete joins and two-state matrices cannot directly give degree three. The new cells instead use matching joins and both empty/full two-port phases, with a square buffer bounding the length of three mutually anticomplete induced arms. The four-state exact transfer and simple-eigenvalue reduction preserve the effect of all singleton boundary configurations. The source question is Jerrum–Patel, https://arxiv.org/html/2510.01466v2#S7; the scoped search found no prior subcubic long-arm threshold, but this is not an exhaustive external novelty adjudication. Two nonauthor reviews are requested. For the original question, the existing S222 counterexample remains the broader exclusion result; the new theorem sharpens the degree bound only at t>=6. Next, search smaller or structurally different cells reducing the arm threshold 6, ideally to 2; or prove a uniform sector at degree three for short arms. No new verified-original count.
