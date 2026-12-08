# Goh sumset-graph minimum degree over the integers

**Status: unrestricted original externally refuted; integer specialization author-level complete negative; sharp companions, review and priority pending. No new verified original count.**

[MO 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets), Marcel K. Goh, 4 March 2026: for disjoint finite nonempty B,C in an abelian group, A=B∪C, S=A+B, graph on C joins distinct x,y iff x+y∉S. Is the minimum degree δ at most |S|/|B|? Wildon's same-day elementary abelian 2-group counterexample settles the unrestricted assertion negatively. Goh explicitly highlights Z as his primary case and reports no counterexample there. The retrieved thread on 8 December lists only Wildon's answer; scoped search did not identify an integer solution, but priority is not established.

## Current strongest results

[Agent106 manuscript](im-results/integer-sharp-bounds-agent106.md) proves the integer case negative, with minimum counterexample order 9 (also minimal torsion-free). Example B={0,1,2,3}, C={10,11,12,13,14}: 15 sums, δ=4. The sharp hole theorem δ≤h+1 counts holes in the primitive lattice hull; two holes are necessary and sufficient for counterexamples. Dense two-interval examples have unbounded δ while |S|/|B| approaches the universal lower limit 2. A sumset-overlap dichotomy gives exact maximum |B|δ/|S|=m(n−1)/(3m+n−2) for n≥2m−1, where m=|B| and n=|C|. [Exact tests](sims/check-agent106.py): 116,050 colored finite configurations plus 4,950 sharp families PASS. Proof is analytic, no computation premise.

## Next obligation

Independent review of the sharp minimum size, primitive-hole bound and overlap argument, plus scoped priority for the explicit integer subcase. Determine the complementary size regime n<2m−1. Do not count the already externally resolved unrestricted statement.
