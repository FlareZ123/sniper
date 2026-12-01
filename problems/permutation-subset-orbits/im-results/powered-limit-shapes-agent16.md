# Limit shapes of powered random Young diagrams

**Agent 16, 2026-12-01. Candidate answer to Bouthat–Tripathi Problem 6 at the natural macroscopic limit-shape scale.** We prove an explicit joint limit for every fixed power of a Plancherel partition, and separately for uniformly random partitions. The crucial new ingredient for Plancherel measure is equidistribution of row lengths modulo each fixed integer, which does not follow from the ordinary limit shape alone. No fluctuation-scale joint law or growing-power uniformity is claimed.

For a partition lambda of n, define lambda^m by replacing each part l with gcd(l,m) copies of l/gcd(l,m), followed by sorting. This is the cycle-type power operation of the source. Define the scaled height function
\[
 Y_{\lambda,n}(x)=n^{-1/2}\#\{i:\lambda_i>0,\ \lambda_i\ge x\sqrt n\},\quad x\ge0.
\]
It describes the ordinary English-coordinate diagram (changing finitely many endpoints of steps does not matter). The transformed diagrams have area 1, since splitting preserves the sum of parts.

## 1. Main theorems

Let
\[
 \Omega(u)=\frac2\pi\left(u\arcsin(u/2)+\sqrt{4-u^2}\right)
 \quad(-2\le u\le2),
\]
and parameterize the classical Plancherel limit curve by x=(Omega(u)+u)/2, y=(Omega(u)-u)/2. The first coordinate is strictly increasing from 0 to 2, so this defines a continuous decreasing height function Y_P on [0,2]. Extend it by zero for x>=2; Y_P(0)=2.

