# Degree-uniform linear early window by balanced rounding and tilted likelihood (Agent 58)

**Status:** author-level proof, 2026-12-05; independent review and external priority assessment pending. This is a partial theorem toward the unrestricted discrete stochastic conjecture, not a new resolved original problem.

## Theorem

Let \(n=Bd\), where \(B,d\) are positive integers. Let \(\nu\) be any real probability law on \(d\)-subsets of an \(n\)-element set, with every element having inclusion probability \(1/B\). On each independent draw, collect a uniformly random as-yet-uncollected element of the drawn subset, if one exists. Let \(K\) be the completion time and \(K_0\) the completion time for the uniform law on \(B\) disjoint \(d\)-blocks.

Aggregate identical subsets and write \(w_e=B\nu(e)\), \(t_{ef}=|e\cap f|\). Define
\[
D=\sum_{e,f}w_ew_ft_{ef}(d-t_{ef}),\qquad \mathcal D=D/d^2.
\]
For every integer \(0\le \ell\le B/10000\),
\[
\boxed{\Pr(K\le n+\ell)\ \ge\
\Pr(K_0\le n+\ell)\exp\left((1/54-176\ell/B)\mathcal D\right).}
\]
In particular block extremality is strict unless the law is the uniform block law. The factor \(1/54-176/10000=31/33750\) is positive. Both the range and the dimensionless exponential rate are uniform in \(d\), with no rationality or partition-decomposability requirement. This supersedes the asymptotic window of order \(\sqrt{B\log B}\) in [the previous proof](sqrt-log-early-window-agent58.md) (which retains better finite-parameter bounds in some regimes).

The proof uses an approximate balanced partition of a metric induced by the incidence law, followed by Jensen's inequality under the **pure block moment tilt**. Comparing relative moments under that tilt avoids the factorial and exponential losses from absolute moment bounds.

## 1. Path identity and a local likelihood lower bound

The weights satisfy \(\sum_e w_e=B\), \(\sum_{e\ni i}w_e=1\). Take independent \(U_i\sim\mathrm{Unif}[0,1]\), delete the elements in decreasing order of these ranks, and put \(a=d+1\),
\[
Y_e=a\min_{i\in e}U_i,\qquad W=\sum_e w_eY_e.
\]
For a balanced partition \(P=(P_j)_{j=1}^B\), put \(Y_j=a\min_{i\in P_j}U_i\), \(W_P=\sum_jY_j\). The \(Y_j\) are independent, with mean one and \(E[Y_j^k]\le k!\) for nonnegative integers \(k\): their exact moments are \(a^k k!/\prod_{r=1}^k(d+r)\).

At deletion of item \(i\) let \(k_e(i)\) be the number of still-uncollected items of an incident subset \(e\), including \(i\). Define the log likelihood
\[
L=\sum_i\left[\log\left(\sum_{e\ni i}\frac{w_e}{k_e(i)}\right)
+\sum_{e\ni i}w_e\log k_e(i)\right]\ge0.
\]
The following path identity holds (also used in [the prior manuscript](sqrt-log-early-window-agent58.md)):
\[
\Pr(K\le n+\ell)
=\frac{(n+\ell)!}{\ell! B^{n+\ell}(d!)^B a^\ell}E[e^LW^\ell]. \tag{1}
\]
Indeed for a fixed order of the \(n\) successful deletions, the product of their one-step probabilities is \(B^{-n}(d!)^{-B}e^L\), since the incident weighted geometric mean telescopes from \(d\) down to one in each subset. If the dimensionless idle weights at the \(n+1\) successive states are \(z_0,\dots,z_n\), summing every placement of \(\ell\) idle draws gives \(B^{-\ell}h_\ell(z_0,\dots,z_n)\), the complete homogeneous polynomial. Conditional on the order, the \(n+1\) rank spacings are uniform Dirichlet with all parameters one. The weighted idle integral \(W/a\) is the linear form of these spacings with coefficients \(z_r\), since each subset first becomes idle at its minimum rank. Its conditional \(\ell\)-moment is \(\ell! n!/(n+\ell)!\) times \(h_\ell(z)\) by the Dirichlet monomial formula. Average the \(n!\) equiprobable orders to obtain (1). For a pure partition \(L=0\), \(W=W_P\); its distribution is independent of the choice of partition.

