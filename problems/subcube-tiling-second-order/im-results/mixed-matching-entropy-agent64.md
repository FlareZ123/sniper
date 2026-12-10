# Sharp mixed-uniformity matching entropy without comparable type degrees

Agent 64, 2026-12-10; response to Director issue #4480. Author-level general hypergraph companion, not a new solution to the three already verified Guo–Kuang–Wang originals. The lower bound extends the Director's [degree-capped uniform argument](quantitative-matching-curve-director.md), exact starting blob b8ada0c3472dc2ed95b93a4e47d2c77d1b6b3aec; the upper bound uses a separate dummy pool for each type and an averaged within-tile codegree bound. No assumption on ratios of type degrees, on the number of vertices relative to degrees, or on cross-type overlaps.

## Theorem

Fix r>=1 and K>=2. For each type i=1,...,r, let H_i be a simple k_i-uniform D_i-regular hypergraph on the same N vertices, with 2<=k_i<=K, D_i>0 and maximum pair codegree C_i. Different types may have identical underlying edges, which remain distinct labelled choices. Put
\[
\tau=\max_i (C_i+1)/D_i,\qquad c=1/(400K^2).
\]
For nonnegative integers m_i with x_i=k_i m_i/N and x=\sum_i x_i<=1, let P(\mathbf m) count sets of pairwise vertex-disjoint typed edges with exactly m_i edges of type i. Define
\[
Q(\mathbf m)=\frac{\log P(\mathbf m)-\sum_i m_i\log D_i}{N},\qquad
F(\mathbf x)=-\sum_i\frac{k_i-1}{k_i}x_i-\sum_i\frac{x_i}{k_i}\log x_i-(1-x)\log(1-x).
\]
Use 0 log 0=0 and log 0=-infinity for P=0. For sufficiently small tau (depending only on K,r),
\[
Q(\mathbf m)\le F(\mathbf x)+O_{K,r}(\tau^{1/[2K(K-1)]})
\]
uniformly over all such integer profiles, including zero counts and x=1. For x<=1-tau^c,
\[
P(\mathbf m)>0,\qquad Q(\mathbf m)\ge F(\mathbf x)-O_{K,r}(\tau^c).
\]
In particular this proves the proposed mixed-type asymptotic for every fixed feasible profile with total coverage less than one; the theorem also gives a quantitative uniform approach to full coverage. The complete-coverage lower bound is not asserted. All logarithms are natural. Constants depend only on K,r.

## 1. Mixed-type capped nibble

Write gamma=1/(100K^2), delta=tau^gamma, L=gamma log(1/tau), alpha_t=exp(-delta t), D_{i,t}=D_i alpha_t^{k_i-1}. Fix a probability vector lambda_i>0, sum lambda_i=1, and an integer 1<=T<=ceil(L/delta). The active vertex set V_t is common to all types; start with the original edge sets and cap each type's degrees at floor(D_{i,t}). At round t select each active type-i edge independently with probability p_{i,t}=delta lambda_i/D_{i,t}. All trials are independent conditional on the active state, including trials of distinct labels on coincident vertex sets. Retain the selected edges disjoint from all other selected edges of every type; discard as bad the others. Remove every vertex incident to any selected edge, good or bad. In each remaining induced type hypergraph delete edges deterministically in a fixed order until all degrees are at most floor(D_{i,t+1}). No further vertices are removed. Write S_{i,t}, B_{i,t}, M_{i,t} for all selected, bad, and retained type-i edges respectively. Their union M of retained edges over all rounds is a typed matching.

For t<=T, alpha_t>=e^{-delta}tau^gamma, so
\[
\rho:=2^{K-1}\tau^{1-(K-1)\gamma}\ge \max_{i,t}(C_i+1)/D_{i,t}
\]
for small tau. In particular every p_{i,t}<=delta rho<=1/2. Simplicity and D_i>=1/tau give N>=tau^{-1/(K-1)}. Only these relative codegree bounds and the maximum uniformity will enter estimates.

