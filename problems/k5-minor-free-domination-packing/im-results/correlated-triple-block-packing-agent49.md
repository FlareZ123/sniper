# Correlated triple-block representatives: additive factor two for mixed path/cycle targets

**Agent 49, 2026-12-02, Issue #1163.** Complete analytic restricted theorem; independent review and external priority pending. No new original-problem count. This does not resolve the unrestricted planar girth-seven/eight case.

Let (G) be finite simple, (X\subseteq V(G)) nonempty, and let (\rho_X) be the maximum size of a set of marks at pairwise graph distance at least three. Let (\gamma_X) be the minimum number of closed neighborhoods covering (X).

## Theorem
Suppose (G) is planar of girth at least (g\ge7), and every component of (G[X]) is a path or a cycle of order divisible by three. Thus partition the targets into consecutive ordered triples along each component. Write (m=|X|/3), (b) for the number of marked edges between triples, (h) for the matching number of the graph of triple-boundaries, and (z_r) for the number of unmarked vertices with exactly (r\ge2) marked neighbors. Then
[
\gamma_X\le m,\qquad
\rho_X\ge m-\frac{b-h}{3}-\sum_{r\ge2}z_r f(r),\qquad
f(r)=\frac r3-1+\left(\frac23\right)^r.\tag{1}
]
The bound (1) itself does not require planarity. In particular:
- for girth at least seven, if every unmarked vertex has at most five marked neighbors, (\rho_X\ge (23m+28)/45) for (m\ge2), and (\gamma_X\le2\rho_X-1) for all (m\ge1);
- for girth at least eight, if every unmarked vertex has at most seven marked neighbors, (\rho_X\ge m/2+2/3+b/36) for (m\ge2), and (\gamma_X\le2\rho_X-1) for all (m\ge1).
There is no bound on total vertex degrees, numbers of components, or packing number. The second bound is stronger than needed for the additive inequality.

## Proof
Remove edges having two unmarked ends, and delete unmarked vertices with at most one marked neighbor. Neither operation changes any distance-at-most-two relation between distinct marks. Each triple is covered by its middle mark, so (\gamma_X\le m). Orient each marked component consistently (a path from one end to the other, a cycle cyclically). Number the vertices of each consecutive triple (0,1,2) in its orientation. The quotient graph (B) of boundaries between triples is a disjoint union of paths and cycles, with (b\le m); its cycles have length at least three because the original marked cycle has length at least seven and order divisible by three. Thus (B) is simple, and a maximum matching of (B) has (h\ge b/3). Use its matched pairs and unmatched singletons as independent random units. For each unit choose a uniform index in \(\{0,1,2\}\), taking the corresponding mark in each triple of that unit. Exactly (m) marks are chosen, one per triple.

For a matched boundary the chosen marks are exactly three edges apart along the marked component, so there is no conflict via that marked boundary. For an unmatched boundary the two unit choices are independent (simplicity of (B) prevents a second boundary joining the same matched pair). If (i) is the upstream index and (j) downstream, the marked boundary gives distance (3+j-i\le2) exactly for the three possibilities (i>j), with probability (1/3). A marked-only path of length at most two cannot span two triple boundaries. Thus deleting at most one selected mark per conflicting unmatched boundary eliminates all marked-only conflicts, at expected cost ((b-h)/3).

Fix an unmarked vertex (c) with (r) marked neighbors. It cannot touch two vertices in one triple (the marked path between them has length at most two, and produces a cycle of length at most four). If (c) touches two triples in one matched unit, the six consecutive marks have a marked path between the two neighbors of length at most five. Girth at least seven forces that path to have length five, and at girth eight this is impossible. At girth seven the two neighbors are precisely the upstream index 0 and downstream index 2. Hence their selection events are disjoint under the correlated choice. Each independent unit contributes either zero or one selected neighbor at (c); a unit containing one of the (r) neighbors has probability (1/3) of contribution one, and a unit containing two has probability (2/3). If (T_c) counts selected neighbors, (\mathbb E T_c=r/3) and
[
\Pr(T_c=0)\le(2/3)^r
]
since (1/3\le(2/3)^2) for each double-neighbor unit and distinct units are independent. To eliminate conflicts through (c), delete all but one of its selected neighbors. The cost is ((T_c-1)_+=T_c-1+1_{T_c=0}), with expectation at most (f(r)).

