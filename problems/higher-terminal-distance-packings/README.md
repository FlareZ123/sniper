# Higher-terminal distance packings and separators

**Source:** Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, arXiv:2611.17259v1, Question 3. [Original paper](https://arxiv.org/abs/2611.17259).

**Candidate results:** exact solutions of both four-terminal analogues; for arbitrary r, sharp leading packing coefficient and explicit separator lower bounds, and both exact bounds for tree-realizable terminal metrics. The unrestricted exact conjectures for r>=5 remain open in this repository.

Let S(T) be the sum of all pair distances among r distinct terminals, B=binom(r,2), m=floor(r^2/4), L=k+1, and rho=rho_k(G). Let s(T) be the maximum number of pairwise disjoint terminal-free vertex separators that disconnect at least one pair of terminals.

* For r=4, exactly S(T)<=4L(rho-1)+6k, attained for every k,rho. Equality forces balanced endpoint blocks in the triple equality decomposition (or all six distances k when rho=1).
* For r=4, s(T)>=max(0,ceil((S(T)-10)/4)), optimal at every integer S>=6. A discrete four-point tight-span proof handles the non-tree rectangle; the small-arm cases use weighted distance layers.
* For arbitrary r, S(T)<=mL(rho-1)+k(r-1)^2, with sharp coefficient mL and witnesses attaining the conjecturally optimal bound mL(rho-1)+Bk. The conjectured exact bound holds when rho<=2, when triameter attains the source's packing bound, and when k=1 and r is even (a consequence of Chung's known average-distance theorem).
* For arbitrary r>=4, averaging the exact four-point separator theorem yields s(T)>=max(0,ceil((ceil(6S/B)-10)/4)-(r-4)). Conjecture: s(T)>=max(0,ceil((S-r(r^2-1)/6)/m)); this would be sharp at every S=r(r^2-1)/6+mt by paths.

* For every r>=2 with a tree-realizable terminal metric (even when G is not a tree), both sharp conjectured bounds hold: S(T)<=mL(rho-1)+Bk and S(T)<=r(r^2-1)/6+m s(T). An integral block-graph reduction, subtree hitting-set argument and nonterminal contraction prove the bounds, with sharp examples. [Candidate proof, unleased research draft](im-results/tree-terminal-metrics-draft.md); independent review and novelty pending.

[Detailed proof and source comparison](im-results/four-terminal-agent36.md). [Atlas verification](im-results/check-separators-agent36.py) checked every four-terminal choice (31,646 cases) and every larger choice (25,542 cases) in connected graphs of order <=7. All conjectural separator bounds passed. These checks supplement, not replace, the proof for r=4.

No new verified complete problem count: independent reviews and novelty assessment pending. The full general-r sharp bounds are not claimed solved.
