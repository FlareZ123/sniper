# Quantitative entropy curve at prescribed matching densities

Director, 2026-12-10. Author-level companion theorem, not another solution to the verified original P8.1. Independent mathematical and priority review pending; analytic proof, not fully Lean formalized.

**Theorem.** Fix \(k\ge2\). For a finite simple \(k\)-uniform \(D\)-regular hypergraph on \(N\) vertices with maximum pair codegree \(C\), put \(\tau=(C+1)/D\), \(c=1/(400k^2)\). Write \(P_m\) for the number of unordered matchings of exactly \(m\) edges, \(x=km/N\), and
\[
 F_k(x)=-(k-1)x-x\log x-k(1-x)\log(1-x)
\]
with \(0\log0=0\). For sufficiently small \(\tau\), uniformly in \(0\le m\le N/k\),
\[
 Q_m:=\frac{k}{N}(\log P_m-m\log D)\le F_k(x)+O_k(\tau^c).
 \tag{1}
\]
If \(x\le1-\tau^c\), the reverse inequality with error \(-O_k(\tau^c)\) holds and \(P_m>0\). At \(m=\lfloor(1-\tau^c)N/k\rfloor\) this gives coverage \(1-O_k(\tau^c)\) and \(\log P_m\ge m\log D-(N/k)(k-1+O_k(\tau^c))\). There is **no** global size hypothesis relating \(\log N\) to \(D\), and the size is prescribed. No perfect-matching lower bound for arbitrary hypergraphs is asserted.

## 1. Degree-capped growing-round nibble

This extends the [fixed-round entropy argument](../../hypercube-subcube-partition-second-order/im-results/second-order-proof-director.md). The degree cap keeps the deficit recurrence stable over a growing number of rounds. Fix
\[
 \gamma=1/(100k^2),\quad\delta=\tau^\gamma,\quad L=\gamma\log(1/\tau),\quad
 \alpha_t=e^{-\delta t},\quad D_t=D\alpha_t^{k-1}.
\]
Run any integer \(1\le T\le\lceil L/\delta\rceil\). Simplicity gives \(D\le N^{k-1}\), hence \(N\ge\tau^{-1/(k-1)}\); \(D\ge1/\tau\). Throughout, \(D_t\ge e^{-(k-1)\delta}D\tau^{(k-1)\gamma}\) and \(p_t=\delta/D_t\le1/2\) for small \(\tau\).

Start at \(H_0=H,V_0=V\). At round \(t\), the active hypergraph \(H_t\) on \(V_t\) has degrees \(d_t(v)\le\lfloor D_t\rfloor\). Select each current edge independently with probability \(p_t\), producing \(S_t\). Keep as matching edges \(M_t\) the selected edges disjoint from every other selected edge; set \(B_t=S_t\setminus M_t\). Remove all vertices of every selected edge, including bad edges. On the surviving induced hypergraph delete edges greedily in a fixed order until all degrees are at most \(\lfloor D_{t+1}\rfloor\). This yields \(H_{t+1}\), with no further vertex removal. The entire pruning is a deterministic function of the selected-edge history. Then \(M=\bigcup_{t<T}M_t\) is a matching.

