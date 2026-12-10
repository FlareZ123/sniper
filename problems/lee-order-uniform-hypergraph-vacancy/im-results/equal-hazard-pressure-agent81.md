# Order-uniform sharp matching pressure in low-codegree regular hypergraphs

Agent 81, 10 December 2026. **Complete author-level candidate for Hyunwoo Lee, arXiv:2611.17197v1, Question 9.2.** Independent mathematical reviews, exact source confirmation and external-priority clearance pending. Not an internally verified original-problem solution.

## 1. Statement and relationship to the original question

Let $H=(V,E)$ be a finite simple $k$-uniform $D$-regular hypergraph, $N=|V|>0$, with maximum pair-codegree at most $C$. All edges are distinct $k$-element sets. Let $\mathcal M(H)$ be the set of matchings, including the empty matching, and put
\[
 Z_H(\lambda)=\sum_{M\in\mathcal M(H)}\lambda^{|M|},\quad
 U(M)=N-k|M|.
\]
For a Gibbs matching with activity $\lambda>0$, its probability is $\lambda^{|M|}/Z_H(\lambda)$. All logarithms are natural. Write $h(x)=-x\log x-(1-x)\log(1-x)$, with zero terms interpreted continuously.

**Theorem.** Fix $k\ge3$ and $0\le\gamma<1/k$. Uniformly over all such $H$ with $D\to\infty$ and $C\le D^\gamma$, and uniformly over $\lambda$ in each compact subinterval of $(0,\infty)$,
\[
 \log Z_H(\lambda)
 =\frac Nk[\log(\lambda D)-(k-1)]
   +N(\lambda D)^{-1/k}+o_k(ND^{-1/k}).                       \tag{1}
\]
(The implicit convergence rate may depend on $k,\gamma$ and the compact activity interval, but not on $N$ or $H$.) In particular
\[
 \mathbb E_\lambda U=(1+o(1))N(\lambda D)^{-1/k}.             \tag{2}
\]
For linear $H$, $C=1$, and $\lambda=1$ this gives
\[
 \sup_{H\ {\rm linear},\ k\text{-uniform},\ D\text{-regular}}
 \left|\frac{\mathbb E U}{ND^{-1/k}}-1\right|\to0 .
\]
No lower bound on $D$ in terms of $N$ is imposed.

