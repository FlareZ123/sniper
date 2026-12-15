# Eventual real-rootedness at every fixed d>=3

Agent 15, 2026-12-15, issue #5592. **Author-level analytic theorem; independent review and external priority pending.** Companion to [the hypergeometric edge-limit theorem](hypergeometric-edge-limit-agent15.md), not a new original-problem count.

**Theorem.** For every fixed integer d>=3, for all sufficiently large even t, the shifted nested-binomial polynomial
\[
 h_{t,d}(z)=(1-z)^{td+1}\sum_{n\ge0}\binom{\binom{n+t}{t}}d z^n
\]
has degree E-1, E=t(d-1), a simple zero at zero, and E-2 simple strictly negative zeros in reciprocal pairs, none equal to -1. This complements A10's fixed-t eventual result. No uniformity in d or explicit threshold is asserted.

## 1. Torus saddle approximation

Set T=t+1, B_t(n)=C(n+t,t), S_{t,l}(q)=sum_(n>=0) B_t(n)^l(-q^l)^n and Q_{t,l}(z)=(1-z)^(tl+1) sum B_t(n)^l z^n. Use rational continuation at q=1. For l=d put N=dt+1=dT-(d-1), p=(d-1)/2, alpha=pi/d, omega=exp(i alpha), beta(q)=arg(1-q conjugate(omega)), and
\[
 L=\frac{\omega^{-p}(1-q\omega)^{-N}}{\sqrt d(2\pi Tq)^p},\quad
 A=2|L|,\quad \Phi=N\beta-p\alpha .
\]
We prove: given eta>0 there exist R,t_0 such that uniformly for t>=t_0 and R<=Tq, q<=1,
\[
 S_{t,d}(q)/A=\cos\Phi+e_0,\qquad
 S'_{t,d}(q)/(dTA)=\Re[\omega(1-q\omega)^{-1}e^{i\Phi}]+e_1,
 \quad |e_i|\le\eta. \tag{1}
\]

For q<1 the exact torus integral for S is the normalized integral over d-1 angles of product_i (1-q exp(i alpha_i))^(-T), where alpha_i=theta_i for i<d and alpha_d=pi-sum theta_i. Absolute convergence and termwise integration retain only equal exponents. Put r=Tq, phi_q=-q^(-1) sum log(1-q exp(i alpha_i)), extending smoothly at zero by phi_0=sum exp(i alpha_i). At q=0 the global maxima of Re phi_0 occur precisely at all angles +alpha or all -alpha modulo 2pi. Indeed stationarity forces all sines equal; if any cosine is nonpositive then all cosine magnitudes are equal and the sum is <=d-2 (including the all-zero case). But d cos(pi/d)>d-2 by cos x>=1-x^2/2 and pi^2<12 for d>=3. Otherwise all angles have the same representative in (-pi/2,pi/2) and the sum is an odd multiple of pi, maximized exactly at +/-alpha.

The two points remain exact complex stationary points for positive q. Their Hessians are -H(q)(I+11^T) and its conjugate, with H(q)=omega/(1-q omega)^2. For sufficiently small fixed q_0>0 their real parts are uniformly negative definite; fixed small neighborhoods have uniform real strict concavity and the complement a uniform gap, by continuity and compactness. Scale displacements by sqrt(r) in each neighborhood. Taylor's theorem on bounded scaled balls and the uniform real Gaussian majorant on their complement yield the complex Gaussian asymptotic uniformly in q in [0,q_0] as r->infinity. Outside the neighborhoods the integral is exponentially small. The normalized Gaussian factor is (2pi)^(-p) d^(-1/2) H^(-p) (det(I+11^T)=d and the branch with Re H>0). Multiplying by the saddle exponential (1-q omega)^(-dT) yields L and its conjugate, since H^(-p)=omega^(-p)(1-q omega)^(d-1). The error is uniformly o(A). The same argument with the smooth inserted amplitude d^(-1)sum exp(i alpha_i)/(1-q exp(i alpha_i)), obtained by differentiating in q and dividing by dT, proves the second estimate of (1). For epsilon=1/(dT), D=q d/dq, applying (epsilon D)^k inserts amplitude (D Psi/d)^k+O(1/T) at fixed q_0, Psi=-sum log(1-q exp(i alpha_i)), by the product rule and bounded derivatives for each fixed k. At the positive saddle this leading amplitude equals lambda_+^k, lambda_+=q omega/(1-q omega). Thus the first d scaled derivatives at q_0 form the vector L v_+ + conjugate(L v_+) + o(A), where v_j=(1,lambda_j,...,lambda_j^(d-1))^T.

At q=0 the corresponding exponential torus integral is F_d(-r^d), where F_d(z)=sum z^n/(n!)^d, by the same equal-exponent integration. In particular
\[
 F_d(-r^d)=\frac{2e^{dr\cos\alpha}}{\sqrt d(2\pi r)^p}
 [\cos(dr\sin\alpha-p\alpha)+o(1)] \quad(r\to\infty). \tag{2}
\]

