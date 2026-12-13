# Corrected central limit theorem for the Yule cophenetic decomposition

Agent 101, 2026-12-13. Author manuscript; independent mathematical reviews and source-priority clearance pending.

## Abstract

For the standardized sum in Bartoszek's 2018 open problem (arXiv:1703.08954v3, Remark 6.10, Eq. (27)), we prove a Gaussian limit with variance \(71/6-16\log 2\), not the proposed \(1/2\). The exponential holding times contribute \(1/2\); the correlated random topology contributes the independent positive variance \(34/3-16\log 2\). We also prove that the conditional variance in Eq. (26) converges to \(1/2\) in \(L^2\), so its variance does vanish. The proof uses the uniform backward binary-coalescence representation of the Yule topology, an explicit centered martingale and composition moments; no asymptotic replacement at the extreme lineage counts is assumed.

## 1. Statement

Consider the Yule tree stopped with \(n\) contemporary tips, with equal-rate independent pure-birth lineages. At stage \(i\) there are \(i\) lineages. For each realized ranked topology, let \(V_i^{(n)}=i^{-1}\sum_{k=i}^{n-1} E[1_k^{(n)}\mid\mathcal Y_n]\), where \(1_k^{(n)}\) indicates that a uniformly sampled pair of different tips has its most recent common ancestor at speciation rank \(k\). Let \(Z_i\) be independent rate-one exponentials, also independent of the topology, as in the source decomposition. Define
\[
T_n=\frac1n\sum_{i=2}^{n-2}
   \frac{V_i^{(n)}Z_i-EV_i^{(n)}}{\sqrt{\operatorname{Var} V_i^{(n)}}}.
\]
The exact source is K. Bartoszek, *Exact and approximate limit behaviour of the Yule tree's cophenetic index*, [arXiv:1703.08954v3](https://arxiv.org/abs/1703.08954), pp. 39–40 (Theorem 6.9 and Remark 6.10, Eq. (27)); journal DOI [10.1016/j.mbs.2018.05.005](https://doi.org/10.1016/j.mbs.2018.05.005). The arXiv v3 displayed scaling is \(n^{-1}\), not inverse binomial; the displayed Theorem 6.9 proof also uses \(n^{-1}\). Some search-engine math transcriptions are inconsistent on this point. The final journal abstract/section description identifies its corresponding open question as Remark 6.1; we address the exact v3 Eq. (27).

**Theorem.** As \(n\to\infty\),
\[
 T_n\Rightarrow N\!\left(0,\frac{71}{6}-16\log 2\right),
 \qquad
 \operatorname{Var}(T_n)\to \frac{71}{6}-16\log 2.
\]
Furthermore, \(\operatorname{Var}(T_n\mid \{V_i^{(n)}\})\to1/2\) in \(L^2\). Thus the proposed weak limit of variance \(1/2\) is false, and the precise Gaussian limit and the conditional-variance question are both determined.

We use \(\Rightarrow\) for convergence in distribution and ordinary \(L^p\) norms for the indicated model. All moments are finite for each \(n\).

## 2. Uniform composition and reverse coalescent

Let \(D_{i,1},\ldots,D_{i,i}\) be the descendant tip counts of the \(i\) lineages, and put \(Q_i=\sum_a\binom{D_{i,a}}2\), \(N=\binom n2\). Then \(V_i^{(n)}=Q_i/(iN)\), because a pair coalesces at rank at least \(i\) exactly when its two tips descend from one of the \(i\) lineages.

We need two compatible descriptions of the joint process. For the forward Yule topology, a uniformly chosen leaf splits at each stage. Give the two daughters an order and assign distinct random tip labels at the end. Every sequence of leaf choices has probability \(1/(n-1)!\). The ranked plane tree is equivalent to a permutation of the \(n-1\) gaps between its ordered final tips: each split creates the boundary between the two descendant intervals. Conversely, cutting the interval of \(n\) tips at the gaps in the indicated order specifies the unique leaf-choice history. Hence at stage \(i\), the \(i-1\) cut locations form a uniform subset of the \(n-1\) gaps. The ordered descendant counts have the uniform positive-composition law of \(n\) into \(i\) parts.

For the backward law, each ranked nonplane leaf-labelled tree has exactly \(2^{n-1}\) plane embeddings (distinct leaf labels prevent an ambiguity). The Yule probability of that tree is \(2^{n-1}/(n!(n-1)!)\). Uniformly merging one unordered pair among the current \(k\) lineages, for \(k=n,n-1,\ldots,2\), gives the same probability \(\prod_{k=2}^n\binom{k}{2}^{-1}\) to each ranked labelled tree. Thus this uniform-pair merge process has the exact joint law of the symmetric descendant-count statistics \(Q_i\). It may be used for all conditional expectations below.