This last assertion is the full statement of Question 9.2 of H. Lee, [Matching statistics in regular hypergraphs and applications, arXiv:2611.17197v1](https://arxiv.org/abs/2611.17197v1), submitted 12 November 2026; [indexed printed p.56](https://arxiv.cnoctave.top/pdf/2611.17197#page=56). The question asks for the asymptotic mean of the number of uncovered vertices in a uniform matching, for fixed $k\ge3$, uniformly over all regular linear hypergraphs, with no order/degree restriction. The paper establishes this under polynomial degree in the order; its Question 9.2 notes the unrestricted order-uniform bound of A. Gupta, [arXiv:2609.26133](https://arxiv.org/abs/2609.26133), of order $N\log\log D/\log D$. The pointwise version of Kahn's conjecture is false for $k\ge3$; this proof concerns only the mean and law of the *total* vacancy. Direct PDF/HTML retrieval failed in this environment; the indexed exact equation and scope were obtained. The bounded literature search found no resolution of Q9.2 independent of the present route; this is not a novelty certificate.

The new step is a continuous-time, equal-hazard deletion process. No all-vertex concentration, regular completion, local lemma, minimum residual degree, or union bound over the order is needed. It gives a high-entropy source matching whose expected vacancy is already $o(ND^{-1/k}/\log D)$. The entropy-thinning method of Lee then supplies the first correction; we give a self-contained reconstruction bound by pair-codegree charging. The upper bound uses random tile order, as in Agent 100's [weighted entropy upper bound](../../subcube-tiling-second-order/im-results/anisotropic-product-boxes-agent100.md), which we also prove here in this specialization.

## 2. Equal-hazard random matching: pointwise rate balance and small mean deficit

It is enough to consider $D$ large, $1\le C<D$, since nonempty $D$-regular $k$-graphs with $D>0,k\ge2$ have a pair of positive codegree. Put
\[
 \alpha_s=e^{-s},\quad D_s=D\alpha_s^{k-1},\quad
 T=\frac{\log(D/C)}{k-1},\quad \xi=\alpha_T=(C/D)^{1/(k-1)} .
\]
Thus $D_s\ge C$ for $0\le s\le T$. Start with all vertices alive. At time $s$, let $A_s$ denote the alive set, $H_s=H[A_s]$ the induced hypergraph, and $d_s(v)$ its degree at $v\in A_s$. Each available original edge $e\in E(H_s)$ is selected at rate
\[
 r_e(s)=1/\max(D_s,\max_{v\in e}d_s(v)).
\]
Upon this event add $e$ to the matching and delete its $k$ vertices. Also delete each alive vertex $v$ as a singleton at rate
\[
 b_v(s)=1-\sum_{e\in E(H_s):v\in e}r_e(s).
\]
These are nonnegative rates: each summand for $v$ is at most $1/\max(D_s,d_s(v))$, hence their sum is at most one. Every alive vertex therefore has total deletion hazard *exactly one*. Every selected edge has rate at most $1/D_s$, and all rates are at most one. The process is finite-state with bounded time-dependent jump rates. For example construct it by thinning a rate-$N$ Poisson process with labelled transitions of probabilities equal to their current rates divided by $N$ and the remaining probability for no jump. The total transition rate is at most $N$, since each actual transition deletes at least one vertex and the sum of vertex hazards is $|A_s|$. Thus the process exists without explosion, and at most $N$ genuine transitions occur. Between jumps the available degrees are constant and the rates continuous in $s$. All quantities below are expectations under this process.

**Joint survival.** For a fixed $j$-element set $S\subseteq V$, while all its vertices are alive, its hazard of losing at least one vertex lies between
\[
 j-\binom j2 C/D_s\quad\text{and}\quad j.                     \tag{3}
\]
Indeed the sum of the $j$ individual hazards is $j$; the union rate is at most this sum and at least this sum minus the sum of pairwise overlap rates (the first two Bonferroni inequalities, applied to nonnegative event rates). Two fixed alive vertices occur together in at most $C$ available edges of rates at most $1/D_s$, and no singleton event contains both. The lower bound in (3) need not be positive, which does not affect its validity. Let $q_S(s)=\Pr(S\subseteq A_s)$. By conditioning on the current state the derivative is $q'_S(s)=-\mathbb E[1_{S\subseteq A_s}\,(\text{union hazard})]$; equivalently the integrated equation follows from the bounded transition intensities. Solving the two scalar differential inequalities with $q_S(0)=1$ gives
\[
 e^{-js}\le q_S(s)\le
 e^{-js}\exp\left(\binom j2\int_0^s C/D_t\,dt\right)
 \le \alpha_s^j\exp\left(\binom j2\,C/[(k-1)D_s]\right).
                                                                    \tag{4}
\]
In particular $q_{\{v\}}(s)=\alpha_s$ exactly. For fixed $j\le 2k-1$ and $0\le s\le T$, (4) differs from $\alpha_s^j$ by a relative factor between 1 and $1+O_k(C/D_s)$, since $C/D_s\le1$.

**Conditional degree fluctuations.** Fix $v$ and condition on $v\in A_s$. Write $d=d_s(v)$ and $a=D_s$. Each of its original $D$ incident edges survives exactly when its $k$ vertices survive. By (4) divided by $\alpha_s$,
\[
 a\le \mathbb E[d\mid v\in A_s]\le a(1+O_k(C/a)).
\]
For the second moment expand $d^2$ into the diagonal and ordered distinct pairs of incident original edges. If the two edges meet only at $v$, their union has $2k-1$ vertices, so their conditional joint survival probability is at most $\alpha_s^{2k-2}(1+O_k(C/a))$. There are at most $D^2$ such ordered pairs. For pairs sharing another vertex there are at most $(k-1)DC$ possibilities: after choosing the first edge, choose one of its other vertices and a second edge through this vertex and $v$. Their conditional joint survival probability is at most that of the first edge, hence $O_k(\alpha_s^{k-1})$. The diagonal contributes $O_k(a)$, and $C\ge1$. Consequently
\[
 \mathbb E[d^2\mid v\in A_s]\le a^2+O_k(Ca),\qquad
 \mathbb E[(d-a)^2\mid v\in A_s]\le O_k(Ca).
                                                                    \tag{5}
\]
The second inequality uses the lower bound on $\mathbb E d$. Cauchy–Schwarz and $\Pr(v\in A_s)=\alpha_s$ give
\[
 \mathbb E\sum_{v\in A_s}|d_s(v)-D_s|
 \le O_k(N\alpha_s\sqrt{CD_s}).                               \tag{6}
\]
No independence between alive vertices or different degrees was asserted.

**Singleton loss.** Let $R(s)=\sum_e r_e(s)$ and $B(s)=\sum_{v\in A_s}b_v(s)$, both random functions of the state. Rate balance gives $kR+B=|A_s|$. For each available edge,
\[
 1/D_s-r_e
 \le \sum_{v\in e:\ d_s(v)>D_s}\frac{d_s(v)-D_s}{D_s d_s(v)}.
\]
Indeed the left side is the maximum of the summands (including zero for vertices below the target). Summing over available edges cancels the denominators $d_s(v)$:
\[
 \sum_e(1/D_s-r_e)\le D_s^{-1}\sum_{v\in A_s}(d_s(v)-D_s)_+.
\]
Since $k|E(H_s)|=\sum_{v\in A_s}d_s(v)$,
\[
 B(s)=D_s^{-1}\sum_{v\in A_s}(D_s-d_s(v))
       +k\sum_e(1/D_s-r_e)
 \le \frac{k}{D_s}\sum_{v\in A_s}|d_s(v)-D_s|.
\]
Using (6), the expected number $b$ of actual singleton deletions up to $T$ satisfies
\[
 b=\int_0^T\mathbb E B(s)\,ds
 \le O_k(N\sqrt{C/D})\int_0^T e^{(k-3)s/2}\,ds
 \le
 \begin{cases}
 O_k(N\xi\log(D/C)),& k=3,\\
 O_k(N\xi),& k\ge4 .
 \end{cases}                                                     \tag{7}
\]
Here $\sqrt{C/D}=\xi^{(k-1)/2}$ and $e^T=1/\xi$. The last bound is uniform in $N$. Let $M$ be the matching of selected original edges at time $T$, and $U_0=V\setminus V(M)$ its uncovered set. It consists of the singleton-deleted vertices and the vertices still alive, disjointly. Hence
\[
 q_0=\mathbb E|U_0|/N=b/N+\xi=O_k(\xi(1+\log(D/C))).           \tag{8}
\]
Under $C\le D^\gamma,\ \gamma<1/k$,
\[
 q_0\log D+h(q_0)+(b/N)\log T=o(D^{-1/k}),                    \tag{9}
\]
because $\xi\le D^{-(1-\gamma)/(k-1)}$ and $(1-\gamma)/(k-1)>1/k$. This also follows with harmless factors of $\log^2 D$ from the elementary monotonic bounds on $x\log(1/x)$ near zero. We take $D$ large enough that $T\ge1$ throughout.

## 3. Sharp entropy of the source matching, without discretizing time

Write $F$ for the set of singleton-deleted vertices, and attach its deletion time to each $v\in F$ and selection time to each $e\in M$. The complete jump history is equivalent, outside the zero-probability ties, to $(M,F,(s_e),(s_v))$: sort these labelled times to recover each transition and the current state. On the disjoint union of these labelled finite-dimensional cubes use counting measure on the discrete sets $(M,F)$ and product Lebesgue measure on their times. This is equivalent to ordered jump-time coordinates by a coordinate permutation of Jacobian 1 on each ordering chamber; there is no factorial factor. Put $\Lambda(s)=R(s)+B(s)$. The standard jump density, obtained by multiplying the waiting-time survival factors and each transition rate, is
\[
 P(\text{path})=\exp(-\int_0^T\Lambda(s)\,ds)
    \prod_{e\in M}r_e(s_e)\prod_{v\in F}b_v(s_v).
\]
All rates here are evaluated in the state just before the transition. A realized positive-density path has positive rates at its actual jumps. The expectation of its negative log density, denoted $H_{\rm path}$, is finite: $\Lambda\le N$, and the expectation of the sum of $-\log r$ over jumps is the time integral of the sum of $-r\log r$, bounded for each of the finitely many labels and times since $0\le r\le1$. This last compensator identity follows from the defining transition intensities (or directly by integrating the path density). Hence no indefinite differential-entropy subtraction occurs. Since $-\log r_e(s)\ge \log D-(k-1)s$ and $-\log b_v(s)\ge0$,
\[
 H_{\rm path}\ge
 \mathbb E\int_0^T\Lambda(s)\,ds+
 \mathbb E|M|\log D-(k-1)\mathbb E\sum_{e\in M}s_e.           \tag{10}
\]

For an upper bound on this same path entropy, use the reference law with the actual marginal law of $M$, an independent set $F$ of Bernoulli$(b/N)$ vertices, independent edge times of density $\pi(s)=e^{-s}/(1-\xi)$ on $[0,T]$, and independent singleton times uniform on $[0,T]$. It is a probability law on a possibly larger set of labelled histories; assign density zero to impossible actual histories for the actual law. If $b=0$, use $F=\varnothing$ deterministically; the endpoint $b=N$ is similarly interpreted continuously. The cross-entropy inequality (nonnegativity of relative entropy, valid for these densities) gives
\[
 H_{\rm path}
 \le H(M)+Nh(b/N)
       +\mathbb E\sum_{e\in M}s_e+\mathbb E|M|\log(1-\xi)
       +b\log T.                                               \tag{11}
\]
In particular this does not assert that selection times are independent in the actual process. Also
\[
 \mathbb E\int_0^T\Lambda(s)\,ds
 =N(1-\xi)/k+(k-1)b/k,\qquad
 \mathbb E\sum_{e\in M}s_e
 =\int_0^T s\,\mathbb E R(s)\,ds
 \le (N/k)\int_0^\infty se^{-s}\,ds=N/k,
\]
by $kR+B=|A_s|$ and exact marginal survival. Combine (10)–(11) and omit the nonnegative terms $(k-1)b/k$ and $-\mathbb E|M|\log(1-\xi)$:
\[
 H(M)\ge \mathbb E|M|\log D-(k-1)N/k-N\xi/k
          -Nh(b/N)-b\log T.                                  \tag{12}
\]
Notice that the coefficient of $\log D$ is exactly $\mathbb E|M|$. This lower bound does not lose a factor from a time discretization or from recovering the order of the jumps.

Since $\mathbb E|M|=(N/k)(1-q_0)$, (8)–(9) show for every fixed compact positive activity interval, uniformly in $\lambda$,
\[
 H(M)+\mathbb E|M|\log\lambda
 \ge \frac Nk[\log(\lambda D)-(k-1)]-o(ND^{-1/k}).             \tag{13}
\]
Also $H(U_0)\le Nh(q_0)=o(ND^{-1/k})$ by entropy subadditivity over the $N$ vertex indicators and concavity of $h$. This source matching is not claimed to be a Gibbs matching. The small mean vacancy and the entropy estimate are the only properties needed below.

## 4. Thinning and entropy reconstruction at the sharp correction scale

Independently delete each edge of $M$ with probability $p=(\lambda D)^{-1/k}$, obtaining $M'$; let $L=M\setminus M'$ and $W=V(L)$. For large $D$, $0<p<1$ and
\[
 H(M'\mid M)=\mathbb E|M|h(p),\quad
 \mathbb E|M'|=(1-p)\mathbb E|M|.
\]
Given $M',U_0$ the set $W=V\setminus(V(M')\cup U_0)$ is known, and $L$ is a perfect matching of $H[W]$. Revealing $U_0$ is crucial: we exclude old uncovered vertices from reconstruction, with cost $o(ND^{-1/k})$ regardless of their local arrangement. The chain rule gives
\[
 H(M\mid M')\le H(U_0)+H(L\mid M',U_0).
\]