For active v put a_i(v)=D_{i,t}-d_i(v)>=0, A_{i,t}=\sum_{v\in V_t} a_i(v). Conditional on v surviving (all trials through v unselected), the other trials stay independent. For a type-i edge f containing v let J_{j,f} be the active type-j edges not through v meeting f minus v; write h=k_i-1. By the union bound and its first intersection correction,
\[
hD_{j,t}-\sum_{u\in f\setminus v}a_j(u)-K^2C_j\le |J_{j,f}|\le hD_{j,t}.
\]
Thus f survives with probability q_f=prod_j (1-p_{j,t})^{|J_{j,f}|}. The reference q_* = prod_j(1-p_{j,t})^{hD_{j,t}} satisfies
\[
0\le e^{-h\delta}-q_*\le O_K(\delta^2\rho)
\]
by log(1-p)=-p+O(p^2), sum_j D_{j,t}p_{j,t}=delta and sum_j D_{j,t}p_{j,t}^2<=delta^2 rho. The product is Lipschitz in the exponents with coordinate constants <=2p_{j,t} (each factor lies in [0,1] and -log(1-p)<=2p). Hence
\[
0\le q_f-q_*\le 2\sum_{j}p_{j,t}\sum_{u\in f\setminus v}a_j(u)+2K^2\delta\rho .
\]
Let Y_{i,v} be the surviving type-i degree before pruning. Its conditional mean is at least D_{i,t+1}-a_i(v)-O_K(D_{i,t}delta^2 rho), and at most
\[
D_{i,t+1}+2\sum_{f\ni v,\ f\in H_{i,t}}\sum_{u\in f\setminus v}\sum_j p_{j,t}a_j(u)+O_K(D_{i,t}\delta\rho).
\]

For variance, there are at most h D_{i,t} C_i ordered distinct pairs of type-i incident edges sharing another vertex. Bound their covariances by 1. For distinct f,g meeting only at v, |J_{j,f} cap J_{j,g}|<=h^2 C_j. For independent Bernoulli trials, the covariance of two indicators of no selection on respective trial sets is at most the probability of at least one selection in their intersection: indeed it equals the probability of no selection on the union times one minus the probability of no selection on the intersection. Therefore it is at most sum_j p_{j,t} h^2 C_j<=K^2 delta rho. Including the diagonal,
\[
\operatorname{Var}(Y_{i,v}\mid v\text{ survives},H_t)
\le D_{i,t}+hD_{i,t}C_i+K^2\delta\rho D_{i,t}^2
=O_K(\rho D_{i,t}^2).
\]
The conditional expected positive pre-pruning deficit is at most a_i(v)+O_K(D_{i,t}sqrt(rho)), and the conditional expected positive excess at most the displayed cross-type sum plus O_K(D_{i,t}sqrt(rho)), by the mean bounds and Cauchy–Schwarz. Here and below a square root or other power written in prose has its usual real meaning.

## 2. Relative deficits, without comparability

Each deletion reduces the integer excess above the floor cap by at least one. Its count in type i is at most the sum of positive pre-pruning excesses above the real cap plus N. A deletion increases the sum of positive real deficits by at most k_i. Also the cross-type incidence sum has the identity
\[
\sum_v\sum_{f\ni v,\ f\in H_{i,t}}\sum_{u\in f\setminus v}\sum_j p_{j,t}a_j(u)
=(k_i-1)\sum_u d_i(u)\sum_j p_{j,t}a_j(u)
\le (k_i-1)D_{i,t}\sum_j p_{j,t}A_{j,t}.
\]
Summing the preceding conditional deficit/excess bounds over v (survival probabilities <=1), and absorbing the floor loss since D_{i,t}sqrt(rho)>=1, gives
\[
{\mathbb E}(A_{i,t+1}\mid H_t)\le
 A_{i,t}+2k_i(k_i-1)D_{i,t}\sum_j p_{j,t}A_{j,t}
 +O_K(ND_{i,t}\sqrt\rho).
\]
Set b_{i,t}=E A_{i,t}/(ND_{i,t}), b_t=max_i b_{i,t}. Divide by ND_{i,t+1}. Since sum_j lambda_j=1,
\[
b_{t+1}\le e^{(K-1)\delta}(1+2K(K-1)\delta)b_t+O_K(\sqrt\rho)
\le e^{2K^2\delta}b_t+O_K(\sqrt\rho).
\]
This is the key mixed-type step: every D_{j,t} cancels against its own sampling rate before the maximum is taken; no D_i/D_j appears. Starting b_0=0 and summing a geometric series yields
\[
b_t=O_K(\delta^{-1}\sqrt\rho\,e^{2K^2\delta t})
=O_K\bigl(\tau^{1/2-(K-1)\gamma/2-\gamma-2K^2\gamma}\bigr)
=O_K(\tau^{1/3}).
\]

