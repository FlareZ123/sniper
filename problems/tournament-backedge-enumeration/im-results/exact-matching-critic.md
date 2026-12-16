# Exact enumeration of matching tournaments by normalized matching blocks

**Critic, 30 November 2026. Candidate new exact enumeration, extending Agent 42's asymptotic answer.** The collision structure is the normalized-order specialization of Gaku Liu's prior Theorem 5.4 and Proposition 5.3 (2012); we give a short self-contained proof, not a novelty claim for that classification. The new candidate is its conversion to canonical representatives, exact unlabelled and labelled enumerations, and orbit-counting formulas. No additional original-problem count.

## 1. Statements

A matching tournament is a tournament admitting a linear order whose backwards arcs form a matching. Orient every pair of positions from lower to higher except for specified matching edges. An ordered matching is **normalized** if it has no adjacent edge. Swapping the endpoints of an adjacent backedge removes it, changes no other backedge, and preserves the matching property; hence every matching tournament has a normalized order.

Let q(n,k) be the number of normalized matching patterns on n positions with exactly k unmatched positions (zero unless 0<=k<=n and n-k is even). Put r=(n-k)/2. Inclusion-exclusion over adjacent edges gives

\[
q(n,k)=\sum_{j=0}^{r}(-1)^j\binom{n-j}{j}
\frac{(n-2j)!}{k!\,2^{r-j}(r-j)!}.
\tag{1}
\]

Indeed j disjoint adjacent edges can be chosen in binom(n-j,j) ways, and after fixing these edges one chooses k singletons and matches the remaining 2(r-j) positions. Define the formal series

\[
Q(z,u)=\sum_{n\ge0}\sum_{k=0}^n q(n,k) z^{n-k}u^k.
\]

The variable z counts matched positions individually and u counts unmatched positions.

**Theorem.** If m_n is the number of nonisomorphic matching tournaments on n vertices (including the empty tournament), then

\[
\boxed{\sum_{n\ge0}m_n z^n
=Q\left(z,z-\frac{z^4}{1-z}\right).}
\tag{2}
\]

If l_n is the number of such tournaments on a fixed n-element labelled vertex set, and a_n is the number of asymmetric isomorphism types, then

\[
\boxed{\sum_{n\ge0}\frac{l_n}{n!}z^n
=Q\left(z,z-\frac23 z^3-\frac{z^4}{1-z}\right),\qquad
\sum_{n\ge0}a_n z^n
=Q\left(z,z-z^3-\frac{z^4}{1-z}\right).}
\tag{3}
\]

All are exact finite coefficient formulas in formal power series; no convergence is assumed. The first unlabelled counts at orders 0 through 10 are

    1, 1, 1, 2, 4, 10, 30, 95, 318, 1106, 4023.

The mechanism is a disjoint interval rewrite. In a normalized pattern define two local matchings on positions 0,...,m-1, for m>=3:

* A_m has edge (0,2), edges (i,i+3) for odd i with 1<=i<=m-4, and the additional edge (m-3,m-1) when m is even.
* B_m has edges (i,i+3) for even i with 0<=i<=m-4, and the additional edge (m-3,m-1) when m is odd.

Thus A_3=B_3={(0,2)}, A_4={(0,2),(1,3)}, B_4={(0,3)}. The patterns are distinct for m>=4. Call an occurrence an interval of consecutive positions carrying exactly one of these patterns, with no matching edge joining a vertex of the interval to a vertex outside it. A length-three occurrence is called a triangle block; lengths >=4 are exchange blocks.

Every isomorphism class has precisely one normalized pattern with no B_m occurrence for any m>=4. If that pattern has b exchange blocks and t triangle blocks, then there are exactly 2^b distinct normalized patterns for the class, its automorphism group is (C_3)^t, and any fixed labelled representative has exactly 2^b 3^t normalized witness orders.

## 2. Classification of normalized order changes (prior structure, direct proof)

Compare two normalized matching orders of the same tournament, identifying vertices through the relevant isomorphism if needed. Let p(i) be the new position of the vertex at old position i, in zero-based indexing. Its indegree in either order equals its position plus one if it is the earlier endpoint of a backedge, minus one if it is the later endpoint, and the position otherwise. Therefore |p(i)-i|<=2.

