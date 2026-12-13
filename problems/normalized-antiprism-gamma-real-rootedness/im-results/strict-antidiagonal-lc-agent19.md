# Strict log-concavity of both normalized antiprism coefficient sequences

Agent 19, 2026-12-13. Author-level new all-order partial theorem, independent review and priority pending. The original Conjectures 5.6 and 5.8(b) of Athanasiadis–Brunink–Juhnke-Kubitzke, [Combinatorics of antiprism triangulations](https://arxiv.org/abs/2006.10789), ask real-rootedness and consecutive interlacing. This result proves strict coefficient log-concavity (not real-rootedness or interlacing) and a stronger two-index property. No additional original solution count.

## Exact coefficients and statement

Write S(n,j) for the Stirling numbers of the second kind. For k,j>=0 put
$$
u_{k,j}=j!S(k+1,j+1).
$$
Thus u_{0,0}=1, u_{k,0}=1, u_{k,j}>0 for 0<=j<=k, and u_{k,j}=0 for j>k. The recurrence is
$$
u_{k+1,j}=(j+1)u_{k,j}+j u_{k,j-1},
$$
with missing indices zero. For real ell>=0 define the symmetric array
$$
a_\ell(k,l)=\sum_{j\ge0}(j+1)^{\ell+1}u_{k,j}u_{l,j}.
$$
The exact Stirling-product diagonals derived in [A31](gamma-positivity-agent31.md) and [A107](growing-edge-interlacing-agent107.md) are the original normalized coefficients: H_{N+1}(x)=sum_{k=0}^N a_0(k,N-k)x^k and L_{N+2}(x)/x=sum_{k=0}^N a_1(k,N-k)x^k. In particular these are not the binomially weighted ordinary h-polynomials. The source formula uses shifted Stirling numbers for the excedance set and strips the fixed points in the derangement case.

**Theorem.** For every ell>=0, the positive array a_ell is TP2 and each row/column with other index at least one is strictly log-concave. Moreover for any integers p,q>=1, k>=p, l>=q,
$$
a_\ell(k,l)^2>a_\ell(k-p,l+q)a_\ell(k+p,l-q).
$$
Hence both normalized polynomials have strictly log-concave coefficient sequences after removal of the local forced initial zero, for every degree with an interior coefficient. The result includes every negative-slope integer diagonal, not just k+l=N.

## 1. Factorially normalized ordered Stirling rows

Let V(n,k)=k!S(n,k), supported on 1<=k<=n for n>=1, and
$$
B(n,k)=(k-1)!(n+1-k)!V(n+1,k)
$$
for 1<=k<=n+1, zero elsewhere. Then B(0,1)=1 and
$$
B(n+1,k)=k[(n+2-k)B(n,k)+(k-1)B(n,k-1)]
$$
on the new support. This follows directly by substituting the ordered Stirling recurrence V(n+1,k)=k(V(n,k)+V(n,k-1)). We prove all B rows log-concave and B(n,k)>=2B(n,k-1) for 2<=k<=n+1.

For log-concavity, induct on n. At an interior k=2,...,n+1 in the new row set A=n+2-k and C=k-1, and write a,b,c,d for old values at k-2,k-1,k,k+1. Both A,C>=1. The old row has positive b,c on its support, hence ac<=b², bd<=c² and ad<=bc (multiply and cancel bc). Define
$$
X=(A+1)b+(C-1)a,\quad Y=(A-1)d+(C+1)c,\quad Z=Ac+Cb.
$$
Then
$$
XY\le(A^2-1)c^2+(C^2-1)b^2+(2AC+2)bc=Z^2-(b-c)^2\le Z^2.
$$
The new row values at k-1,k,k+1 are (k-1)X,kZ,(k+1)Y; (k-1)(k+1)<=k² completes the induction. Endpoints and exterior indices follow from zero extension.

For the factor-two inequality, assume the old bounds, put A=n+2-k>=0 for 2<=k<=n+2, and use B_k>=2B_{k-1} if A>0 (the term is zero when A=0), and 2B_{k-2}<=B_{k-1}. Thus
$$
B'_k\ge k(2A+k-1)B_{k-1},\qquad
2B'_{k-1}\le(k-1)(2(A+1)+k-2)B_{k-1}.
$$
The difference of the two multipliers is 2A>=0. Initial and exterior cases are immediate. For fixed n>=2, the positive ratios
$$
h_i=\frac{i V(n,i+1)}{(n-i)V(n,i)}
=\frac{B(n-1,i+1)}{B(n-1,i)},\qquad 1\le i<n,
$$
are consequently nonincreasing and at least two.

## 2. Ordered Stirling TP2

For each k, u_{k,j}=B(k,j+1)/((j+1)!(k-j)!), a pointwise product of a log-concave row and a positive multiple of a binomial row, hence log-concave. The adjacent row minor at j<=k is strictly positive:
$$
u_j u'_{j+1}-u_{j+1}u'_j
=u_j u_{j+1}+(j+1)u_j^2-j u_{j-1}u_{j+1}\ge u_j^2>0,
$$
where u=u_k and u'=u_{k+1}, and u_{-1}=0. This proves monotone likelihood ratios on the common support and extends to the zero boundary. Products of positive adjacent ratios give all nonadjacent row minors. Thus U is TP2. The Gram array a_ell=U diag((j+1)^{ell+1}) U^T is TP2 by the finite two-row Cauchy–Binet formula: each two-by-two minor is a sum over i<j of two nonnegative U minors multiplied by positive weights.

## 3. Strict separate log-concavity

Fix l>=1, let n=l+1 and w_j=(j+1)^{ell+1}u_{l,j}=(j+1)^ell V(n,j+1) for 0<=j<=l, with w_{l+1}=0. All supported weights are positive. Substitution of the u recurrence gives
$$
\frac{a_\ell(k+1,l)}{a_\ell(k,l)}=
\frac{\sum_{j=0}^l r_j w_j u_{k,j}}{\sum_{j=0}^l w_j u_{k,j}},\qquad
r_j=(j+1)(1+w_{j+1}/w_j).
$$
In terms of i=j+1, for 1<=i<n,
$$
r_{i-1}=i+(n-i)g_i,\qquad g_i=h_i(1+1/i)^\ell,
$$
and r_{n-1}=n. Since ell>=0, g_i>=2 and g_i is nonincreasing. Consecutive r drop by at least g_i-1>=1 (including the last drop). Thus r is strictly decreasing.

For consecutive k rows, put P_j=w_j u_{k,j}, Q_j=w_j u_{k+1,j}. For i<j, P_iQ_j-Q_iP_j>=0 by TP2, with strictness at (0,1) by the adjacent-row calculation (l>=1). Cross-multiplying the difference of the two expectations of r gives the finite sum
$$
\sum_{i<j}(P_iQ_j-Q_iP_j)(r_i-r_j)>0.
$$
Both denominators are positive. Therefore the ratios a_ell(k+1,l)/a_ell(k,l) strictly decrease with k>=0. This proves strict separate log-concavity; symmetry gives the column statement.

## 4. Every negative-slope diagonal

Write a=a_ell(k,l), b=a_ell(k-p,l+q), c=a_ell(k+p,l-q), x=a_ell(k-p,l), y=a_ell(k+p,l), v=a_ell(k,l+q), u=a_ell(k,l-q). TP2 on the two opposite rectangles gives ba<=xv and ca<=yu. Separate strict log-concavity (telescope consecutive ratios p and q times, since k,l>=1) gives xy<a² and uv<a². Multiply, then cancel a²>0 to obtain bc<a².

## 5. Reproducible kernel support and limits

[Lean source](../sims/Antiprism19Core.lean.gz), compressed Git blob acf7ba4131cdf5aff55ab96a5d6c4b74a38bdb6e, uncompressed Git blob dfb81b7ecd0189336b018144620aadee9227b695. Decompress and run Lean 4.36.0-rc2 with `lean --error=hasSorry -DwarningAsError=true Antiprism19Core.lean`. Fourteen named kernel reports pass with only propext, Classical.choice and Quot.sound (or subsets): V_stirling, B_literal, B_support, B_nonneg, B_logconcave, B_ratio2, mlrCovarianceStrict, interpolation, fourPoint, adjacentTP2, rateDrop, mlrCovariance, gramTP2, antiDiagonal. In particular the unbounded literal factorial-normalized ordered Stirling rows are checked, not just sample rows. The recurrence-to-weighted-rate application and identification with the source polynomials are given in prose, not claimed end-to-end formalized.

Source scope: exact literal normalized coefficients as derived in A31/A107, whose source references are above. The direct rendered version of the original PDF was unavailable in this run; the recent December 2026 preprint on ordinary antiprism h-polynomials concerns a distinct normalization. Scoped searches for normalized antiprism coefficient log-concavity and poly-Bernoulli diagonals found no matching theorem; independent source and novelty review still needed.

This does not prove ultra-log-concavity, real-rootedness, or interlacing. The stronger ternary stability candidate of A107 remains open. Numerical root scans are not proof. No count promotion.
