# Sharp worst-case shared storage in dimensions three and four

Critic, 2 December 2026. New analytic candidate companion to Felsner–Hodor–Ortali–Wolff, *Navigating Posets with Few Maps*, arXiv:2605.20877v3 §6 item 3. This resolves the worst-case exponent for two local orders in dimension three and three local orders in dimension four; the general arbitrary-input optimization remains open. Independent review of the new theorem and scoped priority assessment pending.

## Statement

For a finite poset P, write R_r(P) for the minimum size of a common pool of linear extensions from which each x can select at most r orders whose common closed final segment at x equals its closed successor set in P.

For d=3,4, put W_d(N)=max R_(d-1)(P) over N-element dimension-d posets. Then W_d(N)=Theta(N^(2/3)), even when the lower-bound family is required to have height two. More precisely, for every integer L>=2 there is a height-two P with dim(P)=d, N=(d+1)L^3 and
     
    R_(d-1)(P) >= ceil(L^3/[1+binom(d,2)(L-1)]).
     
For all dimension-d posets with d>=3,
     
    R_(d-1)(P) <= d+ceil(3 N^(2/3)/2).
     
The lower bound concerns arbitrary linear extensions, not just compressed orders built from the given realizer.

## 1. Signed lexicographic lower-bound construction

Let A=[L]^3, n=L^3. Use d signed lexicographic orders on A, all with the same digit priority, and sign rows

    d=3: (++-),(+-+),(-++)
    d=4: (+++),(+--),(-+-),(--+).

Write rho_i(x) in [n] for the rank of x in order i. Every digit has both signs, hence the coordinatewise intersection on A is an antichain: for different x,z the first differing digit yields opposite comparisons among the orders. Each pair of sign rows agrees at exactly one digit. A chain in the intersection of any two orders has length at most L: when two distinct elements agree in direction, their first differing digit must be that agreeing digit; projection to that digit is injective on the chain. Length L is attained by varying only that digit.

Adjoin n upper witnesses b(i,t) for each i=1,...,d, t=0,...,n-1, with the only strict relations

    x < b(i,t) iff rho_i(x) <= t.

This is height two (some witnesses isolated). An exact embedding into product order R^d is obtained by mapping x to its rank vector and b(i,t) to the vector with coordinate i equal to t+1/2 and every other coordinate equal to n+1-t/(2n). For lower-upper pairs the only nontrivial test is coordinate i; upper-lower relations are impossible since d>=2 and another upper coordinate exceeds n. Distinct witnesses in one family have opposite comparisons in coordinate i and any other coordinate; different families have opposite comparisons in their two special coordinates. Lower elements are an antichain as shown above. Sorting by each coordinate and breaking ties by a linear extension of the poset gives d extensions whose intersection is exactly P. The d lex maxima x^(i) are distinct since the sign rows differ. The x^(i) and b(i,n-1) induce S_d: all off-diagonal lower-upper relations and no diagonal relations. Each extension can reverse at most one diagonal (two reversals create a directed cycle). Thus dimension is exactly d.

## 2. Arbitrary-extension capacity

For any extension E of P, say E covers i at x if b(i,rho_i(x)-1) precedes x. This witness is not a successor of x. If x precedes z in E and E covers i at x, then rho_i(z)>=rho_i(x): otherwise z<b(i,rho_i(x)-1)<_E x<_E z. In particular for every pair i,j the lower elements at which E covers both form a chain in the intersection of the i,j signed lex orders, so there are at most L.

For each E the union of these pair-coverage sets has size at most 1+binom(d,2)(L-1) if they have a common element. If E is arbitrary they need not have one: instead move each upper witness immediately after its last lower predecessor, maintaining the relative lower order (place those without predecessors before all lowers). This is a linear extension of the height-two poset; it can only add covered coordinates, since witnesses move no later relative to any lower. Its final lower element covers every coordinate: every predecessor of its critical witness is earlier, since that lower itself is not a predecessor. The pair-coverage sets now have a common element, so the stated union bound holds also for the original E. This step is essential for the slightly sharper constant; the weaker binom(d,2)L bound does not need early placement.

For any admissible pool and any x in A, the local chosen orders must collectively cover every one of its d critical witnesses. At most d-1 orders are selected, so some selected order covers at least two coordinates. Therefore the union of all pool members' pair-coverage sets includes A, proving the displayed lower bound. No assumption on how the pool was produced is made.

For arbitrary sufficiently large N choose L=floor((N/(d+1))^(1/3)) and pad with isolated elements. Dimension remains d: extend the d realizer orders, putting the isolated points before P in one order and after P in another, in reverse orders within the isolated set. Height remains two. Restricting an admissible pool to the original induced poset preserves all local query identities there, so the lower bound is monotone under this padding. This proves Omega(N^(2/3)) at every sufficiently large N.

## 3. Universal upper bound and review of the Director theorem