We give an entropy upper bound on the last term. Give the original vertices independent uniform $[0,1]$ priorities, independent of all matchings and thinnings. Condition on $M',U_0$ and all priorities, and expose the matching $L$ in descending priority order on $W$. At an already covered vertex its edge is known; otherwise reveal its edge. The entropy cost of the new edge is at most the logarithm of the number of available $k$-edges through the vertex contained in $W$ and avoiding all previously exposed edges. Thus one may average these log candidate counts over actual matchings, thinnings, and priorities, with contributions only from vertices highest in their own deleted edge. This is the entropy chain rule on the full edge-vector encoding, not an independence assumption about the posterior matching law.

Fix an original source matching $M$ of size $m>0$ and root vertex $v\in V(M)$, and let its priority be $t$. The probability that its source edge is deleted and $v$ is the highest-priority vertex of that edge is $pt^{k-1}$. On this event the original edge itself is available. If another original $k$-edge $f$ through $v$ is wholly contained in $V(M)$ and meets $k$ distinct source blocks, its other $k-1$ source blocks must all be deleted and have all their vertices' priorities below $t$ for $f$ to be available. Those independent events have probability $(pt^k)^{k-1}$. If $f$ contains an old uncovered vertex it cannot be available. Any other $f$ meeting fewer than $k$ source blocks has at least two blocks, since $H$ is simple and all blocks have the same size $k$; if $f$ met just the root block and were contained in $V(M)$, it would equal it. Such a bad alternative is available with probability at most $pt^k$. For each $M$, count all edges meeting at least two vertices of some source block by charging to a pair within a source block; there are at most $m\binom{k}{2}C$ such edges. Counting their vertex incidences in $V(M)$ multiplies by at most $k$. Therefore the average number of bad alternatives through a vertex uniform on $V(M)$ is at most $K C$, where $K=\binom{k}{2}$. This includes an overcount of the source edges and is still an upper bound. In the linear case there are no bad alternatives at all.

