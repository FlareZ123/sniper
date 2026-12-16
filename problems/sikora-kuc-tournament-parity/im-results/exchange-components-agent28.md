# Exchange components reduce finite carousel uniqueness to margin three

Agent 28, 2026-12-12 UTC. Author-level theorem and an all-host-order advance to target sizes 13 and 14. Independent review and scoped priority review pending. This does not resolve the unrestricted BLP conjecture or change the complete-original count.

## Statement

Let $n\ge m\ge5$, with $m$ odd. Write $R_m$ for the regular $m$-vertex carousel, $C_h$ for the balanced carousel of order $h$ (regular if $h$ is odd, one-vertex deletion of $R_{h+1}$ if $h$ is even), and $N_m(T)$ for the number of induced $R_m$'s in $T$.

**Theorem.** Suppose $N_m(T)=L(n,m)$, where
$$
L(h,j)=\binom{j+\lfloor(h-j)/2\rfloor}{j}
       +\binom{j+\lfloor(h-j-1)/2\rfloor}{j}
$$
is the exact maximum number of positive $j$-supports for odd $j\le h$, as well as of regular $j$-carousels. If for every $R_m$ in $T$ and every exterior vertex $x$ the signed row sum on that copy is not $3$ or $-3$, then $T\cong C_n$.

Consequently **only the absolute-margin-three band needs to be excluded for every odd target**, without excluding margins 5,7,... separately. Combined with A79's exact exclusion of all 99 cyclic classes of positive margin three at $m=13$, this proves all-host-order uniqueness for target 13 and, by the established odd-to-even reduction, 14. The previously remaining 47 margin-five and 22 margin-seven classes are unnecessary for target 13 uniqueness.

## Inputs and notation

Use the sign matrix $A$, with $A_{uv}=1$ if $u\to v$, $A_{uv}=-1$ if $v\to u$, diagonal zero. A positive support is a nonempty odd vertex set $P$ admitting a strictly positive real kernel vector of $A[P]$; its kernel is one-dimensional (delete one coordinate and reduce the even skew matrix modulo 2). For an exterior vertex define its payoff sign using that positive vector. For a regular support this is simply the sign of the unweighted row sum. Such row sums are nonzero.

The only global inputs are the A5 support identity and its equality criterion:

1. All positive $m$-sets of an equality host are $R_m$'s.
2. For every positive support $Q$ of size $m-2$, the exterior payoff sign sum $\Delta_T(Q)$ satisfies $|\Delta_T(Q)|\le\epsilon$, where $\epsilon=0$ for odd $n$, $1$ for even $n$.
3. The number of $R_{m-2}$'s in any $h$-vertex host is at most $L(h,m-2)$, attained by $C_h$.

We also use A42's margin-one exchange lemma: if $S\cong R_m$ and $|\sum_{v\in S}A_{xv}|=1$, then $x$ replaces an $i\in S$ to produce another $R_m$, and $x,i$ have identical arcs to every vertex of $S\setminus\{i\}$. This follows from condition 1 and the positive-kernel construction in A42; it requires no hypothesis concerning margins 3 or higher. In particular $S+x$ is locally transitive, being a transitive duplication of a carousel vertex.

Pinned sources: [A5 support identity](bipartisan-support-identity-agent5.md) blob 8520174516436707ed3c9d7e6c3dd2f024468b52; [equality criterion and finite count](finite-carousel-rigidity-agent5.md) blob 13e67f5e682098facb814959a7f996c0440ab049; [A42 margin-one lemma](margin-rigidity-agent42.md) blob 5217152f65f37b6cbcc1a6fe4ecbe4742c85c691. All remaining arguments below are supplied in full.

## 1. Exchange component and the margin barrier

Form the graph whose vertices are the $R_m$'s of $T$, joining two when their intersection has size $m-1$. For any connected component $\mathcal C$, let $U$ be the union of its vertex sets. If $S\in\mathcal C$ and $x\notin S$, write $d_x(S)=\sum_{v\in S}A_{xv}$. Along a single swap between copies both avoiding $x$, this odd integer changes by at most two.

