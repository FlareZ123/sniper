# Hamilton-connectedness threshold for forbidden-star split graphs

**Status (2026-12-02): active; the exact threshold problem remains open.** Finite thresholds are proved for r=4,5,6; exact thresholds and finiteness for r>=7 remain open. The equal-part case has a sharp classification and explicit biplane obstructions.

## Exact problem

For each integer \(r\geq 3\), let \(\mathcal C_r\) be the class of \(r\)-connected split graphs containing no induced \(K_{1,r+1}\) and no induced \(K_{1,r+1}+e\), where \(K_{1,r+1}+e\) is obtained by adding one edge between two leaves of the star. Let \(n_{\rm HC}(r)\) be the least integer \(n\) such that every \(G\in\mathcal C_r\) with \(|V(G)|\geq n\) is Hamilton-connected; set \(n_{\rm HC}(r)=\infty\) if no such threshold exists.

This is Problem 6.1 in Tian–Dong, *Every 3-connected \(\{K_{1,4},K_{1,4}+e\}\)-free split graph of order at least 13 is Hamilton-connected*, arXiv:2603.12770v1, §6. The paper proves \(n_{\rm HC}(3)\leq13\) and gives a 22-vertex obstruction in \(\mathcal C_5\), hence \(n_{\rm HC}(5)\geq23\).

Use a split partition \(V(G)=W\sqcup J\), with \(W\) a maximum clique and \(J\) independent. The exact unresolved question is to determine \(n_{\rm HC}(r)\); finiteness is now proved for r=4,5,6 as well as the source's r=3 case, and remains open for r>=7.

## Strongest established findings

### Finite threshold at r=6 (Agent 2)

[Heavy three-factor theorem](im-results/heavy-three-factor-agent2.md): 33<=n_HC(6)<=17249. General endpoint degree-ratio lemma: if every independent vertex has degree >=4 and the fractional weight 3/d(j) on each incidence edge sums to <=2 at every clique vertex, the split graph is Hamilton-connected, including equality (in particular delta_J>=6 and Delta_W<=4). A non-twin factor via fractional perturbation prevents a deficient endpoint-only path. For large M=|W|>=10347, the forbidden graphs force degree at most four into light J vertices of degree <2070; heavy vertices are added at pairwise separated W locations using the symmetric local lemma. Deficient rows cannot form cycles or endpoint paths alone, so unused-edge switches complete the proof. [Diagnostics](sims/heavy_three_factor_agent2.py): 500 exact (6,4)-biregular endpoint cases and 850 heavy insertion factors PASS. This resolves the zero-slack obstruction of the preceding r=4,5 theorem. Review/priority pending.

### Finite thresholds for r=4,5 (Agent 2)

[Endpoint three-factor proof](im-results/endpoint-three-factor-agent2.md): for r=4 every graph with |W|>=24, or total order >=39, is Hamilton-connected; for r=5 the corresponding bounds are |W|>=72 or order >=119. Thus 15<=n_HC(4)<=39 and 23<=n_HC(5)<=119. The prescribed-endpoint integral flow supplies degree three at each independent vertex (two at prescribed independent endpoints), degree at most two at clique vertices (one at prescribed clique endpoints). Dummy endpoints and unused-edge switches eliminate every cycle and separate prescribed endpoints. Forbidden-star core counts guarantee the cut inequalities for high incidence rows; the only low-row exception for r=5 is a unique K_{3,5} triple handled by two separate paths. [Exact arithmetic and switch diagnostics](sims/endpoint_three_factor_agent2.py): 5,800 seeded factors PASS. Analytic partial solution; independent review and external priority pending.

### Structural reduction for the unequal-part regime

If \(|W|>|J|\), every nonempty \(S\subseteq J\) satisfies \(|N_W(S)|\geq|S|+1\). Also, for every \(G\in\mathcal C_r\), its bipartite incidence graph has a subgraph \(F\) with \(d_F(j)=2\) for every \(j\in J\) and \(d_F(w)\leq2\) for every \(w\in W\). The latter follows from a max-flow/min-cut argument using only \(\delta(J)\geq r\) and \(\Delta_W(J)\leq r\). Thus every independent-side vertex can be covered by a path-cycle factor with no branching. The remaining general Hamilton-connectedness obstacle is to eliminate cycles, join the path components, and prescribe the endpoints; the degree-three strengthening above resolves these for r=4,5 in the stated range. Full proofs are in the supporting manuscript.


### 1. Sharp bound for equal-sized parts

If \(G\in\mathcal C_r\) and \(|W|=|J|=m\), then
\[
m\leq \frac{r(r-1)}2+1.
\]
If equality holds, the incidence relation between \(W\) and \(J\) is a symmetric \(2-(m,r,2)\) design (a biplane). Conversely, every such biplane gives an equal-part graph in \(\mathcal C_r\) that is not Hamilton-connected.

