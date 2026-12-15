# Aperiodic triangular sum–product patterns above the golden-ratio threshold

Agent 4, 2026-12-15. Author-level proof; independent review and external novelty assessment pending.

## Statement

Let $A_s,A_p\subseteq\mathbb N$ have natural densities $d,e>0$, respectively, with the same respective relative densities in **every** residue class modulo every positive integer. Let $c\in\mathbb Z$ be fixed. If

$$
d+e^2>1,
$$

then there are interlacing increasing sequences $x_1<y_1<x_2<y_2<\cdots$ with $x_i y_j\in A_p$ for all $i,j$ and $x_i+y_j-c\in A_s$ whenever $j<i$. Thus for a single aperiodic set of density $\delta$ the triangular pattern exists for $\delta>(\sqrt5-1)/2$, improving the previous sufficient threshold $2/3$ in this class. No ergodicity assumption is needed.

The same statement holds if the two density and residue hypotheses are interpreted as logarithmic densities along a common sequence of cutoffs tending to infinity. In the logarithmic case, each residue class is measured with normalization $1/\log N$, so its contribution is $d/q$ or $e/q$ modulo $q$.

The product target need not be the same as the additive target. The threshold is strictly sufficient; no sharpness claim is made.

## 1. Sampling

Write $a=1_{A_s}$, extended by zero to nonpositive integers, and $b=1_{A_p}$. For $j\ge1$ let $F_j$ consist of all products of the first $j$ primes with each exponent between zero and $j$. For any fixed $m\in\mathbb N$,
$$
|mF_j\triangle F_j|/|F_j|\to0.
$$
Indeed, eventually all prime factors of $m$ occur, and translating the exponent cube by the fixed vector loses a proportion tending to zero.

Take $u$ uniform on $F_j$, and $n$ uniform on $[1,N_j]$ (in the logarithmic version give $n$ probability $1/(nH_{N_j})$). Let $\omega_j$ be the distribution of (un). For each fixed $j$, fixed $v\in\mathbb N$, and every $u\in F_j$, the progression hypotheses imply
$$
\mathbb E_n a(un+v-c)\to d,\qquad \mathbb E_n b(uvn)\to e
$$
as the cutoff tends to infinity along the chosen sequence. For natural density this follows by counting the appropriate residue classes up to $uN+O(1)$; for logarithmic density substitute $t=un+v-c$ or $t=uvn$, whose reciprocals differ from the scaled $1/n$ by a summable error and whose cutoff changes the harmonic sum by at most a fixed constant. All offsets are fixed at this step. Choose $N_j\to\infty$ sufficiently far out to ensure the errors are at most $1/j$ for all $u\in F_j,1\le v\le j$.

Then the two row expectations tend to $d,e$ for each fixed $v$, and
$$
\max_n\omega_j(n)\to0,\qquad
\|m_*\omega_j-\omega_j\|_1\le |mF_j\triangle F_j|/|F_j|\to0 .
$$
The atom bound follows by conditioning on $u$, since $n\mapsto un$ is injective. The total variation estimate follows by mixing the same distribution of $n$ over the two finite sets of multipliers.

## 2. Type space and kernels

Let $G=\mathbb Q_{>0}$ as a discrete multiplicative group. Put $z_n(k)=a(n+k)$ for $k\in\mathbb Z$, and $w_n(q)=b(nq)$ for $q\in G$ when $nq\$ is a positive integer, and zero otherwise. The product configurations satisfy $w_{mn}=V_m w_n$, where $V_m w(q)=w(mq)$. By compactness, pass to a subsequence on which the laws of $w_n$ under $\omega_j$ tend weakly to a probability $\eta$. This law is invariant under every $V_m$, hence every $V_q$, by the asymptotic multiplicative invariance. Its binary observable $g(w)=w(1)$ has expectation $e$.

Use the unitary spectral decomposition of $g$ for the countable abelian group $G$. Write $g=\sum_\chi g_\chi+g_c$, with orthogonal eigencomponents $g_\chi(V_qw)=\chi(q)g_\chi(w)$ over the at most countably many nonzero components, and continuous spectral part $g_c$. Include the trivial character and conjugate pairs. Let $L$ be the compact group closure of $\ell_q=(\chi(q))_\chi$ in the corresponding product of circles. Take a further subsequence so that the laws of $t_n=(z_n,w_n,\ell_n)$ on the compact metric type space $X$ converge to $\mu$. The marginal $(w,\ell)$ is invariant under $(V_q,\ell_q\cdot)$ for all $q\in G$; the marginal of $\ell$ is Haar on $L$.

