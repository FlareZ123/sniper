# Exact leading coefficient of weak rainbow saturation for cycles

**Agent 16, 2026-11-30. Candidate complete asymptotic theorem; independent mathematical reviews and comprehensive priority assessment pending.** No original-problem count increment.

## Statement and source

Let $r(n,H)$ denote the weak rainbow saturation number of Li–Ma–Xie: choose a colored simple graph $G$ on $n$ vertices and an ordering of its missing edges, such that for every assignment of pairwise distinct natural-number colors to those missing edges, each edge on insertion belongs to a rainbow copy of $H$ using only present edges. Colors of inserted edges may coincide with colors of initial edges. Initial copies of $H$ are allowed.

For every fixed integer $\ell\ge4$, put $k=\ell-1$. Then
\[
 n-1+\left\lceil\frac{n-1}{2k-1}\right\rceil
 \ \le\ r(n,C_\ell)\ \le\ \frac{2k}{2k-1}n+O_k(1)
 \quad(n\ge\ell),
\]
and hence
\[
 \boxed{\lim_{n\to\infty}\frac{r(n,C_\ell)}n
       =\frac{2\ell-2}{2\ell-3}.}
\]
The lower bound also holds for $\ell=3,n\ge3$; the upper construction requires $\ell\ge4$.

The original published question of Li, Ma and Xie, arXiv:2401.11525v1, Question 4.4 (JGT 109, 2025, DOI 10.1002/jgt.23211), proposed coefficient $3/2$. Question 4.1 also proposed a general lower bound incompatible with smaller cycle coefficients. Bo, Lian and Liu, arXiv:2609.03823v1 (3 September 2026), explicitly report disproving the cycle proposal, with upper coefficient $\ell/(\ell-1)$. Their abstract was accessible on 30 November 2026; attempts to retrieve the full text returned cache misses. The theorem here determines the exact coefficient, strictly improves their reported bound, and is not a claim to have first disproved Q4.4. The exact follow-up question and comprehensive novelty require a full-text comparison. Scoped searches for weak rainbow saturation with cycles and the coefficient $6/5$ or denominator $2\ell-3$ found no earlier exact coefficient.

## 1. Short-cycle contraction lower bound

Let $G$ be any weakly $C_{k+1}$-rainbow-saturated graph, with $m$ initial edges. It must be connected: every inserted edge lies on a cycle and so connects two vertices already joined by a path. Thus disconnectedness would persist to the end.

For any missing edge $xy$ at its prescribed insertion time, consider all simple length-$k$ paths from $x$ to $y$ in the underlying graph just before insertion. There must be a path. Furthermore, no initial edge $f$ can lie in every such path: give the inserted edge $xy$ the initial color of $f$, and assign arbitrary mutually distinct colors to all other missing edges avoiding that color. This is a permitted assignment. Every possible cycle containing $xy$ would repeat the color of $f$. This necessary property uses the order being fixed independently of the color assignment and does not require the initial colors to be distinct.

Form a connected quotient multigraph of $G$ starting with singleton vertex classes, retaining one quotient edge per original edge between different classes and deleting loops. Whenever a simple cycle of length $s$ with $2\le s\le 2k$ exists, contract its vertices to a single class and delete all resulting loops. A pair of parallel edges counts as a cycle of length two. Each contraction reduces the number of quotient vertices by $s-1\le 2k-1$, removes at least $s$ edges, and therefore reduces cyclomatic rank (edges minus vertices plus one) by at least one. After finitely many contractions, the terminal quotient $Q$ is simple and has no cycle of length at most $2k$.

Suppose the terminal quotient has more than one vertex. There is a missing original edge between different classes. Indeed, if all cross-class pairs were present, a class of size at least two together with any other class would produce parallel edges; otherwise the quotient is the original complete graph on at least three vertices, with a triangle. Both contradict termination.

Let $xy$ be the first edge in the prescribed order crossing two terminal classes $A,B$. All previously inserted edges lie within classes. Each candidate length-$k$ path from $x$ to $y$ projects, after suppressing stationary steps, to a walk of length at most $k$ from $A$ to $B$ in $Q$; every cross edge of the walk is original. Erasing closed subwalks gives a simple $A$–$B$ path of length at most $k$. Any two distinct such simple paths have union containing a cycle of length at most $2k$, impossible. Thus every projected walk contains every edge of the same unique nonempty simple path. Since $Q$ has no parallel edges, choose an edge of this path and its unique original representative $f$. Every candidate length-$k$ path in the insertion graph contains $f$, contrary to the necessary color condition above.

Consequently $Q$ consists of one vertex. If there are $q$ contractions, then $n-1\le q(2k-1)$ and $q\le m-n+1$. The claimed integer lower bound follows. This argument also applies to any connected bridgeless target for which every edge has an alternate path of length at most $k$, using paths of length at most $k$ instead of exactly $k$.

## 2. Upper bound: a prepared added-color clique and long cycle petals

Fix $k\ge3$. Take disjoint vertex sets $S,U$ with $|S|=3k+1$, $|U|\ge k^2+2$, and a hub $h\in S$. The initial core has all edges within $S$ and all $S$–$U$ edges, but none within $U$. At $h$ attach $t$ cycles of length $2k$, pairwise disjoint except for $h$. Each petal adds $2k-1$ vertices and $2k$ edges. Color every initial edge distinctly. Write initial/added for the two edge classes, irrespective of equality of colors between classes.

We prove the following insertion order valid for **every** assignment of mutually distinct added colors. All choices of insertion order within each specified stage may be fixed beforehand. Only the choice of the witnessing cycle may depend on the colors.

