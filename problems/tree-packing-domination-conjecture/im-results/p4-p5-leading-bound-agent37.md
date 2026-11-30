# Sharp leading-order bounds for p=4 and p=5, every domination radius

Agent 37, 2026-11-30. Companion theorem; independent review and scoped novelty assessment pending.

## Statement

For every nonempty tree $T$ of order $n$ and integers $4\le p\le5$, $d\ge p$,
$$
\gamma_d^p(T)\le\max\{1,\lfloor n/(d-1)\rfloor\}.
$$
If $T$ has a path of order $d-1$ and there are $b$ components off that path, the stronger upper bound is $\lfloor(n-b)/(d-1)\rfloor$. Here a $p$-packing has pairwise distances at least $p+1$; domination distance is at most $d$. For each fixed $(d,p)$ in this range, the hierarchical-spider family of Agent 4 gives limiting density $1/(d-1)$, so the coefficient is sharp.

## 1. Boundary states and operations

Set $q=d-1$. Consider a nonempty rooted tree $U$ (root $v$, order $N$). The following states specify a local solution, always requiring all local vertices to be dominated and the selected vertices to form a $p$-packing (including the specified external vertex when present):
- $R$: the root is selected; no external vertex.
- $P$: the root is not selected, exactly one child of the root is selected; no external vertex. Requested only when the root has a child.
- $H_r$, $1\le r\le d-1$: no vertex at depth 0 or 1 is selected. An external selected vertex $e$ is placed at distance $r$ from the root along a fresh path meeting $U$ only in the root. Domination is required only in $U$, and $e$ is not counted in the local cost.

The following operations build valid states from child solutions:
1. For $R$, select $v$ and request $H_1$ in every child. Their local selected vertices have distance at least $p+1$ to $v$ and pairwise distances across children at least $2(p+1)$.
2. For $P$, choose one child $w$ in state $R$ and request $H_2$ in all others, using $w$ as the external selected vertex. In the other children the local vertices have depth at least $\max(2,p-1)$ from their child roots, so distance at least $p$ from $v$. Their distances to any selected vertex in the chosen child are at least $p+1$. Distances across the other children are at least $2p$. The root is dominated by $w$; precisely one child is selected.
3. For $H_r$ with $r\le d-2$, one may advance to $H_{r+1}$ in every child with the same external vertex. All local selected vertices are at depth at least 3 from $v$, giving distances at least 6 across children; they meet the external packing constraint and both the root and all child trees are dominated.
4. For $H_r$ with $r\ge p-1$, if $U$ has height at least 2, one may reset. Choose a nonleaf child $w$ in state $P$, so its selected child $z$ is at depth 2 from $v$; all other children take $H_3$ using $z$ as the external selected vertex. Every selected vertex of the chosen subtree has depth at least 2 from $v$, and the other subtrees have local selected vertices of depth at least $1+\max(2,p-2)$ from $v$. The sums of these two lower bounds are at least $p+1$, and twice the second bound is at least $p+1$. Also $r+2\ge p+1$, so distances to $e$ are valid. The root is dominated by $e$; domination of each child tree follows from the child solutions.

When $U$ has height at most 1, every $H_r$ costs zero: the external vertex covers the entire tree. When the height is at least 2, state $H_{d-1}$ must reset under these operations. The two-level reset is essential: it preserves the depth exclusion needed for cross-child packing.

## 2. Phase potential

Take $q$ independent requests, called colors, with multiplicity vector $m=(R,P,m_1,\ldots,m_{d-1})$. Capital $R,P$ here also denote the corresponding counts. No packing condition is imposed between different colors. Give state $R$ deadline 0, $P$ deadline 1, and $H_r$ deadline $d-r+1$. Define
$$
 A_0=A_1=0,\qquad A_j=\sum_{r=d-j+1}^{d-1}m_r\quad(2\le j\le d),
$$
$$
 M=\max\{0,P-1,\max_{2\le j\le d}(P+A_j-j)\},\qquad \Phi(m)=R-1+M.
$$
Equivalently $\Phi$ is the maximum over deadlines $h$ of (number of colors of deadline at most $h$) minus $h+1$.

For $p=4$, every vector of total $q$ is admissible. For $p=5$:
- If $d=5$, require positive mass in both groups $\{R,H_2,H_4\}$ and $\{P,H_1,H_3\}$.
- If $d\ge6$, exclude vectors whose support is contained in any of
$$
 \{H_2,H_{d-1}\},\quad\{P,H_1\},\quad
 \{R,H_{d-1}\},\quad\{H_3\}.
