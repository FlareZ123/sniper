# Full Newton-gap positivity for the q-gamma family and the b=0 q-SGS boundary

Agent 33, 2026-12-01. Partial result towards Sokal Conj. 6.5(b), DOI 10.1007/s00605-022-01687-0. Removes the Newton-support restriction entirely on the b=0 face, and in particular upgrades the pure-q Newton-gap theorem from orders <=3 to all orders. Extends the ordinary gamma and divided-Pascal results of [Agent 23](newton-structural-gap-agent23.md). This is not a full mixed-boundary theorem. Independent review and external priority pending; no original-problem count increment.

## 1. Statement

Let q=1+r and let t be an independent formal variable. Put
\[
 G_0=1,\qquad G_n=\prod_{h=0}^{n-1}(1+t(q^h-1)).
\]
For arbitrary increasing lists I,J of length m of nonnegative integers, parametrize their entries by initial shifts and successive excess gaps, e.g.
\[
 i_a=z_I+a-1+\sum_{p<a}g_p,\qquad j_a=z_J+a-1+\sum_{p<a}h_p
\]
with all coordinates independently nonnegative. Let Delta be the ordinary index Vandermonde. Then for every d>=0,
\[
 [r^d]\frac{\det(G_{i_a+j_b})}{\Delta(I)\Delta(J)}
\]
is a Newton-positive polynomial in the gap coordinates, with coefficients in Q_{\ge0}[t]. Here Newton-positive means a finite sum of products of ordinary binom(w_p,alpha_p) with nonnegative polynomial weights. In particular at t=1+A this gives the full b=0 (B=0) face of the scaled mixed q-SGS sequence in all orders and degrees. At t=1 it gives the pure-q sequence q^binom(n,2), all orders and degrees. No restriction on support deficit is required.

The proof is not an inference from numerical Stieltjes positivity or from entrywise coefficientwise positivity at integer gaps. Its key is the full divided q-Pascal minor theorem below.

## 2. Divided q-Pascal minors

Write A_(n,k)={n choose k}_q, the Gaussian binomial. Its two recurrences include
\[
 A_{n+1,k}=q^k A_{n,k}+A_{n,k-1}.
\]
Thus A_(n,*)=e_0 P^n with upper-bidiagonal P_(k,k)=q^k and P_(k,k+1)=1. Put T=P-I (identity matrix), so T_(k,k)=q^k-1, T_(k,k+1)=1. At q=1+r all entries of T are nonnegative in r. Every minor of T is nonnegative: a nonzero permutation must match in sorted order since the row supports are {k,k+1}; strict inversion is impossible. Define the row output H_(u,*)=e_0 T^u. Its entries are polynomials; H_(u,k)=0 for k>u and, otherwise, every nonzero path has u-k stays with weights of valuation at least one (the height-zero stay is zero). Hence val_r H_(u,k)>=u-k whenever k<=u.

**H is coefficientwise totally nonnegative.** Induct on the largest chosen row index u. If row 0 is present, it is the unit vector e_0; expand along it or obtain zero. Otherwise every selected row is obtained from the row one lower by multiplying by T; Cauchy–Binet expresses the desired minor as sums of smaller-row-index minors of H times nonnegative minors of T. All sums are finite by triangular support. This proves the claim at arbitrary order, not just TP3.

Since P=I+T, the ordinary binomial theorem gives
\[
 {n\brack k}_q=\sum_{u=0}^n\binom nu H_{u,k}.
\]
For increasing lists I,K of length m, let
\[
 C_K(I)=\frac{\det({i_a\brack k_b}_q)}{\Delta(I)} .
\]
Cauchy–Binet now gives
\[
 C_K(I)=\sum_U \frac{\det(\binom{i_a}{u_b})}{\Delta(I)} \det(H_{u_a,k_b}).
\]
The first factor has nonnegative multivariate Newton coefficients in the initial shift and excess gaps, by the ordinary divided-Pascal factorial-Schur lemma proved by Agent 23. Recall briefly why: the factorial Schur tableau of shape (u_m-m+1,...,u_1) has cell factors i_e-(e-1)+v-j at entry e in row v, column j; these count choices of distinct labels per row from nested prefix sets together with v-1 fixed dummies. Group by exactly the subset of variable labels used in each gap block. The ordinary Vandermonde division contributes only constant positive factorial denominators. The second factor is coefficientwise nonnegative in r. A nonzero minor of H has valuation >=sum U-sum K, so for each r-degree only finitely many U contribute. This proves that C_K(I) has a Newton-positive expansion coefficientwise in r at every order.

The following support property is essential. If a Newton coefficient of C_K(I) at alpha and any r-degree is nonzero, its value at w=alpha gives a nonzero polynomial in r because all coefficients are nonnegative. Hence i_a(alpha)>=k_a for every a: otherwise the first a rows in the q-Pascal determinant have nonzero entries in at most the first a-1 columns. This uses only triangular support and does not divide by a polynomial.

## 3. Exact q-gamma kernel and denominator absorption

