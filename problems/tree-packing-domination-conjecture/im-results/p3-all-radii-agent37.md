# Sharp leading-order theorem for 3-packing distance domination in trees, every radius

**Status:** complete analytic companion theorem, awaiting independent mathematical review and scoped novelty assessment. This does not increment the distinct original-problem count: Bujtás et al., Conjecture 6.2, is already internally refuted.

## Theorem

For every nonempty finite tree $T$ of order $n$ and every integer $d\ge3$,
$$
\boxed{\gamma_d^3(T)\le \max\{1,\lfloor n/d\rfloor\}.}
$$
A 3-packing means pairwise distance at least four. The $d$-distance domination condition is distance at most $d$ from a selected vertex. For each fixed $d\ge3$, the [shortened-hub construction](short-hub-agent4.md) has $\gamma_d^3(T)/n\to1/d$, so the leading coefficient is optimal.

For $d=3$ use the complete [two-boundary induction](p3-leading-bound-agent37.md). For $d\ge4$ we prove the following stronger statement. If $P$ is any path of order $d$ in $T$, and $b$ is the number of components of $T-V(P)$, then
$$
\gamma_d^3(T)\le\left\lfloor\frac{n-b}{d}\right\rfloor. \tag{1}
$$
If no such path exists, the diameter is at most $d-2$, so a single vertex suffices. The proof of (1) is an all-order induction with a closed-form integer potential; finite-state experiments merely helped discover it.

## 1. Boundary states and independent configurations

Fix $d\ge4$. For a nonempty rooted tree $U$ with root $u$, define $d+1$ boundary states, indexed $0,1,\ldots,d$.

- State $0$: choose a 3-packing $d$-distance dominating set of $U$ containing $u$.
- State $r$ for $1\le r\le d$: the root $u$ is forbidden as a local selected vertex. There is one extra, external selected vertex $e$ at distance $r$ from $u$ on a fresh path attached at $u$. Select local vertices in $U$ such that their union with $e$ is a 3-packing and dominates all of $U$ within distance $d$. Do not count $e$ in the cost. There is no domination requirement on the external path.

A **phase vector** $m=(m_0,\ldots,m_d)$ of nonnegative integers has $\sum_{r=0}^d m_r=d$. It requests $d$ independent configurations of $U$, with exactly $m_r$ requests in state $r$. The configurations need not be disjoint; their cost is the sum of their local cardinalities. Define the vector to be admissible if
$$
m_0<d,\qquad m_2<d,\qquad m_1+m_d<d. \tag{2}
$$

The following constructive operations on a nonleaf are valid separately in each configuration. Let its children have rooted subtrees $U_1,\ldots,U_k$.

* State $0$: select the root, and give every child state $1$, with the root as its external vertex.
* State $1$ or $2$: do not select the root, and give every child state $r+1$ with the same external vertex.
* State $3\le r\le d-1$: either **advance**, giving every child state $r+1$ with the same external vertex, or **reset**, choosing one child root as a center, giving that child state $0$ and all other children state $2$ with the chosen child root as their external center.
* State $d$: reset.

For advancing, the root is dominated by the external vertex and each child root is forbidden; any local center has distance at least two from $u$. Thus centers in distinct child subtrees have distance at least four, and the same external vertex provides valid domination of all branches. For a reset, the chosen child root is at distance $r+1\ge4$ from the original external vertex. Every center in a different child subtree has depth at least two from its own child root (by its state 2 packing constraint), hence distance at least three from $u$ and at least four from the chosen child root. Other centers in the chosen child subtree are at least four from its root; all cross-child separations follow. Every local center is at least four from the original external vertex. The root is dominated; each child subtree is dominated by its prescribed configuration. The state 0 construction follows by the same separation argument, with the selected root as the common external vertex for its children.

At a leaf, state 0 costs one and all other states cost zero.

## 2. Closed-form phase potential

Interpret state 0 as a selection deadline of 0, and state $r\ge1$ as deadline $d-r+1$. For a phase vector $m$, let
$$
a_j=m_{d-j+1}\quad(1\le j\le d),\qquad C_j=\sum_{\ell=1}^j a_\ell,\quad C_0=0,
$$
and define
$$
M(m)=\max_{0\le j\le d-1}(C_j-j),\qquad
\Phi(m)=m_0-1+M(m).
$$
Equivalently, $\Phi(m)$ is the largest prefix excess of the deadlines:
$$
\Phi(m)=\max_{0\le h\le d}(m_0+C_h-h-1). \tag{3}
$$
Indeed $C_d-d=-m_0\le0$, and $M\ge0$. In particular $\Phi\ge m_0-1$.

