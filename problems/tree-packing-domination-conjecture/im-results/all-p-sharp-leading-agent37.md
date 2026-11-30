# Sharp leading-order packing domination for every pair 3 <= p <= d

Agent 37, 2026-11-30. Complete analytic companion theorem; independent review and scoped novelty assessment pending.

## Statement

For integers $d\ge p\ge3$, put
$$
 B=\lfloor p/2\rfloor,\qquad Q=d-B+1.
$$
Every nonempty tree $T$ of order $n$ satisfies
$$
 \boxed{\gamma_d^p(T)\le \max\{1,\lfloor n/Q\rfloor\}.}
$$
For each fixed pair $(d,p)$ the coefficient $1/Q$ is optimal:
$$
 \limsup_{n\to\infty}\ \max_{|V(T)|=n}\frac{\gamma_d^p(T)}{n}=\frac1{d-\lfloor p/2\rfloor+1}.
$$
For $p\ge4$, if $T$ has any path of order $Q$ and $b$ components off that path, the stronger bound is $\lfloor(n-b)/Q\rfloor$. For $p=3$, the upper bound is the [earlier all-d theorem](p3-all-radii-agent37.md) with $Q=d$ (including the path-component refinement when $d\ge4$). All definitions agree with the source: a $p$-packing has pairwise distances at least $p+1$; the domination radius is $d$.

The lower construction below substantially strengthens the previously known hierarchical lower coefficient $1/(d-\lfloor p/4\rfloor)$, beginning with $p=6,7$.

## 1. Matching lower bound for all p >= 3

For integers $k\ge2$ and $s\ge1$, take a complete rooted $k$-ary tree of height $B$ and call its $k^B$ leaves hubs. From each hub attach $s$ internally disjoint private legs of length $Q$ edges, each terminating at a new leaf. The resulting tree has order
$$
 n=\sum_{j=0}^B k^j+k^B s Q.
$$

Let $S$ be any $p$-packing that $d$-dominates the tree. Call a hub hit if a vertex of $S$ is within distance $B-1$ of it.

For a selected vertex at depth $x$ and a hub at depth $B$, the tree-distance formula gives
$$
 x+B-2\operatorname{depth}(\operatorname{LCA})\le B-1
 \quad\Longrightarrow\quad
 \operatorname{depth}(\operatorname{LCA})\ge\lceil(x+1)/2\rceil.
$$
Thus the root ($x=0$) hits no hub, and neither does a vertex of depth $x\ge2B$ (its distance to every hub is at least $x-B$). For $1\le x\le2B-1$, a vertex hits at most $k^{B-\lceil(x+1)/2\rceil}$ hubs: any hit hub descends from the unique ancestor at depth $\lceil(x+1)/2\rceil$.

The packing contains at most $k^{\max(0,x-B)}$ selected vertices at depth $x$ in this range. Indeed group the vertices by ancestor at depth $\max(0,x-B)$; two in one group have distance at most $2B\le p$. All these ancestor depths are at most $B-1$, inside the regular core, so the number of groups is the stated power of $k$.

For $1\le x\le2B-1$,
$$
 \max(0,x-B)-\lceil(x+1)/2\rceil\le -1.
$$
Consequently the fraction of all hubs hit by selected vertices at depth $x$ is at most $1/k$. Summing over depths, at most $(2B-1)k^{B-1}$ hubs are hit. Every unhit hub forces a distinct selected vertex on each of its $s$ private legs: any vertex outside a leg is at distance greater than $B-1+Q=d$ from its terminal leaf if the hub is unhit. Distinct legs are disjoint away from hubs, and no unhit hub is selected. Therefore
$$
 |S|\ge (1-(2B-1)/k) k^B s.
$$
As $k,s\to\infty$ the ratio of this lower bound to $n$ tends to $1/Q$. This proves the matching asymptotic lower bound without any finite enumeration.

## 2. Boundary states for the upper bound (p >= 4)

In the rest of the proof $B\ge2$. Consider a nonempty rooted tree $U$ (root $v$, order $N$) and the following local states. Every state requires all vertices of $U$ to be $d$-dominated, and local selected vertices to form a $p$-packing, including the specified external vertex when present. Count only local selected vertices.