**Theorem A (Plancherel).** If lambda is Plancherel-distributed on partitions of n, then for every fixed m>=1,
\[
 \sup_{x\ge0}|Y_{\lambda^m,n}(x)-Y_{P,m}(x)|
 \longrightarrow0 \quad\text{in probability},
 \qquad
 Y_{P,m}(x)=\sum_{d\mid m}\frac{d\varphi(m/d)}m Y_P(dx).
\]
Here phi is Euler's totient, including phi(1)=1. More strongly, for every residue a mod m,
\[
 \sup_{x\ge0}\left|
 \frac{\#\{i:\lambda_i>0,\lambda_i\ge x\sqrt n,\lambda_i\equiv a\pmod m\}}
 {\sqrt n}-\frac{Y_P(x)}m\right|\to0
 \quad\text{in probability}. \tag{R}
\]

**Theorem B (uniform partitions).** If lambda is uniform on the partitions of n, put c=pi/sqrt(6) and
\[
 Y_U(x)=-c^{-1}\log(1-e^{-cx})\quad(x>0).
\]
For every fixed m>=1,
\[
 Y_{U,m}(x)=\sum_{d\mid m}\frac{d\varphi(m/d)}m Y_U(dx)
\]
is the limit height function of lambda^m: convergence in probability is uniform for x>=delta for each delta>0, and also in L^1([0,infinity)) (equivalently symmetric-difference area of the scaled diagrams). The uniform-partition analogue of (R) holds away from x=0. The restriction away from zero in sup norm is necessary because Y_U diverges there.

In both theorems convergence holds jointly for every finite list of fixed powers, and hence for the full countable sequence in the product topology (use the weighted metric sum_m 2^-m min(1,d_m), with d_m the indicated diagram distance). Thus the scaled joint limit law is a point mass at the explicit sequence of curves. This statement concerns fixed powers or the product topology, not a simultaneous supremum over all growing m.

## 2. Plancherel: residue cancellation from local sine-kernel limits

We use two established Plancherel theorems. First, the Logan–Shepp–Vershik–Kerov Russian profile converges uniformly in probability to Omega, extended by |u| outside [-2,2]; the extreme row and column lengths divided by sqrt(n) tend to 2 (also implied by the Airy edge result). Second, Borodin–Okounkov–Olshanski, *Asymptotics of Plancherel measures for symmetric groups*, JAMS 13 (2000), 481–515, Theorem 3, gives the following local limit for fixed n, not only poissonized measure: for the occupied integer positions
\[
 D(\lambda)=\{\lambda_i-i:i\ge1\}
\]
(zero rows included in the tail), a fixed finite window centered at b_n with b_n/sqrt(n)->u in (-2,2) converges in law to the stationary discrete sine determinantal process with kernel
\[
 K_\theta(s,t)=
 \begin{cases}\sin(\theta(s-t))/(\pi(s-t))&s\ne t,\\
 \theta/\pi&s=t,\end{cases}
 \quad \theta=\arccos(u/2).
\]
Theorem 3 states the convergence of inclusion correlations; inclusion-exclusion gives convergence of every finite 0/1 pattern. The cited Theorem 4 gives edge convergence and hence the extreme-length bound. These classical external results are not reproved here.

### Lemma: local cancellation in the sine process

Let omega be a nontrivial mth root of unity. For occupation indicators eta_s of the stationary sine process, define
\[
 Z_B=\sum_{s=1}^B\eta_s\omega^{s-\sum_{t=1}^s\eta_t}.
\]
For every compact interval of theta in (0,pi),
\[
 \sup_\theta \frac{\mathbb E_\theta|Z_B|}{B}\longrightarrow0. \tag{1}
\]
Indeed, we prove the stronger bound O(B^(-gamma/2)), gamma=(1-Re omega)/pi^2>0.

Here are the needed determinantal facts with proofs of their application. K_theta is the orthogonal projection onto Fourier frequencies in [-theta,theta], since its entries are the Fourier coefficients of that interval indicator. Thus any finite restriction K_I is a positive contraction. If N_I=sum_(s in I)eta_s, expansion of the determinant by principal minors gives
\[
 \mathbb E z^{N_I}=\det(I+(z-1)K_I).
\]
Hence N_I has the law of a sum of independent Bernoulli variables with probabilities the eigenvalues of K_I; its variance is V_I=tr(K_I)-tr(K_I^2). From |1-p+p omega|^2=1-2(1-Re omega)p(1-p) we have
\[
 |\mathbb E\omega^{N_I}|\le\exp(-(1-\operatorname{Re}\omega)V_I).
\]
For an interval I of length h, projection implies V_I=sum_(s in I,t notin I)|K_theta(s,t)|^2. Counting crossing pairs at separations 1 through h gives
\[
 V_I\ge \frac2{\pi^2}\sum_{\ell=1}^h\frac{\sin^2(\theta\ell)}{\ell}
 \ge \pi^{-2}\log(h+1)-C,
\]
uniformly on compact theta intervals. For the last inequality, expand sin^2=(1-cos(2theta l))/2; the partial sums of e^(2i theta l) are uniformly bounded there, so summation by parts bounds the cosine harmonic sum.

For distinct s,t, condition on both endpoints occupied. If the conditioning probability is zero, the corresponding pair expectation is zero. Otherwise the inclusion correlations on the other positions follow the Schur-complement kernel K'=K-K_(.,S)K_S^-1 K_(S,.), S={s,t}, by dividing the enlarged principal determinant by det K_S. For any finite interval of remaining positions, its restriction is a positive contraction: the Schur complement of a positive semidefinite block is positive, and the subtracted matrix D is positive semidefinite, bounded by K_I<=I, rank at most two. The variance tr(K'_I)-tr((K'_I)^2) differs from V_I by at most 6 (use tr D<=2 and tr(D^2)<=2, or expand the square and bound the trace products). Thus conditioning on endpoints preserves the logarithmic lower bound up to a constant. The same determinant argument bounds the conditional root-of-unity characteristic function of the interior interval count by C(1+|s-t|)^(-gamma).

Expanding |Z_B|^2, for s<t the pair phase is, up to complex conjugation,
\[
 \eta_s\eta_t\omega^{t-s-\sum_{j=s+1}^t\eta_j}.
\]
With both endpoints occupied this differs by a deterministic unit phase from omega raised to minus the number of interior particles. Its expected absolute complex contribution is therefore <=C(1+t-s)^(-gamma). The diagonal terms are bounded by B. Since 0<gamma<1,
\[
 \mathbb E|Z_B|^2\le B+2C\sum_{h=1}^{B-1}(B-h)(1+h)^{-\gamma}
 =O(B^{2-\gamma}).
\]
Cauchy–Schwarz proves (1).

### From local cancellation to a macroscopic residue law

For an occupied position p=lambda_i-i, the rank i equals the number of occupied positions at least p; that number is finite. Consider a block b+1,...,b+B. If position b+s is occupied then i equals the number of occupied positions to the right of the block plus sum_(t=s)^B eta_t. Therefore
\[
 \omega^{\lambda_i}
 =\omega^{b+s+i}
 =\text{(a constant unit phase for the block)}
   \ \omega^{s-\sum_{t=1}^s\eta_t}.
\]
The constant may depend on the entire partition, but the absolute block sum is exactly |Z_B|. This removes any need to assume an independent global residue phase or to know the distribution of the rank i.

Fix an interval [a,b] strictly inside (-2,2). Tile its scaled lattice window [a sqrt(n), b sqrt(n)] by blocks of size B plus at most B leftover positions. For fixed B, the expected normalized |Z_B| on every block is asymptotically bounded by the supremum of its sine-process expectation for theta in a compact subset of (0,pi). This is uniform in block position: otherwise a sequence of violating centers would have a subsequence whose rescaled positions converge to some u in [a,b], and the stated fixed-window local theorem would contradict it. By the triangle inequality and (1),
\[
 \limsup_{n\to\infty}\mathbb E\left|
 n^{-1/2}\sum_{p=\lambda_i-i\in[a\sqrt n,b\sqrt n]}\omega^{\lambda_i}\right|
 \le (b-a)\sup_\theta \mathbb E_\theta|Z_B|/B.
\]
Let B->infinity. This proves cancellation in L1 on every fixed interior content interval. No independence between distinct blocks is used.

To restrict to positive rows, the zero-row tail has positions -i with i>length(lambda). Since length(lambda)/sqrt(n)->2, with probability tending to one no zero row lies in any compact interior content window. On the event lambda_1,length(lambda)<=(2+epsilon)sqrt(n), all positive-row positions lie between -(2+epsilon)sqrt(n) and (2+epsilon)sqrt(n), and those outside [-2+epsilon,2-epsilon]sqrt(n) number at most 4epsilon sqrt(n)+O(1) because distinct rows give distinct positions.

For a threshold x in (0,2), let u_x be the unique parameter with (Omega(u_x)+u_x)/2=x. The point (lambda_i,i) lies on the outer diagram boundary, so at content p/sqrt(n) its row-length coordinate differs from (Omega(p/sqrt(n))+p/sqrt(n))/2 by at most half the uniform profile error (up to an immaterial lattice-step O(1/sqrt(n)) convention). This function is strictly increasing on (-2,2), since its derivative is 1-arccos(u/2)/pi>0 there. Uniform profile convergence therefore sandwiches the threshold set of particles between content intervals with lower endpoints u_x-epsilon and u_x+epsilon, apart from edge tails. The uncertain strip contains at most 2epsilon sqrt(n)+O(1) distinct positions. Applying the interior cancellation, edge bound, and then epsilon->0 gives
\[
 n^{-1/2}\sum_{\lambda_i>0,\lambda_i\ge x\sqrt n}\omega^{\lambda_i}
 \longrightarrow0\quad\text{in probability}.
\]
The case x=0 follows directly by taking the full compact interior and bounding the two edges. The case x>=2 follows by the same edge bounds or monotonicity and continuity of the limit at x=2.

The unweighted normalized threshold count converges to Y_P(x) by the classical limit-shape and extreme-length theorems (the endpoint coordinates at threshold x converge to (x,Y_P(x))). Alternatively this follows by integrating the local one-point density arccos(u/2)/pi over the content interval: its integral from u_x to 2 equals (Omega(u_x)-u_x)/2, and the variance tends to zero using separated-window factorization in BOO Theorem 3. Fourier inversion on the cyclic group of residues, using cancellation for each nontrivial root omega, proves (R) pointwise in probability. Each residue threshold count is nonincreasing in x, and Y_P/m is continuous on the compact support. A finite grid with small variation between points, the monotonicity, and the edge-length bound upgrade convergence to the stated uniform convergence on x>=0.

### Applying the power operation

For any finite partition, the exact identity is
\[
 Y_{\lambda^m,n}(x)
 =\sum_{d\mid m}\frac d{\sqrt n}
   \#\{i:\lambda_i>0,\lambda_i\ge d x\sqrt n,\gcd(\lambda_i,m)=d\}.
\]
There are phi(m/d) residue classes modulo m with gcd equal to d. Substituting (R) proves the displayed curve and uniform convergence. The limit has unit area: each term's integral is d phi(m/d)/m times 1/d, since Y_P has unit area; summing uses sum_(d|m)phi(m/d)=m. Joint convergence follows by a finite union bound and then the product-metric tail bound. This completes Theorem A.

## 3. Uniform partitions: a direct conditioning proof

Let t=c/sqrt(n) and take independent geometric counts Z_l with
\[
 \Pr(Z_l=a)=(1-e^{-tl})e^{-tl a},\quad a=0,1,\dots.
\]
Their total size S=sum_l l Z_l is almost surely finite. Conditioning on S=n gives the uniform partition law exactly, because the probability of any given count vector of total size n equals e^(-tn)/Z(t), where
\[
 Z(t)=\prod_{l\ge1}(1-e^{-tl})^{-1}.
\]
The conditioning event has probability at least an inverse power of n. Indeed the classical Hardy–Ramanujan partition asymptotic gives log p(n)=2c sqrt(n)+O(log n), and the elementary decreasing Riemann-sum bound for f(u)=-log(1-e^-u) gives
\[
 \log Z(t)=\frac1t\int_0^\infty f(u)\,du+O(\log(1/t))
 =\frac{\pi^2}{6t}+O(\log(1/t))=c\sqrt n+O(\log n).
\]
The integral follows by expanding f into sum_(r>=1)e^(-ru)/r and integrating; the Riemann-sum error is at most t^-1 integral_0^t f=O(log(1/t)). Thus log P(S=n)=log p(n)-tn-log Z(t)=O(log n), as claimed.

For any fixed x>=delta>0 and any residue a mod m, the expected normalized number of parts of length >=x sqrt(n) in this residue is
\[
 n^{-1/2}\sum_{\substack{l\ge x\sqrt n\\l\equiv a\pmod m}}
 \frac1{e^{c l/\sqrt n}-1}
 \longrightarrow \frac1m\int_x^\infty\frac{du}{e^{cu}-1}=\frac{Y_U(x)}m.
\]
This is an ordinary Riemann sum on a periodic lattice, with exponentially small tails beyond a large fixed scaled endpoint.

These counts concentrate exponentially on the sqrt(n) scale before conditioning. For l>=delta sqrt(n), q_l=e^(-tl)<=e^(-c delta)<1. The second derivative of log E exp(h Z_l) is q_l e^h/(1-q_l e^h)^2, bounded by C_delta q_l for |h|<=c delta/2. Summing over the relevant l gives O_delta(sqrt(n)). Taylor's theorem for the centered log moment generating function and Chernoff's inequality, with a small fixed |h| depending on the deviation epsilon, yield
\[
 \Pr\bigl(|W-\mathbb EW|>\epsilon\sqrt n\bigr)
 \le2e^{-c_{\delta,\epsilon}\sqrt n}
\]
for the sum W of the indicated geometric counts. Dividing by the inverse-polynomial conditioning probability still gives convergence in probability to zero. This proves the uniform-partition analogue of (R) for fixed x>0. A finite grid plus monotonicity proves uniform convergence on x>=delta: beyond a sufficiently large grid endpoint both the limiting value and the random tail are small.

Now use exactly the same finite power identity to obtain Y_(U,m) and its uniform convergence away from zero. The curve has unit area by the same change of variables, since integral_0^infty Y_U(x)dx=1. For L1 convergence choose 0<delta<A so that the limit curve has area at least 1-epsilon on [delta,A]. Uniform convergence there implies its random area's convergence, and both full areas are 1. Thus the sum of the two tail areas is at most 2epsilon+o_P(1), while the compact L1 error tends to zero. This proves L1 convergence. Joint and countable-product convergence follow as above, completing Theorem B.

## 4. Interpretation and scope of the answer

For example, the square of a Plancherel partition has limiting curve Y_P(x)/2+Y_P(2x); its number of positive parts divided by sqrt(n) tends to 3, rather than the original 2. The formula for any m is explicit in the divisor arithmetic. The argument proves the same residue and transformation laws for all fixed m on the same random input, which supplies the joint macroscopic law of the whole power sequence.

At finite n, the exact joint law is the deterministic pushforward of the input partition law under lambda->(lambda,lambda^2,...). For Plancherel its mass on a given compatible sequence equals (dim lambda)^2/n!, and for uniform partitions equals 1/p(n). This finite observation is tautological; the new assertion is the explicit scaled limit and the residue cancellation necessary to prove it. Problem 6 asks about behavior of random powered diagrams and broadly their joint distribution. Theorem A answers the explicitly named Plancherel example, and Theorem B answers the other natural uniform law. Other input measures, fluctuation-scale laws, and uniform-in-growing-m limits are not resolved here.

## 5. Sources and reproducibility

External results used: the classical Logan–Shepp/Vershik–Kerov limit shape and extreme-length convergence; Borodin, Okounkov and Olshanski, [JAMS 13 (2000), 481–515](https://doi.org/10.1090/S0894-0347-00-00337-4), [arXiv:math/9905032v2](https://arxiv.org/abs/math/9905032), Theorems 3 and 4 (local fixed-n sine limit and edge Airy limit); Hardy–Ramanujan partition-number asymptotics. Theorem 3's exact hypotheses and kernel were inspected in the source PDF text, pp. 6–7 of the preprint; screenshot retrieval failed due cache miss, so this is not a claim of visual PDF verification. Determinantal conditioning and variance facts used in the proof are derived above.

The source of the open question is Bouthat–Tripathi (2026), Section 5, Problem 6. Targeted searches for Plancherel row-length residues and power-transformed random partition limit shapes located standard local/limit shape theorems, not this residue equidistribution or transformed curve formula. This is a scoped initial priority assessment; independent verification is required. The sine-kernel and classical shape results themselves are explicitly prior art.

The checker ../sims/check_shapes.py verifies 216,612 exact finite phase and transformation identities for partitions up to size 20, and performs a reproducible RSK simulation with seed 16120601 at n=500, 2000, 8000, 32000 (24,16,8,4 samples). Mean maximum residue-profile error across powers 2–5 and a fixed 41-point grid decreases approximately 0.287,0.208,0.146,0.101; mean maximum transformed-curve error decreases 0.858,0.621,0.491,0.228. The simulations are illustrations, not proof or quantitative convergence-rate claims.
