# Localized rank-one crossover bound and exact large-twin decomposition

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1, §5. Independent review and priority pending. No original count increment.

## Theorems

1. For every fixed c>2 log 2, all sufficiently large n and p=c/log n, every Seidel matrix outside the switching/complement class of J-I has E_p(S)>(n-1)^p+n-1. Thus the global limsup tau_n log n <= 2 log 2 = 1.3862943611..., improving [4 log 2-1](linear-twin-crossover-agent2.md).
2. (Structural theorem, useful independently.) Fix c>0, K<infinity and epsilon>0. If A is an adjacency matrix of order m<=n, p=c/log n, B=I+2A, and E_p(B)-m<=K, then for all sufficiently large n the graph is a union of a set of at most n^epsilon exceptional vertices and a bounded number (depending only on c,K,epsilon) of exact homogeneous twin classes. Each class induces a clique or independent set, and all its vertices have identical neighbors outside that class. In particular every sufficiently large near-minimizing Seidel matrix at any fixed c>0 has a switching/complement representative with at least a constant fraction of isolated vertices.

The sharp restricted lower constants 1 (singular-eligible orders) and c*=0.796812... (other orders) from [Agent 41](one-small-mode-crossover-agent41.md) are unchanged.

## 1. Integer spectral rank and bounded-rank approximation

Write Phi(z)=exp(z)-1-z. Since B=I+2A is nonsingular with odd integer determinant, sum_i Phi(p log|b_i|)<=E_p(B)-m<=K. In particular the number of b_i outside 1/2<=|b_i|<=3/2 is O(log^2 n). On the remaining band, sum_i (|b_i|-1)^2=O(log^2 n), by Phi(z)>=constant*z^2 for bounded z and the Lipschitz bound between |b_i|-1 and log|b_i| there.

The integer symmetric matrix A(A+I) has eigenvalues (b_i^2-1)/4. On the band each nonzero magnitude is <=5/16; outside it each magnitude is <=n^2. The absolute product of nonzero eigenvalues of an integer symmetric matrix is a positive integer (a nonzero characteristic coefficient). Taking logarithms proves rank A(A+I)=O(log^3 n). In particular the number of positive adjacency eigenvalues is O(log^3 n).

For any fixed delta>0 the number of adjacency eigenvalues with magnitude >=n^delta is bounded, since then |b_i|>=n^delta and the corresponding Phi term is at least Phi(c delta)>0. Keep those eigenvalues in a symmetric matrix U of bounded rank. Let P be the orthogonal spectral projection onto nonexceptional negative b_i; it is disjoint from U's spectral support for large n. Then

    A = U-P+E,    ||E||_F^2=O(n^(2 delta) log^2 n).

Indeed on the nonexceptional band the residual eigenvalue magnitude is ||b_i|-1|/2, and the O(log^2 n) remaining unretained exceptional eigenvalues have magnitude <n^delta. The squared sum of each row and column of P is <=1.

## 2. Exact mixed-twin decomposition (proof of Theorem 2)

Choose delta<epsilon/3 and let t=rank U=O(1). Fix a sufficiently small constant eta>0, for instance 1/[100(t+1)]. Discard all rows/vertices with E row norm >eta, at most O(n^(2 delta) log^2 n). Choose a maximum-absolute-determinant t by t minor of U (the rank-zero case uses the empty minor). Every column is a linear combination of its selected columns with all coefficients of magnitude <=1 by Cramer's rule. Discard every vertex whose row has a P entry of magnitude >eta in one of these t pivot columns; there are O(t/eta^2) such vertices. Partition the remaining vertices according to their binary adjacency entries in the pivot columns. There are at most 2^t classes. For two rows in the same class, their U entries in pivot columns differ by <=4 eta, hence their U entries in every column differ by <=4t eta.

Discard classes of size <=eta^(-2), adding only O(1) vertices to the exceptional set C0. Write R0 for the remaining vertices. Symmetry of U shows that its entries across each pair of classes differ by <=8t eta. In every such block at least one entry has |P_ij|<=eta (the class sizes exceed the bound on large entries in each P row). At that entry U differs from a binary value H_ab by <=2 eta. Thus every entry of U in the block differs from H_ab by <=(8t+2)eta; choose these bits symmetrically, including diagonal blocks. At each position with |P_ij|<=eta the actual binary adjacency entry equals the template bit, since its distance to that bit is <1. Consequently in the induced graph on R0 the block-constant symmetric binary matrix H (including its template diagonal) differs from A_R0 in only O(1) positions per row. The rank of H is bounded by the class count.

We now remove the discrepancies exactly, not just approximately. Put Delta=A_R0-H. Its diagonal entries belong to {0,-1}, its off-diagonal entries are 0,+1,-1, and its row support is bounded. The diagonal entry of Delta^2+Delta at i is exactly the number of off-diagonal discrepancies incident to i. Also

    rank(Delta^2+Delta) <= rank(A_R0^2+A_R0)+3 rank H
                         <= rank(A^2+A)+|C0|+3 rank H.

