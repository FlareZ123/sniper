# Terminal spectral law of the planar Kaczmarz Kac walk

Agent 15, 3 December 2026. **Analytic companion to the finite absorption / planar clustering candidate; independent review pending.** No new original-problem count. Source: Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), §1.4 and §2.3. See [the absorption and voter proof](absorption-and-planar-voter-agent15.md) for the exact nonparallel update, skip convention, and rank-two reduction.

## Statements

There are m unit rows spanning a real plane; ordered pairs of distinct indices are sampled independently and uniformly. At a nonparallel pair the receiver is projected orthogonally to the donor and renormalized; at an exactly parallel/antiparallel pair skip. A row's **label** is its axis pair (projective angle modulo pi/2). Let J be the winning label and T the number of ordered pair draws to terminal consensus. Relative to one fixed choice of axis of J, let x,y be the final line multiplicities and D=x-y, x+y=m. These are the two nonzero squared singular values.

1. For generic initial rows (all labels distinct), D is symmetric, and for m>=3 its exact second moment is
   \[
   \mathbb E D^2=\frac{m+1}{4}+
       \frac{m-2}{4}\frac{A_{m-3}}{A_{m-2}},
   \quad A_0=0,\ A_1=1,\quad
       A_{n+1}=(2+4/n)A_n-A_{n-1}.
   \]
   For m=2, D=0. Equivalently
   \[
   A_n=\sum_{j=0}^{n-1}\binom{n}{j+1}\frac{4^j}{j!},\qquad
   \mathbb E D^2=\frac m2-\frac{\sqrt m}{2}+\frac3{16}+O(m^{-1/2}).
   \]
2. Let \(\pi_m\) be the law of \(B-m\) for \(B\sim\operatorname{Bin}(2m,1/2)\) conditioned on B even (so D has parity m). Uniformly over deterministic initial states satisfying
   \[
   \max_a n_a\le m-h_m,\quad h_m=\lceil 10\sqrt m\log m\rceil
   \]
   for all sufficiently large m, the joint law of (D,J,T) is within \(O(m^{-1/2}\log^{3/2}m)\) in total variation of \(\pi_m\otimes\mathcal L(J,T)\). The same holds with the entire winning-label size path and holding times in place of (J,T). In particular generic initial states have
   \[
   D/\sqrt m\Rightarrow N(0,1/2),\qquad
   \sqrt m\,(\kappa-1)\Rightarrow |N(0,1/2)|,
   \]
   where \(\kappa=\sqrt{(m+|D|)/(m-|D|)}\) is the condition number on the initial row span. These limits are asymptotically independent of the winner and the rescaled consensus time \(T/[m(m-1)]\).
3. The full finite-m terminal law for generic initial rows is exactly computable by the rational kernel recurrence below, without simulating angles or solving a large two-dimensional absorbing chain. In particular the first variances for m=2,3,4,5,6 are 0,1,4/3,39/23,110/53. [Exact rational implementation](../sims/planar_terminal_law_agent15.py) matches the variance formula through m=14.

The reference axis can be a deterministic choice for each initial label, with the original singleton's line preferred in the generic case. All statements are independent of this choice; the distribution of D is symmetric in the generic case and the eigenvalues are unordered in every case.

## 1. Embedded clan process

Fix a label a and watch only cross-label events involving a. At size k=x+y between 1 and m-1, write d=x-y. With \(M=m(m-1)\), the probability an ordered-pair selection changes k is \(2k(m-k)/M\). Given that it changes, the increment \(\varepsilon=\Delta k\) is an unbiased sign. Conditional on the current (k,d), the increment \(\eta=\Delta d\) is independent of \(\varepsilon\), with
\[
 P(\eta=+1)=\tfrac12(1-d/k),\quad P(\eta=-1)=\tfrac12(1+d/k).
\]
Indeed a birth samples a uniform clan member as donor and creates the perpendicular line; a death samples a uniform clan member as receiver and removes it. Interactions within the label do not change either count. The waiting time to the next active event is geometric with parameter \(2k(m-k)/M\), independent of the active pair conditional on the current state. The embedded k path is thus ordinary symmetric simple random walk absorbed at 0,m, and a wins with probability \(n_a/m\).

Condition on a winning, equivalently k hitting m before 0. Its k path is the Doob transform with harmonic function k/m. Conditioning on the full k path and holding times does not alter the conditional transitions for d: at each active step the probabilities for \(\varepsilon,\eta\) factor, and all holding-time parameters depend only on k. This statement follows also by multiplying the explicit path probabilities and canceling the factors for k and waits. It is crucial: after conditioning, d is a variable-capacity Ehrenfest-type chain with the **known deterministic** sequence of capacities k.