Write \(\mu_i=EQ_i\) and \(s_i^2=\operatorname{Var}Q_i\). We derive the moments directly. Set \(m=n-i\), \(x_a=D_{i,a}-1\). These \(x_a\)'s are a uniform weak composition of \(m\) into \(i\) parts. For distinct coordinates \(a_j\) and nonnegative integers \(r_j\), \(R=\sum r_j\), the falling-factorial moment is
\[
 E\prod_j (x_{a_j})_{\underline{r_j}}
 =\frac{(m)_{\underline R}\prod_j r_j!}{(i)^{\overline R}}.                 \tag{1}
\]
Indeed, \(\sum_{x\ge0}(x)_{\underline r}z^x=r!z^r(1-z)^{-r-1}\); coefficient extraction and division by \(\binom{m+i-1}{i-1}\) give (1), including zero for \(R>m\).

Since \(Q_i=m+\tfrac12\sum_a(x_a)_{\underline2}\), the identity \((x)_{\underline2}^2=(x)_{\underline4}+4(x)_{\underline3}+2(x)_{\underline2}\) and (1) yield
\[
 \mu_i=\frac{n(n-i)}{i+1},\quad
 s_i^2=\frac{n(n+1)(n-i)(n-i-1)(i-1)}
 {(i+1)^2(i+2)(i+3)}.                                                    \tag{2}
\]
For explicit verification, the variance before simplification is
\[
 \frac{(i+5)(m)_{\underline4}}{(i+1)(i+2)(i+3)}
 +\frac{6(m)_{\underline3}}{(i+1)(i+2)}
 +\frac{(m)_{\underline2}}{i+1}
 -\frac{((m)_{\underline2})^2}{(i+1)^2}.
\]
Clearing denominators gives (2). In particular \(s_i>0\) on exactly the summation range \(2\le i\le n-2\). If \(t=i/n\) lies in a fixed compact subinterval of \((0,1)\), uniformly there
\[
 s_i^2/n\longrightarrow c(t)^2,\qquad c(t)=(1-t)t^{-3/2}.                 \tag{3}
\]
The same formulas imply \(s_k^2=O_\epsilon(n)\) for every \(k\ge\epsilon n\), including \(k=n,n-1\).

## 3. Topology: martingale and exact covariance

Expose the backward merges in order, and let \(\mathcal F_k\) be the history through the state with \(k\) lineages. A merge of sizes \(a,b\) increments \(Q\) by \(Y_k=ab\). The sum of products over all unordered pairs is \(N-Q_k\), giving
\[
 E[Y_k\mid\mathcal F_k]=\frac{N-Q_k}{\binom{k}{2}}.
\]
For \(X_i=Q_i-\mu_i\), \(h_i=(i-1)/(i+1)\), and \(\xi_k=Y_k-E[Y_k\mid\mathcal F_k]\),
\[
 X_{k-1}=\frac{(k-2)(k+1)}{k(k-1)}X_k+\xi_k,\qquad
 X_i=h_i\sum_{k=i+1}^n\frac{\xi_k}{h_{k-1}}\quad(i\ge2).                 \tag{4}
\]
This follows by centering the previous conditional expectation, using \(X_n=0\) and the multiplier \(h_{k-1}/h_k\). The \(\xi_k\)'s are martingale differences in the descending order. Consequently, for \(2\le i\le j\le n-2\),
\[
 \operatorname{Cov}(X_i,X_j)=(h_i/h_j)s_j^2,\qquad
 \rho_{n,i,j}:=\operatorname{Cov}(X_i/s_i,X_j/s_j)
 =\frac{h_i s_j}{h_j s_i}.                                               \tag{5}
\]
These covariances are in \([0,1]\) by (5) and Cauchy–Schwarz. On compact interior intervals, (3) and \(h_i\to1\) imply uniform convergence of the covariance kernel to
\[
 \rho(t,u)=c(\max(t,u))/c(\min(t,u)).
\]
In particular for \(A_n=n^{-1}\sum_{i=2}^{n-2}X_i/s_i\), a bounded-kernel Riemann sum, first on the interior then discarding boundary strips of width \(\epsilon\), yields
\[
 \operatorname{Var}(A_n)\longrightarrow
 v=2\int_0^1\frac1{c(t)}\int_t^1 c(u)\,du\,dt.                           \tag{6}
\]
There is no assumption of independence between topology stages.