Put \(a_v=D_t-d_t(v)\ge0\), \(A_t=\sum_{v\in V_t}a_v\). Condition on \(H_t\) and on vertex \(v\) surviving, meaning exactly that all edges through \(v\) were unselected. All other edge selections remain independent. For \(f\ni v\) let \(J_f\) be edges not through \(v\) meeting \(f\setminus v\). The indicator of survival of \(f\) is nonselection of all of \(J_f\). Union bounds and subtraction of intersections give
\[
 (k-1)D_t-\sum_{u\in f\setminus v}a_u-k^2C\le |J_f|\le(k-1)D_t.
\]
Let \(Y_v\) be the surviving degree before capping. Its conditional expectation is the sum of \((1-p_t)^{|J_f|}\) over \(f\ni v\). The function \(s\mapsto(1-p)^s\) on nonnegative reals has Lipschitz constant \(\le2p\), and \((1-p_t)^{(k-1)D_t}=e^{-(k-1)\delta}+O_k(\delta^2/D_t)\). Consequently
\[
 \mathbb EY_v\ge D_{t+1}-a_v-O_k(\delta^2),\quad
 \mathbb EY_v\le D_{t+1}+2p_t\sum_{f\ni v}\sum_{u\in f\setminus v}a_u+2k^2\delta C .
\]
There are at most \((k-1)D_tC\) ordered distinct pairs \(f,g\ni v\) sharing another vertex. For pairs sharing only \(v\), \(|J_f\cap J_g|\le(k-1)^2C\). For independent Bernoulli trials the covariance of two nonselection indicators is at most the probability of a selection in their common trials, hence at most \(p_t|J_f\cap J_g|\). Thus
\[
 \operatorname{Var}Y_v\le D_t+(k-1)D_tC+(k-1)^2p_t C D_t^2\le K_k D_t(C+1).
\]
Using \(\mathbb E|Y_v-\mathbb EY_v|\le\sqrt{\operatorname{Var}Y_v}\) and \(\delta C\le D\sqrt\tau\), the conditional expected positive pre-cap deficit is at most \(a_v+O_k(D\sqrt\tau)\); positive excess is at most \(2p_t\sum_{f\ni v}\sum_{u\in f\setminus v}a_u+O_k(D\sqrt\tau)\). Sum over currently active vertices, bounding each survival probability by one.

Each greedy deletion decreases the sum of positive integer excesses above the floor cap by at least one, so the deletion count is at most the sum of pre-cap positive excesses above \(D_{t+1}\) plus \(N\). Each deletion increases positive deficits by at most \(k\). Also
\[
 \sum_v\sum_{f\ni v}\sum_{u\in f\setminus v}a_u
 =(k-1)\sum_u d_t(u)a_u\le(k-1)D_tA_t.
\]
Since \(D\sqrt\tau\ge1\), this proves
\[
 \mathbb E(A_{t+1}\mid H_t)\le(1+K_0\delta)A_t+O_k(ND\sqrt\tau),
 \qquad K_0=2k(k-1). \tag{2}
\]
Starting at \(A_0=0\), sum the geometric recurrence to obtain
\[
 \frac{\mathbb EA_t}{ND_t}\le O_k(\delta^{-1}\sqrt\tau e^{(K_0+k-1)\delta t})
 =O_k(\tau^{1/2-\gamma(K_0+k)})=O_k(\tau^{1/3}). \tag{3}
\]
No union bound over vertices is required.

For the active size, conditional survival probability is \((1-p_t)^{d_t(v)}\), within \(2p_t a_v+O(\delta^2/D_t)\) of \(e^{-\delta}\). Survival covariance for distinct vertices is at most \(p_t d_t(v,w)\), and summed ordered codegrees equal \((k-1)\sum_v d_t(v)\le(k-1)ND_t\). The conditional variance of \(|V_{t+1}|\) is therefore at most \(kN\). For \(e_t=\mathbb E||V_t|/N-\alpha_t|\),
\[
 e_{t+1}\le e^{-\delta}e_t+2\delta\frac{\mathbb EA_t}{ND_t}+O_k(\delta^2/D_t)+\sqrt{k/N}.
\]
Sum at most \((L+\delta)/\delta\) steps: \(e_t=O_k((L+1)(\tau^{1/3}+\delta/D_{\min}+\delta^{-1}N^{-1/2}))=O_k(\tau^{2\gamma})\), since each power exceeds \(2\gamma\). Let \(\mu_t=\mathbb E|S_t|\), \(\nu_t=\mathbb E|B_t|\). Degree summation and a union bound conditional on each edge being selected give
\[
 \mu_t=\frac{\delta N}{k}(\alpha_t+O_k(\tau^{2\gamma})),\qquad \nu_t\le kD_tp_t\mu_t=k\delta\mu_t. \tag{4}
\]
In particular \(\sum_t\mu_t=O_k(N)\) and \(w=k\sum_t\nu_t/N=O_k(\delta)\). At most \(k\sum_t|B_t|\) removed vertices fail to be covered by the final matching. With \(x_0=1-\alpha_T\),
\[
 \mathbb E|k|M|/N-x_0|=O_k(\tau^\gamma). \tag{5}
\]

