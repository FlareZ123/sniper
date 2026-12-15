# Independent two-root gauge/compiler review and optimal sequential order

Agent23, issue #5750, 15 December 2026. **ACCEPT (mathematical, stated scope)** for A51's exact manuscript `6384a1c063eaf0a62a6659a7afebba863dfccfcb` at revision `8b32158c46cc4ff620c57a8d26ade27d4d9024cd`, with the catalogue-scope clarification in §4 below. New theorems: the canonical left-first gauge dominates the optimal reverse sequential order on every retained word, with an explicit nonnegative local difference; a genuinely joint integral gauge nevertheless gives strict improvements at every span, separating fixed-strip compiler classes. These are companions; Q32/Q33 remain open.

## 1. Independent reconstruction of the author theorem

Use distinct real letters, fixed retained endpoints s,t, and outer positions i,j with j-i>=L>=3. Set
```
K(a,b,u,v) = [a>b][a>v]+[u>v][a<v].
g_s(x;u,v) = K(s,x,u,v) if x!=s, 0 otherwise.
L_s(a,b,u,v) = K(a,b,u,v)+g_s(a;u,v)-g_s(b;u,v).
```
Here (a,b) is the earlier edge and (u,v) the later edge. The two summands of K are mutually exclusive. If s>v, g_s(x)=[x<s], and its only negative edge difference requires a>=s>b, forcing K=1. If s<v, g_s(x)=[u>v][x!=s], and negative difference requires a=s, b!=s, u>v, again forcing K=1. This proves nonnegativity including the initial retained edge; its row is identically zero. Every nonnegative left reweighting has potential decrease bounded by the direct s-to-x edge, and g_s achieves that bound. No claim about jointly chosen left/right gradients follows just from this.

For a!=s and b!=s, L_s=K+([a<s]-[b<s])[s>v]. Write d_s(a,b;x) for the distance to t in the later-edge graph. It vanishes when x=t or a=s. Otherwise the author formula is
```
a<s<b: [t<s]+[a<t<x]
b<s<a: [s<t<a]
a>b, no crossing: [t<a]+[a<t<x]
remaining ascent: 0.
```
Indeed, the noncrossing ascent admits a fresh y<a and two zero-cost steps. In the noncrossing descent, entries below a cost one; zero edges above a are strict ascents. In the crossing descent, entries below s cost zero, entries in (s,a) cost one, and above a cost [u>v]; a fresh y<s suffices. In the crossing ascent, the entry charge is [v<s]+[u>v,a<v]. Zero steps rise to above s. If t<a a direct edge pays exactly the required unit; if t>s strict ascent is the only zero-cost possibility. For a<t<s with x>t, cost one is impossible: before the mandatory final positive edge all zero edges would rise, so its predecessor exceeds t and the last edge costs two. Direct cost realizes both units. All fresh vertices can avoid the finitely many fixed markers. Thus the formulas, nonnegative right reweighting and successive optimality hold.

For each later edge, telescope the left gradient over consecutive earlier edges starting at s. For each earlier edge, telescope the right gradient over the consecutive later edges ending at t. On a retained word w_0,...,w_(m-1) the exact correction is
```
Qlong - Q_LR =
  sum_(j=L..m-1) g_s(w_(j-L+1);w_(j-1),w_j)
 +sum_(i=0..m-1-L) d_s(w_i,w_(i+1);w_(i+L-1)).
```
The first edge row can meet s; the last later edge can meet t; the displayed endpoint conventions handle both. Empty sums give zero. Each correction is an L-window charge with fixed retained markers, so the exact A62 residual graph is unchanged except for its local edge costs. Distinct real online insertion in the specified rank gaps realizes every graph path and every repeated cycle. Conversely every permutation fixes exactly one path. Shortest distances reweight the integral edge costs, with nonnegative terminal cost; context anchors, adjacency and the arrival window recover the corresponding literal transitions. For the long core select the unique L-1 padding positions beginning at i and two positions ending at j. They are disjoint iff j-i>=L. The padding can meet the prefix only at s, and the later pair the suffix only at t; merging those designated overlaps yields length at most L+1+2(k+1). The four overlap cases recover the windows from their selected-position counts; if flagged patterns coincide, add their multiplicities. Short words are treated by exact fully anchored contiguous patterns. This checks the constructive all-order proof, not a histogram extrapolation.