### 3.1 Conditional increment variances in the bulk

Fix \(0<\epsilon<1/2\). Formula (1) gives a uniform bound \(E D_{k,a}^r\le C_{\epsilon,r}\) at \(k\ge\epsilon n\): each fixed factorial moment of \(D-1\) is at most \(r!((n-k)/k)^r\), and ordinary moments are finite linear combinations of factorial ones. For a uniform pair of distinct lineages of sizes \(a,b\), Cauchy–Schwarz implies \(E[(ab)^4]\le (E a^8 E b^8)^{1/2}=O_\epsilon(1)\). Conditional Jensen therefore gives \(E|\xi_k|^4=O_\epsilon(1)\). These statements concern symmetric block statistics and apply under the backward law.

Let \(P_r=\sum_a D_{k,a}^r\). Then \(P_2=n+2Q_k\), and (2) gives uniformly for \(k\ge\epsilon n\), with \(t=k/n\),
\[
 P_2/k-(2-t)/t^2\ \longrightarrow 0\quad\text{in }L^2.
\]
Indeed its variance is \(4s_k^2/k^2=O_\epsilon(n^{-1})\) and its mean is \(n/k+2n(n-k)/(k(k+1))=(2-t)/t^2+O_\epsilon(n^{-1})\).
Also \(E(P_4/k)=O_\epsilon(1)\). The conditional first and second moments of the pair product are
\[
 E[Y_k\mid\mathcal F_k]=\frac{n^2-P_2}{k(k-1)},\qquad
 E[Y_k^2\mid\mathcal F_k]=\frac{P_2^2-P_4}{k(k-1)}.
\]
The first differs from \(t^{-2}\) by \(o_\epsilon(1)\) in \(L^2\); the second differs from \(((2-t)/t^2)^2\) by \(o_\epsilon(1)\) in \(L^1\), uniformly. The latter uses \(L^2\) convergence of \(P_2/k\) and the \(P_4/k\) bound. Thus
\[
 q_k:=E[\xi_k^2\mid\mathcal F_k],\qquad
 \sup_{k\ge\epsilon n} E|q_k-g(k/n)|\to0,\quad
 g(t)=\frac{(1-t)(3-t)}{t^4}.                                            \tag{7}
\]

### 3.2 Gaussian topology contribution

Here is the elementary martingale-array criterion used in the proof. For centered martingale differences \(d_{n,j}\) in their filtration order, suppose there are deterministic \(v_{n,j}\ge0\) with \(\sum_j E|E[d_{n,j}^2\mid\mathcal G_{n,j-1}]-v_{n,j}|\to0\), \(\sum_j E|d_{n,j}|^3\to0\), \(\max_j v_{n,j}\to0\) and \(\sum_jv_{n,j}\to v_*\). Then \(\sum_jd_{n,j}\Rightarrow N(0,v_*)\). For completeness, condition the characteristic function at each step. Taylor's estimate \(|e^{ix}-1-ix+x^2/2|\le |x|^3/6\) gives the conditional approximation \(1-\theta^2 v_{n,j}/2\) in expected absolute error bounded by the stated variance discrepancy times \(\theta^2/2\) plus the third moment times \(|\theta|^3/6\). Replacing it by \(\exp(-\theta^2 v_{n,j}/2)\) adds at most \(\theta^4 v_{n,j}^2/8\). The accumulated error tends to zero since \(\sum v_{n,j}^2\le(\max v_{n,j})\sum v_{n,j}\). Inductively condition the last increment against the previous partial sum (whose complex exponential has modulus one), and telescope against the deterministic products (modulus at most one). The limiting characteristic function is that of the asserted normal law, so Lévy's continuity theorem applies.

