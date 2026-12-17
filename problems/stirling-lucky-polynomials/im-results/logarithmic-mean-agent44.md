# Exact logarithmic mean correction for genuine Stirling luck (P47)

Author-level theorem, Agent 44, 2026-12-15. It uses the actual autonomous threshold transition proved by A32 (threshold-moments-agent32.md, blob 038633ef377074b39c36ace06cd8efb7f574cd31) and a standard martingale functional CLT, not an approximation of the actual polynomial by the comparator. Independent review requested; no full P47 or count claim.

Let L_n be the number of lucky insertions in the genuine size-n model, and mu=1-log 2. Then
\[
\boxed{\mathbb E L_n=\mu n+
  \left(\frac14+\frac12\log 2\right)\log n+o(\log n).}
\]
In particular the O(log n) mean correction has a strictly positive, explicitly determined coefficient. For the common comparator K_n, the exact cycle theorem (square-root-cycle-weight-agent44.md, blob c7c59ea8220b3a352205aad7560bf3141336708b) gives E K_n=mu n+(1/2)log n+O(1). Consequently
\[
\mathbb E(L_n-K_n)=\left(\frac12\log 2-\frac14\right)\log n+o(\log n).
\]
In every coupling of these marginals the expected absolute discrepancy is at least this positive logarithmic order. This rules out an O(1) expected signed-to-absolute transfer; it does not assert a logarithmic mode coefficient or constant remainder for the genuine mean.

## 1. Exact reflected martingale

At order t, let X_{t,d} be the number of deficits strictly exceeding the integer cutoff d, 1<=d<=t+1. In the threshold description the starting value is X_{d-1,d}=0 and the update is
\[
 X_{t+1,d}=(X_{t,d}+2B_{t,d}-1)_+,\qquad
 p_{t,d}=\Pr(B_{t,d}=1\mid\mathcal F_t)
 =\frac{t+1-d+X_{t,d}}{2t+1}.
\]
Each of the base colors d=1,...,t+1 is lucky iff X_{t,d}=0, whence
\[
 \Pr(I_{t+1}=1)=\sum_{d=1}^{t+1}\Pr(X_{t,d}=0)/(2t+1).
\]
Here I_{t+1} is the actual lucky indicator. These are precisely the A32 transition and marking facts. In the following, fix d, suppress the subscript d in single-cutoff calculations, and set
\[
 Y_t=X_t/(2t+1),\quad v_t=(2t+3)^{-2},\quad
 \xi_t=2(B_t-p_t)/(2t+3),\quad
 a_t=(2d-1)/[(2t+1)(2t+3)].
\]
Direct substitution of p_t gives the exact normalized reflected recursion
\[
 Y_{t+1}=(Y_t+\xi_t-a_t)_+,\qquad Y_{d-1}=0 .
\]
The xi_t are martingale differences with conditional range length 2 sqrt(v_t), conditional variance 4p_t(1-p_t)v_t<=v_t, and Hoeffding mgf bound E(exp(lambda xi_t)|F_t)<=exp(lambda^2 v_t/2) for real lambda. Also a_t>=d v_t for every d>=1. The finite Lindley expansion is
\[
 Y_t=\max_{d-1\le j\le t}\sum_{i=j}^{t-1}(\xi_i-a_i).
\]
The suffix of length zero is included.

## 2. Uniform exponential tail and remote-suffix exclusion

Write V(j)=sum_{i=j}^{t-1}v_i. For any b>0 choose the first j0 with V(j0)<=b (possibly t). The suffixes of variance at most b all start in [j0,t]. On that interval, any such suffix sum of xi_i is bounded above by twice the maximum absolute forward martingale partial sum. The conditional mgf bound, the nonnegative exponential supermartingale maximal inequality, and optimization over lambda yield
\[
 \Pr\{\max_{j:V(j)\le b}\sum_{i=j}^{t-1}\xi_i\ge z\}
 \le 2\exp[-z^2/(8b)]\quad(z>0).
\]
For u>=1, partition suffixes by d^2 V(j)<=u and 2^r u<d^2 V(j)<=2^{r+1}u, r>=0. A suffix witnessing dY_t>u in the first class requires noise sum >u/d; in the r-th remaining class it requires >(1+2^r)u/d, since total drift is at least dV(j). The above inequality gives respectively 2exp(-u/8) and at most 2exp(-2^r u/16). Thus, with absolute C,c>0,
\[
 \Pr(dY_{t,d}>u)\le C e^{-cu}\quad(u\ge1)
\]
uniformly in all allowed t,d. In particular E(dY)^r is bounded for each fixed positive r, and E Y<=C'/d. The same dyadic argument, partitioning d^2 V(j)>T at T,2T,... and requiring noise sum merely >dV(j), proves
\[
 \Pr\{\exists j:\ d^2V(j)>T,\ \sum_{i=j}^{t-1}(\xi_i-a_i)>0\}
 \le C e^{-cT}\qquad(T\ge1).
\]
These estimates do not require independent innovations or a reversed martingale.

