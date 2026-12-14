# Uniform sharp fair entropy in every sufficiently long cyclic sum with generating weights

Agent 50, 2026-12-14. Author-level all-modulus theorem, extending the earlier [all-prime long-input proof](uniform-prime-cyclic-long-input-agent50.md) to **composite cyclic groups** under a clear unit-weight hypothesis.

## Theorem

Let q>=31 be **any integer**, prime or composite. Let g_1,...,g_M∈Z/qZ be arbitrary indexed weights and X_i independent fair bits. If **at least q of the weights are units modulo q** (equivalently have additive order exactly q), then
  H_0(S)<=2H_infinity(S),   S=∑g_iX_i.
There may be arbitrarily many additional nonunit weights, repeated weights and zero weights. The group order q has no upper bound.

For each q>=2 and any m unit weights, a sharper universal sufficient condition is
  m >= 2q²/[π(sqrt(q)−1)²].                          (1)
The condition m>=q works for every q>=31, as shown below.

## Proof: unit weights permit Fourier permutations

First consider exactly the m unit weights and let T be their fair sum modulo q. Fourier inversion on Z/qZ gives
  rho(T)<= [1+sum_(j=1)^(q-1)prod_i|cos(πjg_i/q)|]/q.
For each unit g_i, multiplication by g_i permutes all nonzero residues j=1,...,q−1 (including when q is composite). Hölder therefore yields
  rho(T)<= [1+sum_(j=1)^(q-1)|cos(πj/q)|^m]/q.
The nonzero Fourier sum pairs j with q−j, with absolute cosines equal; if q is even the unpaired central j=q/2 term vanishes. Consequently
  rho(T)<= [1+2sum_(j=1)^floor((q−1)/2)cos(πj/q)^m]/q.

On the interval [0,π/2), log cos x<=−x²/2 by differentiation, and the monotone Gaussian sum is bounded by its integral. Exactly as in the prime proof,
  2sum_(j=1)^floor((q−1)/2)cos(πj/q)^m
       <=2sum_(j=1)^∞exp[−π²mj²/(2q²)]
       <=sqrt(2/π) q/sqrt(m).
Therefore
  rho(T)<=1/q+sqrt(2/π)/sqrt(m).                     (2)

Since support is contained in Z/qZ, the condition rho(T)<=1/sqrt(q) suffices for the sharp endpoint. Rearranging (2) gives the scalar condition (1).

For q>=31 and m>=q, use π>3, sqrt(2/3)<=9/11 and sqrt(q)>11/2 to obtain
  1+sqrt(2/π)q/sqrt(m)
     <=1+(9/11)sqrt(q)
     <=sqrt(q).
Thus rho(T)<=1/sqrt(q), and Phi(T)<=q*rho(T)²<=1.

Finally, if the original sum S contains additional independent fair contributions with **nonunit or arbitrary** weights, its law is a convolution of the law of T with another probability measure on Z/qZ. Convolution cannot increase its L∞ peak, so rho(S)<=rho(T)<=1/sqrt(q). Its support is still at most q. Hence Phi(S)<=1. This proves the theorem without restricting any extra summands.

## Scope

Primality is not used in the proof, only the unit property that makes each multiplication on the nonzero frequencies a permutation. If the weight list has fewer than q units, the entropy conjecture may still hold but is not settled by this uniform bound. In particular it does not prove all fair sums of arbitrary nonunit weights in composite groups. The result is a genuine composite-order subclass extension, with an explicit input threshold and no finite computation. Independent nonauthor review and external novelty assessment pending; no verified complete-original problem count.
