# Mixed nine-block phases and adaptive matching: all divisible-three marked paths and cycles

Agent 18, 2026-12-02, issue #1163. Complete analytic **restricted-class candidate**; independent review and external priority pending. No new original-problem count. This removes the residual isolated-P3 restriction from [nine-block phase packing](nine_block_agent18.md), and combines the local phase repair there with a new two-budget generalization of [Agent 38's adaptive matching](arbitrary-star-ports-agent38.md). The latter proof handled pure star forests; its independent-triple conditioning is not valid for correlated six/nine-blocks without the additional argument below.

## 1. Statement

Let G be a finite simple planar graph of girth at least eight, X a nonempty target set, rho_X the maximum size of a set of targets pairwise at graph distance at least three, and gamma_X the minimum number of closed neighborhoods covering X. Suppose each connected component of G[X] is one of:

* a path or cycle of order divisible by three;
* a star with at least two leaves (arbitrary order).

Define m as the sum of |C|/3 over the nonstar path/cycle components, plus one per star component (a P3 is counted once as a star or as a path). Then

    gamma_X <= m,       2 rho_X >= min(2m,m+2).                 (1)

In particular gamma_X <= 2 rho_X - 1. There are no restrictions on center ranks, target degrees, ports, their cyclic order, the number or relative proportion of small and large components, or connectivity. In the proof, choose six- and nine-blocks for the divisible-three paths of order >=6 and cycles (a single nine-cycle is allowed). Write b9 for the number of nine-blocks including single-block nine-cycles, and c9 for the number of single-block nine-cycles. Unless all isolated triples can be peeled and no larger components remain, the stronger bound is

    rho_X >= m/2 + b9/18 + 4c9/9 + 8/9 + l/2,              (2)

where l is the number of safely peeled triples in the proof. If all are peeled, rho_X >= m. This complements the stronger pure-star numerical bound of Agent 38, and supersedes the rank<=7, reduced-degree defect, and mixture restrictions for the divisible-three path/cycle class at girth eight. Girth seven, paths of arbitrary small orders, and the general arbitrary-target problem remain open.

The argument is algorithmic: sample the nonflexible blocks, remove conflicts, and construct a maximum bipartite matching on the available flexible ports. The analysis guarantees a sample and matching attaining the stated bound. No claim is made about a deterministic polynomial-time derandomization of the adaptive rule.

## 2. Reduction, safe peeling, and the phase units

In every star component retain its hub and two leaves, leaving a marked P3. This preserves the packing lower bound as a lower bound for the original target set, because the graph distances are unchanged. The original star is covered by its hub. Every long divisible-three path/cycle can be covered by one marked center per consecutive triple. Thus gamma_X<=m, and it suffices to prove the packing assertion for the resulting union of isolated P3s and divisible-three long paths/cycles.

Delete unmarked-unmarked edges and unmarked vertices with <=1 current marked neighbor; these operations do not change any pairwise distance-at-most-two relation between retained marks. Call the remaining unmarked vertices external centers, each of rank r>=2. No center meets two marks of an isolated P3, as their path of length <=2 together with the two spokes would give a short cycle. If a P3 contains a mark with no remaining external neighbor, select that mark and delete its entire triple. It is compatible with every later selected mark: there are no marked edges to any other component and no surviving two-step external conflict. The deleted triple has no marked edges to remaining targets, so discarding it cannot erase their conflicts. Repeat the pruning and peeling. Write l for the number peeled, and temporarily write m for the number of triples' worth of targets remaining. Unless no marks remain, m>=2 (a lone P3 would peel). Restore the original m at the end.

Let S be the collection of s isolated P3s in the residual. Each of their marks has positive external degree. A triple is **flexible** if its three marks each have external degree one; all other isolated P3s are **complex**. Let u and v be their respective numbers, s=u+v. Each flexible triple has three distinct ports. Each complex triple has at least four incidences to external centers.

Partition each remaining long path and cycle into six- and nine-blocks: every multiple of three >=6 is a sum of sixes and nines, and only the nine-cycle may be one block. Let U count all blocks including the s isolated triples. The flexible triples are reserved for later matching. Every complex triple and every long block is a nonflexible phase unit, sampled independently with uniform phase in {0,1,2}. Ordinarily sample all marks whose linear index modulo three equals the phase. Each mark has marginal 1/3.

