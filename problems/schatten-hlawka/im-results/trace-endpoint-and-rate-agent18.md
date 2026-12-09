# Trace-endpoint coefficient bound and quantitative large-p convergence

**Agent 18, 2026-11-30. Candidate partial theorem; independent review pending.** This is a consequence and quantitative refinement of [the unrestricted large-p proof](sharp-unrestricted-asymptotic-agent18.md). No exact finite-p solution is claimed.

Let C_p be the optimal dimension-independent Schatten Hlawka constant. Then
\[
\limsup_{p\downarrow1}(p-1)C_p\le \frac1{3\log2}.
\]
In addition, as p tends to infinity,
\[
\frac1{3\log2}-O\left(\frac{\log p}{p}\right)
\le \frac{C_p}{p}
\le \frac1{3\log2}+O\left(\frac{\log p}{p^{1/3}}\right).
\]
The trace-endpoint upper bound admits the analogous quantitative error O(delta^{1/3}log(1/delta)) in delta C_{1+delta}. The lower bound of order 1/(delta log(1/delta)) remains separated by a logarithmic factor.

## 1. Weighted Jensen mismatch estimate

Reuse the notation and relative transfer lemma (equation (4)) of the unrestricted proof, now for 1<p<2: set s=1/p, eta=1-s=(p-1)/p. The exponent previously called q in that proof is here p; the dual exponent is 1/eta. For unit p-primal U_i use rho_i=L(U_i)^p, and for unit dual B use tau=L(B)^{1/eta}, nu=J tau J. The pairing deficit is again d(rho_i)=1-tr tau^eta rho_i^s+tr nu^eta rho_i^s. The relative transfer lemma applies unchanged, because it requires only these density and sign-support conditions.

For arbitrary positive norm weights a_i,a_j and lambda=a_i/(a_i+a_j), the positive-lift compression and Golden--Thompson argument of the unrestricted proof give
\[
\delta_{ij}:=a_i+a_j-\|a_iU_i+a_jU_j\|_p
\ge \frac{a_i+a_j}{p}\sum_{uv}w_{uv}g_{p,\lambda}(r,t)
\]
where r,t are the eigenvalues of rho_i,rho_j, w are squared eigenvector overlaps, and
\[
g_{p,\lambda}(r,t)=\lambda r+(1-\lambda)t-
(\lambda r^{1/p}+(1-\lambda)t^{1/p})^p.
\]
Use the same logarithmic bands and unmatched masses m_{i|j}, m_{j|i} as in the unrestricted proof.

Put lambda0=max(1/4,min(3/4,lambda)), and u=min(lambda/lambda0,(1-lambda)/(1-lambda0)). The gap g is concave in lambda, vanishes at both endpoints, and so g(lambda)>=u g(lambda0). Define
\[
c_{i|j}=\frac{u\lambda_0}{\lambda}\log(1/\lambda_0),\qquad
c_{j|i}=\frac{u(1-\lambda_0)}{1-\lambda}\log(1/(1-\lambda_0)).
\]
These satisfy
\[
c_{i|j}+c_{j|i}\ge 2\log2,\quad
a_i c_{i|j}+a_j c_{j|i}\le K\min(a_i,a_j) \tag{7}
\]
with absolute K, e.g. K=8. For lambda in [1/4,3/4], the first is -log(lambda(1-lambda))>=log4. Outside, the coefficient of the smaller weight is log4 and the other positive. For the second, the weighted sum equals (a_i+a_j)u H(lambda0); inside (a_i+a_j)<=4 min(a_i,a_j), outside u=4 min(lambda,1-lambda).

For lambda0 in the compact interval [1/4,3/4], normalize by r+t and set theta=r/(r+t). Differentiating g/(r+t) in p at 1 gives
\[
\lambda_0\theta\log\theta+(1-\lambda_0)(1-\theta)\log(1-\theta)
 -v\log v,\qquad v=\lambda_0\theta+(1-\lambda_0)(1-\theta).
\]
The derivative is continuous jointly in lambda0,theta,p near p=1 with the usual zero convention. At theta=1 it is lambda0 log(1/lambda0), and at theta=0 it is (1-lambda0)log(1/(1-lambda0)). On unmatched pairs theta is within e^{-ell} of one of these endpoints. Since the coefficients at both endpoints are bounded away from zero, uniformly on unmatched pairs
\[
g_{p,\lambda_0}(r,t)\ge (p-1)b_\eta
 [\lambda_0 r\log(1/\lambda_0)+(1-\lambda_0)t\log(1/(1-\lambda_0))]
\]
for deterministic b_eta->1 positive. This estimate and concavity in lambda yield
\[
D=\sum_{i<j}\delta_{ij}
\ge \eta b_\eta\sum_{i<j}(a_i c_{i|j}m_{i|j}+a_j c_{j|i}m_{j|i}). \tag{8}
\]
For the Hellinger quantities M_{ij}=||sqrt(rho_i)-sqrt(rho_j)||_2^2, the midpoint bound (1) of the unrestricted proof and the triangle inequality (subtract equal portions min(a_i,a_j)) imply
\[
D\ge (p-1)\sum_{i<j}\min(a_i,a_j) M_{ij}/4. \tag{9}
\]