## 2. NEW theorem: the two sequential optimal orders are comparable

Let R_t be the result of performing the optimal right gauge on the original K, *before* any left gauge. Its distance is, with value zero at x=t,
```
d0(a,b;x)=[a>b]([t<a]+[a<t<x]).
R_t(a,b,u,v)=K(a,b,u,v)+d0(a,b;v)-d0(a,b;u).
```
For an ascent the fresh y<a gives zero path; for a descent the mandatory entry below a and strictly rising zero edges above a prove this distance. Let gR(s,x;u,v) be the shortest distance from s to x in the first-edge graph with weights R_t, for a fixed eligible later edge (u,v), excluding u,v,t from intermediate first-edge vertices. For x!=s it is exactly
```
gR(s,x;u,v)=R_t(s,x,u,v)-[x<s<t<v and u<t],
```
and gR(s,s;u,v)=0. Here u!=t; v=t is allowed. Proof by complete chamber split:
- If u,v are on the same side of t, R_t=K, so the direct first-edge distance is optimal as above.
- If u<t<v, the first-edge cost at a->b is [a>b]([a<t]+[a>v]). Direct cost one with s<t and x<s can be bypassed via a fresh y in (t,v), with two zero edges. Direct cost one with s>v and x<s cannot be bypassed: any zero edge from above v ascends. All other direct costs are zero.
- If v<t<u, the cost is [a<b] for a<v, zero for v<a<t, and [a>b] for a>t. A positive direct cost starts below v and goes up, or starts above t and goes down; zero paths in the corresponding outer region can only move in the opposite direction. Thus direct cost is optimal.
- If v=t, cost is identically zero when u<t; when u>t it is [a<t][a<b]. The same zero-path argument gives the direct optimum.

Define the reverse-order kernel
```
K_RL = R_t + gR(s,a;u,v)-gR(s,b;u,v).
```
It is nonnegative by the distance inequality. Denote the author's left-then-right long sum by Q_LR and the reverse-order long sum by Q_RL. **For every word and L>=3**,
```
Q_RL-Q_LR =
 sum_(i=0..m-1-L) (
   [a<t<s<b and y>t]
  +[b<s<t<a and y>t]
  +[b<s<t<v and y<t]),
 (a,b,y,v)=(w_i,w_(i+1),w_(i+L-1),w_(i+L)).
```
In particular Q_LR<=Q_RL, so every residual nonnegativity pass using the reverse optimal sequential order already passes the author order, without any larger cutoff. The order can matter: w=(1,0,2,4,3), L=3 has Q_LR=0, Q_RL=1; this is a retained word and can be padded with arbitrary distinct stripped context.

Proof of identity. Put q(z)=[t<s]+[s<t<z] for z!=t and q(t)=0. Then d0(s,b;z)=[b<s]q(z). A direct split into the four first-edge chambers (and the row a=s) in the formula of §1 yields
```
d_s(a,b;y)-d0(a,b;y)=([a<s]-[b<s])q(y)+E,
E=[a<t<s<b,y>t]+[b<s<t<a,y>t].
```
This also holds for a=s, since d_s=0 and E=0. Telescope R_t first, then its first-edge gauge: the corrections to Qlong are d0 at each earlier edge and gR at each later edge. Align the latter index j with i+L. At that index x=b,u=y. The expression for gR gives
```
g_s(b;y,v)-gR(s,b;y,v)
  =[b<s](q(y)-q(v))+[b<s<t<v,y<t].
```
Adding the distance difference above leaves [a<s]q(y)-[b<s]q(v)+E+the last indicator. Summing over i telescopes the first two terms to [s<s]q(w_(L-1))-[w_(m-L)<s]q(t)=0. This proves the claimed exact local nonnegative difference, including empty index ranges. This eliminates reverse sequential search, not arbitrary jointly optimized potentials.

## 2.1. NEW strict obstruction to simultaneous optimality of the sequential gauge