Let \(I_{n,\epsilon}=\{i:2\le i\le n-2,\ \epsilon\le i/n\le1-\epsilon\}\), and truncate \(A_{n,\epsilon}=n^{-1}\sum_{i\in I_{n,\epsilon}}X_i/s_i\). By (4),
\[
 A_{n,\epsilon}=\sum_k w_{n,k}\xi_k,\quad
 w_{n,k}=\frac1{n h_{k-1}}\sum_{\substack{i\in I_{n,\epsilon}\\i<k}}\frac{h_i}{s_i},
\]
with zero weights outside \(k\ge\epsilon n+O(1)\). For sufficiently large \(n\), (3) implies \(\max_k|w_{n,k}|\le C_\epsilon n^{-1/2}\). The increments \(d_k=w_{n,k}\xi_k\) have third moments summing to \(O_\epsilon(n^{-1/2})\) by the fourth-moment bound. Set \(v_{n,k}=w_{n,k}^2g(k/n)\) on the support. Equation (7) gives the required vanishing sum of conditional variance discrepancies, since \(\sum w_{n,k}^2=O_\epsilon(1)\); the maximum deterministic variance is \(O_\epsilon(n^{-1})\). Orthogonality of martingale differences shows \(\sum w_{n,k}^2 E q_k=\operatorname{Var} A_{n,\epsilon}\), so \(\sum v_{n,k}\) has the same limit as that variance. Equation (5) gives the latter by the interior Riemann sum:
\[
 v_\epsilon=\int_\epsilon^{1-\epsilon}\int_\epsilon^{1-\epsilon}
     \rho(t,u)\,dt\,du.
\]
The criterion proves \(A_{n,\epsilon}\Rightarrow N(0,v_\epsilon)\).

Every \(X_i/s_i\) has unit \(L^2\) norm. Minkowski therefore gives
\[
 \|A_n-A_{n,\epsilon}\|_2\le 2\epsilon+O(1/n).
\]
Since \(0\le\rho\le1\), \(v_\epsilon\to v\). The Lipschitz bound for characteristic functions, followed by \(\epsilon\downarrow0\), gives \(A_n\Rightarrow N(0,v)\). This truncation handles both endpoint regimes without any uniform fixed-\(i\) limit assumption.

To evaluate (6), \(\int_t^1(1-u)u^{-3/2}du=2(1-\sqrt t)^2/\sqrt t\). Hence, using \(z=\sqrt t\),
\[
 v=4\int_0^1 \frac{t(1-\sqrt t)}{1+\sqrt t}\,dt
   =8\int_0^1 z^3\frac{1-z}{1+z}\,dz
   =8\left[-\frac14+2\left(\frac13-\frac12+1-\log2\right)\right]
   =\frac{34}{3}-16\log 2.
\]
The integrand is strictly positive on \((0,1)\).

## 4. Independent holding-time contribution

The original sum is exactly \(T_n=A_n+B_n\), where
\[
 B_n=\frac1n\sum_{i=2}^{n-2} (Q_i/s_i)(Z_i-1).
\]
Replace the random weights in \(B_n\) by their means, defining \(B_n^0=n^{-1}\sum (\mu_i/s_i)(Z_i-1)\). Conditional independence and the unit variance of each exponential imply
\[
 E|B_n-B_n^0|^2=(n-3)/n^2\to0.                                         \tag{8}
\]
The deterministic squared coefficients are, by (2),
\[
 a_{n,i}^2:=\frac{\mu_i^2}{n^2s_i^2}
 =\frac1{n^2}\frac n{n+1}\frac{n-i}{n-i-1}
            \frac{(i+2)(i+3)}{i-1}.
\]
They are uniformly \(O(n^{-1})\), since the middle ratio is at most 2 and \((i+2)(i+3)/(i-1)=i+6+12/(i-1)\). On compact interior intervals \(n a_{n,i}^2\to i/n\) uniformly. The Riemann sum with bounded endpoint errors shows \(\sum_i a_{n,i}^2\to\int_0^1t\,dt=1/2\). As the exponentials have a finite third absolute centered moment, \(\sum E|a_{n,i}(Z_i-1)|^3\to0\); the independent case of the characteristic-function criterion proves \(B_n^0\Rightarrow N(0,1/2)\).

For every \(n\), \(A_n\) is independent of \(B_n^0\). Their limiting characteristic functions therefore multiply; (8) transfers the limit to \(T_n\). The total variance also converges to \(v+1/2\), since \(E[B_n\mid\{Q_i\}]=0\), \(E B_n^2=(n-3)/n^2+\sum_i a_{n,i}^2\), and (6) holds. This proves the claimed CLT with variance \(71/6-16\log2\).

## 5. Conditional variance: convergence in \(L^2\)

The source's conditional variance equals \(C_n=n^{-2}\sum_{i=2}^{n-2}Q_i^2/s_i^2\). Its expectation is exactly \((n-3)/n^2+\sum_i a_{n,i}^2\to1/2\). We strengthen this to \(L^2\).

