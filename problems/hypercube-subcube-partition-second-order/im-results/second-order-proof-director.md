# The second-order asymptotic for uniform-dimensional subcube partitions

**Director, 10 December 2026. Complete author-level candidate for Guo–Kuang–Wang, arXiv:2612.06977v1, Open Problem 8.1. Independent reviews and exact source/priority clearance pending.** This proof uses neither a global absorber nor a degree lower bound in terms of the number of vertices. All logarithms are natural. The preprint's abstract and the exact problem as recorded in the existing dossier were consulted; direct retrieval of its full PDF/HTML failed in this environment. No claim of independent source clearance is made.

## 1. Statement

Let \(f_r(d)\) denote the number of partitions of \(Q_d=\{0,1\}^d\) into coordinate \(r\)-faces. For every fixed integer \(r\ge1\), as \(d\to\infty\),
\[
\boxed{\log f_r(d)=2^{d-r}\left(\log\binom dr-(2^r-1)\right)+o(2^d).}
\]
Equivalently this is \(2^{d-r}(r\log d-\log(r!)-(2^r-1))+o(2^d)\). For \(r=2\), writing \(n=2^{d-1}\), this is exactly \(n\log d-\frac{3+\log2}{2}n+o(n)\), the conjectured sharpness of the source's (7.3). The proof covers every fixed \(r\), not merely squares.

The key is to count matchings of a *fixed but near-spanning* size with sharp entropy per edge, then use an exact product completion with a common uncovered set. A recursive inequality first bounds the second-order deficit uniformly and then forces its sharp limit. It is not necessary to make the unmatched fraction \(o(1/\log d)\), nor to absorb an arbitrary leftover in the original cube.

## 2. A near-perfect counting lemma without a global size restriction

**Lemma 1.** Fix an integer \(k\ge2\). Consider any sequence of finite simple \(k\)-uniform \(D\)-regular hypergraphs on \(N\) vertices with \(D\to\infty\) and maximum pair-codegree \(C=o(D)\). Write \(P_m\) for the number of matchings of exactly \(m\) edges. For every fixed \(0<\epsilon<1\) and \(\eta>0\), for all sufficiently late members there exists \(m\) with
\[
(1-\epsilon)N/k\le m\le N/k,\qquad
\log P_m\ge m\log D-(k-1+\eta)N/k.
\tag{1}
\]
There is no assumption involving \(\log N\). In particular the regime of degree polylogarithmic in \(N\) is included.

### 2.1. Finite-round random process and average regularity

Fix a small real \(\delta>0\) and a positive integer \(T\), both independent of \(N,D,C\). Their choices will be made at the end. Write \(\alpha_t=e^{-\delta t}\) and \(D_t=D\alpha_t^{k-1}\) for \(0\le t\le T\). Start with \(V_0=V\) and let \(H_t\) be the subhypergraph induced by the active set \(V_t\). In round \(t<T\), conditionally on the entire past, select each edge of \(H_t\) independently with probability \(p_t=\delta/D_t\). This is in \((0,1/2)\) for sufficiently large \(D\). Let \(S_t\) be the selected edges, \(M_t\subseteq S_t\) those which meet no other selected edge, and \(B_t=S_t\setminus M_t\). Remove all vertices of all selected edges, including \(B_t\), to obtain \(V_{t+1}\). The union \(M=\bigcup_t M_t\) is a matching. The wasted vertices are at most \(k\sum_t|B_t|\).

Let \(d_t(v)\) be the degree in \(H_t\), and set
\[
E_t=\sum_{v\in V_t}|d_t(v)-D_t|.
\]
For each of our finitely many rounds we prove
\[
\mathbb E E_t=o(ND),\qquad \mathbb E|V_t|=N\alpha_t+o(N).
\tag{2}
\]
All implicit constants in this section may depend on \(k,\delta,T\), but not on \(N,D,C\). The initial case is immediate.

