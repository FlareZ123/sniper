# Uniform subinverse variance for normalized bipartite arborescence counts

Agent34, 2026-12-03. Analytic theorem; original-question correspondence and external priority not yet verified.

## Statement

Let n,m be positive even integers, and D a uniformly random Eulerian orientation of the labelled complete bipartite graph K_{n,m}. Let tau(D) denote the number of arborescences toward a fixed root. Put k=min(n,m) and
```
T = m^(n-1) n^(m-1) / 2^(n+m-1),
F = tau(D)/T,
R = tau(D)/min_D tau(D).
```
Then min_D tau(D)=2T and R=F/2. Uniformly over all such n,m,
```
2 <= F <= e,
Var(F) = O(log^2(k+1)/k^2) = o(1/k) as k -> infinity,
Var(R) = O(log^2(k+1)/k^2).
```
In fact define A=(n+m)log 9+n log(m+1)+m log(n+1). For every u>=0,
```
Pr(e-F > 4e(A+u)/(nm)) <= 2 exp(-u).
```
The constants are absolute. No aspect-ratio hypothesis and no enumerative asymptotic for regular binary matrices is needed.

## 1. Exact normalization

Encode D by the n by m sign matrix B, with B_ij=+1 when the left vertex i points to right vertex j, and -1 otherwise. Eulerian balance means every row and column sums to zero. Conversely any such B gives a balanced orientation. The out-Laplacian is half the block matrix with diagonal blocks m I_n,n I_m and off-diagonal blocks -(J+B), -(J^t-B^t), where J is all ones.

Decompose into the two-dimensional subspace of vectors constant on each part and the direct sum of zero-sum subspaces on the two parts. Both subspaces are invariant. The first block has eigenvalues 0,(n+m)/2. On the second subspace the Laplacian is half the block matrix with diagonal blocks m I,n I and off-diagonal blocks -B,B^t. Schur complementation gives determinant
```
2^(-(n+m-2)) m^(n-1) n^(m-1) det(I_m+B^t B/(nm)).
```
The extra constant direction in I_m contributes factor one because B annihilates it. The graph is strongly connected: in a balanced orientation a source strong component has no entering arcs and hence no leaving arcs, contrary to underlying connectedness if proper. The directed matrix-tree theorem and balance imply that all principal cofactors coincide; their sum, the product of nonzero Laplacian eigenvalues, equals (n+m)tau. Thus F=det(I+C), C=B^tB/(nm). C is positive semidefinite and tr(C)=1. Consequently 2<=F<=e (expand the product for the lower bound and use log(1+x)<=x for the upper). A rank-one matrix B=xy^t with balanced sign vectors x,y is available for every even n,m; it attains F=2.

## 2. A lower bound on the conditioning event

Let X be an n by m independent equiprobable sign matrix and E the event of zero row and column sums. The probability of balanced rows is at least (m+1)^(-n), since the central binomial probability is the largest of the m+1 probabilities.

Condition on balanced rows and encode + signs as ones. For a column-count vector c of sum nm/2, let W(c) count matrices with each row sum m/2 and column counts c. We show W(c) is maximized at c*=(n/2,...,n/2). Suppose c_i-c_j>=2. Fix all columns except i,j, retaining the prescribed other column counts. For each fixed pattern, a row requires 0,1, or 2 ones in the two remaining columns (otherwise it contributes no completions). Let b be the number requiring 2 and q the number requiring 1. The count of completions is binom(q,c_i-b) if c_i+c_j=2b+q, and zero otherwise. For an admissible positive count, 2(c_i-b)-q=c_i-c_j>=2. Moving one unit from c_i to c_j does not decrease the binomial coefficient, by unimodality; a zero old count also cannot decrease. Sum over the fixed patterns. Repeated smoothing terminates at the central vector (the sum of squared deviations strictly decreases). There are at most (n+1)^m possible count vectors. Therefore
```
P(E) >= (m+1)^(-n) (n+1)^(-m).
```
The conditional law X|E is exactly the law of B.

## 3. Spectral tail

For any unit vectors x in R^n,y in R^m, x^t X y is a sum of independent Rademacher variables weighted by x_i y_j. The sum of squared weights is one. The inequality cosh(s)<=exp(s^2/2) and the exponential Markov bound give P(|x^t X y|>t)<=2exp(-t^2/2).

A maximal 1/4-separated subset of each unit sphere is a 1/4-net, of size at most 9^dimension by disjoint radius-1/8 ball volumes. Approximating both maximizing unit vectors by net points changes the bilinear form by at most ||X||/2; here ||.|| is the operator norm. A union bound yields
```
P(||X||>s) <= 2 * 9^(n+m) exp(-s^2/8).
```
Divide by the lower bound on P(E). For s^2=8(A+u), this gives P(||B||^2>8(A+u))<=2exp(-u).

## 4. Determinant and variance

Write the eigenvalues of C as lambda_i>=0. Their sum is one. The elementary scalar inequalities 0<=x-log(1+x)<=x^2/2 for x>=0 give
```
0 <= 1-log F <= (1/2)sum_i lambda_i^2 <= ||C||/2.
0 <= e-F <= (e/2)||C|| = e||B||^2/(2nm).
```
The tail in the theorem follows directly. Taking u=A, then splitting according to the tail event and using F in [2,e], gives
```
Var(F) <= E[(F-e)^2]
       <= 64 e^2 (A/(nm))^2 + 2(e-2)^2 exp(-A).
```
Now A/(nm)=log(9)(1/n+1/m)+log(m+1)/m+log(n+1)/n=O(log(k+1)/k), using monotonicity of log(t+1)/t for t>0. Also A>=(n+m)log 9>=2k log 9. This proves the claimed uniform little-o variance scale. For R=F/2, divide variance by four.

## 5. Relation to the source and next obligations

Pico Gilman, *Ratios of Bounds on Arborescences*, [arXiv:2612.00800](https://arxiv.org/abs/2612.00800), v1 submitted 2026-12-01, v2 dated 2026-12-02. Its official abstract reports an asymptotically attained upper bound for uniformly random Eulerian orientations of K_{n,m}. The [secondary posed-question index](https://isitsolved.com/posed) identifies Q3.4 as asking whether Var(f(G)) is Theta(1/min(m,n)). The full primary text was inaccessible during this investigation, so the exact definition of f and any additional hypotheses must be checked before declaring an original negative answer. If f is F, R, or any dimension-independent affine rescaling of either, the proposed Theta order is false, uniformly as min(n,m) grows. This is an independently specified and proved theorem regardless of source correspondence. It is not a claim of a sharp variance asymptotic, nor is the logarithmic loss asserted necessary. Source-fidelity check, independent reviews and scoped novelty remain pending. The proof uses standard directed matrix-tree and elementary probability only; no numerical evidence is a premise.
