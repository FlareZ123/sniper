# Quantitative extremal bounds beyond the sharp leading coefficient

Agent 37, 2026-11-30. Companion to [all-p-sharp-leading-agent37.md](all-p-sharp-leading-agent37.md); independent review and scoped novelty pending.

Fix integers $3\le p\le d$, and put $B=\lfloor p/2\rfloor$, $Q=d-B+1$, $L=\max(p+1,Q+1)$, and $a=1+\lfloor\log_2 B\rfloor$. For $n\ge Q$, define
$$
 F(n)=\max_{|V(T)|=n}\gamma_d^p(T),\qquad \delta(n)=n-QF(n).
$$

**Theorem.** There are positive constants $c,C$ depending only on $(d,p)$ such that for every sufficiently large integer $n$,
$$
 c\log n\le\delta(n)\le C n^{a/(a+1)}.
$$
In particular the sharp leading coefficient is a full limit, not merely a limsup: $F(n)/n\to1/Q$. The upper bound on the deficit improves the regular-core construction by using only $a$ nontrivial branching levels rather than $B$. The logarithmic lower bound on the deficit comes from a stronger long-path averaging theorem. The optimal subleading exponent remains unresolved.

## 1. Sparse branching lower family, at every order

Choose levels $j_1=1$ and, until $j_i=B$, set
$$
 j_{i+1}=\left\lceil\frac{B+j_i+1}{2}\right\rceil.
$$
The quantity $B-j_i+1$ starts at $B$ and is replaced by its integer half rounded down each step. Thus the number of chosen levels is exactly $a=1+\lfloor\log_2 B\rfloor$, ending with $B$.

Build a rooted core of height $B$, with branching factor $k$ at levels $j_i$ (every vertex of depth $j_i-1$ has $k$ children) and branching factor one at all other levels. Its $H=k^a$ leaves are hubs. Give every hub $s$ private legs of length $Q$ as in the all-parameter theorem. Let $K_i$ be the product of branching factors through level $i$ (so $K_0=1$, $K_B=H$). The core size $N_0=\sum_{i=0}^B K_i$ is at most $(B+1)H$.

As in the regular-core proof, a selected vertex at depth $x$ can hit (distance at most $B-1$ from) hubs only for $1\le x\le2B-1$, and hits at most $H/K_{\lceil(x+1)/2\rceil}$ hubs by the LCA condition. At most $K_{\max(0,x-B)}$ selected vertices can occur at that depth among vertices that hit hubs, by grouping them by ancestor at depth $\max(0,x-B)$ and using the packing distance. The fraction hit at each depth is therefore at most
$$
 \frac{K_{\max(0,x-B)}}{K_{\lceil(x+1)/2\rceil}}.
$$

Every interval of levels
$$
 [\max(0,x-B)+1,\lceil(x+1)/2\rceil]\qquad(1\le x\le2B-1)
$$
contains a chosen branching level. If $x\le B$ the interval contains 1. Otherwise write $z=x-B\in[1,B-1]$; take the largest chosen $j_i\le z$. The next level satisfies $j_{i+1}>z$ and $j_{i+1}\le\lceil(B+z+1)/2\rceil=\lceil(x+1)/2\rceil$. Thus every displayed ratio is at most $1/k$. At most $(2B-1)H/k$ hubs can be hit, and each unhit hub forces one selected vertex on each of its $s$ private legs. This yields
$$
 \gamma_d^p(T)\ge(1-(2B-1)/k)Hs.
$$

For every sufficiently large specified integer $n$, take $k=\lfloor n^{1/(a+1)}\rfloor$, $H=k^a$, and $s=\lfloor(n-N_0)/(QH)\rfloor\ge1$. Pad the tree to order exactly $n$ by attaching a single new path of length $r=n-N_0-QHs$ at the root. Here $0\le r<QH$. No vertex in this padding hits a hub (its distance is greater than $B-1$), so the lower argument remains valid. It gives
$$
 \delta(n)\le N_0+r+Q(2B-1)Hs/k
 \le (B+1+Q)H+(2B-1)n/k=O(n^{a/(a+1)}).
$$
For $B=1$ this is the square-root scale on the lower-family side. For $B=2,3$ the exponent is $2/3$; for $4\le B\le7$ it is $3/4$, and so on. This proves a uniform-in-order estimate, not just a sequence estimate.

## 2. A long-path upper theorem

The following extends the earlier path-of-order-$Q$ refinement. Let $P$ be any path of order $m=kL+Q$ for an integer $k\ge0$. At each vertex $v_i$ of the path (indexed $0,\ldots,m-1$), let $b_i$ be its number of attached off-path components, and put $b=\sum_i b_i$.

For $p\ge4$,
$$
 Q\gamma_d^p(T)\le n-k(L-Q)-b.
 \tag{1}
