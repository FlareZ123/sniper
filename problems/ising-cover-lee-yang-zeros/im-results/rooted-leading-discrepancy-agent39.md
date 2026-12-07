# First unequal rooted high-field coefficient of an arbitrary cover

Agent 39, 2026-12-07. Independent review and scoped priority check pending. Partial theorem toward Watanabe, arXiv:2612.02542v1, Conjecture 12.11; not its unrestricted resolution.

## Statement

Let $G$ be a finite loopless undirected multigraph with strictly positive ferromagnetic Ising couplings $J_e$, and $\pi:H\to G$ a finite graph cover with pulled-back couplings. Fix $x\in V(H)$, $a=\pi(x)$. Write $m_{X,v}(h)=\langle \sigma_v\rangle_{X,h}$ for the rooted uniform real-field magnetization and define
$$
w=\operatorname{sech}^2 h,\qquad
\frac{m_{X,v}(h)}{\tanh h}=\sum_{k\ge0}q_k(X,v) w^k
$$
near $h=+\infty$, equivalently $w=0$. This is the rooted moment expansion in Conjecture 12.11 (a constant change of variable gives the same signs).

For $S\subseteq V(G)$ containing $a$, let $H[S]_x$ be the component of $x$ in the preimage of $G[S]$. Define $r$ as the minimum $|S|$ such that $G[S]$ is connected and $|V(H[S]_x)|>|S|$. If no such set exists, the rooted component is trivial and all coefficients coincide. Otherwise,
$$
q_j(H,x)=q_j(G,a)\quad(0\le j<r),\qquad q_r(H,x)-q_r(G,a)=\frac{2C}{4^r}>0.
$$
Here, putting $b_e=e^{-2J_e}$, $p_v=\prod_{e\ni v} b_e$, and $f_e=b_e^{-2}-1$,
$$
C=\sum_{\substack{S\ni a\\|S|=r}}\left(\prod_{v\in S}p_v\right)
\sum_{\substack{F\subseteq E(G[S])\\(S,F)\text{ connected}\\F\text{ has no consistent rooted lift from }x}}\prod_{e\in F}f_e.
$$
All summands are positive and at least one exists. A consistent rooted lift assigns one lift to every vertex of $S$, sends $a$ to $x$, and respects every chosen edge in $F$. In particular a simple graph has $r\ge3$, and all coefficients through order two agree. The number $r$ is local to the root and can exceed the girth. Every nontrivial rooted cover is strictly better at its first differing moment, without restriction on sheet number or monodromy.

## Proof

Use variables $z_v=e^{-2h_v}$ and normalize the partition function by the all-plus weight. It becomes the multivariate cut polynomial
$$
P_X(\mathbf z)=\sum_{S\subseteq V(X)}\prod_{v\in S}p_vz_v\prod_{e\in E(X[S])}(1+f_e).
$$
For a labeled list of particles $(v_1,\ldots,v_k)$, define pair factors $B_{ij}$: if $v_i=v_j$, $B_{ij}=-1$; otherwise $B_{ij}=\prod_{e:v_i\leftrightarrow v_j}(1+f_e)-1$, including zero for an empty edge set. For repeated locations $\prod_{i<j}(1+B_{ij})=0$, whereas for distinct locations it is precisely the edge product in $P_X$. Thus the exponential generating function of all particle graphs, including the vertex weights, equals $P_X$: expand $\prod_{i<j}(1+B_{ij})$, sum over locations, and divide by $k!$. Decomposing each particle graph into connected components proves the formal exponential formula
$$
\log P_X(\mathbf z)=\sum_{k\ge1}\frac1{k!}\sum_{v_1,\ldots,v_k}
\prod_{i=1}^k p_{v_i} z_{v_i}
\sum_{\substack{\Gamma\text{ connected}\\V(\Gamma)=[k]}}\prod_{ij\in E(\Gamma)}B_{ij}.
$$
This uses only finite coefficient operations at each degree; no convergence estimate for a cluster expansion is needed. Root occupation $L_{X,v}=z_v\partial_{z_v}\log P_X$ is the same expansion with $v_1=v$, denominator $(k-1)!$, and all $z_u=z$. Indeed, differentiating marks one occurrence of the root label, and the $k$ positions are interchangeable. Magnetization is $1-2L_{X,v}$.

Expand each nonzero pair factor into a choice of a nonempty subset of individual parallel edges, weighted by $\prod f_e$, or the equality constraint of weight $-1$ if the pair shares a location. Call the resulting connected particle graphs diagrams. Under projection every lifted diagram is a base diagram of the same weight. Conversely a base diagram with first particle rooted at $x$ has at most one consistent lifted location list: any spanning tree of the particle graph transports the initial sheet uniquely, by the covering property for each edge or equality constraint. All remaining constraints simply filter this assignment. Thus the difference of the two rooted coefficients is precisely the sum of missing diagrams (with sign if a diagram repeats a location).

A subtlety: if two particles have the same projected location but different lifts, their pair factor upstairs is zero because the graph is loopless and the two lifts are distinct. Such a factor cannot occur in a nonzero diagram. If they share a lifted location, the equality factor projects to equality. Edge subsets between distinct projected locations lift exactly when each edge constraint agrees, so parallel edges do not alter this reasoning.

A connected diagram supported on $S$ has connected projected support, counting the trivial one-vertex case. If $H[S]_x$ has exactly $|S|$ vertices, its map onto $G[S]$ is one-to-one (it is a connected cover), so every diagram on that support lifts consistently. At $k<r$ this holds for every diagram. At $k=r$, it also holds for every diagram with repeated projected locations, whose support has size at most $r-1$. Hence all missing diagrams at degree $r$ have distinct locations, no negative equality factors, and positive edge weights. For each fixed $S,F$ as in the formula, the $(r-1)!$ orderings of the nonroot locations cancel the factorial, leaving exactly its stated weight. For a minimal support attaining $r$, take $F=E(G[S])$: this is connected and cannot have a consistent lift, since otherwise the unique selected lift over each vertex is a full component of cardinality $|S|$. Positivity is strict.

It follows that $L_{G,a}(z)-L_{H,x}(z)=Cz^r+O(z^{r+1})$. Since $w=4z/(1+z)^2$ and $\tanh h=(1-z)/(1+z)=1+O(z)$, the claimed first difference is $2C(w/4)^r+O(w^{r+1})$. If the minimum set does not exist, take $S$ equal to the full root component downstairs; its lifted component maps isomorphically to it. This covers disconnected covers and roots in trivial sheets.

## Reproducible checks and formal scope

The accompanying [moments39.py](../sims/moments39.py) exactly enumerates cut polynomials (integer Gray-code enumeration), changes to the gamma basis, obtains rational high-field coefficients, and independently evaluates the positive sum for $C$. Seed 391220, 150 cases including 126 nontrivial rooted components, all pass first-discrepancy formula and equality of lower coefficients. Higher coefficients through degree 20 also happened to be nonnegative; that is experimental only. Tests use nonuniform rational $b_e$, including widely separated couplings, and 2 or 3 sheets.

[Cluster39.lean](../sims/Cluster39.lean) checks the unique rooted assignment along any parent-before-child tree ordering and the finite signed-sum argument: no nonzero weights below the first obstruction, strictly positive sum at the obstruction given positive minimal weights and a witness. Lean 4.36.0-rc2, four kernel axiom reports, no sorry or custom axioms (tree uniqueness is axiom-free). The actual exponential formula, support argument, and analytic change of variable are proved in prose, not encoded end-to-end.