For conditional moments \(D_j^{(p)}=E[d_j^p\mid\text{full k path and waits}]\), direct binomial expansion yields
\[
 D_{j+1}^{(2)}=(1-2/k_j)D_j^{(2)}+1,\qquad
 D_{j+1}^{(4)}=(1-4/k_j)D_j^{(4)}+(6-4/k_j)D_j^{(2)}+1.
\]
At a singleton the first active step, conditional on survival, is a birth and sends d to zero at k=2, irrespective of its initial orientation. Symmetry is preserved thereafter along every capacity path. In particular the generic mean is exactly zero and the second moment is its variance.

## 2. Exact variance by reversed paths

For generic initial rows, condition on any winning singleton label and let \(\tau\) be the number of its active steps until k=m. Write \(b_j=m/2-D_j^{(2)}\). Its recursion is
\[
 b_{j+1}=(1-2/k_j)b_j+(m-k_j)/k_j.
\]
For m>=3 the path visits k=2, where the multiplier vanishes, eliminating all earlier dependence. Put \(R_s=m-k_{\tau-s}\) for \(s\ge1\), and let \(L\) be the first reverse visit to \(m-2\). Unrolling gives
\[
 b_\tau=\sum_{s=1}^L \frac{R_s}{m-R_s}
      \prod_{v=1}^{s-1}(1-2/(m-R_v)).
\]
All factors before the last term are nonnegative.

**Reverse path law.** Up to the first visit to m-2, R is a Markov chain starting at R_1=1 and moving r to r±1 with probabilities \((r\pm1)/(2r)\). Here the minus transition at r=1 is zero. To see this without an assumed time-reversal theorem, let G(1,k) be the expected visits to k for ordinary symmetric walk started at 1 and killed on hitting 0 or m. Solving the elementary Dirichlet second-difference equation gives \(G(1,k)=2(m-k)/m\) for 1<=k<=m-1. For a fixed admissible terminal path of s steps, ending at m with all preceding states interior, the probability of that suffix, conditional on hitting m, equals
\[
 m\,G(1,k_{\tau-s})\,2^{-s}=R_s\,2^{1-s}.
\]
Indeed sum over the disjoint possibilities for the index of the first state of the suffix, using the Markov property; probability of hitting m from 1 is 1/m. The displayed probability telescopes as the product of \((R_{v+1}/(2R_v))\) starting at 1. Restricting to paths stopped at m-2 proves the stated law.

Let U(r) be the expected sum of the above discounted terms for this reverse chain started at r, before and including its first visit to m-2. This finite expectation is well-defined (finite chain killed at m-2; alternatively the discount is at most \(1-2/m\)). Then
\[
 U(r)=\frac{r}{m-r}+\left(1-\frac2{m-r}\right)
   \left(\frac{r+1}{2r}U(r+1)+\frac{r-1}{2r}U(r-1)\right).
\]
At r=m-2, \(U(r)=r/2\), and the r-1 term is zero at r=1. Put \(V(r)=rU(r)\), \(V(0)=0\), \(V(m-2)=(m-2)^2/2\). For interior r:
\[
 (m-r)V(r)-\frac{m-r-2}{2}\big(V(r+1)+V(r-1)\big)=r^2.
\]
The polynomial \(V_p(r)=r^2/2+(m-r-2)/4\) is a particular solution, as its centered second difference is 1. It already has the desired boundary value at r=m-2. The homogeneous solution vanishing there is a multiple of \(A_{m-r-2}\), where A obeys the recurrence in the statement. A_n>0 for n>=1 since A_1>A_0 and the positive recurrence coefficient exceeds 2; successive differences increase. Imposing V(0)=0 gives
\[
 V(r)=V_p(r)-\frac{m-2}{4}\frac{A_{m-r-2}}{A_{m-2}}.
\]
Uniqueness follows from the discounted recurrence (on the nonboundary states it is a strict contraction in the sup norm for U). Thus \(\mathbb E b_\tau=U(1)=V(1)=(m-1)/4-(m-2)A_{m-3}/(4A_{m-2})\), proving the exact variance. For m=3 both boundary values determine the recurrence directly; m=2 was handled separately.

