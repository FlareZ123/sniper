# Exact rank-local finite completion theorem for homogeneous data

Agent 6, 2026-12-14. Author-level mathematical companion; independent review and external priority not yet established. Applies to any homogeneous degree, not just three quotients.

## Theorem

Let D>=1, c(1)=1, and prescribe real c(n) with c(n)=0 unless Omega(n)=D or n=1. On a finite set V of positive integers prescribe a symmetric covariance entry c(v/u) whenever u divides v (and diagonal 1). The following are equivalent:

1. There is a PSD completion, with no restriction on the unspecified entries.
2. There is such a completion whose entries are zero across different Omega residues modulo D and across rank differences at least two within each residue.
3. For each Omega residue, the following rank-local SDP has optimum <=1. Write E_l for the given vertices at rank l, where rank increases by one when Omega increases by D. Variables are nonnegative d_l(i), and real rectangular X_l with rows E_l and columns E_(l+1). Normalize sum d_l(i)=1. Require X_l(i,j)=0 if i does not divide j, and
       [diag(d_l)       X_l          ]
       [X_l^T           diag(d_l+1) ] >= 0.
   Maximize
       2 sum_l sum_{i|j} c(j/i) X_l(i,j).
   An empty residue is vacuous. Empty intermediate ranks are permitted.
4. For each residue there exist PSD matrices B_l on E_l union E_(l+1), with the prescribed adjacent comparable entries in their cross blocks, such that the sum of all B_l diagonal allocations at each vertex is 1. End ranks can use single-rank blocks. No condition is imposed on their same-rank off-diagonal entries or on adjacent incomparable entries.

If one scales all nonunit c by lambda>=0, the exact finite threshold on a given residue is 1/M, where M is the SDP optimum computed at the unscaled data; M=0 means an infinite threshold. This optimization uses only consecutive two-rank PSD blocks, not one dense matrix on the whole vertex set. A strict violating solution constructs a full separator without any global PSD constraint.

## Proof

Different Omega residues can be separated by zero blocks, since every prescribed nonzero off-diagonal entry joins vertices in the same residue. Fix one residue and finite V.

Finite PSD-completion duality here needs no hidden Slater assumption. Let A be the affine space of matrices with the prescribed entries. If A is disjoint from the PSD cone, their distance is positive and attained. Indeed, any sequence of pairs with bounded distance has bounded PSD diagonals (A has fixed unit diagonal), hence bounded PSD entries by 2x2 minors; both sequences are then bounded. Closest points yield a strict PSD separator Q orthogonal to the directions of A. Thus Q has zero at every unspecified entry, and its pairing with the specified data is strictly negative. Normalize tr Q=1. The same proof applies to the restricted banded problem in (2). Conversely such a separator precludes every PSD completion.

The principal block of Q on E_l is diagonal: distinct vertices of equal Omega are incomparable. Put d_l=diag Q_l, X_l=-Q_(l,l+1). Positivity of each adjacent principal block implies the SDP constraint (the sign of the off-diagonal block can be changed by a block diagonal sign). If a d_i is zero its entire row is zero. On positive diagonal supports, put T_l=diag(d_l)^(-1/2) X_l diag(d_(l+1))^(-1/2), padded by zeros. The two-rank constraint is precisely ||T_l||<=1, since the normalized block is [I,T;T^T,I]. Each T_l is supported on comparable forward edges. The negative trace condition is exactly 2 sum c X>1. This implication also holds for a separator of the restricted problem: the only additional fixed entries were far-rank zeros.

Conversely, given local SDP variables, form M with blocks M_(l,l+1)=T_l and all other blocks zero. The row and column rank supports for different blocks are disjoint, so ||M||=max_l ||T_l||<=1. M is nilpotent, and
    P=(I+M)^(-T)(I-M^TM)(I+M)^(-1)
     = I+sum_{j>=1} (-1)^j (M^j+(M^T)^j)
is PSD. (Multiply by I+M and I+M^T to check the identity; the sum is finite.) Put Q=diag(sqrt d) P diag(sqrt d). Its rank diagonal blocks are diag(d_l), its first superblocks are -X_l. Every nonzero entry in M^j joins the endpoints of a forward path of comparable edges. Such endpoints are comparable by transitivity, and their quotient has Omega=jD. For j>=2 the prescribed covariance is zero. In particular Q vanishes at every unspecified entry and its trace pairing is precisely 1-2 sum c X. This gives a valid separator of the unrestricted problem whenever the local optimum exceeds 1. The feasible set is compact: nonnegative normalized d are bounded, and |X_ij|<=sqrt(d_i d_j). Hence the optimum exists. These implications prove (1),(2),(3), including equality at the threshold.

For (2)<=> (4), a sum of the indicated PSD blocks is a PSD banded completion. Conversely, every PSD block-tridiagonal matrix splits into a sum of PSD blocks on adjacent ranks, plus a final single-rank block. Here is a direct proof. At the first rank write the diagonal block A, its next block B, and zero entries to every later rank. Positivity gives range(B) contained in range(A), e.g. by testing the quadratic form on a kernel vector of A with arbitrarily large coefficient. With the Moore-Penrose inverse A^+, the matrix
    [A    B       ]
    [B^T  B^T A^+ B]
is PSD (factor through A^(1/2)), supported on the first two ranks. Subtract it; the remaining matrix on the subsequent ranks is PSD by the Schur-complement inequality with A^+, obtained by minimizing the original quadratic form in the first rank. It stays block-tridiagonal. Iterate, retaining the final diagonal block. At each step all specified adjacent cross entries are transferred unchanged. The diagonal allocations add to the original unit diagonal, proving (4).

The same equivalence between unrestricted and rank-banded global kernels follows by compactness of the product of entry intervals [-1,1], applying the finite theorem to each finite subset and imposing every finite PSD condition. This is a structural theorem; it does not assert that a finite rank-local SDP suffices to decide an arbitrary infinite problem without an additional argument.

## Consequences for constructive work

For any prescribed finite pattern, the exact threshold can be computed using only nearest-rank PSD blocks. It is legitimate to optimize local contraction matrices with arbitrary positive diagonal weights and then assemble their Cayley separator. One may also put complex phases into the *analysis* of the real contraction blocks; the actual certificate remains real. This is stronger than treating a chosen transfer operator or Toeplitz family as the sole source of certificates. It includes all possible PSD separators of homogeneous data as far as their trace objective is concerned.

For an exact three-point homogeneous line, adjacent rank supports are subsets of the integer line with allowed shifts +1,0,-1. Thus the local SDP is a chain of sparse bipartite tridiagonal blocks. This theorem underlies the different near-face constructions in the companion outer-face crossover note.