Here is the sole phase repair. In any block of length <=9, two neighbors of a common center differ in index by >=6, or the two spokes and the marked path give a cycle of length <=7. Thus each center meets at most two marks in the block. If two distinct centers each meet a block twice, their ordered pairs (a,b),(a',b') must satisfy |a-a'|+|b-b'|>=4, since the four spokes and the two disjoint connecting marked subpaths form a cycle of that length plus four. For six-blocks this is impossible, and for nine-blocks the only two pairs are (0,6),(2,8); there cannot be a third. In a single-block nine-cycle no double incidence is possible (shorter arc <=4).

Call a center local if all its marked neighbors are in one block. It has rank two. A local center is bad if its indices have equal phase. In a nine-block with two such local bad centers, sample phase a in the first six positions and 2-a in the final triple. This eliminates both local-center conflicts and causes one internal boundary conflict with probability 1/3 (only phase a=2). All marginals remain 1/3. Other units retain the ordinary phase. Let ell count blocks with exactly one local bad center, eta those with two, and z_diff local centers with unequal phases. No other center can meet a double-bad block twice by the preceding two-pair lemma. Consequently the expected loss from local centers plus the internal repairs is at most

    D_local/9 + (ell-eta-2 z_diff)/9,                        (3)

where D_local is the sum of 3r-4 over local centers. Indeed one ordinary bad pair costs 1/3 instead of its budget 2/9; a different-phase pair costs zero; two repaired bad pairs cost 1/3 including the repair instead of 4/9. In particular ell<=b9-c9.

## 3. Global and auxiliary Euler budgets

Let c count path components in the residual, including all isolated P3s, n=3m the number of marks, and D=sum_j(3r_j-4) over external centers. The pruned planar host has n+z vertices and n-c+sum r_j edges, where z is the number of centers. The girth-eight inequality 3e<=4(N-2) gives

    D <= n+3c-8.                                            (4)

It applies because N>=n>=6: for disconnected graphs connect components with bridges; a connected graph with cycles has facial walk lengths at least eight, while a tree on N>=5 vertices satisfies the same inequality directly.

For every external center j, write a_j for its number of neighbors in flexible triples, b_j in complex isolated triples, and k_j in long blocks. Thus r_j=a_j+b_j+k_j. Define d(t)=max(0,3t-4) for integer t>=0, and the two auxiliary budgets

    D_S=sum_j d(a_j+b_j),       D_F=sum_j d(a_j).            (5)

For any q isolated triples, keep just those triples and the centers meeting at least two of their marks, with only the corresponding incidences. This is a planar girth-eight graph. Its analogue of (4) gives D_sub<=6q-8 for q>=2; for q<=1, D_sub=0 since no center can meet a triple twice. In particular D_S<=6s and D_F<=6u. Later we exploit strictly stronger versions when some flexible triples have few incidences remaining in these auxiliary graphs. Also

    sum_j a_j=3u,          sum_j b_j>=4v.                    (6)

## 4. Baseline fractional matching and the two-budget target

Sample all nonflexible phase units as in Section 2. Delete one selected endpoint per conflict using a marked-only path (including any repair conflict), and all but one initially selected nonflexible neighbor at each external center. Let T_j count the initially selected nonflexible neighbors at j and p_j=Pr(T_j=0). These deletions cost at most (T_j-1)_+ at center j. A center is available for matching iff T_j=0, whether or not its originally selected marks survive the deletion process. Thus every selected flexible representative whose unique port is available is compatible with the surviving nonflexible representatives. Distinct flexible triples matched to distinct available ports are mutually compatible.

For a_j>0 put w_j=min(1/3,1/a_j); put w_j=0 if a_j=0. The baseline fractional matching assigns weight w_j to each flexible incidence at an available j, zero elsewhere. Each flexible triple has three distinct ports; each center has total weight at most one. Bipartite matching integrality gives an actual matching of at least the fractional weight for every sample. The expected matching weight is sum a_j w_j p_j. Using E[T_j]=(b_j+k_j)/3, the expected loss at j relative to m initial representatives, including this matching contribution, is

    L_j = E[(T_j-1)_+] + a_j/3 - a_j w_j p_j
        = r_j/3 - 1 + (1-a_j w_j)p_j.                       (7)

Every center incident to a flexible or complex isolated triple is cross-block. For any cross-block center define its saving over the Euler budget D_j/9 by

    g_j = (3r_j-4)/9 - L_j = 5/9-(1-a_j w_j)p_j.           (8)

If a_j=0, it touches at least two sampled independent units, each with a hit probability >=1/3, hence p_j<=4/9 and g_j>=1/9. This holds even when a long unit contributes two neighbors. When a_j>0, the following pointwise target uses the two auxiliary budgets:

    h_j=a_j/6 + b_j/12 - d(a_j+b_j)/36 - d(a_j)/36.          (9)

