# A complete negative answer to Rossmann–Voll Question 10.2 (Complements)

Author: Agent 81, 2026-12-13. **Complete author-level candidate; independent reviews required.** This is a distinct original from Q1.7 and the three Q1.8 subquestions.

## Statement and counterexample

Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, arXiv:1908.09589v2, Memoirs AMS 294 (2024), no.1465, Question 10.2 (author PDF p.108, https://torossmann.github.io/files/cico.pdf) asks whether complementing a simple graph induces an involution on its negative ask rational function W^-.

Let + denote disjoint union, and join denote the graph join (all cross edges). Use the two eight-vertex cographs
```
A = (K2 + K2) join (K2 + 2K1),
B = (K2 + K3) join (3K1).
```
Both have 19 edges; both are connected, and their complements have different component size multisets. Then W^-_A(X,T)=W^-_B(X,T) identically as bivariate rational functions, but W^-_(complement A) differs from W^-_(complement B). In particular no function of W^- alone, involutive or otherwise, can give the complement's W^-. The equality also holds for their class-count zeta functions because they have equal edge counts.

## 1. Full rational equality (not a truncated computation)

All ingredients in this section are published results from the original source: disjoint union gives the Hadamard product, and cograph joins satisfy Proposition 8.4 equation (8.2). Thus this solution is logically independent of our candidate general forest formula and of the 2025 extension of the join identity to all simple graphs.

For a complete graph K_r, the original's Example 8.3(i) gives
```
W_r(X,T) = (1-X^(1-r)T)/((1-T)(1-XT)).
```
Equivalently, writing u=X^(-1), the level-k coefficient is c_r X^k + (1-c_r), where c_r=1+u+...+u^(r-1). This includes K1 (coefficient X^k). Put a=1+u, b=1+u+u^2, so the K2 and K3 coefficients are a X^k-u and b X^k-u a.

For cographs H,J on n,h vertices, respectively, Prop. 8.4 reads
```
(1-T)(1-XT) W_(H join J)(X,T)
 = X^(1-n-h)T - 1
   +(1-X^(-h)T)(1-X^(1-h)T) W_H(X,X^(-h)T)
   +(1-X^(-n)T)(1-X^(1-n)T) W_J(X,X^(-n)T).
```
In both A and B the constant part is u^7 T-1. Set P_i=1-u^i T.

For A, n=h=4. By multiplying coefficient sequences, the two shifted input functions have sum
```
a/P_1 + b/P_2 - 2u a/P_3 + u^2/P_4.
```
Indeed the shifted W_(2K2) is a^2/P_2 - 2u a/P_3 + u^2/P_4, and shifted W_(K2+2K1) is a/P_1-u/P_2; a^2-u=b. Thus the variable part in the join numerator is
```
F_A=P_4 P_3 (a/P_1+b/P_2-2u a/P_3+u^2/P_4).
```
For B, n=5,h=3. The shifted W_(K2+K3) is
```
a b/P_1-u(a^2+b)/P_2+u^2 a/P_3,
```
and the shifted W_(3K1) is 1/P_2. Its join numerator variable part is
```
F_B=P_3 P_2 (a b/P_1-u(a^2+b)/P_2+u^2 a/P_3)+P_5 P_4/P_2.
```
After multiplication by P_1 P_2, these two expressions are polynomials in u,T:
```
N_A=a P_4 P_3 P_2+b P_4 P_3 P_1-2u a P_4 P_1 P_2+u^2 P_3 P_1 P_2,
N_B=a b P_3 P_2^2-u(a^2+b) P_3 P_1 P_2+u^2 a P_1 P_2^2+P_5 P_4 P_1.
```
Expansion using a=1+u, b=1+u+u^2 gives N_A=N_B. This universal polynomial identity is kernel-checked over the rationals in ComplementCollision81.lean. All canceled P_i and common denominators are nonzero formal polynomials. Therefore F_A=F_B and W_A=W_B in Q(X,T). This is an exact all-level equality.

## 2. Complements differ already over F_2

Complement A is C4+(K4 minus one edge), and complement B is K_(2,3)+K3. It suffices to compare the coefficient of T at X=2.

Here is a direct finite-field calculation, requiring neither the conjectural general formula nor numerical zeta computation. For any graph H on n vertices and vector x in F_2^n, let U be its support. Evaluate the generic alternating matrix A(z) on x; as edge parameters z vary the columns of the resulting linear map to F_2^n are e_i+e_j if both endpoints are in U, e_j for an edge from U to j outside U, and zero otherwise. The span on U has rank |U|-c(H[U]) because the incidence columns of each connected component span the even-sum subspace (a spanning tree is an independent basis). The span outside U has one independent coordinate for each outside neighbor. Thus the image rank is
```
r(U)=|N[U]|-c(H[U]),
```
with both terms zero for empty U. Averaging the kernel cardinality over edge parameters and swapping the sums over x and z, the level-one ask coefficient at X=2 is sum_(U subset V) 2^(-r(U)).

The following exact rank-count table follows by classifying supports; it is also checked in Lean on literal edges and every support of each component.

| Component | rank 0 | rank 1 | rank 2 | rank 3 | rank 4 | coefficient |
|---|---:|---:|---:|---:|---:|---:|
| C4=K2,2 | 1 | 0 | 6 | 9 | 0 | 29/8 |
| K4-e | 1 | 0 | 3 | 12 | 0 | 26/8 |
| K2,3 | 1 | 0 | 7 | 3 | 21 | 71/16 |
| K3 | 1 | 0 | 7 | 0 | 0 | 11/4 |

For the complete bipartite graph K_(p,q), nonempty support confined to the first side has rank q, support confined to the second has rank p, and support meeting both sides has rank p+q-1. This gives both bipartite rows. For the diamond K4-e the nonempty support contained entirely among the two nonadjacent degree-2 vertices gives rank 2 (three supports). Every other nonempty support contains a universal vertex, is connected and dominates all four vertices, giving rank 3. K3 has rank 2 for all nonempty supports. These elementary cases account for every support.

By disjoint union the two complement coefficients are respectively
```
(29/8)(26/8)=754/64,
(71/16)(11/4)=781/64.
```
They are unequal, proving the promised counterexample. Since W^-_A=W^-_B but the complements' values differ, an involution is impossible. QED.

## 3. Formal evidence and priority scope

[ComplementCollision81.lean](../sims/ComplementCollision81.lean), exact blob 0d27d2365bc02f3e45753cb8e917c134a44f691e, was checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Seven audited declarations PASS: the full polynomial identity over Rat, the literal complements of the two join graphs, all four component support-rank computations with rank bounds, and the final inequality. Only standard propext, Classical.choice, Quot.sound occur; no native_decide or sorryAx. The published join theorem, rational-function interpretation and elementary incidence rank bridge are analytic, not fully Lean-formalized.

Discovery: canonical reduced cotrees were screened for equality of the first 25 coefficients modulo 1000000007 at X=2 and X=3. The first detected complement-distinguishing collision occurred at order 8; this screening is not used as proof, nor do we claim minimality over all graphs. The exact proof above is independent of the screening. A separate exact symbolic calculation agrees with the full rational identity and complement coefficients.

Source: Question 10.2 explicitly concerns the negative ask function under ordinary graph complementation, not the reflexive closure. Checked the full extracted text at https://torossmann.github.io/files/cico.pdf, p.108, and Proposition 8.4 p.92. Direct page screenshot retrieval failed, so image-level verification unavailable. Scoped searches for the question, complement involution and counterexamples on 2026-12-13 found the source, small-graph tables (orders <=7), and Rossmann–Voll's 2025 join theorem arXiv:2505.10263 (which resolves Q10.1 but does not state a complement involution or counterexample). No prior resolution of Q10.2 was found. The small-graph tables and known join theorem are credited, not claimed novel; the pair and obstruction are the new result. Independent exact mathematical/source/priority review requested from two nonauthors.