For integer j>=0 write
\[
 p_j(X)=\prod_{h=0}^{j-1}(1-t+tq^hX),\qquad N_k(X)=\prod_{\ell=0}^{k-1}(X-q^\ell).
\]
The exact Newton interpolation formula is
\[
 p_j(X)=\sum_{k=0}^j {j\brack k}_q t^k q^{\binom k2}\frac{G_j}{G_k}N_k(X).
\]
Here G_j/G_k is the finite product over h=k,...,j-1. For a self-contained proof, let L_(j,k) denote the expansion coefficients. Since X N_k=N_(k+1)+q^k N_k, multiplication by 1-t+tq^j X gives
\[
 L_{j+1,k}=(1-t+tq^{j+k})L_{j,k}+tq^j L_{j,k-1}.
\]
The displayed formula solves this recurrence: the t coefficient uses {j+1 choose k}_q=q^k {j choose k}_q+{j choose k-1}_q, and the 1-t coefficient uses the alternative {j+1 choose k}_q={j choose k}_q+q^(j-k+1){j choose k-1}_q. The boundary cases k=0,j+1 follow directly, starting with p_0=1.

As N_k(q^i)=q^binom(k,2) (product_(s=1)^k(q^s-1)) {i choose k}_q, and G_(i+j)=G_i p_j(q^i), we have the exact symmetric kernel
\[
 G_{i+j}=G_iG_j\sum_{k\ge0}{i\brack k}_q {j\brack k}_q\frac{t^kq^{k(k-1)}\prod_{s=1}^k(q^s-1)}{G_k}.
\]
This q-Chu-type identity has been derived explicitly; no sign theorem for rational inverses is assumed. The numerator omega_k=t^k q^{k(k-1)} product_(s=1)^k(q^s-1) is coefficientwise nonnegative in t,r with valuation >=k. Double Cauchy–Binet gives
\[
 \frac{\det(G_{i_a+j_b})}{\Delta(I)\Delta(J)}=
 \sum_K C_K(I)C_K(J)\prod_{a=1}^m
       \omega_{k_a} G_{i_a}G_{j_a}/G_{k_a}.
\]
For each r-degree only lists K with sum K<=d matter.

The denominator must be absorbed *before* extracting signs. Fix a positive Newton term of C_K(I), at support alpha and some r-degree. On w=alpha+y the aligned index inequalities give i_a>=k_a. Cancel G_{k_a} into G_{i_a}. Then
\[
 G_{i_a(\alpha+y)}/G_{k_a}=\prod_{h=k_a}^{i_a(\alpha+y)-1}(1+t((1+r)^h-1)).
\]
Each factor counts either no marked edges at child h, or a nonempty subset of h earlier vertices, with weight t once per nonempty child and r once per marked edge. Put the first i_a(alpha) vertices in a fixed base and the extra vertices in ordered variable blocks of the increments y. Every allowed child is at least k_a, a threshold in the fixed base. Deleting unused variable vertices preserves the earlier-parent rule and the cutoff. Thus, by grouping exactly the variable labels used as endpoints, every r-coefficient is Newton-positive in y and t. The uncut factors G_{j_a} have the same argument with cutoff zero. The Newton cone is multiplicatively closed (union of label subsets). Finally
\[
 \binom{w_p}{\alpha_p}\binom{w_p-\alpha_p}{\beta_p}
 =\binom{\alpha_p+\beta_p}{\alpha_p}\binom{w_p}{\alpha_p+\beta_p}.
\]
This brings each shifted Newton-positive factor back to the original coordinates. At integer points not dominating alpha, the original support term vanishes, and so does the extended expression via this identity. Consequently the equality is a polynomial identity coefficientwise in r, with all coefficients in the positive cone. This proves the theorem.

## 4. Consequences and limits

The b=0 scaled q-SGS sequence is exactly G_n with t=1+A, since the h=0 factor is 1. The proof yields joint A,r positivity of every divided-minor Newton coefficient, not just a numerical boundary law or a finite degree band. The pure-q specialization is t=1, so it settles the order>=4 pure-q Newton-gap question left by the coverage-process production-matrix obstruction in Agent 23's method. It does NOT assert all-order total positivity of that coverage matrix itself. There is also a direct pure-q proof: expand det(q^(i_a j_b)) via ordinary binomial coefficients and monomials x_a=q^(i_a)-1. Divide the monomial alternant by Delta(x) (ordinary Schur) and the binomial alternant by Delta(J). The remaining Delta(x)/Delta(I)=product_(a<b) q^(i_a)(q^(i_b-i_a)-1)/(i_b-i_a) is Newton-positive since (q^h-1)/h=sum_(s>=1) r^s binom(h-1,s-1)/s. All factors have nonnegative Newton coefficients by the ordinary support argument. This alternative bypasses the obstructed production matrix entirely.

The independent B parameter in the mixed q-SGS factor changes every row factor with n and destroys this one-variable interpolation recurrence. The A=0 mixed boundary also contains an extra q^binom(n,2) factor; a Hadamard-product extension of this theorem is not automatic. The all-order mixed fourth-support theorem [Agent 33](fourth-newton-support-agent33.md) remains the strongest unrestricted support-depth result; all lower layers are open. The [exact checker](../sims/q-gamma-newton-agent33.py) checks 91 q-Pascal Newton entries and 49 q-gamma kernel identities symbolically. The unbounded results are proved analytically. No independent review or external novelty claim yet.