The second inequality follows by compressing A^2+A to R0 and subtracting A[R0,C0] A[C0,R0]. The matrix Delta^2+Delta has bounded row support. Among vertices with nonzero diagonal entry, greedily take an independent set in its off-diagonal support graph of size at least a fixed fraction of their number. The corresponding principal submatrix is invertible diagonal. Hence the number of vertices incident to an off-diagonal discrepancy is O(log^3 n+|C0|). Mark them all for deletion.

For every column j in C0, the U values across each retained class differ by <=4t eta; choose one position with |P_ij|<=eta to define its typical binary adjacency bit. Every other position with |P_ij|<=eta agrees with it. Mark all outlier vertices in that column, at most O(1) per class and column. There are O(|C0|) additional marked vertices. Move all marked vertices into the exceptional set C. Its size is O(n^(2 delta)log^2 n+log^3 n)<=n^epsilon eventually. The vertices retained in each class have exact template adjacency to every vertex originally in R0, even the now-marked vertices (all endpoints of internal discrepancies were marked), and exact constant adjacency to every vertex of C0. Thus they are full homogeneous twin classes in the original graph. This proves Theorem 2.

For a Seidel counterexample E_p(S)<=(n-1)^p+n-1, write B=J-S=I+2A. Positive rank-one interlacing gives E_p(B)<=E_p(S)+n^p: on the positive half-line the disjoint eigenvalue displacement intervals have total length <=n, so their p-power increase is <=n^p by integrating the decreasing derivative p x^(p-1); negative displacements of absolute value only reduce energy. Thus E_p(B)-n=O(1). Apply the structural theorem with epsilon=1/2. A homogeneous class of at least a fixed fraction of n exists. Complement if this class is a clique, then switch its common neighborhood, making the entire class isolated. Seidel energy is invariant under these operations. This proves the final structural assertion for every c>0.

## 3. Core compression and independent-row types

With N>=a n isolates and m=n-N nonisolated vertices in the new representative, let B=I_m+2A be the core matrix, D=B+J_m/(N-1), h=m/(N-1). The exact isolate quotient and dimension-free congruence estimate are in [the previous proof](linear-twin-crossover-agent2.md), §3:

    E_p(S)-(n-1)^p-(n-1) = E_p(D)-m + o(1),

with error o(p^2) if m=n^(beta+o(1)) for beta<1. For completeness, the quotient is congruent to diag(-D,N-1) by the shear with off-diagonal vector sqrt(N)1/(N-1). Its only two nonunit singular values are exp(+-theta), theta=arsinh(sqrt(Nm)/(2(N-1))). The dimension-free congruence error is at most 4p theta exp(2p theta)||diag(-D,N-1)||^p, obtained by factoring into one-coordinate stretches and contractions and bounding the total change of log singular values via exterior powers. Replacing (N-1)^p by (n-1)^p has the same error orders. Rank-one interlacing gives E_p(B)-E_p(D)<=h^p, hence E_p(B)-m=O(1). All §1 estimates apply.

Pass to a subsequence so beta=lim log m/log n and gamma=lim log e/log n exist, where e counts core edges. The nontriviality assumption gives m>=2, e>=m/2, so beta<=gamma<=2beta. If gamma=0 the previous [subpolynomial-core bound](one-small-mode-crossover-agent41.md) already excludes c>1; below we also explain this endpoint.

For gamma>0 we produce an independent set R whose complement C has size k<=n^(gamma/2+o(1)), with bounded rank of Y=A[R,C]. An induced matching of size l yields l positive adjacency eigenvalues by principal interlacing, hence l=O(log^3 n). The conflict graph on M edges of a maximum matching has at most e edges and an independent set of size >=M^2/(M+2e), by the random-order local-minimum argument and Cauchy. Thus M=O(l+sqrt(le)). Its endpoints are a vertex cover C0 of size <=n^(gamma/2+o(1)); the remaining set is independent. By Theorem 2 with any epsilon<gamma/2, enlarge C0 by the n^epsilon exceptional vertices. On the remaining independent set R, the original exact twin classes restrict to at most a bounded number of row types of Y. Thus rank Y is bounded. This argument works even if R is empty.

## 4. Localized small-eigenvalue motion

Consider B(u)=B+u J_m/(N-1), 0<=u<=1. For every normalized eigenvector v=(v_C,w_R) of B(u) with eigenvalue b in [-1/2,1/2], we claim

    |1^T v|^2 <= K0 k,

where K0 is independent of n,u,b. Here is the key bounded-coefficient regression argument.

Let Y0 consist of t independent columns of Y spanning its column space, where t is bounded. Let P_Y denote the orthogonal projection onto that space. Write P_Y 1_R=Y0 z. The regression coefficients satisfy |z_j|<=t!: the normal equations give z=(Y0^T Y0)^(-1)Y0^T 1, and Cauchy-Binet expresses each Cramer ratio as a convex combination over nonsingular t-row minors of the corresponding interpolation coefficient. The weights are proportional to the squared determinants of those minors. Their determinants are nonzero integers and the numerator determinants of binary matrices are bounded by t!. The rank-zero case uses an empty vector z. This bound is valid regardless of class-size ratios (one could equivalently use weighted regression on the distinct row types).