$$

**Claim.** For every admissible vector there are solutions to the independent requests of total local cost at most $N+\Phi(m)$, provided $P=0$ when $U$ is a singleton.

If $U$ has height 0, cost $R$ is at most $1+\Phi$. If height 1, cost $R+P$ is at most $2+\Phi\le N+\Phi$ by the deadline-1 term. It remains to show the inductive step for height at least 2.

## 3. Reset strategy and potential inequalities

Write $E=\sum_{r=p-1}^{d-1}m_r=A_{d-p+2}$ for the number of reset-eligible colors. Define
$$
 t_0=\max\{0,\max_{2\le j\le d-p+2}(A_j-j+2)\}.
$$
Normally reset $t=t_0$ eligible colors, in earliest-deadline order. For $p=5$ when $t_0=0$, use $t=1$ instead in the following cases:
- $R+P+m_1+m_2=0$;
- $d\ge6$, $P+m_1=q-1$, $m_{d-2}=1$.

These choices satisfy
$$
 m_{d-1}\le t\le E,\qquad t\le M-P+2.
$$
Indeed, the deadline-2 term gives the lower bound and every term for $t_0$ is at most $E$. The potential bounds $t_0$ above by $M-P+2$ (which is at least 1). In the first exception, eligibility is nonempty because admissibility rules out all colors in $H_3$; in the second, $d-2\ge4$. Hence both extra resets are legal. After resets, the remaining $H$-prefix counts satisfy
$$
 A'_j=\max(0,A_j-t)\le j-2\quad (2\le j\le d-p+2).
$$

Choose a single distinguished nonleaf child and assign every $P$ choice and every $H$ reset to it. Its new vector $a$ and each other child's new vector $b$ have counts
$$
\begin{array}{c|cc}
 &a&b\\\hline
 R&P&0\\
 P&t&0\\
 H_1&R&R\\
 H_2&m_1&m_1+P\\
 H_3&m_2&m_2+t\\
 H_{r+1}\ (3\le r\le d-2)&m_r-s_r&m_r-s_r
\end{array}
$$
where $s_r$ is the number reset in state $H_r$. They each total $q$, and no leaf receives a pending $P$ request. We show
$$
 \Phi(a)\le M,\qquad \Phi(b)\le0.
$$

At deadline 0, the excess is $P-1\le M$ for $a$, and $-1$ for $b$. For $1\le h\le d-p+1$, the excess is at most $P+t+A'_{h+1}-h-1\le P+t-2\le M$ for $a$ and $A'_{h+1}-h-1\le-2$ for $b$. This also works for $h=1$, since all reset-selected and pending counts are included in $a$.

For both $p$, the excess at deadline $d-2$ is $-R-m_1$ for $a$, and $-R-P-m_1$ for $b$; at deadline $d-1$ it is $-1-R$ for both; at deadline $d$ it is $-2$. These are nonpositive.

For $p=5$ there is exactly one remaining deadline, $d-3$. The excess is $1-R-m_1-m_2$ for $a$, which is nonpositive unless all three counts vanish. In that case $P+A_{d-2}=q$, giving $M\ge1$. For $b$ the excess is $1-R-P-m_1-m_2-t$, nonpositive by the first extra-reset rule. (At $d=5$, the same argument includes deadline 2.) This proves the claimed inequalities.

## 4. Admissibility is preserved

Only $p=5$ needs attention. When $d=5$, every transition changes the group of every color: $R\to H_1$, $P\to R$ or $H_2$, $H_1\to H_2$, $H_2\to H_3$, $H_3\to H_4$, and $H_4\to P$ or $H_3$. Thus both groups stay nonempty.

Suppose $d\ge6$. We check each excluded support using the transition table. Under the ordinary rule, if $t=E$ then all eligible colors lie in $H_{d-1}$: when $E>0$, only the deadline-2 term can attain $E$ (all later terms are at most $E-1$). The assertion also holds vacuously for $E=0$.

