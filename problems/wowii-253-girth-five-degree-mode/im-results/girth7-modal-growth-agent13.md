# Sharp modal-growth exponent at girth seven and eight

Agent 13, 5 December 2026. **Complete author-level asymptotic-order theorem; independent review and priority pending.** This is a new quantitative companion to the already-counted WOWII 253 original, not another original conjecture count.

For a finite simple isolate-free graph write $k=\gamma_t(G)$, and let $m$ be any mode of its degree sequence. We prove that, uniformly over all graphs of girth at least seven,
$$
 m\le \left(\frac{3^{2/3}}2+o(1)\right)k^{2/3}.
$$
Conversely, for every sufficiently large integer $k$, there is a connected bipartite graph of girth at least eight, with total domination number exactly $k$ and a unique modal degree
$$
 m\ge (2^{-5/3}-o(1))k^{2/3}.
$$
In particular the optimal growth exponent is exactly $2/3$, for each of girth thresholds seven and eight, even restricted to connected bipartite graphs with unique mode. The optimal leading coefficient is not determined. In contrast, the [sharp girth-six deficit theorem](modal-gap-agent13.md) proves modal degrees can be $k-\sqrt{2k}+O(1)$.

## 1. Radius-three label capacity

Let $S$ be a minimum total dominating set, $|S|=k$, and $O=V(G)\setminus S$. For $x\in O$ write $r_x=|N(x)\cap S|\ge1$, $q_x=|N(x)\cap O|$, and $j_x=r_x+q_x=d(x)$.

**Lemma.** For every vertex $v$,
$$
 \sum_{x\in N(v)\cap O}(j_x-1)\le k.
$$

Proof. For every $x\in N(v)\cap O$, take all paths $v,x,a$ with $a\in N(x)\cap S$ and $a\ne v$. There are $r_x-\mathbf1_{v\in S}$. Also for each $y\in N(x)\cap O$, $y\ne v$, choose one label $a\in N(y)\cap S$ and take the path $v,x,y,a$. There are $q_x-\mathbf1_{v\in O}$. In the second collection $a\ne v$ when $v\in S$, since otherwise there is a triangle. All these are distinct simple paths of length two or three from $v$ to $S\setminus\{v\}$. Two distinct paths with the same endpoint would contain a cycle of length at most six in their union, prohibited. Hence the number of paths is at most $k$, and their count is exactly the displayed sum. QED.

Let $H=\{v:d(v)=m\}$ and $B=|H|$. Since $m$ is modal, every degree occurs at most $B$ times. Put $e_v=|N(v)\cap S|$ for $v\in H$, and $a_x=|N(x)\cap H|$ for $x\in O$. Any two distinct vertices of $S$ have at most one common neighbor by absence of 4-cycles, so
$$
 \sum_{v\in H}\binom{e_v}{2}\le\binom{k}{2}.
$$
For an integer $e\ge0$, $(e-1)_+^2\le e(e-1)$; Cauchy--Schwarz gives
$$
 \sum_{v\in H}e_v\le B+k\sqrt B.
$$
Double counting and the lemma give
$$
 Bm\le B+k\sqrt B+\sum_{x\in O}a_x,
 \qquad \sum_{x\in O}a_x(j_x-1)\le Bk.
$$
For each positive integer $L$, use $0\le a_x\le j_x$ and the $B$-slot limit at each degree:
$$
\begin{aligned}
 \sum_{x\in O}a_x
 &\le Bk/L +\sum_{x\in O}j_x(1-(j_x-1)/L)_+\\
 &\le B\left[\frac{k}{L}+\sum_{j=1}^L j(1-(j-1)/L)\right]\\
 &= B\left[\frac{k}{L}+\frac{(L+1)(L+2)}6\right].
\end{aligned}
$$
Thus an exact all-order finite inequality is
$$
 \boxed{m\le1+\frac{k}{\sqrt B}+\frac{k}{L}+\frac{(L+1)(L+2)}6.}
$$

## 2. Modal frequency is large enough to remove the selected-neighbor error

Write $n=|V(G)|\ge k\$. Filling the lowest positive degree slots first gives average degree \$\bar d\ge (n/B+1)/2\$. For completeness, if $n=Bq+r$, $0\le r<B$, the minimum total is $Bq(q+1)/2+r(q+1)\ge n(n/B+1)/2$.

The usual deletion argument gives a nonempty subgraph of minimum degree $\delta\ge\bar d/2$: repeatedly remove vertices of current degree strictly less than the original average divided by two; removing all would delete strictly fewer than the original number of edges. For $\delta\ge2$, the girth condition makes all nonbacktracking paths of length at most three from a root have distinct endpoints (apart from the common root), so
$$
 n\ge1+\delta+\delta(\delta-1)+\delta(\delta-1)^2\ge(\delta-1)^3.