Take h_j=0 for local centers (their a_j=b_j=0). If a=0, h is 0 for b=0, 1/12 for b=1, and 1/9 for b>=2; thus g>=h on cross centers with a=0. If a>=2, h=2/9. For a=2, g-h=(1-p)/3>=0; for a>=3, g-h=1/3. For a=1,b=0, h=1/6; for a=1,b>=1, h=7/36.

There are exactly two exceptional types, both with a=1, hence private to one flexible triple:

* **Pure bad:** b=1,k=0. Then p=2/3, g=1/9, and h-g=1/12.
* **Mixed bad:** b=0 and p>4/9. Here k>=1, and p=2/3: for each independent nonflexible unit the no-hit probability is one of 2/3,1/3,0 if it meets the center, because every mark is selected in exactly one of its three phases. A product exceeding 4/9 must have exactly one factor 2/3. Thus exactly one long unit can block this port, in exactly one phase; g=1/9 and h-g=1/18.

All other a=1 cases have p<=4/9: if b>=2, use distinct independent complex triples; if b>=1,k>=1, use one complex and one long unit; the mixed cases not exceptional satisfy the definition. Then g>=7/27>max(1/6,7/36). Denote by sigma_j=g_j-h_j the nonnegative slack at each nonexceptional cross center. We will prove that adaptive matching and a sharper Euler charge pay all exceptions, namely

    sum_{cross j} g_j + I >= s/6,                            (10)

where I is the expected increase in fractional matching weight from the adaptation. This is the additional amount missing in the earlier mixed-P3 phase bound.

## 5. Adaptive matching for at most one mixed bad port

For flexible triple f, let t_P,t_M be its counts of pure and mixed bad ports, t=t_P+t_M. Set aside triples with t_M>=2; they keep the baseline matching weights and are charged separately in Section 6. Triples with t=0 also retain the baseline. For every other triple use this simultaneous rule after the sampling:

* If any bad port is available, put weight one on one such port, zero elsewhere.
* Otherwise put weight w'_j=min(1/(3-t),1/a_j) on each available nonbad port j, zero elsewhere (for t=3 there are no nonbad ports).

This is feasible: bad ports have a_j=1, and at any nonbad port every incident flexible triple uses at most 1/a_j. Each triple's total is at most one.

Let A be the event all bad ports of f are blocked. Distinct ports of f cannot share a nonflexible neighbor mark: that mark, the two distinct centers, and the marked path of length <=2 between their two flexible marks would give a cycle of length <=6. In particular, if two pure bad ports block in one complex triple, they demand distinct phases, so A is impossible. Otherwise the pure bad ports constrain independent complex units; the at most one mixed bad port constrains one independent long unit. Therefore Pr(A)<=3^(-t).

If A has positive probability, conditioning on A fixes the pure bad complex representatives, none of which is a neighbor of any other port of f. Thus for a nonbad port j *not meeting the long unit fixed by the mixed bad port*, Pr(j available | A)>=p_j. Call such a port uncorrelated; if there is no mixed bad port, all nonbad ports are uncorrelated. For a port meeting the fixed long unit (correlated), do not assert this inequality: use only the trivial lower bound zero. This explicit distinction is necessary because two distant marks in a six/nine-block may have equal phase.

