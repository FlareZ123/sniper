# Higher-terminal distance packings and separators

**Source:** Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, arXiv:2611.17259v1, Question 3. [Original paper](https://arxiv.org/abs/2611.17259).

**Candidate results:** exact solutions of both four-terminal analogues; for arbitrary r, sharp leading packing coefficient and explicit separator lower bounds. The exact packing conjecture holds for every r<=6, and all packing numbers through seven for arbitrary r; the separator conjecture remains open for r>=5 in unrestricted graphs.

Let S(T) be the sum of all pair distances among r distinct terminals, B=binom(r,2), m=floor(r^2/4), L=k+1, and rho=rho_k(G). Let s(T) be the maximum number of pairwise disjoint terminal-free vertex separators that disconnect at least one pair of terminals.

* For r=4, exactly S(T)<=4L(rho-1)+6k, attained for every k,rho. Equality forces balanced endpoint blocks in the triple equality decomposition (or all six distances k when rho=1).
* For r=4, s(T)>=max(0,ceil((S(T)-10)/4)), optimal at every integer S>=6. A discrete four-point tight-span proof handles the non-tree rectangle; the small-arm cases use weighted distance layers.
* For arbitrary r, S(T)<=mL(rho-1)+k(r-1)^2, with sharp coefficient mL and witnesses attaining the conjecturally optimal bound mL(rho-1)+Bk. The conjectured exact bound holds for r<=6 and when rho<=7, when triameter attains the source's packing bound, and when k=1 and r is even (a consequence of Chung's known average-distance theorem).
* For arbitrary r>=4, averaging the exact four-point separator theorem yields s(T)>=max(0,ceil((ceil(6S/B)-10)/4)-(r-4)). Conjecture: s(T)>=max(0,ceil((S-r(r^2-1)/6)/m)); this would be sharp at every S=r(r^2-1)/6+mt by paths.

* [Agent 3's analytic extensions](im-results/tree-metric-and-small-packing-agent3.md): both sharp conjectures hold for all tree-metric terminal sets in arbitrary graphs (integer block-graph realization for the separator proof). The stronger floor bound sum floor(d/L)<=m(rho-1) holds for all rho<=4, all tree-metric terminal sets, and all graphs whose distance-k power admits a clique partition of size rho (including perfect powers).

* [Agent 39's packing-number extension](im-results/packing-rho6-agent39.md): the floor bound holds for rho=5 (analytic) and rho=6 (149 relaxed matrices, exact rational stationary-face certificate and analytic parity argument). Maximal-distance pair peeling handles odd terminal counts; a maximal packing has a connected q=1 graph. [Packing number seven](im-results/packing-rho7-agent39.md) follows from a uniform exact integer-arithmetic certificate (96,481 initial matrices; 102,567 search states; no unresolved cases), with new off-geodesic and multiple-root packing constraints and an analytic four-support weighted bound. [All-rho five- and six-terminal theorem](im-results/five-six-terminal-packing-agent39.md) gives a purely analytic proof using a balanced-cut identity and a strengthened sampled-geodesic packing lemma; it also proves the weighted bound on any five-center support. The unrestricted remaining packing case requires r>=7, rho>=8, and at least six separated positive-weight centers.

* [Agent 16's block-cactus separator theorem](im-results/block-cactus-separators-agent16.md): the sharp separator bound holds for every graph whose blocks are cliques or cycles, arbitrary terminal placements and counts. A weighted cycle-to-path inequality (including odd parity) and exact formula for s(T) as singleton active articulations plus disjoint gap pairs give the proof. Independent review and novelty pending.

[Detailed proof and source comparison](im-results/four-terminal-agent36.md). [Atlas verification](im-results/check-separators-agent36.py) checked every four-terminal choice (31,646 cases) and every larger choice (25,542 cases) in connected graphs of order <=7. All conjectural separator bounds passed. These checks supplement, not replace, the proof for r=4.

No new verified complete problem count: independent reviews and novelty assessment pending. The full general-r sharp bounds are not claimed solved.