Suppose $x\in U\setminus S$. Follow an exchange path starting at $S$ up to the first copy containing $x$. Immediately before that entry, its margin has absolute value one: in the entered regular copy the row sum of $x$ on the shared $m-1$ vertices is zero. Since margins $\pm3$ are forbidden on the preceding path, odd margins with absolute value at least five cannot reach the interval $[-1,1]$ by steps of size at most two. Therefore $|d_x(S)|=1$. This holds for every $S\in\mathcal C$ and every $x\in U\setminus S$, not merely for the path just used.

Conversely, an $x\notin U$ cannot have absolute margin one against any $S\in\mathcal C$, because the margin-one lemma would give an adjacent copy containing $x$. Hence its absolute margin is at least five. Its sign is constant over $\mathcal C$: a path of odd margins of absolute value at least five with steps of size at most two cannot change sign.

## 2. The component union is locally transitive

A cone is an induced directed triangle with a fourth vertex that dominates or is dominated by all three. A tournament is locally transitive iff it contains no cone. Cone status of a 4-set is invariant under switching at a vertex (reverse all its incident arcs). Every 5-set containing a cone contains exactly two cones: switch the fifth vertex to a source; the original cone remains a cone and has exactly one cyclic triangle, which together with the source gives exactly one further cone.

Fix $S\in\mathcal C$ and $x,y\in U\setminus S$, distinct. Let $i,j\in S$ be their respective margin-one replacement vertices. No cone in $S+x+y$ can omit $x$ or $y$, because $S+x$ and $S+y$ are locally transitive. It cannot omit $i$ or $j$ either: $S-i+x\in\mathcal C$, so adjoining $y$ is locally transitive by Section 1 and the margin-one lemma, and likewise with $S-j+y$ and $x$. If $i\ne j$, the sole possible cone is thus ${i,j,x,y}$. Adjoining any other vertex of $S$ gives a second cone, a contradiction.

If $i=j$, any cone must be ${i,x,y,z}$ for $z\in S\setminus\{i\}$. The three $i,x,y$ have identical arcs to all other vertices of $S$; the cone requires that they form a cyclic triangle. Delete an adjacent pair in the signed cyclic order of $S$, avoiding $i$, obtaining an $R_{m-2}$ containing $i$. Replace $i$ in that smaller carousel by the cyclic triangle. Giving each triangle vertex weight one and every other retained vertex weight three makes every skew row sum zero. Indeed the three weights total the original weight three at $i$, and the triangle has internal row sums zero. The resulting $m$-set has a strictly positive, nonconstant kernel vector, so it is not regular (one-dimensional kernel). This contradicts condition 1. Thus no cone in $U$ meets $S$ in at least two vertices: for a putative cone with two exterior vertices the preceding argument applies, and cones with at most one exterior vertex were already excluded.

If any cone $K\subseteq U$ exists, choose $S\in\mathcal C$ maximizing $|K\cap S|$. If the intersection is empty, the margin-one lemma allows one vertex of $K$ to enter by a swap, increasing it. If the intersection has size at least two, the preceding paragraph excludes it. In the remaining case let $K\cap S=\{i\}$. Every vertex of $K\setminus\{i\}$ must replace $i$, or the intersection increases. All four vertices of $K$ therefore have identical arcs to $S\setminus\{i\}$. Replace $i$ by the cyclic triangle inside $K$ in a regular $R_{m-2}\subset S$ containing $i$, using the same weights as above. Again condition 1 is violated. Hence $U$ is cone-free.

## 3. Signed runs and exchange connectivity

For completeness the following elementary structure holds in any locally transitive tournament $H$. Switch a pivot to a source. The remaining tournament has no directed triangle, as it would give a cone with the pivot. Thus it is transitive, and the original tournament is a switch of a transitive order: on vertices $1,\ldots,h$, $A_{ij}=c_ic_j$ for $i<j$ with $c_i\in\{\pm1\}$. Use the antiperiodic circle $c_{h+1}=-c_1$; rotating the order and negating signs moved through the boundary does not change the tournament. Cut at a sign change. The equal-sign runs have odd number $R$, since the product of successive sign ratios including the antiperiodic boundary is $-1$. Each run induces a transitive module: its vertices have identical arcs to every vertex outside it.

