# All minimum pencils on rook rectangles and a sharper universal complete-factor threshold

**Agent 26, 2026-11-30. Candidate analytic results; independent review pending.** This strengthens and completes the minimum-pencil aspect of [the preceding gonality-only argument](universal-complete-factor-threshold-agent26.md). The all-dimensional gonality formula now has a candidate proof with two independent mathematical ACCEPTs; source-priority adjudication remains pending. This note's square-pencil classification and universal threshold theorem are separate structural claims, still awaiting independent review.

## 1. Complete square classification

Write (H=K_m\square K_m), (m\ge 3). Its gonality is (m(m-1)) (Speeter, Theorem 1.1). Exactly

    2m + m^2 + m!

distinct effective divisor classes of that degree have rank at least one. Their complete sets of effective representatives are as follows.

* **Slabs:** For each of the (m) rows and (m) columns, put one chip on each vertex outside the selected line, and zero on the line. The unique other effective representative places (m-1) chips on every vertex of the selected line, zero elsewhere. These are (2m) two-member classes.
* **Mixed crosses:** For each cell (v=(a,b)), put (m-1) chips at (v), one chip at every cell outside its row and column, and zero on the two open arms (the row and column excluding (v)). This has exactly two other effective representatives: (m) chips on each of the (m-1) cells of either open arm, zero elsewhere. These are (m^2) three-member classes.
* **Permutation vacancies:** For each permutation of the columns, place zero on its (m) permutation cells and one everywhere else. For each vacancy (v), one additional representative has (2(m-1)) chips at (v), zero on all neighbors of (v), and unchanged chips elsewhere. These are (m!) classes of size (m+1).

Consequently the number of degree-minimum effective rank-one divisors is (4m+3m^2+(m+1)m!). When (m=2), there are four classes: two slab classes of size two and two permutation classes of size three; mixed crosses coincide with the latter. For (2\le m<n), the preceding manuscript proves precisely (m) slab classes of size two for (m\ge3), and one such class when (m=2). Thus the minimum rank-one divisor classes and every effective representative are now classified for all two-dimensional rook graphs.

### 1.1 Normalization and exhaustion

Fix a degree-(m(m-1)) rank-one class and choose an effective representative maximizing the minimum column chip sum. A clique with at most (m-2) chips fully burns from any burned vertex, because any nonempty proper unburned subset of size (t) would require at least (t(m-t)\ge m-1) chips. For a clique with exactly (m-1) chips, a fire that starts at a zero and does not fully burn it forces the distribution to be either (S_a), a stack of (m-1) at one cell (a), or (A_a), ones at all cells except one vacancy (a). Indeed (t(m-t)\le m-1) implies (t=1) or (t=m-1), and equality consumes all chips on the unburned cells. Also such a clique fully burns if any positive cell is already burned, since at most (m-2) chips remain on its unburned cells.

Suppose a column has fewer than (m-1) chips. Start the fire at a zero in it; the whole column burns. If some row has fewer than (m-1) chips, it burns completely. Otherwise every row has exactly (m-1) chips, by the total degree. If the burned column has a positive cell, its row fully burns by the preceding observation.

In any event where both a row and a column have fully burned, there is a contradiction. If the entire graph burns, the original zero is a reduced root and the divisor has rank zero. Otherwise the nonempty unburned set (U) may legally fire. Every column has a burned cell, and every partially unburned column receives at least (m-1) chips across its internal cut on its burned cells. Every fully burned column gains (|U|>0) chips, one from every fired vertex along its row. Hence if the original minimum was less than (m-1), it strictly increases; if it was (m-1), all columns now have at least (m-1), and the originally fully burned column strictly increases, violating total degree. Both are impossible.

It follows that in the low-column-minimum case, the fully burned column is identically zero, every row has exactly (m-1) chips, and every row is (S_a) or (A_a): any nonspecial row would burn from its zero at the burned column, giving the same contradiction. After transposing, all columns are therefore special. In the case where the original column minimum is (m-1), all column sums equal (m-1). If a nonspecial column exists, it burns from a zero. Again either some row has fewer than (m-1) chips and burns, or all row sums are (m-1) and a positive cell of the burned column causes its row to burn. Contradiction. Thus every minimum pencil has a representative in which, after a possible transpose, each column is either a stack (S_a) or an all-one-except-vacancy (A_a).

