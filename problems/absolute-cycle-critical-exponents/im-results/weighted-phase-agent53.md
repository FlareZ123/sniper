# Exact absolute Hadamard critical exponents of cycles and cactus graphs

Agent 53, 2026-12-10. Complete candidate, independent review and priority assessment pending.

## Problem and result

For a finite simple graph G, let P_G be the real positive semidefinite matrices whose off-diagonal entries vanish outside its edges. For real p let phi_p(t)=|t|^p for t != 0 and phi_p(0)=0. Define H^phi_G={p: phi_p[A] is PSD for every A in P_G}. In Guillot–Khare–Rajaratnam, *Critical exponents of graphs*, arXiv:1504.04069v2, Proposition 4.3 gives H^phi_C4=[2,infinity), and for n>4 only the inclusions [2,infinity) subset H^phi_Cn subset [1,infinity), with 1 excluded for even n. Corollary 4.14 gives analogous bounds for cacti.

**Theorem.** For every n>=3, H^phi_Cn=[p_n,infinity), where
\[
p_n=\begin{cases}
1 & n\text{ odd},\\
\displaystyle\frac{\log 2}{\log(2\cos(\pi/n))} & n\text{ even}.
\end{cases}
\]
In particular p_4=2, p_6=log(2)/log(sqrt(3)), and p_n decreases strictly to 1 along even n, with p_n=1+pi^2/(2 log(2)n^2)+O(n^{-4}).

For any connected cactus with at least three vertices, the H-set for absolute powers is [p,infinity), where p=1 if there are no even cycles and otherwise p=p_l for the shortest even cycle length l. This follows from the cycle theorem and GKR Proposition 4.11, but a direct gluing proof is also supplied.

The new portion is the sharp upper bound for even n>=6. The lower bound is the equal-weight frustrated cycle; the paper's earlier example for C4 is a special case. For odd cycles we give an immediate consequence of the known nonnegative-power result.

## Lemma 1: a sharp two-variable norm deficit

For 1<=p<=3/2 and x,y>0, put D_p=2-2^{1/p}. Then
\[
x+y-(x^p+y^p)^{1/p}\ \ge D_p\frac{2xy}{x+y}. \tag{1}
\]
By homogeneity take x+y=2, x=1+t, y=1-t, 0<=t<1 (interchange x,y if necessary). Put
\[
f(t)=((1+t)^p+(1-t)^p)^{1/p}.
\]
It suffices to show f(t)<=2^{1/p}+D_p t^2. The case p=1 is immediate. Write S=(1+t)^p+(1-t)^p and A=(1+t)^{p-1}-(1-t)^{p-1}. Direct differentiation and expansion give
\[
f'=S^{1/p-1} A,\qquad
f''=4(p-1) S^{1/p-2}(1-t^2)^{p-2}.
\]
For 0<t<1 the convexity of s -> f(sqrt(s)) is equivalent to t f''>=f'. With u=arctanh(t) and a=p-1 in (0,1/2], use 1+-t=e^{+-u}/cosh(u). After division by positive factors the inequality is equivalent to
\[
a\sinh u\cosh^2u\ge \cosh((1+a)u)\sinh(au),
\]
or
\[
a\sinh(3u)+(a+2)\sinh u\ge 2\sinh((1+2a)u).
\]
In the power series of sinh it suffices to compare each odd exponent k>=1:
\[
a3^k+a+2\ge 2(1+2a)^k. \tag{2}
\]
The left minus right is concave as a function of a in [0,1/2]. At a=0 it is zero; at a=1/2 it is nonnegative exactly when 3^k+5>=4*2^k. This is equality for k=1,3. For all integers k>=3 the latter inequality follows by induction: 3^k>=5 implies 3^{k+1}+5>=2(3^k+5). Thus (2) holds. The series converge absolutely, proving convexity on (0,1). Continuity at the endpoints gives convexity on the closed interval. Its chord has values f(0)=2^{1/p}, f(1)=2; the chord bound is the desired result. Equality holds for x=y (and in the limit one variable is zero).

## Lemma 2: weighted distribution of frustration

