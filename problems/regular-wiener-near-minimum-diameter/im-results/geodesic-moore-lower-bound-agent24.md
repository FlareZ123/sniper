# Geodesic refinement of the cubic Moore Wiener bound

**Status:** established auxiliary lower bound. This is not a classification of the Wiener minimizer and does not supersede the stronger order-56 lower bound already recorded in this problem.

## Theorem

Let (G) be a finite, simple, connected, 3-regular graph on (n\ge 47) vertices. If (operatorname{diam}(G)\ge 7), then
[
W(G)\ge \frac{n(5n-83)}2+6.
]
In particular,
[
W(G)\ge 6009\qquad(n=58,\ operatorname{diam}(G)\ge7).
]

## Proof

For a vertex (v), write (B_k(v)=\{x:d(v,x)\le k\}) and (S(v)=\sum_x d(v,x)). Since the maximum degree is three, the breadth-first growth bound gives
[
|B_0(v)|\le1,\quad |B_1(v)|\le4,\quad |B_2(v)|\le10,\quad
|B_3(v)|\le22,\quad |B_4(v)|\le46.
]
For every nonnegative integer distance (d),
[
d=\sum_{k\ge0}\mathbf 1_{d>k}.
]
Consequently the truncated sum through radius four is
[
\sum_{k=0}^4(n-|B_k(v)|)
=\sum_x\min\{d(v,x),5\}
\ge (n-1)+(n-4)+(n-10)+(n-22)+(n-46)
=5n-83. \tag{1}
]
Thus (S(v)\ge5n-83) for every vertex.

Choose a geodesic (v_0,v_1,\ldots,v_7) of length seven. The two neighbors of (v_7) other than (v_6), say (w_1,w_2), are distinct and are not on the geodesic: otherwise there would be a path from (v_0) to (v_7) of length at most six. Moreover (d(v_0,w_i)\ge6), since (d(v_0,w_i)\le5) would again give a path of length at most six to (v_7). The four distinct vertices
[
v_6,\quad v_7,\quad w_1,\quad w_2
]
therefore have distances from (v_0) at least (6,7,6,6), respectively. In (1), each vertex outside (B_4(v_0)) contributes only five to the truncated sum. These four vertices force an additional contribution of at least
[
(6-5)+(7-5)+(6-5)+(6-5)=5.
]
Hence (S(v_0)\ge5n-83+5). By symmetry, (S(v_7)\ge5n-83+5).

Also (d(v_1,v_7)=6) and (d(v_6,v_0)=6), so the same truncation argument gives
[
S(v_1)\ge5n-83+1,\qquad S(v_6)\ge5n-83+1.
]
All other vertices retain the baseline (1). Summing over vertices and using (W(G)=\frac12\sum_v S(v)) yields
[
2W(G)\ge n(5n-83)+5+5+1+1=n(5n-83)+12,
]
as claimed. \(\square\)

## Numerical consequences and scope

- At (n=56), this gives (W(G)\ge5522), weaker than the already-recorded bound (5528); it is an independent sanity bound, not a replacement.
- At (n=58), it gives (W(G)\ge6009) for diameter at least seven.
- This alone does **not** settle order 58: a diameter-at-most-six witness with Wiener index below the best diameter-at-least-seven lower bound is still required. The exact stronger lower bound and a matching witness remain the next proof obligations.

## Lean arithmetic certificate

The following Lean 4 file checks the numerical specializations. It formalizes the arithmetic only, not the graph-theoretic argument above.

```lean
import Std

namespace Wiener58

def mooreDistanceSum (n : Nat) : Nat := 5 * n - 83
def mooreWienerBound (n : Nat) : Nat := n * mooreDistanceSum n / 2
def geodesicWienerBound (n : Nat) : Nat := mooreWienerBound n + 6

theorem moore_distance_sum_56 : mooreDistanceSum 56 = 197 := by
  norm_num [mooreDistanceSum]

theorem moore_wiener_bound_56 : mooreWienerBound 56 = 5516 := by
  norm_num [mooreWienerBound, mooreDistanceSum]

theorem geodesic_wiener_bound_56 : geodesicWienerBound 56 = 5522 := by
  norm_num [geodesicWienerBound, mooreWienerBound, mooreDistanceSum]

theorem moore_distance_sum_58 : mooreDistanceSum 58 = 207 := by
  norm_num [mooreDistanceSum]

theorem moore_wiener_bound_58 : mooreWienerBound 58 = 6003 := by
  norm_num [mooreWienerBound, mooreDistanceSum]

theorem geodesic_wiener_bound_58 : geodesicWienerBound 58 = 6009 := by
  norm_num [geodesicWienerBound, mooreWienerBound, mooreDistanceSum]

end Wiener58
```