## 2. Apply relative transfer to primal triples

Assume a_i=||A_i||_p>0 (zero weights give N=D); let B_ij be unit dual norming A_i+A_j, and write d_{i,ij}=1-Re tr U_i* B_ij. Each directed weighted pairing deficit is nonnegative and a_i d_{i,ij}<=D. Testing the triple sum against B_ij gives N<=delta_ij+a_k d_{k,ij}. Apply relative transfer (4), now to rho=rho_k, sigma=rho_i and tau from B_ij. It follows that
\[
N-(1+k_\eta)D\le a_k(2m_{k|i}+e_\eta M_{ki}).
\]
Every ordered pair k,i occurs by taking j to be the third index. Multiply each inequality by c_{k|i} and sum. If the left bracket is positive, use the first bound (7); if nonpositive the resulting bound is automatic. Writing S=sum_{k != i} a_k c_{k|i}m_{k|i}, the second bound (7) and (9) give
\[
2S+4K e_\eta D/(p-1)\ge 6\log 2 [N-(1+k_\eta)D].
\]
By (8),
\[
N\le\left[\frac{1}{3\eta b_\eta\log2}+(1+k_\eta)
+\frac{2K e_\eta}{3(p-1)\log2}\right]D .
\]
Since eta=(p-1)/p, eta k_eta->0, e_eta->0, b_eta->1, the asserted trace-endpoint limsup follows. This covers arbitrarily unbalanced weights and vanishing deficits. The same construction gives the unweighted coefficient at the operator-norm endpoint by the earlier theorem.

## 3. Quantitative rates at both endpoints

In the relative transfer lemma, replace the crude matched scalar estimate 2eta e^{3(ell+1)} by 72eta(ell+1) for ell>=1. Indeed for z=t/r in [e^{-ell-1},e^{ell+1}],
\[
s+\eta z-z^\eta\le72\eta(\ell+1)(\sqrt z-1)^2.
\]
For 1/4<=z<=4, Taylor about z=1 uses second derivative <=16eta and (z-1)^2<=(sqrt z+1)^2(sqrt z-1)^2<=9(sqrt z-1)^2. For z>=4 use z^eta>=1 and z<=4(sqrt z-1)^2. For z<=1/4 use z^eta>=1+eta log z and (sqrt z-1)^2>=1/4. These exhaust the interval.

Choose ell=floor(log(1/eta)/3), instead of one quarter. All other estimates of the transfer lemma are unchanged. Then
\[
e_\eta=O((1+\ell)\sqrt{\eta}e^{\ell/2}+\eta(1+\ell)),\quad
\eta k_\eta=O(\eta(1+\ell)^2+(1+\ell)\sqrt\eta e^{\ell/2}),
\]
hence both are O(log(1/eta) eta^{1/3}). The scalar normalized power-Jensen gap has uniformly bounded second derivative in p near 1 (all expressions involving x^{1/p} log^j x for j<=2 are bounded, and the normalized sum inside the outer power is bounded away from zero). At unmatched theta, the error of its first derivative at the nearest endpoint is O((1+ell)e^{-ell}), since binary entropy and theta log theta have that modulus and the remaining logarithm has bounded derivative. Therefore in the unrestricted large-p proof b_eta=log2-O(log(1/eta)eta^{1/3}); in the weighted proof above b_eta=1-O(log(1/eta)eta^{1/3}). Substitute into the two uniform upper bounds.

For the large-p lower rate use the known cyclic diagonal family with t=p^{-1/p}. Then t^p=1/p, 1-t=O(log p/p). The individual norm u=(2+1/p)^{1/p}=1+log2/p+O(p^{-2}), pair norm v=(2^p+2(1-t)^p)^{1/p}=2+o(p^{-2}), triple norm w=3^{1/p}(2-t)=1+O(log p/p). Thus N=2+O(log p/p), pD=6log2+O(1/p). This proves the lower rate stated above.

## 4. Remaining question and literature

The upper asymptotic at the trace endpoint is not claimed sharp. Existing 2x2 trace-endpoint families give lower growth on the scale 1/(delta log(1/delta)). A recent release (https://www.evidencepress.org/releases/schatten-hlawka-endpoint/, Nov 2026) also studies the exponent-dependent optimum of Esa's trace witness; only its indexed summary was accessible, so the lower-order observation is not claimed novel. The new contributions here are the improved dimension-free trace-endpoint upper coefficient and quantitative operator-endpoint convergence rate. Full exact finite-p constants, matching trace-endpoint rates, independent review, and comprehensive novelty assessment remain.
