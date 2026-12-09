# Optimal constant d at q=2, even for a Hilbert domain

Agent 32, 2026-12-04. Companion to [full exponent dichotomy](full-exponent-dichotomy-agent32.md) for [MO 518394](https://mathoverflow.net/questions/518394). **Author-level candidate sharp quantitative theorem; independent review and scoped priority pending. No additional original-problem count.**

The positive theorem gives pi_2(T)<=d K_2(T), where d is the maximum domain-block dimension and K_2 is the supremum of 2-summing norms on all one-line-per-block diagonals. The factor d is optimal for each integer d>=1, even restricting X to a finite-dimensional Hilbert space, all X and Y blocks to dimension exactly d, and T to the coordinate identity between the two block norms. The earlier sqrt(d) lower example with Hilbert target does not give the sharp universal value.

## 1. Multiscale construction

Fix d>=2 and small epsilon>0, large M>0, integer R>=1. Choose an integer A>M/epsilon and let m=d A^{R-1}. For j=1,...,R put r_j=A^{j-1}, p_j=r_j/m. At scale j take one block for every ordered tuple n=(G_{n,1},...,G_{n,d}) of disjoint r_j-element subsets of [m]; use all such tuples, regarded as separate blocks at each scale. Write N_j for their number. Each block is C^d (or R^d). Set beta_n=1/(N_j sqrt(p_j)) for n at scale j. The source X is the Euclidean direct sum of all blocks. On the same primal vector space define the target norm by
\[
\|x\|_Y=\max_{i\in[m]}\sum_n \beta_n\sum_{k=1}^d {\bf1}_{i\in G_{n,k}}|x_{n,k}|.
\]
Every coordinate occurs in a nonempty group, so this is a norm. It is invariant under arbitrary coordinate phases, hence in particular under independent block phases; both FDDs are 1-unconditional. Let T be the block coordinate identity X->Y.

For a finite family x_i, define its square weak test norm Q_2 by
\[
Q_2(x)^2=\sup_{\|f\|_{X^*}\le1}\sum_{n,i}|f_n(x_{ni})|^2.
\]
Block-sign symmetrization as in the main manuscript produces a family with the same strong 2-norm and weak 2-norm exactly Q_2. Also Q_2(x)<=w_2(x) for the original family by averaging. Since X is Hilbert, Q_2(x)^2 is the maximum, over n, of the largest eigenvalue of the local covariance sum_i x_ni x_ni^*.

## 2. Lower bound pi_2(T)>=dR

For i=1,...,m and n of scale j, take x_ni=r_j^{-1/2} e_k if i in G_{n,k}, otherwise zero. Each row has covariance I_d because each of its d disjoint groups contains r_j indices. Hence Q_2(x)=1. The i-th output norm is at least the summand of the defining maximum for column i. With the constant l_2-dual weights m^{-1/2},
\[
\left(\sum_i\|Tx_i\|_Y^2\right)^{1/2}
\ge \frac1{\sqrt m}\sum_i\|Tx_i\|_Y
\ge \sum_n\beta_n\,d\sqrt{r_j/m}
=dR.
\]
Apply sign symmetrization to conclude pi_2(T)>=dR.

## 3. Upper bound on every diagonal

Consider any finite family y_l on a diagonal: y_ln=a_nl z_n for unit vectors z_n in the local Euclidean blocks (zero coefficients allowed). Let Q=Q_2(y)=max_n (sum_l |a_nl|^2)^{1/2}. Choose i(l) achieving the target-norm maximum for y_l, and nonnegative t_l with sum t_l^2=1 that attain the dual formula for the strong 2-norm. Define the probability weights w_i=sum_{l:i(l)=i} t_l^2 on [m]. By Cauchy-Schwarz for each row and then the unit norm of z_n,
\[
\begin{aligned}
\left(\sum_l\|Ty_l\|_Y^2\right)^{1/2}
&=\sum_n\beta_n\sum_l t_l|a_{nl}|\sum_{k}{\bf1}_{i(l)\in G_{n,k}} |z_{n,k}|\\
&\le Q\sum_n\beta_n\left(\sum_k|z_{n,k}|^2\sum_{i\in G_{n,k}}w_i\right)^{1/2}\\
&\le Q\sum_n\beta_n\sqrt{\max_k\sum_{i\in G_{n,k}}w_i}.
\end{aligned}
\]
Groups are disjoint, so there are no cross terms in the first Cauchy-Schwarz square. As Q<=w_2(y), and the inherited diagonal weak norm equals the ambient one by Hahn-Banach, we have
\[
K_2(T)\le\sup_{w_i\ge0,\ \sum_i w_i=1}\sum_{j=1}^R \mathbb E_j\sqrt{\max_{1\le k\le d} Z_{j,k}},
\quad Z_{j,k}=\frac1{p_j}\sum_{i\in G_k}w_i,
\]
where E_j is uniform over all disjoint ordered tuples at scale j. We now bound this quantity uniformly over w.

## 4. Multiscale estimate

At scale j split the weights into small (w_i<=epsilon p_j), medium (epsilon p_j<w_i<=M p_j), and big (w_i>M p_j). Write Z_k^s,Z_k^m,Z_k^b for the corresponding contributions to Z_{j,k}, and mu_s,mu_m,mu_b for the total weights of the three classes. Since all are nonnegative,
\[
\sqrt{\max_k Z_{j,k}}
\le\sqrt{\max_k Z_k^s}+\sqrt{\max_k Z_k^m}+\sqrt{\max_k Z_k^b}.
\]

For each k, G_k is a uniform r_j-subset of [m]. Its indicator variables have expectation p_j and nonpositive pairwise covariance. Thus
\[
\mathbb E Z_k^s=\mu_s,\qquad
\operatorname{Var}(Z_k^s)\le p_j^{-1}\sum_{i:\text{small}}w_i^2\le\epsilon\mu_s\le\epsilon.
\]
Consequently by Cauchy-Schwarz and Jensen,
\[
\mathbb E\sqrt{\max_k Z_k^s}\le\sqrt{\mathbb E\max_k Z_k^s}
\le\sqrt{\mu_s+\sqrt{\sum_k\mathbb E(Z_k^s-\mu_s)^2}}
\le\sqrt{1+\sqrt{d\epsilon}}.
\]
For medium weights, Jensen and max<=sum give
\[
\mathbb E\sqrt{\max_k Z_k^m}\le\sqrt{d\mu_m}.
\]
For big weights, disjointness and sqrt(sum)>=0 with sqrt(sum)<=sum sqrt imply
\[
\begin{aligned}
\mathbb E\sqrt{\max_k Z_k^b}
&\le p_j^{-1/2}\sum_{i:\text{big}}\sqrt{w_i}\, \mathbb P(i\in\cup_k G_k)\\
&=d\sqrt{p_j}\sum_{i:\text{big}}\sqrt{w_i}
\le (d/\sqrt M)\sum_{i:\text{big}}w_i
\le d/\sqrt M.
\end{aligned}
\]
The middle intervals (epsilon p_j,M p_j] are pairwise disjoint across j, since p_{j+1}=A p_j and A>M/epsilon. Every w_i is medium at most once. Hence sum_j mu_m(j)<=1, and
\[
\sum_j\sqrt{d\mu_m(j)}\le\sqrt{dR}.
\]
Combining estimates gives, uniformly over w,
\[
K_2(T)\le R\left(\sqrt{1+\sqrt{d\epsilon}}+\frac d{\sqrt M}+\sqrt{\frac dR}\right).
\]
Together with section 2,
\[
\frac{\pi_2(T)}{K_2(T)}\ge\frac d{\sqrt{1+\sqrt{d\epsilon}}+d/\sqrt M+\sqrt{d/R}}.
\]
For arbitrary eta>0 choose epsilon small, M and R large, then integer A>M/epsilon. The denominator is at most 1+eta, so the ratio approaches d. The universal d upper bound is proved in section 2 of the main manuscript, and d=1 is immediate (the whole space is a diagonal). This proves sharpness.

For the literal infinite-FDD setting, append countably many d-dimensional zero-action blocks to the finite spaces using, for instance, Hilbert sums; the summing norms and supremum diagonal norms are unchanged by contractive projection onto the original part. This gives the same sharp lower examples in infinite spaces.

## 5. Scope

This is an analytic finite construction, not a random experiment: every tuple at each scale is included, and expectations are exact uniform averages. The target actually has a compatible 1-unconditional basis, while the domain is Hilbert. The only probabilistic inputs are the elementary variance bound for uniform subsets and Cauchy-Schwarz/Jensen. In the source dimension d=2 the best universal constant is exactly 2. The companion does not add a separate original-problem count. Independent review should check the multiscale supremum over all probability weights, not just uniform weights, and establish novelty of the optimal constant.