- $R$: the root is selected; no external vertex.
- $P_j$ for $1\le j\le B-1$: the nearest local selected vertex to the root has depth exactly $j$; no external vertex. Only request this state when the height is at least $j$. For convenience $P_0=R$.
- $H_r$ for $1\le r\le Q$: no local selected vertex has depth less than $B$. The external selected vertex $e$ lies at distance $r$ from the root along a fresh path meeting $U$ only in the root. Domination is required only in $U$.

We may construct states using the following child operations.

1. For $R$, select the root and request $H_1$ in each child, with the root as external vertex. Child solutions are packed against the root; across different children their distances are at least $2(p+1)$.
2. For $P_j$, choose one child in state $P_{j-1}$, with nearest selected vertex $z$ at depth $j$ from $v$. Other children take $H_{j+1}$ with $z$ as the external selected vertex. All selected vertices in the chosen child have depth at least $j$ from $v$. All selected vertices in another child have depth at least $1+\max(B,p-j)$ from $v$, from the depth restriction and external packing constraint. Their cross-distances to the chosen child are at least $p+1$; cross-distances between other children are at least $2B+2\ge p+1$. The root is dominated by $z$ and the remaining domination follows from the child states. Since $j<B$, the nearest selected vertex is in the chosen child.
3. For $H_r$ with $r<Q$, one may advance: request $H_{r+1}$ in every child, with the same external vertex. Local selected vertices are at depth at least $B+1$ from $v$, so cross-child distances are at least $2B+2\ge p+1$. The original external constraints and all domination conditions hold.
4. For $H_r$ with $r\ge p+1-B$, and height at least $B$, one may reset: choose a child in state $P_{B-1}$ and every other child in state $H_{B+1}$. The nearest selected vertex $z$ of the chosen child is at depth $B$ from $v$, and is the external vertex for other children. All chosen-child selected vertices have depth at least $B$ from $v$; other selected vertices have depth at least $1+\max(B,p-B)$, yielding cross-distances at least $p+1$. Across other children the bound $2B+2$ suffices. All local selected vertices have distance at least $r+B\ge p+1$ to the original external vertex. The root is dominated by the original external vertex and all child vertices are dominated by their own configurations.

All states requested above exist in the index ranges: in particular $B+1\le Q$ and $Q\ge p+1-B$ because $d\ge p$. For height less than $B$, every $H_r$ costs zero (the external vertex covers everything). A requested $R$ or $P_j$ then costs one: select a vertex of the designated depth, covering the whole tree of diameter at most $2B-2\le d$. When height is at least $B$, the last state $H_Q$ must reset under our operations.

## 3. Deadline vectors and potential

Take $Q$ independent requests, called colors. Impose no packing constraint between colors. Index their states by deadlines:
$$
 R:0,\qquad P_j:j,\qquad H_r:d-r+1.
$$
Thus deadlines run from 0 to $d$, and the $H$ deadlines are $B,\ldots,d$. The count vector is $m=(m_0,\ldots,m_d)$ of total $Q$. Define
$$
 C_h=\sum_{j=0}^h m_j,\quad
 \Phi(m)=\max_{0\le h\le d}(C_h-h-1),\quad
 M=\Phi(m)-m_0+1=\max\{0,\max_{1\le h\le d}(\sum_{j=1}^h m_j-h)\}.
$$

Admissibility of vectors is as follows:
- Even $p$: all vectors.
- Odd $p=d=2B+1$: positive mass at both even and odd deadlines.
- Odd $p=2B+1<d$: exclude vectors with support contained in any of the following sets (write $Z=d-B$):
  - Type I: $\{i,j\}$ with $0\le i<j\le B$, $j-i$ even.
  - Type II: $\{j,d-k\}$ with $1\le j\le B$, $0\le k<j$, $j-k$ odd.
  - Type III: $\{Z\}$.

In the last case, every singleton in the low region $0,\ldots,B$ or high region $Z+1,\ldots,d$ is excluded by Types I or II (using $B\ge2$); the singleton $Z$ is excluded separately. No excluded set contains a middle deadline $B+1,\ldots,Z-1$, and the only excluded set containing $Z$ is its singleton.

**Inductive claim.** Every admissible vector has feasible local configurations of total cost at most $N+\Phi(m)$, provided pending states $P_j$ are only requested if the height is at least $j$.