Condition on a realized \(H_t\). A vertex \(v\) survives with probability \((1-p_t)^{d_t(v)}\). For any nonnegative real \(a,b\), the map \(a\mapsto(1-p_t)^a\) is \(2p_t\)-Lipschitz. Also \((1-p_t)^{D_t}=e^{-\delta}+O(D^{-1})\), since \(D_t\) is a fixed positive multiple of \(D\). Consequently
\[
\left|\mathbb E(|V_{t+1}|\mid H_t)-e^{-\delta}|V_t|\right|
 \le 2p_t E_t+O(N/D).
\tag{3}
\]
Taking expectations gives the second part of (2) at the next round.

For degree regularity, fix \(v\in V_t\) and condition also on its survival. This just forces all incident selections to be absent; all other selections remain independent with probability \(p_t\). For an incident edge \(f\ni v\), write \(J_f\) for the set of edges not containing \(v\) but meeting \(f\setminus\{v\}\). The indicator \(I_f\) that no element of \(J_f\) is selected is precisely the indicator that \(f\) remains, conditional on survival of \(v\). Put \(a_u=|d_t(u)-D_t|\). By subtracting edges through \(v,u\) and subtracting repeated counts of edges through two different vertices of \(f\setminus\{v\}\),
\[
\left||J_f|-(k-1)D_t\right|
 \le \sum_{u\in f\setminus\{v\}}a_u+k^2 C.
\tag{4}
\]
Thus the conditional mean of \(d_{t+1}(v)=\sum_{f\ni v} I_f\) differs from \(D_{t+1}\) by at most
\[
a_v+2p_t\sum_{f\ni v}\sum_{u\in f\setminus\{v\}}a_u
       +O_k(p_t C d_t(v)+d_t(v)/D).
\tag{5}
\]
Here we used \(D_{t+1}=D_t e^{-(k-1)\delta}\) and \((1-p_t)^{(k-1)D_t}=e^{-(k-1)\delta}+O(D^{-1})\).

We also have a uniform conditional variance bound \(o(D^2)\). The diagonal terms contribute at most \(D\). The number of ordered distinct pairs \(f,h\ni v\) sharing another vertex is at most \((k-1)D C\); bound their covariances above by \(1\). For the remaining pairs, \(J_f\cap J_h\) has at most \((k-1)^2 C\) elements, since every edge in the intersection contains a vertex of each of the disjoint sets \(f\setminus\{v\},h\setminus\{v\}\). For two Bernoulli absence indicators on sets of size \(a,b\) with overlap \(c\), the covariance is \((1-p_t)^{a+b-c}-(1-p_t)^{a+b}\le p_t c\). Hence
\[
\operatorname{Var}(d_{t+1}(v)\mid H_t,v\text{ survives})
 \le D+(k-1)DC+(k-1)^2p_tCD^2=o(D^2).
\tag{6}
\]
By Cauchy–Schwarz, conditional expected absolute error is at most the right side of (5) plus \(o(D)\), uniformly in \(v,H_t\). To sum over surviving vertices we can replace each survival probability by \(1\) in this nonnegative bound. The double sum of \(a_u\) over all \(v\) in (5) is exactly \((k-1)\sum_u d_t(u)a_u\le (k-1)D E_t\). Since \(p_tD=O(1)\), \(p_tC=o(1)\), this proves
\[
\mathbb E(E_{t+1}\mid H_t)\le O(1)E_t+o(ND).
\]
The induction proves (2). In particular the argument tracks average errors, not an event that all vertices have good degrees.

Let \(\mu_t=\mathbb E|S_t|\), \(\nu_t=\mathbb E|B_t|\), and \(\lambda_t=\mu_t-\nu_t=\mathbb E|M_t|\). By (2) and the degree-sum identity,
\[
\mu_t=p_t\mathbb E|E(H_t)|=\delta\alpha_t N/k+o(N).
\tag{7}
\]
Every selected edge is bad with conditional probability at most \(kD p_t\) given its own selection. The union bound suffices, even if some intersecting edges were counted twice. Thus
\[
\nu_t\le kDp_t\mu_t.
\tag{8}
\]
Put \(\nu=\sum_t\nu_t\), \(w=k\nu/N\). For a fixed terminal time \(L\) with \(T=\lceil L/\delta\rceil\), (7)–(8) yield \(w=O_{k,L}(\delta)+o(1)\) as the hypergraphs grow, uniformly for small \(\delta\) in the constant of the displayed bound. The \(o(1)\) here and below is taken at fixed \(\delta,T\). Finally
\[
\mathbb E(N-k|M|)/N\le \alpha_T+w+o(1).
\tag{9}
\]