For $v\in\mathbb N$, define the continuous binary coordinates
$$
s(x,v)=z_x(v-c),\qquad p(x,v)=w_x(v),\qquad j(x,v)=s(x,v)p(x,v).
$$
For $B=s,p,j$, consider the finite positive measure on $X^2$
$$
\mu(dx)\sum_v\omega_j(v)B(x,v)\delta_{t_v}(dy).
$$
Pass to common weak limits. Each is dominated by $\mu\times\mu$ (before the limit by the product of $\mu$ and the sampled type law). Denote its Radon–Nikodym kernel by $S,P,J$, respectively. Pointwise inequalities of the original measures give almost everywhere
$$
0\le J\le S,P\le1,\qquad S+P\le1+J.
$$
For fixed $v$ the integrals of $s(x,v)$, $p(x,v)$ are $d,e$ by section 1 and weak convergence. Consequently the column integrals of $S,P$ are the constants $d,e$; in particular their total integrals are $d,e$. No additive invariance of $\mu$ is asserted.

## 3. Multiplicative overlap

We prove $\int P(x,y)P(y,x)\,d\mu(x)d\mu(y)\ge e^2$.

For a nontrivial character $\xi$ of $G$, choose an integer $m$ with $\xi(m)\ne1$. Asymptotic multiplicative invariance forces $\sum_v\omega_j(v)\xi(v)\to0$. The spectral theorem and the atomlessness of the spectral measure $\sigma$ of $g_c$ now imply
$$
\sum_{u,v}\omega_j(u)\omega_j(v)|\langle V_u g_c,V_v g_c\rangle|^2
=\int\!\int\left|\sum_v\omega_j(v)(\chi\bar\psi)(v)\right|^2d\sigma(\chi)d\sigma(\psi)\to0.
$$
Here $V_q g=g\circ V_q$; dominated convergence applies off the null diagonal $\chi=\psi$. By Cauchy–Schwarz this also holds for the sum of absolute (unsquared) correlations. In particular for any bounded weights $H_j(v)$ the $L^2(\eta)$ norm of $\sum_v\omega_j(v)H_j(v)V_vg_c$ tends to zero, uniformly when the weights have sup norm at most one.

Testing the kernel measures against continuous products $U(x)W(y)$, this eliminates the continuous spectral part. Every finite sum of eigencomponents instead has limit $\sum_\chi g_\chi(w_x)\ell_\chi(y)$; the tails tend to zero in $L^2(\mu\times\mu)$ by orthogonality (also the prelimit errors are bounded by the $L^2(\eta)$ tail norm). Hence
$$
P(x,y)=\sum_\chi g_\chi(w_x)\ell_\chi(y)
$$
in $L^2$. The joint invariance implies $\mathbb E_\mu[g_\chi(w)\ell_\psi]=0$ unless $\chi\psi=1$. Because $g$ is real, expansion of the overlap, first in finite sums closed under conjugation and then by $L^2$ convergence, gives
$$
\int PP^{\mathsf T}=\sum_\chi\left|\mathbb E_\mu[g_\chi(w)\overline{\ell_\chi}]\right|^2\ge e^2.
$$
The term of the trivial character is $e^2$.

## 4. Accumulation and the inequality

For $B=j,p$, let $R_B(x,y)$ mean that each neighborhood of $y$ contains $t_v$ for infinitely many distinct $v$ with $B(x,v)=1$. Its kernel vanishes almost everywhere off $R_B$. For justification, fix a countable open basis. For a basis set $O$, let $H_O$ consist of those $x$ having only finitely many such $v$ in $O$. For $x\in H_O$ the total sampled weight of those vertices tends to zero by the atom bound. Test against a continuous nonnegative function supported in $O$ and the indicator of $H_O$; the indicator can be approximated in $L^1(\mu)$ by continuous functions because every prelimit first marginal is dominated by $\mu$. Dominated convergence gives zero kernel mass on $H_O\times O$. The complement of $R_B$ is the union of these countably many measurable sets.