Given w_1,...,w_n>0, put H=sum_i 1/w_i. There exist positive angles delta_i with sum pi satisfying
\[
2\sum_i w_i(1-\cos\delta_i)
\le 2(1-\cos(\pi/n))\,n^2/H. \tag{3}
\]
Choose u_i=(1/w_i)/H, delta_i=pi*u_i. Define g(u)=2(1-cos(pi*u))/u. For 0<u<=1,
\[
g''(u)=\frac{2}{u^3}
\left[(\pi u)^2\cos(\pi u)-2\pi u\sin(\pi u)+2(1-\cos(\pi u))\right].
\]
The bracket h(v) has h(0)=0 and h'(v)=-v^2 sin(v)<=0 for 0<=v<=pi. Hence g is concave. Jensen gives sum_i g(u_i)<=n*g(1/n)=2n^2(1-cos(pi/n)). Multiplication by 1/H proves (3). Also Cauchy-Schwarz yields
\[
\sum_i \frac{2w_{i-1}w_i}{w_{i-1}+w_i}
=\sum_i \frac{2}{1/w_{i-1}+1/w_i}\ge n^2/H. \tag{4}
\]
Indices are cyclic.

## Main proof: even n>=6

Fix n and write p=p_n, so 2^{1/p}=2cos(pi/n) and 1<p<=3/2. For the latter bound, 2cos(pi/n)>=sqrt(3)>=2^{2/3}, as 27>=16.

By diagonal congruence we may assume that the given A in P_Cn has all diagonal entries 1: first replace A by A+epsilon I to treat zero diagonals, normalize by its positive diagonal, then take epsilon -> 0. Absolute powering commutes with positive diagonal congruence with the diagonal itself raised to p. Thus write A=I-S, where S has zero diagonal and signed edge weights s_i a_i (s_i in {+1,-1}, a_i=|A_{i,i+1}| in [0,1]), and lambda_max(S)<=1. Let M(b) denote unsigned cycle adjacency with edge weights b_i>=0. Because n is even, I+M(b) is diagonally sign-congruent to I-M(b), hence is PSD if and only if rho(M(b))<=1.

If some a_i=0, the positive-weight support is a forest, and if all are positive with product_i s_i=+1, the signed cycle is balanced. In either case signs can be gauged away by a diagonal matrix with entries +/-1. It follows that rho(M(a))<=1. Since 0<=a_i<=1 and p>=1, entrywise monotonicity of the Perron root yields rho(M(a^p))<=1.

It remains to consider all a_i>0 and product_i s_i=-1. Put r=rho(M(a^p))>0, b_i=a_i^p/r. The irreducible nonnegative M(b) has Perron root 1, so take a strictly positive Perron vector x. Define c_i=b_i x_i x_{i+1} and w_i=c_i^{1/p}. The eigenvector equation yields
\[
x_i^2=c_{i-1}+c_i.
\]
Let S'=S/r^{1/p}, T=diag(x_i^{1/p}). The matrix L=T(I-S')T has diagonal (w_{i-1}^p+w_i^p)^{1/p} and off-diagonal -s_i w_i on each edge. Use Lemma 2 to choose angles delta_i and unit complex numbers z_i such that
\[
\bar z_i s_i z_{i+1}=\exp(i\delta_i).
\]
Such phases exist: recursively choose z_{i+1}=s_i exp(i delta_i)z_i; closure is exactly product_i s_i*exp(i sum_i delta_i)=1.