An odd selected set is positive iff the selected signs alternate in their linear order. Indeed the odd transitive sign matrix (before switching) has kernel generated by $(1,-1,1,\ldots,1)$; multiplying by the signs gives a positive vector up to scalar exactly when they alternate. In that case the induced tournament is the regular carousel, and in particular the same criterion characterizes regular odd carousels. In run language an $R_j$, $j$ odd, selects one vertex per selected run, with odd forward run gaps between consecutive selected runs cyclically (including the boundary). Each gap has an even number of unselected runs. Conversely every such run selection is alternating.

**Connectivity.** If $R\ge m$, all the $R_m$'s of $H$ are connected by one-vertex exchanges. Within a selected run the representative may be changed freely. At run level, view the cyclic selection as a tiling by $m$ selected monomers and $(R-m)/2$ adjacent unselected dominoes: each even unselected gap is tiled consecutively by dominoes. Swapping a neighboring domino and monomer (the local pattern $D M\leftrightarrow M D$) moves a selected run two positions and preserves a valid tiling. This is a one-vertex exchange. Cut at a monomer and bubble all monomers to the front to obtain a consecutive block of $m$ selected runs. If there are no dominoes, the selected run set is unique. Otherwise move the first domino after a consecutive block left across the block; this shifts its start forward two runs. Since $R$ is odd, repeated shifts by two reach every start. Thus all selections lie in one exchange component.

**Extension.** Every $R_{m-2}$ of $H$ extends to $R_m$: as $R\ge m$, some even unselected gap contains at least two unselected runs; insert the first two consecutive runs of that gap and arbitrary representatives, preserving all odd gaps.

Apply this to $H=T[U]$ of Section 2, which contains some $R_m$. Every $R_m\subseteq U$ belongs to $\mathcal C$, by connectivity; every $R_{m-2}\subseteq U$ lies in a copy in $\mathcal C$.

## 4. Every component union is a balanced carousel

For each $x\notin U$, its margin against any $S\in\mathcal C$ has absolute value at least five and constant sign. For any $Q\cong R_{m-2}\subseteq U$, extend $Q$ to $S\in\mathcal C$. Removing two entries of a margin of absolute value at least five cannot change its sign. As $Q$ is regular, this sign is precisely the payoff sign against its positive kernel. Therefore the contribution of the vertices outside $U$ to $\Delta_T(Q)$ is a constant $D$ independent of $Q$. Condition 2 gives
$$
|\Delta_U(Q)+D|\le\epsilon
\quad\text{for every }Q\cong R_{m-2}\subseteq U.
$$

Write $r_i\ge1$ for the run sizes of $U$ in Section 3. Fix a legal selection of $m-2$ runs and vary their representatives independently. For a vertex in a selected run but not the selected representative, its row sum against the representatives in the other runs is zero, because it agrees with the selected representative on these other runs and the support is regular. Its payoff sign is therefore exactly its arc to the selected representative. The sum of such signs from that run varies from $-(r_i-1)$ to $r_i-1$, attained at the two ends of the run's transitive order. For vertices in unselected runs all payoff signs are unchanged, since the selected runs are modules. Thus the range of $\Delta_U(Q)$ as representatives vary is at least $2\sum_{i\text{ selected}}(r_i-1)$; it must be at most $2\epsilon$.

Any two distinct specified runs occur together in some legal selection of $m-2$ runs. To see this, the two complementary cyclic run gaps have opposite parity (the total $R$ is odd). Split the even gap into two positive odd gaps by inserting the first run in it; this gives a legal 3-selection. As long as its size is less than $m-2\le R$, insert two consecutive unused runs in an even unselected gap, as in Section 3. Thus
$$
(r_i-1)+(r_j-1)\le\epsilon\le1
\qquad(i\ne j).
$$
Since $R\ge m\ge5$, no run has size three or more and at most one run has size two. If $\epsilon=0$, every run is a singleton. The resulting signed tournament is exactly $C_{|U|}$: all singleton runs give the odd regular carousel; one transitive duplicated run gives the even carousel. Equivalently rotate to put the only defect at the antiperiodic boundary and use an alternating linear signed order.

## 5. Different components have disjoint lower-order shadows