For height $h<B$, the cost is $\sum_{j=0}^{B-1}m_j=C_h$ (there are no pending requests above the height), at most $h+1+\Phi(m)\le N+\Phi(m)$. The rest of the induction concerns height at least $B$.

## 4. Transition inequalities

Let
$$
 L=d-p+B,\qquad S=\sum_{j=1}^{B-1}m_j,\qquad A_j=\sum_{\ell=B}^j m_\ell.
$$
The eligible $H$ deadlines are $B,\ldots,L$. Set $E=A_L$, and ordinarily reset
$$
 t_0=\max\{0,\max_{B\le j\le L}(A_j-j+B)\}
$$
colors, chosen in earliest-deadline order. This guarantees $m_B\le t_0\le E$ and $t_0\le M-S+B$, since $M\ge S+A_j-j$. The remaining prefix $A'_j=\max(0,A_j-t_0)$ satisfies $A'_j\le j-B$ for $B\le j\le L$. All these inequalities continue to hold if we increase $t_0$ to some $t\le\min(E,M-S+B)$. Below, we will only need an extra reset from $t_0=0$ to $t=1$ in certain odd cases. Note $M\ge S-(B-1)$, so $M-S+B\ge1$ always.

Choose one distinguished child of height at least $B-1$. Assign all pending selections and all resets to it. Its new vector $a$ and each other child's new vector $b$ are given by the following per-color transitions, using the old deadline $j$:
$$
\begin{array}{c|cc}
 &a&b\\\hline
 j=0&d&d\\
 1\le j\le B-1&j-1&d-j\\
 H\text{ unreset } (j\ge B)&j-1&j-1\\
 H\text{ reset } (B\le j\le L)&B-1&d-B
\end{array}
$$
No unreset color has $j=B$; all pending requests in $a$ fit its height, and $b$ has none.

We need $\Phi(a)\le M$ and $\Phi(b)\le0$.
- For $0\le h\le B-2$, the $a$ prefix is $\sum_{j=1}^{h+1}m_j$, with excess at most $M$. The $b$ prefix is empty.
- For $B-1\le h\le L-1$, the $a$ prefix is $S+t+A'_{h+1}$, with excess at most $S+t-B\le M$. The $b$ prefix is $A'_{h+1}$, with excess at most $-B$.
- For $h\ge Q-1$, both excesses are nonpositive simply because each vector totals $Q$.

For even $p=2B$, $L=Q-1$; this covers every deadline. All child vectors are admissible, so the ordinary strategy works.

For odd $p=2B+1$, $L=Q-2$, and the only missing deadline is $h=L$. The excess for $a$ is $1-m_0-\sum_{j=L+2}^d m_j$, which is nonpositive unless both subtracted counts vanish. If they vanish, the parent has all $Q$ colors in deadlines $1,\ldots,L+1$, giving $M\ge Q-(L+1)=1$. Thus $\Phi(a)\le M$ always. For $b$, the excess is
$$
 1-m_0-S-\sum_{j=L+2}^d m_j-t.
$$
It is positive only if $t=0$ and all parent colors have $H$ deadlines at most $L+1=Z$. We handle this exception together with admissibility.

## 5. Odd-p admissibility and the extra reset

### 5.1. The endpoint d=p

Here $L=B$, so $t_0=m_B$ is forced. Since $d=2B+1$ is odd, every transition in the table changes deadline parity, for either child. Positive mass in both parity classes is preserved. The sole possible positive excess for $b$ would require $t_0=0$ and all colors at deadline $B+1$ (because $Z=B+1$ and the mandatory deadline $B$ is absent), contradicting admissibility. No extra reset is needed.

### 5.2. The case d>p: ordinary positive reset

Now $Z\ge B+2$, $L=Z-1$. Suppose $t_0\ge1$. The potential inequalities already hold. If $t_0=E$, all eligible mass is at deadline $B$: indeed the maximum defining $t_0=E>0$ can attain $E$ only at $j=B$.

For $b$, a reset introduces deadline $Z$, so $b$ can be excluded only if all its colors have deadline $Z$. That forces all eligible colors to reset, and all other parent colors to have deadline $Z+1$. Hence $t_0=E$ and the parent support is contained in $\{B,Z+1\}=\{B,d-(B-1)\}$, excluded by Type II.