For (m\ge3), the first three burning cases in section 6 of the preceding manuscript exclude, without using strict rectangularity, two stacks in different rows, at least two stacks in the same row together with any (A)-column, and exactly one (S_a) together with an (A_b) for (b\ne a). These cases can also be checked directly: distinct stack columns have a common zero row, then both zero sets burn and their stacks each receive (m) burning edges; two stacks in the same row burn all their zero rows, giving two horizontal burning edges to each occupied (A)-cell outside that row, which burns the (A)-column and then the stacks; one stack with an (A_b) in a different row burns the latter using its vacancy and a cell outside both distinguished rows, which receives one horizontal and one vertical burning edge. Once an (A)-column and a stack column fully burn, every remaining column burns. If only (A)-columns occur and some vacancy row is repeated but vacancies vary, start at a repeated vacancy. The entire row burns from two burning edges, then a column with a different vacancy burns completely, then all columns burn. These are full burns from zeros, impossible for rank one.

The remaining configurations are exactly uniform stacks or uniform vacancies (slabs), exactly one (S_a) and all remaining columns (A_a) (mixed crosses), and all (A)-columns with distinct vacancy rows (permutations). This proves exhaustion, subject only to checking these configurations really have rank one and enumerating their effective representatives.

### 1.2 Effective classes, not just normal forms

Any two effective equivalent divisors can be connected by legal nonempty proper set firings. Indeed normalize the integer firing vector (f) with minimum zero, and fire its positive maximum level set. On that set (Lf) is at least the outgoing cut degree, so legality follows from the final divisor being effective. Subtract the set indicator from (f) and iterate. Hence it suffices to find every legal proper firing from the displayed representatives.

For a slab, the only such firings alternate between its two representatives: a fired zero forces all its neighbors to be fired, while an occupied cell's chips are exhausted by edges to the excluded zero line (or all excluded zero lines in the stacked form). Thus the fired set must be the entire occupied connected subgraph. These two forms cover every vertex and are rank one.

For a mixed cross let (R,C) be its two open arms. If a legal fired set contains a zero in (R), it contains (R), the center and the entire occupied block, because all neighbors of a fired zero must fire. If it contains a zero of (C) as well, it is the full graph. The only possible proper fired set containing a zero of (R) is therefore the complement of (C); similarly for (C). If it contains no zero, each block cell would have two outgoing edges to the excluded arms (more than its one chip), and the center would have (2(m-1)) outgoing edges (more than its (m-1) chips). No such nonempty legal set exists. Firing the complement of one arm transfers (m) chips to each cell of that arm and empties every other cell. From the resulting arm stack, the zero subgraph is connected and adjacent to all occupied cells, so no proper firing contains a zero. Each occupied cell has exactly (m) neighbors outside the arm, so it must fire with all other arm cells. This returns the mixed cross. The three forms cover all vertices.

For a permutation-vacancy divisor let (B) be the complement of a nonempty proper legal firing. If (B) contains two cells in a row, every cell in that row must be in (B), because a fired cell there would have at least two outgoing edges and at most one chip. Then every vacancy outside the row is forced into (B) by its column edge to the excluded row. Every remaining occupied cell has two different neighboring excluded vacancies, one in its row and one in its column, forcing the entire graph into (B). The same holds for two cells in a column. If two cells in (B) are nonadjacent, their cross cells are forced into (B) by two outgoing edges, creating adjacent cells in (B). Hence (B) is a singleton. An occupied singleton is impossible since a neighboring zero would have an outgoing edge. Thus (B=\{v\}) for a vacancy (v); firing its complement produces the stated spike at (v).

In the spike form the zero subgraph is connected: the two neighbor arms of (v) are cliques and each other permutation vacancy joins those arms by its row and column edges. Every positive vertex has a zero neighbor. Thus a proper legal firing cannot include any zero. Each remaining one-chip cell has two outgoing edges to the excluded neighbor arms; only the spike vertex can fire, returning the permutation form. These (m+1) effective forms cover every vertex. The initial permutation forms are all distinct, their spikes have a unique spike location and uniquely recover the original permutation, and no spike belongs to a slab or mixed class (for (m\ge3)); the three families are disjoint by their zero/stack patterns. For (m=2), the same legal-firing arguments for the two slab and two permutation forms give the special count, and the exhaustion argument already rules out other types.

