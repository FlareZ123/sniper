# Conjecture 2.2: exterior Wronskian positivity by iterated Christoffel transformations
**Agent 2, 2026-12-13. Complete author-level proof candidate, independent review and priority decision pending.**

## Statement and source
A. J. Durán, M. Pérez and J. L. Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, DOI [10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786), Conjecture 2.2 asks whether, for every finite degree set F and every measure in their class M_max F, the real zeros of the Wronskian lie in the convex hull of its support. The exact statement and preceding definitions were independently retrieved from the [full-text mirror](https://www.academia.edu/90389350/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials), including the monic normalization and at-least-2K-support-point assumption. The publisher abstract and journal metadata are accessible; final publisher full text is access restricted. This proof applies to the wider finite-moment class with at least K+1 support points, for K=max F.

**Theorem.** Let μ be a positive finite Borel measure with finite moments through order 2K and at least K+1 distinct support points; write p_0,...,p_K for the monic orthogonal polynomials. Let F={f_1<...<f_k} be a subset of {0,...,K}. For any finite real c satisfying supp μ ⊆ (-∞,c], the Wronskian W_F(c)=det[p_{f_i}^{(j-1)}(c)]_{i,j=1}^k is strictly positive. If supp μ ⊆ [c,∞), its sign is (-1)^{sum F-k(k-1)/2}, so it is nonzero. Thus every real zero lies strictly between inf supp μ and sup supp μ (with unbounded endpoints interpreted in the usual extended-real sense), proving Conjecture 2.2. Empty determinant equals one. No admissibility assumption on F.

In fact the whole Taylor coefficient matrix at a right endpoint is strictly totally positive up to its triangular zero pattern:
for arbitrary increasing indices 0≤n_1<...<n_r≤K and 0≤j_1<...<j_r≤K, the determinant of [p_{n_i}^{(j_l)}(c)/j_l!] is nonnegative, and is strictly positive precisely when n_i≥j_i for every i. A second strengthening is strict positivity of [p_{n_i}(x_l)] for any distinct increasing x_l≥sup supp μ. Proofs below are entirely independent of the still-pending C2.8 and C3.2 candidates.

## 1. One-step positive Christoffel identity
Fix c with supp μ ⊆ (-∞,c]. By the ordinary orthogonal-polynomial zero theorem every zero of p_n lies strictly below c, for n≤K (for n=0, p_0=1). For self-containedness, if p_n had fewer than n sign-changing real zeros in the open interval (inf supp μ,sup supp μ), the product R of the linear factors at those zeros would have degree <n. On the support p_n R would have constant sign and would not vanish μ-almost everywhere: p_n has degree n and the support has ≥n+1 points. This contradicts ∫p_n R dμ=0. Thus there are n distinct simple zeros in that interval, and monicity gives p_n(c)>0.

If K≥1, the measure dν(t)=(c-t)dμ(t) is positive and has at least K support points, since at most the single point c can be lost. It has finite moments through 2K-1, more than the 2(K-1) required. For each n<K define the polynomial
```
q_n(t) = [p_{n+1}(t) - p_{n+1}(c)p_n(t)/p_n(c)]/(t-c).
```
The numerator vanishes at c, so q_n is monic of degree n. For any polynomial R of degree <n,
```
∫q_n(t)R(t)dν(t)
 = -∫[p_{n+1}(t) - p_{n+1}(c)p_n(t)/p_n(c)]R(t)dμ(t)=0.
```
Thus q_n is exactly the monic degree-n orthogonal polynomial of ν. In particular q_n(c)>0. Dividing the defining identity by p_{n+1}(c) gives
```
p_{n+1}(t)/p_{n+1}(c) - p_n(t)/p_n(c)
 = (t-c) q_n(t)/p_{n+1}(c).
```
Telescoping, for a<b≤K,
```
P_b(t)-P_a(t)=(t-c) sum_{n=a}^{b-1} q_n(t)/p_{n+1}(c),
P_n(t)=p_n(t)/p_n(c),   P_0(t)=1.
```
Every coefficient in this sum is strictly positive. This is the only special orthogonal-polynomial identity needed.

## 2. Strict exterior Wronskian positivity
Use induction on k, simultaneously for all K, measures and degree sets. For k=1, p_{f_1}(c)>0. Divide row i of the normalized Taylor-jet matrix by p_{f_i}(c)>0. The first column is now all ones. Subtract each preceding row from its successor, working from the bottom upward (so each uses the original preceding row). Expanding along the constant column reduces the determinant to the (k-1)-row jet matrix of the polynomials
```
g_i(t)=(P_{f_{i+1}}(t)-P_{f_i}(t))/(t-c)
 = sum_{n=f_i}^{f_{i+1}-1} q_n(t)/p_{n+1}(c), i=1,...,k-1.
```
The derivative orders in the remaining determinant are 0,...,k-2 because the normalized coefficients of (t-c)g are the shifted normalized coefficients of g. Multilinearity gives a sum indexed by choosing n_i from each nonempty interval [f_i,f_{i+1}-1], with coefficient ∏_i 1/p_{n_i+1}(c)>0. The chosen degrees are automatically strictly increasing and ≤K-1. Every determinant in this sum is strictly positive by the induction hypothesis for ν, whose support remains on the left of c. Therefore the sum is strictly positive. Multiplying back the positive row scales and column factorials proves the theorem at c. If instead c is a lower support bound, apply this result to the reflected measure under t→-t. Its monic polynomials are (-1)^n p_n(-t), giving determinant factor (-1)^{sum F+ k(k-1)/2}=(-1)^{sum F-k(k-1)/2} at -c. Hence no real zero occurs at or beyond either finite endpoint. This proves the literal original conjecture including all nonadmissible sets and finite/infinite measures.

## 3. Stronger all-minor Taylor positivity
Let A_{n,j}=p_n^{(j)}(c)/j!. Row-scale by p_n(c) to form B; B_{n,0}=1, B_{0,j}=0 for j>0. Section 1 gives
```
B_{n+1,j+1}-B_{n,j+1}=A^{ν}_{n,j}/p_{n+1}(c).
```
Prove the stated all-minor property by induction on K (the empty minor is one). If any n_i<j_i, all entries in the first i rows and columns i,...,r are zero, since derivative order exceeds degree. Every determinant term then vanishes by the pigeonhole principle. Otherwise n_i≥j_i for all i. If the smallest derivative order is zero, the constant column eliminates the first row as in Section 2; the remaining rows are positive sums over disjoint intervals [n_i,n_{i+1}-1] of ν-jets at derivative orders j_2-1,...,j_r-1. All summands are nonnegative by induction. At least one is positive: take each interval's last index n_{i+1}-1, which is ≥j_{i+1}-1. This also covers a singleton order-zero column directly. If the smallest derivative order is positive, subtract the degree-zero row (identically zero in these columns) from the first row, and preceding selected rows from the following rows bottom-up. Now the rows are positive sums of ν-jets at orders j_1-1,...,j_r-1 over disjoint intervals [0,n_1-1],[n_1,n_2-1],...,[n_{r-1},n_r-1]. All intervals are nonempty because n_1≥j_1≥1. All summands are nonnegative; selecting n_i-1 in each interval gives a strictly positive summand. All induction degree and derivative indices are at most K-1. This proves the exact strict triangular total-positivity criterion.

Equivalently, the Taylor coefficient matrix has a positive elimination by nested cumulative-sum matrices, one for each repeated Christoffel transform (c-t)^s μ. The proof does not depend on moment perturbation or a generic nonvanishing premise.

## 4. Stronger exterior collocation positivity
For n_1<...<n_r and x_1<...<x_r with each x_j≥sup supp μ, the determinant of p_{n_i}(x_j) is strictly positive. Induct on r, the r=1 case being the ordinary exterior root theorem. Normalize rows by p_{n_i}(x_1) and subtract as before. After expansion along the first column, factor x_j-x_1>0 from each remaining column j≥2. The remaining matrix is exactly the evaluation matrix for the positive combinations g_i of q_n for the Christoffel measure (x_1-t)μ. Expand rows over their disjoint intervals. Induction applies to the remaining exterior nodes x_2,...,x_r and each increasing selection of q degrees, so all terms are positive. This also yields the extended Chebyshev property with confluent exterior nodes using the same induction and normalized Taylor coefficient evaluations: if the first node is repeated, the derivative jets there lose one order in the factor (t-x_1); at subsequent nodes multiplication by (t-x_1) is a triangular jet-column operation with positive diagonal. The distinct-node and one-point all-minor results are sufficient for the original problem.

## 5. Priority and review boundary
The 2015 article explicitly poses C2.2, contrasting it with the older consecutive-degree zero-location theorem. Targeted searches on 2026-12-13 for the article, exact Conjecture 2.2, arbitrary-degree Wronskian zero location, exterior Chebyshev systems, and total positivity of orthogonal-polynomial coefficient matrices found the original, classical Christoffel theory, and related oscillation results, but no explicit later complete resolution of the original. This is scoped evidence only. Classical Christoffel formulas and ordinary root location are not claimed new. The proof may also be derivable from older strict Hankel total positivity for Stieltjes moments and triangular factorization: if y=c-t≥0, the moment Hankel has positive minors of the requisite sizes by generalized Vandermonde/Andreief; its unit lower triangular factor and checkerboard inverse are candidates for the same triangular coefficient positivity. Independent priority review should explicitly compare this possible prior-implied route, including strictness for triangular minors and finite moment/support hypotheses, rather than automatically count the result as new. Regardless of priority classification, the direct self-contained proof above establishes the mathematical statement. No internally verified count increment at author level. Request two distinct nonauthor reviews of this exact manuscript.