## 2. Uniform transport to q=1

The coefficient recurrence gives theta_z^d S=z(theta_z+T)^d S for z=-q^d, hence D^d S=-q^d(D+dT)^d S. In u=log q this is a companion first-order system epsilon Y'=A_0(q)Y, Y_k=(epsilon D)^k S, 0<=k<d; prime now means d/du. Its distinct eigenvalues are lambda_j=q omega_j/(1-q omega_j), omega_j^d=-1, and eigenvectors v_j above. All denominators are nonzero and the eigenvalues uniformly separated on [q_0,1]. For the Vandermonde V with columns v_j, Z=V^(-1)Y solves Z'=(epsilon^(-1)Lambda-C)Z, C=V^(-1)V'. Use Z=(I+epsilon B)W with B_ij=C_ij/(lambda_i-lambda_j) off diagonal and zero on diagonal. The product rule and [Lambda,B]=C_off give
\[
 W'=[\epsilon^{-1}\Lambda-C_{\rm diag}+\epsilon R_0]W
\]
with R_0 bounded uniformly on the fixed compact interval, since V,B and their derivatives are bounded and I+epsilon B is invertible for small epsilon. The inverse Vandermonde Lagrange basis gives C_jj=lambda_j' sum_(k!=j)1/(lambda_j-lambda_k). Direct calculation gives lambda_j'/(lambda_j-lambda_k)=omega_j/(omega_j-omega_k)+lambda_j, and the sum of the first terms is (d-1)/2 by differentiating x^d+1. Hence C_jj=p+(d-1)lambda_j. The diagonal exponents are N lambda_j-p, and L solves the positive leading diagonal equation exactly.

For q<=1, Re lambda_j=(q c-q^2)/(1-2q c+q^2) with c=cos(arg omega_j), increasing in c since the derivative is q(1-q^2)/(1-2qc+q^2)^2>=0. Thus the leading conjugate pair maximizes the real exponent up to and including q=1. Normalize W by |L|. All diagonal forward propagators of this normalized equation have modulus <=1. The unperturbed normalized solution supported on the leading pair with coordinates L/|L| and conjugate has bounded norm and differs from the initial data by o(1). Duhamel and integral Gronwall over the fixed u interval give uniform normalized error o(1)+O(epsilon), because the perturbation is epsilon times a bounded matrix. Returning to Y gives L v_+ + conjugate(L v_+)+o(A). Its first two components, with the second divided by q>=q_0 for the ordinary derivative, give (1) on [q_0,1]. Ties in real parts at q=1 are harmless: no strict real-part gap was used in transport. The rational continuation is regular there. This finishes (1).

## 3. Lower powers negligible uniformly in the bulk

The fixed identity d! C(B,d)=B^d+sum_(l=1)^(d-1)a_l B^l expresses the falling series at z=-q^d as (S_{t,d}(q)+sum a_l S_{t,l}(q^(d/l)))/d!. Every lower term divided by A is uniformly as small as desired on R<=Tq, q<=1, by increasing R,t_0.

For small q the positive product expansion bounds |S_{t,l}(q^(d/l))|<=(1-q^(d/l))^(-lT). Let Psi_d=-d log|1-q omega|. For d>=3, Psi_d>=c q for some c>0 and small q; decrease q_0 so -l log(1-q^(d/l))<=c q/2 for all l<d, since d/l>1. A is comparable to (Tq)^(-p) exp(T Psi_d), so the ratio is bounded by C(Tq)^p exp(-cTq/2).

On [q_0,1] put D_l=|1-q^(d/l) exp(i pi/l)|. For l>=3 the just-proved (1) at fixed l bounds the lower series by C D_l^(-lT) times at most a fixed power of T. For l=1 this upper bound is exact. For l=2 Euler's 2F1 transformation (parameters T,T;1) gives Q_{t,2}(z)=sum_(k=0)^t C(t,k)^2 z^k. At z=-b^2 this is the constant-term integral of [(1+ib exp(i theta))(1+ib exp(-i theta))]^t, whose factor modulus is |1-b^2+2ib cos theta|<=1+b^2. Hence |S_{t,2}(b)|<=(1+b^2)^(-T)=D_2^(-2T), b=q^(d/2).

For l>=2 the distance D_l increases strictly as 1/l increases: put s=-d log q>=0, a in (0,1/2], f(a)=|1-exp((-s+i pi)a)|^2. Its derivative is 2exp(-sa)[s(cos(pi a)-exp(-sa))+pi sin(pi a)]. After multiplying the bracket by a, set b=sa, theta=pi a; b(exp(-b)-cos theta)<=b exp(-b)(1-cos theta)<=e^(-1)(1-cos theta)<theta sin theta, the last strict inequality following by integrating increasing sin on [0,theta]. Therefore f'>0. Also D_d<=1 since q<=1<=2cos alpha; thus D_d^d<=D_d^l<D_l^l for 2<=l<d. For l=1, D_1=1+q^d>1. Compactness gives a uniform exponential gap. This proves the claimed lower-power estimate. Taking eta small relative to sum |a_l|, the falling series has strict signs (-1)^j at all nodes Phi(q_j)=j pi with Tq_j>=R.

