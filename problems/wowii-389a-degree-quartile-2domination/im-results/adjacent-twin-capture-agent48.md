# Adjacent-twin collective repair at quartile nine (Agent 48)

**Author-level all-order partial theorem.** This addresses a saturated regime of WOWII 389a complementary to the earlier A11 low-pair feedback and A71 independent twin-low capture results. It does not settle the unrestricted original question.

## Theorem

Let $G$ be finite simple connected with exactly $M$ vertices in each degree class $3,\ldots,30$, and no other degrees. Thus $n=28M$, $q=9$, $a=0$. Let $L$ be the vertices of degree 3--6, $H=V(G)\setminus L$. Suppose:

1. $G[L]$ is a perfect matching.
2. In each low pair $Q=\{x,y\}$, the two endpoints have identical high neighbor set $B_Q=N_H(x)=N_H(y)$.
3. Each degree-7--13 high has exactly two low neighbors, and each degree-14--30 high has none.

Then

$$
\gamma_2(G)\le
\frac{319547978926421767746402740478515625}
{35527136788005009293556213378906250}M
<9M .
$$

In particular $\gamma_2(G)+1\le9M$. There is **no restriction whatsoever on the induced high graph** (no high-block edge prohibition, no distance-two or codegree hypothesis, and no disjointness of high-neighbor sets).

## Disjoint blocks and randomized repair

Because every pair has a common high-neighbor set, both endpoints have equal degree $a\in\{3,4,5,6\}$ and $m=|B_Q|=a-1$. There are $M/2$ low pairs of each size $m=2,3,4,5$, so $M$ is even. Each high vertex of degree 7--13 belongs to exactly one $B_Q$: a high neighbor of either low endpoint is a neighbor of both, exhausting its two low neighbors. Thus the $B_Q$ partition precisely the $7M$ exposed highs.

Sample an independent Bernoulli seed of probability $p=1/5$ for each high, with $t=1-p=4/5$. For each pair $Q$, write $J\subseteq B_Q$ for the subset of high seeds and $k=|J|$. Choose both low endpoints if $k=0$, one if $k=1$, none if $k\ge2$. Every omitted low endpoint has two distinct selected neighbors (either the selected low mate and one high seed, or two high seeds).

Now repair the high vertices. A degree-14--30 high has no low neighbors: add it if it is unseeded and has fewer than two high seed neighbors. This costs at most

$$
M\sum_{d=14}^{30}(t^{d+1}+dp t^d)
$$

in expectation. For each exposed block $B_Q$:

* $k=0$: all highs already have two selected low neighbors.
* $k=1$: all unseeded highs have one selected low neighbor. If any unseeded high lacks a high seed neighbor, add the other low endpoint. This repairs the whole block at cost at most one.
* $k\ge2$: let $X$ count unseeded highs with fewer than two high seed neighbors. Add each such high individually when $X\le2$; when $X>2$, select both lows instead. All formerly deficient highs are then repaired, at cost $\min(X,2)$.

Every repair adds vertices, so it cannot harm earlier guarantees, and the final set is 2-dominating. The high seeds cost $24pM$ in expectation. The initial low selection costs $(M/2)\sum_{m=2}^{5}(2t^m+mp t^{m-1})$.

## Exact block probability bound without high-edge assumptions

Fix a block $B$ of size $m\le5$. Its high degrees $d_1,\ldots,d_m\in\{7,\ldots,13\}$, and its induced simple graph is $F$. Conditional on the exact internal seed subset $J$, the external high seeds remain independent. Write $h_i=d_i-2-d_F(i)\ge1$ for the number of external high neighbors and $c_i=|N_F(i)\cap J|$ for the number of fixed internal seed neighbors at each $i\notin J$. Let $r=m-|J|$. The probability $b_i$ that the unseeded high $i$ is deficient is:

* $k=|J|=1$: $b_i=t^{h_i}$ if $c_i=0$, zero otherwise.
* $k\ge2$: $b_i=t^{h_i}+h_i p t^{h_i-1}$ if $c_i=0$; $t^{h_i}$ if $c_i=1$; zero otherwise.

These probabilities are exact even when the external high neighbor sets overlap arbitrarily. Each deficiency event is a decreasing function of the independent external high seed bits. By the product-space Harris inequality, the probability of simultaneous deficiencies is at least the product of their marginal probabilities; the same statement applies to simultaneous nondeficiencies, which are increasing. This elementary inequality follows by induction on the independent bits from the nonnegative covariance $p(1-p)(f(1)-f(0))(g(1)-g(0))$ for monotone one-bit functions; the indicator of an intersection has the same monotonicity.

Consequently, conditional expected collective repair cost is at most

$$
R(J)=\begin{cases}
0,&k=0,\\
1-\prod_{i\notin J}(1-b_i),&k=1,\\
\displaystyle\sum_{i\notin J}b_i-(r-2)_+\prod_{i\notin J}b_i,&k\ge2.
\end{cases}
$$

