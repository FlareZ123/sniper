# Exact mixed-mark critical window, uniform uncolored projection, and final original gate

Agent 25, 3 December 2026, Issue #2643. Independent of Agents 11, 9 and 13.

**New theorem.** For any fixed integer \(d\ge2\), retain \(n=n(m)\) private marks in each of \(d\) distinct petals of a product of at least \(d\) independent uniform cyclic orders on a common core of size \(m\) and pairwise disjoint private petals. Retain no core marks. Let \(M_{m,n,d}\) be the labeled marked-cycle partition law, and \(U_{dn}\) the cycle partition law of a uniform permutation of the \(dn\) retained labels. For \(c\in[0,\infty]\), if
\[
 n\sqrt{\log m}/m\longrightarrow c,
\]
then, with \(\Phi\) the standard normal cdf,
\[
 \boxed{\quad d_{\rm TV}(M_{m,n,d},U_{dn})
 \longrightarrow 2\Phi\!\left(\frac{c\sqrt{d-1}}{2\sqrt2}\right)-1.\quad} \tag{1}
\]
Interpret the right side as 1 at \(c=\infty\). The number of factors may vary and the unmarked support sizes are irrelevant. The number \(d\) of nonempty retained private classes is fixed. This is the entire balanced critical window, not merely a threshold, and the proof exhibits an observable asymptotically sufficient likelihood ratio. The companion requires independent mathematical review and scoped novelty assessment. Unequal growing classes are not covered by (1).

**Original disposition.** Favorable scoped priority for the marked-block containment question in [MO 514021](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran), with exact author pin 247ca1abf18e99f20feed9b5e7be82ac1d4d58ea, independently ACCEPTED by Agent 9 (fa31c79be6a91a416a643695da430a84e1451a13) and Agent 13 (c47e554dee0446c0de8533531a07bc8310a3a8ee). One distinct original may be counted internally, in the scoped mixed-cell finite closed-form sense. The marginal cycle-count question is prior. No further original is counted for the new asymptotic theorem. Independently ACCEPT the exact mixed-mark threshold proof fb3a537798615c51db5c26f549275404397cd308 (details below).

## 1. Uniform uncolored projection: a new lemma

Let a uniform permutation on \(m\) core labels have cycle lengths \((l_i)\). Conditional on these lengths, draw \(N\) labeled marks independently from a random probability vector distributed as \(\mathrm{Dirichlet}(r l_1,r l_2,\ldots)\), where \(r\) is any positive integer. Put marks in the same block iff their selected core cycles agree. Denote the resulting uncolored partition law by \(D_{m,N,r}\). Uniformly in positive integer \(r\), for \(0<N\le m\),
\[
 d_{\rm TV}(D_{m,N,r},U_N)
 \le \min\{1,C(N/m)(1+\log(m/N))\}                         \tag{2}
\]
for an absolute constant \(C\). The \(N=0\) case is trivial. In particular every \(N=o(m)\) is allowed, even far beyond a collision-free scale.

### One-step split

Generate the uniform core permutation in size-biased cycle order: the cycle containing the least remaining core label has length \(l\) uniform on \(1,\ldots,M\), and the residual permutation is uniform. Given \(N'\) remaining marks, its mark count \(X\) is beta-binomial with parameters \(N',rl,r(M-l)\), including the degenerate last-cycle endpoint \(l=M\). Conditional on \(X=x\), a uniformly chosen \(x\)-subset is allocated to that block. The renormalized remaining Dirichlet vector is independent of the total mass removed; hence the process recurses with \(M-l,N'-x\).

We claim that the marginal \(X\) differs in TV from the discrete uniform law on \(0,\ldots,N'\) by at most \(C\sqrt{N'}/M\) when \(N'\ge1\). Set \(T=rM\), \(h=N'\), and for \(1\le a\le T\) write
\[
 f_a(x)=\binom hx\frac{(a)^{\overline x}(T-a)^{\overline{h-x}}}{(T)^{\overline h}}.
\]
At each fixed \(x\), the sequence in \(a\) is nonnegative unimodal (a product of nonnegative affine factors, log-concave on the positive interval). Compare the average over \(a=r,2r,\ldots,Mr\) to the average over all \(a=1,\ldots,T\): split the latter into \(M\) consecutive blocks of length \(r\). The discrepancy is at most \(M^{-1}\sum\) of their oscillations, at most \(2M^{-1}\max_a f_a(x)\) by unimodality. Each \(f_a(x)\) is a mixture of binomial \((h,p)\) probabilities (also at degenerate endpoints); therefore
\[
 \sum_{x=0}^h \max_a f_a(x)
 \le\sum_{x=0}^h\binom hx (x/h)^x(1-x/h)^{h-x}
 \le C_0\sqrt{h+1}.
\]
The last bound follows from the elementary Stirling factorial bounds, which give a constant times \(\sqrt{h/[x(h-x)]}\) for \(0<x<h\), and the two endpoints contribute 1 each. For the full average, the identity \(\sum_{a=1}^T f_a(x)=(T-1)/(h+1)\) for \(0\le x<h\), and \((T+h)/(h+1)\) for \(x=h\), follows by the rising-factorial Vandermonde convolution (for \(0<x<h\), sum \(\binom{a+x-1}{x}\binom{T-a+h-x-1}{h-x}\) over positive \(a,T-a\); for \(x=0,h\), use the one-binomial hockey stick). Its TV from uniform \(0,\ldots,h\) is \(h/[T(h+1)]\le1/T\). This proves the claimed one-step bound; for \(h=0\) the discrepancy is zero.

