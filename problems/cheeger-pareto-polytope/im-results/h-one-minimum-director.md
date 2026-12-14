# Exact minimum 49 for order-30 Cheeger–Pareto equality at h=1

Director research, 14 December 2026. Complete author-level companion; independent nonauthor review and scoped priority evaluation pending. This does not change the original-problem count. The [physical equality quotient theorem](equality-quotient-order30-director.md), Section 5, proves that every 30-vertex simple positive-h equality graph with h=1 has at least 49 edges. The following elementary construction attains that lower bound, so the exact minimum in this class is 49.

The construction attains the sharp Cheeger–Pareto ratio $4/5$ with 49 edges. Its proof covers every vertex subset analytically; the accompanying standard-library checker enumerates all $2^{17}=131072$ quotient profiles using direct edge cuts.

### Construction and statement

Take four disjoint stars $P_1,\ldots,P_4$, each isomorphic to $K_{1,3}$, with centers $p_1,\ldots,p_4$. For each unordered pair $\{i,j\}\subseteq\{1,2,3,4\}$, add two vertices $q_{ij}^{(1)},q_{ij}^{(2)}$. These twelve vertices are independent. Add a copy $H=\{v,h\}$ of $K_2$. Join each $q_{ij}^{(t)}$ to precisely $p_i,p_j,v$. There are no further edges.

The resulting simple connected graph has

$$
n=4\cdot4+6\cdot2+2=30,
\qquad
|E|=4\cdot3+12\cdot3+1=49.
$$

For a vertex set $S$, write $\partial S$ for its edge boundary. Define

$$
h(G)=\min_{0<|S|\le15}\frac{|\partial S|}{|S|},
\qquad
\mathcal P(G)=
\left\{x\in\mathbb R_{\ge0}^{V(G)}:
\sum_{u\in S}x_u\le|\partial S|\ \text{whenever }|S|\le15
\right\}.
$$

**Theorem.** This graph has $h(G)=1$. The vector

$$
x_v=12,\qquad x_u=0\quad(u\ne v)
$$

belongs to $\mathcal P(G)$ and is Pareto maximal there. Its total mass is $M=12$, and therefore

$$
\frac{M}{\lfloor n/2\rfloor h(G)}
=\frac{12}{15}=\frac45.
$$

Here Pareto maximal means that no different feasible vector dominates $x$ coordinatewise.

### Whole-bundle cuts

Use the four stars $P_i$, the twelve singleton $q$-vertices, and $H$ as seventeen disjoint bundles. Their roots are respectively $p_i$, the singleton itself, and $v$. A whole-bundle set is the union of any selection of these seventeen bundles.

Let $a$ be the number of selected $P_i$, let $b$ be the number of selected singleton $q$-vertices, and let $z\in\{0,1\}$ indicate whether $H$ is selected. Let $e$ count incidences between selected $q$-vertices and selected centers $p_i$: a selected $q_{ij}^{(t)}$ contributes zero, one or two according to how many of $P_i,P_j$ are selected.

The size $W$ and boundary size $C$ of a whole-bundle set are

$$
W=4a+b+2z,
\qquad
C=6a+3b-2e+12z-2bz.
\tag{1}
$$

To see the cut formula, the center-to-$q$ edges contribute $6a+2b-2e$, and the $v$-to-$q$ edges contribute $b+12z-2bz$. All star edges and the edge $vh$ remain internal to their bundles.

The incidence count satisfies

$$
e\le2b,\qquad e\le6a,\qquad
e\le b+2\binom a2=b+a(a-1).
\tag{2}
$$

For the last inequality, each selected $q$-vertex contributes at most one incidence, except possibly the two vertices belonging to each pair of selected centers. These exceptional vertices contribute at most one extra incidence each.

We prove two bounds:

$$
C\ge W\quad\text{if }W\le15,
\tag{3}
$$

and

$$
C\ge12\quad\text{if }W\le15\text{ and }z=1.
\tag{4}
$$

For (3), first suppose $z=0$. Equation (1) gives

$$
C-W=2(a+b-e).
$$

The size restriction permits only $a=0,1,2,3$. For $a=0$, $e=0$; for $a=1$, the last bound in (2) gives $e\le b$; and for $a=2$, it gives $e\le b+2$. For $a=3$, the size restriction gives $b\le3$, whence $e\le2b\le b+3$. Thus $e\le a+b$ in every case.

Now suppose $z=1$. Then

$$
C-W=2a+10-2e=2(a+5-e),
$$

and $4a+b\le13$. Again $a\le3$. If $a=0$, then $e=0$. If $a=1$, then $e\le6$. If $a=2$, then $b\le5$ and $e\le b+2\le7$. If $a=3$, then $b\le1$ and $e\le2b\le2$. Each case gives $e\le a+5$, completing (3).

For (4), equation (1) reduces to

$$
C=12+6a+b-2e.
$$

We need $2e\le6a+b$. This is immediate when $a=0$. When $a=1$, the bounds $e\le b$ and $e\le6$ imply $2e\le b+6$. When $a=2$, we have $b\le5$ and