**Lemma.** For every admissible phase vector $m$ and every nonempty rooted tree $U$ of order $N$, there exist the requested $d$ configurations with total local cost at most $N+\Phi(m)$.

### Reset rule

At a nonleaf, let $E=\sum_{r=3}^d m_r=C_{d-2}$ be the number of reset-eligible colors. We reset $t$ colors, selecting the earliest $t$ deadlines among the eligible ones. All state-$d$ colors must reset, so $t\ge a_1=m_d$. All resets are assigned to a single arbitrary distinguished child; all other children receive none. This is allowed because different colors have no mutual packing constraint.

More generally, if $x$ of the $t$ reset colors choose a given child, that child's vector $m'$ is
$$
\begin{aligned}
m'_0&=x,&m'_1&=m_0,&m'_2&=m_1+t-x,&m'_3&=m_2,\\
m'_{r+1}&=m_r-s_r&& (3\le r\le d-1),
\end{aligned} \tag{4}
$$
where $s_r$ is the number reset in state $r$. Thus only $x=0,t$ occur in our construction. We prove that both successor vectors are admissible and that
$$
\Phi(m'(0))\le0,\qquad m_0-1+\Phi(m'(t))\le\Phi(m). \tag{5}
$$
This suffices: for $k\ge1$, the induction hypothesis and the cost $m_0$ at the root give a total of at most
$$
N+m_0-1+\Phi(m'(t))+(k-1)\Phi(m'(0))\le N+\Phi(m).
$$
For $N=1$ the cost $m_0\le1+\Phi(m)$ is immediate.

### Case A: $m_2\le d-2$

Choose
$$
t=\max\left(0,\max_{1\le j\le d-1}(C_j-j+1)\right). \tag{6}
$$
There is one exception: if $m_0=d-1$ and $m_{d-1}=1$, use $t=1$ instead of the value 0 in (6).

In all cases $m_d\le t\le E$ and $t\le M+1$. For the ordinary rule, the lower bound follows from $j=1$; for $j\le d-2$ the expression is at most $E$, and for $j=d-1$ it is $E+m_2-d+2\le E$. The definition of $M$ gives the other upper bound. In the exceptional case the single eligible deadline is 2, $M=0$, so the bounds still hold. Resetting earliest deadlines leaves
$$
C'_j=\max(0,C_j-t)\le j-1\qquad(1\le j\le d-1)
$$
unreset colors with deadlines at most $j$.