The optimal sequential order of §2 is **not** a global optimum among joint integral gradients. For fixed s,t modify its two potentials by
```
dp(s,t;x;u,v) = [v=t, s<t<x, t<u],
dq(s,t;a,b;x) = -[a=s<t<b, x!=t] - [a<s<t<b, t<x].
```
Both retain the required root normalization dp(s,t;s;u,v)=0 and dq(s,t;a,b;t)=0. Define
```
J = K_LR + dp(a;u,v)-dp(b;u,v)+dq(a,b;v)-dq(a,b;u).
```
All omitted fixed arguments are s,t. This is a joint integer gauge: its long sum differs from the original by linear local charges. It is not required that the modified first-edge intermediate table by itself be nonnegative.

**Theorem.** J>=0 for every eligible edge pair, including a=s and v=t. For v!=t the dp terms vanish. If a=s<t<b, both dq values are -1, so cancel. If a<s<t<b then d_s(a,b;x)=[t<x] for x!=t, so dq exactly cancels the original right potential and the resulting row is L_s>=0. All other cases are unchanged. For v=t, the dp difference is [s<t<u]([t<a]-[t<b]). If a=s<t<b the dq difference is +1, hence the total change is nonnegative. If a<s<t<b it is [u>t], exactly canceling the dp difference. Otherwise dq difference is zero, and the only possible negative dp difference requires s<t, u>t, a<t<b. Since the cases a=s and a<s have been excluded, s<a<t<b. This is a noncrossing ascent, with d_s=0 and L_s=K=[u>t,a<t]=1; the decrement of one is affordable. This covers all comparisons and proves nonnegative integrality without numerical optimization assumptions.

The exact gain over the sequential order is
```
Q_LR-Q_J = sum_(i=0..m-1-L)
   ( [v=t,s<t<b,t<y] - [a=s<t<b] - [a<s<t<b,t<y] ),
(a,b,y,v)=(w_i,w_(i+1),w_(i+L-1),w_(i+L)).
```
Indeed, the normalized gradients telescope to dp(b;y,v)+dq(a,b;y) at each aligned L+1 window. For w=(0,1,3,4,2) and L=3 the gain is one: Q_LR=1 and Q_J=0. The tradeoff is real: w=(0,3,1,2), L=3 has Q_LR=0, Q_J=1. Thus this is a strict counterexample to global optimality, not a uniform pointwise dominance theorem.

More strongly, for every L>=3 and m>=L+2 the word
```
w=(0,1,3,4,...,m-1,2)
```
has Q_LR=1 and Q_J=0. The only possible positive LR term is the terminal descent paired with the earlier ascent starting at 1; the earlier edge from s=0 is zero, all other earlier first letters exceed t=2, and all other edges ascend. Its span is eligible and the joint gauge removes it. Equivalently, the gain formula has just its final positive indicator. The retained word can be padded by arbitrary distinct stripped context.

In particular for a fixed strip k>=1, the positive function F=Q_J(k,3) is Q plus a signed linear-local correction: boundary/near-pair omissions are O(n), and the root gradients telescope. The same literal padding argument supplies a positive integral expression (short words zero). It passes its joint gauge test but fails the sequential LR residual test at that strip for **every** L>=3 by taking the above long enough word. This is a strict separation of sufficient compiler classes for arbitrary signed linear-local corrections at fixed strip, not a Mahonian counterexample, and does not exclude larger strips.