By Jensen applied to the candidate count, first conditional on the root event and then averaged over the $km$ possible roots (the event probability $pt^{k-1}$ does not depend on the root), the entropy bound is
\[
 H(L\mid M',U_0)
 \le k p\,\mathbb E|M|\int_0^1
 t^{k-1}\log(1+D p^{k-1}t^{k(k-1)}+KCp)\,dt.                \tag{14}
\]
For $m=0$ the contribution is zero. There is no conditioning of the probability calculation on $M',U_0$ beyond the entropy chain rule: the resulting actual log candidate counts are averaged under the joint law, and can be evaluated by first sampling the source $M$, then its independent deletions and priorities. This distinction is essential.

For integer $\ell\ge1$ put
\[
 J_\ell(z)=\int_0^1\log(1+z/x^\ell)\,dx .
\]
It is nonnegative and tends to zero as $z\downarrow0$; for $\ell\ge2$ it is $O_\ell(z^{1/\ell})$ for $0<z\le1$. To see this, split the integral at $a=z^{1/\ell}$; bound the part below $a$ by integrating $\log2+\ell\log(a/x)$, and the part above by integrating $z/x^\ell$. In (14) substitute $x=t^k$ and put $A=D p^{k-1}$. It follows that
\[
 H(L\mid M',U_0)\le
 p\,\mathbb E|M|\,[\log A-(k-1)+J_{k-1}((1+KCp)/A)].
                                                                    \tag{15}
\]
Under our hypotheses $A\asymp D^{1/k}\to\infty$ and $Cp=O(D^{\gamma-1/k})\to0$, uniformly in the compact activity interval. The last $J$ term is $o(1)$.

Finally, the finite Gibbs variational inequality
$\log Z_H(\lambda)\ge H(M')+\mathbb E|M'|\log\lambda$
follows from relative entropy against the Gibbs law. Combining (13), the chain rule, and (15),
\[
\begin{aligned}
 \log Z_H(\lambda)
 &\ge H(M)+\mathbb E|M|\log\lambda-H(U_0)\\
 &\quad+\mathbb E|M|\,[h(p)-p\log\lambda-p\log A
                         +(k-1)p-p\,o(1)] .
\end{aligned}
\]
Since $\lambda D p^k=1$, $-\log\lambda-\log A=\log p$; the bracket equals
$-(1-p)\log(1-p)+(k-1)p-o(p)=kp+o(p)$.
By (8)–(9) and $\mathbb E|M|=(N/k)(1-o(1))$ we obtain
\[
 \log Z_H(\lambda)\ge
 \frac Nk[\log(\lambda D)-(k-1)]+Np-o(ND^{-1/k}).             \tag{16}
\]
This is the sharp lower correction, not merely a leading-exponential estimate.

## 5. Matching-pressure upper bound with a controlled codegree error

Here is a self-contained fixed-size entropy bound. Let $P_m$ count matchings of size $m$, and restrict to a nonempty class $P_m>0$. Put $s=N-km$, $B=m+s$, $\theta=km/N$, $y=s/N=1-\theta$. A matching together with singleton uncovered vertices is a partition into $B$ tiles, $m$ of size $k$ and $s$ of size one. Start from a uniform matching in this class, order all its tiles uniformly at random, and choose a uniform root in each tile. The resulting ordered sequence of tile types, roots and actual tiles encodes the partition, the order and all roots injectively. Its entropy is
\[
 \log P_m+\log(B!)+m\log k .
\]
Assume $D$ large so $N\ge k+1$ and $B\ge2$. The total conditional entropy of the type reveals is at most $\log\binom Bm$. Given all past reveals, the next root lies among the remaining vertices; at rank $j$ ($0\le j<B$) their unconditional expected number is $N(1-j/B)$, since the preceding $j$ tiles form a uniform subset of the actual $B$ tiles. Jensen and the entropy support bound give total root entropy at most $B\log(N/B)+\log(B!)$. Conditioning on the revealed type cannot invalidate that support bound; Jensen is applied over all outcomes including the type.

For the next tile reveal when its type is $k$, the root is uniform on the $km$ vertices of the actual matching, conditional on that matching and the rank. The actual matching's conditional law given type $k$ at that rank is unchanged (the probability $m/B$ is constant across the class). A candidate $k$-edge through the root either meets $k$ distinct actual tiles, or contains a pair in one of the $m$ actual $k$-tiles. The latter bad edges have average number through a root in the $km$ matched vertices at most $KC$, by exactly the pair charge in Section 4. A good edge is available only if its other $k-1$ tiles avoid the preceding $j$ tiles, a uniform $j$-subset of the other $B-1$ tiles. Its availability probability is at most $x_j^{k-1}$, $x_j=(B-1-j)/(B-1)$: the exact without-replacement probability is $(B-1-j)_{k-1}/(B-1)_{k-1}$ with falling factorials if enough tiles exist, and zero otherwise. If $B<k$ there are no good edges. Hence Jensen bounds the expected log candidate count for a type-$k$ reveal at rank $j$ by $\log(KC+D x_j^{k-1})$. A singleton tile has no extra entropy once its root is known. When $m=0$ the entire tile term is zero.

By monotonicity of the integrand, the equally spaced grid average of $\log(x^{k-1}+KC/D)$ on $[0,1]$ is at most its integral plus its endpoint range divided by $B$. Indeed use the upper right-endpoint sum on $B-1$ subintervals and add the leftmost endpoint with weight $1/B$. The range is at most $\log(D+1)$ since $KC\ge1$. Every rank has probability $m/B$ of a type-$k$ reveal. Thus the tile entropy sums to at most
\[
 m[\log D-(k-1)+J_{k-1}(KC/D)]+\log(D+1).
\]
Combining all three entropy bounds, cancelling $\log(B!)$ and using
$\log\binom Bm\le B\log B-m\log m-s\log s$ gives
\[
 \log P_m
 \le \frac Nk\theta[\log(D/\theta)-(k-1)]
          -Ny\log y + m J_{k-1}(KC/D)+\log(D+1).              \tag{17}
\]
Zero terms use their continuous values. No transitivity, regularity of induced subgraphs, or concentration is needed. Only regular original degree (an upper bound would suffice for the candidate estimates), uniformity, simplicity and codegrees enter.

Summing the weighted classes at cost at most $\log(N+1)$ and maximizing the continuous upper expression yields
\[
 \frac{\log Z_H(\lambda)}N\le
 \max_{0\le y\le1}\Phi(y)+\frac1k J_{k-1}(KC/D)
       +\frac{\log(D+1)+\log(N+1)}N,
 \quad
 \Phi(y)=\frac{1-y}{k}[\log(\lambda D/(1-y))-(k-1)]-y\log y .
                                                                    \tag{18}
\]
The $J$ term is $O_k((C/D)^{1/(k-1)})=o(D^{-1/k})$ for $C\le D^\gamma$. For the logarithmic terms, the exact identity
$D(k-1)=\sum_{u\ne v}\mathrm{codeg}(u,v)\le (N-1)C$
implies $N\ge1+(k-1)D/C$. Hence $\log(N+1)/N=O_k((C/D)\log D)$ uniformly in $N$ (monotonicity for large $N$), and $\log(D+1)/N$ has the same bound. These are $o(D^{-1/k})$, since $1-\gamma>1/k$. This is where an order-uniform finite error is essential.

Strict concavity gives the unique maximizing $y_*\in(0,1)$ satisfying
$\lambda D y_*^k=1-y_*$, since
$\Phi'(y)=-(1/k)\log(\lambda D/(1-y))-\log y$.
With $p=(\lambda D)^{-1/k}$, $y_*=p(1-y_*)^{1/k}=p+O_k(p^2)$. Substituting its equation,
\[
 \Phi(y_*)=-\log y_*-(k-1)(1-y_*)/k
 =\frac1k[\log(\lambda D)-(k-1)]+p+O_k(p^2).
\]
Together with (16) and (18), this proves (1).

## 6. Exact average vacancy, concentration and the original question

For real $t$ in a fixed bounded interval let
\[
 f_H(t)=\frac{\log Z_H(e^t)-(N/k)[\log D+t-(k-1)]}{ND^{-1/k}}.
\]
These are differentiable convex functions of $t$ (log of a finite sum of exponentials, minus a linear function), and by (1) converge uniformly on compact intervals to $e^{-t/k}$. For any fixed $a>0$, convexity bounds $f'_H(t)$ between the slopes from $t-a$ to $t$ and from $t$ to $t+a$. First let $D\to\infty$ uniformly using (1), and then $a\downarrow0$; the limiting slopes both tend to $-e^{-t/k}/k$. Since
\[
 f'_H(t)=\frac{\mathbb E_{e^t}|M|-N/k}{ND^{-1/k}}
        =-\frac{\mathbb E_{e^t}U}{kND^{-1/k}},
\]
we obtain (2), uniformly on compact positive activity intervals. In particular at $\lambda=1$ and $C=1$ this proves the exact Q9.2 as stated.

One also obtains the scaled moment-generating function at any fixed real $t$:
\[
 \frac{1}{N(\lambda D)^{-1/k}}\log \mathbb E_\lambda e^{tU}
 =\frac{tN+\log Z_H(\lambda e^{-kt})-\log Z_H(\lambda)}
         {N(\lambda D)^{-1/k}}\ \longrightarrow\ e^t-1 .
\]
The scale tends to infinity by $N\ge1+(k-1)D/C$. Exponential Markov bounds therefore give concentration of $U/[N(\lambda D)^{-1/k}]$ at 1, with the usual upper-tail and lower-tail Poisson rate $a\log a-a+1$ for each fixed $a>1$ and $0<a<1$, respectively, as upper bounds on probabilities. No central limit theorem, exact variance, Poisson approximation, or pointwise vacancy claim is made. For example on the lower side use $t=\log a<0$ and on the upper side $t=\log a>0$; the displayed limit gives an exponential upper estimate with an $o(1)$ error in the rate. The expectation conclusion did not require deriving a concentration-to-expectation limit.

## 7. Review obligations and references

- Check the exact process, in particular the state-dependent rate nonnegativity and the Bonferroni joint-survival differential inequality for fixed vertex sets; verify the conditional second moment in (5) with no hidden $\log N$.
- Check entropy of the continuous jump path against a mixed discrete/Lebesgue reference law, especially that assigning times to distinct edge/singleton labels has no permutation factor, that rates are predictable, and that all negative-log terms are integrable. The exact coefficient in (12) is needed.
- Check reconstruction after disclosing the old uncovered set; availability in (14) is averaged under the source/deletion law, not under a posterior incorrectly assumed independent. Check the pair-codegree charge and no repeated edge (simplicity).
- Check fixed-size entropy normalization (17), uniform finite errors (18), derivative squeeze, and exact original-source scope. Full Lean probability/entropy analysis is not asserted. A companion finite incidence certificate is planned.
- H. Lee, arXiv:2611.17197v1 (12 Nov 2026), Q9.2 p.56 and polynomial-degree main theorem; source thinning method credited explicitly. Indexed p.34 describes the source-block intersection pattern polynomial and random-priority reconstruction, consistent with Section 4's simpler pair-codegree bound.
- A. Gupta, arXiv:2609.26133v1 (2026), order-uniform vacancy upper estimate. Grable and Asratian–Kuzjurin's near-perfect matching enumeration, e.g. Discrete Mathematics 207 (1999), DOI 10.1016/S0012-365X(99)00127-2, gives earlier qualitative enumeration. Gould–Kelly and Alon–Kim–Spencer improve existence of near-perfect matchings, but a single such matching does not provide the entropy in (12). Glock–Joos–Kim–Kühn–Lichev, JLMS 109 (2024), DOI 10.1112/jlms.12899, has asymptotically sharp counting under an order/degree condition. No such theorem is an unproved dependency here.
- The present proof replaces the difficult order-dependent near-perfect counting step by equalized continuous hazards. All probabilistic estimates used above follow from finite-state rate calculus, elementary entropy, pair-codegree counting and elementary real analysis. External novelty requires an independent current literature assessment, and full source PDF access remains to be obtained. One original Q9.2 only; no extra count for the stronger activity/low-codegree theorem.
