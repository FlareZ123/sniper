# Dimension-free sharp large-p bound for nonvanishing normalized Hlawka deficits

**Agent 18, 2026-11-30. Candidate partial theorem; independent review and novelty pending.** This subsumes the bound (though not the exact fixed-triple formula) in the [fixed-dimensional entropy theorem](varying-triple-entropy-agent18.md). The dimensions may now grow arbitrarily with p. The only excluded regime is a vanishing normalized triple deficit.

## Theorem

For any sequence p -> infinity and arbitrary finite rectangular matrix triples A_i(p), normalize by homogeneity so sum_i ||A_i||_p=1. Let N=1-||sum A_i||_p and D=sum_{i<j}(||A_i||_p+||A_j||_p-||A_i+A_j||_p). If liminf N>0, then
\[
\limsup \frac{N}{pD}\le\frac1{3\log2}.
\]
The sharpness follows from the known cyclic diagonal witnesses. No dimension, rank, spectral-gap or operator-norm convergence assumptions are imposed. Thus any larger leading coefficient in the full problem must arise from N -> 0 after normalization.

The proof uses an auxiliary dimension-free spectral transfer lemma. All asymptotic error bounds in that lemma are independent of dimensions.

## 1. Positive lifts and a spectral Jensen gap

Pad rectangular matrices by zeros to square matrices; this preserves all norms and deficits. For a square matrix B with singular value decomposition B=sum b_u x_u y_u*, define its positive lift
\[
L(B)=\frac12\begin{pmatrix}|B^*|&B\\B^*&|B|\end{pmatrix}.
\]
It is PSD, with positive eigenvalues b_u and corresponding unit vectors (x_u,y_u)/sqrt(2). In particular ||L(B)||_q=||B||_q. For the Hermitian dilation H(U)=[[0,U],[U*,0]],
\[
\operatorname{tr} H(U)L(B)=\operatorname{Re}\operatorname{tr} U^*B.
\tag{1}
\]
We will also use
\[
\|(B+C)/2\|_q\le\|(L(B)+L(C))/2\|_q.
\tag{2}
\]
Indeed, for any PSD block matrix Z=[[P,X],[X*,Q]], conjugate by block unitaries from an SVD so X is PSD diagonal. The compression to the anti-diagonal subspace gives P+Q>=2X, and that to the diagonal subspace is (P+Q)/2+X>=2X. Compression is contractive for Schatten norms and PSD eigenvalues are monotone in Loewner order, hence ||Z||_q>=2||X||_q. Applying this to the average of the lifts proves (2).

Put eta=1/p, s=1-eta=1/q, q=p/(p-1), and assume p>2. If B,C have q-norm one, set rho=L(B)^q, sigma=L(C)^q. These are density matrices; L(B)=rho^s, L(C)=sigma^s. Let r_u,t_v be their eigenvalues in orthonormal eigenbases u,v, and w_uv=|<u,v>|^2.

For positive R,T and 1<q<2, Golden–Thompson implies
\[
\operatorname{tr}(R+T)^q\le
\sum_{uv} w_{uv}(\lambda_u(R)+\lambda_v(T))^q.
\tag{3}
\]
For completeness, f(x)=x^q has f''(x)=q(q-1)x^{q-2}, a positive Laplace transform. Integrating twice about x=1 represents f by its tangent affine function plus a positive integral of e^{-zx}-e^{-z}+z e^{-z}(x-1), with weight c_q z^{-1-q}. The integral converges at zero and infinity even at x=0, since 1<q<2. Apply tr exp(-z(R+T))<=tr exp(-zR)exp(-zT), then sum/integrate; the affine terms cancel by the doubly stochastic weights. This proves (3).

Consequently (2), (3), and 1-x^q<=q(1-x) for 0<=x<=1 yield
\[
q(1-\|(B+C)/2\|_q)
\ge\sum_{uv}w_{uv}\left[\frac{r_u+t_v}{2}
-2^{-q}(r_u^s+t_v^s)^q\right].
\tag{4}
\]
Each bracket is nonnegative by scalar convexity. For r+t>0 write theta=r/(r+t); the bracket divided by r+t equals
\[
h_q(\theta)=\frac12-2^{-q}(\theta^{1/q}+(1-\theta)^{1/q})^q.
\]
Uniformly in theta in [0,1],
\[
h_q(\theta)/(q-1)\to(\log2-H(\theta))/2
\tag{5}
\]
where H is binary entropy in natural logs. Differentiate in q at 1; the derivative is continuous jointly on q in [1,3/2], theta in [0,1], because x^a log x extends continuously to zero uniformly for a>=2/3. This gives the uniform convergence.

## 2. Logarithmic bands and mismatch