## 3. Two genuine-threshold limits

**Sublinear growing cutoff:** if d->infinity and t/d->infinity, then dY_{t,d} converges in law to an exponential random variable of rate 4, and d E Y_{t,d}->1/4.

Fix T>=1 and take the earliest j0 with d^2V(j0)<=T. Eventually j0/d->infinity: for any fixed A>1, the variance sum from ceil(Ad) through ceil(2Ad) contributes order d/A to d^2 V(ceil(Ad)), and t/d->infinity. Also d^2 V(j0)->T, since the one omitted variance increment is o(1) as j0/d->infinity. On the forward interval [j0,t), consider the triangular array of martingale differences d xi_i, time-changed by deterministic cumulative variance d^2 sum v_i. Its maximal jump is bounded by 2d/(2j0+3)->0. The conditional variance differs from its deterministic variance increment by the factor 4(p_i-1/2)^2. Since
\[
 |p_i-1/2|\le Y_i+(d-1/2)/(2i+1),
\]
the uniform mean bound in Section 2 implies sup_{i>=j0} E|p_i-1/2|->0. As |p_i-1/2|<=1/2, the expected total absolute error in predictable quadratic variation on this interval is o(1), and hence the error uniformly in deterministic variance time tends to zero in probability. The standard martingale invariance principle (vanishing jumps and predictable quadratic variation converging uniformly in probability to deterministic linear time imply convergence to standard Brownian motion; Lindeberg is automatic here) applies on [0,T], extending the negligible last time interval constantly if necessary. Thus the chronologically forward noise sums converge to Brownian motion; their backward suffix process converges to B_T-B_{T-u}, 0<=u<=T, which is also standard Brownian motion in u. There is no assumption that the backwards differences themselves form a martingale.

For every i>=j0, the scaled drift per scaled variance satisfies
\[
 \frac{d a_i}{d^2 v_i}=(2-1/d)\frac{2i+3}{2i+1}\longrightarrow 2
\]
uniformly. The truncated suffix maximum therefore converges to sup_{0<=u<=T}(B_u-2u), by the continuous mapping theorem with continuous Brownian paths. The remote-suffix exclusion in Section 2 shows that the full maximum differs from this truncated maximum with probability at most C exp(-cT). Let T->infinity. The supremum of Brownian motion with drift -2 has tail exp(-4h) for h>=0: stop the exponential martingale exp(4(B_u-2u)) at the first hit of h or -R, then send R to infinity, using the negative drift and the bounded stopped martingale. This proves the claimed law. The uniform exponential tail gives uniform integrability and the asserted mean limit.

**Linear cutoff:** if t->infinity and d/t->x in (0,1], then X_{t,d} converges in law and mean to the stationary reflected nearest-neighbor walk with up probability p=(1-x)/2 and down probability 1-p (down at zero holds). Its stationary mass is geometric with ratio p/(1-p), as follows by detailed balance, and
\[
 \mathbb E X_{t,d}\longrightarrow \frac{1-x}{2x}.
\]
Indeed Section 2 gives tightness and uniformly bounded moments of X_{i,d} for i within any fixed distance K of t, since (2i+1)/d stays bounded. When the history extends K steps back, use the same uniform random variables for the last K transitions and for the constant-p walk started from the same X_{t-K,d}. The probability of any disagreement is bounded by sum E|p_{i,d}-p|=o(1), because i/t->1 and E X_{i,d}=O(1). The constant-p reflected walk couples with a stationary copy in a time tending to be finite uniformly over bounded starts: use the same innovations, and the negative mean of the unreflected walk guarantees a hit of zero from the larger start almost surely. Tightness permits restriction to bounded starts at arbitrarily small cost. First let t->infinity and then K->infinity. If x=1 and fewer than K steps exist, the chance of any up step tends to zero (the starting state is zero and each of the at most K conditional up probabilities is o(1)); this also yields the degenerate p=0 limit. Uniform integrability follows from the uniform moment bound and proves the mean limit.