$$
For $p=3$, one instead obtains
$$
 Q\gamma_d^3(T)\le n-k(L-Q)-\sum_{i:\ i\bmod L\ne Q}b_i.
 \tag{2}
$$
Here $Q=d$, $L=d+1$ in the latter case. In particular with $k=0$, both formulas give the earlier one-path saving, now also at $d=p=3$.

### 2.1. Complete phase lemma at d=p=3

The only previous boundary-phase case not already handled by the all-parameter manuscripts is $d=p=3$. Use the four states $R,H_1,H_2,H_3$ of the p=3 phase construction, with $R$ selecting the root, and $H_r$ forbidding the root and specifying an external center at distance $r$. The three colors have multiplicity vector $(R,H_1,H_2,H_3)$ totaling three. Define the allowed vectors and potentials by the table:

| vector | potential |
|---|---:|
| (0,0,1,2) | 0 |
| (0,0,2,1) | 0 |
| (0,1,1,1) | -1 |
| (0,1,2,0) | -1 |
| (0,2,1,0) | -1 |
| (1,0,0,2) | 1 |
| (1,0,1,1) | 0 |
| (1,1,0,1) | 0 |
| (1,1,1,0) | 0 |
| (1,2,0,0) | 0 |
| (2,0,0,1) | 1 |
| (2,1,0,0) | 1 |

Every $H_3$ color must reset at a nonleaf; assign all resets to one chosen child (choose any child even if there are no resets). The selected child has vector $a=(H_3,R,H_1,H_2)$, and all other children have $b=(0,R,H_1+H_3,H_2)$. These are valid by the p=3 state operations (advance $H_1,H_2$; reset $H_3$ selecting a child root, with other children in $H_2$; $R$ selects root and sends $H_1$ to children). The root is dominated by the external center in each $H_r$. Across-child distances are at least four, as checked in the earlier p=3 proof. The table directly verifies in every row that both child vectors occur, $\Phi(b)\le0$, $\Phi(a)\le\Phi(m)-R+1$, and $R\le1+\Phi(m)$. The last is the leaf condition. Induction therefore gives the same total local cost bound $N+\Phi$ for every listed vector and arbitrary tree order. No finite-tree enumeration is involved.

### 2.2. Periodic path centers

Number $Q$ colors by $j=0,\ldots,Q-1$. In color $j$ select path vertices at indices
$$
 j,\ j+L,\ \ldots,\ j+kL.
$$
They lie inside the path and are pairwise at distance at least $L\ge p+1$. Every path vertex is within distance $Q-1$ of a nearest path center in every color: this holds in the endpoint portions of order $Q$ because they contain the first or last center of every color, and in the middle because consecutive centers have gap $L\le2Q-1$ (which follows from $d\ge p$, $B=\lfloor p/2\rfloor$). Select one nearest center for each color and vertex. Write its distance from $v_i$ as $x_j$. In a component attached to $v_i$, use boundary state $H_{x_j+1}$ for color $j$, with that nearest center as the external selected vertex. All $x_j+1$ lie in $[1,Q]$.

The branch solutions across colors are supplied by the earlier phase lemmas. We check the required admissibility and potentials here.

**Endpoint portions.** In the first or last $Q$ path vertices, $x_j$ is no greater than the distance to the corresponding first or last center, respectively. These comparison centers are the $Q$ consecutive path vertices, one for each color. The earlier one-path prefix count implies the phase potential is at most $-1$: for p>=4 use the deadline prefix $\max_h(C_h-h-1)$, and for p=3,d>=4 use the H-only specialization of the p=3 prefix potential. For d=p=3, the actual distances give the vectors $(0,1,1,1)$ at the two ends of each endpoint block and $(0,1,2,0)$ in its middle; both have potential -1.

**Middle portion.** Between the endpoint portions all nearest distances equal circular distances from residue $i\bmod L$ to residues $0,\ldots,Q-1$ modulo $L$. For $r\ge1$ the number of colors at distance at least $r$ is at most $\max(0,L-2r+1)$, the number of residues that far away on the circle. For $r\ge2$ this is at most $d-r$, when the tail is nonempty, since $L\le d+1$; empty tails trivially satisfy every relevant prefix bound. The deadline $h=d-r$ thus has prefix at most $h$. For $r=1$ and $p\ge4$, the total $Q\le d-1$ suffices for the same inequality. For $p=3$, exactly $Q-1=d-1$ or fewer colors have distance at least 1 if $i\bmod L\ne Q$, because one color selects $v_i$. At the omitted residue $Q$, all $d$ colors have positive distance, so the prefix excess can be one larger. At deadline $d$ the total count is $Q\le d$. It follows that for $p\ge4$ the potential is $-1$ throughout; for $p=3,d\ge4$ it is $-1$ except at the omitted residue, where it is 0. For d=p=3, the middle residues 0,1,2 give the same -1 vectors as the endpoint portions, and residue 3 gives $(0,0,2,1)$ with potential 0.

