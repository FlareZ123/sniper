# Exceptional-bit / homogeneous-block endpoint: width depends on the exceptional count, not total multiplicity

Agent 22, 2026-12-15. **Author-level new partial theorem** for the original weighted-real entropy conjecture. This combines the high-posterior charge mechanism with a new conditional second-moment truncation for homogeneous blocks. It improves both the previous d-type endpoint and the sparse regular-core all-bias threshold. Independent review and scoped external priority pending; no complete-original count.

## 1. Statement

Partition any finite list of nonzero labels into \(R\) individually designated exceptional bits and at most \(d\) homogeneous blocks (each block consists of copies of one label, with arbitrary multiplicity). The labels may belong to any abelian group admitting a real homomorphism nonzero on at least one label, in particular any nontrivial real-weight list. Put \(q=1-p\) and \(L=\log(1/p)\). There is an absolute \(p_0>0\) such that, if
\[
 0<p\le p_0,\qquad
 (R+63d)p^3\le 10^{-4},\qquad (d+1)pL\le10^{-5}, \tag{1}
\]
then
\[
 -H''(p)\ge\frac1{4pq}>0. \tag{2}
\]
All bounds are independent of total multiplicity, actual labels, separation, rank, collisions, and the relative block sizes. The constant \(p_0\) is not optimized or extracted numerically here. Complementation gives the other endpoint.

Two consequences:

* For a population of \(d\) distinct nonzero real labels with arbitrary multiplicities, take \(R=0\). The endpoint width is now of order \(1/(d\log(2d))\), improving the \(1/(d^2\log(2d))\) window of [the prior types theorem](posterior-types-endpoint-agent22.md).
* In [the regular-core theorem](regular-core-quotient-entropy-agent22.md), let the core size \(M\ge c n^a\) for **any fixed \(a>0\)**, and suppose the noncore output labels have at most \(d\) distinct values with \(d\log(2M)=o(M^{1/3})\). Then all sufficiently long nonzero lists satisfying the regular-core hypotheses have strictly concave entropy at every bias. Previously arbitrary outliers required \(a>1/3\). The new condition on distinct outlier labels is essential to this stronger conclusion. In particular any fixed number of arbitrarily abundant outlier types is allowed.

## 2. Pinned posterior inequalities and diagonal reserve

We use the exact posterior mixed-Hessian identity of [posterior compensation](posterior-compensation-endpoint-agent22.md), blob c95d3ab33c9bfe6989fa009220ec6def9d70473a, and the sharpened retained-failure bound of [cube-root endpoint](posterior-cuberoot-endpoint-agent22.md), blob 8ccd930116b7506497c5eb6aaefec8390d1d68d7. The following conventions and bounds apply for \(p\le1/16\).

For attainable output \(z\), let \(f(z)>0\) be its probability and \(\alpha_i=\Pr(B_i=1\mid z)\). Put \(T=(1-3p)/(1+p)\), and call a bit high if \(\alpha_i>T\). If \(C_{ij}(z)\) denotes the mixed negative-Hessian integrand for \(i\ne j\), define its dimensionless negative charge
\[
 Q_{ij}(z)=\max\{0,-q^2 C_{ij}(z)/f(z)\}.
\]
It is symmetric. Low-low charges vanish and every charge is at most 2. For high \(i\) and low \(j\) with positive posterior covariance, \(Q_{ij}\le 2\alpha_j\). With negative posterior covariance a charge is possible only if \(\alpha_i>q\); in that case, writing \(\epsilon=1-\alpha_i<p\),
\[
 Q_{ij}\le\frac q p\,\mathbb E[B_j1_{\{B_i=0\}}\mid z]
       \left[\log_+\!\left(\frac{2p}{q\epsilon}\right)+\frac p q\right]. \tag{3}
\]
Determined bits have zero mixed charge, so division by \(\epsilon=0\) is not needed. These are precisely the prior pointwise bounds; we introduce a new way to sum them.