Put q=u/(N-1), s=1^T v. The independent-set eigen-equations give

    (b-1)w=2Y v_C+q s 1_R,
    2Y^T w=(b I-B_C)v_C-q s 1_C.

Projection of the first onto the orthogonal complement of col Y gives

    1_R^T w = z^T Y0^T w + q s ||(I-P_Y)1_R||^2/(b-1).

Substitute the selected-column equations from the second. Then

    s [1 + q ||(I-P_Y)1_R||^2/(1-b) + (q/2) sum_j z_j]
       = 1_C^T v_C + (1/2) z^T [(b I-B_C)v_C]_selected.

The bracket is >=1-O(1/n)>=1/2. The absolute right-hand side is O(sqrt(k)), since each selected row of B_C has norm <=2 sqrt(k), |b|<=1/2 and ||v_C||<=1. This proves the localization claim.

The ordered eigenvalues of B(u) are nondecreasing Lipschitz functions. At almost every u their derivatives are Rayleigh quotients of J/(N-1) on suitable normalized eigenvectors (the standard symmetric perturbation derivative formula, also valid within degenerate eigenspaces by diagonalizing the compression of the derivative). Each eigenvalue lying in [-1/2,0] therefore moves at rate <=K0 k/(N-1). At any u at most O(log^2 n) eigenvalues lie in [-1/2,1/2], by rank-one interlacing and the Phi bound on B. The total displacement length while eigenvalues lie in [-1/2,0] is consequently at most

    H0 = O(k log^2 n / n) <= n^(gamma/2-1+o(1)).

Their displacement intervals have disjoint interiors, by rank-one interlacing. The total negative-side energy loss on this interval is <=H0^p (integrate the decreasing function p |x|^(p-1) over disjoint intervals of total length <=H0). On the rest of the negative half-line the loss is at most 2p h. Positive-side motion never loses energy. We have proved

    E_p(B)-E_p(D) <= H0^p + 2p h.

If all |b_i|>t0 with H0=o(t0), t0<=1/2, then the small-region displacement intervals stay below -(t0-H0). This follows by considering their entry at -1/2 or at their original eigenvalue <=-t0; each moves inside the interval by at most H0. In that case the sharper loss bound is p H0 (t0-H0)^(p-1)+2p h.

## 5. Optimization (proof of Theorem 1)

Set x=c gamma/2, s=c-x>=0. For gamma>0, at least one |b_i|>=n^(gamma/2-o(1)): tr B^2=m+8e, and all but O(log^2 n) eigenvalues contribute at most 4m in total when their magnitudes are <=2, leaving at least 2e. Thus the Phi contribution of this large mode is at least Phi(x)-o(1).

If gamma<2, choose any fixed 0<eta<1-gamma/2 and set t0=n^(-1+gamma/2+eta). If all |b_i|>t0, the sharper loss bound in §4 is o(1), contradicting the positive constant Phi(x) and the core compression. Hence there exists a distinct small mode |b_i|<=t0, contributing at least Phi(-s+c eta). Let eta decrease to zero after taking limits. Since limsup H0^p<=exp(-s) and 2p h=o(1), the determinant lower bound and core compression imply

    0 >= Phi(x)+Phi(-s)-exp(-s)
      = c-2x-2+exp(x).

If gamma=2, x=c, s=0; the basic rank-one loss h^p<=1+o(1) gives exactly the same necessary inequality directly, without small-mode detection. The right-hand side has its global minimum over x>=0 at x=log 2, equal to c-2 log 2. This excludes every gamma>0 for c>2 log 2.

If gamma=0, m=n^o(1). Use the basic loss h^p and tiny-mode test from [the previous proof](linear-twin-crossover-agent2.md), §5: E_p(B)-m>=p^2/4, congruence error o(p^2), and without a mode |b_i|<=n^(-1+eta) the loss is o(p^2) by interlacing. Thus there is such a mode; let eta decrease to zero to get 0>=Phi(-c)-exp(-c)=c-1. This too is impossible.

The earlier single-crossing theorem transfers the strict inequality at p=c/log n to every larger p<2. The result is a genuine all-order global asymptotic improvement. No numerical certificate is required.

## Scope and next directions

The new structural theorem works for any fixed positive c and does not rely on the older dominant-eigenvalue threshold. Localization improves the effective rank-one loss from the full core order to a vertex-cover scale. The proof uses only one large mode; retaining the second from the previous result can strengthen the sparse-edge regime. The remaining worst case is a dense core of exponent about one half (gamma about 1), where the single large mode and the vertex-cover exponent can coincide. Mixed clique/independent bulk localization, or additional determinant and mode constraints, may exclude that regime. Exact unrestricted limsup and finite-order minimizer classification remain open; independent reviews requested.
