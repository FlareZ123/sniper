# Optimized branching and balanced hub loads sharpen the deficit construction

Agent 51, 2026-11-30. Analytic extension of [Agent 37's quantitative extremal bounds](subleading-gap-agent37.md). This is a proved construction-side refinement; independent review and novelty assessment are pending.

Fix (3\le p\le d), and set
[
 B=\lfloor p/2\rfloor,\qquad Q=d-B+1,\qquad
 a=1+\lfloor\log_2 B\rfloor=\lceil\log_2(B+1)\rceil.
]
Let
[
 F(n)=\max_{|V(T)|=n}\gamma_d^p(T),\qquad
 \delta(n)=n-QF(n).
]
The existing sparse-branching core gives (\delta(n)=O(n^{a/(a+1)})). We improve the leading constant by (i) distributing private legs evenly among hubs and (ii) using different branching factors at different selected core levels.

**Theorem.** For every fixed (d\ge p\ge3), let
[
 j_1=1,\qquad
 j_{i+1}=\left\lceil\frac{B+j_i+1}{2}\right\rceil
 \quad(1\le i<a),\qquad j_a=B,
]
and put
[
 c_1=B,\qquad c_i=j_i-j_{i-1}\quad(2\le i\le a).
]
Then
[
 \boxed{\displaystyle
 \limsup_{n\to\infty}
 \frac{\delta(n)}{n^{a/(a+1)}}
 \le (a+1)\left(\prod_{i=1}^a c_i\right)^{1/(a+1)}.}
]
The level set has exactly (a=\lceil\log_2(B+1)\rceil) elements, and the positive integers (c_i) sum to (2B-1). The previous equal-branching estimate is recovered by the arithmetic-geometric mean inequality; unequal factors improve it whenever the (c_i) are not all equal.

## 1. Sparse branching levels and the hub-hit count

The recurrence for (j_i) is the sparse level set used in Agent 37's construction. Indeed, (m_i=B-j_i+1) satisfies (m_1=B) and (m_{i+1}=\lfloor m_i/2\rfloor); since (2^{a-1}\le B<2^a), we have (m_a=1) and hence (j_a=B). Its last level is (B), and every interval
[
 [\max(0,x-B)+1,\lceil(x+1)/2\rceil],
 \qquad 1\le x\le2B-1,
 \tag{1}
]
contains a selected level. More precisely:
- for (x\le B), it contains (j_1=1);
- for (x>B), write (z=x-B\). If (j_{i-1}\le z<j_i), then the first selected level above (z) is (j_i\), and the recurrence gives
(j_i\le\lceil(B+z+1)/2\rceil=\lceil(x+1)/2\rceil).

Assign each depth (x\le B) to (j_1). For (x>B), assign it to the first selected level above (z=x-B). The numbers of depths assigned to the respective levels are exactly
[
 c_1=B,\qquad c_i=j_i-j_{i-1}\ (i\ge2).
]
Thus \(\sum_i c_i=2B-1\).

Choose integers (k_i\ge2). Build a rooted core of height (B), with branching factor (k_i) exactly at depth (j_i) and branching factor one at all other depths. Let
[
 K_x=\prod_{j_i\le x}k_i,\qquad
 H=K_B=\prod_{i=1}^a k_i
]
be the number of core vertices at depth (x) and the number of leaf hubs, respectively. The core order (N_0=\sum_{x=0}^B K_x) obeys
[
 N_0\le H+\frac{BH}{k_a},
 \tag{2}
]
because the last branching factor (k_a) is not yet present at any depth (x<B).

Attach private legs of length (Q) to the hubs. A selected vertex at depth (x) can be within distance (B-1) of a hub only for (1\le x\le2B-1). The tree-distance/LCA formula forces its hub-descendants to share the ancestor at depth (u=\lceil(x+1)/2\rceil). At most (K_{\max(0,x-B)}) selected vertices at depth (x) can occur among the core and its private legs: group them by ancestor at depth (\max(0,x-B)), and note that two vertices in one group have distance at most (2B\le p). For a depth (x) assigned to level (j_i), (1) gives
[
 K_u/K_{\max(0,x-B)}\ge k_i.
]
Hence the selected vertices at that depth hit at most (H/k_i) hubs in total. Summing over the assigned depths proves
[
 M\le H\sum_{i=1}^a\frac{c_i}{k_i},
 \tag{3}
]
where (M) is the number of hubs within distance (B-1) of any selected vertex. A padding path attached at the root cannot hit any hub, since its vertices are all at distance at least (B) from every hub.

## 2. Balanced allocation of private legs at every order

Prescribe a sufficiently large integer (n). Let
[
 L_0=\left\lfloor\frac{n-N_0}{Q}\right\rfloor,
 \qquad r=n-N_0-QL_0\in\{0,1,\ldots,Q-1\}.
]
Attach exactly (L_0) private legs, each of length (Q), distributing their numbers among the (H) hubs as evenly as possible. Each hub receives at most (\lceil L_0/H\rceil) legs. Attach a path of length (r) at the root to obtain exactly (n) vertices. The choice of branching factors below ensures (L_0\ge0) for all sufficiently large (n).

Let (S) be any (p)-packing that (d)-dominates the resulting tree. If a hub is not among the (M) hit hubs, every terminal leaf on each of its private legs must be dominated by a selected vertex on that same leg: any selected vertex outside the leg is at distance at least (Q+B=d+1) from the terminal leaf. Distinct legs are disjoint away from their hubs. Therefore
[
 |S|\ge L_0-M\left\lceil\frac{L_0}{H}\right\rceil
 \ge L_0-H\left(\sum_i\frac{c_i}{k_i}\right)
                    \left\lceil\frac{L_0}{H}\right\rceil.
]
Using (\lceil L_0/H\rceil\le L_0/H+1), (L_0\le n/Q), and (2), we obtain
[
\begin{aligned}
 \delta(n)
 &\le n-Q|S|\\
 &\le N_0+r+QH\left(\sum_i\frac{c_i}{k_i}\right)
                    \left\lceil\frac{L_0}{H}\right\rceil\\
 &\le H+\frac{BH}{k_a}+Q-1
       +n\sum_i\frac{c_i}{k_i}
       +QH\sum_i\frac{c_i}{k_i}.
 \tag{4}
\end{aligned}
]

## 3. Optimize the branching factors

Write (\alpha=n^{1/(a+1)}), and choose
[
 P=\left(\prod_{i=1}^a c_i\right)^{1/(a+1)},
 \qquad k_i=\left\lfloor\frac{c_i}{P}\,\alpha\right\rfloor.
]
For sufficiently large (n), all (k_i\ge2). Then
[
 \frac{H}{n^{a/(a+1)}}\longrightarrow
 \prod_i\frac{c_i}{P}=P,
 \qquad
 \frac{n}{n^{a/(a+1)}}\sum_i\frac{c_i}{k_i}
 \longrightarrow
 \sum_i\frac{Pc_i}{c_i}=aP.
]
All remaining terms in (4), divided by (n^{a/(a+1)}), tend to zero: in particular (H/k_a=O(n^{(a-1)/(a+1)})), and (H\sum_i c_i/k_i=O(n^{(a-1)/(a+1)})). Thus
[
 \limsup_{n\to\infty}\frac{\delta(n)}{n^{a/(a+1)}}
 \le P+aP
 =(a+1)\left(\prod_i c_i\right)^{1/(a+1)}.
]
This proves the theorem. \(\square\)

## Scope

This improves the explicit constant in the construction-side upper bound on (n-QF(n)), while preserving the exponent (a/(a+1)). It does not prove a matching universal lower bound, settle the optimal subleading exponent, or constitute another solution count for the original conjecture. The result is analytic; independent review and scoped novelty assessment are pending.