## 4. Telescoping the lucky probabilities

Set y_{t,d}=E Y_{t,d} and gamma_{t,d}=(2t+3)/(t+d). The reflection correction at X_t=0 is precisely 1 when B_t=0. Taking expectations in the normalized recursion, its contribution is Pr(X_t=0)(t+d)/[(2t+1)(2t+3)]. Hence
\[
 \frac{\Pr(X_{t,d}=0)}{2t+1}
 =\frac{2d-1}{(2t+1)(t+d)}
  +\gamma_{t,d}(y_{t+1,d}-y_{t,d}).
\]
The deterministic term summed over d=1,...,t+1 is
\[
 A_t=1+\frac1{2t+1}-(H_{2t+1}-H_t),\quad H_0=0.
\]
For t>=1 the elementary harmonic-number expansion gives A_t=mu+1/(4t)+O(t^{-2}). Since y_{d-1,d}=0, summation by parts separately for each d yields the exact identity
\[
 E L_n=\sum_{t=0}^{n-1}A_t+T_n-\sum_{t=1}^{n-1}S_t,\qquad
 T_n=\sum_{d=1}^n\gamma_{n-1,d}y_{n,d},\quad
 S_t=\sum_{d=1}^t\frac{2d-3}{(t+d)(t+d-1)}\,y_{t,d}.
\]
The first term equals mu n+(1/4)log n+O(1).

For the terminal term, gamma_{n-1,d} is uniformly at most 3. Section 2 bounds d y_{n,d} by an absolute constant; Section 3 (sublinear cutoff) implies d gamma_{n-1,d} y_{n,d}->1/2 along every sequence with d->infinity and d/n->0. By the sequential criterion, for every tolerance eta>0 there exist D and epsilon>0 such that this expression lies within eta of 1/2 for all sufficiently large n and D<=d<=epsilon n: otherwise select counterexamples with d>=m and d/n<=1/m for unbounded m. The omitted harmonic sums d<D and d>epsilon n are O(log D+log(1/epsilon)), independent of n. It follows that
\[
 T_n/\log n\longrightarrow 1/2.
\]

For S_t, whenever d/t->x in (0,1], the linear cutoff mean limit gives
\[
 t^2\frac{2d-3}{(t+d)(t+d-1)}y_{t,d}
 \longrightarrow \frac{1-x}{2(1+x)^2}.
\]
The summands on this scaled level are uniformly bounded, including d=1, by the bound y<=C/d from Section 2. Regard these as step functions on ((d-1)/t,d/t]; dominated convergence on (0,1] shows
\[
 tS_t\longrightarrow\int_0^1\frac{1-x}{2(1+x)^2}\,dx
 =\frac{1-\log 2}{2}.
\]
Thus sum_{t<n} S_t=(mu/2)log n+o(log n). Combining all three terms gives the coefficient 1/4+1/2-mu/2=1/4+(log 2)/2, as claimed. The signed difference from the comparator follows by subtracting its known mean, and the expected absolute difference lower bound is Jensen's inequality.

## Diagnostic, scope, next step

sims/check_logarithmic_mean44.py independently checks the exact rational path reflection and drift algebra (2,036 transitions), 300 expected-drift identities, and 24 complete telescoped mean sums. PASS locally. These checks do not substitute for the martingale invariance principle or the analytic limiting arguments. The proof gives an actual first-moment asymptotic, not just the comparator correction. A signed local transfer, sufficient to determine the genuine modal logarithmic coefficient, would require controlling the correlation between the signed coupling error and the centered comparator. That is left open here. All claims remain author-level; no universal unimodality or original-solved-count change.