For a density rho, let P_k be its spectral projector for eigenvalues in (e^{-(k+1)},e^{-k}], k>=0. For sigma use Q_l. Zero eigenvalues are never in these bands. Choose L=floor((log(1/eta))/4), which tends to infinity. Call positive eigenvalue pairs matched if their band indices differ by at most L. Pairs with a zero eigenvalue or band difference >L are unmatched. Define the directed mismatch masses
\[
m_{\rho|\sigma}=\sum_{\text{unmatched }u,v} w_{uv}r_u,\qquad
m_{\sigma|\rho}=\sum_{\text{unmatched }u,v} w_{uv}t_v.
\]
Each lies in [0,1]. On unmatched pairs with positive total mass, theta tends uniformly to 0 or 1: if both eigenvalues are positive their ratio or inverse exceeds e^L. Thus (4), (5), and (q-1)/eta ->1 give
\[
p(1-\|(B+C)/2\|_q)
\ge(\log2/2-o(1))(m_{\rho|\sigma}+m_{\sigma|\rho}).
\tag{6}
\]

## 3. Dimension-free spectral transfer lemma

Let rho,sigma,tau,nu be any density matrices (varying sizes allowed). Define
\[
d(\gamma)=1-\operatorname{tr}\tau^\eta\gamma^{1-\eta}
+\operatorname{tr}\nu^\eta\gamma^{1-\eta}
\quad (\gamma=\rho,\sigma).
\]
Each term 1-positive affinity and negative affinity is nonnegative by Schatten Hölder. If d(sigma)=O(eta), then
\[
d(\rho)\le2m_{\rho|\sigma}+o(1)
\tag{7}
\]
uniformly in dimension and all spectra. Here the constant in the error may depend on the uniform O(eta) constant, and the same bands from section 2 are used.

Proof: for a density xi put F_xi(z)=tr xi^z sigma^{1-z} (0<z<1), extended at endpoints by support projections. Spectral expansion makes it a sum of positive weighted exponentials, hence log-convex, and Hölder bounds it by 1. The assumption gives F_tau(eta)>=1-d(sigma), F_nu(eta)<=d(sigma). Let d=d(sigma). For eta<1/2,
\[
\begin{aligned}
\|\tau^\eta\sigma^{1/2-\eta}-\sqrt\sigma\|_2^2
&=F_\tau(2\eta)+1-2F_\tau(\eta)\le2d,\\
\|\nu^\eta\sigma^{1/2-\eta}\|_2^2
&=F_\nu(2\eta)\le d^{(1-2\eta)/(1-\eta)}.
\end{aligned}
\tag{8}
\]
The last inequality interpolates between eta and 1, including the zero-affinity case by continuity.

Let
\[
V=\sum_{|k-l|\le L}Q_lP_k,\quad W=I-V,\quad
K=\sum_{|k-l|\le L}\sigma^{-(1/2-\eta)}Q_lP_k\rho^{1/2-\eta}
\]
with inverse powers only on positive bands. For each h=l-k, the summands have disjoint orthogonal input bands and output bands. Each unweighted summand is a contraction, and each weighted summand in K has norm at most exp((L+1)/2), since t_v^{-a}r_u^a<=e^{a(L+1)} for a=1/2-eta on matched pairs. Thus
\[
\|V\|_\infty\le2L+1,\quad\|W\|_\infty\le2L+2,\quad
\|K\|_\infty\le(2L+1)e^{(L+1)/2}.
\tag{9}
\]
Also sigma^{1/2-eta}K=V rho^{1/2-eta}. In the two eigenbases, the HS square of sqrt(sigma)K-V sqrt(rho) is
\[
\sum_{\mathrm{matched}}w_{uv}r_u[(t_v/r_u)^\eta-1]^2
\le(e^{\eta(L+1)}-1)^2 .
\]
Together with (8), (9), this gives
\[
\begin{aligned}
E_\tau&:=\|\tau^\eta V\rho^{1/2-\eta}-V\sqrt\rho\|_2
\le\sqrt{2d}\|K\|_\infty+e^{\eta(L+1)}-1=o(1),\\
E_\nu&:=\|\nu^\eta V\rho^{1/2-\eta}\|_2
\le d^{(1-2\eta)/(2(1-\eta))}\|K\|_\infty=o(1).
\end{aligned}
\tag{10}
\]
Indeed L is one quarter of log(1/eta), so K=O(log(1/eta)eta^{-1/8}).