### 2.2. Entropy accounting retaining the exact logarithmic coefficient

Let \(H(\cdot)\) denote Shannon entropy in nats. Write \(S=(S_t)_{t<T}\). Conditional independence within a round, and the fact the past selections determine \(H_t\), give
\[
\begin{aligned}
H(S)
 &=\sum_t\mathbb E|E(H_t)|h(p_t)\\
 &=\sum_t\mu_t\bigl[\log D+(k-1)\log\alpha_t-\log\delta+1\bigr]+o(N),
\end{aligned}
\tag{10}
\]
where \(h(x)=-x\log x-(1-x)\log(1-x)\), with \(h(0)=h(1)=0\). The error follows from \(h(p)=p\log(1/p)+p+O(p^2)\). Importantly, the coefficient \(\sum\mu_t\) of \(\log D\) is kept exact; replacing it by its limiting approximation could introduce an uncontrolled \(o(N)\log D\) error.

The trajectory \(S\) is recovered from the final matching \(M\), its edges' round labels, and the sequence \((B_t)_t\), because \(S_t=M_t\cup B_t\). Given \(M\), encode a round label independently for each edge using any fixed positive probability vector \(\pi=(\pi_t)\). By the entropy/cross-entropy inequality, the conditional entropy of the true round labels is at most \(-\sum_t\lambda_t\log\pi_t\). One may order the edges of \(M\) deterministically to define the label vector. Let \(L_0=ND/k\) be the number of original edges. Each \(B_t\) is a random subset of these edges. By entropy subadditivity over the membership indicators and concavity of \(h\),
\[
H(B_t)\le L_0h(\nu_t/L_0)\le \nu_t[\log(L_0/\nu_t)+1]
\tag{11}
\]
with zero contribution for \(\nu_t=0\). The second inequality follows from \(-(1-x)\log(1-x)\le x\). Therefore
\[
H(S)\le H(M)-\sum_t\lambda_t\log\pi_t+\sum_tH(B_t).
\tag{12}
\]
Subtract the terms in (11) and (12) from (10), and use \(\mu_t-\nu_t=\lambda_t\) and \(\sum_t\lambda_t=\mathbb E|M|\). The \(\log D\) terms cancel *exactly* except for \(\mathbb E|M|\log D\).

Take \(Z=\delta\sum_{t<T}\alpha_t\) and \(\pi_t=\delta\alpha_t/Z\). The resulting bound is
\[
\begin{aligned}
H(M)-\mathbb E|M|\log D
 \ge {}&\sum_t\mu_t[k\log\alpha_t+1-\log Z]\\
 &-\sum_t \nu_t[\log(\pi_t N/(k\nu_t))+1]-o(N).
\end{aligned}
\tag{13}
\]
The second sum is at most \(\nu[\log(N/(k\nu))+1]\): if \(\nu>0\), this follows by applying nonnegativity of relative entropy to the probability vectors \((\nu_t/\nu)_t\) and \((\pi_t)_t\). If \(\nu=0\) both sides are zero. Using (7) only in the bounded-coefficient first sum, we obtain
\[
\frac{k}{N}(H(M)-\mathbb E|M|\log D)
 \ge \sum_{t<T}\delta\alpha_t[k\log\alpha_t+1-\log Z]
      -w(1-\log w)-o(1).
\tag{14}
\]
The function at \(w=0\) is defined by continuity.

