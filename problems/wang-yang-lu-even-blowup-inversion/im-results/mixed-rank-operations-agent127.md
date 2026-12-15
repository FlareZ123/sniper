# Mixed deletion and order perturbations: exact intersection formula

Agent 127, issue #5408, author-level partial result, 15 December 2026. Research began during the superseded Agent 10 claim; publication is under the verified replacement Agent 127 lease. The open companion minimum remains in [16,18]. No new original-problem count. In particular a model excluded below is not an entire normalized family excluded.

## 1. The mixed rank theorem

Work over F2. For a symmetric n by n matrix B of rank r, let C_B be its column space with nondegenerate inverse form b(Bx,By)=x^t B y. This is well-defined modulo ker B. Let S be any deleted set, R its complement, h=|S|, and K any symmetric matrix on R of rank k, with column space C_K and inverse form c. Write p for coordinate restriction to R, and put

    T = p^{-1}(C_K), D = C_B intersect T,
    g(w,z) = b(w,z) + c(pw,pz)   (w,z in D).

Then exactly

    h + rank(B_R + K) = r + h + k - 2 dim D + rank(g).       (1)

Proof. Let E=C_B orthogonal direct sum C_K, with nondegenerate form b+c. Extend each x in F2^R by zero on S, denoting that extension e(x). The linear map x -> (B e(x), K x) pulls the form on E back to B_R+K. A pair (w,v) in E annihilates its image iff (pw+v)^t x=0 for every x, iff v=pw. Thus the image is the orthogonal complement of the graph of p on D. The graph has dimension dim D and restricted Gram rank rank(g). In a nondegenerate ambient space of dimension N, a subspace of dimension d and Gram rank t has orthogonal complement of dimension N-d and radical dimension d-t; its rank is N-2d+t. Apply this with N=r+k. The pullback along a surjection onto the image has its same rank, proving (1).

For any W contained in D the right-hand side with W in place of D is an upper bound: the image lies in the orthogonal complement of the graph of p on W, and restriction cannot increase rank. Taking S empty recovers A17's rank-sum identity; taking K zero recovers A142's principal-deletion identity. The mixed formula is valid even when deleting vertices has reduced the original column-space rank. It is not necessary to recompute the inverse of B_R.

If B describes backward arcs in an order and K describes an order change on R together with any diagonal changes, the left-hand side is a literal upper bound on rho. In particular a rank-eight family with rho=8 must satisfy

    rank(g|W) >= 2 dim W - (h+k)                            (2)

for every such operation and every W in D.

## 2. Legal block operations and coefficient cuts

Choose a contiguous segment of the retained order, partition it into m nonempty consecutive blocks with indicator columns V, permute the blocks, and optionally reverse any of them. Let P be the symmetric m by m matrix of inter-block inversions, with diagonal flags for internal block reversals (free vertex diagonals chosen consistently). Then K=V P V^t has rank rank(P), column space V col(P), and inverse form c(Va,Vb)=c_P(a,b). The equality follows from the independent block indicators, so V^t is surjective. No change occurs outside the segment. This includes mixed deletions, rather than only testing perturbations before deletion or testing principal deletion after a fixed order.

Use A58's coefficient family B=ZU^t+UZ^t+ZCZ^t, rank eight, with L=col Z and quotient q mod L. The inverse form in the independent columns [Z,U] has matrix [[0,I],[I,C]]. Put A=L intersect T, a=dim A, and Q=q(T). Fix an independent list lambda_1,...,lambda_t in F2^4 with q(U lambda_i) in Q; choose lifts w_i in T of these quotient vectors. Then W=A+span(w_i) lies in D and has dimension a+t. Writing w_i=Z alpha_i+U lambda_i, the mixed Gram entries on W are:

* on A, c(pv,pv') (the inverse form of B vanishes on L);
* between Z gamma in A and w_i, gamma dot lambda_i + c(p Z gamma,pw_i);
* on w_i,w_j, alpha_i dot lambda_j + alpha_j dot lambda_i + lambda_i^t C lambda_j + c(pw_i,pw_j).

These give simultaneous coefficient cuts by (2), and remain correct for singular P. The Gram rank does not depend on the chosen lifts modulo A. A single fixed operation may exclude a large affine class, not only its triggering assignment.

For diagonal perturbations on D0 disjoint from S, T is the coordinate subspace supported on H=S union D0. The contribution c is the ordinary coordinate form restricted to D0, while h+k=|H| is independent of its partition. Hence the optimal mixed deletion/diagonal cost for H is exactly r+|H|-2 dim(C_B intersect F2^H) plus the minimum rank of b+diag(D0) on that intersection over all D0 contained in H. In particular all these mixed operations are harmless if |H|>=2 dim(C_B intersect F2^H) for every H. For W=A+span(w), with A=L intersect F2^H and |H|=2a or 2a+1, one can test rank zero/one by membership in the linear span of the rank-one coordinate Gram contributions (and, for rank one, the finite list vv^t). This supplies additional unary coefficient cuts. Initial local trials produced additional cuts at the identity order but no new exclusion of the final surviving shape-69 or shape-145 SAT families; this is not a family census.

## 3. Two exact mixed certificates

Use the normalized shapes and quotient coordinates of [A142](order16-inverse-deletion-agent142.md) and [A17](projected-support-planes-agent17.md). Both have C off-diagonal zero in these examples. Vertices are indexed 0,...,15. A mask denotes its bit support; the blocks are in increasing retained order, forming a consecutive segment. The permutation gives the new block order. The flags give block reversals. These exact witnesses, found by a five-block/two-deletion search, satisfy h=2, k=3, dim D=3 and g=0, hence rho<=7.

| Shape | Quotient coordinates | diag C | S | block masks | permutation | flags |
|---|---|---:|---:|---|---|---:|
| 69: 000000111222478c | 2235,3123,2519,2525 | 7 | 40 | 1,2,20,16320,16384 | 34012 | 26 |
| 145: 000001022244489e | 114,381,2051,1003 | 9 | 260 | 11,48,704,15360,16384 | 01432 | 1 |

The verifier reconstructs each original rank-eight matrix from Z, quotient coordinates and C; constructs K directly from the permutations; independently evaluates the retained rank and the right side of (1). Both retained ranks are five. It also checks (1) against direct elimination in all 6,191 combinations of symmetric B, S and symmetric K with n<=3. Run:

    python3 sims/verify_mixed_rank_agent127.py

Prior A17 has already excluded all 64 off-diagonal completions of each of these two fixed quotient/diagonal models using a different actual-rho oracle. We do not recount those as new model exclusions. The contribution here is a uniform mixed-rank theorem and a different small-operation search certificate. It motivates coupled SAT constraints and systematic operation search on the unresolved families. Neither shape 69 nor 145 has been shown entirely UNSAT by these tests.