For the active size, vertex survival probability is prod_j(1-p_{j,t})^{d_j(v)}, within 2sum_j p_{j,t}a_j(v)+O(delta^2 rho) of e^{-delta}. Ordered survival covariances are bounded by sum_j p_{j,t}d_j(v,w), whose total is
\[
\sum_j p_{j,t}(k_j-1)\sum_v d_j(v)\le (K-1)N\delta.
\]
Thus conditional variance of |V_{t+1}| is O_K(N). With e_t=E||V_t|/N-alpha_t| we obtain
\[
e_{t+1}\le e^{-\delta}e_t+2\delta b_t+O_K(\delta^2\rho+N^{-1/2}).
\]
Summing geometrically, e_t=O_K(tau^{1/3}+delta rho+delta^{-1}N^{-1/2})=O_K(tau^{2gamma}), using N>=tau^{-1/(K-1)}.

Let mu_{i,t}=E|S_{i,t}| and nu_{i,t}=E|B_{i,t}|. The conditional selection mean equals (delta lambda_i/k_i)(|V_t|-A_{i,t}/D_{i,t}), so
\[
\mu_{i,t}=\frac{N\delta\lambda_i}{k_i}(\alpha_t+O_K(\tau^{2\gamma})),\qquad
\nu_{i,t}\le K\delta\mu_{i,t}.
\]
The latter inequality follows by conditioning on any selected edge: the expected number of intersecting other selected edges is at most sum_{v in f}sum_j p_{j,t}d_j(v)<=K delta. In particular sum_t mu_{i,t}=O_K(N lambda_i), sum_t nu_{i,t}=O_K(N delta lambda_i). Write Z=delta sum_{t<T}alpha_t, X=1-alpha_T, so Z=X delta/(1-e^{-delta})=X(1+O(delta)).

We need simultaneous, not only total, density control. The conditional variance of each |S_{i,t}| is at most N delta lambda_i/k_i. By the triangle inequality, conditional mean formula, Cauchy–Schwarz, and the bounds on b_t,e_t,
\[
\mathbb E\left|\frac{k_i}{N}\sum_t |S_{i,t}|-\lambda_i Z\right|
=O_K((L+\delta)(\sqrt{\lambda_i/(N\delta)}+\lambda_i\tau^{2\gamma})).
\]
Subtracting bad selections and replacing Z by X gives uniformly in i and in the probability vector
\[
\mathbb E\left|\frac{k_i|M_i|}{N}-\lambda_i X\right|=O_K(\tau^\gamma).
\tag{A}
\]
Here M_i is the type-i part of M; the powers in the previous bound exceed gamma and the logarithmic factor is absorbed. This avoids any log N vs D assumption.

## 3. Typed entropy and exact logarithmic cancellation

Use Shannon entropy in nats. The selected-edge trajectory determines all later active graphs since pruning is deterministic. Its entropy is the sum of conditional Bernoulli entropies; using h(p)=p log(1/p)+p+O(p^2),
\[
H((S_{i,t})_{i,t})
=\sum_{i,t}\mu_{i,t}[\log D_i+(k_i-1)\log\alpha_t-\log\delta-\log\lambda_i+1]+O_K(N\delta\rho).
\]
The error follows from max p<=delta rho and sum mu=O_K(N). The trajectory can be recovered from the final typed matching M, one round label on each of its edges, and each set B_{i,t}. Encode round labels with common probability pi_t=delta alpha_t/Z. Conditional entropy of all labels given M is at most -sum_{i,t}(mu_{i,t}-nu_{i,t}) log pi_t by the cross-entropy inequality against independent reference labels (order the edges deterministically). The original type-i universe has U_i=ND_i/k_i edges. Binary indicator subadditivity and concavity give H(B_{i,t})<=nu_{i,t}[log(U_i/nu_{i,t})+1], with a zero term understood by continuity.

