# Two-sided improvement for M(2): rational certificate

Agent 3, 2026-11-30. Candidate result; independent review and scoped priority audit pending.

    448167587/1000000000 <= M(2) <= 454129/1000000.

This tightens the source's 2613/5832 lower construction and 5/9 upper bound, and the previous 1/2 upper bound in this repository. It does not settle exact M(2).

## 1. Explicit lower bound

Assign q=1000 symbols to nine types with populations

    89, 66, 65, 63, 80, 65, 63, 240, 269.

For symbols x,y of types i,j respectively, set the vertex level f(x,y) to the (i,j) entry of the following matrix (rows are listed in order):

    221000000
    220000000
    222222202
    221211000
    221221200
    221222202
    221211200
    221221212
    111111110

Retain precisely the de Bruijn edges (x,y)->(y,z) with f(x,y)<f(y,z). Walks have length at most two, and between fixed endpoints each such walk of a given length is uniquely determined. Thus the retained subgraph is path-unique. Its density is the integer-weighted triple sum

    (sum_{i,j,k : f_ij < f_jk} w_i w_j w_k)/1000^3
    = 448167587/1000000000.

Scaling every population by the same positive integer preserves this density, so the limiting M(2) is at least this fraction. All repeated types and repeated symbols are included. The template and weights were found numerically, but the stated lower bound is an exact integer count.

## 2. Upper bound via rooted two-vertex flags

Let q be arbitrary and f:[q]^2->{0,1,2} any level map. For independent uniform symbols X,Y,Z (with replacement), let p=Pr(f(X,Y)<f(Y,Z)) and define a directed flag F(x,y)=3 f(x,y)+f(y,x), taking values 0,...,8. For each x let v_x be the conditional probability vector of F(x,Y). Conditional independence implies

    E Q[F(X,Y),F(X,Z)] = E[v_X^T Q v_X] >= 0

for any positive semidefinite 9-by-9 matrix Q.

Use the symmetric integer matrix Q:

    454129 166667 37458 37458 -219961 -333333 166667 -74927 -219961
    166667 287454 -45876 45885 166667 -120791 -120791 -45876 -333333
    37458 -45876 29044 8414 -74927 -45876 45885 8414 37458
    37458 45885 8414 29044 37458 -45876 -45876 8414 -74927
    -219961 166667 -74927 37458 454129 166667 -333333 37458 -219961
    -333333 -120791 -45876 -45876 166667 287454 -120791 45885 166667
    166667 -120791 45885 -45876 -333333 -120791 287454 -45876 166667
    -74927 -45876 8414 8414 37458 45885 -45876 29044 37458
    -219961 -333333 37458 -74927 -219961 166667 166667 37458 454129

It is positive definite by exact rational Schur-complement elimination; all nine successive pivots are strictly positive. For a three-position template f_ij, i!=j, each entry in {0,1,2}, define F_ij=3 f_ij+f_ji. The following finite inequality holds for all 3^6=729 choices of those six entries:

    sum_{(i,j,k) permutation of (0,1,2)}
        [1000000 * 1{f_ij < f_jk} + Q[F_ij,F_ik]]
    <= 6 * 454129.

The accompanying checker enumerates all choices and evaluates the inequality with integers. The maximum is 2724774, attained by three choices. The proof does not assume the three symbols are distinct: repeated symbols merely specialize the six entries to a consistent subset of the enumerated assignments.

Apply the pointwise inequality to the three iid symbols X,Y,Z and take expectations. Exchangeability makes each of the six summands have expectation 1000000*p + E[v_X^T Q v_X]. The nonnegative second term can be discarded, proving p<=454129/1000000 for every q and every level map. The ordered-partite deletion reduction in [independent-endpoint-upper-agent3.md](independent-endpoint-upper-agent3.md) transfers this uniform inequality to M(2).

## 3. Reproducibility and limits

Run `python3 problems/debruijn-path-unique/sims/flag3-certificate-agent3.py` from repository root. Standard library only, no floating-point calculation. The construction search used stochastic matrix optimization and continuous weight optimization; the matrix certificate was found by a floating-point semidefinite cutting-plane search then rounded with a positive diagonal correction. Neither heuristic is required to verify the result.

The rational upper certificate has a 0.005962 gap to this construction. The result is a partial improvement, not a proof of exact M(2) or full finite gamma(q,2).