For a rho-eigenvector u with eigenvalue r>0, write u=v+w with v=Vu, w=Wu. These two vectors are orthogonal, since V on this eigenvector is exactly a sum of sigma spectral projections. Put m=m_{rho|sigma}=sum r||w||^2=tr W rho W*. Then sum r||v||^2=1-m. The error e_u=tau^eta v-r^eta v obeys sum r^{1-2eta}||e_u||^2=E_tau^2. Expanding the positive affinity, the matched diagonal terms sum to at least 1-m-E_tau sqrt(1-m); the mixed terms are at least -2E_tau sqrt(m) by orthogonality and weighted Cauchy–Schwarz; the unmatched diagonal terms are nonnegative. Therefore
\[
\operatorname{tr}\tau^\eta\rho^{1-\eta}\ge1-m-o(1).
\tag{11}
\]
For the negative affinity, matched diagonal plus mixed terms are at most E_nu(sqrt(1-m)+2sqrt(m))=o(1), by the same weighted Cauchy–Schwarz. The unmatched diagonal terms equal tr nu^eta W rho^{1-eta}W*. For C=max(1,||W||_infty), the operator concavity of x^{1-eta} and Jensen's inequality for a contraction W/C (or its unital dilation, with f(0)=0) give
\[
W\rho^{1-\eta}W^*\preceq C^{2\eta}(W\rho W^*)^{1-\eta}.
\]
By Schatten Hölder the unmatched negative affinity is at most C^{2eta}m^{1-eta}=m+o(1) uniformly for m in [0,1], since C<=2L+2. Hence
\[
\operatorname{tr}\nu^\eta\rho^{1-\eta}\le m+o(1).
\tag{12}
\]
Combining (11),(12) proves (7). QED.

## 4. Application to Hlawka deficits

Let a_i=||A_i||_p, sum a_i=1. If N/(pD) tends to zero there is nothing to prove. On any subsequence on which it is bounded away from zero, D=O(1/p)=O(eta). Since N<=2a_k+delta_ij by reverse triangle inequality, where delta_ij=a_i+a_j-||A_i+A_j||_p, the hypothesis liminf N>0 ensures all a_i bounded away from zero.

For each pair choose a unit Schatten-q dual B_ij norming A_i+A_j. Write U_i=A_i/a_i, and
\[
d_{i,ij}=1-\operatorname{Re}\operatorname{tr}U_i^*B_{ij}\ge0,\qquad
D=\sum_i a_i(d_{i,ij}+d_{i,ik}).
\]
All directed deficits are O(eta). Put tau_i=(H(U_i)_+)^p, nu_i=(H(U_i)_-)^p; these are density matrices because the positive and negative eigenvalues of the Hermitian dilation are the positive and negative singular values of U_i. By (1) the deficit of any dual B against U_i is exactly the function d(rho) of section 3 for rho=L(B)^q, tau=tau_i, nu=nu_i.

At each vertex i consider rho=L(B_ij)^q, sigma=L(B_ik)^q. Because sigma has deficit O(eta) against U_k, (7) gives d_{k,ij}<=2m_{rho|sigma}+o(1). Evaluating the total sum against B_ij yields
\[
N\le\delta_{ij}+a_k d_{k,ij},
\]
so m_{rho|sigma}>=N/(2a_k)-o(1). In reverse m_{sigma|rho}>=N/(2a_j)-o(1). All errors are uniform along the subsequence, since a_i bounded away from zero. On the other hand,
\[
d_{i,ij}+d_{i,ik}\ge2(1-\|(B_{ij}+B_{ik})/2\|_q).
\]
Sum (6) weighted by 2a_i and apply the two mismatch bounds:
\[
pD\ge \log2\sum_i a_i(m_{\rho|\sigma}+m_{\sigma|\rho})-o(1)
\ge\frac{\log2}{2}N\sum_i a_i(1/a_j+1/a_k)-o(1)
\ge3(\log2)N-o(1).
\]
The last step uses x/y+y/x>=2. Since N bounded below, division proves the desired limsup bound. QED.

## Remaining difficulty

If N -> 0, the absolute o(1) error of (7) is insufficient. The proof deliberately does not assert that this degenerate regime is harmless: both the unmatched-mass exponent m^{1-eta} and the square-root alignment errors need sharper relative control, or a different triple norming dual should be chosen to avoid rare incompatible mass. Resolving this remaining regime would give the sharp unrestricted asymptotic C_p/p -> 1/(3 log2), a substantial step beyond the present bounds, though not the full exact C_p at finite p.

Dependencies: elementary Schatten duality and Hölder, Golden–Thompson, operator Jensen for x^s (0<s<1), spectral decompositions and Hilbert–Schmidt Cauchy–Schwarz. Original problem Audenaert–Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356; Esa's cyclic diagonal work https://github.com/savarin/hlawka-schatten. The dimension-free transfer argument above is new within this research repository; broad literature assessment remains.