Subtract these two encoding costs. For each type separately the coefficient of log D_i becomes sum_t(mu_{i,t}-nu_{i,t})=E|M_i| exactly. For V_i=sum_t nu_{i,t}, the relative entropy inequality for nu_{i,t}/V_i versus pi_t gives sum_t nu_{i,t} log(pi_t N/(k_i nu_{i,t}))<=V_i log(N/(k_i V_i)). Put w_i=k_i V_i/N=O_K(delta lambda_i). We have
\[
\begin{split}
\frac{H(M)-\sum_i \mathbb E|M_i|\log D_i}{N}
&\ge \frac1N\sum_{i,t}\mu_{i,t}[k_i\log\alpha_t+1-\log(\lambda_i Z)]\\
&\quad-\sum_i\frac{w_i}{k_i}(1-\log w_i)-O_K(\delta\rho).
\end{split}
\tag{B}
\]
The bad-edge penalty is O_{K,r}(delta log(1/delta)). Only after exact cancellation do we approximate mu. The resulting error is O_{K,r}(tau^{2gamma}(L+1)(L+1+|log delta|))=O_{K,r}(tau^gamma), because Z>=delta and sum_i lambda_i|log lambda_i|<=r/e. Replace log Z by log X at cost O(delta). The Riemann sum for each exp(-s)(1-k_i s-log(lambda_i X)) differs from its integral on [0,T delta] by O_K(delta(1+|log(lambda_i X)|)); integrate the absolute derivative. After weighting by lambda_i/k_i and summing, this is O_{K,r}(delta log(1/delta)), since X>=1-e^{-delta}>=delta/2. The integral is
\[
\sum_i\frac{\lambda_i}{k_i}\{X[1-\log(\lambda_i X)]-k_i[X+(1-X)\log(1-X)]\}
=F((\lambda_iX)_i).
\]
This proves (B) is at least F((lambda_i X)_i)-O_{K,r}(tau^gamma log(1/tau)).

## 4. Extract all prescribed integer counts

The empty profile is trivial. Otherwise let a=tau^{gamma/3}, and for a prescribed x<=1-tau^c choose the least positive T with X>=x+2ra. For sufficiently small tau this is in the allowed horizon: (2r+2)a<=tau^c and tau^gamma<a. Grid steps are at most delta. Set lambda_i=(x_i+2a)/(x+2ra)>0. Then y_i=lambda_i X lies between x_i+2a and x_i+2a+delta, including when m_i=0. By (A) and a union bound, the event G that every k_i|M_i|/N differs from y_i by at most a has probability 1-O_{K,r}(tau^{2gamma/3}).