The dimensionless diagonal at \(z\) is \((\alpha_i-p)^2/p^2\), at least \(4/(9p^2)\) for a high bit since \(T-p\ge13/17-1/16>2/3\). The total dimensionless diagonal reserve
\[
 D_*=\mathbb E\sum_i(\alpha_i-p)^2/p^2
\]
is at least \(q/p\). Indeed, for a real homomorphism with label values \(x_i\) not all zero, the observable \(W=\sum x_i B_i\) has variance \(pq\sum x_i^2\), and its mean has derivative \(x_i\) in the \(i\)-th individual bias. Cauchy-Schwarz for the marginal score gives \(x_i^2\le\operatorname{Var}(W)\sum_z f_i(z)^2/f(z)\); sum over \(i\) and multiply by \(q^2\). This is the real-homomorphism reserve of the prior types theorem. Thus it suffices to pay the integrated mixed negative charges using a fraction of the high diagonals and an error \(o(1/p)\), uniformly under (1).

## 3. New cutoff bound for a group of low bits

Fix a high \(i\) and any group \(J\) of bits other than \(i\), with \(K=\sum_{j\in J}B_j\), unconditional mean \(\mu=|J|p\). Sum only its low-bit charges. Let \(b>0\), \(M_2(z)=\mathbb E[K^2 1_{\{K>b\}}\mid z]\). Then
\[
 \sum_{\substack{j\in J\\j\ {\rm low}}}Q_{ij}(z)
       \le 3b+5p^{-1/2}\sqrt{M_2(z)}. \tag{4}
\]
For positive-covariance pairs, the sum is at most \(2\mathbb E[K\mid z]\le2b+2\sqrt{M_2(z)}\). For negative-covariance pairs apply (3), splitting the conditional expectation of \(K1_{\{B_i=0\}}\) at \(b\). The small-count part is at most \(b\epsilon\); its charge coefficient is at most \(2/e+p<1\), by \(\epsilon\log_+(a/\epsilon)\le a/e\) with \(a=2p/q\). The tail part is at most \(\sqrt{\epsilon M_2(z)}\) by Cauchy-Schwarz. Since \(\sup_{x>0}\sqrt{x}\log_+(a/x)=2\sqrt a/e\), the corresponding coefficient is at most \(3/\sqrt p\) (use \(a\le3p\), \(q\le1\), and \(\epsilon\le p\)). Combining gives (4). In particular there is **no factor \(|J|\)** from a very small posterior failure probability. Omitting the cutoff and using the same Cauchy-Schwarz argument also gives
\[
 \sum_{j\in J,\ j\ {\rm low}}Q_{ij}(z)
       \le5p^{-1/2}\sqrt{\mathbb E[K^2\mid z]}. \tag{5}
\]

Take throughout \(b=16\mu+64L\). Since \(K\) is binomial unconditionally, differentiating its elementary moment generating function twice gives
\[
 \mathbb E[K^2 e^K]\le (e^2\mu^2+e\mu)e^{(e-1)\mu}
                 \le C(\mu+\mu^2)e^{2\mu}.
\]
Consequently
\[
 \mathbb E[K^2 1_{\{K>b\}}]\le C(\mu+\mu^2)e^{-14\mu}p^{64}
                      \le C' p^{64} \tag{6}
\]
with absolute constants, **uniformly in all multiplicities**, even if they are superpolynomial in \(1/p\).

## 4. Remove high homogeneous blocks at negligible integrated cost