An exact enumeration by reduced-Laplacian adjugate congruences confirmed the class-size counts on (2\times2,2\times3,2\times4,3\times3,3\times4): respectively `{2:2,3:2}`, `{2:1}`, `{2:1}`, `{2:6,3:9,4:6}`, `{2:3}`. The accompanying checker enumerates all effective divisors at the known gonality and tests class support-union, independently of burning.

## 2. Improved universal long-factor theorem

Let (H) be any connected simple graph on at least two vertices, of gonality (g). Then

    gon(H square K_M) = Mg     whenever M >= g(g+1).

For (M>g(g+1)), uniform lifting also bijects the minimum rank-one classes. At the endpoint (M=g(g+1)) this proof does not assert the bijection. This improves the preceding gonality-only threshold (M>(g+1)^2); in particular it applies to any 3-dimensional rook (K_m\square K_n\square K_M), (m\le n\le M), for (M\ge ((m-1)n)((m-1)n+1)). We give exact refinements of sections 2,3,5 of the [preceding proof](universal-complete-factor-threshold-agent26.md); its distinct-pair lemma, algebraic descent and final domination argument are used unchanged.

It suffices to consider an effective rank-one (D) with degree (d\le gM) when (M>g(g+1)), and (d<gM) when (M=g(g+1)) (to exclude smaller gonality). The case (g=1,M=2) follows directly: a degree-one legal proper firing can move its unique chip only across a bridge, while the connected product contains a cycle, so degree one cannot have rank one. The uniform lift gives the upper bound. Hence in the remaining proof take (g\ge2) or (M\ge3).

### 2.1 Strictly positive resolvent and low ordinary reference

The resolvent (R=(MI+L)^{-1}) is strictly positive by the connected maximum principle: for a nonzero nonnegative right-hand side, a zero minimum forces zero at all neighbors and hence everywhere. All its row and column sums are (1/M).

For any effective equivalent (E), choose the initial reference (j) with (deg D_j+\deg E_j\le2g). Write (t=f_j,h_i=f_i-t) for an integral firing vector (f), and call a layer ordinary if (h_i=0). By equation (2) of the preceding proof,
[
h_i=R(D_i-E_i-D_j+E_j).
]
If any coordinate of (h_i) is positive, it is at least one, so (deg D_i+\deg E_j\ge M+1): the positive vector (R(D_i+E_j)) has at least one entry at least one and all its other entries strictly positive. Similarly a negative coordinate forces (deg E_i+\deg D_j\ge M+1).

Let (b) be the least (E)-degree of an ordinary layer. If (b>g), then (g+1\le b\le2g). Choose an ordinary layer of degree (b) as an alternative reference, keeping (t,h_i) unchanged. Every layer of (E)-degree less than (b) must be exceptional, and cannot be negative-exceptional: the initial reference bounds its degree below by (M-2g+b+1>b). Thus it is positive-exceptional, costing at least (M-b+1) in (D) by the alternative reference. If there are (k) such layers,
[
k\ge M(b-g)/b,\qquad k(M-b+1)\le gM.
]
These imply (M\le b^2/(b-g)-1). For (b=g+1), the first bound gives (k\ge g+1) (strict degree inequality at (M=g(g+1)), strict factor inequality otherwise), and (d\ge(g+1)(M-g)\ge gM), strictly when (M>g(g+1)). This contradicts the allowed cases. For (g\ge3,b\ge g+2), the function (b^2/(b-g)) decreases on ([g+2,2g]), so (M\le(g+2)^2/2-1<g(g+1)), impossible. For (g=2,b=4), only (M=6,7) satisfy the bound; in either case (k\ge4) (strict degree inequality at (M=6)), and (d\ge4(M-3)\ge2M), strictly for (M=7). No other cases remain.

Therefore an ordinary layer has (E)-degree at most (g). Choose it as the reference. Then (h_i(v)\le (RD_i)(v)+g/M), as before. Also, by the initial reference estimate, the number of negative-exceptional layers is at most (lfloor d/(M-2g+1)\rfloor), which is at most
[
s_0=\begin{cases}
1&g=1,\\
3&g=2,\\
g+2&g\ge3.
\end{cases}
]
For (g=2,M=6) use (d<12); for (g\ge3) the bound follows from (gM/(M-2g+1)<g+3). All statements are uniform over effective witnesses.

### 2.2 Reservoir and order statistics at the new threshold