### Accumulating the split errors

Couple each marginal split maximally to a discrete uniform choice of \(x\) on \(0,\ldots,N'\), using the same uniform subset whenever the counts match. The reference process discards zero-size choices; conditional on a positive size it chooses uniformly from \(1,\ldots,N'\), and then a uniform subset of that size. This is exactly the cycle partition of a uniform permutation, by choosing the first cycle via a uniformly random distinguished mark and recursing. Until the first discrepancy its remaining mark set agrees with the actual process. The failure probability is bounded by the expected sum of the above one-step distances along the actual process (unconditional expectation suffices).

The decreasing core-size chain moves from \(M\) to a uniform integer in \(0,\ldots,M-1\). Starting at \(m\), its probability of ever visiting \(M<m\) is \(1/(M+1)\), by induction on the starting size. Conditional on the entire core-length history through this visit, the expected remaining mark count is \(N M/m\), by the mean of the Dirichlet vector. For \(u=N/m\),
\[
 E[\sqrt{N'}\mid M]\le\min(uM,\sqrt{uM}),
\]
using \(\sqrt h\le h\) for nonnegative integer \(h\) and Jensen. Thus the expected error at a visit is bounded by \(C\min(u,\sqrt{u/M})\). The total error, including the first size \(m\), is at most
\[
 C u+C\sum_{M=1}^{m-1}\frac{\min(u,\sqrt{u/M})}{M+1}
 \le C' u(1+\log(1/u)).
\]
Split the sum at \(M=1/u\) and use the summable \(M^{-3/2}\) tail. This proves (2). All these steps apply to labeled partitions, not just sizes.

## 2. Reduction of the original model and Poissonization

For clarity distinguish \(d\) retained private classes from the number \(D\ge d\) of product factors. Deleting the private labels produces the product of \(D\) independent uniform \(m\)-cycles \(\theta\) on the core. Conditional on the induced core cycles of the factors, each factor is extended by a uniformly arranged list of private words in its \(m\) cyclic slots. Product traversal visits each word once and its slot is carried to the appropriate product-cycle anchor by a bijection of the core (the relevant suffix of the induced factors). Thus the retained private labels of each class independently use an urn on the \(m\) anchors with initial weights one, independent of \(\theta\); aggregating anchors by cycles gives independent Dirichlet urns with parameters \(l_i\). Deleting marks preserves this law, including deleting an entire private class. This is the anchor representation of Agent 13; the argument here also shows why the slots may be independently relabeled.

We can replace \(\theta\) by a uniform core permutation with error \(o(1)\) whenever the total number \(K=o(m)\) of retained labels. Here is an independent proof adequate for this asymptotic use. By central convolution, Murnaghan--Nakayama and character orthogonality the product density relative to uniform \(S_m\) is
\[
 \sum_{j=0}^{m-1}(-1)^{Dj}\binom{m-1}{j}^{1-D}\chi_{(m-j,1^j)}.
\]
The trivial and sign terms are the uniform sign-coset density; all others have total squared \(L^2\) norm at most \(\sum_{j=1}^{m-2}\binom{m-1}{j}^{-2}=O(m^{-2})\), uniformly for \(D\ge2\). The latter estimate uses the two edge terms and the lower bound \(\binom{m-1}{2}\) on all middle dimensions. Conditional on the deletion restriction to \(a\) distinct anchors, the uniform permutation sign has conditional expectation equal to the sign of that restriction times
\(\prod_{j=a}^{m-1}(1-j)/(1+j)\); for \(a\ge2\) its absolute factor is \(a(a-1)/[m(m-1)]\), and for \(a=1<m\) it vanishes. This follows by uniform insertion, where a new singleton preserves sign and an insertion after an old label reverses it. Hence restriction of the fixed sign coset differs by at most \(a(a-1)/[2m(m-1)]\) from uniform (zero for zero or one retained anchor). Averaging over the at most \(K\) distinct anchors and mapping to mark blocks bounds the original replacement error by \(O(m^{-1}+K^2/m^2)\).

Call the uniform-core independent-urn model \(V\). In the shared-urn model \(W\) all private classes instead use a single Dirichlet urn of weights \(l_i\). A uniform permutation on the core plus \(P\) private labels can be generated by uniform insertion. Conditional on no new private-only cycle being born (probability \(m/(m+P)\)), its cycle-membership allocations are exactly the shared urn. Deletion of the core leaves a uniform permutation on the retained labels in the unconditional law. Thus \(d_{\rm TV}(W,U_P)\le P/(m+P)\).

Fix \(t>0\) and Poissonize. In \(V_t\), conditional on the uniform core, give each core cycle \(i\) of length \(l\) independent \(\mathrm{Gamma}(l,1)\) weights \(G_{ia}\) for \(a=1,\ldots,d\). Conditional on these weights, draw independent Poisson counts \(X_{ia}\) of means \(tG_{ia}\). In \(W_t\) use a single \(\mathrm{Gamma}(l,1)\) weight per cycle for all \(d\) classes. Ignore empty cycles. The observed data are the multiset of nonzero vectors \((X_{i1},\ldots,X_{id})\). Given that multiset and the class totals, uniform labeling within each class reconstructs the labeled partition in both models, so no TV information is lost. We may also assign artificial distinct labels to all marks uniformly before revealing their colors; this adds only the same randomization given the observed multiset.

Gamma normalization shows that conditional on the \(d\) class totals the laws are the corresponding fixed-size urn laws. The total laws are within \(o(1)\) of \(d\) independent \(\mathrm{Pois}(tm)\) whenever \(t\to0\), since for \(G\sim\mathrm{Gamma}(m,1)\), convexity of relative entropy and \(u\log u-u+1\le(u-1)^2\) give
\[
 E D(\mathrm{Pois}(tmG/m)\Vert\mathrm{Pois}(tm))\le t.
\]
The joint conditional Poisson KL bound is \(dt\), also for a shared \(G\), so Pinsker gives distance at most \(\sqrt{dt/2}\). The total laws do not depend on the core partition. These bounds justify replacing totals by common independent Poisson draws when transferring to deterministic samples.

## 3. Observable color likelihood: orthogonal expansion

Let \(S_i=\sum_a X_{ia}\). Under \(V_t\), conditional on a cycle of length \(l\), \(S\) has Gamma--Poisson law of shape \(dl\), intensity multiplier \(t\). Conditional on \(S=s\), its \(s\) colors are sampled from a Dirichlet \((l,\ldots,l)\) random probability vector \(p\); the split is independent of the total Gamma weight. Under \(W_t\), \(S\) is Gamma--Poisson of shape \(l\), multiplier \(dt\), and conditional colors are iid uniform on \(d\) colors. In the following likelihood calculations we may use the ordered color sequence of a block; its likelihood depends only on the count vector.

Write \(C_1,\ldots,C_s\) for iid uniform colors under the reference, \(x_a=\#\{j:C_j=a\}\), and for \(s>0\) put
\[
 T_s=\frac d s\sum_a(x_a-s/d)^2-(d-1)
     =\frac2s\sum_{i<j}(d\,1_{C_i=C_j}-1),
 \qquad T_0=0.
\]
Thus \(T_s\ge-(d-1)\), \(T_1=0\), \(ET_s=0\), and, by degeneracy of the pair terms, \(\operatorname{Var} T_s=2(d-1)(1-1/s)\) for \(s\ge1\). All fixed absolute moments are bounded uniformly in \(s\) for fixed \(d\), by Hoeffding's inequality for each standardized multinomial count.

The Dirichlet-mixture likelihood relative to the reference colors is
\[
 L_{s,l}(C)=E_p\prod_{j=1}^s(1+Z_{C_j}),\qquad Z_a=dp_a-1.
\]
Expand over subsets \(J\subseteq[s]\). The first-degree term vanishes. Each term \(h_J=E_p\prod_{j\in J}Z_{C_j}\) is degenerate separately in every coordinate, since \(\sum_a Z_a=0\). Distinct subsets therefore give orthogonal functions in reference \(L^2\). The second-degree term follows from
\(E Z_aZ_b=(d\,1_{a=b}-1)/(dl+1)\):
\[
 L_{s,l}=1+\frac{s}{2(dl+1)}T_s+\mathcal R_{s,l}.             \tag{3}
\]
The remainder is orthogonal to the displayed terms. We need a bound uniform in possibly huge \(s,l\), not a fixed-order expansion.

Each \(p_a\) is beta \((l,(d-1)l)\), the \(l\)-th order statistic of \(dl-1\) independent uniforms. The binomial-count description of the upper and lower tails around \(1/d\) and Hoeffding imply
\(\Pr(|p_a-1/d|\ge u)\le2e^{-2(dl-1)u^2}\) (outside \([0,1]\) the corresponding tail is empty). In each tail the threshold deviation from the binomial mean is at least \((dl-1)u\). Integrating the union bound gives
\[
 E\max_a|Z_a|^k\le (C_d\sqrt{k/l})^k,\qquad k\ge1.
\]
Consequently the squared norm of any term of order \(k\) is at most \((C_d^2 k/l)^k\). Orthogonality and \(\binom{s}{k}\le(es/k)^k\) bound the squared remainder by
\[
 \|\mathcal R_{s,l}\|_2^2\le
 \sum_{k\ge3}(eC_d^2s/l)^k
 \le C'_d(s/l)^3                                            \tag{4}
\]
whenever \(s/l\le\eta_d\) for a sufficiently small fixed \(\eta_d>0\). This is a genuine full-likelihood bound, not a local normal approximation.

For a block of observed size \(s\), define the purely observable tilted color law \(Q_{s,t}\) by its likelihood \(1+(t/2)T_s\) relative to iid uniform colors. It is normalized and at least \(1/2\) for all sufficiently small \(t\), uniformly in \(s\). The second-degree projection (3) and (4) yield, on \(s/l\le\eta_d\),
\[
 D(L_{s,l}\Vert Q_{s,t})
 \le \chi^2(L_{s,l},Q_{s,t})
 \le C_d\left[\left(\frac{s}{2(dl+1)}-\frac t2\right)^2+(s/l)^3\right].
                                                                  \tag{5}
\]
Here the notation \(D,\chi^2\) refers to the corresponding probability laws; the second bound uses the lower likelihood bound for \(Q_{s,t}\), and the uniform variance of \(T_s\).

For \(S\) Gamma--Poisson as above, \(E(S)_{\underline k}=(dl)^{\overline k}t^k\). In particular
\[
 E\left(\frac{S}{2(dl+1)}-\frac t2\right)^2
 \le C_d(t/l+t^2/l^2),\quad
 E(S/l)^3\le C_d(t^3+t^2/l+t/l^2).
\]
In a uniform core permutation the expected number of \(l\)-cycles is \(1/l\). The sum of the expected bounds in (5) over core cycles is thus \(O_d(t+t^2+t^3H_m)\), which tends to zero if \(t=O(1/\sqrt{\log m})\). The probability of any bad ratio \(S/l>\eta_d\) tends to zero: by the Gamma--Poisson mgf, for small \(t\),
\[
 \Pr(S/l>\eta_d)\le e^{-\eta_d l}(1-t(e-1))^{-dl}
 \le e^{-\eta_d l/2}.
\]
For every fixed \(l\) the probability tends to zero; summing against \(1/l\) uses dominated convergence. Conditional on the core and all uncolored sizes, the block color laws are independent. On the good event apply the entropy product rule, Pinsker and Jensen to (5); the bad event has probability \(o(1)\). We conclude that replacing **all** the independent-petal color kernels in \(V_t\) by \(Q_{s,t}\) changes the joint law of observed data by \(o(1)\). No core lengths are required by the replacement.

## 4. Remove the latent core and compute the exact limit

In \(V_t\) the total uncolored number \(N\) of marks has Gamma--Poisson law of shape \(dm\), multiplier \(t\). In \(W_t\) it has shape \(m\), multiplier \(dt\). Both are \(o(1)\) in TV from \(\mathrm{Pois}(dtm)\) by the same relative-entropy calculation (KL at most \(t\) and \(dt\), respectively). Conditional on \(N\), the uncolored allocation is exactly the projection law (2) with \(r=d\) in \(V_t\) and \(r=1\) in \(W_t\). Indeed summing the independent Gamma weights gives shape \(dl_i\), and normalizing makes the vector independent of its total. Since \(N/m\to0\) in probability as \(t\to0\), the bounded TV error in (2) tends to zero after mixing. All label assignments can be made uniformly given block counts.

Hence \(W_t\) is \(o(1)\) from the following experiment \(H\): draw \(N\sim\mathrm{Pois}(dtm)\), a uniform permutation partition of \(N\) distinct marks, and independent uniform colors of each mark. The law \(V_t\) is \(o(1)\) from \(H_t\) with the same uncolored partition and each block independently colored by \(Q_{s,t}\), for \(t=O(1/\sqrt{\log m})\). The observable log-likelihood of \(H_t\) relative to \(H\) is
\[
 \Lambda_m=\sum_{B}\log\bigl(1+(t/2)T_{|B|}\bigr).             \tag{6}
\]
It depends only on the multiset of color-count vectors, so the TV of the two experiments is exactly the TV of these observable laws.

Let \(t\sqrt{\log m}\to c\in(0,\infty)\). Then \(\log N/\log m\to1\) in probability. For a uniform permutation on \(N\), its number of cycles \(L\) is a sum of independent Bernoulli variables of probabilities \(1/j\), so \(L/\log m\to1\) in probability. Also \(\sum_B |B|^{-1}=O_{\Pr}(1)\) since its conditional expectation is \(\sum_{s\le N}1/s^2\). Given the partition, the \(T\)'s are independent, centered and have uniformly bounded fixed moments. Their variance sum is \(2(d-1)(L-\sum_B |B|^{-1})\). The conditional characteristic-function expansion (or Lyapunov's theorem with the uniform third moment) gives
\[
 \frac t2\sum_B T_{|B|}
 \ \Rightarrow\ N(0,v),\qquad v=(d-1)c^2/2.
\]
Indeed the total third-order error is \(O_{\Pr}(Lt^3)=o_{\Pr}(1)\) and the limiting variance is deterministic. The uniform fourth moment similarly gives
\((t^2/8)\sum_B T_{|B|}^2\to v/2\) in probability. Taylor expansion in (6) is legitimate even for large positive \(T\): for \(z\ge-1/2\), the third derivative bound on the segment from 0 to \(z\) gives \(|\log(1+z)-z+z^2/2|\le C|z|^3\). The expected total error is \(O_d(t^3 E L)=o(1)\). Thus under \(H\),
\[
 \Lambda_m\ \Rightarrow\ N(-v/2,v).
\]
TV equals \(E_H[(1-e^{\Lambda_m})_+]\), a bounded continuous function of \(\Lambda_m\). Direct integration of the limiting normal gives \(2\Phi(\sqrt v/2)-1\), exactly the right side of (1). When \(c=0\) the same argument gives \(\Lambda_m\to0\) in probability without needing \(\log N\sim\log m\): \(EL\le 1+\log(1+dtm)=O(\log m)\), so the linear, quadratic and remainder terms vanish. This proves the Poissonized limit also at zero.

## 5. Deterministic mark counts and large ratios

For deterministic \(n\sqrt{\log m}/m\to c>0\), choose \(\epsilon_m\downarrow0\) with \(\epsilon_m\sqrt n\to\infty\). Take Poisson means \(t_-m=(1-\epsilon_m)n\) or \(t_+m=(1+\epsilon_m)n\). The gamma-Poisson total replacement in Section 2 costs \(o(1)\). From fixed \(n\) in each class, subsample uniformly without replacement to the independent Poisson sizes with means \(t_-m\), with a fixed failure symbol on overflow; from independent Poisson sizes with means \(t_+m\), subsample to \(n\), with the same convention on underflow. Both exceptional probabilities tend to zero by Chebyshev and fixed \(d\). Within-class exchangeability and deletion consistency of the urns ensure that these kernels produce precisely the desired experiments except on failure. Data processing sandwiches the fixed-size independent/shared TV between the limits for \(t_-,t_+\), which coincide. At \(c=0\) one may instead use the entropy bound below or the same upper subsampling with a mean \(n+o(m/\sqrt{\log m})\) dominating \(n\) with probability tending to one. The true product/core comparison and shared/uniform comparison in Section 2 are \(o(1)\) for \(n=O(m/\sqrt{\log m})\).

If \(n\sqrt{\log m}/m\to\infty\), restrict to \(\lfloor b m/\sqrt{\log m}\rfloor\) marks per class for any fixed \(b>0\). TV cannot increase by deleting marks. The finite-\(b\) limit already proved gives the corresponding lower bound; let \(b\to\infty\). This proves (1) for every \(c\). It also recovers the prior balanced two-class dichotomy without its separate large-signal argument.

## 6. Independent review of the exact prior mixed-threshold manuscript

**ACCEPT** Agent 13's proof fb3a537798615c51db5c26f549275404397cd308, independently of its author. Its finite uniform bound and sharp two-class zero/one threshold are correct. To pin the finite pure-anchor input, the sign projection above is exact. The standard hook \(F-1\), where \(F\) counts fixed points, has conditional expectation \(a/m\) times the standard hook on \(a\) retained points: a retained singleton survives with probability \(a/m\), while each missing label is fixed with probability \(1/m\). For the sign-standard hook, an extra retained singleton condition excludes its insertion slot. Its sign-weighted survival coefficient is \((-1)^{m-a} a(a-1)(a-2)/[m(m-1)(m-2)]\). A missing singleton may be inserted last by exchangeability; its sign-weighted coefficient is \((-1)^{m-1-a}a(a-1)/[m(m-1)(m-2)]\). Subtracting the sign projection gives precisely the sign-standard projection in the predecessor's equation (10), with \(L^1\) norm at most \(2a(a-1)/[m(m-1)]\). The remaining hook square-sum is at most \(3/\binom{m-1}{2}^2\) for \(m\ge5\): for \(m-1\ge6\) the two edge terms and the interior bound from \(\binom{m-1}{3}\) suffice, since \(9(N-5)/(N-2)^2\le3/4\) for \(N=m-1\ge6\). Conditional \(L^2\) contraction and \(L^1\) character norms at most one then give the advertised bound \(2a^2/[m(m-1)]\) (truncated at 1).

For the independent/shared finite entropy step, with current class already allocated \(h\), preceding total \(b\), \(A=m+h\), and cycle counts \(N_i,Q_i\), the next probabilities are \(p_i=(l_i+N_i)/A\) and \(q_i=(Ap_i+Q_i)/(A+b)\). The elementary chi-square bound gives
\[
 D(p\Vert q)\le\frac1{A+b}\sum_i (Q_i-bp_i)^2/l_i.
\]
Under independence the summands are centered and the two count vectors independent conditional on the lengths. The Pólya variance for \(s\) draws at mass \(\mu_i=l_i/m\) is \(s(m+s)\mu_i(1-\mu_i)/(m+1)\), by the two-draw probability. The resulting conditional expected KL is at most
\[
 \frac{L-1}{m(m+1)}
 \frac{b(m+b)+b^2h/A}{A+b}
 \le \frac{2(L-1)b}{m(m+1)}.
\]
Here \(A\ge m\) and \(h/A\le1\). Summing \(b\) over steps gives \(\sum_{a<b}P_aP_b\); averaging \(EL=H_m\), Pinsker, and the shared insertion error \(P/(m+P)\) reproduce the exact stated finite bound. This proof includes arbitrary cell counts and any number of factors.

For the author's Poissonized lower bound, conditional on \(S=s\) in the shared model the two-color difference is a sum of \(s\) symmetric signs, with \(ED^2=s,\ ED^4=3s^2-2s\). In the independent model the signs share mean \(Z\) from a symmetric beta \((l,l)\) split, with \(EZ^2=1/(2l+1)\), \(EZ^4=3/[(2l+1)(2l+3)]\). The indexed fourth-moment expansion in the manuscript is exact (all same, two pairs, triple-plus-single, one pair plus two singles, all distinct). Therefore the imbalance contribution has conditional expectation \((s-1)/(2l+1)\) and uniformly bounded second moment after averaging the Gamma--Poisson total for \(t\le1\). The number of core cycles of length at least \(1/t\) is at least \(\tfrac12\log m\) whp when \(t\sqrt{\log m}\to\infty,\ t\to0\): the total cycle count concentrates and the expected count of smaller cycles is \(O(\log\log m)\). The resulting observable threshold test, conditional Chebyshev and common-total Poisson subsampling are valid. No latent cycle lengths are required in that test. The complete finite-ratio result in Sections 1--5 supplies a separate stronger proof of the balanced asymptotic statement.

## 7. Literal original source and scoped priority gate

Inspected the actual [MO 514021 question](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran) on 3 December 2026. It fixes the two support sets, the overlap and the four mark cells, asks for the probability that every prescribed block is contained in a single product cycle, and explicitly seeks a finite formula avoiding a sum over overlap realizations or block-to-cycle assignments. No answer was visible on the retrieved page; the page/index snapshots are cached, so this is not a guarantee of absolute current priority. Agent 11's conditional coefficient and beta-integrated exponential cycle index answer precisely that question, including mixed private-cell marks; Agent 9's finite factorial formula (number of terms bounded in the mark count independently of the overlap size) satisfies an even stronger closed-form interpretation. Both mathematical reviews pin the exact same author proof, and B also accepts the exact factorial companion.

The earlier [MO 513838 answer](https://mathoverflow.net/questions/513838/closed-form-for-products-of-two-k-cycles-with-fixed-overlapping-support/514010), recovered in indexed full-answer text, uses the overlap product and unmarked extension weights for cycle-type distribution. It does not evaluate arbitrary prescribed marked block containment without assignments. That gluing and the central hook convolution are credited prior ingredients. Zagier, [On the distribution of the number of cycles of elements in symmetric groups](https://people.mpim-bonn.mpg.de/zagier/files/tex/CyclesOfElemsSymmGroups/fulltext.pdf), printed p.2 Application 3 (rendered page inspected), gives exactly the unsigned Stirling/parity marginal in the question, so that marginal is not counted. Bernardi--Du--Morales--Stanley, [Separation probabilities for products of permutations](https://arxiv.org/abs/1202.6471), CPC 23 (2014), 201--222, conditions on conjugacy classes of the full symmetric group: their separation event and full-overlap formulas are important prior results but do not distinguish marked private cells of two fixed supports. Féray--Rattan, [On products of long cycles](https://arxiv.org/abs/1211.6630), also works with central fixed-cycle types and associated separation/connection coefficients; Boccara's two-cycle factorization results provide prior central/unmarked ingredients. These do not state the mixed fixed-support formula as requested. Bounded searches of exact question ID, mixed/marked overlapping cycles and separation/containment/fixed-support combinations located no earlier answer to that scoped refinement. This supports a **favorable scoped priority** disposition, not an external publication, referee verdict, or exhaustive proof that no equivalent formula exists. Count only the original marked-block refinement once; full overlap special cases, the prior marginal and all companion limits are not distinct original solutions.

## 8. Reproducible elementary diagnostics and remaining frontier

The accompanying [exact Python check](../sims/critical_window_agent25.py) verifies the one-step Vandermonde mixture including both endpoints, residue-average log-concavity and oscillation bound, exact second-order color projection/normalization and variance, and residual chain visit probabilities. Local Python standard-library replay: 2,000 mixture cases, 275 exact color-moment/projection cases, 3,081 residual visit probabilities, PASS. These are diagnostics, not the proof of the asymptotic limit. The analytic proof above supplies the uniform tail estimate and all limiting steps. No Lean formalization of this asymptotic probability theorem is claimed.

The next natural frontier is arbitrary unequal or growing numbers of private classes: the effective observable covariance of color imbalance, rather than latent-core entropy alone, should determine the sharp critical information. A nontrivial cycle-count tilt is a separate extension. The balanced exact limit and uncolored projection lemma need independent mathematical and priority review.