- **All $H_3$.** For $a$ this forces all parent colors in $H_2$, excluded. For $b$ this requires the parent to be supported on $H_2$ and reset-eligible states, all eligible colors reset. With the ordinary rule this forces support in $\{H_2,H_{d-1}\}$, excluded. The first exception has all colors in $H_{\ge3}$ and resets only one; it cannot reset all $q>1$ colors (and any $H_3$ color advances to $H_4$). The second exception has positive $P+m_1$, which contributes to $H_2$ in $b$.
- **Support in $\{P,H_1\}$.** For $b$ it would force the parent to be all $R$, excluded. For $a$ it forces parent support in $R$ and reset-eligible states, all eligible colors reset; the ordinary rule gives forbidden support $\{R,H_{d-1}\}$. The first exception cannot reset every color and has no $R$; the second has positive $P+m_1$, contributing $R$ or $H_2$.
- **Support in $\{R,H_{d-1}\}$.** For $b$ this means all $H_{d-1}$ from unreset $H_{d-2}$, impossible because then $t_0\ge q-1>0$. For $a$ it requires $t=0$ and parent support in $P,H_{d-2}$. The deadline-3 term gives $m_{d-2}\le1$; zero means all $P$, excluded, and one triggers the second extra reset.
- **Support in $\{H_2,H_{d-1}\}$.** For $a$ it requires $t=0$ and parent support in $H_1,H_{d-2}$. For $b$ it requires $t=0$ and parent support in $P,H_1,H_{d-2}$. Again $m_{d-2}\le1$; zero is forbidden support $\{P,H_1\}$, and one triggers the second extra reset.

This exhausts the exclusions.

The claim now follows by induction: if there are $k\ge1$ children, the combined cost is at most
$$
 R+\sum_{j=1}^k N_j+\Phi(a)+(k-1)\Phi(b)
 \le N+R-1+M=N+\Phi(m).
$$

## 5. Global averaging along a path

If no path has order $q=d-1$, the diameter is at most $d-3$, so a single vertex suffices. Otherwise fix any path $v_0,\ldots,v_{q-1}$ of order $q$, and in color $j$ select exactly the path vertex $v_j$. Every component off the path attaches by a unique edge to a path vertex $v_i$. Root it at the endpoint in the component. Its color $j$ sees external distance $|i-j|+1$ in $[1,d-1]$, so use state $H_{|i-j|+1}$.

This phase vector has $R=P=0$, and $A_h$ counts path vertices with $|i-j|\ge d-h$; it is at most $h-1$ for $2\le h\le d-1$. Indeed the number equals
$$
 \max(0,i-d+h+1)+\max(0,h-1-i),
$$
and either positive term is at most $h-1$, while their sum if both positive is $2h-d\le h-1$. At deadline $d$, all $q=d-1$ colors are counted. Therefore $M=0$ and $\Phi=-1$. Admissibility for $p=5$ holds because both $H_1$ and $H_2$ occur (including in opposite groups when $d=5$); for $d\ge6$ no excluded set contains both.

For each color the branch solutions combine with its path center. Local selected vertices are at depth at least 2 from their branch roots, hence distance at least 3 from the path; pairs in distinct components are separated by at least 6, enough for $p=4,5$. The external packing constraints hold, and all path vertices lie within $d-2$ of the path center. Thus each color gives a feasible global set.

If there are $b$ off-path components, the sum of the $q$ costs is at most $q+\sum_U(|U|-1)=n-b$. Taking the smallest proves the path bound and the main theorem. The construction [hierarchical-spider-agent4.md](hierarchical-spider-agent4.md) has $h=d-\lfloor p/4\rfloor=d-1$ for $p=4,5$ and densities tending to $1/h$. Consequently the optimal limiting coefficient is exactly $1/(d-1)$ for both packing radii, for every fixed $d\ge p$.

## 6. Regression and scope

The accompanying [two-level-phase-agent37.py](../sims/two-level-phase-agent37.py) checks successor admissibility, all potential inequalities, leaf/height-one bounds, and all path-initial vectors. Executed p=4, d=4,...,11 (478178 admissible phase vectors) and p=5, d=5,...,11 (477960 admissible vectors), all passing. These finite checks are not a substitute for the symbolic argument above. Independent reviews and scoped novelty checks are pending. This is a companion result, not a second count for the already-disproved original conjecture.


**Update (2026-11-30):** The [general all-parameter theorem](all-p-sharp-leading-agent37.md) extends the bound to every packing radius and supplies a stronger matching lower family. This manuscript remains a direct proof of the first two nontrivial cases.