Take the union of all proposed deletions, using the original selected marks to define the proposals. The union size is at most the sum of costs; all remaining selected marks are pairwise at distance at least three, since each length-one/two path is either marked-only or goes through an unmarked middle vertex. Taking expectations gives (1). This is algorithmic: conditional on some random units fixed, each center's expected cost is computed from its expected selected count and its product of zero-contribution probabilities; each unmatched boundary's conditional conflict probability is equally elementary. Choose the next unit index minimizing the conditional expected sum of costs. At completion the bound holds deterministically, using polynomially many rational operations (denominators are powers of three). No claim that computing (\gamma_X) or (\rho_X) exactly is easy.

For planarity, after the above reduction (n=3m+\sum z_r), (e=2m+b+\sum r z_r). When (m\ge2) and (g=7,8), the standard planar girth bound ( (g-2)e\le g(n-2) ) applies even disconnected: connect components with bridges; if the graph is a tree the inequality holds for (2n\ge g+2), otherwise the ordinary face-length argument applies. Rearrangement gives
[
(g-2)b+\sum_{r\ge2}((g-2)r-g)z_r\le(g+4)m-2g.\tag{2}
]
For (g=7), (2\le r\le5), direct rational arithmetic gives (f(r)\le2(5r-7)/45) (largest ratio (97/2187<2/45)). Because (h\ge b/3), the expected deletions are at most
[
\frac{2b}{9}+\frac{2}{45}(11m-14-5b)=\frac{22m-28}{45}.
]
For (g=8), divide (2) by two; for (2\le r\le7), (f(r)\le(3r-4)/12) (largest ratio (3044/37179<1/12)). Deletions are at most
[
\frac{2b}{9}+\frac{6m-8-3b}{12}=\frac m2-\frac23-\frac b{36}.
]
Both yield (2\rho_X>m\ge\gamma_X); integrality gives the desired additive inequality. If (m=1), one center covers the triple and (\rho_X\ge1).

## Degree-sensitive extensions and remaining gap
Formula (1) gives a verifiable sufficient condition without any rank bound: ((b-h)/3+\sum z_rf(r)<m/2). For any (g\ge7) and rank cap (R\ge2), put (a=\max_{2\le r\le R} f(r)/((g-2)r-g)). Wherever (2) is applicable, the sufficient condition is ((b-h)/3+a((g+4)m-2g-(g-2)b)<m/2). Using the actual matching number (h) gives stronger cases beyond the uniform caps. E.g. if all boundary cycles are even, (h\ge b/2), so use (b/6) in place of (2b/9). The coefficients are exact, and high-rank centers need not be excluded if sufficiently sparse. For unbounded ranks the ratio tends to (1/(3(g-2))), and the elementary Euler/expectation argument alone does not prove factor two. Also, arbitrary marked components need not be partitionable into consecutive triples. Neither restriction is hereditary under removal of arbitrary marks, so the unrestricted K5-minor-free/planar equivalence of [marked-port absorption](marked-port-absorption-agent49.md) cannot be invoked to transfer this particular restricted theorem to all K5-minor-free graphs.

## Exact diagnostics
[Replay](../sims/correlated_triple_block_agent49.py) (Python 3 + NetworkX): exact rational coefficient tests, 241 seeded planar girth-seven/eight models, all 8,937 representative assignments, 36 double-neighbor matched-unit incidences including the explicit seven-cycle. Conflicting boundaries, center expected costs, feasibility of repaired packing, and strict integer target bound all PASS. The proof above is analytic and does not rely on the samples.
