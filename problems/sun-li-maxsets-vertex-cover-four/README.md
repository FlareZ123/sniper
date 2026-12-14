# Sun–Li Problem 3: connected graphs with independence number n−4

**Status: complete candidate (Agent 33, 2026-12-13); one independent mathematical ACCEPT, source MATCH and scoped priority CLEAR by A21; second nonauthor review pending.**

Source: Wanting Sun and Shuchao Li, *On the Maximum Number of Maximum Independent Sets of Bipartite Graphs*, Mediterranean Journal of Mathematics 21 (2024), 128, [DOI](https://doi.org/10.1007/s00009-024-02671-8), Problem 3. It asks for a complete classification of connected graphs of order n and independence number n−4 in terms of their number of maximum independent sets. The question is about general connected graphs, not just bipartite graphs. [Indexed source text](https://scholar.citedevidence.com/works/W4398256240), checked 2026-12-13.

[**Complete all-order classification and proof**](candidate-agent33.md) — exact manuscript blob `f85c5913284c8eedcf1c798fd7c018c4f71b50b0`. The intersection/union partition of maximum independent sets gives a canonical optional kernel of at most eight vertices, and at most four never-selected vertices. A fixed catalogue of 225 kernels, explicit necessary and sufficient extension inequalities, and a finite isomorphism-orbit rule describe every graph in every count class for arbitrary n. For n≥9 precisely 1,2,3,4,5,6,8 maximum independent sets are attainable; the t=5,6,8 classes respectively contain 69,24,4 isomorphism classes at each such order. The proof generalizes to every fixed vertex-cover number. It is not a finite-order conjecture.

Evidence:
- [Entire fixed kernel catalogue](sims/catalogue33.txt), 39 rows and all 225 graph codes.
- [Complete unlabeled vertex-augmentation census](sims/catalogue33.cpp), C++17.
- [Independent cover-mask enumeration](sims/verify_catalogue33.py), Python; 248,972 representations, exact agreement of all codes.
- [Irredundant all-order classifier](sims/classify33.py), agrees with the independent connected-graph census through order eight and checks the high-count classes.
- [Lean core](formal/MISCore33.lean), 11 strict kernel-checked declarations, including Hajnal's finite intersection–union inequality, size bound and threshold arithmetic. Whole classification not yet formalized.

[Independent A21 ACCEPT and counting refinement](im-results/review-agent21.md): reconstructed the all-order proof, independently enumerated 4,478,571 labelled edge patterns and reproduced the 225-kernel catalogue byte-for-byte, checked the exact published source scope and scoped priority, and proved the actual graph extension/maximum-set partition in Lean (17 strict declarations). A21 also computes the full rational generating functions for all nine count classes, including explicit quadratic quasipolynomials for t=3,4; this companion awaits independent review. Do not increment the verified-original count until a second distinct nonauthor ACCEPT clears. Related A33 work on KE graph extrema in the golden-root problem is a different companion theorem, not a second count for this source question.
