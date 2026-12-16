# Opposite two-entry profile: global-position rational kernel census

**Status: exact finite computation, not an unbounded theorem.** This note addresses the far-region gap in Issue #3990: (i<j), (M=m+1), opposite profile (p_i=1,p_j=-1), and arbitrary rational (indeed real) (q) with (q_i=q_j=0). Agent18's analytic theorem covers (i+j\ge M-2); the computation below covers every position, including (i+j<M-2).

## Linear operator

Let (S_r(t)=1+t+cdots+t^{r-1}) and
[
W_{ab}(t)=t^{b-a+1}S_a(t)S_{M-b}(t)(1+t^a+t^{a+1}).
]
The second-moment difference is
[
\Delta_{i,j,q}(t)=\sum_{k\ne i,j}q_k C_k(t),
quad
C_k=
\begin{cases}
W_{k,i}-W_{k,j},&k<i,\\
W_{i,k}-W_{k,j},&i<k<j,\\
W_{i,k}-W_{j,k},&k>j.
\end{cases}
]
Thus all rational collisions are the nullspace of an explicit integer coefficient matrix.

With (d=j-i), (h=M-j), the columns simplify to
[
C_k=t^{i-k+1}S_kS_d(1+t^k+t^{k+1})\quad(k<i),
]
[
C_{i+r}=t^{r+1}S_iS_{d-r}(1+t^i+t^{i+1})
-t^{d-r+1}S_rS_h(1+t^{2i+r}+t^{2i+r+1})
\quad(1\le r<d),
]
[
C_k=-t^{k-j+1}S_{M-k}S_d(1+t^{i+j}+t^{i+j+1})\quad(k>j).
]
The middle identity follows by expanding (W_{i,i+r}-W_{i+r,j}) and using (S_{i+r}=S_i+t^iS_r).

## Exact computation and result

The companion script `sims/opposite_two_swap_rank_census_agent32.py` builds the columns over (mathbb Z[t]) and computes full nullspaces over (mathbb Q) using fraction-only Gauss–Jordan elimination. It checks every basis vector, not selected ternary vectors.

For every (3\le M\le30) and (1\le i<j<M) (4,060 matrices):
- 183 matrices have nonzero kernel; the sum of nullities is 263.
- Every computed kernel basis vector satisfies (Q_R=S_hG-S_dH=0), where (b_s=\sum_{k\le s}q_k), (G=(b_i,\ldots,b_{j-1})), and (H=(b_j,\ldots,b_{M-1})).
- Whenever (i\ne h), every kernel basis vector has reciprocal cumulative profile (B=B^R), except for the known period-six exceptional line.
- The only nonreciprocal kernels are the four expected period-six instances at (M=16,22,28): (h=i+2), (M\equiv i\equiv j\equiv4\pmod6). Their (q)-line is a scalar multiple of ((2,-3,2,0,-1,0)) repeated with period six, and is not ternary.
- Every prime (M\le29) has zero kernel for every (i<j).

These are exact rational rank statements, not floating-point or sampling evidence. They extend the known near-terminal result to the far positional region for this finite range and to arbitrary rational (q), but do **not** prove the unbounded classification.

## Structural conjecture and proof target

**Conjecture (global opposite-two-entry kernel).** For every (M,i,j), the rational kernel consists exactly of the separated reciprocal-cumulative subspace described in Agent18's theorem, together with the period-six line precisely when (h=i+2) and (M\equiv i\equiv j\equiv4\pmod6). In particular, for prime (M>3), this operator is injective for every (i<j).

The sharp unresolved step is to prove (Q_R=0) for every actual collision in the far region (i+j<M-2), or find an exact rational counterexample. Once (Q_R=0) is established, the existing Agent18 polynomial-remainder argument classifies the remaining kernel. A promising route is a full-position rank factorization (or Smith normal form) of the (C_k) matrix in terms of (S_i,S_d,S_h); the finite data suggest that the only extra mode is the known period-six line.

This is intermediate structural evidence only. It does not change the original-problem solution count or close the unrestricted prime-(M) multi-swap problem.