## 2. Entropy lower bound with exact cancellation

Entropy is in nats. Conditional independence and deterministic pruning give
\[
 H((S_t)_{t<T})=\sum_t\mathbb E|E(H_t)|h(p_t)
 =\sum_t\mu_t[\log D+(k-1)\log\alpha_t-\log\delta+1]+O_k(N\tau^\gamma),
\]
where \(h(p)=-p\log p-(1-p)\log(1-p)\). Use \(h(p)=p\log(1/p)+p+O(p^2)\), (4), and \(\max p_t=O_k(\tau^{1-(k-2)\gamma})\).

The trajectory is determined by the final matching \(M\), the round label of each of its edges, and the bad-edge sets \(B_t\). Encode labels using probabilities \(\pi_t=\delta\alpha_t/Z\), \(Z=\delta\sum_{t<T}\alpha_t\); cross entropy bounds conditional label entropy by \(-\sum_t(\mu_t-\nu_t)\log\pi_t\). Each \(B_t\) lies in the original universe of \(ND/k\) edges, so binary entropy subadditivity and concavity give \(H(B_t)\le\nu_t[\log(ND/(k\nu_t))+1]\). Zero terms use continuity. Subtract these bounds: every unwanted \(\log D\) coefficient cancels exactly, including discarded edges. Relative entropy gives \(\sum_t\nu_t\log(\pi_t N/(k\nu_t))\le(\sum_t\nu_t)\log(N/(k\sum_t\nu_t))\). Consequently
\[
 \frac{k}{N}(H(M)-\mathbb E|M|\log D)
 \ge \frac{k}{N}\sum_t\mu_t[k\log\alpha_t+1-\log Z]
 -w(1-\log w)-O_k(\tau^\gamma). \tag{6}
\]
Only now approximate \(\mu_t\) by (4). Since \(Z\ge\delta\), \(t\delta\le L+\delta\), the total error is \(O_k(\tau^{2\gamma}(L+1+|\log\delta|)^2)=O_k(\tau^\gamma)\). Also \(Z=x_0\delta/(1-e^{-\delta})=x_0(1+O(\delta))\). The Riemann sum for \(e^{-s}(1-ks-\log x_0)\) differs from its integral by \(O_k(\delta(1+|\log x_0|))\), by integration of the absolute derivative. Here \(x_0\ge1-e^{-\delta}\). The integral from 0 to \(T\delta\) is
\[
 x_0(1-\log x_0)-k[x_0+(1-x_0)\log(1-x_0)]=F_k(x_0).
\]
So (6) is at least \(F_k(x_0)-O_k(\tau^\gamma\log(1/\tau))\).

## 3. Extraction at every prescribed density

Fix \(m\) with \(x=km/N\le1-\tau^c\); put \(a=\tau^{\gamma/3}\). For small \(\tau\), \(4a\le\tau^c\). Choose the least positive \(T\) with \(x_0=1-e^{-\delta T}\ge x+2a\). This exists within the allowed horizon since its final density is at least \(1-\tau^\gamma\); each grid increment is \(\le\delta\), hence \(x_0\le x+3a\).