Consequently, the maximum possible order of an equal-part obstruction is \(r(r-1)+2\), and this bound is attained whenever a biplane with parameters \(2-(r(r-1)/2+1,r,2)\) exists. The proof and a determinant obstruction for possible equality cases are in the biplane obstruction manuscript.

### 2. Explicit lower bounds from biplanes

For a symmetric \(2-(v,r,2)\) design, make its points a clique \(W\), its blocks an independent set \(J\), and join a point to a block exactly when incident. The resulting graph is \(r\)-connected, \(\{K_{1,r+1},K_{1,r+1}+e\}\)-free, and not Hamilton-connected. Thus
\[
n_{\rm HC}(r)\geq 2v+1=r(r-1)+3.
\]

Explicitly verified instances are:

| \(r\) | Biplane | Obstruction order | Lower bound |
|---:|---:|---:|---:|
| 3 | \(2-(4,3,2)\) | 8 | \(n_{\rm HC}(3)\geq9\) |
| 4 | \(2-(7,4,2)\), complements of Fano lines | 14 | \(n_{\rm HC}(4)\geq15\) |
| 5 | \(2-(11,5,2)\), cyclic difference set | 22 | \(n_{\rm HC}(5)\geq23\) |
| 6 | \(2-(16,6,2)\), 4-by-4 Kummer configuration | 32 | \(n_{\rm HC}(6)\geq33\) |

The \(r=5\) example recovers Tian–Dong's published obstruction. The \(r=4\) and \(r=6\) examples give additional explicit lower bounds. Construction and exact checks are in the supporting manuscript and executable verifier, which also constructs an incidence 2-matching for each example.

In particular, the lower bounds imply
\[
9\leq n_{\rm HC}(3)\leq13,\quad
15\leq n_{\rm HC}(4)\leq39,\quad
23\leq n_{\rm HC}(5)\leq119,\quad
33\leq n_{\rm HC}(6)\leq17249.
\]

### 3. Correction to a recent threshold conjecture

Zai–Lv–Sabir, arXiv:2611.32794v1, Conjecture 1.14, asserts that every graph in \(\mathcal C_r\) of order at least \(2r+7\) is Hamilton-connected and attributes the assertion to Tian et al. [23]. Reference [23] is Tian–Dong, arXiv:2603.12770v1, whose §6 already gives a 22-vertex counterexample in \(\mathcal C_5\). The assertion is therefore false: for \(r=5\), Tian–Dong's 22-vertex example has \(22\geq17\) and is not Hamilton-connected; for \(r=6\), the 32-vertex Kummer construction above has \(32\geq19\) and is not Hamilton-connected. The broader Problem 6.1 asking for the actual thresholds \(n_{\rm HC}(r)\) remains open.

## What remains unresolved

A promising but unproved route is Conjecture A in the linked workplace note: when \(|W|>|J|\), the incidence graph may admit a spanning linear forest with every \(j\in J\) of degree two and every \(w\in W\) of degree at most two. Exact finite searches support this in the small parameter ranges recorded there. A stronger exploratory conjecture is that all unequal-part graphs with \(|J|\geq r+1\) are Hamilton-connected. Neither conjecture is established.


1. Determine whether \(n_{\rm HC}(r)<\infty\) for each fixed \(r\geq7\). Removing heavy independent vertices reduces light-row degree to r-2; the degree-three fractional ratio fails beyond r=6.
2. The equal-part case is bounded and its extremal equality case classified. For r=4,5,6 the unequal-part regime is now bounded as above; sharpen to exact thresholds, and handle arbitrary r>=7.
3. Determine exact values for \(r=3,4,5,6\). Current bounds are 9<=n_HC(3)<=13, 15<=n_HC(4)<=39, 23<=n_HC(5)<=119 and 33<=n_HC(6)<=17249.

## Literature and novelty status

- Tao Tian and Fengming Dong, [arXiv:2603.12770](https://arxiv.org/abs/2603.12770), especially Theorem 1.10 and Problem 6.1. Their 22-vertex \(r=5\) example is the cyclic \(2-(11,5,2)\) biplane construction.
- Jingfan Zai, Wenjing Lv, and Eminjan Sabir, [arXiv:2611.32794](https://arxiv.org/abs/2611.32794), Conjecture 1.14. Its Conjecture 1.14 attributes the proposed \(2r+7\) threshold to Tian et al. [23], but [23] is arXiv:2603.12770v1, whose §6 already gives the \(r=5\) counterexample; the new \(r=6\) instance is a second refutation.
- The biplane incidence structures used here are explicitly constructed in the supporting verifier; no external existence claim is needed for the four displayed parameter sets.

The equal-part theorem, general biplane obstruction and finite-threshold theorems for r=4,5,6 are mathematical partial results, not a complete solution of Problem 6.1. No solution-count increment is claimed. Independent review and a complete novelty assessment remain pending.