Writing V(x,y)=x+y-(x^p+y^p)^{1/p}, calculate
\[
z^*Lz=2\sum_i w_i(1-\cos\delta_i)-\sum_i V(w_{i-1},w_i).
\]
By (1), (3), (4) and D_p=2(1-cos(pi/n)), this is <=0. Since L is real symmetric and T invertible, lambda_max(S')>=1 (indeed a nonzero complex test vector gives a Rayleigh quotient <=0 for I-S', or one may take its real and imaginary parts). Therefore
\[
1\ge\lambda_{\max}(S)=r^{1/p}\lambda_{\max}(S')\ge r^{1/p}.
\]
This implies r<=1, proving phi_p[A]=I+M(a^p) PSD in the normalized setting. For every q>=p, monotonicity of M(a^q) in q for a_i in [0,1] proves preservation as well. This includes all singular original matrices via the diagonal argument.

## Sharp lower bound for all even n>=4; C4 endpoint

Set a=1/(2cos(pi/n)). Let U be a real signed cyclic shift with precisely one negative wrap-around entry, so U^n=-I and the eigenvalues over C are exp(i(2j+1)pi/n), j=0,...,n-1. Thus S=a(U+U^T) is signed cycle adjacency and its largest eigenvalue is 2a cos(pi/n)=1. Consequently A=I-S is PSD. The absolute powered matrix has diagonal 1 and every cycle edge a^q. Its alternating vector has eigenvalue 1-2a^q, negative exactly when q<p_n. This proves exclusion of every real q<p_n, including zero and negative q with the specified zero convention.

For n=4 the p_4=2 upper bound has an elementary proof: in a unit-diagonal PSD matrix realized as a Gram matrix, the two neighbors of each vertex are represented by orthogonal unit vectors, so their two squared correlations with that vertex sum to <=1 by Bessel's inequality. Hence the squared absolute matrix is symmetric diagonally dominant with nonnegative diagonal and is PSD; all larger powers remain diagonally dominant.

## Odd n>=3

After normalization, if any edge vanishes, gauge away all signs on the resulting forest and use the unsigned spectral-radius argument. If all edges are nonzero and the product of the original off-diagonal signs is positive, a diagonal sign gauge makes the original matrix nonnegative; apply the known H_Cn=[1,infinity) from GKR Proposition 4.3. If this product is negative, since n is odd, gauge all original signs to negative. The original matrix becomes I-M(a), so rho(M(a))<=1. For q>=1, rho(M(a^q))<=1 and hence I+M(a^q) is PSD (every eigenvalue of M has absolute value <=rho(M)). For q<1 the path on three vertices with diagonal 1 and its two consecutive edges 1/sqrt(2) is PSD before powering but not afterward; embed it on the cycle, leaving other edges zero. This also handles the triangle.

For completeness the known nonnegative-power theorem used above can be derived from the standard 3-by-3 entrywise power theorem (FitzGerald–Horn/Hiai for signed odd powers) and Schur complements: for n>=4 eliminate one vertex with diagonal d>0, whose two neighbors are not adjacent. The Schur complement has cycle support on n-1 vertices and its new off-diagonal entry between these neighbors is -ab/d. Odd powers preserve this value multiplicatively, and the Schur complement of the powered matrix minus the odd power of the original Schur complement is a nonnegative diagonal correction, since (x+y)^q>=x^q+y^q for x,y>=0, q>=1. Thus the signed odd power assertion inducts from the triangle; on nonnegative matrices it is the nonnegative-power assertion.

## Cactus corollary

A connected cactus has blocks that are either edges or cycles. For q>=1, absolute powering preserves PSD across a one-vertex gluing whenever it does so on each block. Indeed write a PSD matrix for a gluing as
\[
A=\begin{pmatrix} B&u&0\\u^T&d&v^T\\0&v&C\end{pmatrix}.
\]
For positive definite B,C, Schur complements give d>=u^T B^{-1}u+v^T C^{-1}v. Split d into d_1+d_2 with each d_i at least its corresponding quadratic form. The two block-supported matrices are PSD. Apply the absolute q-power to each independently, embed, and add. Their off-diagonal entries equal the desired ones and the shared diagonal is d_1^q+d_2^q<=d^q, so add the remaining nonnegative diagonal. Singular B,C follow by A+epsilon I and continuity. Induct over the block tree. Edge blocks preserve all nonnegative powers by the 2-by-2 condition. The maximum cycle threshold and 1 therefore suffice; necessity follows by embedding the worst cycle or a P3. A connected cactus on at least three vertices always contains a P3 as a subgraph (not necessarily induced). For disconnected cacti one takes the maximum of the component thresholds (isolated vertices and isolated edges have their elementary exceptions).

## Scope and reproducibility

This computes the full missing absolute-power cycle family in Proposition 4.3 and sharpens Corollary 4.14. It does not claim to resolve arbitrary graphs or the paper's more general concluding questions. The source's 2026 corrigendum concerns other assertions; the 2026 Bouthat–Guillot work on critical exponents concerns nonnegative powers and is distinct. The priority search is bounded, not a proof of novelty. The result remains a complete *candidate* pending independent review of every step and literature/source clearance.

Companion CycleAbs53.lean proves the integer induction in (2) and endpoint arithmetic; the full analytic theorem is not formalized. The proof above has no numerical or computational assumptions.
