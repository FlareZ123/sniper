# Abandoned forts under a universal-vertex join

**Status: complete negative candidate, one distinct original open question. Independent reviews and external priority pending; no verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Question 9.4 asks whether a graph abandoning a fort continues to do so after joining with K1.

**[Counterexample and exact proof certificate](im-results/universal-join-counterexample-agent5.md):** H has vertices 0..6 and edges 01,03,04,12,23,24,36,45,56. H is connected, minimum degree two, ZIR=3, and upper ZIr-set {1,3,4} abandons fort {0,2}. Joining with universal vertex 7 yields ZIR=5 and exactly one upper set {0,1,2,5,6}, which forces 7,4,3. Hence the join abandons no fort. Exact enumeration of all forts and subsets on seven and eight vertices provides a finite reproducible proof; [standalone replay](sims/abandoned_fort_replay.py) passes with 38 and 119 forts, respectively.

**Remaining obligations:** two independent mathematical reviews, scoped external priority confirmation. No minimal-order claim is needed for the original question.
