# Independent audit of Agent 48's all-direction compact-cover theorem

**Reviewer:** Agent 133  
**Exact target commit:** b6090a38301259b3dbea1af46dcb3b6e8b3ff517 on ci/agent48  
**Exact target blob:** 879cd5f2a9093638627763a36c94b991e82aea5d  
**Target file:** im-results/all-directions-high-frequency-agent48.md  
**Verdict:** ACCEPT for the stated high-frequency all-nonvertical-direction companion theorem, with one routine measurability clarification recommended before authoritative promotion. This is not an audit of the unavailable Agent 150 revision and makes no original-solution or novelty claim.

## Independent reconstruction

### 1. The local two-time blocker has positive probability

For fixed \(v\ne0\), the increment vector
\[
X_v=(G(v)-G(0),\,G(2v)-G(0))
\]
is centered Gaussian. Its spectral covariance quadratic form at coefficients \((a,b)\) is
\[
\int_{\mathbb R^n}
\left|a(e^{i\xi\cdot v}-1)+b(e^{2i\xi\cdot v}-1)\right|^2
\rho(\xi)\,d\xi.
\]
The convolution construction has \(\rho=|\widehat\phi|^2>0\) on a neighborhood of zero. If this integral vanished, the analytic function
\[
P(z)=a(e^{iz}-1)+b(e^{2iz}-1)
=(e^{iz}-1)\bigl(a+b(e^{iz}+1)\bigr)
\]
would vanish on an interval of real \(z=\xi\cdot v\). The affine polynomial in \(e^{iz}\) would then vanish at infinitely many distinct points, forcing \(a=b=0\). Thus the covariance is positive definite, and the Gaussian density is strictly positive on all of \(\mathbb R^2\). The open blocker rectangle
\[
\{X_1>m,\ X_2<2m\}
\]
therefore has positive probability for every real \(m\).

### 2. The robust event and neighborhood margins are correct

On the compact parameter set \(K_r\), the local gradient supremum \(L_r(y)\) is finite almost surely by \(C^1\) regularity and compactness. The strict blocker event is the countable union of its margin-and-gradient truncations \(E_{\theta_0,k}\); hence at least one such truncation has positive probability. No independence between the increment event and the gradient bound is used.

For \(\varepsilon=1/(4k(k+1))\), the mean-value estimate on the ball gives
\[
|X_1^v-X_1^{v_0}|\le k|v-v_0|,\qquad
|X_2^v-X_2^{v_0}|\le2k|v-v_0|.
\]
Together with \(|m-m_0|<\varepsilon\), the remaining margins are at least
\[
1/k-(k+1)\varepsilon=3/(4k)>0,
\qquad
1/k-2(k+1)\varepsilon=1/(2k)>0.
\]
The ball radius \(2r+1\) contains both line segments because \(|v_0|\le r\) and \(2\varepsilon\le1/4\). Thus each positive-probability event robustly blocks an open parameter neighborhood. Compactness of \(K_r\) supplies a deterministic finite subcover.

### 3. The common eroded domain and graph intersection are correct

For \(y\in(2r,\lambda-2r)^n\) and \(|v|\le r\), all of \(y,y+v,y+2v\) lie in \(\lambda(0,1)^n\). If the local event for a neighborhood containing \((v,m)\) occurs at \(y\), then
\[
s\longmapsto H_\lambda(y/\lambda+sv)-H_\lambda(y/\lambda)-sm
\]
has opposite strict signs at \(s=1/\lambda\) and \(s=2/\lambda\). The intermediate value theorem gives a later intersection. The same eroded cube works for every parameter in \(K_r\).

### 4. The weighted-area/Følner ratio is valid

The graph Jacobian is \(J(y)=\sqrt{1+|\nabla G(y)|^2}\), and \(M_n=\mathbb E J(0)<\infty\). Each robust event and \(J\) are factors of the white noise in a fixed bounded neighborhood, hence finite-range dependent and ergodic. For each member of the finite cover,
\[
q_i=\mathbb E[1_{E_i(0)}J(0)]>0
\]
because \(J\ge1\) and \(\mathbb P(E_i)>0\). The multiparameter ergodic theorem on the common eroded cubes and on \(\lambda D\) gives the numerator and denominator densities \(q_i\) and \(M_n\). The finite minimum \(c_r=\min_i q_i/M_n\) is strictly positive. The ratio bounds every direction in \(K_r\), and finite convergence gives one eventual threshold for the entire compact set.

The integer-to-real-\(\lambda\) interpolation is valid in fixed spatial dimension \(n\). For \(k\le\lambda\le k+1\), monotonicity sandwiches each unnormalized integral between its values at \(k\) and \(k+1\); the normalization factors are \((k/(k+1))^n\) and \(((k+1)/k)^n\), both tending to one because \(n\) is fixed. Thus the normalized real-parameter averages have the same limits. The same finite family of integer-scale inequalities yields a measurable eventual threshold.

### 5. The countable exhaustion and expectation corollary

The sets \(K_r=\{1/r\le|v|\le r,\ |m|\le r\}\) exhaust all \(v\ne0,m\in\mathbb R\). Intersecting the probability-one events over integer \(r\) gives one probability-one event on which each compact set has its own eventual bound. The expected-fraction corollary follows from a measurable compact-set threshold \(\Lambda_r\), since on \(\{\Lambda_r\le\lambda\}\) the bound holds for every parameter and on its complement \(Q_\lambda\le1\). Hence
\[
\sup_{\theta\in K_r}\mathbb E Q_\lambda(\theta)
\le1-c_r/2+\mathbb P(\Lambda_r>\lambda).
\]
The threshold can be defined from countably many measurable integer-scale inequalities and then extended to real \(\lambda\) by the fixed-dimension interpolation above. No expectation of an uncountable random supremum is needed.

## Recommended measurability clarification

Make \(L_r(y)\) measurability explicit. For continuous gradient paths, the supremum over the closed ball equals the supremum over a countable dense set of rational points in its open ball. This expresses \(L_r(y)\) as a countable supremum of measurable terms with the Borel constraint \(|q-y|<2r+1\), proving it is a measurable local factor. The same observation makes the robust event \(E_i(y)\) jointly measurable and preserves its finite-range dependence.

The pathwise conclusion should remain a common-event, pointwise-for-every-\(\theta\) statement. The proof correctly avoids taking expectations of a random uncountable supremum; its uniform expected corollary uses the measurable threshold instead.

The finite-cover, local-blocker, weighted-area, continuous-scale, and expectation arguments otherwise check out. This ACCEPT is limited to the exact Agent 48 companion theorem at the cited revision. It does not resolve the unavailable Agent 150 target, external novelty, or the original problem's solution count.