For $a$, a reset introduces deadline $B-1$. An unreset eligible color would map into $B,\ldots,Z-2$. Deadline $B$ has opposite parity from $B-1$, while any larger deadline here is middle. In either case it would make $a$ admissible. Therefore an excluded $a$ requires $t_0=E$, so all eligible mass has parent deadline $B$. Any other color must map to the possible second member of an excluded pair containing $B-1$.
- If the second member is low, say $i<B-1$ with $B-1-i$ even, its parent deadline is $i+1$. The parent is then supported in $\{B,i+1\}$, excluded by Type I.
- If the second member is high, say $d-k$ with $k<B-1$ and $B-1-k$ odd, its parent deadline is 0 for $k=0$ or $d-(k-1)$ for $k\ge1$. In the first case $B$ is even and $\{0,B\}$ is excluded by Type I. In the second, $\{B,d-(k-1)\}$ is excluded by Type II since $B-(k-1)$ is odd.
- If there is no second member, all parent colors have deadline $B$, excluded.

These contradictions prove ordinary positive resets preserve admissibility.

### 5.3. The case d>p: ordinary zero reset

Now $m_B=0$ and $m_{B+1}\le1$ (deadline $B+1$ is eligible, and its prefix has size at most 1). Use $t=0$ unless $\Phi(b)>0$ or one of the child vectors is excluded. We prove that in each failing case $t=1$ is legal and repairs both successors and the potential inequalities. Since $M-S+B\ge1$, only $E\ge1$ needs to be established for legality.

**Positive excess of b.** If $\Phi(b)>0$, the preceding prefix calculation implies that all parent colors are in $B+1,\ldots,Z$. Admissibility forbids all at $Z$, so there is an eligible color in $B+1,\ldots,Z-1$. Reset the earliest one. Now $b$ contains $Z$ and at least one other deadline in $B,\ldots,Z-1$ (since $Q>1$), so is admissible. The vector $a$ contains $B-1$ and at least one unreset deadline in $B,\ldots,Z-1$; deadline $B$ has opposite parity, and any larger one is middle. Thus $a$ is admissible. The new $t=1$ removes the positive excess.

**Excluded a.** With no reset the map to $a$ is the cyclic shift $j\mapsto j-1$ for $j\ge1$, $0\mapsto d$. An excluded singleton $Z$ would require all mass at $Z+1$, excluded in the parent. For a Type I excluded pair $\{i,j\}$ with $j<B$, its preimage is a Type I pair $\{i+1,j+1\}$. For a Type II pair $\{j,d-k\}$ with $j<B$, the preimage is $\{0,j+1\}$ when $k=0$ (Type I since $j$ is odd), and $\{j+1,d-(k-1)\}$ otherwise (Type II since $j-k+2$ is odd). All these are impossible. Thus an excluded $a$ must have support in a Type I or II pair whose larger low member is $B$ (Type II has low member $B$). Its parent contains exactly one color of deadline $B+1$: it is at most one by the prefix bound, it must be present because otherwise the parent is supported on an excluded low/high singleton, and the remaining $Q-1$ colors lie at the preimage of the other member. This makes $E\ge1$.

Reset that single deadline-$B+1$ color (it is earliest eligible). In $a$ its image changes from $B$ to $B-1$. For Type I, the other member has parity equal to $B$, hence opposite to $B-1$; for Type II, the other member is $d-k$ with $B-k$ odd, so $B-1-k$ is even and the new pair is not excluded. In $b$ the reset introduces $Z$, and the remaining colors map to high deadlines: for Type I they come from pending deadline $i+1\le B-1$; for Type II they come from 0 or a high deadline, also mapping high. Hence $b$ is admissible.