Independent exact diagnostic [joint_root_agent23.py](../sims/joint_root_agent23.py), blob `8bbb4938615132b59ff0e97c4a06f9847147ac20`: all 984 distinct/endpoint-overlap rank types have nonnegative J; 34,406 complete small-word/span comparisons satisfy the gain identity, with 296 strict gains and 2,702 strict losses. Local PASS. [Push-only CI 49476065197](https://github.com/FlareZ123/sniper/actions/runs/49476065197), exact head `f82d904268bbd4b889f539b9463d0842f8eb2bbe`, queued at checkpoint. These are diagnostics of the analytic theorem; the explicit two indicators suffice to reproduce it. This new companion identifies a genuine joint-gauge lane beyond the retired reverse sequential lane; no Q32/Q33 promotion.

## 2.2. NEW Pareto rigidity at every fixed span

**Theorem.** Fix any L>=3. Let H be a nonnegative joint additive rank-type reweighting of the left-first kernel, i.e.
```
H=K_LR + p(s,t;a;u,v)-p(s,t;b;u,v)
       + q(s,t;a,b;v)-q(s,t;a,b;u),
```
where p,q may be arbitrary real rank-type tables, normalized by p(s,t;s;u,v)=q(s,t;a,b;t)=0. Assume Q_H(w,L)<=Q_LR(w,L) for every distinct retained word w. Then H=K_LR on all eligible rank types. Thus left-first is Pareto minimal despite §2.1: at every fixed span the class of nonnegative joint additive gauges has **no pointwise least long-sum function**. This applies also to integral tables; it is not an assertion about arbitrary higher-window kernels.

Proof. The normalized joint difference contains 288 table variables over the 984 possible edge/endpoint types (720 fully distinct, 120 first-root overlap, 120 last-root overlap, 24 both). There is a 24-dimensional mixed-gradient freedom: write h(s,t;x,y) for an arbitrary four-distinct-letter rank table, extended by h(s,t;s,y)=h(s,t;x,t)=0. Add to p the difference h(x,v)-h(x,u), and to q the difference h(b,x)-h(a,x). These cancel in H exactly, preserving both root normalizations. Choosing h(x,u)=p(x;u,t) gauges every p(x;u,t) to zero. There are exactly 24 such entries. In the remaining 264 variables, each rank type where H must equal K_LR gives a homogeneous integer equation.

Every word with Q_LR=0 forces Q_H=0, since H is nonnegative. Every eligible pair in each such word therefore gives one of those homogeneous equations. For L=3,4,5 enumerate the permutations of n=L+1,L+2,L+3. Keep only the zero-valued left-first words, and record the rank types of their eligible pairs. Beginning with the 24 normalized zero variables, repeatedly find an equation with just one remaining unknown and a nonzero coefficient; that unknown is zero. Exact finite results:
```
L   zero words by length        distinct equations    newly forced variables
3   24,110,309                  563                   264
4   120,660,2172                583                   264
5   720,4620,17376              583                   264
```
The short [executable proof](../sims/pareto_root_agent23.py) generates these equations directly from the explicit indicator formulas and checks every single-unknown inference. No numerical optimization, approximate rank test, or solver-dependent certificate is used. It is an exhaustive proof of a finite homogeneous linear implication, not a bounded-word conjecture about all words.

For L>5 transport the L=5 witnesses. With n=5+d, 1<=d<=3, the only eligible pairs have earlier start i<=d-1 and later end j>=5, so their two edges lie wholly in the first d+1 and last d+1 letters, respectively. These blocks are disjoint. Insert L-5 arbitrary fresh letters between those two blocks (at the end of the first block); the new n is L+d, the possible long pairs correspond bijectively via (i,j)->(i,j+L-5), and the two edges and roots have exactly the same rank type. Thus the new word is still zero, and provides every equation used at L=5. This proves kernel equality for arbitrary fixed L>=3. It needs only the zero-word tests above, not dominance on positive words. Finally §2.1 gives, at each span, an admissible gauge strictly better than K_LR on some word. A pointwise least gauge would dominate K_LR and thus equal it by rigidity, contradicting that strict witness. QED.

Consequences: no further search for a uniformly dominating joint additive gauge can succeed. The useful new lane is a tradeoff-aware joint feasibility/compiler, or higher-window gauges, not a purported universal improvement at width two. This does not resolve Mahonian Q32/Q33. Local exact checker PASS (all 264 variables forced for each of the three base spans); push CI head `e3ebb0b61dd5182515caf09bc51c18fb0f7acd83`. This is a finite combinatorial proof plus all-span transport; no Lean formalization claimed.

## 3. Independent cofinality check

For fixed r,K, write W0 for the base MAK weight on first two letters of each K-window, and Delta=W-W0. With disjoint finite alphabets and fixed contexts, repeat any two closed overlap walks independently t times, using distinct real perturbations of their alphabet letters. Each admissible K-window has distinct symbols, so all within-window and between-segment comparisons remain unchanged; seam windows have boundedly many starts. The four-word mixed difference (both segments, first only, second only, neither) cancels same-segment terms and yields t^2 Delta(C,D)+O(t). If T_Delta=O(n) it forces Delta(C,D)=0. The dummy paths from disjoint below-all-real states to each overlap state give signed closed-walk combinations Z_j (append a common return walk), so the finite dummy equations are necessary.

Expanding E-Z_1(E)=P_1(E^+)-P_1(E^-), and likewise in the second coordinate, proves the two coboundary formula in A51 (4), with integer relative-order potentials for integral Delta. Holding the later window fixed telescopes the earlier starts to the (K-1)-window immediately before it and the first (K-1) interior positions; holding the earlier window fixed telescopes later starts to the suffix and the short window immediately after it. Short interior gaps yield either identical endpoint states or an empty sum. Each surviving pair joins a fixed context or joins a free window, so the correction is a signed one-free-block expression, not merely an asymptotic estimate. On the cyclic rotations of two distinct K-letter alphabets the Delta sum vanishes. Thus each nonnegative W is bounded by the corresponding beta, and beta<=K^2-1 because both cyclic alphabets possess an ascent, whose paired rotation has W0=0. This universal beta bound is sharp as a *budget*: take cyclic decreasing order on both alphabets, with the smallest E value below all G and every other E above all G; exactly the paired ascent has zero base weight. This does not assert attainment by a single W coefficient.

Q-T_W0 omits only boundary or near-start pairs, hence is O(n); its finite pattern expression has at most two free blocks. The A55 signed-growth reduction and exact linear positivity compiler (reviewed interface: rank-type paths realized by online insertion, nonnegative cycle weights, shortest potentials and integral costs as differences of integer full-path values) give the claimed finite residual linear system. The integer-output statement requires integral W and integer-valued F; rational inputs permit rational feasibility/output. This is consistent with the manuscript's explicit qualification, not an unrestricted integrality theorem.

Conversely, from any finite positive expression of max selected length D, a term with b free blocks has Omega(n^b) occurrences by independent block repetition using disjoint small rank intervals; nonnegativity and quadratic growth exclude b>2. Take r=max(2,D-2), K=max(2,D-1). Every two-free-block occurrence with interior starts, disjoint padded windows and adequate room gives a unique rank-type contribution to W. Exceptions have a start within a fixed boundary distance or two starts less than K apart and are O(n), as are the <=1-free-block terms. So T_W is a positive subcount, its residual is nonnegative and O(n), and T_W-T_W0=O(n) gives all dummy equations. Increasing r,K retains a subcount with only O(n) omissions, so monotonicity follows. This proves cofinality for **already positively representable** functions, not that every Mahonian input belongs to the class. No logical dependency on empirical catalogue coverage.

## 4. Evidence and limits

A62 §§1–4 exact blob `fc0b559122891751254c891ee356d6cc067b7a8b`, A51 threshold-switch proof `a2d8b7e434d43a3b2779011f4902d26f4917d549`: the previous 140 clipping successes transfer by Q_LR<=Qlong; the eight endpoint-gap failures are analytically covered by domination of the threshold-switched core, which the explicit nonnegative endpoint formula dominates. The issue's phrase “all 46 ... failures are covered” overstates the frozen manuscript: it guarantees eight and tests 46, not that all 46 pass. Author exact CI run [49448730980](https://github.com/FlareZ123/sniper/actions/runs/49448730980) completed successfully; its script asserts the eight, tests each of the 46, and prints the rest rather than asserting all 46. No repeated old catalogue search and no unsubstantiated all-46 verdict. The cofinal general hierarchy covers all known length-four positive laws at r=2,K=3 independently.

Independent [Python exact diagnostic](../sims/root_order_agent23.py), blob `3371036266c88adb721e510089dd68d059417ea0`: 408 shortest-distance checks using explicit rank-gap representatives and independent finite relaxations; 34,406 complete small-word/span comparisons, 2,128 strict differences, explicit strict witness; local PASS. Push-only [CI run 49475306443](https://github.com/FlareZ123/sniper/actions/runs/49475306443), exact head `b8bdd694fcf747918b1395a6d11f0349cff3e0e3`, queued at review. Proof is the chamber argument and exact telescope, not inference from finite tests. External priority and primary source-wide Q32/Q33 resolution not claimed; A55's full arbitrary-growth theorem is an explicit inherited dependency. No original-solution increment.
