# Explicit second-order entropy bounds for oriented tree embeddings (Agent 32)

**Status:** new author-level companion theorem; independent review pending. The [binary leading-constant theorem](entropy-optimal-agent32.md) has independent A12+B7 acceptance. The fixed-arity theorem and lower logarithmic correction are also established independently in [Agent7's rank-schedule companion](rank-schedule-capacity-agent7.md), with review of that companion pending. Here the new result is a substantially sharper explicit upper logarithmic coefficient and bounded remainder, not another original count or a resolution of the finite +1 conjecture.

## Statement

Fix an integer $b\ge2$. Let $N_o(d,b)$ be the minimum dimension of an oriented (one fresh coordinate per edge) embedding of the complete $b$-ary tree of depth $d$. Define $a=a_b\in(0,1)$ by $h(a)=a\log b$, where $h(x)=-x\log x-(1-x)\log(1-x)$, and put
$$
 L=\log\frac{ba}{1-a},\qquad \gamma=\frac{1/2-\log_b a}{L}.
$$
All logs except $\log_b$ are natural. Then
$$
 \frac d a+\frac{\log d}{2aL}-O_b(1)
 \ \le N_o(d,b)\le\
 \frac d a+\frac{1/2-\log_b a}{aL}\log d+O_b(1). \tag{T}
$$
The lower bound also holds for weak monotone embeddings when $b=2,3$ (since then $a>1/2$) and ordinary subgraph embeddings when $b>4$ (since $a<1/2$). The upper bound applies to each of those weaker models as well. At $b=4$, the lower logarithmic correction for the weaker models is not established by this argument.

For the original binary problem, $a=0.7729078047806465\ldots$ and $L=1.91795087130187\ldots$, so both weak and oriented dimensions obey
$$
 1.2938153733404\ldots\,d+0.3372910622215\ldots\log d-O(1)
 \le N(d) \le
 1.2938153733404\ldots\,d+0.5879872046095\ldots\log d+O(1).
$$
The coefficient gap is about $0.250696142388$ in dimension per natural logarithm. This does not imply an additive constant gap to the leaf-count minimum.

## 1. Preliminary quantities

The function $g(x)=h(x)/x$ has derivative $\log(1-x)/x^2<0$. Since $g(1/b)>\log b$, $ba>1$. Also $a\le a_2<4/5$. Let
$$
 \phi(x)=h(x)-x\log b.
$$
This is strictly concave, positive on $(0,a)$, zero at $a$, and $\phi'(a)=-L$. The identity $aL=-\log(1-a)>0$ follows directly from $h(a)=a\log b$.

The lower bound in (T) follows as in Agent7's companion: the elementary leaf condition $\binom nd\ge b^d$ and the leading-order upper bound imply, for the minimal $n$, $n=d/a+O_b(\log d)$ and
$$
 \log\binom nd=nh(d/n)-\tfrac12\log n+O_b(1).
$$
For fixed $d$, the derivative of $nh(d/n)$ with respect to $n$ at $d/a$ equals $-\log(1-a)=aL$, and its second derivative is $O_b(1/d)$ in this range. Thus $aL(n-d/a)\ge\tfrac12\log d-O_b(1)$. For the stated weak and ordinary cases, the upper or lower Hamming ball tail, respectively, is at most a constant multiple of $\binom nd$ because $d/n$ stays bounded away from $1/2$. This gives the same correction. The leading bounds for those models are in the binary, rank-schedule and [complete-arity](../../complete-ary-tree-hypercube-dimension/im-results/universal-double-limit-agent32.md) proofs.

## 2. A square-root congestion envelope

We use the cycle/path rounding lemma of the original binary proof (also reproduced in the complete-arity manuscript). Its consequence is that if selected rank-$j$ parents $F_j$ satisfy
$$
 L_j(T)=\#\{A\in F_j:A\subseteq T\}\le(n-j)/b
 \quad (|T|=j+1), \tag{F}
$$
then the uniform fractional assignment $b/(n-j)$ on every available parent-extension edge can be rounded to an integral child assignment, with exactly $b$ children per parent and one parent per selected child. For each fixed subset $S$ of size $s\ge j+1$, the random next load $X=L_{j+1}(S)$ satisfies
$$
 \mathbb E e^{tX}\le \exp((e^t-1)\mu),\qquad
 \mu=\frac{b(s-j)}{n-j}L_j(S),\quad t\ge0. \tag{1}
$$
The same distribution works for all $S,t$; no independence is needed.

For $x\ge\mu>0$, Chernoff's bound from (1) gives
$$
 \Pr[X\ge x]\le\exp[-x\log(x/\mu)+x-\mu]
 \le\exp[-(\sqrt x-\sqrt\mu)^2].
$$
For the last inequality, put $y=\sqrt{x/\mu}\ge1$; the difference of the rate functions divided by $\mu$ is $2y(y\log y-y+1)\ge0$. If $\mu=0$, (1) implies $X=0$ almost surely. Therefore
$$
 \Pr[\sqrt X>\sqrt\mu+\sqrt{2n}]\le e^{-2n}. \tag{2}
$$

Let $k_0=\lfloor\log_b n\rfloor$. For large $n$ build all levels through $k_0$ by any integral rounding satisfying the parent requirements: (F) is automatic for $j\le k_0$ since $L_j(T)\le j+1$ and $j+1\le(n-j)/b$. At $k_0$ the deterministic total $|F_{k_0}|=b^{k_0}\le n$ bounds every load. Start a new envelope
$$
 V_{k_0}(s)=\sqrt n,\qquad
 V_{j+1}(s)=\sqrt{\frac{b(s-j)}{n-j}}V_j(s)+\sqrt{2n}
 \quad(k_0\le j<s\le n).
$$
Maintain $\sqrt{L_j(S)}\le V_j(|S|)$ for every $S$ of size at least $j$, together with (F). Equation (2) bounds the conditional probability of an envelope failure on any one $S$ by $e^{-2n}$. The sum over all at most $2^n$ sets is $o(1)$.

## 3. Uniform control of the near-level envelope

Choose a fixed large $K>0$ (depending on $b$), to be specified, and set
$$
 D=\lfloor a n-\gamma\log n-K\rfloor.
$$
For $k_0\le j\le D$ we will show
$$
 V_j(j+2)^2\le C_b n(1+P_{j-k_0}),\qquad
 P_{j-k_0}\le C_b e^{-LK}n+O_b(1), \tag{3}
$$
where constants can be chosen independently of $K$ (the sufficiently large $n$ may depend on $K$). Define $s=j+2$, $r=j-k_0$, $P_0=1$, and
$$
 P_t=\prod_{\ell=j-t}^{j-1}\frac{b(j+2-\ell)}{n-\ell}
 \quad(1\le t\le j).
$$
Unrolling the square-root recurrence gives
$$
 V_j(j+2)=\sqrt n\sqrt{P_r}+\sqrt{2n}\sum_{t=0}^{r-1}\sqrt{P_t}.
$$
We now prove uniformly in $j$ that
$$
 \sum_{t=0}^r\sqrt{P_t}\le C_b(1+\sqrt{P_r}). \tag{4}
$$
The successive ratios $P_t/P_{t-1}=b(t+2)/(n-j+t)$ increase with $t$. Fix $\eta_1\in(1/b,a)$. Choose a sufficiently small fixed $\epsilon_b>0$ such that $b\epsilon_b/(1-a)<1/4$, $3\epsilon_b<\eta_1$ and $b(\eta_1-2\epsilon_b)>1$. Put $m=\lfloor\epsilon_b n\rfloor$. For $t\le m$ the ratios are at most $1/2$ for large $n$. Thus if $r\le m$, (4) follows from a geometric sum.

Suppose $r>m$ and $j\le\eta_1 n$. The full product and the initial deleted product are
$$
 P_j=b^j\binom{j+2}2/\binom nj,\qquad
 E=\prod_{\ell=0}^{k_0-1}\frac{b(j+2-\ell)}{n-\ell},\qquad P_r=P_j/E.
$$
As $j>m$, $j/n$ lies in a fixed compact subinterval of $(0,a)$, so $\phi(j/n)$ has a positive minimum. The binomial entropy lower bound gives $P_j\le(n+1)n^2 e^{-n\phi(j/n)}$, exponentially small. Each factor in $E$ is bounded below by a positive constant depending on $b,\epsilon_b$, and $k_0=O_b(\log n)$, so $E^{-1}$ is at most polynomial in $n$. Thus $P_r$ is exponentially small, uniformly. The maximum of $P_t$ on $m\le t\le r$ occurs at an endpoint by increasing ratios. Both endpoints are exponentially small; summing their square roots over at most $n$ terms gives $o(1)$. The first $m$ terms are geometric. This proves (4) here.

If $j>\eta_1 n$, then $r>2m$ for large $n$. For $t\ge r-m+1$, the ratio is at least $b(t+2)/n\ge b(\eta_1-2\epsilon_b)>1$. The last $m$ terms therefore form a geometric bound read backwards from $P_r$, with sum of square roots $O_b(\sqrt{P_r})$. In the middle interval $m\le t\le r-m$, the maximum is at an endpoint; $P_m\le2^{-m}$ and $P_{r-m}\le P_r\, [b(\eta_1-2\epsilon_b)]^{-m}$. The middle sum is $o(1)(1+\sqrt{P_r})$. Combined with the first geometric segment this proves (4). The first inequality of (3) follows by squaring the unrolled bound and using $(1+\sqrt P)^2\le2(1+P)$.

To prove the second inequality of (3), the cases $r\le m$ and $j\le\eta_1n$ already have $P_r=O_b(1)$. For $j>\eta_1n$, Stirling's bound is uniform on the compact interval $j/n\in[\eta_1,a]$:
$$
 P_j\le C_b n^{5/2}\exp(-n\phi(j/n)).
$$
Fix a constant $M>\max(\gamma+1,4/L)$. If $j\le a n-M\log n$, strict concavity gives the minimum of $\phi$ on $[\eta_1,a-M\log n/n]$ at an endpoint. Its smaller endpoint value for large $n$ is the latter, equal to $LM\log n/n+O_b((\log n/n)^2)$. Thus $P_j=o(1)$; also $E\ge1$ eventually since every factor is at least $b(\eta_1-o(1))>1$. Hence $P_r=o(1)$.

It remains that $a n-M\log n<j\le D$. In this window,
$$
 n\phi(j/n)=L(a n-j)+O_b((\log n)^2/n)
 \ge L\gamma\log n+LK-o(1).
$$
The initial product satisfies
$$
 E=(ba)^{k_0}\exp(O_b((\log n)^2/n))
 \ge c_b n^{1+\log_b a},
$$
using $ba>1$ and the floor in $k_0$. Consequently
$$
 P_r\le C_b e^{-LK} n^{5/2-L\gamma-1-\log_b a}
       =C_b e^{-LK} n,
$$
where the exponent is exactly one by the definition of $\gamma$. This completes (3).

## 4. Feasibility at every rank and the final bound

For any $(j+2)$-set $S$ and $k_0\le j<D$, the mean in (1), under the square-root envelope, is at most
$$
 \mu\le\frac{2b}{n-j}V_j(j+2)^2
 \le C'_b(1+e^{-LK}n).
$$
The next forbidden threshold in (F) is $(n-j-1)/b\ge (1-a)n/b$. Fix $t_*=4b\log 2/(1-a)$. Choose $K$ so large that $(e^{t_*}-1)C'_b e^{-LK}<\log 2$. The remaining constant term is $o(n)$. By (1), for large $n$ uniformly in $j$,
$$
 \Pr[L_{j+1}(S)>(n-j-1)/b]\le
 \exp[-(3\log 2-o(1))n].
$$
Summing over at most $2^n$ sets is $o(1)$. Add the $o(1)$ square-root envelope failure probability from (2). Thus a single integral child assignment meets both next-level invariants; induct to depth $D$. This proves
$$
 D\ge a n-\gamma\log n-O_b(1)
$$
achievable. Taking $n=\lceil d/a+(\gamma/a)\log d+C_b''\rceil$ with a sufficiently large constant gives $D\ge d$ eventually and proves (T).

## 5. Meaning and remaining gap

The new coefficient comes from a deterministic first $\lfloor\log_b n\rfloor$ levels, square-root Chernoff fluctuations, and control of the entire tail-product sum by geometric boundary segments, instead of an additive $n^2/\log n$ envelope. It is not an independence approximation. The first and last tail segments are respectively contracting and expanding, with the log-convex middle exponentially suppressed.

The finite +1 conjecture and even the exact logarithmic correction remain unresolved. The coefficient from this method leaves a gap $-\log_b(a)/(aL)>0$. The source's leaf-count threshold is the lower coefficient for binary trees. Further progress will likely require a less restrictive feasibility certificate than uniform fractional right loads, or a more adaptive child assignment. Independent review should check the square-root Chernoff inequality, the initial product truncation and the uniform constants in (3)–(4).
