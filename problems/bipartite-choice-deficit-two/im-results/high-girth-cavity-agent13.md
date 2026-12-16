# All-degree high-girth pair-supported inequality by cavity messages

Agent 13, 2026-12-03, issue #2177. New analytic companion to the weighted deficit conjecture. Independent review and scoped external priority pending.

## Result

Let $G$ be the simple positive-overlap graph of a full normalized pair-supported weighted family. Aggregate private masses $y_i$ and symmetric edge masses $x_{ij}\ge0$, with $y_i+\sum_jx_{ij}=1$. Write $W$ for the sum of products of selected masses over minimal transversals, equivalently weighted spanning star forests, and $p=1-e^{-1}$. Then:

**Theorem.** If the girth of $G$ is at least **66** (forests have infinite girth), then $W\ge p^{\nu(G)}$ for arbitrary edge weights, arbitrary order, and **no maximum-degree restriction**. This follows from the uniform estimate $W\ge \exp(-2256n/10000)$ for every such graph on $n$ vertices. For odd factor-critical nontrivial blocks, $n\ge67$ and this exponent implies $W\ge p^{(n-1)/2}$; use the maximal-barrier and cut-vertex reduction from [Agent45](block-factorization-cactus-agent45.md).

The central new inequality is a uniform cavity bound on the expected number of nonreciprocal dimers. Unlike the [diffuse coupling](diffuse-augment-agent19.md), it does not approximate a Bernoulli child list by Poisson offspring or treat reciprocal arrows as a coupling failure. This handles very concentrated edge weights on high-girth graphs. The previously established subcubic girth-five theorem remains stronger for that class.

## 1. Reduction and exact orientation identity