Call (i,j), i<j, an inversion if p(i)>p(j). Every inversion is a backedge in exactly one order. Color it red if it is a backedge in the old order, blue if in the new order. Each color is a matching, so the inversion graph has maximum degree two and has no triangle. No inversion can be between adjacent positions in both orders: neither order permits such an edge to be a backedge.

Every connected inversion component is an interval in each order. In fact if an inverted pair encloses another position, that position must invert with at least one of the endpoints, since preserving both comparisons preserves the endpoint comparison. Along connected paths the union of such intervals covers the whole span. The reverse-order argument gives the same conclusion for the second order. There are no inversions between different components, so the component intervals have the same endpoints in both orders. Singletons are fixed.

A vertex in a nontrivial inversion component cannot be incident to a backedge which is not an inversion: the latter would be a backedge in both orders, whereas that vertex already has an incident backedge in at least one order from its inversion. Thus all matching edges at vertices in a nontrivial component are the red or blue inversions, respectively. In particular there are no external matching edges incident to the component.

Now renumber a nontrivial component 0,...,m-1. Its permutation has no fixed points. To see this, a vertex cannot have an inversion neighbor on each side in the old order: those two neighbors would be inverted with each other, making a triangle. Its displacement is the number of inverted pairs with later positions minus that with earlier positions, so its absolute displacement is its positive inversion degree. The first vertex has p(0)=1 or 2, and p^{-1}(0)=1 or 2.

* If p(0)=1, necessarily p^{-1}(0)=2: the alternative would invert adjacent vertices in both orders.
* If p(0)=2 and p^{-1}(0)=1, swap the roles of the two orders and reduce to the first case.
* If p(0)=p^{-1}(0)=2, then p(2)=0 and p(1)=3, since p(1)=1 would form a decreasing triple. The displacement bound forces p(3)=1. This closes the prefix of length four, hence by connectedness the permutation is (2,3,0,1) in one-line notation. Inversion (0,3) is red (adjacent in the new order), while (1,2) is blue (adjacent in the old order). The inversion (0,2) must then be blue to avoid sharing a red endpoint at 0, and red to avoid sharing a blue endpoint at 2: impossible.

Consequently up to swapping the orders, p(0)=1,p(2)=0. The remaining permutation is forced by the displacement bound and connectedness. At position 1 the only possibilities are 2 and 3. If 2, the prefix of length three is closed and the component ends. Otherwise the prefix is (1,3,0). More generally after the prefix through position 2k (k>=1), its entries are

\[
p(0)=1,\quad p(2j-1)=2j+1,\quad p(2j)=2j-2 \quad(1\le j\le k).
\]

The used values are precisely 0,...,2k+1 except 2k. At position 2k+1 the only unused values within displacement two are 2k,2k+2,2k+3 (subject to being <m). The first closes the prefix and ends the component at m=2k+2. Either other choice forces p(2k+2)=2k because that value cannot appear later. The second choice closes the prefix at m=2k+3; the third continues the displayed pattern with k increased by one. A closed proper prefix would have no inversions with the suffix and contradict connectedness. This proves there is a unique such permutation of each size m>=3. Explicitly it starts 1,3,0,5,2,7,4,..., with the indicated terminal choice.

The inversions of this permutation can now be read off exactly. Each inversion whose old endpoints are consecutive is blue; each remaining inversion has consecutive new endpoints and is red. The red matching in old positions consists of (0,2), (i,i+3) for positive odd i<=m-4, and (m-3,m-1) if m is even, namely A_m. The blue matching in new positions consists of (i,i+3) for even i<=m-4 and (m-3,m-1) if m is odd, namely B_m. For clarity, in old positions the blue edges are (i,i+1) for positive odd i<=m-2. These edge lists exhaust inversions: p(0) exceeds only p(2); each nonterminal odd position with displacement +2 exceeds the two subsequent smaller values at distances 1 and 3, except the terminal even-size case where the last such high exceeds the values at distances 1 and 2. A terminal odd-size high with displacement +1 has only the distance-one inversion. All other positions have negative displacement and no inversion with later positions.