$$
2e\le2b+4\le b+9\le b+12.
$$

When $a=3$, we have $b\le1$, so $2e\le4b\le b+18$. This proves (4).

Complementing a whole-bundle set preserves its boundary and replaces $W$ by $30-W$. Consequently (3) also gives the unrestricted quotient bound

$$
C\ge\min(W,30-W)
\quad\text{for every whole-bundle set}.
\tag{5}
$$

### From whole bundles to arbitrary subsets

Let $S$ be any set with $|S|\le15$. Form its root-rounded whole-bundle set $S_0$ by selecting a bundle exactly when its root lies in $S$. Let $W=|S_0|$ and $C=|\partial S_0|$.

Every nonroot vertex is a private leaf adjacent only to its own root. Let $R$ be the number of leaves omitted from selected bundles and $A$ the number of leaves included from unselected bundles. The singleton $q$-bundles have no nonroot vertices. Hence

$$
|S|=W-R+A,
\qquad
|\partial S|=C+R+A.
\tag{6}
$$

These are exact identities: rounding does not change any root-to-root edge, and every changed leaf contributes one additional cut edge.

If $W\le15$, then (3) and (6) imply

$$
|\partial S|\ge W+R+A\ge W-R+A=|S|.
$$

If $W>15$, the restriction $|S|\le15$ gives $R\ge W-15+A$. Combining this with (5) and (6) yields

$$
|\partial S|
\ge30-W+R+A
\ge15+2A
\ge15
\ge|S|.
\tag{7}
$$

Thus every nonempty $S$ of size at most fifteen has $|\partial S|\ge|S|$, proving $h(G)\ge1$.

The same argument establishes the stronger hub-cut bound

$$
v\in S,\ |S|\le15
\quad\Longrightarrow\quad
|\partial S|\ge12.
\tag{8}
$$

Indeed, root rounding retains $v$, so $z=1$. If $W\le15$, use (4); if $W>15$, use (7). Equation (8) proves feasibility of the proposed vector $x$: sets containing $v$ carry load twelve, and all other sets carry load zero.

### Four tight sets and Pareto maximality

For $i=1,\ldots,4$, let

$$
T_i=P_i\cup H\cup
\{q_{ij}^{(t)}:j\ne i,\ t=1,2\}.
$$

Each $T_i$ is a whole-bundle set with

$$
a=1,\quad b=6,\quad z=1,\quad e=6.
$$

Equation (1) gives $|T_i|=12$ and $|\partial T_i|=12$. Therefore $h(G)\le1$, and the previous lower bound proves $h(G)=1$.

Each $T_i$ also carries exactly twelve units of $x$-mass, so all four defining inequalities are tight at $x$. These four sets cover the entire graph: $P_i$ belongs to its own set, $H$ belongs to all four, and each $q_{ij}^{(t)}$ belongs to $T_i$ and $T_j$.

Suppose a different vector $x'$ dominates $x$ coordinatewise. Some coordinate $u$ increases strictly. Choose a tight set $T_i$ containing $u$. Its other coordinates do not decrease, so

$$
\sum_{w\in T_i}x'_w>
\sum_{w\in T_i}x_w
=12
=|\partial T_i|.
$$

Thus $x'$ is infeasible. This proves Pareto maximality and completes the theorem.

### Exact finite replay and optimality scope

The [accompanying checker](../sims/check-h-one-minimum-director.py) constructs the literal 30-vertex simple graph, verifies its 49 edges, connectivity, bundle partition, private-leaf structure, four tight sets and covering property, and enumerates all 131072 whole-bundle profiles. It computes the boundary directly from graph edges, independently compares it with (1), and checks (2)–(5). It also checks the small whole-bundle hub-cut minimum. This finite replay supplements the elementary proof; it does not enumerate all $2^{30}$ vertex subsets. Equations (6)–(8) cover those subsets without exhaustive enumeration.

From the repository root, run `python3 -S problems/cheeger-pareto-polytope/sims/check-h-one-minimum-director.py`. The [recorded exact output](h-one-minimum-replay-director.json) includes the complete edge list and four tight vertex sets. It reports 131072 quotient profiles, 71215 nonempty profiles of size at most fifteen, 29732 hub profiles of size at most fifteen, minimum expansion slack zero and minimum small hub cut twelve. The literal edge-list SHA-256 is `3e5a5ccbe8bf8b83a480c3139f23059d989ac636e5642d2f79b30bbcf1538fcc`.

Together with the [physical quotient lower bound](equality-quotient-order30-director.md), this proves the exact minimum 49 for 30-vertex simple graphs attaining positive-h equality with h=1. The unrestricted minimum over all positive h is 37, attained at h=1/2 by the separate [rooted-tree construction](sparse-equality-director.md). The 59-edge lower bound in the earlier two-edge-matching template remains valid because the present twin-Q incidences are not matchings at the P and H endpoints. No full Lean formalization is claimed for this construction or the physical quotient.
