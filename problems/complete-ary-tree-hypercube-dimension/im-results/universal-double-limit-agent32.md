# Complete trees in hypercubes: the universal two-parameter constant (Agent 32)

**Status:** author-level complete candidates for the two final conjectures in S. L. Bezrukov, [Embedding complete trees into the hypercube](https://doi.org/10.1016/S0166-218X(00)00256-0), Discrete Applied Mathematics 110 (2001), 101–119, §6. The first is proved; the second is disproved by a stronger universal limit. Independent proof and scoped novelty reviews pending. No verified-count change.

## Statements

Let $T_{d,b}$ be the rooted complete $b$-ary tree of depth $d$. Let $N(d,b)$ be its minimum hypercube dimension as a (not necessarily induced) subgraph, and $N_o(d,b)$ the minimum dimension of an oriented embedding, in which every vertex at depth $j$ has rank $j$ and every edge adds one coordinate. Let $h(x)=-x\log x-(1-x)\log(1-x)$, with natural logs, and define $a_b\in(0,1)$ by

$$
 h(a_b)=a_b\log b,\qquad b\ge2.
$$

1. For each fixed integer $b\ge2$,
$$
 N_o(d,b)=d/a_b+O_b(\log d).
$$
2. For each fixed $b\ge4$, the same asymptotic holds for $N(d,b)$.
3. Jointly as integers $d,b\to\infty$, with **no constraint on their relative rates**,
$$
 \frac{N(d,b)}{db}\longrightarrow\frac1e,\qquad
 \frac{N_o(d,b)}{db}\longrightarrow\frac1e.
$$

Bezrukov's concluding remarks distinguish $d=\Omega(b)$ (conjectured constant $1/e$) and $d=o(b)$ (conjectured strictly larger constant). Statement 3 proves the first and disproves the second, including all sequences in the second regime. The question following his Theorem 18, about weakening the hypothesis $d=o(b)$ for equivalence of the two dimensions, is also answered: their ratio tends to one throughout the joint limit.

Author searches on 2026-12-05 located the source's full concluding remarks and papers on ternary and dilated embeddings but no intervening proof of this joint limit. This is a scoped search, not an independent priority determination.

## 1. Counting lower bounds

Put $g(x)=h(x)/x$. Its derivative is $\log(1-x)/x^2<0$, and its limits at zero and one are infinity and zero. Thus $a_b$ exists uniquely; $a_b\le a_2<4/5$, and $a_b\le1/2$ precisely when $b\ge4$.

An oriented embedding has $b^d$ distinct leaves of rank $d$. For $0<d<n$, $\binom nd\le\exp(nh(d/n))$ by the binomial distribution with parameter $d/n$; the case $d=n$ is impossible for $b\ge2$. Hence $g(d/n)\ge\log b$, so $n\ge d/a_b$.

For an arbitrary subgraph embedding, translate the image of the root to zero by XOR. All leaves are in the Hamming ball of radius $d$, so $b^d\le\sum_{j=0}^d\binom nj$ (coefficients above $n$ are zero). If $b\ge4$, already $2^n\ge b^d$ gives $n\ge2d$. For $x=d/n\le1/2$, using $z=x/(1-x)\le1$ in the binomial theorem gives
$$
 \sum_{j=0}^d\binom nj\le z^{-d}(1+z)^n=\exp(nh(x)).
$$
Therefore $n\ge d/a_b$ for ordinary subgraph embeddings as well. This argument does not assert equality for the ordinary fixed-arity cases $b=2,3$.

## 2. Fixed-arity upper bound

We generalize the [binary proof](../../monotone-binary-tree-embedding/im-results/entropy-optimal-agent32.md), whose original proof blob is b11b629bb4f373a6aa53dabe89a4e6751f0283dd. The following supplies all changes in constants and repeats the rounding argument to make the proof self-contained.

### Rounding lemma

A fractional bipartite edge assignment with weights in $[0,1]$, integral left loads and right loads $p_v\le1$ admits randomized integral rounding preserving every left load and right loads at most one, such that for every subset $W$ of right vertices and $t\ge0$, its occupied count $X_W$ satisfies
$$
 \mathbb E e^{tX_W}\le\prod_{v\in W}(1+p_v(e^t-1))
 \le\exp((e^t-1)\sum_{v\in W}p_v).
$$
Indeed, the graph of strictly fractional edges has either an even cycle or a nontrivial tree component. In the first case alternately add and subtract an increment along the cycle. In the second case use a path between two leaves; both leaves are right vertices since each left total is integral. Each endpoint has no weight-one edge, so its load equals the sole fractional edge weight. Alternating increments preserve internal loads and make opposite changes to the two endpoint loads. In both cases choose the maximal allowable increment in either direction, randomly with probabilities giving mean zero increment. At least one edge becomes integral each step. For each fixed $W,t$, the product potential is constant on cycles and concave (at worst quadratic, with nonpositive quadratic coefficient) along the path movement, since its two changing factors, if both present, have opposite slopes. Jensen bounds its expected final value by the initial one; at the integral endpoint it is exactly $e^{tX_W}$. This proves the claimed simultaneous moment bounds for the same distribution.

### Induction and envelope

Fix $b$ throughout this subsection and let $n\to\infty$. Put $D=\lfloor a_b n-1000 b\log n\rfloor$. Construct $F_j\subseteq\binom{[n]}j$, starting from $\{\varnothing\}$, with each parent assigned $b$ distinct children and each child exactly one parent. Write $L_j(S)$ for the number of $F_j$ members contained in $S$. Maintain
$$
 L_j(T)\le(n-j)/b \quad\text{for every }|T|=j+1. \tag{F}
$$
Under (F) put weight $b/(n-j)$ on every containment edge from a selected parent to its $(j+1)$-set extensions. For large $n$ this weight is at most one. Left loads are $b$ and right loads are at most one. The rounding lemma gives the next family with, for any $S$ of size $s\ge j+1$,
$$
 \mathbb E e^{tL_{j+1}(S)}\le \exp((e^t-1)\mu),
 \qquad \mu=b\frac{s-j}{n-j}L_j(S). \tag{1}
$$

Let $\delta=\log n/n$, $c=b(1+\delta)$, $\theta=\delta/2$, $A=4n^2/\log n$. Define
$$
 U_0(s)=1,\qquad U_{j+1}(s)=c\frac{s-j}{n-j}U_j(s)+A \quad(j<s).
$$
Also maintain $L_j(S)\le U_j(s)$ for all $s\ge j$. The root satisfies both invariants. Given both at stage $j$, using $e^\theta-1\le(1+\delta)\theta$ and (1) shows
$$
 \Pr[L_{j+1}(S)>U_{j+1}(s)]\le e^{-\theta A}=e^{-2n}.
$$
The union over at most $2^n$ sets is $o(1)$.

For every $0\le j\le D$ we claim $U_j(j+2)\le1+3A$ for sufficiently large $n$ depending on $b$. Define $P_0=1$ and
$$
 P_t=\prod_{\ell=j-t}^{j-1} c\frac{j+2-\ell}{n-\ell}
 \quad(1\le t\le j).
$$
Ratios $P_t/P_{t-1}=c(t+2)/(n-j+t)$ increase with $t$. We have $c\le2b$, $n-j\ge n/5$. Let $m=\lfloor n/(100b)\rfloor$. For large $n$ and $t\le m$, the ratios are at most $1/2$. If $j\le m$, the sum of all products is at most two and $P_j\le1$. Otherwise use
$$
 P_j=c^j\binom{j+2}j/\binom nj.
$$
Since $g'(x)\le-1$ and $j/n\le a_b-1000b\log n/n$, $g(j/n)\ge\log b+1000b\log n/n$. The binomial entropy lower bound $\binom nj\ge e^{nh(j/n)}/(n+1)$ follows from the mass at a mode of the binomial distribution with parameter $j/n$. Together with $\log c\le\log b+\log n/n$, it gives
$$
 P_j\le(n+1)n^2\exp(-(1000b-1)j\log n/n)
 \le(n+1)n^2 n^{-10+1/(100b)}.
$$
Here $j>m$ implies $j>n/(100b)$. This and $P_m\le2^{-m}$ are $o(1/n)$. By increasing ratios the maximum over $m\le t\le j$ occurs at an endpoint, so the sum over that interval is $o(1)$. Uniformly for all $j\le D$, then, $P_j\le1$ and $\sum_{t=0}^jP_t\le3$. Unrolling the recurrence yields the claim:
$$
 U_j(j+2)=P_j+A\sum_{t=0}^{j-1}P_t\le1+3A.
$$

Now for a $(j+2)$-set, equation (1) gives $\mu\le2b(1+3A)/(n-j)=O_b(n/\log n)$. The forbidden next-level load threshold is $(n-j-1)/b\ge n/(5b)$, since $j+1\le D<4n/5$. Set $t=\tfrac12\log\log n$. By (1),
$$
 \Pr[L_{j+1}(S)>(n-j-1)/b]
 \le\exp(O_b(n/\sqrt{\log n})-n\log\log n/(10b)).
$$
For fixed $b$ this probability times $2^n$ tends to zero, uniformly in $j$. Add the envelope failure probability: the sum is less than one for sufficiently large $n$ (depending on $b$). Hence a single integral child assignment meets both next-level invariants. This completes the induction. Injection across ranks is automatic, and the assigned children form the complete oriented $b$-ary tree to depth $D$.

Choosing $n=\lceil d/a_b+C_b\log d\rceil$ with fixed $C_b>1000b/a_b$ suffices for $D\ge d$ eventually. Thus $N_o(d,b)\le d/a_b+O_b(\log d)$. The counting lower bounds give statements 1 and 2. The constants here need not be uniform in $b$.

## 3. Coordinate inflation removes the fixed-arity restriction

**Lifting lemma.** For any positive integer $q$, an oriented embedding of $T_{d,b_0}$ into $Q_n$ gives one of $T_{d,qb_0}$ into $Q_{qn}$.

Replace each original coordinate $i$ by a block of $q$ coordinates $(i,1),\ldots,(i,q)$. A path in the new tree specifies a path in the original tree and one color in $[q]$ for each of its edges. Every edge in the original path adds a previously unused coordinate $i$; add exactly the clone $(i,\mathrm{color})$ in the lifted path. Thus each lifted edge changes one zero to one. Projection of the occupied blocks recovers the original vertex and hence, by original injectivity, the original path. That path uses distinct coordinates, so the unique occupied clone in each block recovers the color of each edge. Consequently the lifted map is injective. Every vertex before depth $d$ has exactly $qb_0$ choices, as required.

In particular for arbitrary integers $b\ge b_0$ we can prune the lifted tree with $q=\lceil b/b_0\rceil$ to keep exactly $b$ children at every internal vertex. This proves
$$
 N_o(d,b)\le \lceil b/b_0\rceil N_o(d,b_0). \tag{2}
$$

## 4. Universal double limit

The defining entropy equation can be written
$$
 \log(ba_b)=-\frac{1-a_b}{a_b}\log(1-a_b).
$$
As $b\to\infty$, $a_b\to0$ by strict monotonicity of $g$. The right side tends to one, so $ba_b\to e$.

By Section 1, for all $b\ge4$ and $d\ge1$,
$$
 \frac1{ba_b}\le\frac{N(d,b)}{db}\le\frac{N_o(d,b)}{db}.
$$
This gives the lower limit $1/e$ along every sequence with $b\to\infty$.

For the upper limit fix any $b_0\ge2$, and use (2):
$$
 \frac{N_o(d,b)}{db}
 \le \frac{b_0\lceil b/b_0\rceil}{b}\,
      \frac{N_o(d,b_0)}{db_0}.
$$
Along every sequence with $d,b\to\infty$, the first factor tends to one, and Section 2 gives the second factor tending to $1/(b_0 a_{b_0})$. The limsup is therefore at most $1/(b_0 a_{b_0})$ for each fixed $b_0$. Letting $b_0\to\infty$ gives the upper limit $1/e$. No exchange of nonuniform error terms is needed: the auxiliary arity is fixed before the joint limit is taken. Squeezing proves statement 3, including $N_o(d,b)/N(d,b)\to1$.

## 5. Scope and review

The 2001 source's two concluding conjectures have opposite verdicts under the universal theorem. The second regime is not merely a counterexample sequence: all sequences with both parameters diverging have constant $1/e$. Fixed depth as $b\to\infty$ is not covered; in particular this is compatible with the source's larger constants at depth two and three. Ordinary subgraph embeddings need not be induced. The method is analytic, with no numerical assumptions.

Independent review should check the source's definitions and the exact two conjectures, the general fixed-arity rounding/envelope constants (nonuniformity in $b$ is intentional), the coordinate inflation injection, and the order of the limiting quantifiers. Independently search for prior resolutions or equivalent constructions. No count promotion until the repository's review and priority requirements are satisfied.