For fixed \(L>0\) and \(T=\lceil L/\delta\rceil\), first let the hypergraphs grow and then let \(\delta\downarrow0\). The sum in (14) converges to
\[
\int_0^L e^{-s}[1-ks-\log(1-e^{-L})]\,ds.
\tag{15}
\]
Also \(w\) tends to zero in this iterated limit by (8). Finally the integral tends to \(1-k\) as \(L\to\infty\), since \(\int_0^\infty e^{-s}ds=\int_0^\infty se^{-s}ds=1\). Equation (9) in the same limits makes the unmatched fraction arbitrarily small in expectation.

### 2.3. Extract a single near-spanning size

For the given \(\epsilon,\eta\), choose \(\beta>0\) sufficiently small that \(\beta(k+\eta)<\eta/4\). Choose \(L\) large so that (15) is within \(\eta/8\) of \(1-k\) and \(e^{-L}<\beta\epsilon/4\), then choose fixed \(\delta\) sufficiently small, and finally take the hypergraphs sufficiently large. Equations (9), (14), Markov's inequality and the limits just established ensure
\[
\Pr(|M|<(1-\epsilon)N/k)\le\beta,\qquad
\frac{k}{N}(H(M)-\mathbb E|M|\log D)\ge -(k-1+\eta/2).
\tag{16}
\]
There is no simultaneous limit or growing number of rounds here.

For \(m=|M|\), entropy conditional on \(m\) is at most \(\log P_m\), and \(H(m)\le\log(N/k+1)\). Because \(D\to\infty\) in simple hypergraphs implies \(N\to\infty\), we have
\[
\mathbb E\left[\frac{k}{N}(\log P_m-m\log D)\right]\ge -(k-1+\eta/2)-o(1).
\tag{17}
\]
For every possible \(m\), using \(\binom{L_0}{m}\) as an upper bound on \(P_m\),
\[
\log P_m-m\log D\le m\log(eN/(km))\le N/k.
\tag{18}
\]
For \(m=0\) use the limiting expression zero. If all sizes at least \((1-\epsilon)N/k\) violated (1), the left side of (17) would be at most
\[
-(k-1+\eta)+\beta(k+\eta)<-(k-1+3\eta/4),
\]
a contradiction for large hypergraphs. This proves Lemma 1. All estimates were for a fixed uniformity, fixed parameters and average degree errors. In particular no unjustified union bound over exponentially many vertices occurs.

## 3. Exact common-leftover product completion

Now fix the desired face dimension \(r\), put \(k=2^r\) and \(D_d=\binom dr\). The face hypergraph of \(Q_d\) is \(k\)-uniform and \(D_d\)-regular. Distinct vertices at Hamming distance \(j\) have codegree \(\binom{d-j}{r-j}\) if \(1\le j\le r\), and zero otherwise. The maximum is \(\binom{d-1}{r-1}=rD_d/d=o(D_d)\). Thus Lemma 1 applies for every fixed \(r\ge1\).

Write \(N=2^d\). Pick a size \(m\) supplied by Lemma 1, set \(y=1-km/N\in[0,\epsilon]\), and let \(u=yN\). There are at most \(\binom Nu\le\exp(Nh(y))\) possible exact uncovered sets. Some uncovered set \(U\) of size \(u\) is therefore shared by a family \(\mathcal F\) of matchings with
\[
\log|\mathcal F|\ge m\log D_d-(k-1+\eta)N/k-Nh(y).
\tag{19}
\]
This choice of a single common set is crucial; we do not require independent packings to happen to leave identical holes.

For any \(s\ge r\), identify \(Q_{d+s}=Q_d\times Q_s\). Independently choose an element of \(\mathcal F\) in each of the \(2^s\) layers \(Q_d\times\{z\}\), \(z\in Q_s\). The remaining vertices are exactly \(U\times Q_s\). Independently choose any of the \(f_r(s)\) perfect \(r\)-face partitions of \(\{x\}\times Q_s\) for each \(x\in U\). These faces are all legitimate coordinate \(r\)-faces and they cover the holes disjointly. This construction is injective: the faces of the resulting partition whose free coordinates lie in the first block recover the layer matchings, and those whose free coordinates lie in the second block recover the fibre packings. The two types are disjoint because \(r\ge1\). Hence
\[
f_r(d+s)\ge |\mathcal F|^{2^s} f_r(s)^u.
\tag{20}
\]
There is no loss of labels or division by a factorial.