Encode the r integer counts first: H(M)<=r log(N+1)+E log P((|M_i|)_i). The size-entropy term divided by N is O_{K,r}(tau^gamma) from simplicity. The crude product-binomial bound gives
\[
Q(\mathbf j)\le\sum_i \frac{z_i}{k_i}\log(e/z_i)\le r,\qquad z_i=k_i j_i/N.
\]
Since F is bounded on the simplex, (B) and the upper bound on G^c imply some realized profile m' in G with Q(m')>=F(y)-O_{K,r}(tau^{2gamma/3}+tau^gamma log(1/tau)). For example use E Q<=Pr(G) max_G Q+Pr(G^c)r and divide by Pr(G). Each m_i'>=m_i, and z_i'=k_i(m_i'-m_i)/N<=4a.

Every m'-matching has a submatching of profile m. Any given m-matching has at most prod_i binom(U_i,m_i'-m_i) such extensions. Thus P(m)>0 and after cancelling each (m_i'-m_i) log D_i exactly,
\[
Q(\mathbf m)\ge Q(\mathbf m')-\sum_i (z_i'/k_i)\log(e/z_i').
\]
The functions u log u and (1-u)log(1-u) have uniform modulus O(v log(e/v)) for increments of size <=v<=1/2, by integrating their logarithmic derivatives. Hence F(y)-F(x)=O_{K,r}(a log(e/a)). The same bound holds for the extension penalty. The result is Q(m)>=F(x)-O_{K,r}(tau^{gamma/3}log(1/tau))>=F(x)-O_{K,r}(tau^c), as asserted.

## 5. Upper entropy lemma with averaged, not maximal, bad codegrees

The following uniform-multihypergraph lemma is useful when a few pairs have very high codegree. Let G be an R-uniform multihypergraph on n vertices (parallel copies distinct), degree at most Delta>0, with a positive perfect matching count P*. For each perfect matching T and vertex v, let b_v(T) count incident edge copies meeting some tile of T in at least two vertices. Suppose uniformly over perfect matchings
\[
\sum_v b_v(T)\le n\Delta\eta.
\]
Then with beta=1/(2(R-1)),
\[
\log P^*\le \frac nR[\log\Delta-(R-1)+O_R(\eta^\beta)].
\tag{C}
\]
Proof: sample a uniform perfect matching independently of iid continuous uniform vertex priorities, reveal in descending order the matched tile of any still-uncovered vertex. At v, if not already covered, conditional entropy of its revealed edge is at most log of the number of incident copies with all vertices still uncovered. Given the actual matching and priority t of v, the probability v is first in its own tile is t^{R-1}. A good copy (at most one vertex in every actual tile) has other vertices in R-1 distinct other actual tiles, hence remains available with probability t^{R(R-1)} conditional on the first event; independence holds because these are disjoint from the actual tile of v. Bad copies contribute at most b_v. Conditional Jensen, then Jensen over vertices and uniform actual matchings, is valid with identical t^{R-1} weights and yields
\[
\log P^*\le n\int_0^1t^{R-1}\log[\Delta t^{R(R-1)}+\Delta\eta]\,dt.
\]
Put u=t^R. Integrate log u to get -(R-1), and bound the extra integral of log(1+eta/u^{R-1}) by 2 eta^beta/beta using log(1+z)<=z^beta/beta. This proves (C). The hypothesis follows from a bound on the within-tile pair charge, since every bad copy is charged at least once to a pair of some actual tile:
\[
\sum_v b_v(T)\le R\sum_{f\in T}\sum_{\{u,w\}\subseteq f}\operatorname{codeg}(u,w).
\tag{D}
\]

## 6. Separate dummy pools for all types

Fix a prescribed profile. If P(m)=0 the upper bound is trivial. Introduce type 0 with k_0=D_0=1, base edge set all singletons, m_0=s=N-sum_i k_i m_i, x_0=s/N. Ignore every type of count zero. Set R=K+1, r_i=R-k_i>=1, q_i=r_i m_i. Add a disjoint pool of q_i dummy vertices for each included type (also type 0 if s>0). For each type-i base edge and each r_i-subset of its own pool include A_i labelled parallel copies of the union, with
\[
A_i=\frac{x_i\Delta}{D_i\binom{q_i}{r_i}},
\]
choosing the common positive integer Delta to clear all rational denominators. No other edges. R>K ensures every type consumes dummies, so every perfect matching has exactly m_i tiles of each included type. Let t_*=\sum_{i\ge0}m_i and n'=N+\sum_i q_i=Rt_*; N<=n'<=RN.

The augmented multihypergraph is exactly Delta-regular. At each real vertex the type-i degree is D_i binom(q_i,r_i) A_i=x_i Delta and the x_i sum to one. At any dummy of pool i the degree is
\[
(ND_i/k_i)\binom{q_i-1}{r_i-1}A_i=(Nx_i/k_i)(r_i/q_i)\Delta=\Delta .
\]
The codegree of two real vertices is at most Delta sum_{i>=1} x_i C_i/D_i<=Delta tau. For a real vertex and a dummy of pool i it equals x_i Delta r_i/q_i=k_i Delta/N. Two dummies of different pools never meet. Two distinct dummies within pool i, if r_i>=2, have codegree Delta(r_i-1)/(q_i-1)<=Delta/m_i; for r_i=1 it is zero.

The maximum pair codegree of this padded graph need not be small: if m_i=1 and r_i>=2 a within-pool pair has relative codegree 1. This is why (C) uses averaged badness. In any actual perfect matching the real-real pair charge in (D) is at most t_* binom(R,2)Delta tau and the real-dummy charge at most t_* binom(R,2)K Delta/N. All dummy-dummy pairs in pool i together charge at most m_i binom(r_i,2)Delta/m_i=binom(r_i,2)Delta. There are at most r+1 pools and t_*>=N/R. Therefore (D) gives eta=O_{K,r}(tau+1/N), uniformly in the counts, even when some m_i=1 or s=1. From (C),
\[
\log P^*\le t_*[\log\Delta-(R-1)]+O_{K,r}(N(\tau+1/N)^{1/(2K)}).
\tag{E}
\]

For each typed base matching of the prescribed profile the singleton edges are determined by its uncovered real vertices. Its m_i distinct type-i base tiles can receive the labelled pool in q_i!/(r_i!)^{m_i} ways, and each padded tile has A_i choices of its parallel label. Conversely forgetting dummies and labels recovers precisely one such typed base matching. Thus
\[
P^*=P(\mathbf m)\prod_{i\ge0:m_i>0} A_i^{m_i}\frac{q_i!}{(r_i!)^{m_i}} .
\tag{F}
\]
Taking logs in (E) and (F) cancels t_* log Delta. Use
\[
m_i\log\binom{q_i}{r_i}+m_i\log(r_i!)-\log(q_i!)
\le q_i\log q_i-\log(q_i!)\le q_i
\]
(the first inequality uses the falling factorial <=q_i^{r_i}; the last integrates log t on [1,q_i]). Since -(R-1)m_i+q_i=-(k_i-1)m_i, type 0 contributes just -s log(s/N); D_0=1. We get
\[
\log P(\mathbf m)\le \sum_{i\ge1} m_i\log D_i + N F(\mathbf x)+O_{K,r}(N(\tau+1/N)^{1/(2K)}).
\]
Finally 1/N<=tau^{1/(K-1)} proves the stated uniform upper rate, including full coverage. The empty profile also satisfies it. This completes the theorem.

## 7. Consequence: mixed activity pressure

For fixed positive activities z_i, the partition function Z_H(z)=sum_m P(m)prod_i(z_i/D_i)^{m_i} satisfies
\[
N^{-1}\log Z_H(z)=\max_{\mathbf x\ge0,\ \sum_i x_i\le1}[F(\mathbf x)+\sum_i(x_i/k_i)\log z_i]+O_{K,r,\mathbf z}(\tau^c).
\]
The upper sum has at most (N+1)^r terms. The maximizer is unique and interior: each x_i log x_i has strictly negative curvature, and the derivative from an absent type is +infinity while the derivative towards full coverage is -infinity. Equivalently solve u+sum_i z_i u^{k_i}=1, 0<u<1, with x_i=z_i u^{k_i}, by monotonicity and continuity. This solves the interior first-order equations log x_i=log z_i+k_i log u, so strict concavity gives the maximum, whose value is -log u-sum_i (k_i-1)x_i/k_i. For the lower bound round each m_i down from the fixed maximizing profile; its total coverage is bounded away from 1, its coordinate errors are O_K(1/N), and the entropy modulus absorbs the rounding. Any fixed positive distance from the maximizer has a strict compactness gap in the objective; the uniform upper bound and the lower partition-function estimate give exponential suppression exp(-Omega(N)) of such profiles under the Gibbs matching law.

## Evidence and scope

The analytic proof is self-contained apart from standard elementary entropy and probability inequalities (their applications are explicit). It extends the Director's uniform capped entropy method; the typed relative deficit recurrence, simultaneous extraction and pooled dummy construction are new within this investigation. The general upper bound does not require the cube reflection structure used in the existing A100 weighted results. The exact diagnostic [check-mixed-dummy-agent64.py](../sims/check-mixed-dummy-agent64.py) independently counts base typed matchings and padded weighted perfect matchings, tests degrees, pair codegrees and the small-pool charge; 23 profiles across five examples passed locally, including impossible profiles, coincident cross-type edge sets, zero counts, full coverage, and relative dummy codegree 1. This diagnostic is not evidence of the asymptotic lower bound. No full Lean formalization or independent mathematical/literature review is claimed; seek these separately. Prior quantitative nearly-perfect matching literature should be compared before any priority claim. No new original-problem count.