For ordered \(e,f\) incident to \(i\) define
\[
J_{i,e,f}=\frac{w_ew_f}{2}
\left(\frac{k_e(i)-k_f(i)}{k_e(i)+k_f(i)}\right)^2,\quad J=\sum_{i,e,f}J_{i,e,f}.
\]
Then \(L\ge J\). To see this at a deletion, apply concavity of \(\log\) to the pair-average of two independent capacity reciprocals sampled with weights \(w_e\). Subtract the weighted log geometric mean. The pairwise gap equals \(-\tfrac12\log(1-\delta^2)\ge\delta^2/2\), with \(\delta=(k_e-k_f)/(k_e+k_f)\).

For completeness, write \(t=|e\cap f|\ge1\), \(r=d-t\). If \(r=0\) the gap is zero. Otherwise condition on \(U_i=v\). The common remaining count apart from \(i\) is \(C\sim\mathrm{Bin}(t-1,v)\), and the two exclusive remaining counts \(X,Y\sim\mathrm{Bin}(r,v)\) are independent of each other and \(C\). Conditional on \(X+Y=m\), the variance of \(X-Y\) is \(m(2r-m)/(2r-1)\) by sampling without replacement from \(r\) signs of each kind. Using the binomial mass function,
\[
E[\delta^2\mid v]=2rv(1-v)E[(3+2C+Z')^{-2}],\qquad
Z'\sim\mathrm{Bin}(2r-2,v)
\]
independent of \(C\). Jensen bounds the last expectation below by \((3+2(d-2)v)^{-2}\). Substitution \(x=2v-1\), averaging the integrand at \(x\) and \(-x\), and convexity of \(s\mapsto s^{-2}\) give
\[
E[\delta^2]\ge\frac{r}{4a^2}\int_{-1}^1(1-x^2)\,dx=\frac{r}{3a^2}.
\]
Consequently
\[
EJ\ge D/(6a^2)\ge (2/27)\mathcal D\qquad(d\ge2). \tag{2}
\]
Each summand \(J_{i,e,f}\ge0\) depends only on the relative order of ranks in \(S=e\cup f\), a set of size at most \(2d\). If \(d=1\) or \(B=1\), the law is already pure. If \(D=0\), distinct positively weighted subsets are disjoint, and the degree-one load forces their weights to be one, hence the law is pure. Thus for \(\ell=0\) the theorem follows at once from (1), (2) and Jensen.

## 2. Balanced partition rounding with linear defect cost

Define \(s_{ij}=\sum_{e\ni i,j} w_e\). Then \(s_{ii}=1\), \(0\le s_{ij}\le1\), \(\sum_j s_{ij}=d\), and
\[
1-s_{ij}=\tfrac12\sum_e w_e|1_{i\in e}-1_{j\in e}|
\]
is a pseudometric. Counting ordered pairs gives
\[
D=\sum_{i,j}s_{ij}(1-s_{ij}), \tag{3}
\]
since \(\sum_{ef}w_ew_ft_{ef}=n\) and \(\sum_{ef}w_ew_ft_{ef}^2=\sum_{ij}s_{ij}^2\).

**Rounding lemma.** There is a balanced partition \(P\) into \(B\) blocks of size \(d\) with
\[
E_P:=\sum_{i,j}|s_{ij}-1_{P(i)=P(j)}|\le88D. \tag{4}
\]

First allow unequal cluster sizes. Mark a pair positive if \(1-s_{ij}\le1/2\), negative otherwise, and let \(F=\sum_{i<j}\min(s_{ij},1-s_{ij})\le D\). A pivot \(p\) on a remaining vertex set forms a cluster from itself and all positive neighbors; remove the cluster and recurse. A sign disagreement charged at that step is either a negative pair inside the cluster or a positive pair separated across its boundary. Each is associated to a bad triangle (two positive edges and one negative edge), with pivot the third vertex. Over all possible pivots the count of such disagreements is exactly three per bad triangle. The sum over all pivots of fractional costs of pairs removed at the step is at least the sum over bad triangles of the costs of their three edges: for each triangle and edge, its third vertex as pivot removes at least one endpoint, and the pair (edge, pivot) identifies the triangle uniquely. The three fractional costs sum to at least one by the triangle inequality for \(1-s\). Hence some pivot has disagreement count at most three times fractional cost removed. Inductively the total disagreement count is at most \(3F\). A pair satisfying its sign has actual continuous cost equal to its fractional cost, and a disagreeing pair has extra cost at most one. The ordered continuous cost \(E\) of the resulting partition therefore satisfies \(E\le8F\le8D\).

For each cluster size \(c\), the row-sum discrepancy implies \(\sum_C c|c-d|\le E\). Retain a core of size \(\min(c,d)\) from each cluster with \(c\ge d/2\), moving all other vertices into a pool. If the number \(N\) of such cores exceeds \(B\), discard \(N-B\) cores into the pool. Their total size is at most \((N-B)d\le\sum_{C:c\ge d/2}(d-c)_+\), since the total original size of the large clusters is at most \(Bd\). Small-cluster moves, oversize-cluster moves, and additional discarded cores can be charged respectively to the disjoint categories \(c<d/2\), \(c>d\), \(d/2\le c<d\), using at most \(2c|c-d|/d\) vertices in each category per cluster. Thus the number \(M\) moved is at most \(2E/d\). Fill the retained cores and, if necessary, create new blocks from the pool to obtain precisely \(B\) blocks of size \(d\); the number of available vertices equals the required number of slots. Pairs of retained vertices do not change their cluster relation. If \(c_i\) is the old cluster size of a moved vertex, the number of ordered pairs whose relation changes is at most \(2\sum_{i\ \mathrm{moved}}(c_i+d)\). Since \(\sum_{i\ \mathrm{moved}}c_i\le dM+\sum_{C:c>d}c(c-d)\le dM+E\), this number is at most \(4dM+2E\le10E\). Each changed relation increases continuous cost by at most one. This proves \(E_P\le11E\le88D\).

Fix such a balanced partition. Write \(q_{ej}=|e\cap P_j|/d\), \(b_{ej}=w_e q_{ej}\). Its transportation weights have row sums \(w_e\) and column sums one. The mismatch cost is
\[
\mathcal D_P:=\sum_{e,j}b_{ej}(1-q_{ej})=E_P/(2d^2)\le44\mathcal D. \tag{5}
\]
Indeed the total mass of \(s_{ij}\) and of the pure indicator both equals \(nd\); their common mass is \(\sum_{ij:P(i)=P(j)}s_{ij}=\sum_{e,j}w_e|e\cap P_j|^2\), yielding the equality in (5).

## 3. Pure block moment tilt preserves local order probabilities

We first record a moment estimate. For independent nonnegative random variables \(R,Y\) with \(ER>0\), an integer \(k\ge0\), and any measurable \(g\ge0\),
\[
E[(R+Y)^k g(Y)]\le E[(R+Y)^k]\,E[e^{kY/ER}g(Y)]. \tag{6}
\]
For \(0\le r\le k\), \(E R^{k-r}/E R^k\le(ER)^{-r}\) by log-convexity of moments (or monotonicity of power means). Expand the binomial in the left-hand side and bound it by \(ER^k E[(1+Y/ER)^k g(Y)]\). This proves (6); \(k=0\) is immediate. The same moment inequality gives \(E V^{\ell-1}/E V^\ell\le1/EV\) for any nonnegative \(V\) of positive mean.

**Local-order lemma.** If \(d\ge2\), \(B\ge8\), \(1\le\ell\le B/600\), and \(S\) has at most \(2d\) vertices, then every relative order \(\sigma\) of the ranks in \(S\) satisfies
\[
E[W_P^\ell\mid\sigma]\ge\tfrac14 E[W_P^\ell]. \tag{7}
\]
Proof: call a block bad if it contains at least \(d/2\) items of \(S\), so there are \(b\le4\) bad blocks. For each good block set \(Y'_j=a\min_{i\in P_j\setminus S}U_i\), \(V=\sum_{\mathrm{good}}Y'_j\). The \(Y'_j\) are independent of the ranks of \(S\), and each has mean at least one and tail at most \(e^{-y/3}\) for \(y\ge0\): the outside count is greater than \(d/2\) and its ratio to \(a\) is at least \(1/3\). Write \(\Delta=\sum_{\mathrm{good}}(Y'_j-Y_j)\), so \(0\le\Delta\le V\), \(W_P\ge V-\Delta\). The union bound on the positive part of the maximum gives
\[
\Delta\le\sum_{j\ \mathrm{good}}\sum_{i\in P_j\cap S}(Y'_j-aU_i)_+.
\]
By the elementary Bernoulli inequality, \(W_P^\ell\ge V^\ell-\ell V^{\ell-1}\Delta\). Conditional on a fixed value \(U_i=u\), apply (6) to \(Y'_j\), \(R=V-Y'_j\), \(k=\ell-1\); \(ER\ge B-5\) and \(\lambda=k/ER\le1/6\) (in fact \(\ell\ge1\) and \(\ell\le B/600\) imply \(B\ge600\)). Integration of the exponential tail yields
\[
E[e^{\lambda Y'_j}(Y'_j-au)_+]
\le e^{-(1/3-\lambda)au}
\left(\frac1{1/3-\lambda}+\frac{\lambda}{(1/3-\lambda)^2}\right)
\le12e^{-au/6}.
\]
Conditional on the relative order \(\sigma\), the multiset of \(S\)-ranks has the same distribution as without conditioning. Thus \(E[\sum_{i\in S}e^{-aU_i/6}\mid\sigma]\le6|S|/a\le12\), and
\(E[V^{\ell-1}\Delta\mid\sigma]\le144 EV^{\ell-1}\).
Since \(EV\ge B-4\),
\[
E[W_P^\ell\mid\sigma]\ge (1-144\ell/(B-4))EV^\ell\ge\tfrac12 EV^\ell.
\]
Finally write \(W_P=W_G+W_{\rm bad}\) as independent good- and bad-block sums. Apply the binomial argument in (6) with \(R=W_G\), \(Y=W_{\rm bad}\), \(g=1\) and \(k=\ell\). Since \(EW_G=B-b\), each bad pure block has mgf at \(z<1\) at most \(1/(1-z)\) by the factorial moment bound. Hence
\[
E W_P^\ell\le E W_G^\ell(1-\ell/(B-b))^{-b}\le2EV^\ell,
\]
where \(\ell/(B-b)\le1/8\) and \((8/7)^4<2\). This proves (7).

Under the probability measure \(d\mu_P=W_P^\ell\,d\Pr/EW_P^\ell\), each nonnegative order-local summand of \(J\) consequently has expectation at least one quarter of its original expectation, by conditioning on the relevant relative order. In particular (2) gives
\[
E_{\mu_P}L\ge E_{\mu_P}J\ge\mathcal D/54. \tag{8}
\]

## 4. Relative logarithmic mismatch under the tilt

By the transportation row and column sums,
\(W=\sum b_{ej}Y_e,\ W_P=\sum b_{ej}Y_j\).
All variables are positive almost surely. Concavity of \(\log\) gives
\[
\log(W/W_P)\ge\sum_{e,j}\frac{b_{ej}Y_j}{W_P}\log(Y_e/Y_j).
\]
Since any rank shared by \(e\) and \(P_j\) is at least the minimum rank of \(P_j\),
\[
\log_+(Y_j/Y_e)\le\sum_{i\in e\setminus P_j}\log_+(Y_j/(aU_i)).
\]
For each such \(i\), hold all other ranks fixed. The function \(W_P^{\ell-1}\) is nondecreasing in \(U_i\), whereas \(\log_+(Y_j/(aU_i))\) is nonincreasing and \(Y_j\) is constant. The reversed covariance inequality (integrate the product of differences at two independent uniforms) implies
\[
E[W_P^{\ell-1}Y_j\log_+(Y_j/(aU_i))]
\le a^{-1} E[W_P^{\ell-1}Y_j^2],
\]
because \(\int_0^{Y_j/a}\log((Y_j/a)/u)\,du=Y_j/a\).

Apply (6) to \(Y_j\), \(R=W_P-Y_j\), \(k=\ell-1\), \(g(y)=y^2\). Here \(ER=B-1\), \(\lambda=(\ell-1)/(B-1)\le1/6\), and
\(E[e^{\lambda Y_j}Y_j^2]\le2/(1-\lambda)^3<4\) by its factorial moment bound. Since \(EW_P=B\), the moment ratio inequality gives
\[
\frac{E[W_P^{\ell-1}Y_j^2]}{E W_P^\ell}\le4/B.
\]
We conclude from (5) that
\[
E_{\mu_P}\log(W_P/W)
\le\frac4{aB}\sum_{e,j}b_{ej}(d-|e\cap P_j|)
\le4\mathcal D_P/B\le176\mathcal D/B. \tag{9}
\]
All logarithms are integrable: \(W,W_P\) are between \(Ba\min_i U_i\) and \(Ba\), and the moment tilt has bounded density for finite parameters.

## 5. Conclusion

For \(1\le\ell\le B/10000\), the hypotheses of (7) hold. Jensen applied to the exponential under \(\mu_P\), followed by (8)–(9), gives
\[
\log\frac{E[e^LW^\ell]}{E W_P^\ell}
=\log E_{\mu_P}\exp(L+\ell\log(W/W_P))
\ge \mathcal D(1/54-176\ell/B).
\]
Equation (1) transfers this to the discrete completion probabilities. The \(\ell=0\) case was already covered by (2). The equality characterization follows from \(D=0\) precisely for the pure law.

The main remaining obstacle is the unrestricted ratio \(\ell/B\): the loss from transporting the law to a balanced partition is currently controlled linearly in this ratio, whereas only a uniform local lower bound for the likelihood was used. The result is a linear-scale early window, not a full stochastic proof; for fixed degree, the separate eventual-in-order theorem remains stronger. No new original problem is counted as solved.