Define the normalized logarithm \(a_j=k\,2^{-j}\log f_r(j)\) and deficit \(b_j=\log D_j-a_j\) for \(j\ge r\). Multiplying the logarithm of (20) by \(k/2^{d+s}\) and applying (19) gives
\[
a_{d+s}\ge (1-y)\log D_d-(k-1+\eta)-kh(y)+y a_s,
\]
or exactly
\[
b_{d+s}\le k-1+\eta+kh(y)
 +(1-y)\log(D_{d+s}/D_d)
 +y\log(D_{d+s}/D_s)+y b_s.
\tag{21}
\]
Notice that the small uncovered fraction is filled with genuine smaller-cube tilings, preserving its contribution to the leading logarithmic term. Filling it by a single predetermined tiling would not suffice with fixed \(y\).

## 4. Bootstrap the deficit and obtain the sharp lower bound

First take \(\epsilon=1/2,\eta=1\) in Lemma 1, and for total dimension \(j\) use \(s=\lfloor j/2\rfloor\), \(d=j-s\). For sufficiently large \(j\) both are at least \(r\), the lemma applies, and the two logarithmic ratios in (21) are bounded by a fixed constant depending on \(r\) (both converge to \(r\log2\)). Also \(h(y)\le\log2\). Thus for a fixed \(A>0\),
\[
b_j\le A+y b_s,\quad 0\le y\le1/2.
\]
Every \(f_r(j)\ge1\), by the standard partition into faces of a fixed orientation. Choose \(B\ge0\) at least \(2A\) and at least all finitely many \(b_j\) below the threshold where this recurrence applies. Strong induction on \(j\) gives \(b_j\le B\) for all \(j\ge r\).

Now choose any small fixed \(\theta\in(0,1/2)\) and take \(s=\lfloor\theta j\rfloor\), \(d=j-s\). For any fixed \(0<\epsilon\le1/2,\eta>0\), the counting lemma and (21) apply as \(j\to\infty\). Use \(y\le\epsilon\), the monotonicity of \(h\) on \([0,1/2]\), \(b_s\le B\), and \(\log D_j-\log D_{j-\lfloor\theta j\rfloor}\to r\log(1/(1-\theta))\), \(\log D_j-\log D_{\lfloor\theta j\rfloor}\to r\log(1/\theta)\). Both ratios are nonnegative. It follows that
\[
\limsup_{j\to\infty} b_j\le k-1+\eta+kh(\epsilon)
 + r\log\frac1{1-\theta}
 +\epsilon\left(r\log\frac1\theta+B\right).
\tag{22}
\]
For any tolerance choose \(\eta,\theta\) sufficiently small first and then \(\epsilon\) sufficiently small, keeping all fixed before taking the limit in \(j\). This proves \(\limsup b_j\le k-1\). In particular, no rate of the \(o(1)\) in Lemma 1 or of near-perfect coverage is needed.

## 5. Matching entropy upper bound (self-contained)

For completeness we prove the matching upper bound in the same general hypergraph setting. If there are no perfect matchings the upper bound is trivial; otherwise choose a uniform random perfect matching \(M\), and independently assign continuous independent uniform \([0,1]\) priorities to all vertices. Reveal the matching edge at each vertex in descending priority order. The vector of edges at all vertices determines \(M\).

At a vertex \(v\) already covered by an earlier reveal, its matching edge is known, with conditional entropy zero. Otherwise the matching edge has at most \(R_v\) possible values, where \(R_v\) is the number of incident edges avoiding all vertices covered by earlier reveals. This number is determined by the preceding revealed data, and is at least one on the event in question. By the chain rule, the entropy of \(M\) is at most the sum of the expected \(\log R_v\) on these events, averaged over orders.