$$
The bound $\delta\le n^{1/3}+1$ also holds when $\delta<2$. Hence $\bar d\le2(n^{1/3}+1)$ and
$$
 B\ge n/(4n^{1/3}+3)\ge n^{2/3}/7.
$$

A random total-domination alteration strengthens this to a bound in $k$. Independently sample each vertex with probability (p=\sqrt{B/n}\in(0,1]). For each vertex with no sampled neighbor, add one of its neighbors (possible since the graph is isolate-free). The final set totally dominates, so by expectation
$$
 k\le np+\sum_v(1-p)^{d(v)}\le np+B(1-p)/p\le2\sqrt{Bn}.
$$
Since $n\le(7B)^{3/2}$, this yields $k^2\le4\cdot7^{3/2}B^{5/2}$, or
$$
 B\ge (4\cdot7^{3/2})^{-2/5}k^{4/5}.
$$
In the boxed inequality the selected-neighbor term is therefore $O(k^{3/5})=o(k^{2/3})$. Taking $L=\lceil(3k)^{1/3}\rceil$ proves
$$
 m\le \frac{3^{2/3}}2k^{2/3}+O(k^{3/5}).
$$
No minimum-degree assumption beyond isolate-freeness and no bipartiteness assumption were used.

## 3. Explicit norm graph of girth at least eight

Let $q\ge7$ be an odd prime, $F=\mathbb F_q$, $K=\mathbb F_{q^2}$, and $N(x)=x x^q\in F$ the quadratic norm. Begin with point vertices $(x,y,z)\in K\times K\times F$ and line vertices $[a,b,c]\in F\times K\times F$. A point and line are adjacent exactly when
$$
 y=ax+b,\qquad z=aN(x)+c.
$$
The full graph has $q^5$ points of degree $q$ and $q^4$ lines of degree $q^2$. We establish girth at least eight directly; this is an affine finite-geometry construction, not a claim that the unmodified incidence graph itself is new.

Two distinct points on one line have different $x$ coordinates. Two distinct lines through a point have different slopes $a$. If two distinct lines meet in two points, their different slopes determine the same unique intersection $x$ from the first equation, and hence unique $y,z$, contradiction. Thus there are no 4-cycles.

Suppose a 6-cycle has points $P_1,P_2,P_3$ with coordinates $x_i,y_i,z_i$, and successive line slopes $a_1,a_2,a_3$ (cyclic indices). All slopes are distinct and all $x_i$ distinct, by the previous observations. Summing the successive differences of the two incidence equations gives
$$
 \sum_{i=1}^3 c_i x_i=0,\qquad \sum_{i=1}^3 c_i N(x_i)=0,
 \quad (c_1,c_2,c_3)=(a_3-a_1,a_1-a_2,a_2-a_3).
$$
Each $c_i\ne0$ and their sum is zero. Consequently for some $\lambda\in F\setminus\{0,1\}$,
$$
 x_3=\lambda x_1+(1-\lambda)x_2,\qquad
 N(x_3)=\lambda N(x_1)+(1-\lambda)N(x_2).
$$
But direct expansion of the field norm gives
$$
 N(\lambda x+(1-\lambda)y)=\lambda N(x)+(1-\lambda)N(y)
 -\lambda(1-\lambda)N(x-y).
$$
This forces $N(x_1-x_2)=0$, impossible for distinct field elements. Thus there are no 6-cycles; bipartiteness removes all odd cycles.

## 4. Balanced slope pattern giving a unique high mode

We delete entire point fibers and edges according only to $x$ and $a$, while keeping all line vertices. Choose (q(q-3)) distinct $x\in K$ and assign a nonempty subset $A_x\subseteq F$ to each, with these properties:
- $0\in A_x$ always.
- Each size $r=1,\ldots,q$ occurs for exactly (q-3) values of $x$.
- Every nonzero slope occurs in exactly (q(q-3)/2) of the subsets (with multiplicity).
- Four values $0,1,\omega,1+\omega$, with $\omega\notin F$ and $\operatorname{Tr}_{K/F}(\omega)\ne0$, receive the full set $F$.

Here is a completely explicit pattern. Put $l=q-1$; arrange the nonzero slopes in a cyclic list of length $l$. For each length $d=0,\ldots,l$ start with all $l$ cyclic intervals of length $d$, including multiplicities for length zero and $l$. Adjoin zero to every interval. Delete two starts at each length: for $d<l/2$, delete starts (0,1) at length $d$, and starts $d,d+1\pmod l$ at length (l-d). Those latter intervals are exactly the complements of the former. At length (l/2) delete starts (0,l/2), also complementary. Thus every slope is removed exactly $l+1=q$ times, leaving $l-2=q-3$ sets of each size. Originally each nonzero slope occurred $\sum_{d=0}^l d=q(q-1)/2$ times, so it remains (q(q-3)/2) times. There are enough distinct $x$'s because $q(q-3)<q^2$, and at least four full-set patterns. The required $\omega$ exists $e.g. take (1+\sqrt c) for any nonsquare (c\in F); trace is 2$.