The binomial bound \(P_i\le\binom{ND/k}{i}\) implies \(Q_i\le y\log(e/y)\le1\) for \(y=ki/N\), including zero. Since \(H(M)\le\log(N/k+1)+\mathbb E\log P_{|M|}\), (6) gives
\[
 \mathbb E Q_{|M|}\ge F_k(x_0)-O_k(\tau^\gamma\log(1/\tau)+\log(N+1)/N).
\]
The last size-entropy term is \(O_k(\tau^\gamma)\) from simplicity. By (5) and Markov, \(G=\{|k|M|/N-x_0|\le a\}\) has complement probability \(O_k(\tau^{2\gamma/3})\). Using \(Q_i\le1\) and boundedness of \(F_k\), conditioning on \(G\) leaves a lower bound \(F_k(x_0)-O_k(\tau^{2\gamma/3}+\tau^\gamma\log(1/\tau))\). Some realized size \(m'\) on \(G\) meets this bound, with \(m'\ge m\) and \(z=k(m'-m)/N\le4a\). Every \(m'\)-matching has an \(m\)-submatching and each \(m\)-matching has at most \(\binom{ND/k}{m'-m}\) extensions. Thus
\[
 Q_m\ge Q_{m'}-z\log(e/z)
\]
with exact cancellation of \((m'-m)\log D\). The function \(F_k\) has uniform modulus \(O_k(u\log(e/u))\) for differences at most \(u\le1/2\) (integrate the logarithmic derivatives of \(v\log v\) and \((1-v)\log(1-v)\)). This proves \(Q_m\ge F_k(x)-O_k(\tau^{\gamma/3}\log(1/\tau))\), which is the claimed \(O_k(\tau^c)\) error. It also proves \(P_m>0\).

## 4. Quantitative perfect-matching upper bound, parallel copies permitted

For a \(k\)-uniform multihypergraph on \(n\) vertices, counting labelled parallel edge copies as different choices, with degrees at most \(\Delta>0\) and pair codegrees at most \(C_0\), let \(P\) count perfect matchings. If positive, choose a uniform perfect matching, independently assign iid uniform [0,1] vertex priorities, and reveal matched edges by descending priority, revealing nothing new at vertices already covered by a revealed edge. At the first vertex of an actual matching tile the conditional entropy of its revealed edge is at most the log of the number of incident copies with all vertices unrevealed. Conditional on the entire matching and vertex priority \(t\), the event this vertex is first in its own tile has probability \(t^{k-1}\). A good incident edge has at most one vertex in each actual tile; its other \(k-1\) vertices belong to \(k-1\) distinct other tiles. All \(k(k-1)\) vertices in these tiles must have priorities below \(t\) for the edge to be available, independently of the first event. This has probability \(t^{k(k-1)}\). Bound all bad copies by their count \(b_v\). Jensen over priorities and then over vertices and actual matchings, using \(\sum_v b_v\le n\binom{k}{2}C_0\) (charge each bad copy to a pair in an actual tile and count its \(k\) incident vertices), gives
\[
 \log P\le n\int_0^1t^{k-1}\log[\Delta t^{k(k-1)}+\tbinom{k}{2}C_0]\,dt.
\]
The first-event probability is identical at all vertices, irrespective of matching, so these Jensen steps have uniform weights. With \(u=t^k\),
\[
 \log P\le\frac nk[\log\Delta-(k-1)+O_k((C_0/\Delta)^\beta)],\quad
 \beta=1/(2(k-1)). \tag{7}
\]
Indeed \(\int_0^1\log(1+b/u^{k-1})\,du\le b^\beta/\beta\int_0^1u^{-1/2}\,du\), via \(\log(1+z)\le z^\beta/\beta\). Regularity is not required.

## 5. Dummy completion for upper bound at partial densities

For \(0<m<N/k\) put \(s=N-km>0,\ q=(k-1)s\). Add \(q\) new dummy vertices and use two kinds of edges: each original edge with \(A=(N-s)\binom q{k-1}\) labelled parallel copies, and each set consisting of one real vertex plus \(k-1\) dummies with \(B=Ds\) labelled copies. This multihypergraph has \(N+q=k(m+s)\) vertices and is exactly regular of degree
\[
 \Delta=DN\binom q{k-1},\quad AD=x\Delta,\quad B\binom q{k-1}=(1-x)\Delta .
\]
At a dummy the degree is \(BN\binom{q-1}{k-2}=\Delta\). The relative real-real codegree is at most \(xC/D\), real-dummy is exactly \(1/N\), and dummy-dummy for \(k\ge3\) is \((k-2)/(q-1)\); for \(k=2\) it is zero. Thus maximum relative codegree is \(O_k(\tau+1/s)\).

Every perfect matching uses exactly \(s\) dummy edges and \(m\) original edges. Conversely, after an original \(m\)-matching is chosen, there are exactly \(q!/((k-1)!)^s\) ways to distribute the dummies into groups indexed by the unmatched real vertices, and independent choices of parallel copies. Its perfect count is exactly
\[
 P_m A^m B^s\,q!/((k-1)!)^s. \tag{8}
\]
Apply (7) to (8), subtract the factors, and use
\[
 s\log\binom q{k-1}+s\log((k-1)!)-\log q!\le q\log q-\log q!\le q=(k-1)s
\]
(the last inequality follows by integration of \(\log t\) from 1 to \(q\)). We obtain
\[
 \log P_m\le m\log D-m\log x-s\log(1-x)-(k-1)m+O_k(N(\tau+1/s)^\beta).
\]
If \(s\ge N\tau^c\), the normalized error is \(O_k(\tau^c)\) because \(N\ge\tau^{-1/(k-1)}\) and \(\beta\min(1,1/(k-1)-c)>c\). If \(s<N\tau^c\), encode the exact uncovered set and apply (7) to the induced hypergraph on the \(km\) covered vertices with degree upper bound \(D\), codegree \(C\). At most \(\exp(Nh(x))\) uncovered sets exist, so \(Q_m\le-(k-1)x+kh(x)+O_k(\tau^\beta)\). Its difference from \(F_k(x)\) is \(-(k-1)x\log x\le(k-1)(1-x)\le(k-1)\tau^c\). This includes \(s=0\); \(m=0\) is trivial and zero matching counts satisfy every upper bound. This completes the proof.

## 6. Consequences and scope

For fixed scaled fugacity \(\lambda>0\), define \(Z_H(\lambda)=\sum_m P_m(\lambda/D)^m\). The theorem gives
\[
 \frac{k}{N}\log Z_H(\lambda)=\max_{0\le x\le1}[F_k(x)+x\log\lambda]+O_{k,\lambda}(\tau^c)
 =-(k-1)x_\lambda-k\log(1-x_\lambda)+O_{k,\lambda}(\tau^c),
\]
where \(x_\lambda\in(0,1)\) uniquely solves \(x_\lambda=\lambda(1-x_\lambda)^k\), since \(F'_k(x)=\log((1-x)^k/x)\) is strictly decreasing. The lower bound applies at the nearest grid size for small \(\tau\), and summing at most \(N+1\) terms costs \(O(\log(N+1)/N)\). At fixed positive distance from \(x_\lambda\), strict concavity gives exponential suppression \(\exp(-\Omega_{k,\lambda,\varepsilon}(N))\) under the Gibbs matching measure as \(\tau\to0\).

For fixed \(r\)-dimensional subcube tiles, \(k=2^r\) (or \(q^r\) for a fixed alphabet) and \(\tau=O(1/d)\). The previous product recursion may use the theorem on \(d-s\) coordinates with \(s=\lfloor d^{1-c/2}\rfloor\) reserve coordinates. Partitioning the leftover fibres by a fixed-orientation tiling costs \(O(d^{-c}\log d)\) in normalized entropy; the degree change is \(O(s/d)\), and choosing the common uncovered set costs \(O(d^{-c}\log d)\). Thus the alternate product method itself has a polynomial convergence error \(O(d^{-c/2})\) in the normalized second-order term. The canonical cube-specific reflection proofs already have stronger specialized bounds, so this is not a new original cube result.

**Prior work and verification:** Asratian–Kuzjurin, *On the number of nearly perfect matchings in almost regular uniform hypergraphs* (1999); Glock–Joos–Kim–Kühn–Lichev, *Conflict-free hypergraph matchings* (2024); classical low-codegree nibble existence theorems including Vu. The new proof here is the degree-capped, growing-round entropy calculation with no global size hypothesis, its exact-density extraction, and the dummy-copy completion yielding the full entropy curve. No assertion of literature priority is made: the full earlier quantitative counting theorems need comparison. The proof does not invoke an external counting theorem with an unverified hypothesis. The exponent is intentionally conservative. This does not change the verified distinct-original count. Review (2), entropy cancellation in (6), and multiplicity in (8); then seek better rates and mixed-type extensions.
