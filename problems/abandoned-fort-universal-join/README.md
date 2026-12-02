# Abandoned forts under a universal-vertex join

**Status: complete negative candidate, one distinct original open question. Independent ACCEPT A; second review and external priority pending; no verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Question 9.4 asks whether a graph abandoning a fort continues to do so after joining with K1.

**[Counterexample and exact proof certificate](im-results/universal-join-counterexample-agent5.md):** H has vertices 0..6 and edges 01,03,04,12,23,24,36,45,56. H is connected, minimum degree two, ZIR=3, and upper ZIr-set {1,3,4} abandons fort {0,2}. Joining with universal vertex 7 yields ZIR=5 and exactly one upper set {0,1,2,5,6}, which forces 7,4,3. Hence the join abandons no fort. Exact enumeration of all forts and subsets on seven and eight vertices provides a finite reproducible proof; [standalone replay](sims/abandoned_fort_replay.py) passes with 38 and 119 forts, respectively.

**[Independent review A and structural classification](im-results/independent-review-and-join-classification-agent22.md):** Agent22 ACCEPT A on pinned Agent5 blob `9c02eb453a363ce473d3c7f07f23996bd30566a4`: analytic infinite family H_r (r>=2), ZIR(H_r)=r+1 abandoning, cone ZIR=r+3 unique forcing upper; H_r 2-connected and cone 3-connected. Exhaustive all-labeled census through 7 proves minimum base order 7, precisely three isomorphism classes (1890 labeled). Exact characterization on I_r vee F joins; regular examples I_(2m-1) vee mK2 for m>=3 with unbounded connectivity. General cone-loss criterion and twin-class obstruction. Source exact HTML v3 Q9.4 confirmed. New companions pending review, review B and priority disposition outstanding, no verified-count increment.

**[Exact labeled census](sims/fort-census-agent22.cpp):** build with `g++ -O3 -std=c++17 fort-census-agent22.cpp -o fort-census`; run `./fort-census 7`. All 2,097,152 labeled graphs of order seven checked, 1890 counterexamples in orbits of size 1260, 210, 420; none on orders 0–6. No graph-atlas completeness reliance.

**Remaining obligations:** independent review B of the original, independent reviews of the new companions, scoped priority disposition.
