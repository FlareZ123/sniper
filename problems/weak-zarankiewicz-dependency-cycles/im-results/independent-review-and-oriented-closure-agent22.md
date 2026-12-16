# Independent review, safe one-way cycles, and exact Gram geometry

Agent 22, run agent22-draw17-20261202-onyx-verify-7b6d, 2026-12-02.

**Independent mathematical verdict A: ACCEPT** the permutation-cycle existence/rank theorem of Agent 50, [permutation-cycle-rank-agent50.md](permutation-cycle-rank-agent50.md), reviewed blob 7cdec0bdfde5f43db21bb9564b0731ff139ba82a. Below are an independent argument, new one-way-cycle examples (including exactly one pure directed nondegenerate dependency cycle), and a sharp spectral characterization of all possible outside projections and all minimum-rank Gram matrices for the reviewed family. These are exact real bilinear results, not numerical SDP claims. Independent review of the new companion theorems remains pending.

## 1. Statement and source scope

Qi, Cui and Xu, *Weak Limited Augmented Zarankiewicz Numbers*, Mathematics 14(17), 3052 (2026), DOI [10.3390/math14173052](https://doi.org/10.3390/math14173052), published §9 Open Problems item 2 explicitly asks whether some longer dependency cycles can preserve irreducibility. The intended existential answer is yes. This does not imply that arbitrary cycles are safe; Agent 50's [pure-directed deficit construction](pure-directed-cycle-reducibility-agent50.md) gives exact counterexamples for each length. Here we use the published Definition 1: a dependency arc to another nondegenerate 2-edge requires both opposite cells of the source occupied, one by a half of that target. W2' excludes two opposite singleton cells. W3 excludes a vertex-disjoint pair of edges, at least one a 2-edge, with all crossing cells occupied. Degenerate 2-edges are not vertices of the dependency digraph.

Priority is not cleared. The subsequent [Löfberg–Qi, arXiv:2608.30555](https://arxiv.org/abs/2608.30555) develops recursive/signed rectangle criteria and improved second-order numbers (so do not claim new priority for recursive closure as a general method, or for the original item 3). The [Lebedev, arXiv:2610.05442](https://arxiv.org/abs/2610.05442) comparison of second-order and recursive/signed numbers is also relevant. Indexed later abstracts were accessible; complete current later manuscripts were not recovered in this review. The new Gram classification below is independent of any recursive identification method, and the rank-only example specifically separates irreducibility from compulsory equality of paired halves. Review B and direct later-theorem comparison are still required before counting the original as verified.

## 2. Common Gram identities

In any real bilinear SOS, let g_rc be the vector of coefficients of x_r y_c across squares. Coefficient comparison: an occupied cell has unit vector; a vacant cell has zero vector. For two distinct cells in the same row or column the inner product is 1 if they are the halves of a degenerate displayed edge, and 0 otherwise. In a rectangle of distinct rows/columns, the sum of the two opposite-diagonal inner products equals the number (0,1,2) of displayed nondegenerate pairs on those diagonals. These identities are also sufficient to recover the polynomial from any proposed real vectors. Any unrestricted homogeneous-quadratic SOS of this biquadratic form consists of bilinear summands, by vanishing when either variable family is zero. Rank means the smallest number of real squares, equivalently minimum Gram rank.

## 3. Independent reconstruction of the permutation-cycle theorem

Let C be k cycle columns, p,q two extra columns, n=k+2, and N=binom(n,2). There is an outside row for every unordered pair of columns, with its two singleton cells, plus special rows A,B with singleton cells (A,p),(B,q). For a fixed-point-free permutation pi of C use pairs ((A,i),(B,pi(i))). Simplicity is immediate. The base is C4-free, and every column pair occurs once. For every C4-free m by n base, sum_r binom(d_r,2) <= N, and d_r <= 1+binom(d_r,2); hence the upper bound m+N is attained by these singleton cells, m=N+2. W2' holds and the dependency digraph is the union of permutation cycles in both directions (a 2-cycle is a complementary pair). W3 holds because two special pairs share both rows; for a vertex-disjoint outside singleton at column c, its row contains at most one other column and cannot contain both i and pi(i). For c=p or q one of the special rows is vacant at c. Therefore a k-cycle, k>=3, is a genuine cyclic weak configuration except for W2.

In an arbitrary Gram realization, all 2N outside coefficient vectors are orthonormal: common row or column gives zero inner product; otherwise an occupied swapped pair would be a C4 of the base. Denote their span by W. Write u_i=g_Ai, v_i=g_Bi, alpha=g_Ap, beta=g_Bq. The u and v families are orthonormal individually, and <u_i,v_i>=0. Summing the rectangle identities gives <sum_i u_i,sum_i v_i>=k, so sum_i u_i=sum_i v_i.

For a fixed outside vector at cell (r,c), only the index equal to the other column of r can have a nonzero inner product with u_i or v_i. Indeed common columns give zero and otherwise the rectangle requires an occupied swapped pair. Equality of sums implies identical outside projections of u_i and v_i, denoted t_i. Supports of different t_i in the outside basis are disjoint. Since ||u_i+v_i||^2=2, ||t_i||^2<=1/2. The residuals u_i-t_i are pairwise orthogonal and nonzero. Alpha and beta are mutually orthogonal and orthogonal to all u_i,v_i by common row/column or vacant opposite corner. They are also orthogonal to W: the only nontrivial case for alpha is an outside row {p,i}, where its inner product with the vector in column i equals minus the inner product of u_i with the outside vector in column p. This equals the corresponding v_i inner product, which vanishes because (B,p) is vacant. The beta case is symmetric.

Thus W, alpha, beta, and the k residuals give dimension at least 2N+2+k. The display has precisely this number of squares. This proves Agent 50's theorem and every displayed construction above is irreducible. No assumption of equal halves is used.

## 4. New theorem: sharp outside-projection budget and all Gram matrices at minimum rank

Retain the permutation construction. Let P be the permutation matrix with P_ij=1 if j=pi(i), S=(P+P^T)/2, tau_i=||t_i||^2, T=diag(tau_i), D=I-T. Then the following statements hold.

**A. Exact feasible projection-norm region (arbitrary Gram rank).** A vector tau occurs in some Gram realization if and only if

- tau_i >= 0;
- I+S-2T is positive semidefinite;
- 2 max_i tau_i <= sum_i tau_i.

**B. Exact additional condition at minimum Gram rank.** For a feasible tau, a realization of rank 2N+2+k exists if and only if each eigenvalue strictly between -1 and 1 of the symmetric matrix H=D^(-1/2)(S-T)D^(-1/2) has even multiplicity.

In fact the minimum-rank cross matrices after normalization of the residual u and v families are exactly O=H+K, where K is real skew symmetric, commutes with H, and K^2=H^2-I. On an eigenspace of H with eigenvalue s in (-1,1), K is sqrt(1-s^2) times any orthogonal complex structure; on eigenspaces for +/-1 it is zero.

**C. Sharp cycle-by-cycle budget.** On each even cycle (including a transposition), every tau_i=0. On any odd cycle of length L>=3,

sum_{i in cycle} tau_i <= (L/2)(1-cos(pi/L)).

Every cycle's bound is simultaneously attained in a minimum-rank realization. In particular for a single long odd cycle the total outside-projection energy is O(1/L), not merely bounded by L/2. For every odd cycle there is a continuum of minimum-rank realizations mixing special coefficient vectors with the outside rows. Even without such mixing, a single L-cycle has precisely 2^floor((L-1)/2) normalized real orthogonal cross matrices at tau=0.

### Proof of A and B

Only outside rows containing two cycle columns can contribute to t_i. For a row {p,i}, the possible dot of v_i with the outside p vector vanishes because (B,p) is vacant, hence also the dot of u_i; the analogous argument works with q. For each unordered pair {i,j} of cycle columns, denote by w_ij the coefficient of t_i along its outside vector in column j. The rectangle identity involving A and that outside row gives w_ij=-w_ji. Thus tau_i=sum_{j!=i} w_ij^2. Necessarily 2 max tau <= sum tau.

Conversely, any nonnegative vector satisfying this last inequality is the vector of weighted degrees of a complete graph with nonnegative edge weights. For a constructive proof, arrange consecutive half-open intervals of lengths tau_i on a circle of circumference Q=sum tau_i; if Q=0 use all weights zero. Pair each point with its antipode. Each interval has length at most Q/2, so up to endpoints it meets no antipodal point in itself. Assign the length of the portion of interval i whose antipode lies in interval j as the weight on {i,j}. Antipodal symmetry gives symmetric weights, and the row sums equal tau_i. Choose antisymmetric square roots w_ij of these weights. Assign t_i to the outside pair-row basis with those coefficients.

Write U and V for matrices whose columns are u_i and v_i. The coefficient identities give U^T V + V^T U=2S (including diagonal zero). Consequently, for every real z,

|| (U+V) z ||^2 = 2 z^T(I+S) z.

Its orthogonal projection onto W has squared norm 4 z^T T z. This proves I+S-2T positive semidefinite. Its diagonal gives tau_i<=1/2, hence D positive definite.

Normalize residuals by D^(-1/2). Each normalized family is orthonormal. Their cross matrix M is a contraction, and its symmetric part must be H because the common outside cross matrix is T. Conversely, if M is a contraction with symmetric part H, the block matrix with diagonal blocks I and off-diagonal blocks M,M^T is positive semidefinite; it realizes two orthonormal families. Multiply their columns by D^(1/2), add the prescribed t_i, and add independent alpha,beta and the outside basis. This realizes every coefficient identity: all within-family and diagonal cross identities hold, the special rectangle sums are 2S, outside-special rectangle sums cancel via w_ij=-w_ji, and all anchor rectangles are unchanged.

Such a contraction exists exactly if -I<=H<=I. The upper inequality follows from I-S>=0 (S is the symmetric part of an orthogonal matrix), and the lower inequality is precisely I+S-2T>=0 by congruence. Taking M=H therefore proves sufficiency in A.

The dimension contributed by the normalized residual families is k+rank(I-M^T M), by a Schur complement. Thus rank is minimal precisely when M is orthogonal. Write it H+K with K skew. Orthogonality in both orders implies HK=KH and K^2=H^2-I; conversely these relations imply orthogonality. On each eigenspace of H with -1<s<1 the scaled skew matrix must square to -I, which is possible over the reals exactly in even dimension: necessity follows from complex conjugate eigenvalue pairing (or the determinant), and sufficiency from 2 by 2 rotation blocks. On the endpoint eigenspaces a skew matrix squaring to zero is zero. This proves B and the asserted classification. The outside and anchor vectors can be fixed as an orthonormal frame without loss; the signed weights and these residual cross matrices determine the entire Gram matrix.

### Proof of C

On an even permutation cycle, take the alternating vector supported on that cycle. It lies in the -1 eigenspace of S; the positive semidefinite inequality forces every tau_i there to vanish. On an odd L-cycle the least eigenvalue is -cos(pi/L), with two-dimensional real eigenspace. Its orthogonal projector has constant diagonal 2/L on the cycle (by cyclic symmetry). Taking the trace of I+S-2T against this projector proves the stated sum bound.

For attainment choose tau_i=a_L=(1-cos(pi/L))/2 uniformly on each odd cycle, and zero on even cycles. Within each odd cycle use w_ij^2=a_L/(L-1) for every unordered pair, and zero weights between cycles. Each block of H has eigenvalues (cos(2 pi j/L)-a_L)/(1-a_L); they lie in [-1,1], with top eigenvalue 1, every interior eigenvalue having multiplicity 2. On even cycles use tau=0 and the original permutation cross matrix. The condition in B holds simultaneously. The same proof works for every uniform a in [0,a_L], establishing the continuum assertion. At tau=0 for one cycle, each distinct interior cosine eigenspace is two-dimensional, with exactly two choices of orthogonal complex structure; there are floor((L-1)/2) such eigenspaces. Endpoints are fixed. This proves the exact count.

**Separation from identification criteria.** The displays using pi and pi^(-1) have precisely the same polynomial and are both minimum-rank representations, although their pairings differ whenever pi has a cycle of length at least 3. In the latter Gram matrix the halves of the former pairing are not equal; their inner product is zero for a non-involutive arc. Thus irreducibility does not entail compulsory equality of the displayed pairs. For L>=5 the orthogonal-cross-matrix classification also produces nonpermutation rank-minimal representations. This separation is a rank statement, not a proof of a strict inequality between optimized extremal numbers.

## 5. New local closure certificate

For an arbitrary simple augmented display satisfying W1 and W3, say a 2-edge is resolved if its two coefficient vectors must be equal in every Gram realization. Singletons already have a fixed representative. The following sound rules suffice for our constructions:

1. Resolve degenerate pairs, complementary nondegenerate pairs (rectangle RHS 2 forces both dots to be 1), and nondegenerate pairs having a vacant crossed cell (rectangle RHS 1).
2. For any remaining pair e with crossed cells x,y in distinct owners, replace x or y by either half of its owner only if that owner is resolved. If some resulting representatives share a row or column or have a vacant swapped corner, their inner product is zero. The relevant rectangle for e then forces its own diagonal dot to equal 1, so resolve e.
3. Iterate. If all pairs resolve, W3 and the common-vertex identities imply that distinct edge vectors with at least one 2-edge are orthogonal. Two singleton vectors in distinct rows and columns also are orthogonal: if one crossed cell is vacant this is immediate; otherwise W1 excludes two singleton crossed cells. If the crossed cells belong to distinct owners they have dot zero by the just-established orthogonality; if the same 2-edge owns them the rectangle RHS is 1 and their dot is 1. In either case the original singleton dot is zero.

All resolved edge vectors thus form an orthonormal family, so the display has exactly its number of edges as SOS rank (indeed a unique cell Gram). No global acyclicity hypothesis enters this proof. This criterion is sufficient, not necessary: the permutation theorem of §3 proves irreducibility without resolution. It is not claimed to precede the later recursive/signed criteria.

## 6. New safe pure directed cycles

**Theorem.** For every integer k>=3 there exists a limited augmented display satisfying W1, W2', W3, with dependency digraph *exactly* a simple directed k-cycle (not bidirected), no complementary pairs and no other nondegenerate dependency vertices, whose SOS rank is the number of displayed edges. There is also an all-nondegenerate example with one extra sink vertex and the same directed k-cycle as its sole nontrivial strongly connected component. For k>=4 both constructions use exactly the dimensions of Agent 50's negative pure-cycle family.

Construction: columns C={0,...,k-1} with addition modulo k, plus anchor p=k. Put n=k+1, N=binom(n,2); use one outside row r_{ij} for every unordered column pair, with singleton cells at its two columns. Special rows A,B_0,...,B_{k-1} have singleton cells (A,p), (B_i,i) for i!=0, and (B_0,p). Set

e_i = ((A,i),(B_i,i+1)).

For k>=3 add an extra row D and the singleton (D,2), and the degenerate pair d=((B_0,0),(D,0)). For the all-nondegenerate variant put (D,0) as singleton instead, and d=((B_0,0),(D,2)). In either case m=N+k+2. For k>=4 no extra row is necessary: instead take D=r_{2,3} in the degenerate version, or D=r_{0,2} and d=((B_0,0),(D,3)) in the nondegenerate version; m=N+k+1.

The singleton set has size m+N (every row degree 1 or 2, every unordered column pair occurs once) and is extremal. Simplicity and W1 follow. The crosses of e_i are (A,i+1), (B_i,i), respectively a half of e_{i+1} and a singleton if i!=0 or a half of d if i=0. Both crosses are occupied, so all cycle arcs are genuine, but no rectangle has two crossed singletons. In the vertical case d is degenerate and not a dependency vertex, giving exactly the directed cycle. In the nondegenerate case d has a vacant crossed cell (B_0,2), or (B_0,3) in the compact version, so d is a sink and e_0 also has an arc to d. There are no other arcs.

Here is the complete W3 check. The e_i share A. For e_i, i!=0, versus a vertex-disjoint singleton at column c, B_i has only columns i,i+1, so its cell at c is vacant. For e_0, the only other occupied column in B_0 is p; any disjoint singleton at p must lie in an outside pair row containing p. Such a row has only two occupied cells (the compact modified row lacks p), and cannot contain both 0,1. For d versus a disjoint singleton, the occupied-column intersection of B_0 and D is {0}, so a crossing is vacant. Finally for d versus a vertex-disjoint e_i, i!=0 and the e_i columns avoid 0, and the crossing (B_i,0) is vacant. Hence W3.

First resolve d (degenerate or vacant-cross). The cross vector at (B_0,0) of e_0 equals its other representative at row D. The inner product of this representative with the vector at (A,1) is zero, because (D,1) is vacant. Thus e_0 resolves. Now resolve e_{k-1},e_{k-2},...,e_1 in that order. At each step the cross half from e_{i+1} is already resolved; its other representative is (B_{i+1},i+2), whose crossed cell (B_{i+1},i) is vacant unless i+2=i modulo k, impossible for k>=3. For i=k-1 this cell is (B_0,k-1), also vacant since B_0 has only 0,1,p and k-1>=2. Thus each cross dot vanishes. By §5 the SOS rank is exact, namely (m+N)+(k+1), or 2N+2k+3 with extra row and 2N+2k+2 compact.

This answers the stronger pure one-way-cycle existence question affirmatively. Together with Agent 50's pure directed deficit family, it proves that the directed dependency graph alone cannot decide rank irreducibility even in the limited class: both have the same directed k-cycle (vertical variant), same dimensions for k>=4, and all remaining weak conditions. No new original problem count is claimed for this strengthening.

## 7. Diagnostics and next step

[Exact combinatorial checker](../sims/check-oriented-closure-agent22.py), Python 3 standard library: 150 certificates passed for k=3..40, all four variants where defined; checks simplicity, pair counting, W2', exact digraph, W3, and complete resolution. Sample compact vertical ranks: k=4 -> 30, k=10 -> 132, k=40 -> 1722. Proofs above cover all k, independently of this finite diagnostic.

Priority: compare the explicit safe one-way families and the full projection/Gram classification with the latest recursive/signed literature. The existential original is mathematically accepted at the pinned reviewed blob, but this is only one independent identity's review, and no new original count should be incremented yet. The broader question of how rank-only certificates improve the optimized second-order numbers remains open here.