For a child receiving $x$ resets, the number of new deadlines at most $h$, for $0\le h\le d-2$, is $x+C'_{h+1}$. These have prefix excess at most $x-1$, with equality at $h=0$. At $h=d-1$, all colors except the parent's $m_0$ root selections are counted, so the excess is $-m_0$; at $h=d$ it is $-1$. By (3),
$$
\Phi(m'(x))=\max(x-1,-m_0,-1). \tag{7}
$$
In particular $\Phi(m'(0))\le0$. If $m_0\ge1$, then $m_0-1+\Phi(m'(t))=m_0+t-2\le m_0-1+M=\Phi(m)$. If $m_0=0$, then $-1+\Phi(m'(t))=\max(t-2,-1)\le M-1=\Phi(m)$. This proves (5).

We check all three admissibility conditions in (2) for the children.

1. If $m'_0=d$, then $x=t=d$, and (6) can be $d$ only at $j=1$ with $C_1=d$. This would make $m_d=d$, which is forbidden. The exceptional rule has $t=1<d$.
2. If $m'_2=d$, then $x=0$, $m_0=m_2=0$, and $t=E=d-m_1$. If $E=0$, the parent has $m_1=d$. Otherwise (6) can equal $E$ only at $j=1$ with $C_1=E$ (at $j\ge2$, $C_j-j+1\le E-1$ because $m_2=0$). Thus $m_1+m_d=d$, also forbidden. The exceptional rule has $m_0=d-1>0$, so cannot cause this case.
3. If $m'_1+m'_d=d$, all child states other than 1 and $d$ vanish. By (4) and $d\ge4$ this implies $x=0$, $m_1=t=m_2=0$ and the parent is supported on states 0 and $d-1$. Since $t=0$ and $C'_2\le1$, we have $m_{d-1}\le1$. If it is zero, $m_0=d$, forbidden. If it is one, the exceptional rule makes $t=1$, a contradiction.

Thus both successor vectors are admissible.

### Case B: $m_2=d-1$

There is exactly one color outside state 2. Reset that color if it is in an eligible state (3 through $d$); otherwise do not reset. This gives $t=E\in\{0,1\}$, with $t\ge m_d$. Also $M=t$: all deadline prefixes through $d-2$ contain at most one color, and the prefix at $d-1$ contains $d-1+t$ colors. All eligible colors reset. For a child receiving $x$ resets, the prefix through new deadline $d-2$ contains $x+d-1$ colors; earlier prefixes contain just $x$. The excess at $d-2$ is $x$, at $d-1$ it is $-m_0$, and at $d$ it is $-1$. Hence $\Phi(m'(x))=x$. This gives (5) with equality in the second inequality, since $t=M$.

The child has $m'_3=d-1$, a phase distinct from 0, 1, 2 and $d$ because $d\ge4$. All three admissibility conditions follow directly. This completes the proof of the lemma by induction on $N$.

## 3. Remove the external boundary using a path

Let $P=v_0v_1\cdots v_{d-1}$ be any path of order $d$. Construct $d$ packing dominating sets, indexed by $j=0,\ldots,d-1$, starting the $j$th set with the single path center $v_j$.

Every component $U$ of $T-V(P)$ attaches to exactly one path vertex $v_i$ by one edge; root $U$ at the endpoint in $U$. In the $j$th construction it sees the genuine external center $v_j$ at distance $r=|i-j|+1$. Apply the lemma to its phase vector
$$
m_0=0,\qquad m_r=\#\{j:|i-j|+1=r\}\quad(1\le r\le d).
$$
This vector is admissible: $m_1=1$, $1\le m_2\le2<d$, and $m_d\le1$, so $m_1+m_d\le2<d$. Its $C_h$ counts the path vertices at distance at least $d-h$ from $v_i$. For $1\le h\le d-1$, this is
$$
\max(0,i-d+h+1)+\max(0,h-i)\le h.
$$
Indeed if just one term is positive it is at most $h$, and if both are positive their sum is $2h-d+1\le h$. Consequently $M=0$ and $\Phi=-1$. The sum of the $d$ local costs in $U$ is at most $|U|-1$.

For each color, the local sets from distinct components are mutually at distance at least four: each branch root is forbidden, so every selected vertex is at distance at least two from the path attachment vertex. Distances to the path center satisfy the state constraint. All component vertices are dominated, and every path vertex is within distance $d-1$ of the selected path center. Thus each of the $d$ constructions is a valid 3-packing $d$-distance dominating set.

The sum of their cardinalities is at most
$$
d+\sum_{U\text{ component of }T-V(P)}(|U|-1)=n-b.
$$
One of them therefore has size at most $\lfloor(n-b)/d\rfloor$. This proves (1), and hence the main theorem for every $d\ge4$. Together with the separate $d=3$ proof it resolves the leading-order problem for all radii.

## 4. Reproducibility and implications

The script [phase-potential-agent37.py](../sims/phase-potential-agent37.py) independently evaluates the closed-form transition inequalities, successor admissibility, and path initial states for finite $d$. Executed all admissible vectors for $d=4,\ldots,11$: respectively 63, 244, 915, 3422, 12859, 48608, 184743, and 705418 (956272 total), all passed. These checks are a regression aid, not the proof; the preceding symbolic inequalities apply to arbitrary integer $d\ge4$.

The theorem supplies the missing upper half of the sharp asymptotic density $1/d$ for fixed $p=3$. For fixed $p\ge4$ the two-level hierarchical construction in this problem directory instead disproves the leading coefficient $1/d$. The [two-level phase theorem](p4-p5-leading-bound-agent37.md) now matches the hierarchical lower bound for $p=4,5$, every $d\ge p$. The precise best lower-order correction for $p=3$ remains open. Independent mathematical review and scoped novelty assessment are required before promotion. No distinct original-problem increment is claimed.


**Update (2026-11-30):** The [general all-parameter theorem](all-p-sharp-leading-agent37.md) now establishes the sharp leading coefficient for every pair 3<=p<=d, using a deeper phase induction and a new regular-core lower construction.