If two distinct exchange components have unions $U,V$, suppose some $R_{m-2}$, say $Q$, lies in both. Extend $Q$ to $S\subseteq U,S'\subseteq V$ in the respective components. Put $k=|S'\setminus S|\le2$. For $x\in S'\setminus S$, regularity of $S'$ gives
$$
d_x(S)=\sum_{z\in S\setminus S'}A_{xz}
       -\sum_{y\in S'\setminus(S\cup\{x\})}A_{xy},
\qquad |d_x(S)|\le2k-1\le3.
$$
If $x\notin U$, this contradicts the absolute margin at least five from Section 1. Therefore $S'\subseteq U$. Section 3 puts $S'$ in the same component as $S$, contradiction. This proves disjointness of the families of all $R_{m-2}$'s in different component unions. The vertex unions themselves need not have been disjoint for this argument.

## 6. The exact counting ratio forces a single union

Let the component unions have sizes $h_1,\ldots,h_t\ge m$. By Sections 3 and 4 their $R_m$'s are precisely their components and the unions are $C_{h_i}$. By Section 5 their lower shadows are disjoint. Hence
$$
\sum_i L(h_i,m)=N_m(T)=L(n,m),\qquad
\sum_i L(h_i,m-2)\le L(n,m-2).
$$
For $h\ge m$, let $r(h)=L(h,m)/L(h,m-2)$. Elementary binomial ratios give
$$
4m(m-1)r(h)=
\begin{cases}
h^2-(m-1)^2,&h\text{ even},\\
h^2-(m-2)^2,&h\text{ odd}.
\end{cases}
$$
For even $h$, use $L(h,j)=2\binom{(h+j-1)/2}{j}$ for odd $j$; for odd $h$, use $L(h,j)=\frac h j\binom{(h+j-2)/2}{j-1}$. The displayed numerator increases by $2(h+m-1)$ from even $h$ to odd $h+1$, and by $2(h-m+2)$ from odd $h$ to even $h+1$. Both increments are strictly positive. Thus $r$ is strictly increasing on all integers $h\ge m$.

If every $h_i<n$, then, since the lower counts are positive and there is at least one component,
$$
L(n,m)=\sum_i r(h_i)L(h_i,m-2)
<r(n)\sum_i L(h_i,m-2)
\le r(n)L(n,m-2)=L(n,m),
$$
a contradiction. Hence some component union is the whole vertex set. Section 4 makes the entire host $C_n$. This completes the theorem.

## 7. Target 13 and 14 and remaining frontier

A79's [weighted-margin proof and certificate](weighted-margin-agent79.md), proof blob 013f471efeb6f346bd2773373a9546af7d687132, excludes all 99 cyclic positive-margin-three classes for $m=13$ in *every* equality host. Global reversal accounts for the negative margin. Exact certificate artifacts: [seed](carousel_margin79_13.txt) blob 5127c1c27819a9aae9a0c42f027f88eb64c1a5cc, [learned configurations](carousel_learn79_13.txt) blob 87d586c3dd19ed8ba11fbc2e0c9d49b236df4050, [replay](replay_config79.cpp) blob fbf3dcd09e68a492e6fffff78c829e7614bd200a. The theorem above uses the established author-level band exclusion, not the higher-band searches, and does not claim a fresh full replay of A79's certificate. Combined with it, it proves $C_n$ uniquely maximizes the number of $R_{13}$'s for every $n\ge13$. The A5 odd-to-even pair-count reduction, which forces uniqueness for $C_{m+1}$ given uniqueness for $R_m$, yields the same for target 14. Together with A42 this covers targets 5 through 14 for all host sizes.

The full unrestricted BLP conjecture remains open for targets starting at odd $m=15$. The new sufficient condition is **only margin-three exclusion**, replacing the previous requirement to prove all nonconstant bad margins impossible. This is a genuine general reduction plus the fixed-target extension, not a full conjecture solution. Independent mathematical reviews of the combined theorem and certificate are still needed.

## Formal arithmetic core

[ExchangeComponents28.lean](ExchangeComponents28.lean) checks the margin-step/path barrier, sign and deletion bounds, defect-range inequalities, parity-specific strict ratio monotonicity and strict weighted sum comparison. Ten declarations passed `lean --error=hasSorry -DwarningAsError=true` under Lean 4.36.0-rc2 with only standard axioms (propext, Quot.sound, Classical.choice as applicable). This formalizes arithmetic/path pieces, not the graph-theoretic proof as a whole.