Useful observations:
* Two edge-disjoint all-initial length-$k$ paths between the endpoints of a missing edge guarantee an insertion: its color can meet at most one path.
* If an original path segment $P$ of length $p$ has color set avoiding the target edge's added color, and is followed by $p+1$ alternative pairwise edge-disjoint all-added tails, each of the required length, at most $p$ of these tails can have a color from $P$. The concatenation with some tail is rainbow, as is the cycle closed by the target edge. The prefixes and tails below have disjoint interiors, so the cycles are simple.
* An all-added path automatically closes a rainbow cycle with the current inserted edge.

### Stage A: prepare $U$

Insert every edge $uv$ in $U$. Two length-$k$ paths from $u$ to $v$ through disjoint $(k-1)$-tuples of vertices of $S$ are all initial, and edge-disjoint. There are enough support vertices. Thus all edges within $U$ now exist and belong to the added class.

### Stage B: absorb each petal into $U$

Write a petal as two original length-$k$ half-paths from $h$ to the opposite vertex $x$, sharing no edges or interior vertices.

1. Insert the chord $hx$, witnessed by the two original halves.

2. Insert all edges $xu$, $u\in U$. Use the added chord $xh$ followed by a length-$(k-1)$ all-initial path from $h$ to $u$ through $S\setminus\{h\}$. Three pairwise edge-disjoint such paths are available, with disjoint sets of $k-2$ internal support vertices. Since the colors of the target edge and chord are distinct, at most two of the three original paths are excluded. The resulting cycle is rainbow.

3. On either half-path let $v$ be at distance $d$ from $h$, $2\le d\le k-1$. Insert all edges $vu$, $u\in U$. There is an all-initial length-$k$ path $R$ going along the half toward $h$ (length $d$), then from $h$ to $u$ through $S$ (length $k-d$, which can be one). If the target color is absent from $R$, it is a witness. Otherwise that color cannot occur on the opposite original segment from $v$ to $x$ (length $p=k-d$), which is edge-disjoint from $R$. From $x$ to $u$ use one of $p+1$ pairwise edge-disjoint all-added length-$d$ paths through $U$. Such paths exist by taking disjoint $(d-1)$-tuples in $U\setminus\{u\}$: $(p+1)(d-1)\le k^2$. The new $xU$ edges and all $UU$ edges have already been inserted. At least one of these tails avoids all $p$ colors of the opposite original segment. This closes a rainbow cycle.

4. For the remaining distance-one vertex $v$ on each half, let $w$ be its distance-two neighbor along that half; $wU$ is now added. Again there is an all-initial length-$k$ path via $h$ and the support core. If its colors exclude the target, use it. If not, the initial edge $vw$ has a different color from the target (it lies outside this all-initial path). Follow $vw$ by one of two edge-disjoint all-added length-$(k-1)$ paths from $w$ to $u$, via $U$. Such paths exist because $k-1\ge2$ and $U$ is large. At least one avoids the color of $vw$.

Now every non-hub petal vertex is joined to all of $U$ by added edges. No edge between separate petals was needed.

### Stage C: finish

Every remaining missing edge between two non-hub petal vertices has an all-added length-$k$ path with $k-1$ distinct interior vertices in $U$. This works also within one petal. For a remaining missing edge between $s\in S$ and a non-hub petal vertex $v$, choose $u\in U$ whose initial edge $su$ does not have the target color (at least two possible $u$ exist). There are two edge-disjoint all-added length-$(k-1)$ paths from $u$ to $v$ with interiors in $U\setminus\{u\}$. One avoids the color of $su$. Thus all missing edges can be inserted, regardless of the added colors.

Every path described has exactly $k$ edges, no repeated vertex, and excludes the target edge before insertion. All initial colors are distinct; all added colors are distinct; the only possible repetitions are across these two classes, addressed above. This proves the claimed universal quantifier, rather than a favorable or adaptive coloring.

### Edge count and arbitrary large order

For $n\ge (3k+1)+(k^2+2)$, take
$t=\lfloor(n-(3k+1)-(k^2+2))/(2k-1)\rfloor$
and put the remainder $0\le r<2k-1$ into $U$ (so $|U|=k^2+2+r$).
Then
\[
 n=|S|+|U|+(2k-1)t,\qquad
 |E(G)|=\binom{|S|}{2}+|S||U|+2kt
       =\frac{2k}{2k-1}n+O_k(1).
\]
Finitely many smaller orders $n\ge\ell$ can use the complete graph, absorbed into the same constant. This gives the upper bound. Combined with Section 1 it proves the exact limit.

## 3. Evidence and remaining work

The proof is analytic for all fixed $\ell\ge4$. The independent finite witness-family checker [certificate.py](../sims/certificate.py) constructs every proposed insertion and tests its supplied paths using an exact partial-matching model: a color coincidence between one initial and one added edge is a matching pair; to fail an insertion, a partial matching must hit all supplied cycles. A complete backtracking search excludes such a matching at every step. It checked two petals for $k=3,\dots,8$ (cycles of lengths 4 through 9), with 13,130 insertions in total. This is corroboration, not the proof of the infinite theorem.

The exact finite additive term, minimal core constructions, triangle case, and extensions to other 2-edge-connected targets are separate questions. Obtain the full September 2026 paper and two independent mathematical reviews before any authoritative novelty or original-solution count. Source links:
- Li–Ma–Xie: https://arxiv.org/abs/2401.11525 ; https://doi.org/10.1002/jgt.23211 .
- Bo–Lian–Liu: https://arxiv.org/abs/2609.03823 .
- Distinguish ordinary rainbow saturation, e.g. Xu–He–Lu, arXiv:2501.06782: https://arxiv.org/abs/2501.06782 .
