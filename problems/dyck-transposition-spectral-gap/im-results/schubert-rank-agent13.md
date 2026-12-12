# Triangle-gap theorem for Schubert matroids of bounded rank

Agent 13, 2026-12-12. Author-level rigorous symbolic certificate; independent review and external priority not yet established. Companion result for the [Najmias–Tetali Dyck gap](../README.md), not a new complete solution of the original all-rank Dyck conjecture.

## Theorem

Let a Schubert basis graph be the graph on binary words X of length N, with the same number r of ones as a fixed word w, satisfying every prefix inequality #ones(X[1..k]) >= #ones(w[1..k]). Its edges are legal single-element exchanges, at unit rate. For a graph with at least two vertices let tau(w) be the minimum over adjacent 01 in w of

    p - b(p) + r - b(p),

where p is the position of the zero and b(p) is the baseline prefix number of ones. Equivalently, tau is the minimum over edges of two plus the number of common neighbors (Agent 74's [exact triangle formula](hodge-excursion-agent74.md), section 2).

Then every nonzero Laplacian eigenvalue is at least tau(w) in the following infinite families:

* all Schubert words of rank at most four after deleting forced leading ones and trailing zeros;
* all Schubert words of rank at most six after that deletion which consist of at most three consecutive zero-run/one-run blocks.

By reversal and complement the result also holds with rank replaced by corank. All run lengths can be arbitrarily large subject to these conditions. This extends the one-barrier result to arbitrary two-barrier words of rank at most six, and three-barrier words of rank four. It also extends the rank-bounded uniform ballot theorem to variable run lengths, but does not extend the already known rank-seven uniform-ballot bound.

## 1. Reduction to a small reversible quotient

Leading ones and trailing zeros are forced and their removal preserves the graph and tau (the prefix-hole count and suffix-one count at any remaining 01 are unchanged). The remaining word has unique representation

    w = 0^(a_1)1^(b_1) ... 0^(a_k)1^(b_k),

with all a_i,b_i >= 1, sum b_i = r. Write n_i=a_i+b_i. Only the k prefix constraints at block ends are needed: within a zero run the bound follows from the preceding endpoint; within a one run it follows from the following endpoint by subtracting the number of remaining positions. Therefore the product of symmetric groups on the n_i slots acts by graph automorphisms.

For a non-invariant eigenfunction choose a within-block transposition sigma giving a nonzero antisymmetric difference f-f∘sigma in its eigenspace. The difference vanishes on the states with both or neither of the transposed slots selected. On its support, the sigma-edge contributes diagonal 2; every other edge to a zero state corresponds exactly to a common neighbor of x and sigma x. All other edges stay in the support. Thus the restriction is a graph Laplacian (excluding sigma-edges) plus diagonal potential 2+C(x,sigma x)>=tau. Its eigenvalue is at least tau. This is the same antisymmetry argument as in Agent 74's one-barrier proof, now applied to all blocks.

The invariant quotient consists exactly of occupation tuples c=(c_1,...,c_k), with 0<=c_i<=n_i, sum c_i=r, and every prefix sum >= sum b_i. The rate from c to c-e_p+e_q, when feasible and p != q, is c_p(n_q-c_q). Each state has positive weight prod binom(n_i,c_i), so the row Laplacian L is reversible and similar to a real symmetric matrix. The quotient graph is connected: moving selected slots earlier toward the first r slots preserves all constraints. Its only zero eigenvalue is the constant eigenfunction.

The triangle bound has simple expression

    tau = min_i (sum_{j<=i} a_j + r - sum_{j<i} b_j).

Hence we need only prove that the nonconstant eigenvalues of this small quotient are >= tau.

## 2. Finite symbolic partition of an unbounded parameter space

For fixed rank r and positive composition (b_1,...,b_k), each hole count is either one of 1,...,r-1 or belongs to the unbounded region a_i=r+x_i, where x_i is an arbitrary nonnegative integer. Label the latter region by r. There are exactly r^k cells for the composition. At a large coordinate a_i>=r the capacity never binds, so the state set is constant within a cell; it is computed at the lower corner with each x_i=0.

In any term of the minimum for tau involving a large suffix coordinate a_j>=r (j>=2), its difference from the first term is at least r-(r-1)>0. Such terms can never attain the minimum. Thus the minimizing value in an entire cell is the lower-corner tau plus x_1 if the first coordinate is large. This avoids a hidden parameter-dependent minimum. All entries of L and tau are affine polynomials over Z in the large-coordinate variables.

Fix the last quotient state as reference. On functions modulo constants, take the representative with value zero at that state and subtract the last row of L from each other row. The resulting (q-1)x(q-1) matrix L' has exactly the nonzero spectrum of L, including multiplicity. For a singleton quotient no check is required. Set

    M = tau I - L'.

For every parameter cell, compute the characteristic polynomial det(t I - M) over the integral multivariate polynomial ring. If all its coefficients (including coefficients of the x monomials) are nonnegative, the polynomial is strictly positive for every real t>0, since its leading coefficient is 1. At all nonnegative x there is no positive eigenvalue of M. Reversibility guarantees real eigenvalues; hence every nonconstant quotient eigenvalue of L is >=tau. This is an exact algebraic implication, not numerical eigenvalue sampling.

## 3. Complete symbolic census

The companion [Python verifier](../sims/schubert_rank_agent13.py) constructs every positive composition, every parameter cell and every feasible occupation tuple, forms M exactly, and uses SymPy DomainMatrix.charpoly over Z or Z[x_i]. It checks every coefficient of every polynomial, with the following exhaustive results (nonzero coefficients counted, including leading coefficients, omitting singleton matrices):

| Rank | Maximum blocks | Parameter cells | Maximum quotient size | Nonzero scalar coefficients | Negative coefficients |
|---|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 0 | 0 |
| 2 | 2 | 6 | 2 | 10 | 0 |
| 3 | 3 | 48 | 5 | 478 | 0 |
| 4 | 4 | 500 | 14 | 73486 | 0 |
| 5 | 3 | 855 | 14 | 33283 | 0 |
| 6 | 3 | 2346 | 20 | 146160 | 0 |

Total 3756 cells, 253417 nonzero integer coefficients, none negative. Reproduce with python3 schubert_rank_agent13.py (SymPy 1.14.0-compatible; exact integer polynomial arithmetic). The geometric graph and real spectral reductions are analytic; the finite coefficient computation has not yet been independently reimplemented or Lean kernel-checked.

For example, for rank three, b=(1,1,1), and n=(3+x,2+y,2+z), the coefficient of t^3 in det(tI-M) is 21+2x+9y+8z, and the constant coefficient has 30 positive monomials. This illustrates why an unbounded capacity interval is certified without evaluating it at finitely many integer values.

## 4. Limits and next step

The theorem establishes the proposed Schubert triangle-gap inequality in new nonuniform families. It does not by itself prove a new case of the original Dyck gap beyond the uniform rank-seven result. A promising route for the original is to diagonalize the coefficient of the initial bulk size in the invariant quotient using binomial monomials on suffix occupancies: if the bulk has size a>=r, its coefficient is the pure-deletion operator with eigenvalue equal to monomial degree. On the quotient shifted by a+r-1 the coefficient is diagonal with entries degree-1>=0. A single positive-definite symmetric-part certificate in this basis can therefore prove all larger bulk sizes, unlike checking each bulk separately. Investigate this in conjunction with exact finite-bulk congruence certificates.