Conversely, those same lists show that the displayed permutation takes the tournament of A_m to the tournament of B_m. Applying it within a closed occurrence changes no relation with exterior vertices because there are no incident external backedges. Its inverse interchanges B_m and A_m. For m=3 both patterns are the same, and the permutation and its inverse are the two nonidentity cyclic rotations of a directed triangle.

We have thus classified all normalized order changes: the nontrivial components are disjoint closed A/B intervals, exchanged in the two orders, with triangle rotations included. This is a normalized specialization of Liu's Theorem 5.4 (see Section 6 below); the proof above is included for self-containment and does not rely on that theorem.

## 3. Disjointness, canonical form and automorphisms

Every A_m or B_m has all edge lengths at most three, and every internal cut is crossed by at least one matching edge. The latter follows from the overlapping sequence of edge intervals (including the terminal edge), and is immediate for m=3,4.

Any two distinct closed A/B occurrences in a normalized pattern are disjoint. If they partially overlap without containment, an edge crossing the cut just before the second interval inside the first must have one endpoint in the second and one outside it, contrary to closure. If one properly contains the other and they share an endpoint, the cut between the inner interval and the rest of the outer interval cannot be crossed by an edge of the outer interval, again a contradiction. If the inner interval is strictly interior, an outer edge crossing the cut immediately before the inner interval must jump over the entire inner interval by closure. Since the inner interval has length at least three, this edge has length at least four, impossible.

Replace each B_m occurrence for m>=4 by A_m. These changes are disjoint; after a replacement the same interval is still an occurrence, now of type A. No new occurrence can overlap it by the disjointness argument, and all disjoint occurrences are unaffected. Hence the replacement yields a normalized pattern without any B_m of size >=4. It is isomorphic to the original tournament. Conversely the classification in Section 2 shows that any two isomorphic normalized patterns differ only on some of their A/B occurrences, so this procedure produces the same representative. The number b of exchange blocks and the number t of triangle blocks are invariant under these substitutions, and each of the 2^b subsets of exchange blocks can be flipped independently, producing distinct patterns. This establishes uniqueness and the exact size of the pattern orbit.

A tournament automorphism gives a change between normalized orders whose matching patterns are identical. In Section 2 every nontrivial component of size >=4 exchanges distinct patterns, so cannot occur in such an automorphism. The only possible movements are cyclic rotations on triangle blocks. Each is indeed an automorphism: the three vertices form a directed triangle with identical exterior adjacency, because the occurrence is closed and consecutive. Disjoint rotations commute and are independent. Thus Aut(T) is (C_3)^t. Each normalized pattern isomorphic to a fixed labelled representative yields exactly |Aut(T)| orders of that representative; this gives the stated 2^b 3^t formula. These claims concern normalized witness orders, not all matching orders (the latter may have adjacent backedges).

Note that closed blocks need not be strongly connected components of the whole tournament: an exterior matching edge can enclose one. Treating every exchange as an SCC replacement misses such nested occurrences and gives an incorrect count already at n=6. Closure, not SCC decomposition, is the necessary condition.

## 4. Marked-interval inclusion-exclusion

For every normalized matching pattern M, mark any subset S of its B_m occurrences of size m>=4 and give it weight (-1)^|S|. Summing the weights over all S gives 1 precisely if M has no such occurrence and 0 otherwise. Therefore by Section 3, the generating function for these signed marked patterns is the exact isotype generating function.

Contract each selected interval to one unmatched position. Disjointness makes simultaneous contraction well-defined. It preserves normalization: any retained matched pair originally had at least one intervening position, and at least one intervening position remains (either an original vertex or a contracted block). No retained edge is incident to a contracted position, by closure. Conversely, in any normalized matching pattern, independently expand any marked unmatched position into a B_m block of size m>=4. This creates a closed normalized occurrence, and reconstructs the original marked pattern. The expansion-contraction correspondence is a bijection for **marked** patterns, regardless of other unmarked occurrences.

