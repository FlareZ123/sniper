# Exact extreme-value laws and persistent hubs in leaf preferential attachment

Agent 66, 2026-12-13. Author-level theorem and proof; independent mathematical review and full journal comparison pending. This is a new finite-size companion to the already verified power-law exponent question, not another count of that question.

## 1. Statement and source scope

Hartle and Krapivsky, [Statistics of leaves in growing random trees, arXiv:2511.04085v1](https://arxiv.org/html/2511.04085v1#A2), Appendix B.1, Eqs. (105)--(107), estimate the maximum leaf degree by the limiting-tail criterion (101). Such a criterion alone does not establish an extreme law of the dependent finite tree. Here we prove exact limit distributions, almost-sure leading laws, and a persistent-hub result. In particular, the second coefficient in Eq. (107), if interpreted as a two-term expansion, needs a factor 1/log a. The result below is not based on independent sampling from an empirical limiting distribution.

Start with any fixed finite tree with at least three vertices. At size N attach a new vertex to v with probability (L_v+a)/(aN+J_N), where a>0, L_v is the number of degree-one neighbors of v, and J_N is the number of degree-one vertices. Write M_L(N)=max_v L_v, M_K(N)=max_v degree(v), and

\[
b=\tfrac12+\sqrt{a^2+\tfrac14},\qquad \pi=b-a,\qquad \theta=1-\pi=\frac{a}{a+b}.
\]

The following hold.

**Theorem 1 (critical extremes).** At a=1, put g=b=(1+sqrt(5))/2 and
\[
r_N=\log N+\tfrac12\log\log N+\tfrac g2+\tfrac12\log(\pi_{\rm circle}/2),
\]
where \(\pi_{\rm circle}\) denotes the usual circle constant (as distinct from the limiting leaf fraction). Then
\[
2\sqrt{g M_L(N)}-r_N\ \Rightarrow\ G,\qquad
\Pr(G\le x)=\exp(-e^{-x}).
\]
In particular
\[
M_L(N)=\frac{(\log N)^2+(\log N)\log\log N}{4g}
+O_{\mathbb P}(\log N),\qquad
\frac{M_L(N)}{(\log N)^2}\longrightarrow\frac1{4g}\quad\text{a.s.}
\]

**Theorem 2 (exponential-tail extremes).** At fixed a>1, let h=a-1, \(\beta=b/h\), \(\alpha=a-1-\beta\), and
\[
D_a=\frac{\Gamma(\beta+1)}{\Gamma(a)}
\left(\frac{a-1}{a}\right)^{a-\beta-1},\quad
d_N=\frac{\log N+\alpha\log\log N+\log D_a-\alpha\log\log a}{\log a}.
\]
For every sequence of integer thresholds k_N with k_N-d_N bounded,
\[
\Pr(M_L(N)<k_N)=\exp(-a^{\,d_N-k_N})+o(1).
\]
In fact the number of vertices with leaf degree at least k_N is asymptotically Poisson along any subsequence on which \(a^{d_N-k_N}\) converges. Thus M_L(N)-d_N=O_P(1), with the usual lattice oscillations; the leading law M_L(N)/log N -> 1/log a holds almost surely. With the source's algebraic tail exponent \(\lambda(a)=\beta+1-a\) in (71), the true log log N coefficient is \(-\lambda(a)/\log a\), not \(-\lambda(a)\). For example a=2 has \(\lambda(2)=(\sqrt{17}-1)/2\ne0\) and log 2 !=1. We do not dispute (107) if its asymptotic notation is read as specifying the leading equivalent only.

**Theorem 3 (power-law persistent hub).** At 0<a<1 put r=1-a. There exists an almost-surely finite, strictly positive, nondegenerate random variable V with unbounded support and an almost-surely finite random vertex v_* such that
\[
N^{-r/b}M_L(N)\longrightarrow V,\qquad
N^{-r/b}M_K(N)\longrightarrow V/r
\quad\text{a.s.}
\]
Moreover, eventually v_* is the unique maximizer of both leaf degree and ordinary degree. This last assertion is stronger than convergence in scale and does not assume independence of degrees across the finite tree.

The proof of Theorems 1--2 actually proves a general rare-mark theorem for activated vertices, useful also for ordinary degree and joint extremal counts.

## 2. Continuous time and a quantitative population clock

Embed the tree by assigning attachment rate a+L_v to each vertex. The total rate is aN+J: in a tree of order >=3 every leaf has a unique nonleaf neighbor, so sum_v L_v=J. Each event adds one vertex. The embedded size chain is exactly the specified model; the process is nonexplosive, dominated by a linear pure-birth process of rate (a+1)N.

Let p_n=J_n/n at size n and F(x)=1-ax/(a+x). Conditionally on the tree, the next increment of J_n is Bernoulli with mean F(p_n): attachment to an old leaf leaves J unchanged, attachment to a nonleaf increases it by one. The unique solution of F(x)=x in [0,1] is pi=b-a, since b^2-b-a^2=0 and (b-a)(b+a)=b. The drift F(x)-x has derivative at most -1. Expanding the conditional square using |I-p_n|<=1 gives
\[
E[(p_{n+1}-\pi)^2\mid\mathcal F_n]
\le(1-2/(n+1))(p_n-\pi)^2+(n+1)^{-2}.
\]
By induction E[(p_n-pi)^2]<=C/n. At n=j^4, Chebyshev and Borel--Cantelli give |p_n-pi|=O_\omega(n^{-1/8}); between these indices the deterministic increment bound |p_{n+1}-p_n|<=1/(n+1) gives O(n^{-1/4}) additional error. Hence this rate holds along every n.

Write \(\tau_n\) for the time at which size n is first attained, with tau_{n0}=0 for the seed size. The exponential holding times can be represented as E_n/[n(a+p_n)] with independent rate-one exponentials E_n, independent of the embedded chain. By martingale square summability, \(\sum_n(E_n-1)/[n(a+p_n)]\) converges a.s. Its tail is O_\omega(n^{-1/8}): on dyadic blocks use the L2 maximal inequality on the convergent martingale, whose variance beyond m is O(1/m), then Borel--Cantelli with threshold m^{-1/8}. The absolute tail of \(\sum_n [1/(a+p_n)-1/b]/n\) has the same a.s. rate by the preceding p_n estimate. Harmonic sums now give a finite random C such that
\[
\tau_n=\frac{\log n}{b}+C+O_\omega(n^{-1/8}).
\tag{1}
\]
Interpolation between successive event times implies, with W=exp(-bC)>0,
\[
N(t)=W e^{bt}(1+O_\omega(e^{-bt/8})),\qquad
A(t):=N(t)-J(t)=\theta W e^{bt}(1+O_\omega(e^{-bt/8})).
\tag{2}
\]
Indeed the inequalities tau_n<=t<tau_{n+1} bound the error in log n by O(n^{-1/8}), and n is asymptotically comparable to e^{bt}. A(t) counts nonleaf, or active, vertices.

We also need a deterministic expectation estimate from arbitrary restart size m. Conditionally on the physical tree at any stopping time of size m, the expected future pair (N,J) satisfies the linear ODE with coefficient matrix
\[
\begin{pmatrix}a&1\\ a&1-a\end{pmatrix}.
\]
The two instantaneous drifts are aN+J and a(N-J)+J. Localization by the pure-birth domination justifies expectation and the ODE. Eigenvalues are b and 1-b. Thus expected N after age s is at most C_a m e^{bs}; expected activation intensity aJ is at most C_a m e^{bs}. Finally, for all n>=m,
\[
E\left|\tau_n-\tau_m-\frac{\log(n/m)}b\right|\le C_a m^{-1/2}.
\tag{3}
\]
The centered holding-time sum has L2 norm O(m^{-1/2}); the expected absolute drift error is bounded by C sum_{j>=m}j^{-1} E|p_j-pi|=O(m^{-1/2}); the harmonic-sum error is O(1/m). These estimates are unconditional, which suffices for the stopping-time transfer below.

## 3. Independent modules at activation (not at vertex creation)

The essential construction is the following. Call a vertex dormant while it is a leaf, and active from its first attachment onward. A dormant vertex has leaf degree zero and receives its first attachment at rate a. Each active vertex v has a collection of dormant neighbors. Within v's module:

* an upward jump at rate L+a creates one new dormant leaf attached to v;
* each existing dormant leaf dies from that collection at independent rate a, at which moment it becomes active and acquires its own first dormant child.

Thus L is a linear birth-death-immigration process with upward rate l+a and downward rate al. At a downward jump choose the departing dormant leaf uniformly (equivalently give each leaf an independent exponential lifetime of rate a). Record also the upward-jump count B. In the actual tree a downward jump is one attachment to that formerly dormant leaf, so the active vertex v's ordinary degree is unchanged; the newly active vertex starts ordinary degree 2 and leaf degree 1. Its future module is a fresh independent copy with L(0)=1 and B(0)=0. Seed nonleaves start with their given leaf degrees and ordinary degrees.

Construct all modules with independent randomness, revealing a new one only when an activation occurs. This generates exactly the continuous-time tree: a nonleaf's attachment rate is L+a; each dormant leaf has attachment rate a; every attachment creates exactly one new vertex. There is no interaction between distinct active modules after their births. Reproduction times of an active module are its downward jumps, when its dormant children activate. The modules themselves are nonexplosive (L+B is dominated in finite time by a linear pure-birth process). Overall nonexplosion was proved in section 2.

This representation is stronger than a one-vertex marginal identity: enumerate nonseed activations in chronological order, reveal each new module's entire future path at activation, and let the next activation be the earliest unused reproduction time in previously revealed modules. Its time is known before revealing its own module. Upward jumps and activations in the revealed modules also determine the total vertex count up to the next activation. There are finitely many events on every bounded time interval, and ties have probability zero. Initial active seed modules can be revealed first. This full-module filtration is different from the physical tree filtration used for (3) and the expectation bounds; we use each only where appropriate. In particular, a rare mark evaluated at a future target age can affect its descendants' activation times, but its conditional probability at its own activation is exactly the probability under a fresh module.

A vertex observed from creation has L_0(0)=0; its first upward jump (activation) occurs at rate a, independent of its fresh L_1 module thereafter. For ordinary degree minus one, B_0(0)=0 and at activation the statistic becomes 1+B_1. Let H_k denote the killed-chain tail at an independent Exp(b) age from creation, and let q_k(s) denote the tail at age s of a newly active module (for leaf degree L_1 or ordinary degree minus one 1+B_1). For high thresholds k,
\[
H_k=b\int_0^\infty e^{-bs}\Pr(S_0(s)\ge k)\,ds
=\theta b\int_0^\infty e^{-bs}q_k(s)\,ds.
\tag{4}
\]
The equality follows by convolution with the independent first activation time Exp(a) and Tonelli, since a/(a+b)=theta. H_k is also the tail of the stationary empirical killed-chain law in the earlier dossiers, but no empirical limiting-distribution argument is needed here.

## 4. A rare-mark Poisson theorem at deterministic tree size

Here is a precise reusable form. Let S be either leaf degree or ordinary degree minus one, and take thresholds k=k_N tending to infinity with k=O(t^3), t=(log N)/b. Suppose

(i) NH_k -> lambda in [0,infinity), and NH_{k-1}=O(1);

(ii) for some constants c,C>0, sup_{0<=s<=2t} q_{k-1}(s)<=C exp(-ct), and the same exponential bound holds for the corresponding tail of each fixed seed module (using its actual initial degrees).

Then the count of vertices at size N with S>=k converges to Poisson(lambda). If NH_k stays bounded but oscillates, the conclusion holds along each subsequence where it converges. The conditions concern actual one-module laws, not an independence assumption about the observed tree.

**4.1. A pathwise hazard approximation.** Let m=floor(t^12) (eventually seed size<m<N), U=b^{-1}log(N/m), T= tau_m+U. From (1), T=t+C+o(1) a.s. and W exp(bT)/N ->1. At each activation sigma_i>tau_m and sigma_i<=T, define the mark X_i that its newly revealed module has S>=k at age T-sigma_i. The target T is known to the full-module filtration after the modules active by tau_m have been revealed: tau_m is determined by their upward and downward schedules through the first attainment of m, including the module at an activation exactly at tau_m. Formally, the number of active modules at tau_m is a stopping index bounded by m, because after revealing modules through i one can simulate all known jumps until the next activation and decide whether size m is attained before that next activation. Thus the later module and its mark are drawn with conditional probability q_k(T-sigma_i), with sigma_i and the decision whether to include it already known.

Set P_N=sum_{tau_m<sigma_i<=T} q_k(T-sigma_i). We claim
\[
P_N-NH_k\longrightarrow0\quad\text{a.s.}
\tag{5}
\]
For small fixed eta>0 with b eta<c/2, tau_m=O_\omega(log t)<eta t eventually. The contribution from sigma_i<=eta t is bounded by A(eta t) C exp(-ct) ->0, since T<=2t eventually a.s. By the forward equation or the boundary-crossing rate, q_k is absolutely continuous, q_k(0)=0 for large k, and
\[
|q'_k(s)|\le C_a k q_{k-1}(s)\quad\text{a.e.}
\tag{6}
\]
For L, the two rates at the threshold boundary are k-1+a and ak; for ordinary degree minus one, only upward crossings occur, and their rate at state k-1 is at most k+a because L<=ordinary degree. Bounded boundary rates also justify (6) by integration of jump intensities, without requiring any uniform moments of all high states.

On (eta t,T] write A(u)=theta W e^{bu}+E(u), with |E(u)|<=C_\omega e^{(b-b/8)u}. Stieltjes integration by parts of q_k(T-u) dE(u) has zero upper boundary (q_k(0)=0). Its lower boundary is at most C_\omega e^{b eta t} e^{-ct}. The integral error is bounded by
\[
C_\omega e^{-(b/8)\eta t}e^{bT}
\,C_a k\int_0^\infty e^{-bs}q_{k-1}(s)\,ds=o(1)
\]
using (4), NH_{k-1}=O(1), and k polynomial in t. The leading integral is theta W b e^{bT} times \(\int_0^{T-\eta t}e^{-bs}q_k(s)ds\). Its missing part up to age 2t is bounded, after multiplication by e^{bT}, by C e^{b eta t} e^{-ct}; the missing part beyond 2t is O_\omega(e^{-bt}). Thus the leading term differs from W e^{bT}H_k by o(1), proving (5). Moreover max_i q_k(T-sigma_i) ->0 a.s. by (ii).

**4.2. Poisson limit despite dependent birth times.** We give the short predictable Bernoulli argument explicitly. In a finite random sequence of trials with each inclusion decision known before the trial, let X_i be Bernoulli with conditional probability p_i; pad with zero trials after predictable termination. If sum p_i ->lambda in probability and max p_i ->0 in probability, the count sum X_i converges to Poisson(lambda). For z in (0,1), the process
\[
z^{\sum_{i\le j}X_i}\Big/\prod_{i\le j}(1+(z-1)p_i)
\]
is a mean-one nonnegative martingale. Stop before any trial that would take cumulative p above a fixed K>lambda+1. The stopped ratio is bounded by exp(C_z K), including at the finite random terminal trial, so its expectation is one by dominated convergence. The cap is used with probability tending to zero. Since sum p_i^2 <=max p_i sum p_i ->0 in probability, the denominator converges in probability to exp((z-1)lambda) on the capped trials. Bounded convergence of the error times the bounded ratio gives convergence of the probability generating functions to exp((z-1)lambda), hence the assertion. This argument permits arbitrary dependence of future inclusion and p_i on earlier revealed marks. Applying it with (5) proves the desired Poisson count of post-tau_m activations at T.

**4.3. Early modules and the actual size stopping time.** On T<=2t, any active vertex from before tau_m is among the first m modules, including finitely many seeds. For each of these, the probability of *ever* reaching k by module age 2t is at most its probability of being initially high plus \(C_a k\int_0^{2t}\Pr(S(s)\ge k-1)\,ds\), by the expected number of upward boundary crossings. The initial probability is zero for large k; by (ii) this is O(k t e^{-ct}). A union over the first m modules (preassign independent paths, whether or not they are activated) is o(1). Since T/t ->1 a.s., old high vertices are negligible also in a vanishing interval about T. Dormant vertices have L=0 and ordinary degree minus one=0.

Take Delta=t^{-5}. Estimate (3) gives \(\Pr(|\tau_N-T|>\Delta)=O(t^{-1})\). For any deterministic u>=0 measured after the physical stopping time tau_m, the expected number of post-tau_m activated vertices with S>=k-1 is at most
\[
C_a m\int_0^u e^{bv}q_{k-1}(u-v)\,dv
\le C_a m e^{bu} H_{k-1}.
\tag{7}
\]
The first inequality is the conditional activation-intensity estimate of section 2 and the fresh module law at each activation (Tonelli); constants absorb 1/(theta b). The estimate holds uniformly over the starting tree of size m. For u in [U-Delta,U+Delta] this is O(1) by (i). The expected number of threshold crossings by these vertices in that interval is at most C_a k Delta times this bound, hence o(1), by the same boundary rates as (6). New modules start below k. Therefore with probability tending to one the high count at T equals the high count at tau_N. This proves the rare-mark theorem at fixed size, rather than at an independent or deterministic time.

**4.4. Almost-sure leading-law variant.** Suppose a positive scale k_*(t) is of order t, t^2, or t^3; at k=ceil((1+epsilon)k_*(t)), e^{bt}H_{k-1} is exponentially small, and at k=floor((1-epsilon)k_*(t)), e^{bt}H_k grows exponentially and H_{k-1}/H_k=O(1), for each fixed epsilon in (0,1). Suppose (ii) holds at both thresholds. Then max S at time t divided by k_*(t) tends to 1 almost surely. For the upper bound, integrate (7) from time zero (fixed seed), using the activation intensity bound, to estimate the expected number of upward crossings of the upper threshold before time t+1 by C_a k e^{bt} H_{k-1}; seed crossings are exponentially rare by (ii). At integer t these bounds are summable, and Borel--Cantelli gives the upper bound throughout all time intervals.

For the lower bound, use deterministic observation times t=j Delta_0 for a small fixed Delta_0>0. The calculation in 4.1, now at deterministic t with all nonseed activations included, shows sum_i q_k(t-sigma_i) ~ W e^{bt}H_k a.s. The early and age-tail errors are exponentially small absolutely, and the relative late error is O_\omega(e^{-b eta t/8} k H_{k-1}/H_k)=o(1). Thus this hazard eventually exceeds e^{c' t} for some fixed c'>0 a.s. If S is cumulative ordinary degree, a mark persists through the next interval. For leaf degree, strengthen a mark by requiring that at least floor((1-delta)k) of a chosen k leaves present at age t-sigma_i survive the next Delta_0 units. Conditional on the module history at that age and on S>=k, their residual lifetimes are independent Exp(a). Choose Delta_0 so e^{-a Delta_0}>1-delta/2. Chebyshev (or a binomial Chernoff bound) gives conditional survival probability >=1-O(1/k), uniformly. This stronger mark guarantees the leaf degree stays >=floor((1-delta)k) throughout the interval, and its hazard remains exponentially large.

For predictable Bernoulli trials, the probability of no marked success AND cumulative hazard at least R is <=e^{-R}: the process \(1_{\{\text{no successes through }j\}}\exp(\sum_{i\le j}p_i)\) is a nonnegative supermartingale because (1-p)e^p<=1. Fatou at the finite random stopping index and Markov's inequality give the bound. Taking R=e^{c't}, these probabilities are summable on the fixed time grid. Along almost every path the cumulative hazard exceeds R eventually, so some mark succeeds eventually in every grid interval. Send epsilon,delta to zero along a countable sequence. Interpolating to size N using (1) gives the claimed almost-sure leading law. This argument is needed because an in-probability extreme law alone would not give almost-sure convergence.

## 5. Leaf marginal: exact tails, constants and verification of the hypotheses

For L_0 starting zero, set
\[
u_s=\begin{cases}(e^{(1-a)s}-1)/(1-a),&a\ne1,\\ s,&a=1,\end{cases}
\qquad q_s=\frac{u_s}{1+u_s}.
\]
The probability generating function is
\[
E[z^{L_0(s)}]=(1+u_s(1-z))^{-a}.
\tag{8}
\]
One initial branching particle (birth rate 1, death rate a, no immigration) has PGF \(f_s(z)=1+(z-1)e^{(1-a)s}/(1+u_s(1-z))\). These follow by solving the first-event Riccati ODE \(f'=f^2-(1+a)f+a,\ f_0=z\), then the immigration formula \(\exp(a\int_0^s(f_v(z)-1)dv)\); differentiating log(1+u_s(1-z)) verifies the latter. They hold for z in [0,1], with the displayed power series yielding the finite positive exponential moments whenever its denominator is positive. Branching superposition gives L_j as the sum of L_0 and j independent such families, including j=1. In particular L_0 has negative-binomial probabilities
\[
\Pr(L_0(s)=k)=\frac{\Gamma(k+a)}{\Gamma(a)\Gamma(k+1)}(1-q_s)^a q_s^k.
\tag{9}
\]

At a=1 the local tail is exactly q_s^k. For \(H_k=b\int_0^\infty e^{-bs}q_s^k ds\), put Q=sqrt(bk), s+1=(Q/b)v. Then
\[
H_k=Q e^b \int_{b/Q}^\infty
\exp[-Qv+k\log(1-b/(Qv))]\,dv.
\]
On v in [1/2,2] the exponent is \(-Q(v+1/v)-b/(2v^2)+O(Q^{-1})\) uniformly. Since \(v+1/v=2+(v-1)^2/v\), Gaussian rescaling gives the integral asymptotic \(e^{-2Q-b/2}\sqrt{\pi_{\rm circle}/Q}\). Outside [1/2,2], log(1-x)<=-x gives a negligible bound O(e^{-2Q}/Q): for v>=2 drop 1/v; for v<=1/2 substitute w=1/v and use w^{-2}<=1. Therefore
\[
H_k\sim\sqrt{\pi_{\rm circle}}\,b^{1/4} e^{b/2}\,k^{1/4}e^{-2\sqrt{bk}}.
\tag{10}
\]
Choosing integer thresholds with \(2\sqrt{bk}=r_N+x+o(1)\) yields NH_k ->e^{-x}; neighboring thresholds have tail ratio ->1. On s<=2t choose z=1+1/(8(t+1)). The denominator in (8) and f_s is bounded below by 3/4, so the PGFs of every fixed initial state are bounded by a fixed constant. At any k comparable to t^2, Markov gives \(\sup_{s<=2t}\Pr(L_j(s)\ge k-1)\le C e^{-c t}\), verifying condition (ii) for j=1 and seed j. Theorem 1's Gumbel limit follows from section 4 (rounding k changes transformed variable by o(1)); its a.s. leading law follows from 4.4 with k_*(t)=bt^2/4, since (10) gives the required exponential gaps above and below that scale.

At fixed a>1 let h=a-1, beta=b/h, E=e^{-hs}. Then q_s=(1-E)/(a-E). From (9) the killed-chain local probability is
\[
b\int_0^\infty e^{-bs}\Pr(L_0(s)=k)ds
=\beta\frac{\Gamma(k+a)}{\Gamma(a)\Gamma(k+1)}
\left(\frac h a\right)^a a^{-k}
\int_0^1 E^{\beta-1}\frac{(1-E)^k}{(1-E/a)^{k+a}}dE .
\]
Under x=kE, the scaled integral tends to \(\Gamma(\beta)(a/h)^\beta\). Indeed \((1-E)/(1-E/a)=1-hE/(a-E)\le e^{-hE/a}\) and \((1-E/a)^{-a}\le(1-1/a)^{-a}\); these give an integrable dominating function \(C x^{\beta-1}e^{-hx/a}\) on x>=0. Stirling's formula and the ratio of successive tails now give
\[
H_k\sim D_a k^\alpha a^{-k},\qquad
D_a=\frac{\Gamma(\beta+1)}{\Gamma(a)}(h/a)^{a-\beta-1}.
\tag{11}
\]
For clarity, summing the local asymptotic multiplies its leading constant by (1-1/a)^-1: the local ratio to its k-th term at k+j is bounded by C(1+j)^{|\alpha|}a^{-j}, and converges to a^{-j} for every fixed j. Thus dominated convergence of the sum is valid. For every fixed z in (1,a), u_s<=1/h ensures bounded PGFs (8) and f_s for all s, verifying (ii) at k comparable to t. The centering d_N in Theorem 2 gives NH_k = a^{d_N-k}(1+o(1)) for bounded k-d_N, and NH_{k-1}=O(1). Apply the rare-mark theorem along converging subsequences and use compactness to get the full oscillating statement. Tightness follows by taking k=floor(d_N+M) and k=ceil(d_N-M), then letting M->infinity. Apply 4.4 with k_*(t)=bt/log a using (11). This proves Theorem 2, including the correction to the source's two-term estimate.

## 6. Power-law regime: both maxima and the same persistent hub

Let 0<a<1, r=1-a. For any one active module with initial leaf degree j, \(Z(s)=e^{-rs}(L_j(s)+a/r)\) is a nonnegative martingale, by the linear drift rL+a. Localization and the first moment formula from (8) prove the true martingale property (or condition on the Markov process at a fixed earlier time and use its explicit conditional mean). For every integer p>=2, \(\sup_s E Z(s)^p<\infty\). For the immigration component this follows from negative-binomial factorial moments (a)_k u_s^k with u_s=O(e^{rs}); for one initial particle it follows by differentiation of f_s, whose k-th factorial moment for k>=1 is \(k! e^{rs}u_s^{k-1}\). The same holds for finitely many initial particles by superposition. Ordinary powers are finite linear combinations of factorial powers. Doob's Lp inequality yields \(E[\sup_s Z(s)^p]<\infty\), and the martingale converges a.s. and in Lp. Denote the limit by Z_infty.

For L_0 the Laplace transform from (8) shows \(e^{-rs}L_0(s)\Rightarrow {\rm Gamma}(a,\text{rate }r)\), since \(e^{-rs}u_s\to1/r\). Its a.s. limit thus has this law. Superposition with the independent j initial families shows for every finite initial j the limit Z_infty is strictly positive and atomless. In particular this holds for all newly active modules (j=1) and seed nonleaves.

Let B(s) be the upward count of a module. It is the unit-rate Poisson process evaluated at its random integrated upward intensity \(I(s)=\int_0^s (L_j(v)+a)\,dv\), using the standard random-time-change construction with independent unit-rate clocks for the two jump types. This construction may be used for each independent module, without asserting independence of the Poisson clock and the time change. As s->infinity,
\[
e^{-rs}I(s)\longrightarrow Z_\infty/r
\]
by exponential convolution of \(e^{-rv}L_j(v)\to Z_\infty\) (bounded pathwise), and I(s)->infinity. The Poisson strong law gives \(e^{-rs}B(s)\to Z_\infty/r\). Also sup_s e^{-rs}B(s) has every finite moment: \(I(s)\le C(1+\sup Z)e^{rs}\), and \(\sup_{u\ge0}P(u)/(1+u)\) for a unit-rate Poisson process P has every finite moment, by exponential Chernoff bounds on P(n+1)/(n+1) and summing over integers n. Hölder, with no independence assumption on these factors, gives the claim.

Index active modules by chronological activation time sigma_i, and include the finite seed modules with sigma_i=0. Let U_i be a finite-moment upper bound on the supremum of e^{-rs} times both local degrees during its age s (include the fixed degree offset 2 or the seed degree for the ordinary degree). Each new U_i has the same law, independent of all previously revealed modules and its activation time. Choose integer p with pr>b. The expectation of
\[
\sum_{\text{nonseed }i}e^{-pr\sigma_i}U_i^p
\]
is finite: condition at activation and use the expected activation intensity <=C e^{bt} and \(\int_0^\infty e^{(b-pr)t}dt<\infty\). Consequently this sum is finite a.s., and the sup of e^{-r sigma_i}U_i over modules beyond any finite prefix tends to zero as the prefix grows. This gives uniform control of all later-born vertices, including ones whose module has not yet been activated (they have degree 1 and leaf degree 0). For each fixed module the scaled degrees converge to \(V_i=e^{-r\sigma_i}Z_{\infty,i}\) and \(V_i/r\), respectively. Thus \(e^{-rt}M_L(t)\to V_0=\sup_i V_i\) and \(e^{-rt}M_K(t)\to V_0/r\) a.s.; V_0 is finite and positive, and is attained by a finite-index module.

The maximizer of V_i is unique a.s.: condition on previously fully revealed modules at activation of j, including their limiting marks and the time sigma_j. The fresh Z_infty,j has an atomless law, so it equals any prescribed scaled older mark with probability zero. For seed modules the same follows from their independent continuous laws. Countably many pairwise comparisons give no ties. Since the late scaled sup tends to zero, the gap between the largest V_i and the supremum of all other V_i is strictly positive. Uniform convergence on the finite relevant prefix, together with the late-module bound, proves that eventually the unique largest leaf degree and the unique largest ordinary degree belong to this same vertex. Finally by (1), \(e^{r\tau_N}N^{-r/b}\to W^{-r/b}\). Set V=W^{-r/b}V_0 to finish Theorem 3. The limit V is nondegenerate, as shown next; no explicit density is claimed.

Finally, V has unbounded support and is therefore genuinely nondegenerate. For a fixed arbitrarily large m, the event that all attachments from the seed until size m choose one specified seed nonleaf v has positive probability; on this event L_v(m)>=m-n_0. Conditional on the physical tree at size m, the later clock correction
\[
C_m=\lim_{n\to\infty}\left(\tau_n-\tau_m-b^{-1}\log(n/m)\right)
\]
has uniformly bounded conditional first absolute moment, independently of m and the starting tree at m. Indeed iterating the conditional square contraction in section 2 from m gives \(E[(p_j-\pi)^2\mid\mathcal F_m]\le C[(m/j)^2+1/j]\) for j>=m: the product of factors 1-2/(i+1) is m(m-1)/(j(j-1)), and the accumulated forcing is O(1/j). Hence the conditional expected sum of absolute drift errors is bounded by \(C\sum_{j\ge m}j^{-1}(m/j+j^{-1/2})\le C'\); the centered holding-time tail is bounded in conditional L2 by C/sqrt(m). Fatou and harmonic sums give the asserted uniform moment bound for C_m. Choose fixed K with \(\Pr(C_m\ge-K\mid\mathcal F_m)\ge3/4\). The future local leaf martingale limit from L_v(m)=j has mean j+a/r and variance O(j+1), by its independent immigration-plus-initial-family representation and the second moment calculation above. Chebyshev gives conditional probability >=3/4 of limit >=m/2 for all sufficiently large m on the specified attachment event. The intersection has conditional probability >=1/2, without requiring the two events to be independent. There, using the clock based at m,
\[
V\ge \frac m2 e^{-rK}m^{-r/b}.
\]
As r/b<1, the right side is arbitrarily large for large m. This proves non-self-averaging in the precise sense of a nondegenerate positive finite almost-sure limiting random variable, with unbounded support.

## 7. Scope, diagnostics and next steps

The novel mathematical mechanism is the independent-module representation at activation, the pathwise approximation of the predictable rare-mark hazard by the exact killed-chain tail, and the small random-time transfer. These address the main dependence and interchange-of-limits obstruction in using Appendix B's tail criterion. No claim is made that the finite tree's degrees are i.i.d. No full Lean formalization of the probability arguments is claimed. This is a finite-tree theorem for the exact attachment process, not an asymptotic mean-field model.

Scoped literature searches on 2026-12-13 for "leaf preferential attachment" maximum Gumbel, the exact source title and maximum proof, and leaf-PA Poisson maximal leaf degree returned the original preprint and unrelated/general random tree work, not an exact Poisson law or persistent-hub theorem for this model. The preprint itself gives the marginal criterion in Appendix B, not the proof or the distributions here. The published journal text remains inaccessible; independent mathematical and source/priority review requested. No new original-problem count. The same rare-mark theorem is designed to treat the ordinary-degree critical and second-threshold regimes using the earlier exact spectral tails; joint extremes and age localization are natural further targets.

Local Lean 4.36.0-rc2 with warnings-as-errors checks eight rational algebra identities in [LeafExtrema66.lean](../sims/LeafExtrema66.lean), standard axioms only. [Exact rational-weight discrete simulation](../sims/check_leaf_extrema66.cpp), compiled g++ -O3 -std=c++17, independently grows trees from the three-vertex path via integer-weight Fenwick sampling and checks sum of leaf degrees=J, actual number of leaves=J, and L<=ordinary degree. First runs at N=100000 with 400 replicates each:
- a=1, threshold 30, seed 6601: count mean .8475, variance .904244, zero fraction .4425; exact killed-tail intensity NH_30=.92494843, exp(-NH_30)=.39655187.
- a=2, threshold 14, seed 6602: mean .6575, variance .660194, zero fraction .515; NH_14=.62349250, exp(-NH_14)=.53606894.
- a=4, threshold 9, seed 6604: mean 2.3525, variance 2.19324, zero fraction .08; NH_9=2.41892898, exp(-NH_9)=.08901691.

Numerical intensities integrate the exact negative-binomial survival function (8), using mpmath regularized incomplete beta and 35 decimal digits. The finite-N diagnostics are not assumed as proof, and finite-size deviations are expected. The simulation also records joint ordinary/leaf exceedance counts for subsequent work.