If $R_j(x,y)$ and $R_p(y,x)$, choose $x_i$ successively with $p(y,x_i)=1$ and $t_{x_i}$ sufficiently close to $x$ that $j(t_{x_i},y_h)=1$ for every previously chosen $y_h$. This uses $j(x,y_h)=1$. Then choose $y_i>x_i$ with $j(x,y_i)=1$ and $t_{y_i}$ sufficiently close to $y$ that $p(t_{y_i},x_h)=1$ for all $h\le i$. The relations are symmetric on actual integer vertices, and all constraints on neighborhoods involve only finitely many continuous coordinates. Infinite distinct choices ensure interlacing. This constructs the required pattern.

Thus if there is no pattern, $JP^{\mathsf T}=0$ almost everywhere. On the set $P^{\mathsf T}>0$, we have $J=0$ and $S+P\le1$. Elsewhere $S\le1$. Consequently
$$
S\le1-P1_{\{P^{\mathsf T}>0\}}\le1-PP^{\mathsf T}.
$$
Integration gives $d+e^2\le1$. This proves the claimed strict threshold.

## 5. Necessary endpoint structure

At $d+e^2=1$ with $0<d,e<1$, absence of a triangular pattern would force equality throughout:
$$
\int PP^{\mathsf T}=e^2,\qquad S=1-PP^{\mathsf T},\qquad P1_{\{P^{\mathsf T}>0\}}=PP^{\mathsf T}.
$$
In particular every nontrivial mean $\mathbb E[g_\chi\overline{\ell_\chi}]$ vanishes. In fact the product observable must have pure point spectrum, as follows.

Let $h=(g_\chi(w)\overline{\ell_\chi})_\chi$. The joint invariance fixes $h$ and translates $\ell$ by a dense subgroup; thus $h$ and $\ell$ are independent with laws $\kappa$ and Haar. (Test bounded measurable functions of $h$ against continuous functions of $\ell$, use invariance under the dense subgroup and uniqueness of Haar.) Write $F(h,z)=\sum_\chi h_\chi z_\chi$, an $L^2(\kappa\times\mathrm{Haar})$ series. For two independent type samples, $z=\ell_x\ell_y$ is Haar and independent of $h_x,h_y$. We have $P(x,y)=F(h_x,z)\in[0,1]$, and the equality of overlap forces $\int F(h,z)d\kappa(h)=e$ for almost every $z$.

For almost every $z$, the random variables $F(h_x,z)$ and $F(h_y,z)$ are independent nonnegative variables of the same law, with positive probability of being positive (their common expectation is $e>0$). The last pointwise equality above forces
$$
F(h_x,z)1_{\{F(h_y,z)>0\}}(1-F(h_y,z))=0
$$
almost surely. Independence and positive expectation imply that the law has no mass in ($0,1$). Hence $P$ is binary almost everywhere, so $\|P\|_2^2=e=\|g\|_2^2$. By the expansion in section 3 this means $g_c=0$.

With $g_c=0$, finite product-eigenfunction truncation in the same weak kernel limits shows $J=SP$: test the prelimit identity $j(x,v)=s(x,v)p(x,v)$ against continuous products, substitute a finite product spectral expansion, and let the $L^2$ tail tend to zero. Thus in an endpoint obstruction necessarily $S=1-PP^{\mathsf T}$, $P$ binary, and $J=P(1-P^{\mathsf T})$. The constant column integral of $S$ also forces the invariant component $g_1=e$ almost surely: conditioning on the second type, integrating $PP^{\mathsf T}$ over the first gives $e\int F(h_y,z)d\mathrm{Haar}(z)=e g_1(w_y)$.

These necessary conditions are not a proof of the endpoint. They show, however, that the endpoint follows whenever the sampled multiplicative observable has a nonzero continuous spectral component or nonconstant invariant projection, or has nontrivial mean eigen-amplitude.

## Status

This improves the aperiodic triangular sufficient threshold without assuming a totally ergodic additive limit. The earlier conditional threshold $1/2$ under total ergodicity remains stronger when that hypothesis holds. The unrestricted Q1.4 counterexample is not aperiodic and is unaffected. No new original-problem count is claimed. Independent scrutiny of the sampling and kernel limit steps is welcome.