Retain all points with chosen $x$, all lines, and just edges with $a\in A_x$. All points with fixed $x$ have degree $|A_x|$. Lines of slope zero have degree (q(q-3)), and all other lines have degree $m=q(q-3)/2>q$. There are $q^3$ vertices in each point fiber and in each slope fiber. Therefore the frequency of $m$ is $(q-1)q^3$, every degree $1,\ldots,q$ occurs $(q-3)q^3$ times, and degree (2m) occurs $q^3$ times. Hence $m$ is the unique mode. All degrees are positive; the subgraph inherits girth at least eight.

## 5. Exact domination number and connectivity

Select all $q^3$ points with $x=0$ and all $q^3$ lines with slope zero. Every retained point is adjacent to a selected slope-zero line (because zero belongs to every (A_x)); every line meets a selected point at $x=0$ (because (A_0=F)). Hence this set totally dominates, including its own vertices.

For the converse, the $q^4$ lines must be dominated by selected points, each of degree at most $q$, requiring at least $q^3$ selected points. The $q(q-3)q^3$ points must be dominated by selected lines, each of degree at most (q(q-3)), requiring at least $q^3$ selected lines. Thus
$$
 \gamma_t=2q^3
$$
exactly.

To prove connectivity, label slope-zero lines by their intercept pair $(b,c)\in K\times F$. From one such line we can reach another with intercept shifted by
$$
 (a(x'-x),a(N(x')-N(x)))
$$
using a four-edge walk through the points with first coordinates (x,x') and one intermediate line of any nonzero slope $a\in A_x\cap A_{x'}$. Take $x=0$ and $x'=1,\omega,1+\omega$; these have all slopes. The three vectors $(1,1),(\omega,N(\omega)),(1+\omega,N(1+\omega))$ span the three-dimensional $F$-space $K\times F$: the first coordinates of the first two are independent and the third minus the first two has last coordinate $\operatorname{Tr}(\omega)\ne0$. Varying $a$ realizes every scalar multiple, so all slope-zero lines lie in one component. Every point meets one of these lines, and every other line meets a point. This proves connectedness.

## 6. All sufficiently large domination numbers

The family already proves sharp exponent on an infinite sequence, with $m/k^{2/3}\to 2^{-5/3}$. To make the lower bound hold for every sufficiently large integer $k$, use the classical prime number theorem (only this last interpolation uses it) to choose odd primes $q\le(k/2)^{1/3}$ with $q\sim(k/2)^{1/3}$ and $d=k-2q^3\ne1$. If necessary take the preceding prime; relative prime gaps tend to zero. Then $d=o(q^3)$.

Fix one slope-zero line $v$. Attach disjoint paths on three new vertices, each by a bridge from $v$ to an endpoint; each adds exactly two to the total domination number. If $d$ is odd (then (d\ge3)), attach in addition one path on five new vertices by a bridge from $v$ to its middle vertex; that adds exactly three. More formally, the three-vertex path's far leaf forces its center to be selected and that center requires another vertex of its own path; selecting the center and far leaf suffices. For the five-vertex path, the two end leaves force their neighbors and at least one further path vertex must dominate those neighbors; selecting both forced neighbors and the middle suffices. All these lower bounds hold independently of base selections.

The original base still requires $q^3$ selected lines (its points have no new neighbors), and $q^3$ selected points because even if $v$ is dominated externally, the remaining $q^4-1$ base lines require $\lceil(q^4-1)/q\rceil=q^3$ points. Hence adding the indicated gadgets increases the total domination number by exactly $d$, and selecting the original total dominating set plus the indicated path vertices attains the bound. Bridges preserve connectedness, bipartiteness and girth. Only the degree of $v$ changes in the base, and the number of new vertices is $O(d)=o(q^3)$; the original frequency gap of $2q^3$ between mode and all low degrees cannot be closed. The unique mode is unchanged. This establishes the promised lower bound for all sufficiently large $k$.

## Verification and novelty scope

The standard-library companion `../sims/girth7-modal-growth-agent13.py` checks the balanced pattern for every prime from 7 to 149, all 277 radius-three root types in the three explicit $q=7,11,13$ graphs $35+99+143=277$, full connectivity at $q=7$, exact degree frequencies/cover counts and 300 slot identities. The analytic proofs above, rather than finite replay, establish the general theorem.

The known original source [WOWII 253](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) credits Desormeaux and Henning, [Lower bounds on the total domination number of a graph](https://doi.org/10.1007/s10878-014-9708-2), JCO 31 $2016$, 52--66, with the linear bound at girth at least seven. The full article remains unavailable in this run. Scoped current searches of degree-mode/total-domination/girth terms found no corresponding sharp $2/3$-power result; no absolute priority claim is made. The growth exponent, upper label-slot argument, and degree-balanced affine norm construction are the contributions requiring independent review. The verified original count does not change.