We may assume $x_{ij}\le 1/2$. Indeed reducing any larger edge to $1/2$, putting the released mass into the two private masses, cannot increase $W$, and preserves the positive support. Here is a short independent reconstruction of [Agent9's derivative](two-neighbor-and-dimer-agent9.md), blob `d25a6c33132a31ddc825e57537779eeb1d4f6ab0`. Fix other edge masses, vary $x=x_{ij}$ and $y_i,y_j$ with derivative $-1$. Let $R$ be the residual deleting $i,j$ and forbidding all incident colors (private masses of other rows unchanged). Differentiating the star-cover polynomial with respect to the selected edge gives the dimer term $W_R$ plus contributions from larger stars centered at either endpoint. The latter cancel the derivatives of the private masses whenever the remaining endpoint is eligible to have an additional leaf (a dimer endpoint or multistar center). For the noneligible remainder, deleting its unique selected color leaves a cover $T$ of $R$; the reverse choices are its private mass or an attachment to an eligible vertex of $T$. Thus

$$\frac{dW}{dx}=\sum_T w(T)\bigl[-1+2x+\sum_{k\in N(T)}(x_{ik}+x_{jk})\bigr],$$

where $N(T)$ consists of monomers and multistar leaves. This is nonnegative when $x\ge1/2$. The argument is polynomial, hence includes zero boundary masses. We do not need any monotonicity below $1/2$.

Sample a partial functional digraph $f$ independently at the vertices, with $f(i)=j$ of probability $x_{ij}$ and $f(i)=\varnothing$ of probability $y_i$. Use the augmented orientation representation of [Agent19](diffuse-augment-agent19.md), with parameter $0<\lambda\le1$: monomers prescribe $f(i)=\varnothing$; dimers have either arrow direction, coefficient $1/2$; a star of order at least four has all leaves pointing toward its center, coefficient one; a three-vertex star has the ordinary orientation of coefficient $1/(1+2\lambda)$ and two exceptional orientations of coefficient $\lambda/(1+2\lambda)$ (exactly one arrow from the center to a leaf, the other from leaf to center). Every orientation prescribes at most one outgoing choice from any vertex. Its event probability is the cover weight, and the coefficients over orientations of a fixed cover sum to one. Hence

$$W=\mathbb E_f Z(f),\quad Z(f)=\sum_{(T,\text{orientation})\text{ consistent with }f}2^{-D(T)}(1+2\lambda)^{-S(T)}\lambda^{E(T)},$$

where $D,S,E$ count dimers, three-vertex stars, exceptional orientations respectively. This identity holds for all weights.

## 2. Cavity equations and contraction

Use one variable $q_{i\to j}$ for each directed positive-overlap edge. For a vector $q$ define the antitone map

$$F(q)_{i\to j}=\prod_{k\ne j}(1-x_{ik}q_{k\to i}).$$

Omit zero-weight edges. All products include only actual neighbors. Put $q_i=\prod_j(1-x_{ij}q_{j\to i})$ when $q$ is a fixed point. We show a unique fixed point in the cube $[0,1]$; truncations with boundary messages zero or one squeeze it uniformly.

For each row, $0\le x_{ik}\le1/2$, $\sum x_{ik}\le1$. The product of $1-x_{ik}$ is at least $1/4$: for fixed sum, shifting mass from a smaller nonzero coordinate to a larger one until a boundary is reached can only decrease the product (two-coordinate product is $1-a-b+ab$), so the minimum is attained with at most two nonzero coordinates, both $1/2$ when the sum is one. Thus $F$ maps the entire cube into $[1/4,1]$. Write $b=\sum_{k\ne j}x_{ik}\le1$ for the outgoing cavity row mass. On this smaller cube, the absolute derivative at a child coordinate of mass $x$ is at most

$$x\exp[-(b-x)/4].$$

Summing gives a Lipschitz bound $b\exp[-(b-1/2)_+/4]\le e^{-1/8}$ in sup norm. We will use the stronger two-step bound. For the next cavity row of a child reached across mass $x$, the total mass is at most $1-x$. Its derivative sum is at most $(1-x)\exp[-(1/2-x)/4]$. (The function $b\exp[-(b-1/2)_+/4]$ increases for $0\le b\le1$.) The derivative row sum of $F^2$ is therefore at most

$$e^{-(b+1/2)/4}\sum_{k\ne j}x_{ik}(1-x_{ik})e^{x_{ik}/2}\le b e^{-(b+1/2)/4}\le e^{-3/8},$$

using $(1-x)e^{x/2}\le1$ for $0\le x\le1/2$. By the contraction theorem (or nested interval iteration), there is a unique fixed point. In particular, if the boundary messages at depth zero may independently take either value zero or one, the extremal depth-$r$ message probabilities, after $r\ge1$ independent tree-update steps, bracket $q_{i\to j}$ and differ by at most

$$\eta_r=\exp\left[-\tfrac38\left\lfloor\tfrac{r-1}{2}\right\rfloor-\tfrac18((r-1)\bmod2)\right].\tag{1}$$

In the finite tree neighborhoods used below, the extremal Boolean messages are coupled using the same actual arrows and propagated as intervals (the update is antitone), so the probability of ambiguity equals the difference of the two extremal probabilities. Independence of distinct child subtrees makes the probability recursion exactly $F$, not an approximation.

## 3. Universal cavity dimer bound

Set $z_{ij}=x_{ij}q_{j\to i}$, $s_i=\sum_jz_{ij}$, and define

$$d_i=\sum_j(1-x_{ij})z_{ij}\prod_{k\ne j}(1-z_{ik}),\qquad u_i=q_i\sum_j\frac{x_{ij}}{1-z_{ij}}.$$

The first quantity is the probability that precisely one cavity-active incoming child $j$ exists and the root's independent outgoing arrow is **not** to $j$. The second is $\sum_j x_{ij}q_{i\to j}$ by the fixed point. Symmetry gives $\sum_i s_i=\sum_i u_i$. Let $\omega$ solve $\omega=e^{-\omega}$, and put $a=\omega(1-\omega)/(1+\omega)$. We claim the pointwise inequality

$$d_i-a(s_i-u_i)\le\omega^2,\qquad\text{hence }\sum_i d_i\le n\omega^2.\tag{2}$$

Proof: suppress $i$, and put $b=\sum_jx_j\le1$, $s=\sum_jz_j$, $q=\prod_j(1-z_j)$, where $0\le z_j\le x_j\le1/2$. Directly,

$$d-a(s-u)=q\left[s+ab+\sum_j\frac{z_j(z_j-(1-a)x_j)}{1-z_j}\right]-as
\le q\left[s+a+a\sum_j\frac{z_j^2}{1-z_j}\right]-as.\tag{3}$$

Here $0<a<4/25$, since $\omega>14/25$ and $t(1-t)/(1+t)$ decreases for $t\ge14/25$ (check the derivative). For $0\le z\le1/2$, let $h(z)=-\log(1-z)-z$. The quotient $(1-z)h(z)/z^2$ (continued at zero) is decreasing: its power series is $1/2-\sum_{k\ge1}z^k/((k+1)(k+2))$. At $z=1/2$ it equals $2\log 2-1>8/21$ (first three positive terms of the atanh series for $\log 2$ suffice). Consequently

$$\sum_j z_j^2/(1-z_j)\le (21/8)H,\qquad H=\sum_jh(z_j),\qquad q=e^{-s-H}.$$

If $s\ge13/50$, then $s+a\ge(21/8)a$. Thus the right side of (3) is at most $e^{-s}(s+a)-as$, using $(1+H)e^{-H}\le1$. This last expression is concave on $[0,1]$ (second derivative $e^{-s}(s+a-2)<0$), has derivative zero at $s=\omega$ by the choice of $a$, and there equals $\omega^2$.

For $s\le13/50$, use $q\le e^{-s}$ and $\sum z_j^2/(1-z_j)\le s^2/(1-s)$. The resulting upper bound $e^{-s}(s+a+a s^2/(1-s))-as$ increases in $a$, since $e^{-s}(1+s^2/(1-s))>s$. Replace $a$ by $4/25$. Both $e^{-s}(s+4/25)-(4/25)s$ and the remaining nonnegative term $(4/25)e^{-s}s^2/(1-s)$ increase on this interval: the first derivative is at least $(1-s)(1-s-4/25)-4/25>0$, and the second term has positive log derivative $-1+2/s+1/(1-s)$ for $s>0$. At $s=13/50$, replace $e^{-s}$ by $1-s+s^2/2$ to obtain a rational upper bound less than $3/10<(14/25)^2<\omega^2$. This proves (2) for arbitrary weights and graph structure (no girth premise here).

## 4. Actual orientations and local comparison

We recall and adapt the repair of the functional digraph. Off its directed cycles, use bottom-up Boolean labels, with a vertex called zero if no incoming child is zero, one otherwise. At sinks and in trees leading to sinks this determines all labels. A cycle vertex with a zero off-cycle child is forced one. If any cycle vertex is forced one, propagate the labels around the cycle starting there; the forced label satisfies its equation regardless of the previous vertex. If no such vertex exists, call the cycle free. Free even cycles alternate labels. At a zero vertex select its outgoing edge if it has one, otherwise its private monomer; each one vertex is then the center of the star formed by incoming zeros. On a free odd cycle of length $\ell\ge3$, choose any cycle vertex as center of a three-vertex star with its predecessor and successor, using the exceptional orientation (predecessor to center, center to successor). Pair the remaining even path consecutively by forward dimers. The off-cycle labels and cover choices are unchanged, since no zero off-cycle child points into a free cycle. All $\ell$ choices give distinct oriented covers, with the same counts of dimers, three-stars and exceptional orientations.

For a free reciprocal two-cycle, there are two alternating choices; they give the same dimer but different oriented covers, with no change to off-cycle choices. They cancel its factor $1/2$ **exactly**. Let $D'$ count dimers in the constructed cover other than these free reciprocal dimers. We may choose just one alternating orientation on each other free even cycle. Counts $D',S,E$ are independent of all free reciprocal and odd repair choices. Multiplicity over free odd cycles supplies the factors $\ell$. Therefore Jensen's inequality gives

$$-\log W\le (\log 2)\mathbb E D'+\frac n3\log(1+2\lambda)+\mathbb E\sum_{\text{free odd cycles }C}\log_+\frac{1}{\lambda |C|}.\tag{4}$$

We use $S\le n/3$ and discard negative logarithms for the odd cycle factors. In particular this also proves positivity of $W$.

Suppose the induced ball of radius $r+1$ about root $i$ is a tree. For each neighbor $j$, compute depth-$r$ cavity messages in its branch excluding $i$ by the zero rule, leaving the boundary zero indicator arbitrary in $\{0,1\}$. A child $k$ contributes its zero indicator only if $f(k)$ is the current vertex. These are intervals, determined by the actual arrows in the ball, with the extremes obtained by antitone iteration. Call $j$ active if $f(j)=i$ and its cavity zero indicator is one. Define $B_i=1$ if any incoming child has an ambiguous cavity message; otherwise $B_i$ is the indicator that exactly one incoming child is active and $f(i)$ is not to that child. For a bad root (ball not a tree) simply put $B_i=1$.

We show that $D'\le\sum_iB_i$ pointwise, charging each constructed nonfree dimer to its center; in an exceptional repaired odd component, charge each cycle dimer to its head in the chosen forward orientation. For off-cycle vertices, the actual bottom-up zero labels satisfy the cavity recursion of every incoming child, excluding the root (which does not point back into that branch if the child is nonmutual). The same holds for ordinary components with consistent cycle labels. At a mutual pair $f(j)=i,f(i)=j$, the cavity message at $j$ omits its possible incoming arrow from $i$; it says whether $j$ has no zero off-pair child. If this message is zero (not active), $j$ has an off-pair zero child and its actual label is one. Then $i$ is a dimer center precisely when it has exactly one active off-pair child. If the cavity message at $j$ is one (active), and $i$ has an active off-pair child, $i$ is forced one and $j$ is zero, so $i$ has at least two zero children and cannot be a dimer center. If neither endpoint has an active off-pair child, the reciprocal cycle is free and its dimer has already been excluded from $D'$. This proves the claimed charge for ordinary components, including all mutual cases, whenever incoming cavity messages are unambiguous. It remains to consider roots on a repaired free odd cycle. On the cycle, every off-cycle child has its actual bottom-up label and none is zero. Since the radius-$r+1$ ball is a tree, the incoming cycle predecessor chain does not close within the recursion. Keeping the actual off-cycle labels and alternating the two possible boundary values along that chain gives two different feasible cavity values at the predecessor. Thus the incoming predecessor's interval is ambiguous and $B_i=1$. The same logic would allow us to ignore multiplicity on free long even cycles. These arguments use only local equations where there is a genuine consistent label; no nonexistent global Boolean solution on a free odd cycle is assumed.

In a good ball, the branch messages are independent across the neighbors, and $f(j)$ is independent of its own cavity interval because that interval only inspects arrows of descendants. Also $f(i)$ is independent of all branch intervals. Their lower/upper probabilities are the corresponding iterates of $F$, so one can fill each ambiguous interval with a random value, independently in the distinct branches, obtaining a zero indicator with probability exactly $q_{j\to i}$ and respecting the interval. The event that some incoming child has ambiguous message has probability at most $\sum_j x_{ij}\eta_r\le\eta_r$ by (1). When no such ambiguity occurs the filled indicators reproduce $B_i$. With the filled indicators the probability of exactly one active child $j$ and $f(i)\ne j$ is exactly $d_i$ from Section 3. Hence $\mathbb EB_i\le d_i+\eta_r$ at good roots; at bad roots $\mathbb EB_i=1$. If there are $b_r$ bad roots, (2) implies

$$\mathbb E D'\le n(\omega^2+\eta_r)+b_r.\tag{5}$$

This also proves a more general localized criterion for graphs with a small fraction of bad balls, by inserting (5) into (4) and bounding each odd-cycle term by its occurrence probability (product of its edge masses in each of two directed orientations).

## 5. High girth and explicit constants

Assume girth at least 66 and take $r=31$. Every ball of radius $32$ is a tree: a non-tree edge in a breadth-first tree would create a cycle of length at most $65$. Thus $b_r=0$ and $\eta_r=e^{-45/8}$. For an odd cycle of length $\ell\ge67$, bound the expected number of directed simple cycles of that length by $n2^{-32}/\ell$. Indeed fix the starting vertex and consider the independent-arrow probability for each simple directed cycle, which is the product of its edge masses. For each initial path of length $\ell-32$, its possible simple return path of length $32$ is unique: two distinct simple paths of length $32$ between given endpoints would form a cycle of length at most $64$. The product of the return masses is at most $2^{-32}$. Sum over initial paths, of total weight at most one (row-substochastic walk), then divide by $\ell$ for starting points. This bound does not require the cycle to be free and holds also for graphs of unbounded degree and order.

Take $\lambda=1/10000$. Using the above cycle bound and summing all lengths, the last term of (4), divided by $n$, is at most

$$2^{-32}\sum_{\ell\ge1}\frac{\log_+(10000/\ell)}{\ell}\le 2^{-32}\left(\log 10000+\tfrac12(\log 10000)^2\right)<60\cdot2^{-32}.$$

The sum-to-integral inequality uses the positive decreasing summand, with the first term retained. Thus

$$-\log W/n\le (\log2)(\omega^2+e^{-45/8})+\tfrac13\log(1+1/5000)+60\cdot2^{-32}<2256/10000.\tag{6}$$

For explicit rational checking one may use $\omega<56715/100000$, $\log2<693148/1000000$, $e^{-45/8}<361/100000$, and $\log(1+1/5000)\le1/5000$. These elementary inequalities and (6) are checked by the accompanying exact rational script. For comparison, $-\log p>45866/100000$; the same checker proves this by Taylor series. Hence for every odd $n\ge67$,

$$2256n/10000<\tfrac{45866}{200000}(n-1).$$

For the pair-supported target at arbitrary deficit, apply [Agent45's maximal-barrier and factor-critical block reduction](block-factorization-cactus-agent45.md): a maximal Tutte–Berge barrier $A$ yields odd factor-critical components $K$ with $\nu(G)=|A|+\sum_K (|K|-1)/2$. Cut-vertex supermultiplicativity further decomposes each into factor-critical blocks with the same exponent sum. A nontrivial 2-connected factor-critical block has odd order, is nonbipartite, and thus has an odd cycle of length at least 67. For such a block (6) proves $W\ge p^{(n-1)/2}$; singletons have $W=1$. Restriction to components or blocks preserves full row normalization by turning deleted cross-block overlaps into private mass. All remaining barrier rows can be appended at cost at most $p$ each by the [pair-supported exponential extension](pair-support-extension-agent45.md). This gives $W\ge p^{\nu(G)}$ as claimed. The reduction and extension are used in their already-proved domains; no new graph classification is required.

## Scope and next steps

This establishes an infinite arbitrary-degree, arbitrary-weight class for the unresolved pair-supported conjecture. In contrast with the previous diffuse theorem, one can retain edges of mass $1/2$; reciprocal cycles are handled exactly rather than with an error term. The cavity inequality (2) is global and needs no girth at all. The only remaining loss in this route on general graphs is the difference between the true backwards query and its nonbacktracking independent-branch approximation, plus short free odd-cycle repair. The localized version (4)–(5) quantifies the first cost by the bad-ball count; a weight-sensitive estimate of repeated types, possibly exploiting the sign of their effect on the dimer charge, is the next natural obligation. No unrestricted claim or verified original-problem count increment.