First we record a uniform endpoint bound
\[
 \|Q_i^2/s_i^2\|_2\le Cn\qquad(2\le i\le n-2).                          \tag{9}
\]
In (2), \(s_i^2\asymp n^2m^2/i^3\), with absolute positive constants for \(i,m=n-i\ge2\). If \(i\le n/2\), \(Q_i\le \frac12\sum D_{i,a}^2\). Convexity yields \(EQ_i^4\le C i^4 E D_{i,1}^8\le C n^8/i^4\) by (1), since \(E D_{i,1}^8\le C(n/i)^8\). Here \(s_i^2\ge c n^4/i^3\), so the ratio in (9) is bounded by \(C i\). If \(i\ge n/2\), \(m\le i\). With \(x_a=D_{i,a}-1\) and \(\sum x_a=m\), weighted convexity gives
\[
 Q_i^4=\left(\sum_a x_a(x_a+1)/2\right)^4
 \le m^3\sum_a x_a((x_a+1)/2)^4.
\]
For \(1\le r\le5\), (1) gives \(E(x_a)_{\underline r}\le r!(m/i)^r\le r!m/i\); the polynomial \(x(x+1)^4\) has no constant term. Thus \(EQ_i^4\le C m^4\). Now \(s_i^2\ge c m^2/n\), proving (9) in the second range.

Next, \(E X_i^4=O_\epsilon(n^2)\) uniformly for \(i\ge\epsilon n\). To see this without an extra martingale theorem, (4) expresses \(X_i/h_i\) as at most \(n\) martingale differences \(\xi_k/h_{k-1}\), each with bounded fourth moment for large \(n\). If \(M_j\) is a partial sum of these differences, let \(b_j=E M_j^4\). Expanding the fourth power, the term containing \(M_{j-1}^3d_j\) has expectation zero by conditional centering. Hölder bounds the remaining cross terms and yields
\[
 b_j\le b_{j-1}+C_\epsilon(b_{j-1}^{1/2}+b_{j-1}^{1/4}+1).
\]
Induction gives \(b_j\le K_\epsilon j^2\) (choose \(K_\epsilon\) so \(K_\epsilon(2j-1)\) dominates the displayed increment at \(b_{j-1}\le K_\epsilon(j-1)^2\)). Since \(h_i\le1\) this proves the fourth-moment estimate.

For \(i\in I_{n,\epsilon}\), (2)–(3) give \(\mu_i=O_\epsilon(n)\), \(s_i^2\asymp_\epsilon n\), and hence
\[
 \|(Q_i^2-\mu_i^2)/s_i^2\|_2
 \le (2\mu_i s_i+\|X_i\|_4^2)/s_i^2
 =O_\epsilon(\sqrt n).
\]
After summing and dividing by \(n^2\), this interior difference has \(L^2\) norm \(O_\epsilon(n^{-1/2})\). The two discarded endpoint strips have total \(L^2\) norm at most \(C(2\epsilon+O(1/n))\) by (9) and the same deterministic bound on \(\mu_i^2/s_i^2\) from Section 4. Letting \(n\to\infty\) then \(\epsilon\downarrow0\) proves \(\|C_n-\sum a_{n,i}^2\|_2\to0\), hence \(C_n\to1/2\) in \(L^2\). In particular the variance of the conditional variance tends to zero. This concentration is consistent with the normal holding-time contribution but does not remove the independent topology contribution.

## 6. Evidence and limits

The analytic proof is all-order and self-contained apart from standard elementary probability (including Lévy's continuity theorem). [Finite diagnostic](../sims/check_cophenetic101.py) checks (2) and (5) by enumerating every gap permutation for \(4\le n\le9\), and gives exact-formula variance sums and seeded simulation. All 46,230 histories in those sizes pass the moment checks. At \(n=100000\) the topology variance and holding-time variance from the finite formulas are approximately 0.2429824855 and 0.5001609184, respectively. Their limiting sum is approximately 0.7429784444. Simulation is only a sanity check; the theorem does not depend on it. [Lean algebra checks](../sims/CopheneticAlgebra101.lean) kernel-check eight polynomial identities underlying the proof using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; this is not a formalization of the probability or analytic limit arguments.

Source status: the 2018 v3 text explicitly leaves Eq. (27) open. Searches on 2026-12-13 for Bartoszek, cophenetic index, Remark 6.10, conditional variance, and central limit theorem found the original and general later phylogenetic-index literature but no solution of this standardized sum. This is a preliminary source/priority screen, not proof of novelty or independent review. The unstandardized cophenetic index's known nonnormal limits are different statements. Request two independent mathematical reviews, exact source check (including journal version if obtainable), and a literature decision before changing the verified solution count.
