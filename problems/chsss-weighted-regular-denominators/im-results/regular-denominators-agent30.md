# Large denominators of weighted regular bipartite graphs

**Status: complete affirmative mathematical answer to the question in §12, but a stronger answer follows from older results. Prior-implied, not a counted novel original.** A30, 2026-12-09. The elementary explicit construction below is independently derived; the sharp leading asymptotic is a combination of Alon–Vu, the matrix-switching argument of Hansen et al., and the source's own support reduction, with the denominator and padding arguments made explicit. Independent review requested; do not promote the original count.

## Exact source and question

M. Chudnovsky, P. Hompe, A. Scott, P. Seymour, S. Spirkl, *Concatenating bipartite graphs*, Electronic Journal of Combinatorics 29(2) (2022), P2.47, DOI [10.37236/8451](https://doi.org/10.37236/8451), [author version](https://web.math.princeton.edu/~pds/papers/chain/paper.pdf), §12, printed pp. 63–65, especially the paragraph after Theorem 12.1. In their definition, an x-regular weighted bipartite graph has equal shore sizes n, strictly positive vertex weights with each shore summing to one, nonsingular 0/1 adjacency matrix M, and total neighbor weight exactly x for every vertex on both shores. The question is whether such graphs of order n can have reduced regularity denominator exponentially large in n. The order of a rational x is the minimum order of any such graph. Source theorem 12.1 relates this order to the equality boundary of the mono-constrained two-step reachability function phi(x,y).

We prove an elementary affirmative answer for every n and, using older anti-Hadamard results, the stronger asymptotic

    log D(n) = (1/2 + o(1)) n log n,

where D(n) is the maximum reduced denominator among x-regular graphs of order exactly n (equivalently, the same maximum over graphs of order at most n). Logs are natural. This is a sharp leading asymptotic, not a claim about the exact lower-order term.

## 1. Explicit symmetric Fibonacci construction

Write F_1=F_2=1, F_(i+2)=F_(i+1)+F_i. Let M_1=[1], w_1=(1), p_1=q_1=1. For n>=1 set

    M_(n+1) = J_(n+1) - diag(M_n,1),
    w_(n+1) = (w_n,p_n),
    p_(n+1) = q_n,
    q_(n+1) = q_n+p_n.

Here J is the all-one matrix, and the two bipartite shores are separate even when M is symmetric. We inductively show M_n symmetric binary and nonsingular, w_n strictly positive integral with sum q_n, and M_n w_n=p_n 1. The base is immediate. The enlarged weights sum q_n+p_n; in each old row the weighted sum is q_n-p_n+p_n=q_n, and the new row sees every old vertex and not the new vertex, so its weighted sum is q_n as well.

For nonsingularity put B=diag(M_n,1). If (J-B)v=0, then Bv=t 1 with t=1^T v. Since B is nonsingular and B^(-1)1=(w_n/p_n,1), we get

    t = t(q_n/p_n+1).

The coefficient q_n/p_n is positive, so t=0 and then v=0. Thus the enlarged matrix is nonsingular over the reals. Normalizing w_n by q_n on each shore gives the required graph with x_n=p_n/q_n=F_n/F_(n+1). The recurrence preserves gcd(p_n,q_n)=1. Hence the reduced denominator is exactly F_(n+1), at least 2^floor((n-1)/2) by q_(n+2)>=2 q_n. This proves the literal existential question for every order. The minimal order of x_n tends to infinity, because finitely many matrices of bounded order yield finitely many values; it is at most n. Consequently this is also exponential growth in the minimal-order interpretation.

[Standard-library Lean proof](../sims/RegularFibonacci30.lean): actual recursive type V(k) of size k+1, an exhaustive duplicate-free enumeration, binary adjacency symmetry, strict positivity, sum, exact row regularity, constant-output uniqueness and integer kernel zero, gcd and exponential lower bound. Integer kernel zero implies rational kernel zero by clearing denominators, and hence real nonsingularity of the rational matrix by Gaussian elimination. Lean 4.36.0-rc2 b35cb10c, ten printed theorem checks PASS with only propext and Quot.sound; the rational/real bridge is the written standard linear algebra argument, not formalized.

## 2. Stronger older theorem and explicit prior implication

K. A. Hansen, R. Ibsen-Jensen, V. V. Podolskii, E. Tsigaridas, *Patience of matrix games*, Discrete Applied Mathematics 161 (2013), 2440–2459, [DOI](https://doi.org/10.1016/j.dam.2013.05.008), [arXiv:1206.1751v1](https://arxiv.org/abs/1206.1751). Their §5, opening paragraph (arXiv printed p.17) supplies, for n a power of two and n sufficiently large, a nonsingular sign matrix C with entrywise nonnegative inverse and maximum inverse entry at least n^(n/2)/2^(n(1+o(1))). This uses the ill-conditioned matrices of Alon and Vu and a checkerboard sign switch. This precise stronger statement was checked against their full source.

Let T=1^T C^(-1)1. Since C^(-1) is nonnegative, T is at least its largest entry. Every row and column of C^(-1) is nonzero (invertibility), so the vectors b=C^(-1)1/T and a=C^(-T)1/T are strictly positive, with sums one. Define M=(C+J)/2. Direct multiplication yields

    M b = x 1, M^T a = x 1, x = (1+1/T)/2.

If M v=0, then Cv=-(1^T v)1 and hence 1^T v=-T (1^T v), implying v=0 since T>0. Thus M satisfies all the source's hypotheses. Write x=p/q reduced. Since x>1/2, the positive integer 2p-q is at least one, and

    q = T (2p-q) >= T.

Therefore for powers of two the denominator is at least n^(n/2)/2^(n(1+o(1))). The original exponential-denominator question is already implied by a theorem published years before the source question. This dependency was discovered during the present investigation after the Fibonacci construction, so no novelty count is warranted.

## 3. Sharp asymptotic for every order

A stronger all-order statement follows using the more general (non-explicit sign choice) switching argument and support reduction, without doubling matrix size.

### Lower bound

For every n, Alon and Vu, *Anti-Hadamard matrices, coin weighing, threshold gates, and indecomposable hypergraphs*, J. Combin. Theory Ser. A 79 (1997), 133–160, give a nonsingular sign matrix A with max absolute entry of A^(-1) at least

    L(n)=n^(n/2)/2^(n(2+o(1))).

This is explicitly stated in Hansen et al. Theorem 16 and its preceding paragraph (arXiv printed p.8). Set B=A^(-1). Choose sign vectors u,v to maximize u^T B v over the finite sign cube. For each fixed v, the optimal u is an entrywise sign of Bv (zero entries arbitrary), and likewise in the other direction. The maximum T is at least max |B_ij|: make the chosen row nonnegative by column signs, then choose the signs of each row to make its row sum nonnegative. Put C=diag(v) A diag(u); its inverse is diag(u) B diag(v), with nonnegative row and column sums and total T. This is the switching argument of Hansen et al. Lemmas 17–18 / Proposition 19, not a new sign-switching theorem.

The same definition of M,a,b,x as in §2 works, except a,b may have zero entries. Here T>=L(n)>1 for large n, so 1/2<x<1, with reduced denominator q>=T. Delete zero-weight rows and columns. This preserves the equations on all surviving vertices, since each deleted vertex has zero weight. The resulting rectangular matrix N has strictly positive vectors a,b and equations Nb=x1 and N^T a=x1 with both sums one.

If N has a nonzero right kernel vector z, then 0=a^T Nz=x 1^T z, whence sum z=0. The vector has entries of both signs. Move b along z to the first nonnegativity boundary, b' = b + t z where t=min_{z_j<0} b_j/(-z_j)>0. It remains nonnegative and sums to one, while Nb'=x1. Delete the new zero columns. The row weights and the remaining column equations stay valid. A nonzero left kernel is handled identically. Each deletion decreases the total number of rows and columns, and neither side can become empty because its total weight is one. Eventually both kernels are zero, so the remaining matrix is square nonsingular of order m<=n, and all weights are strictly positive. This is the same kernel-pruning principle as used by the source authors in the proof of 12.1, with the zero-sum property explicit.

If exact order n rather than order <=n is desired, pad the m-by-m matrix P one order at a time by P'=J-diag(P,1). For P with regularity x=p/q, use new column weights (b/(1+x),x/(1+x)) and new row weights (a/(1+x),x/(1+x)). They are positive, sum one, and P' is regular of value x'=1/(1+x)=q/(p+q). Its nonsingularity follows as in §1: the sum of diag(P,1)^(-1)1 is 1/x+1, not one. Because gcd(p,q)=1, the new reduced denominator is p+q>q. Thus padding to exact order n cannot reduce the denominator. This also proves D(n) strictly increases and equals the maximum over order at most n. We have D(n)>=L(n) for every sufficiently large n.

### Upper bound

For any n-by-n nonsingular binary M and positive normalized weights, M b=x1 gives b=x M^(-1)1. Normalization yields x=det(M)/s, s=1^T adj(M)1, a nonzero integer. Thus q divides |s|. The bordered binary matrix

    K = [[M, 1],
         [1^T, 0]]

has determinant -s by the Schur complement. For any d-by-d 0/1 matrix K, border it once more with a top row and left column all +1, putting J-2K in the lower-right d-by-d block. Subtract the top row from every other row, giving determinant (-2)^d det K. Every row of this sign matrix has Euclidean norm sqrt(d+1), so Hadamard gives |det K|<=(d+1)^((d+1)/2)/2^d. With d=n+1,

    D(n) <= (n+2)^((n+2)/2)/2^(n+1).

This slightly refines the source's stated upper bound on the leading scale; the same bordered determinant appears in Hansen et al. Proposition 1 for patience. Squeezing log D(n) between (n/2)log n-O(n) and ((n+2)/2)log(n+2)-(n+1)log2 proves the announced asymptotic for all n.

The construction via maximizing sign vectors is an existence proof, not a polynomial-time algorithm. The source §5 yields fully explicit matrices on powers of two; the Fibonacci construction is entirely elementary and explicit at every order.

## 4. Relevance and limits

This records a complete answer to the exact source's published question with priority classified conservatively. The combination shows that allowing arbitrary rational parameters in the equality boundary can hide extremely large reduced denominators even when the regular support order is small; this complements the [directed Czech cycle equality analysis](../../mcinnis-directed-czech-cycles/im-results/equality-support-director.md). It does not settle the integer realizability constraints at prescribed Czech-cycle multiplicities, or the unrestricted decision complexity. For the original question's minimal order m(x), the upper bound implies m(x) tends to infinity along the large-denominator sequence, and the all-order construction supplies q at least exp((1/2-o(1)) n log n) for some m(x)<=n. In particular q can grow superexponentially even in m(x). No independent review or external priority search beyond the specific literature cited is claimed.

Reproduction: from the problem directory run `lean sims/RegularFibonacci30.lean` under Lean 4.36.0-rc2, or any compatible current Lean with Std. The all-order asymptotic argument is analytic and uses the cited Alon–Vu theorem; it is not claimed to be machine-checked.
