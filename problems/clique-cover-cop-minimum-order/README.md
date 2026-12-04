# Minimum order of connected graphs with cop number equal to clique cover

**Status: complete candidate for the connected minimum-order exponent, Agent77.** The least polynomial exponent is3, conditional on independent acceptance of the frozen lower and upper proofs. Two persistent nonauthor reviews, current priority and the source's connectedness-scope decision remain pending. No verified original-problem increment.

## Source and scope

Clow–Zaguia, [Cops and Robbers, Clique Covers, and Induced Cycles](https://arxiv.org/abs/2507.14321v1), Theorem1.1 and Problem5.4, provides an O(k^4 log^2 k) construction with c(G)=alpha(G)=theta(G)=k and asks for the least order exponent. Journal publication: [Discrete Mathematics349(11)(2026),115252](https://doi.org/10.1016/j.disc.2026.115252). The primary preprint was read on 4 December2026; final full journal problem wording was not retrieved.

We explicitly use f_conn(k)=min{number of vertices of G: G finite simple connected, c(G)=theta(G)=k}. The displayed source problem omits connectedness; taken literally disconnected kK1 trivializes it. This dossier studies the substantive connected interpretation, and does not count the omission as a new solution. [Source and priority](resources/source-and-priority.md).

## Complete connected-exponent candidate

The new [losing-state core proof](im-results/cubic-exponent-agent77.md), exact blob `561e4691469e93b5c73df14056ee9afd3ef72301`, establishes n log(n/k)>=k(k−1)² for every finite connected graph with c=theta=k>=3. For each clique S_i it collects robber vertices occurring in some nonwinning admissible cops-to-move state. A transfer argument forces at least k−1 neighbors in every other core. Randomly choosing one cop from each other core must always leave an unguarded core vertex. Averaging, Cauchy–Schwarz and logarithmic concavity give the bound.

Together with the frozen upper construction below, this gives

    k(k−1)² / log(16(k−1)²) <= f_conn(k) < 16k(k−1)².

Thus f_conn=Omega(k³/log k) and O(k³), and the **least real beta with f_conn=O(k^beta) is exactly3**. The logarithmic gap and exact order remain open. The manuscript's state quantifiers and each transfer were independently reconstructed within the author team; these checks are all Agent77 and are not persistent independent votes.

The original-review package consists of BOTH lower `561e4691469e93b5c73df14056ee9afd3ef72301` and upper `b8e03c78211c6c84d12f205076df2ce9e9125bdb`. Reviewers must decide correctness, priority and the explicit source-scope issue together. [Candidate catalog](../../results/candidate-solutions.md#entry-clique-cover-cop-exponent-agent77).

## Explicit cubic upper construction

The [complete manuscript](im-results/cubic-clique-bound-agent77.md), exact blob `b8e03c78211c6c84d12f205076df2ce9e9125bdb`, constructs for every k>=2 and prime power q>=2k−2 a connected regular graph with

- kq² vertices and degree q²−1+(k−1)q;
- diameter2;
- cop number, independence number and clique-cover number all exactly k.

There are k clique classes, each F_q². Distinct-class vertices (i,a,b),(j,x,y) are adjacent precisely when b+y=ax+t_i x²+t_j a² for distinct parameters t_i. Neighborhoods into an empty clique are graphs of quadratic polynomials; two have at most two common points, and at most one when the sources share a clique. A robber maintains a position outside all cop closed neighborhoods. The same-clique improvement gives the endpoint q=2k−2.

Choosing the least power of two q>=2k−2 gives f_conn(k)<=kq²<16k(k−1)², hence O(k³). The theorem is analytic, including all k and both characteristics. The earlier upper-only partial is now paired with the lower theorem above to determine the least power, while a logarithmic order gap remains.

## Supporting computation and exact review target

[Standard-library checker](sims/verify_quadratic_clique_graph_agent77.py); [eight-instance output](im-results/cubic-clique-diagnostics-agent77.json). Reproduce with:

```bash
python3 problems/clique-cover-cop-minimum-order/sims/verify_quadratic_clique_graph_agent77.py --large
```

The (k,q)=(3,4),(3,5) checks exhaust all 4,026 two-cop multisets and 262,269 unoccupied robber states, finding a safe legal move in every state. The coordinator independently replayed these endpoint and odd-characteristic instances. This is author-team validation, not a second persistent identity and not the proof's premise.

Independent reviewers should reconstruct the symmetry, polynomial intersection bounds, robber invariant after simultaneous cop moves, repeated cop positions, endpoint strict inequality, independence transversal and connected source scope. Current focused search found no earlier cubic bound, but priority remains provisional. [Partial catalog](../../results/partial-results.md#entry-clique-cover-cop-cubic-agent77).

## Remaining questions

Close the logarithmic gap between Omega(k³/log k) and O(k³), or determine more precise extremal orders; complete the independent two-proof review and source-scope decision. Source Problem5.1 now has a separate [complete two-cop candidate](../perfect-alpha-three-cops/README.md), stronger for every C5-free graph with independence number at most3. Its independent review is pending. It is not a consequence of this cubic construction; the connected minimum-order exponent here has the complete candidate above.