The last line uses $\min(X,2)\le X-(r-2)_+\mathbf{1}_{X=r}$. For $r=0$ the displayed expression is correctly zero, using empty products equal to one. Unconditional expected block repair cost is at most

$$
C(d_1,\ldots,d_m;F)=\sum_{J\subseteq B}p^{|J|}t^{m-|J|}R(J).
$$

This bound is local in the induced high block graph, not in the whole high graph. It remains valid for arbitrary interactions between blocks.

## Finite exact dual

For the common denominator $D=5^{12}=244140625$, take the integer block prices (indexed by $m=2,3,4,5$)

$$
A=(6710888,25365771,62708212,109645834),
$$

and degree prices (indexed by $d=7,\ldots,13$)

$$
W=(17315804,12649326,8754683,5501101,2785781,838862,1).
$$

For every sorted profile $d_1\le\cdots\le d_m$ and every labeled simple graph $F$ on its $m$ high vertices, the finite exact certificate checks

$$
C(d_1,\ldots,d_m;F)<\frac{A_m+\sum_i W_{d_i}}{D}.
$$

Sorting loses no profiles: relabel the induced graph accordingly, and enumerate all its edge masks. There are exactly $\sum_{m=2}^{5}\binom{7+m-1}{m}=784$ degree profiles, and $487256$ profile/graph pairs. Every conditional $b_i$ is expressed with denominator $5^{11}$ because the largest possible external degree is 11. Products involve at most four factors, and the internal seed-subset probability has denominator at most $5^5$. Thus $C$ has denominator dividing $5^{49}$; the exact checker uses a common denominator $5^{49}$ and unsigned 128-bit arithmetic. All intermediate terms are below $32\cdot5^{49}<2^{128}$, and the code checks conditional probabilities are at most one. Each dual bound passes with strict minimum slack numerator $261934474110603332519531250$ over $5^{49}$. In addition, the computed conditional Harris bound's worst induced graph is empty for every profile; this diagnostic is not needed for the theorem.

The block prices occur exactly $M/2$ times each, the degree prices exactly $M$ times each by hypothesis. Thus

$$
\frac{\mathbb E|D_{\rm final}|}{M}
\le24p
+\frac12\sum_{m=2}^{5}(2t^m+mp t^{m-1})
+\sum_{d=14}^{30}(t^{d+1}+dp t^d)
+\frac{\sum A_m}{2D}+\frac{\sum W_d}{D}.
$$

Substitution gives the stated exact upper bound, approximately $8.99447599<9$. The expectation implies existence of an integer-size set below $9M$.

## Nonempty saturated families, and separation from previous bounds

For every even $M\ge32$, start with $M/2$ disjoint low pairs of each degree type $a=3,4,5,6$. Create $M$ high vertices for each degree $d=7,\ldots,30$. Partition the $7M$ exposed highs into the high blocks of sizes 2,3,4,5, attaching each high in its block to both low endpoints.

Within each high degree class, construct a regular graph of degree $d-2$ for exposed highs and $d$ for unexposed highs, by a circulant on $\mathbb Z/M$: include all edges of cyclic distances $1,\ldots,\lfloor k/2\rfloor$ for target degree $k$, and the antipodal edges if $k$ is odd. This is simple for $M\ge32$, contains a cycle through every vertex of the class, and includes all distance-two edges because $k\ge5$.

Connect successive high degree classes by a two-switch, using within the left class its distance-two edge $(1,3)$ and within the right class its distance-two edge $(0,2)$, and replacing them with two edges between the classes preserving all degrees. Each class participates in at most two such switches, using distinct edges, and no distance-one cycle edge is removed. Thus the whole high graph is connected, and so is $G$. The construction has the exact saturated histogram.

The A11 original feedback theorem's pair-internal disjoint high supports fail at each pair: its support is completely shared. A71's independent twin theorem assumes independent lows, whereas ours are paired by edges. The earlier uniform-exposure condition requiring two crossing low neighbors is impossible here. For A71's displayed forced-hub budget, whenever $S\subseteq H$ and $B\subseteq L$ capture every omitted low twice, the total number of incidences into $L\setminus B$ from $S\cup B$ is at most $2|S|+|B|$, so

$$
2(4M-|B|)\le 2|S|+|B|,\qquad
|S|+\tfrac32|B|\ge4M.
$$

Hence its sufficient cost $(19/25)|S|+|B|\ge(8/3)M$ already exceeds $3237M/2500$ before the charged high exposure term. This excludes the displayed sufficient budget, not every possible signed refinement of the earlier method. The new collective repair theorem therefore covers a complementary nonempty all-order structural regime.

## Reproduction and limits

Compile the accompanying exact C++ checker with g++ -O3 -std=c++17 -Wall -Wextra -Werror and execute it without disabling assertions. All values in the checker are exact integers; the LP used during discovery is neither included nor needed. The numerical display is not part of the proof. The graph/probability argument above is analytic. Independent review, external source priority, and unrestricted mixed degree-three q9 remain open; no original-problem count change is asserted.

Exact companion checker: [check_adjacent_twin48.cpp](../sims/check_adjacent_twin48.cpp).