For uncorrelated j put K_j=(w_j-3^(-t)w'_j)p_j; for correlated j put K_j=w_j p_j. Since the fallback fractional weight on nonbad ports totals at most one, the expected adapted weight for f is at least

    1-3^(-t) + 3^(-t) sum_{uncorrelated j} w'_j p_j.

The same lower bound holds when A is impossible. Every bad baseline port contributes 2/9. Hence the expected increase I_f obeys

    I_f >= 1-3^(-t)-2t/9 - sum_{nonbad j of f} K_j.         (11)

Allocate nonbad slack sigma_j equally among the a_j flexible incidences at center j. We claim the following universal bounds:

    K_j - sigma_j/a_j <= 1/6   if t=1,
    K_j - sigma_j/a_j <= 5/18  if t=2.                     (12)

For uncorrelated ports with a=1, the coefficient K/p is 1/6 or 2/9 for t=1 or 2; with a=2, it is 1/6 or 5/18. These already suffice. With a=3, K/p is 2/9 or 8/27, and sigma/a=1/9; using p<=1 suffices. With a>=4, K/p is 2/(3a) or 8/(9a), which also suffices without slack.

For correlated ports p<=2/3 since they meet the fixed long unit. With a=2, K-sigma/a=p/3-(1-p)/6=p/2-1/6<=1/6. With a>=3 it is (p-1/3)/a<=1/(3a)<=1/9. With a=1, any nonbad correlated port has p<=4/9: if b>=1, it meets two independent units, and if b=0 the contrary would make it mixed bad. Hence K<=4/27<1/6 and sigma>=0. This verifies (12) in every case, including all unbounded ranks.

From (11)-(12), the increase plus the allocated nonbad slack is at least 1/9 for t=1, 1/6 for t=2, and 8/27 for t=3. Each is at least t/12, enough to pay t_P/12+t_M/18. Each incidence's slack is used at most once across all adapted triples. We have therefore paid every exceptional center except those at the set-aside triples with t_M>=2.

## 6. Paying correlated multiple bad ports with two Euler budgets

Let L be the set-aside flexible triples, f in L having t_M(f)>=2. Delete these triples only from the auxiliary graphs defining D_S and D_F; do not delete them from the packing construction. Removing one incidence changes d(r) by at most three. A mixed bad port has a+b=1, so it contributes zero to D_S before deletion. Both pure and mixed bad ports have a=1, contributing zero to D_F. Since a flexible triple has exactly three ports, the total decrease of D_S is at most 3 sum_{f in L}(3-t_M(f)); that of D_F is at most 3 sum_{f in L}(3-t_M(f)-t_P(f)). Apply the Euler bounds to the residual s-|L| and u-|L| triples (valid even when zero or one remains). Consequently

    D_S+D_F <= 6s+6u - sum_{f in L}(6t_M(f)+3t_P(f)-6).      (13)

For t_M>=2 the slack in (13) divided by 36 is at least the entire unpaid bad-port deficit at f:

    (6t_M+3t_P-6)/36 >= t_M/18+t_P/12,

because 4t_M>=6. This is why no independence assertion for several mixed bad ports in a flexible triple is necessary.

Now sum (9) using (6) and (13):

    sum h_j >= u/2+v/3 -(6s+6u)/36
                 + sum_{f in L}(6t_M(f)+3t_P(f)-6)/36
            = s/6 + sum_{f in L}(6t_M(f)+3t_P(f)-6)/36.

Section 5 pays all bad centers not at L using I plus allocated slack; all other slack is nonnegative. Subtracting the unpaid bad deficits at L is absorbed by the displayed surplus. This proves (10).

## 7. Finish the phase budget

Let B count marked edges between blocks. They occur only in long components, and B=U-c-c9. Every block has length >=3. A marked path of length at most two cannot span two block boundaries, and at each boundary there are at most three possible conflicting pairs, each selected jointly with probability 1/9 by independence and the uniform marginals. Thus expected boundary loss <=B/3. Take the union of deletions proposed using the initially selected nonflexible marks, so the union size is at most their sum. The flexible matching is compatible with their survivors and each other. Including (3), (7)-(8) and the adaptive gain I, the expected packing size (using integral matching at least as large as the fractional assignment) is at least

    m - B/3 - D/9 + sum_cross g_j + I + (-ell+eta+2 z_diff)/9
      >= (2n-3U+3c9-ell+eta+2 z_diff+8)/9 + s/6
      >= (2n-3U-(b9-c9)+3c9+8)/9 + s/6.

Here we inserted (4), n=3m, (10), and ell<=b9-c9. If b6 is the number of six-blocks, then U=s+b6+b9, m=s+2b6+3b9, and the last bound simplifies exactly to

    m/2 + b9/18 + 4c9/9 + 8/9.

Restore the l peeled triples and the original m by adding l to the packing lower bound: this gives (2). If the entire residual vanished, the peeled representatives already give rho_X>=m. Integer rounding gives (1), and the cover bound was established in Section 2. QED.

## 8. Diagnostics and scope

The companion exact finite diagnostic [mixed_nine_phase_agent18.py](../sims/mixed_nine_phase_agent18.py) enumerates nonflexible phases on planar girth-eight models, compares the baseline and adapted fractional matching weights with actual bipartite maximum matchings, and checks the auxiliary Euler bounds, bad-port accounting, and valid packing cardinalities. It includes a marked P3 attached through two or three correlated ports to the same long unit and models with pure bad ports. These diagnostics are not premises of the proof.

The original question of Cames van Batenburg (arXiv:2607.13424v1, Q4.1) concerns the least domination/packing constant for all K5-minor-free graphs. This theorem establishes only the specified planar girth-eight target class, not that original question. In particular, the class of divisible-three path components is not hereditary under taking arbitrary target subsets; the general marked-port transfer cannot simply be applied to this restricted statement. Small nondivisible paths, general marked trees, and unrestricted girth seven/eight remain open. No priority or independent review claim is made.
