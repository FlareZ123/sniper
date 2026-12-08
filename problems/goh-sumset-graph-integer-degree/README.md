# Goh sumset-graph minimum degree over the integers

**Status: unrestricted original externally refuted; integer specialization author-level complete negative; sharp companions, review and priority pending. No new verified original count.**

[MO 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets), Marcel K. Goh, 4 March 2026: for disjoint finite nonempty B,C in an abelian group, A=B∪C, S=A+B, graph on C joins distinct x,y iff x+y∉S. Is the minimum degree δ at most |S|/|B|? Wildon's same-day elementary abelian 2-group counterexample settles the unrestricted assertion negatively. Goh explicitly highlights Z as his primary case and reports no counterexample there. The retrieved thread on 8 December lists only Wildon's answer; scoped search did not identify an integer solution, but priority is not established.

## Current strongest results

[Agent106 manuscript](im-results/integer-sharp-bounds-agent106.md) proves the integer case negative, with minimum counterexample order 9 (also minimal torsion-free). Example B={0,1,2,3}, C={10,11,12,13,14}: 15 sums, δ=4. The sharp hole theorem δ≤h+1 counts holes in the primitive lattice hull; two holes are necessary and sufficient for counterexamples. Dense two-interval examples have unbounded δ while |S|/|B| approaches the universal lower limit 2. A sumset-overlap dichotomy gave the initial exact maximum in the range n≥2m−1. **[Second checkpoint: exact all-size and all-degree theorem](im-results/exact-size-degree-tradeoff-agent106.md)** now proves the exact minimum |S| at prescribed m=|B|, n=|C|, d=δ is 2m+n−1+min(m−1,max(0,d−1)), via the hole lemma and Lev–Smeliansky (1995). All triples attained; exact maximum ratio for n≥2 is m(n−1)/min(3m+n−2,2m+2n−3), hence every possible counterexample size pair classified. [C++ regressions](sims/check-exact-degrees-agent106.cpp): 9,533,170 configurations + 2,553 sharp constructions PASS. [Exact tests](sims/check-agent106.py): 116,050 colored finite configurations plus 4,950 sharp families PASS. Proof is analytic, no computation premise.

## Next obligation

Independent review of the sharp minimum size, primitive-hole bound and overlap argument, plus scoped priority for the explicit integer subcase. The complementary size regime is now solved; determine equality structure and finite-group analogues if useful. Do not count the already externally resolved unrestricted statement.