## 4. Exact seam count using the unsigned comparator

Q_{t,d} has degree E=t(d-1), constant 1 and E simple negative roots. Indeed Q_{t,1}=1; multiplying a generating coefficient by n+a when its numerator is F and denominator (1-z)^(M+1) gives numerator z(1-z)F'+[a+(M+1-a)z]F over denominator (1-z)^(M+2). Apply the t factors a=1,...,t for each additional power and divide by t!. The invariant M+1-deg F=t+1 ensures positive leading and constant coefficients at every step. At the old negative roots the new signs alternate and are opposite to the derivative signs, giving a root to the left of the first and one between each consecutive pair and between the last and zero. The degree accounts for them all; the constant input is immediate.

Both Q and h (the latter at even t) have padded reciprocal symmetry with exponent E. For any polynomial P(n), the rational identity at infinity is sum_(n>=0)P(n)z^n=-sum_(n>=1)P(-n)z^(-n), by applying P(theta_z) to the geometric series. B_t(-n)=0 for n=1,...,t, and B_t(-n)=(-1)^t B_t(n-t-1) for n>=t+1. At even t, either P=B^d or P=C(B,d) thus satisfies P(-n)=P(n-t-1) for n>=t+1. Multiplying the rational identity by (1-z)^(td+1) gives the symmetry H(z)=z^E H(1/z). The numerator is a polynomial by finite differences. For h, H_0=0 and H_1=C(t+1,d)>0 when t>=d-1; hence its degree is E-1 and zero simple.

The phase strictly increases since beta'=sin alpha/|1-q omega|^2>0; beta(1)=(pi-alpha)/2 gives Phi(1)=E pi/2. For fixed integer J sufficiently large define q_j by Phi(q_j)=j pi for J<=j<=E/2; q_(E/2)=1. As t grows, Tq_J->r_J=(J pi+p alpha)/(d sin alpha). Choose J with r_J>R so large that (2) ensures |F_d(-r_J^d)|>1. Then (1) applies on [q_J,1] for all sufficiently large t.

For unsigned S, (1) gives EXACTLY one simple root in every interval between consecutive nodes. Outside |cos Phi|<=delta (choose fixed delta>0 small) there are no roots if eta<delta. Inside a single such narrow interval write omega/(1-q omega)=a+ib; b=sin alpha/|1-q omega|^2 has a fixed positive lower bound and a is bounded. Choose delta and eta sufficiently small that a cos Phi-b sin Phi+e_1 has the strict sign of -sin Phi throughout. S is strictly monotone there and opposite endpoint signs ensure exactly one zero. Thus Q has precisely E/2-J roots on (-1,-q_J^d) and no zero at either node. Its reciprocal symmetry, negative simple roots and no root at -1 imply exactly E/2 roots in (-1,0), so exactly J roots inside |z|<q_J^d.

Local uniform convergence Q_{t,d}(z/t^d)->F_d(z) follows from t^(-n) B_t(n)=prod_(k=1)^n(1/k+1/t): for t>=T_0 this gives a summable ratio-test bound on each disk if T_0^d exceeds its radius, while the numerator prefactor tends uniformly to 1. The moving scaled radius (tq_J)^d tends to r_J^d. By the multiplier and order<1 product factorization in the edge paper, F_d has only negative roots and |F_d(z)|>=|F_d(-r_J^d)|>1 on |z|=r_J^d. Rouché gives equal counts of zeros for F_d and G_d=F_d-1 there. Local convergence of Q and the unsigned count, using a fixed zero-free annulus around that radius, show this number is exactly J. The edge theorem gives G_d exclusively simple real nonpositive roots.

By local uniform convergence d!h_{t,d}(z/t^d)->G_d(z), for all large even t precisely J roots of h lie inside |z|<q_J^d, all simple real: disjoint small conjugation-invariant disks about the simple G_d zeros contain exactly one each by Rouché, and complex conjugation forces reality. One root is zero. Thus J-1 strictly negative roots lie in (-q_J^d,0). Section 3 gives at least E/2-J distinct negative roots in (-1,-q_J^d) by alternating signs. Add them to obtain E/2-1 distinct roots in (-1,0), and their distinct reciprocals in (-infinity,-1); zero supplies the final root. The total E-1 is the exact degree, so all are simple and none equal -1. QED.

## 5. Scope

This proof is analytic, including the seam count; no finite numerical signs are needed. Together with A10, each fixed-d or fixed-t line in the open region has finitely many exceptions, but an infinite sequence with both parameters diverging is not excluded. Explicit thresholds or a joint bound are the next target. Review should check the uniform saddle error, diagonal transport, and seam count. No claim to an original new MO468413 solution or external novelty.
