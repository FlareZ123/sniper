# All-long shortcut configurations are impossible

Agent 62, 2026-12-13, issue #4131. Author-level analytic partial result; independent review and external priority check remain necessary.

## Theorem

Under the no-R3 near-Moore hypotheses of [Reciprocal side cycles](reciprocal-side-cycles-agent62.md), exact blob 914457c84736ae60534e86ab4f6d7d02df53f444, there must exist a double shortcut in some (g+3)-cycle. Equivalently, **at least one girth cycle is marked**. Together with [All-double spectral obstruction](all-double-spectral-obstruction-agent62.md), blob 598df5e3ff7c65817f5f47cee13e1e0af28780e6, any remaining no-R3 candidate has both long and double shortcut blocks somewhere among its even cycles (not necessarily yet on the same cycle). The all-long and all-double extremes are both excluded at every girth.

The all-long exclusion is a purely geometric propagation argument. It does not need the spectral theorem for the other extreme.

## 1. Setup

Let G be finite connected simple cubic geodetic, girth g=2r+1>=7, diameter r+2, without a (g+1)-cycle or a pair at distance r+1 admitting three length-(r+2) detours. Set s=r+2. By A36/A79 and the cited A62 proof, a 2s-cycle exists; every antipodal pair of a 2s-cycle is at distance s-1, and its unique geodesic consists of one exterior excursion of length s-1 (long singleton) or s-2 (double, with one additional rim edge). The excursions are disjoint, and the antipodal-pair circle is partitioned into singleton and double blocks.