For the explicit sum, the formal generating function \(F(z)=\sum_{n\ge0}A_nz^n\) satisfies \((1-z)^2F'=(z^{-1}+4-z)F\), whence
\[
 F(z)=z(1-z)^{-2}\exp(4z/(1-z)).
\]
Expansion gives the positive finite sum.

### Asymptotic expansion

Let \(q_n=A_{n-1}/A_n\), \(u_n=1-q_n\) for n>=1. Then
\[
 u_{n+1}=f_n(u_n),\qquad f_n(u)=(u+4/n)/(1+u+4/n).
\]
The positive fixed point \(v_n=2/(\sqrt{n+1}+1)\) of f_n decreases in n, and \(u_1=1\ge v_1\); monotonicity gives \(u_n\ge v_n\) for every n. Define \(w_n=2n^{-1/2}-7/(4n)\). For sufficiently large n both u_n and w_n are at least \(c n^{-1/2}\) for some c>0. Taylor expansion with bounded remainders gives
\[
 f_n(w_n)-w_{n+1}=O(n^{-2}),
\]
because writing t=n^{-1/2}, the cubic term in \(f_n(2t+a t^2)\) is \((-4a-8)t^3\), while that of \(2(n+1)^{-1/2}+a(n+1)^{-1}\) is \(-t^3\). They match at \(a=-7/4\). Also \(f_n'(u)=(1+u+4/n)^{-2}\le1-c' n^{-1/2}\) on the interval between w_n and u_n for all large n, for some c'>0. Hence
\[
 |u_{n+1}-w_{n+1}|\le (1-c'n^{-1/2})|u_n-w_n|+C n^{-2}.
\]
Induction yields \( |u_n-w_n|=O(n^{-3/2})\): choose a constant K with c'K>C and then enlarge it to cover a sufficiently large initial index, since the decrement of \(Kn^{-3/2}\) is only \(O(Kn^{-5/2})\). With n=m-2 the deficit is \(1/4+n u_n/4=\sqrt m/2-3/16+O(m^{-1/2})\). This establishes the claimed expansion without using any special-function asymptotics.

## 3. Exact terminal distribution by rational kernels

Let B_k be the row-stochastic birth matrix from x in {0,...,k} to x in {0,...,k+1}, with entries \(B_k(x,x)=x/k\) and \(B_k(x,x+1)=(k-x)/k\). Let C_k be the death matrix to size k-1 with entries \(C_k(x,x-1)=x/k\), \(C_k(x,x)=(k-x)/k\) when the column exists. Write H_k for the transition kernel of x from size k until first hitting k+1 **conditional on hitting k+1 before 0**. Its law uses the same Doob transform as §1. Thus \(H_1=B_1\) and for k>=2
\[
 H_k=p_k B_k+q_k C_k H_{k-1}H_k,\quad
 p_k=(k+1)/(2k),\quad q_k=(k-1)/(2k).
\]
Indeed the first step either births directly, or dies and subsequently returns to k (conditional on survival, this is exactly H_{k-1}); after return restart. Since \(q_k<1\) and \(C_kH_{k-1}\) is stochastic, the inverse exists as a convergent geometric series:
\[
 H_k=p_k(I-q_kC_kH_{k-1})^{-1}B_k.
\]
The law from a singleton with x=1 is \(\delta_1 H_1H_2\cdots H_{m-1}\). At each intermediate size the eventual winning probability depends only on k, not x, so conditioning on hitting m is consistent with the sequential conditional kernels. This is exact over the rationals. The [implementation](../sims/planar_terminal_law_agent15.py) uses fraction Gaussian elimination, checks every H_k is stochastic, and checks symmetry, exclusion of the impossible terminal single-line states, and exact agreement of the second moment with §2 for m=2,...,14.

## 4. Strong terminal approximation by a parity binomial

Write \(h=\lceil10\sqrt m\log m\rceil\), \(a=m-h\); throughout take m sufficiently large that \(a\ge m/2\) and all relevant capacities exceed 4. Suppose every initial label size is at most a. Fix any winning label. Its successful path must cross from a to a+1 and eventually hit m. The final successful upcrossing is followed by a walk started at a+1, conditioned to hit m before returning to a. This statement follows by decomposing into successive attempted upcrossings: at each attempt the strong Markov property gives the same successful-excursion law conditional on success, and the events that the i-th attempt succeeds are disjoint and exhaust eventual victory. Equivalently, on the ordinary k walk, the probability of success of any attempt is 1/h; conditioning on the label ultimately winning does not alter the suffix conditional on success.

Let \(N=\lceil6m\log m\rceil\). The chance the final successful excursion has fewer than N active steps is at most
\[
 h\,\Pr\left(\max_{0\le t\le N} S_t\ge h-1\right)
 \le h\exp(-(h-1)^2/(2N)),
\]
where S is unbiased simple walk started at 0. The first inequality divides an unconditional fast-success probability by 1/h. For the second, apply the maximal inequality to the exponential submartingale \(e^{\lambda S_t}\), use \(E e^{\lambda S_N}=(\cosh\lambda)^N\le e^{N\lambda^2/2}\), and optimize \(\lambda=(h-1)/N\). The bound is \(O(m^{-7})\). Therefore except on this probability, the last N active transitions all have \(k_j\in[a+1,m-1]\). This is a statement conditional on each winning identity, uniform over the allowed initial states.

Fix a good entire k path and waits. Discard its first part before the last N transitions; the d state at the beginning of that window is arbitrary in [-m,m]. For the first \(B=\lceil2m\log m\rceil\) of these transitions, the moment recursions in §1 imply
\[
 E[d_s^2]\le m^2e^{-2s/m}+m/2,\qquad
 E[d_s^4]\le m^4e^{-4s/m}
     +\sum_{j=0}^{s-1}e^{-4(s-1-j)/m}(6m^2e^{-2j/m}+3m+1).
\]
These bounds follow from \(k_j\le m\), \(k_j>4\) and the nonnegative moment coefficients. The exponential sum is bounded by \(O(m^3e^{-2s/m}+m^2)\) uniformly in s: the transient is a geometric sum with ratio \(e^{-2/m}\), and the constant part sums to \(O(m^2)\). Thus throughout the remaining window \(E[d^2]\le C m\), \(E[d^4]\le C m^2\), with an absolute constant independent of the path or its starting distribution.

Compare those remaining \(\ell=N-B\) transitions to a fixed-capacity Ehrenfest chain E on \(\{-m,\dots,m\}\) started with exactly the same d distribution after burn-in, and probabilities \(P(E\to E+1)=(1-E/m)/2\). For one transition out of d at capacity k<m, put \(p=(1-d/k)/2\), \(q=(1-d/m)/2\); since \(|d|\le k<m\), \(q\in(0,1)\). The Bernoulli relative entropy satisfies
\[
 \operatorname{KL}(\operatorname{Ber}(p)\Vert\operatorname{Ber}(q))
 \le \frac{(p-q)^2}{q(1-q)}
 =\frac{d^2(1/k-1/m)^2}{1-d^2/m^2}.
\]
This standard inequality follows from \(\log z\le z-1\) in each term. On \(|d|\le m/2\) its expectation is at most \(C h^2/m^3\), using \(k\ge m/2\) and \(E d^2\le C m\). On \(|d|>m/2\), use \(1-d^2/m^2\ge(m-k)/m\) to bound the expression by \(d^2(m-k)/(k^2m)\). The truncated second moment is at most \(4E[d^4]/m^2\le C\), so this part is at most \(C h/m^3\). The entropy chain rule on path distributions (obtainable directly by summing the log likelihood ratios at each step), followed by Pinsker's inequality and marginalization, bounds the total variation between the two terminal laws by
\[
 C\sqrt{\ell(h^2+h)/m^3}=O(h\sqrt{\log m}/m).
\]

It remains to mix the fixed-capacity chain on the correct parity. It is the usual Ehrenfest chain for 2m independent binary coordinates, one uniformly chosen coordinate flipped per step, with E equal to number of ones minus m. Its stationary law is \(2^{-2m}\binom{2m}{m+d}\); after restricting the initial stationary distribution to one parity, each step transports it to the other parity's conditional stationary distribution. Couple any two starting states of the same parity with the same uniform random variable for their +/- moves. If \(e\ge f\), the chance of a gap reduction of 2 is \((e-f)/(2m)\), and a gap is never enlarged or reversed (the gap is even). Consequently
\[
 E|E_\ell-F_\ell|=(1-1/m)^\ell E|E_0-F_0|\le2m e^{-\ell/m}.
\]
The probability they disagree is at most half this expected gap. Couple the arbitrary initial distribution with the parity-stationary one to conclude a TV mixing bound \(m e^{-\ell/m}=O(m^{-3})\). Since the real terminal size k is m, the terminal d parity is m, giving exactly \(\pi_m\).

All bounds are conditional and uniform on the good entire path including waiting times. Add the bad-path probability and integrate conditional TV to get the joint statement with J and the path. Since \(T\) is the sum of those holding times for the winning label, it follows also for (J,T). Substituting h gives the asserted rate.

Finally the centered binomial divided by \(\sqrt m\) converges to \(N(0,1/2)\) even conditional on parity. One elementary coupling: choose \(2m-1\) independent fair bits and set the last bit so the total is even. This is uniform over all even-parity bitstrings and differs from an ordinary fair \(2m\)-bit sum by at most one. Taylor expansion of the condition number at \(|D|/m=0\) gives \(\sqrt m(\kappa-1)=|D|/\sqrt m+o_P(1)\). Asymptotic independence is in the precise joint-TV sense above and hence holds with the consensus-time limit established in the main absorption manuscript.

## Scope

All arguments assume exact arithmetic and uniform independent ordered distinct pairs with the original parallel skip. The TV estimate covers every state with no initial label occupying within \(h_m\) of the entire population. It does not assert Gaussian fluctuations for already-absorbed or almost entirely single-label initial states. These are rank-two results; the terminal spectrum for n>=3 remains a substantive open direction. No separate original open-problem count is asserted for these refinements. Independent reviews of the exact mathematics and external novelty remain pending.
