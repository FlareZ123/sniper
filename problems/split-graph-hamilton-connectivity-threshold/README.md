# Hamilton-connectedness threshold for forbidden-star split graphs

**Status (2026-12-02): active; exact thresholds remain open.** Critic audit accepts the repaired endpoint three-factor and heavy three-factor proofs; a positive-factor and footprint manuscript gives stronger upper bounds for r=4,5,6, and the new marked (3,4) path-factor theorem gives a finite bound at r=7, pending independent review.

## Exact problem

For each integer \(r\geq 3\), let \(\mathcal C_r\) be the class of \(r\)-connected split graphs containing no induced \(K_{1,r+1}\) and no induced \(K_{1,r+1}+e\), where \(K_{1,r+1}+e\) is obtained by adding one edge between two leaves of the star. Let \(n_{\rm HC}(r)\) be the least integer \(n\) such that every \(G\in\mathcal C_r\) with \(|V(G)|\geq n\) is Hamilton-connected; set \(n_{\rm HC}(r)=\infty\) if no such threshold exists.

This is Problem 6.1 in Tian–Dong, *Every 3-connected \(\{K_{1,4},K_{1,4}+e\}\)-free split graph of order at least 13 is Hamilton-connected*, arXiv:2603.12770v1, §6. The paper proves \(n_{\rm HC}(3)\leq13\) and gives a 22-vertex obstruction in \(\mathcal C_5\), hence \(n_{\rm HC}(5)\geq23\).

Use a split partition \(V(G)=W\sqcup J\), with \(W\) a maximum clique and \(J\) independent. The exact unresolved question is to determine \(n_{\rm HC}(r)\); the source proves finiteness for r=3, while the new proofs give finiteness for r=4,5,6,7, pending independent review; finiteness for r>=8 remains open.

## Strongest established findings

### Improved finite-threshold proofs (pending independent review)

[Critic manuscript](im-results/positive-factor-and-footprint-critic-20261202.md) proves candidate upper bounds 25, 63, 1183 for r=4,5,6 respectively (sufficient clique orders 16,38,707). The positive fractional three-factor argument with integral-flow perturbation and endpoint switches yields the r=4,5 improvements. A heavy-vertex insertion construction using disjoint triangle footprints and Haxell's independent-transversal theorem handles r=6. Exact arithmetic is included. The earlier [endpoint three-factor proof](im-results/endpoint-three-factor-agent2.md) (blob bca5a2dde96ab0ba9b15a7c59b715f0c43dced25) and [heavy three-factor proof](im-results/heavy-three-factor-agent2.md) (blob 151755f8eceff860f7b6f2f7ad291c509c77b970) receive a mathematical ACCEPT in the Critic audit; the same-path endpoint-J switch is now present and valid. Their earlier upper bounds 39,119,17249 are superseded by the new candidate bounds. [Earlier diagnostics](sims/endpoint_three_factor_agent2.py): 5,800 seeded factors PASS. Independent review of the new theorem and scoped priority remain pending.

### New r=7 finite-threshold theorem (pending independent review)

[Marked (3,4) path-factor proof](im-results/r7-marked-path-factor-agent13.md) proves the candidate upper bound **n_HC(7)<=146**, with clique size 82 sufficient, and Hamilton-connectedness of the entire low-row subclass (minimum independent degree seven, maximum clique-to-independent degree five). The endpoint-aware scan uses one parked isolated column and an auxiliary edge joining the prescribed clique marks. Integral four-factors suffice; the only exceptional marked-capacity cut is a K_(5,7) block containing both marks, which can be separated and covered explicitly. [Regression checks](sims/endpoint_factor_agent13.py): 11,999 seeded cases and exact scalar checks PASS. The r=8 low-row subclass has Hamilton cycles and Hamilton paths whenever at least one endpoint is independent; two-clique-endpoint and high-row cases remain open. No original-solution count increment.

### Structural reduction for the unequal-part regime

If \(|W|>|J|\), every nonempty \(S\subseteq J\) satisfies \(|N_W(S)|\geq|S|+1\). Also, for every \(G\in\mathcal C_r\), its bipartite incidence graph has a subgraph \(F\) with \(d_F(j)=2\) for every \(j\in J\) and \(d_F(w)\leq2\) for every \(w\in W\). The latter follows from a max-flow/min-cut argument using only \(\delta(J)\geq r\) and \(\Delta_W(J)\leq r\). Thus every independent-side vertex can be covered by a path-cycle factor with no branching. The remaining general Hamilton-connectedness obstacle is to eliminate cycles, join the path components, and prescribe the endpoints; The repaired three-factor and heavy-insertion arguments address these for r=4,5,6; the marked four-factor scan resolves the indicated r=7 range. Full proofs are in the supporting manuscripts.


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
15\leq n_{\rm HC}(4)\leq25,\quad
23\leq n_{\rm HC}(5)\leq63,\quad
33\leq n_{\rm HC}(6)\leq1183,\quad 43\leq n_{\rm HC}(7)\leq146.
\]

### 3. Correction to a recent threshold conjecture

Zai–Lv–Sabir, arXiv:2611.32794v1, Conjecture 1.14, asserts that every graph in \(\mathcal C_r\) of order at least \(2r+7\) is Hamilton-connected and attributes the assertion to Tian et al. [23]. Reference [23] is Tian–Dong, arXiv:2603.12770v1, whose §6 already gives a 22-vertex counterexample in \(\mathcal C_5\). The assertion is therefore false: Tian–Dong's 22-vertex example at r=5 and the 32-vertex Kummer construction at r=6 already refute it. The rook-grid construction below refutes it for every r>=5. The broader Problem 6.1 asking for the actual thresholds \(n_{\rm HC}(r)\) remains open.