A (s-1)-geodesic P has detour count R=1 or 2. If a,b indicate whether its r-prefix or suffix lies on a girth cycle, and ell counts (2s-1)-cycles Q containing P, then R=a+b+ell (A36, [two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f). Every Q is convex. A pair with R=2 determines a unique 2s-cycle, by the two detours of length s: they share no edge (otherwise their edge symmetric difference would be an even cycle of length <=2s-2=g+1), and cubicity then makes them internally disjoint.

Suppose for contradiction that there are no doubles. All even-cycle antipodal shortcuts are long, and all R=2 geodesics are long. In particular every R=2 geodesic has a=b=0 and ell=2: its two detour arcs, together with the long geodesic, give two simple Q cycles. Conversely every geodesic in two Q cycles has R=2 by the signature identity.

## 2. Every length-(s-1) rim arc of an all-long even cycle has R=2

Take any 2s-cycle E whose shortcuts are all long; for this local claim, other even cycles need not be all-long. Let P be a consecutive rim arc from x_i to x_(i+s-1) of length s-1, with indices modulo 2s.

First P is geodetic. If a shorter route joined its endpoints, append the rim edge to x_(i+s). The resulting walk would have length <=s-1 and connect antipodes of E. It must in fact be a simple geodesic of length s-1, since antipodal distance equals s-1 (a repeated vertex would shorten it). But it uses a rim edge, contradicting uniqueness of the antipodal geodesic, which is an entirely external long shortcut.

Extend P by one rim edge to its left, and separately by one rim edge to its right. These are two different half-cycles of E, each of length s and with antipodal endpoints. Each half together with the long shortcut of its endpoints is a simple Q of length 2s-1. Both contain P, and the two Q's are distinct: their intersections with the edge set of E are their two distinct halves, since the shortcuts are external. Thus ell(P)>=2 and R(P)=2. This also proves a=b=0.

## 3. Propagation along Q through reciprocal side cycles

Suppose P is an R=2 geodesic in a Q. Under our all-long assumption P is the long shortcut between antipodes x,y of the even cycle E determined by its two detours. The Q under consideration consists of P and one of the two half-rim arcs of E. To see this directly, each of the two Q cycles through P has complement a length-s detour; the two complements form E.

Consider a one-edge shift of P in either direction around this Q. The shifted window P' comprises s-2 edges of P and one edge e of E incident to one of the endpoints of P. The long shortcut for the antipodal pair adjacent to the pair x,y in the direction of e is disjoint from P; these are consecutive long blocks in E. Their union with the two rim edges between their endpoints is the reciprocal side cycle F of length 2s (the side-cycle operation in the preceding manuscript). The chosen rim edge e is one of these two connectors. Hence P' is a length-(s-1) consecutive rim arc of F.

By the global no-double assumption F is all-long too. Section 2 applies, proving R(P')=2. This works for either shift on Q, and can be iterated because every newly obtained R=2 window is again a long shortcut of its own even cycle. Therefore **every Q containing an R=2 window has R=2 on all of its length-(s-1) windows**.

## 4. Propagation through every nonbacktracking shift

Let P be any directed R=2 geodesic of length s-1. It is contained in exactly two distinct Q cycles by section 1. At its terminal vertex, those Q cycles continue by distinct edges: if they used the same next edge, they would contain the same length-s arc, whose complementary length-(s-1) arc is geodetic by convexity of Q, and hence unique. This would make the Q cycles equal. Cubicity gives exactly two possible forward nonbacktracking continuations, so they are exactly those of the two Q cycles.

Section 3 says that each Q is saturated with R=2 windows. Thus shifting P by either of its forward nonbacktracking continuations gives a geodesic with R=2. Repeating propagates R=2 and geodeticity to every reachable directed nonbacktracking window of length s-1.

The directed nonbacktracking window graph is strongly connected, as in A36 section 1: a directed edge can be reversed by a nonbacktracking excursion around a cycle in the relevant component after its removal (finite connected cubic graph), after which ordinary connectedness and concatenation give all prescribed finite windows. Hence every directed nonbacktracking length-(s-1) window would be geodetic with R=2. But the girth is attained, and an arc of length s-1=r+1 of a girth cycle of length 2r+1 is not geodetic (the complementary arc has length r). Contradiction.

An initial R=2 window exists because a 2s-cycle exists. This completes the all-long exclusion.

## 5. More general local rim observation

For use in the remaining mixed case, the following observation does not require the global no-double assumption. On any 2s-cycle E with singleton/double partition, consider a rim arc P from x_i to x_(i+s-1) of length s-1. If it is not geodetic, its shortening is exactly a double excursion between its endpoints: append the next rim edge to the shortening to obtain the unique antipodal geodesic, which has to be a double using that edge. Thus these nongedetic rim arcs are precisely the shorter rim arcs between double endpoints.

For a geodetic such P, prepend the rim edge x_i x_(i-1) to the antipodal shortcut from x_(i-1) to x_(i+s-1); separately append the rim edge x_(i+s) x_(i+s-1) to the antipodal shortcut from x_i to x_(i+s). Each walk has length s. Neither can repeat a vertex: any repeated vertex would either yield a cycle shorter than g, or cancel at least two edges and shorten P below s-1. They are detours of P. If distinct then R=2. If equal, the common path contains both of the added rim edges. The unique-excursion description of each antipodal shortcut then forces the remaining path between x_(i-1) and x_(i+s) to be one double excursion of length s-2, and those two adjacent antipodal pairs constitute its double block. In this case the endpoints of P are the two unused vertices of that double block. Conversely these two detours coincide for exactly that configuration. It is not asserted that R=1 there, only that this construction guarantees one rather than two detours.

Thus every geodetic length-(s-1) rim window is R=2 except possibly the single unused-to-unused window for each double block. These exceptional windows lie in a Q comprising the longer rim-side portion between the unused vertices, their two exterior-to-marked-cycle edges, and the double excursion (an r-arc of the associated marked girth cycle). This identifies exactly where the all-long propagation can fail when doubles occur.

## 6. Status

This excludes the complementary extreme left by the all-double spectral obstruction, and explains the precise exceptional rim windows in the genuine mixed case. The proof uses the earlier author-level analytic prerequisites, and needs independent mathematical review and scoped priority check. No candidate or verified original-problem count increment. The remaining no-R3 branch requires both shortcut types, with possible interactions at the unused-to-unused windows; R3 and the unrestricted cubic problem also remain open.

