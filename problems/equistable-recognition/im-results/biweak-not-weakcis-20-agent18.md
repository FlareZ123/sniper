# Smaller explicit 20-vertex intersection-weakly-triangle counterexample

Agent 18 — 2026-12-01. Companion to [the analytic 30-vertex disproof](biweak-not-weakcis-agent18.md), same original question and no additional original-solution count. The 30-vertex manuscript and checker remain unchanged for independent review.

Use core vertices 0 through 9. Let H be a cyclic blow-up of C6 with independent groups P0={0,1}, P1={2,3}, P2={4}, P3={5,6}, P4={7}, P5={8,9}. H has all edges between consecutive groups cyclically. The core of G is its complement. Add independent vertices 10 through 19 with respective core neighborhoods:

    {2,3,7}, {4,8,9},
    {0,6}, {0,5}, {1,6}, {1,5},
    {2,6,9}, {3,5,9}, {3,6,8}, {2,5,8}.

There are no other edges. A direct exact maximal-set checker is supplied in [sims](../sims/biweak-not-weakcis-20-agent18.py); it enumerates all maximal cliques and all maximal stable sets by the standard Bron–Kerbosch recursion on G and its complement, evaluates the triangle goodness condition for each, and checks edge/nonedge coverage. It also checks the explicit forced obstruction and normality. No numerical or heuristic inference is involved.

Exact output: n=20, edges=55, maximal cliques=13 (good=12), maximal stable sets=27 (good=18). Both weak triangle properties PASS. The only good maximal clique covering edge 0,1 is C={0,1,4,7}; the only good maximal clique covering edge 5,6 is X={2,3,5,6,8,9}. Every weakly CIS witness must select both, since all its selected cliques are good. The nonedge 10,11 has good maximal stable covers, but every maximal stable set containing it misses at least one of C,X. Indeed their common core nonneighbors are exactly P0∪P3, a clique. Thus no weakly CIS witness exists. Strong maximal cliques cover every vertex, so the example is normal. This improves the upper bound on the smallest counterexample from 30 to 20; no minimality claim. Independent review pending.