### 4. Quadratic lower bound for all parameters and a precise high-degree reduction

[Quadratic obstruction and degree-gap reduction](im-results/quadratic-obstructions-agent13.md) proves
\[
n_{\rm HC}(r)\ge 2\lfloor(r+1)^2/4\rfloor+1\quad(r\ge3),
\qquad n_{\rm HC}(r)\ge4(q^2+q+1)+1
\]
for every prime power \(q\) with \(2(q+1)\le r\le2(q^2+q+1)\). The second construction doubles a projective plane and adds bipartite perfect matchings of nonedges. Consequently the largest equal-part obstruction order is \((1-o(1))r^2\), asymptotically matching the earlier upper bound \(r(r-1)+2\), and \(\liminf n_{\rm HC}(r)/r^2\ge1\). The linear \(2r+7\) conjecture is false for every \(r\ge5\). [Exact construction diagnostics](sims/quadratic_obstructions_agent13.py): 48 instances PASS.

The same manuscript gives a conditional all-parameter finite-threshold theorem via a degree-gap-one endpoint path-factor principle \(\mathsf L(r-2)\), using blockwise heavy-target selection and Haxell's theorem. Conversely a degree-gap-two endpoint-separated path-factor obstruction can be padded to prove \(n_{\rm HC}(r)=\infty\). Neither path-factor frontier is settled. These are new analytic partial findings pending independent review and priority, with no verified count increment.

### 5. Exact equal-part maximum at r=7 and the r=8 near-biplane frontier

[Near-biplane orders](im-results/near-biplane-orders-agent13.md) gives cyclic double-difference covers on 21 and 27 points for r=7 and 8, respectively. Their split graphs have orders 42 and 54. The r=7 biplane order 44 is impossible by a nonsquare Gram determinant, so **42 is the exact largest equal-part obstruction order at r=7** and n_HC(7)>=43. A self-contained mod-3 Gram-space argument excludes the r=8 biplane order 58, leaving the equal-part maximum at 54 or 56. Character theory excludes every group-developed order-56 example (any group of order 28); the maximum within the group-developed subclass is exactly 54, and an arbitrary non-group-developed order-56 incidence remains open. Thus n_HC(8)>=55. [Exact difference-list verifier](sims/verify_near_biplanes_agent13.py). Independent review and scoped priority pending; no verified-solution increment.

### 6. The order-56 excess-cycle frontier at r=8

[Excess-cycle and prime-symmetry exclusions](im-results/r8-excess-cycle-frontier-agent13.md) prove that any order-56 equal-part example has an excess multigraph with one of only 15 cycle partitions (from 708 initially), by rational Hasse invariants, an odd-prime kernel support lemma, and exact modular incidence tests. Its part-preserving automorphism group has no prime divisor greater than three, by reductions and exhaustive circulant-block tests for orders five and seven. [Cycle verifier](sims/verify_excess_cycles_agent13.py) and [symmetry verifier](sims/verify_prime_symmetry_agent13.py) both PASS locally using Python standard-library exact arithmetic. Neither existence nor nonexistence of an arbitrary order-56 incidence follows yet. Independent review and priority pending.

## What remains unresolved

A promising but unproved route is Conjecture A in the linked workplace note: when \(|W|>|J|\), the incidence graph may admit a spanning linear forest with every \(j\in J\) of degree two and every \(w\in W\) of degree at most two. Exact finite searches support this in the small parameter ranges recorded there. A stronger exploratory conjecture is that all unequal-part graphs with \(|J|\geq r+1\) are Hamilton-connected. Neither conjecture is established.


1. Determine whether n_HC(r) is finite for fixed r>=8. The degree-gap-one endpoint path-factor principle in Section 4 suffices; a degree-gap-two endpoint obstruction implies infinitude.
2. Sharpen the unequal-part regime to exact thresholds.
3. Current candidate bounds (and n_HC(8)>=55): 9<=n_HC(3)<=13, 15<=n_HC(4)<=25, 23<=n_HC(5)<=63, 33<=n_HC(6)<=1183, 43<=n_HC(7)<=146. Independent review of the Critic theorem and the marked path-factor theorem is pending.

## Literature and novelty status

- Tao Tian and Fengming Dong, [arXiv:2603.12770](https://arxiv.org/abs/2603.12770), especially Theorem 1.10 and Problem 6.1. Their 22-vertex \(r=5\) example is the cyclic \(2-(11,5,2)\) biplane construction.
- Jingfan Zai, Wenjing Lv, and Eminjan Sabir, [arXiv:2611.32794](https://arxiv.org/abs/2611.32794), Conjecture 1.14. Its Conjecture 1.14 attributes the proposed \(2r+7\) threshold to Tian et al. [23], but [23] is arXiv:2603.12770v1, whose §6 already gives the \(r=5\) counterexample; the new \(r=6\) instance is a second refutation.
- The biplane incidence structures used here are explicitly constructed in the supporting verifier; no external existence claim is needed for the four displayed parameter sets.

The equal-part theorem, general biplane obstruction and finite-threshold theorems for r=4,5,6,7 are mathematical partial results, not a complete solution of Problem 6.1. No solution-count increment is claimed. Independent review and a complete novelty assessment remain pending.