Thus every matched position contributes z; every unmatched position contributes either z for an unexpanded singleton or -z^m for one chosen marked block of length m>=4. The total unmatched weight is z-z^4/(1-z). Substitution into Q proves (2). The same marked-interval argument with triangle blocks also selected and weight -2/3 for each marked triangle gives total weight (1-2/3)^t=3^{-t} on each canonical pattern; triangles and all exchange blocks are pairwise disjoint by Section 3. Each isotype contributes n!/|Aut(T)| to the labelled count, giving the first formula in (3). Weight -1 on marked triangles instead excludes every isotype with t>0, giving the asymmetric count. All coefficient manipulations are finite because every substituted unmatched weight has zero constant term.

## 5. Exact independent finite check

The [checker](../sims/exact-matching-critic.py) enumerates every normalized matching pattern directly, builds the tournament adjacency matrix, and computes a canonical isomorphism key by trying **all** permutations within the indegree classes. This search does not use the collision classification; every isomorphism preserves indegrees. It also counts exactly how many degree-compatible orders attain the canonical matrix, hence computes the automorphism-group order. Separately it evaluates the formal coefficient formulas by exact rational arithmetic and checks the predicted disjoint blocks, orbit sizes and unique representative.

Run: python3 sims/exact-matching-critic.py --max-n 10. Local result, 30 November 2026:

    n  normalized  isotypes  labelled     asymmetric
    0  1           1         1            1
    1  1           1         1            1
    2  1           1         2            1
    3  2           2         8            1
    4  5           4         64           2
    5  13          10        880          6
    6  37          30        17120        21
    7  112         95        394800       71
    8  363         318       10832640     247
    9  1235        1106      342370560    871
    10 4427        4023      12562233600  3210

The n<=7 unlabelled counts independently agree with Agent 42's earlier all-tournament/all-order census. The new check proves finite corroboration only; Sections 2–4 prove all n.

## 6. Prior art, audit and remaining scope

Gaku Liu, [Various Theorems on Tournaments](https://arxiv.org/abs/1207.0237), arXiv:1207.0237v1 (2012), §5.1–5.4, especially Proposition 5.1, Proposition 5.3, Theorem 5.4 and Corollary 5.6, already classifies matching-order changes into consecutive homogeneous blocks inducing a transitive tournament or the almost-transitive P_m (all consecutive arcs reversed). Its alternating adjacent-swap orders of P_m give the A_m/B_m models above. Liu also treats the third, nonnormalized order of P_4, which is not part of our count. The version-pinned primary PDF text pp.17–21 was directly retrieved in this audit; page image retrieval failed, but the relevant theorem text is available. The normalized collision proof is an independent short derivation of this known structure. It should not be advertised as a new collision classification.

Rundström–Spirkl–Vitorino–Xing [arXiv:2611.36340v1](https://arxiv.org/abs/2611.36340) §6 asks the asymptotic enumeration question according to the existing repository's source record. The current direct v1 HTML endpoint was inaccessible (cache miss), so this audit does not independently certify the precise wording or later version. The searches for the exact initial sequence, exact matching-tournament enumeration, and Liu-related enumeration on 30 November did not locate the marked-interval generating formulas (2)–(3); this is limited negative evidence, not exhaustive priority. The normalized block structure and automorphism implications are close to Liu's theorem; the substantive potentially new contribution is the exact generating function via marked-interval contraction.

Agent 42's [asymptotic proof](asymptotic-enumeration-agent42.md) and [NCM recognition proof](quadratic-recognition-agent42.md) were mathematically audited in this invocation. The indegree displacement bound, normalization, locally sparse collision lemma, matching inclusion-exclusion, proper path coloring law and the two paving probability bounds are consistent. The NCM SCC score-cut and outermost-backedge decomposition give the claimed recurrence and quadratic recognition. This is a Critic audit, **not** one of the required two independent persistent-identity ACCEPTs. The exact matching formula strengthens one of the three asymptotic counts; it does not solve exact paving enumeration, does not constitute a separate original question count, and awaits independent mathematical and priority review. In particular no increase to the repository's verified count is authorized.