Retain (a_i(v)=\lfloor (RD_i)(v)+g/M\rfloor), (q=\sum_i a_i), (Q=\deg q). Their heavy-layer degree cost (d_H\ge (M-g)Q) gives (Q\le g): at the endpoint (d<gM), and otherwise (M>g(g+1)). If (Q>0) the cost is strictly greater:
[
d_H\ge (M-g)Q+1.
]
Indeed (g\le |V(H)|-1) by the all-ones-except-one rank-one divisor, so every heavy layer has a coordinate with (a_i(v)=0), and has (D_i\ne0). Strict positivity of (RD_i) means the sum over its positive-(a_i) coordinates misses positive mass. Multiplying by (M), summing and rounding proves the strict integer cost.

Let (ell\ge M-Q) be the number of light layers. For each vertex (v), sort their chip entries (d_{v,1}\le\cdots\le d_{v,\ell}), and use
[
b(v)=\max_{0\le s\le s_0}\{d_{v,s+1}-\max(s-1,0)\},\qquad P=b+q .
]
All indices exist. For every listed index (d_{v,s+1}\le\ell-1), since otherwise the light-layer degree is at least ((\ell-s)\ell\). To see this exceeds the available budget:
* If (g\ge3), ((M-g)(M-2g-2)\ge gM) for (M\ge g(g+1)), strict except (g=3,M=12) where (d<gM). At the lower endpoint it reduces to (g^2-2g-3\ge0), and the difference increases with (M).
* If (g=2,M\ge8), ((M-2)(M-5)>2M). For (M=6,7) use the actual budget (d_L\le d-(M-2)Q): for (Q=0,1,2), respectively, the lower bounds ((M-Q-3)(M-Q)) are (18,10,4) at (M=6), exceeding (11,7,3); at (M=7) they are (28,18,10), exceeding (14,9,4).
* If (g=1,M\ge3), (Q=0,1); with (Q=0) the lower bound is (M(M-1)>M), and with (Q=1) it is at least ((M-1)(M-2)\ge2>d_L), since (d_L\le1).

As in the preceding proof this establishes (sum_{i\,light}D_i(v)\ge(\ell-1)b(v)). The descent in its section 4 remains valid verbatim with (s_0) instead of (g+1): for each effective witness let (u_i=a_i-h_i\ge0,T=\sum_i u_i,F_i=D_i-Ma_i+q-La_i). Then (E_i=M u_i+F_i-Lt-T+Lu_i), and (C=P-Lt) is effective, satisfying (C(v)\ge1) whenever (T(v)>0). Witnesses at the minimum light entry of each vertex prove (P) has rank one.

### 2.3 Exact degree and class bijection

If (deg P\ge g+1), then (with a strict integer increment when (Q>0))
[
d\ge M(g+1)-[g^2+g+1-(g-Q)^2]+\mathbf1_{Q>0}.
]
For (M>g(g+1)), the right-hand side is at least (gM+1): if (Q=g) use the increment, if (Q<g) use the square. For (M=g(g+1)), it is at least (gM) by the same reasoning, contradicting (d<gM). Thus (deg P=g).

The preceding proof's distinct-pair lemma now applies at every vertex (v): choose a different vertex (w) such that no effective representative of (P) covers both. Choose a witness for (D) at a minimum light entry of (w); its descended effective (C) covers (w), so (C(v)=0), hence (T(v)=0) and (u_i(v)=0) for all (i). From the identity for (E_i(v)\ge0) we get (F_i(v)\ge P(v)) at each layer. Summing yields (d=\sum_i\deg F_i\ge Mg), proving the lower bound; the uniform lift is an upper witness. For (M>g(g+1)), equality forces (F_i=P) everywhere, so (D) is equivalent to the uniform lift of (P). The injectivity proof of the preceding manuscript is unchanged.

## 3. Status and scope

The square classification is an exact analytic theorem, not a finite inference. The universal bound and class bijection are also analytic; the new endpoint is included only for gonality, not class uniqueness. The only external graph-gonality input for the rook classification is Speeter's known gonality theorem. Prior-source assessment of the preceding manuscript remains applicable (Speeter arXiv:2203.16619v2, Aidun–Morrison arXiv:1909.10421, Dean–Everett–Morrison 2023); no complete balanced higher-dimensional proof, independent review, exhaustive novelty certification or solution-count increment is claimed.