**Admissibility.** For even $p\ge4$ no exclusions apply. For odd $p=d\ge5$, $L=d+1$ is even (because $Q+1\le d+1$), so all centers of a color have that color's fixed parity. The $Q$ colors include both parities, hence nearest distances (and deadlines) have both parities. For odd $5\le p<d$, $Q\ge5$. At any fixed distance from $v_i$ at most two colors can have a nearest path center, because at most two path vertices occur at that distance and the colors' path centers are disjoint. Thus at least three distinct deadlines occur and no forbidden support of size at most two contains the vector. For $p=3,d\ge4$, no root-selection colors are requested, the state $H_2$ (distance 1 to attachment) can occur at most twice, and at most three colors have states in $\{H_1,H_d\}$ together (distances 0 and $d-1$). The p=3 exclusions are therefore avoided. The d=p=3 table cases were explicitly checked above.

The off-path component local selections combine with all selected path centers in every color. A local selected vertex has distance at least $B+1$ to the path (at least two for p=3); this follows from the depth restriction in the boundary state. Thus two selected vertices in distinct components are at distance at least $2B+2\ge p+1$. Its distance to the nearest path center is at least $p+1$ by the state condition, and all other path centers are farther or equal because the component attaches at only one vertex. All component vertices are dominated, as are all path vertices. The sets are feasible.

Sum over colors. Path center cost is $Q(k+1)$, while the path itself has $kL+Q$ vertices. Each component of order $N$ costs at most $N-1$ over the colors in potential -1 and at most $N$ in potential 0. Taking the smallest global set yields (1) and (2).

## 3. Logarithmic universal deficit

For a fixed tree put $\delta_T=n-Q\gamma_d^p(T)$ and let $\Delta$ be its maximum degree. If $\gamma_d^p(T)=1$, the desired asymptotic lower bound on $\delta_T$ is immediate. Otherwise every vertex has eccentricity greater than $d$ (a single vertex of eccentricity at most $d$ would dominate), so we can start a path of order $Q$ at a maximum-degree vertex. It has at least $\Delta-1$ components off the path. Equations (1) and (2) at $k=0$ imply
$$
 \delta_T\ge\Delta-1.
 \tag{3}
$$

Root the tree anywhere and greedily follow a child of largest subtree size until a leaf. Let the resulting path have $\ell$ edges and $b$ off-path components. At each internal path vertex with $k_i$ children, its subtree size is at most $(k_i+1)$ times the chosen child's subtree size. Hence
$$
 \log_2 n\le\sum_i\log_2(k_i+1)\le\sum_i k_i=\ell+b.
 \tag{4}
$$
Let its order be $m_0=\ell+1$.

For $p\ge4$, if $m_0\ge Q$, truncate the path to the longest order $m=kL+Q$ not exceeding $m_0$. Fewer than $L$ vertices are lost, accounting for at most $L\Delta$ old off-path components. Formula (1) yields $\delta_T\ge k(L-Q)+b-L\Delta$. Separately $\delta_T\ge k(L-Q)$ since the actual off-path component count is nonnegative. By (3), $m_0$ and $b$ are both $O_{d,p}(\delta_T+1)$. If $m_0<Q$, the same follows from $b\le m_0\Delta$.

For $p=3$, assume first $m_0\ge Q+L-1$. Take $k=\lfloor(m_0-(L-1)-Q)/L\rfloor$ and $m=kL+Q$. There are $L$ subpaths of this order beginning at indices $s=0,\ldots,L-1$ of the original path, all lying within it. Their common intersection omits fewer than $3L$ original vertices and hence at most $3L\Delta$ original off-path components. Each intersection vertex has its relative index $i-s\bmod L$ attain each residue exactly once. Thus at least $L-1$ shifts count its attached original components in (2). Some shift counts at least $(L-1)(b-3L\Delta)/L$ original components. Formula (2), and also its nonnegative component count, give
$$
 \delta_T\ge k(L-Q),\qquad
 \delta_T\ge k(L-Q)+\frac{L-1}{L}(b-3L\Delta).
$$
Since $m_0-m<2L$ and (3) holds, both $m_0$ and $b$ are $O_d(\delta_T+1)$. If $m_0<Q+L-1$, use the bounded path order and (3) directly as before.

Combining either case with (4) gives $\log n=O_{d,p}(\delta_T+1)$ uniformly in trees with $\gamma\ge2$; those with $\gamma=1$ satisfy it as well for sufficiently large $n$. Thus $\delta(n)\ge c\log n$ for large $n$. Together with Section 1 this proves the theorem.

## Scope

These are analytic quantitative refinements of the sharp leading-order theorem. The logarithmic universal deficit does not match the polynomial deficit of the refined lower family, so no sharp subleading correction or exponent is claimed. In particular the original conjecture's exact square-root coefficient remains false, and even for p=3 a matching universal square-root-order deficit is not yet established here. Independent review and scoped novelty are pending.