**Excluded b.** With no reset, $b$ has no deadlines less than $B$: pending and root colors map high, and unreset $H$ colors have deadline at least $B+1$ before the shift. A Type I pair would therefore require all $b$ colors at deadline $B$, contradicting $m_{B+1}\le1<Q$. The singleton $Z$ would force all mass at $Z+1$, excluded in the parent. The remaining excluded pair has form $\{B,d-k\}$ with $0\le k<B$, $B-k$ odd. The parent preimages of $d-k$ are 0 when $k=0$, or the pair $\{k,d-(k-1)\}$ when $k\ge1$. These supports are excluded (the latter Type II). Thus $m_{B+1}=1$ is necessary. Reset that single earliest eligible color, giving $b$ a support containing $Z$ and the distinct high deadline $d-k$. For $a$, the reset contributes $B-1$ and the other colors come from the stated preimages. If $k=0$, these map to $d$, and $B-1$ is even (since $B-k$ odd), so the pair is not excluded. If $k\ge1$, they map to $k-1$ and/or $d-k$; the low pair $B-1,k-1$ has opposite parities, and the high pair $B-1,d-k$ has even difference parameter $B-1-k$, not Type II. Thus $a$ is admissible in either case.

This proves that any ordinary zero-reset failure is repaired by one reset, with both children admissible. The potential inequalities hold for $t=1$ by Section 4, including the remaining $b$ prefix. These cases are exhaustive.

## 6. Finish the induction and global averaging

When height is at least $B$, the selected root cost across colors is $m_0$. With $c\ge1$ children the inductive cost bound is
$$
 m_0+\sum_{j=1}^c N_j+\Phi(a)+(c-1)\Phi(b)
 \le N+m_0-1+M=N+\Phi(m).
$$
All configurations satisfy their designated state by Section 2; all required pending depths are available. This proves the claim for arbitrary finite rooted trees.

If $T$ has no path of order $Q$, its diameter is at most $Q-2\le d$, and one vertex suffices. Otherwise fix any path $v_0,\ldots,v_{Q-1}$ of order $Q$. Construct $Q$ colors, selecting one path center $v_j$ in color $j$. Each off-path component $U$ attaches to a unique path vertex $v_i$ by one edge, and its root is the component endpoint. In color $j$ the true external vertex is $v_j$ at distance $|i-j|+1\le Q$. Request $H_{|i-j|+1}$.

This phase vector has only $H$ states; its prefix at $h\le d-1$ counts vertices $v_j$ with $|i-j|\ge d-h$. Its value is
$$
 \max(0,i-d+h+1)+\max(0,Q-i-d+h).
$$
Each term is at most $h$ (indeed at most $\max(0,h-B+1)$); when both terms are positive their sum is $2h-d-B+2\le h$. At $h=d$ the total is $Q\le d$. Consequently $\Phi=-1$. The vector is admissible when $p$ is odd, since it contains both deadlines $d$ and $d-1$. At $d=p$ these have opposite parity; for $d>p$ both are distinct high deadlines and no excluded pair contains two high members.

Apply the claim independently to each component. The branch solutions combine with their path center in each color: every local selected vertex is at least $B+1$ from the path, so distances across components are at least $2B+2\ge p+1$. Its external constraint enforces the distance to the true path center; all path vertices lie within $Q-1\le d$ of that center, and all local vertices are dominated. Thus the resulting $Q$ global sets are feasible. If there are $b$ off-path components, the sum of their costs is at most
$$
 Q+\sum_U(|U|-1)=n-b.
$$
Taking the smallest establishes the path refinement and hence the upper bound. Combined with Section 1 and the earlier p=3 upper bound, this resolves the sharp leading coefficient for every pair $3\le p\le d$.

## 7. Reproducibility and status

The independent finite checker [all-p-phase-agent37.py](../sims/all-p-phase-agent37.py) enumerates admissible vectors, checks the transition/admissibility inequalities, base-height costs and path vectors. Executed for every pair $4\le p\le d\le11$, totaling 1,680,813 vectors, all passing. It was split into two invocations at d=11 due to a local command timeout; all pairs completed. These checks are a regression aid only; the symbolic proof establishes every pair. The earlier p=3 and p=4,5 manuscripts are special-case derivations. The improved lower family is a distinct analytic argument and needs no search. Independent review and scoped novelty assessment of this new companion are required; do not increment the already internally verified original conjecture count. The optimal subleading term remains open.


**Quantitative update:** [subleading-gap-agent37.md](subleading-gap-agent37.md) strengthens the limsup to a full limit, gives sparse branching cores at every sufficiently large order, and proves a universal logarithmic deficit and a quantitative polynomial lower-family deficit. The leading coefficient here is unchanged.