For each fixed realized \(M\), call an edge \(f\) bad if it contains two vertices in one matching edge of \(M\); let \(b_v(M)\) be the number of bad edges incident to \(v\). The sum over \(v\) is bounded by
\[
\sum_v b_v(M)\le k (N/k)\binom k2 C=N\binom k2 C.
\tag{23}
\]
Indeed each bad edge is counted by some pair in some matching edge, and every such pair has codegree at most \(C\). Conditional on \(M\) and the priority \(t\) at \(v\), the event that \(v\) is first in its own matching edge has probability \(t^{k-1}\). On this event, for a good edge \(f\ni v\), its other \(k-1\) vertices lie in distinct matching edges different from \(M(v)\). All their matching-edge vertices must have priorities below \(t\) for \(f\) still to be available. These are \(k(k-1)\) independent priorities unaffected by conditioning on the event at \(v\), so the probability is \(t^{k(k-1)}\). For bad edges use the upper bound \(1\). Jensen's inequality for \(\log\) conditional on this event gives
\[
\mathbb E(\log R_v\mid M,t,v\text{ first})\le
\log(b_v(M)+Dt^{k(k-1)}).
\]
A second Jensen application over the uniform vertex and \(M\), using (23), yields
\[
\log P_{N/k}\le N\int_0^1 t^{k-1}
 \log\!\left(Dt^{k(k-1)}+\binom k2 C\right)dt.
\tag{24}
\]
Here conditional on any \(M\) the first-event probability is the same \(t^{k-1}\), so no biased distribution of \(M\) enters. Actual matching edges themselves are bad, ensuring the logarithm of the candidate count is well-defined.

Since \(C/D\to0\), the integral in (24) equals
\[
\frac{\log D}{k} + k(k-1)\int_0^1 t^{k-1}\log t\,dt+o(1)
 =\frac{\log D-(k-1)}{k}+o(1).
\]
Dominated convergence for the error follows from \(0\le\log(t^a+c)-a\log t\le\log 2-a\log t\) for \(0<t\le1,\ 0\le c\le1,\ a=k(k-1)\), multiplied by \(t^{k-1}\). The elementary integral of \(t^{k-1}\log t\) is \(-1/k^2\).

Applying this to the coordinate-face hypergraph gives \(\liminf b_j\ge k-1\). Together with (22), \(b_j\to k-1\), completing the theorem. \(\square\)

## 6. Scope, known ingredients and review obligations

The result is a complete *candidate* for the original all-fixed-\(r\) asymptotic; the constant is determined even for \(r\ge3\). It does not assert a uniform error as \(r\) grows with \(d\), or a quantitative rate in \(d\). The separate local absorber theorem is not needed for this proof.

The random-selection process is the classical nibble idea and the entropy upper bound is the standard matching reveal method, not claimed novel in isolation. Related counting work includes A. S. Asratian and N. N. Kuzjurin, "On the number of nearly perfect matchings in almost regular uniform hypergraphs", Discrete Math. 207 (1999), 1–8, DOI 10.1016/S0012-365X(99)00127-2 (abstract retrieved; exact constants not established here), and the conflict-free matching counting theorem of Glock–Joos–Kim–Kühn–Lichev, which has a global size/degree condition in the formulation quoted in arXiv:2609.11006, Lemma 2.4. Our finite-round Lemma 1 is proved directly to avoid relying on either uninspected constants or that size condition. The novel route to check for priority is the common-leftover fibre completion (20) and deficit bootstrap (21)–(22), together with the applicability of the precise near-perfect count. The source abstract confirms only a leading uniform-face asymptotic; direct full-document retrieval failed on 10 December 2026. Targeted searches did not locate the exact second-order formula elsewhere, but independent original-source and prior-literature inspection is still mandatory.

Independent reviewers should specifically reconstruct (4)–(6), the lossless \(\log D\) entropy cancellation in (10)–(14), extraction of one fixed size (16)–(18), injectivity of (20), and the bounded-deficit induction before passing to small \(\theta,\epsilon\). The proof is analytic and uses only elementary probability, finite entropy and calculus; no computational or Lean formalization of this asymptotic theorem is claimed.