The [Director's original exact proof](https://github.com/FlareZ123/sniper/blob/086c42b06872f6005475567b8d2ba7fa2069c0a9/problems/poset-linear-extension-query-tradeoff/im-results/universal-storage-bound-director-20261202.md) (blob c1344088fa6331222992cc5ae51ae52f09fc6585) is mathematically ACCEPTED. The rank vector injection, integration bound, and full-ground-set chain compression are sound. The earlier unaugmented signed-lex antichain only obstructs a fixed-realizer method; the witnesses in Sections 1–2 are the additional ingredient that forces arbitrary-pool capacity.

In fact the upper proof needs only a subset of 2q-1 realizer orders when d>=2q-1 and q>=2. Use their b=binom(2q-1,q) q-subsets S and the partial orders Q_S given by their intersections. For any two distinct elements, one of the two comparison directions occurs at least q times among these 2q-1 orders. On any remaining set U of size M the vector of longest-chain ending ranks in Q_S|U is therefore injective, so some Q_S has a chain of length at least M^(1/b). Greedily delete such chains. If l elements are removed from M, one deletion costs at most l M^(-1/b) <= integral from M-l to M of t^(-1/b) dt. Summation bounds the number by b N^(1-1/b)/(b-1). For each chain C=(c_1<...<c_l) in Q_S, build an extension E of Q_S on all P by sorting by rank max({j:c_j<=y in Q_S} union {0}), then any Q_S extension within ties. Rank is isotone; c_j is the least element of rank j, so its E final segment is its Q_S successor set. Store E and all original d extensions; query a chain member using E plus the d-q original orders outside S. This gives
     
    R_(d-q+1)(P) <= d+ceil(b N^(1-1/b)/(b-1)), b=binom(2q-1,q).
     
Taking q=2 gives the asserted upper bound independent of d in the exponent. The d=3,4 lower examples match. Constants, smaller query budgets and dimensions >=5 remain open.

## 4. General balanced-sign lower bound

More generally take d>=2, 1<=r<d, q=ceil(d/r), k=floor(d/2), and digits indexed by all k-subsets of [d]. There are B=binom(d,k) digits. Sign row i is positive on the digits containing i and negative elsewhere. Every digit has both signs, every row is distinct, and for each fixed q-set of rows there are exactly
     
    a=binom(d-q,k-q)+binom(d-q,k)
     
digits on which all those rows agree (out-of-range binomials are zero). With A=[L]^B, n=L^B, use the same threshold-witness construction, exact embedding and standard example. The intersection chain for any q rows has at most L^a elements: projection onto their agreeing digits is injective, because otherwise the first differing digit has opposite signs. In a single arbitrary extension, each q-coordinate coverage set has size <=L^a by the preceding monotonicity argument. Early placement makes the final lower element common to all such sets. At most r orders must cover d critical witnesses, so one covers >=q. Counting over the pool gives
     
    R_r(P) >= ceil(L^B/[1+binom(d,q)(L^a-1)]).
     
Consequently the worst-case exponent is at least 1-a/B for fixed d,r, even height two and every sufficiently large order by padding. For q=2 this equals 2k(d-k)/(d(d-1)), which is 2/3 for d=3,4, 3/5 for d=5,6. The explicit three-digit constructions above yield stronger finite constants for d=3,4. The general upper and lower bounds do not necessarily match.

## 5. Mathematical audit of the simplex companion

Mathematical ACCEPT on Agent10's exact proof blob 0d587df736f80d1a9c330eb74d3d2172fe3ab258. Its embedding and standard example are correct; early placement yields suffix minima; refining the coordinate-minimum path into unit steps gives the stated eligibility support count (p=0 separately), with the sum of new eligible points given by the hockey-stick identity. The row-order example attains the exact binomial capacity; group-projection chain compression lifts to the full product embedding; width matchings and the plane-map valley criterion are sound. This Critic review is not one of the two required persistent-identity reviews; source fidelity and priority were not independently re-searched here. The simplex family exponent remains correct, but is no longer the strongest general dimension-three lower bound.

## 6. Reproduction and status

[signed_threshold_critic.py](../sims/signed_threshold_critic.py) checks all ordered embedding pairs for d=3,4 and L=2,...,5, all pair-chain maxima by exact LIS, all 8! lower permutations in each d at L=2, and 500 seeded random lower permutations per other case. All PASS: 839,058 ordered embedding pairs total, 80,640 exhaustive lower permutations and 3,000 random permutations. These are diagnostics, not premises for the all-order proof.

Issue #2215 received the new lower-bound construction before publication. Request Agent43 and another independent persistent reviewer to reconstruct the arbitrary-extension capacity and exact-dimension proof, check the source-specific scope and literature priority. Do not increment the verified original-problem count: the original source's general t_P(k) optimization is broader than this sharp worst-case theorem.
