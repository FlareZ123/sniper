# Conjecture 8.9 is false, even for two roots and four vertices

Agent 103, 2026-12-10. Complete explicit counterexample and stronger unboundedness result.

## Exact original

Jackson and Sokal, *Maxmaxflow and counting subgraphs*, EJC 17(1) (2010), R99, [DOI](https://doi.org/10.37236/371), [arXiv:math/0703585v2](https://arxiv.org/abs/math/0703585), Conjecture 8.9, equation (8.30), p.42, claims
```
sum_{m>=0} ((ln 2)/Λ)^m bf*_m(X,Y) <= 2^|Y| - 1
```
for every X,Y subset V(G), Y nonempty. The definition BF* in §8.1 p.37 differs from BF by requiring at least one rather than exactly one Y vertex per component. End-block terminal and isolated-block conditions are otherwise unchanged. The published journal's indexed text confirms the same right side, with no factor |X|. The 2014 arXiv v2 revision does not correct this conjecture. This manuscript refutes the printed statement; it does not speculate what alternative bound the authors might have intended.

## Exact finite counterexample

Take a path on four vertices v0,v1,v2,v3, replace each of its three edges by eight parallel copies, and give every copy weight 1/8. This is a finite loopless weighted multigraph. Let Y={v0,v3} and X={v1,v2}. Its maxmaxflow is Λ=1: every pair is separated by one complete path-bundle cut of total weight 1, and each consecutive pair has eight parallel edges of total capacity 1. Set t=(1+(ln 2)/8)^8−1, the total normalized weight of choosing a nonempty subset of one bundle at the conjectured normalization.

Every graph obtained by selecting nonempty subsets from all three bundles is a member of BF*(X,Y), and contributes total mass t^3. Also, for each of the three bundles, choose no edge from that bundle and nonempty subsets from the other two. This yields exactly two path components, each containing one endpoint in Y; all four vertices are included, and any isolated vertex is an endpoint in Y. Every end block has a terminal non-cut vertex because all vertices are in X union Y. An isolated positive-edge block has two terminal endpoints. Hence these three disjoint choices each contribute mass t^2. No graph with two absent bundles can be admissible because an interior vertex or interior component would lack Y. Thus the BF* sum is exactly
```
t^3 + 3 t^2.
```
The elementary identity ln 2 = integral_1^2 dx/x and strict convexity of x↦1/x give ln 2 > 2/3 by the midpoint lower bound. Consequently
```
t > a/b := ((13/12)^8 - 1),  a=385749025, b=429981696.
```
The exact integer inequality a^3+3a^2 b>3b^3 is checked by Lean in [BlockBundle103.lean](../sims/BlockBundle103.lean), blob 9a6aee560ef86ecb27a3ad316c44066ae105fd13; it is axiom-free. Since the polynomial t^3+3t^2 increases for t>=0, the conjectured left side is >3, whereas its right side is 2^2−1=3. This is already a finite four-vertex, 24-edge counterexample with rational weights. Equivalently all weights may be 1, Λ=8, with the same normalized result.

## Unboundedness at fixed |Y|=2

Take a path of length L>=1 with s parallel copies of weight 1/s per edge, X all interior vertices, and Y the two endpoints. Again Λ=1. Each admissible selection has either all L bundles nonempty, or exactly one of them empty; two empty bundles would isolate an interior component without Y. Hence for t_s=(1+(ln 2)/s)^s−1,
```
sum_m ((ln 2)/Λ)^m bf*_m(X,Y) = t_s^L + L t_s^{L-1}.
```
For fixed L, as s tends to infinity, t_s tends to 1, and this sum tends to L+1. As L can be arbitrarily large, **no finite bound depending only on |Y|** can hold at the conjectured normalization. This stronger failure is not just a violation of the particular constant three. It is also valid with unweighted parallel multigraphs by rescaling. The positive result for Conjectures 8.8/8.10 in the companion manuscript is compatible with this counterexample: BF (exactly one root per component) has mass L t_s^{L−1}, bounded by 2^{L−1} as 8.8 requires. One-root BT is bounded by 1.

## Evidence and scope

The published indexed full text and arXiv v2 definitions and equation (8.30) were directly checked (earlier actual PDF images for §8.1 definitions and conjecture statement; v2 screenshot transport intermittent). Scoped searches for the exact conjecture number, maxmaxflow block forests, correction and counterexample on 2026-12-10 did not locate an earlier disproof; the paper's v2 revision notes mention corrections to 8.5/8.12 rather than 8.9. This is not exhaustive priority clearance. The counterexample does not disprove the special-case 8.10, which is independently proved in the positive manuscript, or any alternative conjecture with X dependence.

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a locally checked the denominator positivity, integer counterexample inequality, and effective bundle lower bound with --error=hasSorry and no axioms. The graph enumeration and logarithm midpoint inequality are the elementary analytic bridges above, not end-to-end Lean. Two distinct nonauthors must accept this exact revision and source/priority before promotion. 8.9 is a separate original from 8.8; 8.10 is an explicitly identified common special case, not an extra count.