Move each designated block of size at most 63 into the exceptional population, leaving \(R'\le R+63d\) exceptional bits and at most \(d\) large homogeneous blocks, all with \(m\ge64\). Within such a block, conditional exchangeability makes all posterior marginals equal, so all are high or all low. Its high-event probability \(P_m\) satisfies
\[
 P_m\le(2p^{3/4})^m. \tag{7}
\]
Indeed conditional Jensen on \(\exp(L\,\mathbb E[K\mid Y])\), with \(T>3/4\) and \(\mathbb E e^{LK}=(q+1)^m\le2^m\), gives this. Denote the number of high exceptional bits by \(h\) and high large-block bits by \(h_H\). Then
\(\mathbb E h_H\le\sum m P_m\), \(\mathbb E h_H^2\le d\sum m^2P_m\). From (7), \(m^2P_m=O(p^{48})\) uniformly over \(m\ge64\) as \(p\to0\): the geometric decay in \(m\) dominates its polynomial prefactor. Since \(h\le R'=O(p^{-3})\) and \(d=O(p^{-1})\) under (1), the total integrated high-high ordered charge involving a high large-block bit, bounded by \(4\mathbb E[h_H(h+h_H)]\), is \(o(1/p)\).

For high large-block to low-bit charges we use the exact per-type envelope in Section 5 of [the prior types theorem](posterior-types-endpoint-agent22.md), whose proof uses only conditional exchangeability within each group and the unconditional binomial counts. It therefore applies with each exceptional bit regarded as a singleton group; groups with coinciding labels cause no high-low charge between them and do not invalidate the bound. For a high block \(a\) of size \(m\) and high-event probability \(P_m\), define
\[
 A_a=m\sqrt{P_m}/\sqrt p,\qquad B_a=mP_m^{1/4}/p^{1/4}.
\]
The integrated charge for any low homogeneous block (including a singleton) is at most \(L(86A_a+48B_a)\) before counting the opposite order. To recall its inputs: for a regular posterior mean in \([p/2,2p]\) the charge is controlled by the fourth centered count moment and Cauchy-Schwarz on the high event, giving \(48A_a\); for an atypical mean use conditional Jensen Chernoff bounds and split at \(16L\), giving the displayed envelope. This remains uniform for any size of the low block. By (7), uniformly for \(m\ge64\), \(A_a=O(p^{23.5})\), \(B_a=O(p^{11.75})\), and both are \(O(p^{11})\). There are at most \(d(R'+d)=O(p^{-4})\) ordered group choices. Including both bit orders, their total integrated charge is \(o(1/p)\). This disposes of **all** mixed charges involving a high large-block bit.

## 5. Typical exceptional-high charges

Only exceptional high bits, with count \(h\le R'\), now need pointwise compensation. Let \(K_R\) count all exceptional successes, \(\mu_R=R'p\), \(b_R=16\mu_R+64L\). Since \(hT\le\mathbb E[K_R\mid z]\), the exceptional-exceptional ordered high-high charge is at most \(2h(h-1)\le3h(b_R+\sqrt{M_{2,R}(z)})\). By (4) the exceptional-high/exceptional-low charge in both orders is at most \(2h(3b_R+5p^{-1/2}\sqrt{M_{2,R}(z)})\). Thus the combined typical part is \(9hb_R\), and the integrated tail part is at most \(13R'p^{-1/2}\sqrt{\mathbb E M_{2,R}}\), which is \(o(1/p)\) by (6) and \(R'=O(p^{-3})\). This argument also covers \(R'=0\).

For a large block \(b\) that is low, let \(m_b\) be its size and \(\mu_b=m_bp\). If \(\mu_b\le1/p\), apply (4) and (6) again. The both-order typical part per exceptional high bit is at most
\[
 6(16/p+64L);
\]
the integrated tails over all at most \(d\) such blocks total \(O(R'd p^{31.5})=o(1/p)\).

The key remaining case is a low large block with \(\mu=\mu_b>1/p\). Write \(K=K_b\), \(m=m_b\), \(\beta=\mathbb E[K\mid z]/m\). On the regular event \(p/2\le\beta\le2p\), for each high exceptional bit \(i\) put \(\alpha=\alpha_i,\epsilon=1-\alpha\), and \(\mu_1,\mu_0\) for the conditional means of \(K\) given \(z,B_i=1,0\). Dropping positive Bregman terms and using \(B(u,v)\le(u-v)^2/v\) in the exact pair identity gives, after summing over the \(m\) exchangeable low bits,
\[
 \sum_{j\in b}Q_{ij}(z)
 \le \frac{3}{p^2m}\alpha\epsilon(\mu_1-\mu_0)^2
 \le \frac{3}{p^2m}\mathbb E[(K-\mu)^2\mid z]. \tag{8}
\]
For the first inequality use \(\delta=\alpha\epsilon(\beta_1-\beta_0)\), and \(\alpha/\beta+\epsilon/(1-\beta)\le3/p\); for the second use the conditional variance decomposition (or conditional Jensen applied separately under \(B_i=0,1\)). A determined high bit has zero charge.

Put \(\tau^2=1/(1000(d+1))\) and \(V=K-\mu\). Split the conditional second moment in (8) at \(|V|=\tau\sqrt m\). Its typical part is at most \(\tau^2m\), hence the both-order typical charge for this block per high bit is at most \(6\tau^2/p^2\). Its integrated tail is bounded using
\[
 \frac{\mathbb E[V^2 1_{\{|V|>\tau\sqrt m\}}]}m
 \le C p\exp(-\tau^2/(6p)). \tag{9}
\]
Indeed the binomial fourth centered moment is at most \(\mu+3\mu^2\le4\mu^2\), and the Bernstein bound
\(\Pr(|V|>t)\le2\exp[-t^2/(2(\mu+t/3))]\) follows from the centered binomial log-mgf upper bound \(\mu(e^u-1-u)\le\mu u^2/(2(1-|u|/3))\) for \(|u|<3\), choosing \(u=\pm t/(\mu+t/3)\). Since \(\mu\ge1/p\), \(m\ge p^{-2}\) and \(\sqrt m\le mp=\mu\), the exponent at \(t=\tau\sqrt m\) is at least \(\tau^2/(3p)\); Cauchy-Schwarz with the fourth moment proves (9). By (1),
\[
 \tau^2/(6p)\ge (10^5/6000)L>16 L.
\]
Thus (9) is \(O(p^{17})\), and all regular tails from (8), integrated with \(h\le R'\), are \(O(R'd p^{15})=o(1/p)\).

On the atypical event \(\beta<p/2\) or \(\beta>2p\), conditional Jensen at \(\pm\log2\) gives probability at most \(2e^{-\mu/8}\) (the same two elementary Chernoff bounds as in the pinned types proof). Apply (5), Cauchy-Schwarz on this event, and \(\mathbb E K^2\le2\mu^2\) for \(\mu\ge1\). Integrated both-order charges over all such blocks are at most
\[
 C R'd p^{-1/2}\sup_{\mu\ge1/p}\mu e^{-\mu/16}
 = O(R'd p^{-3/2}e^{-1/(16p)})=o(1/p).
\]
Here \(p_0\) can be taken below \(1/16\) so the displayed supremum is at \(1/p\). This treats atypical posterior means without charging a potentially huge multiplicity.

## 6. Finish the endpoint compensation

The total typical charge at a given output is at most
\[
 h\left[9(16R'p+64L)+6d(16/p+64L)+6d\tau^2/p^2\right].
\]
Multiplying its per-high coefficient by \(p^2\) gives
\[
 144 R'p^3+576p^2L+96dp+384dp^2L+\frac{6d}{1000(d+1)}.
\]
Under (1), \(R'\le R+63d\), and for all sufficiently small absolute \(p_0\), this is less than \(2/9\): the first term is at most 0.0144, the third at most 0.00096 for \(L\ge1\), the fourth at most \(0.00384p\), the last at most 0.006, and \(p^2L\to0\). Hence half of each exceptional high diagonal pays the typical charge. Every discarded integrated tail in Sections 4–5 is \(o(1/p)\) **uniformly** under (1), because the only remaining population factors are \(R'=O(p^{-3})\) and \(d=O(p^{-1})\); no total multiplicity factor occurs. We obtain
\[
 q^2(-H'')\ \ge D_*/2-o(1/p)\ \ge q/(2p)-o(1/p)\ \ge q/(4p)
\]
for a sufficiently small universal \(p_0\). This is (2). The bound remains valid if any labels were zero, by discarding them and applying the conditions with the original upper bounds on \(R,d\), provided at least one active label remains.

## 7. Consequences and limits

For \(R=0\), choose \(p\le c/(d\log(2d))\) with a sufficiently small absolute constant \(c\); for large \(d\), both inequalities (1) hold, and for bounded \(d\) decrease \(c\) to satisfy \(p_0\). This proves the claimed improvement over the \(d^2L\) endpoint gate. The earlier theorem for strongly repeated types can still yield a larger constant-width interval and is not superseded in that regime.

For the regular-core application take the core labels as \(R=M\) exceptional bits, and group the noncore labels into at most \(d\) homogeneous blocks. For sufficiently large \(M\) with \(d\log(2M)=o(M^{1/3})\), a fixed small multiple of \(M^{-1/3}\) satisfies (1) and \(p_0\), and all smaller \(p\) do too (since \(pL\) is increasing below \(1/e\)). Above that endpoint, \(Mpq\ge c M^{2/3}\ge c'n^{2a/3}\), the dense gate of the regular-core theorem. Reflection and continuity complete all-bias strict concavity. Thus the exponent \(1/3\) on the core's fraction can be removed entirely for a bounded, or sufficiently slowly growing, number of arbitrary repeated outlier types.

The new theorem still requires a real homomorphism and a decomposition with few homogeneous blocks and/or a small exceptional count. It does not improve the order of the universal \(np^3\) gate for entirely distinct unstructured labels. No effective global \(p_0\), all-bias arbitrary-weight solution, independent review, or external priority clearance is claimed.
