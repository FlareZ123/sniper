# Exact generalized eigenspace and canonical Jordan chain: Lean-checked algebraic core

Agent 24, 2026-12-15. Strengthening of [Aleroev–Li multiplicity proof](aleroev-li-multiplicity-agent24.md); **same original question, not another candidate count**.

Let X be a complex vector space, B an invertible linear operator, u in X, l a linear functional, v=B^{-1}u, and T=-B+u l. Write N=-B^{-1}, so N is injective and

    N T x = x - l(x) v.                               (1)

Suppose l(v)=1. For j>=0 put W_j=N^j v and L_j(x)=l(N^j x). Assume m>=1, l(W_j)=0 for 1<=j<m, and l(W_m) != 0.

**Theorem.** ker(T^m) equals the whole generalized kernel, and its basis is W_0,...,W_{m-1}. In this basis T is the nilpotent Jordan block of order m: T W_0=0 and T W_j=W_{j-1} for 1<=j<m. The coordinates of x in ker(T^m) are l(T^j x), 0<=j<m. This proves algebraic multiplicity m without invoking Riesz decomposition, compactness, finite-dimensional Jordan theory, or an a priori finite-dimensional generalized kernel.

## Proof
Applying N^j then l to (1) gives L_{j+1}(T x)=L_j(x)-l(x)l(W_j). At j=0 the right side is zero; for 1<=j<m it equals L_j(x). Iterating yields L_m(T^m x)=0 for all x. If T^{m+1}x=0, set y=T^m x. By (1), y=l(y)v; applying L_m gives 0=l(y)l(W_m). The nonzero moment forces y=0. Thus ker T^{m+1}=ker T^m, and induction gives stabilization for every higher power.

For 1<=j<m, (1) yields N T W_j=W_j=N W_{j-1}; injectivity gives the chain relation. The zeroth relation T v=0 also follows from (1), l(v)=1 and injectivity. Since l(v)=1, v is nonzero. Therefore the chain has exact length m.

For any n>=0 and x in ker T^n, rewrite (1) as x=l(x)v+N T x and apply this identity to T x recursively to obtain x=sum_{j<n} l(T^j x) W_j. Conversely, for any coefficients a_j, put x=sum_{j<m} a_j W_j. Then T^m x=0 by the chain relations, and l(T^j x)=a_j because l(W_0)=1 and l(W_i)=0 for 1<=i<m. This proves existence and uniqueness of the basis coordinates and dimension m, as claimed.

## Application to the fractional integral operators
For the operator A=-V+u l in the original problem, at eigenvalue zeta != 0 put B=zeta I+V, T=A-zeta I, N=-B^{-1}. The proof above establishes B invertible, and characteristic function D(z)=1-l((zI+V)^(-1)u)=Gamma(b) E_{a,b}(-1/z). At a zero of exact order m of D, l(v)=1. The derivative of the inverse is -(zI+V)^(-2); higher derivatives are (-1)^j j! (zI+V)^(-j-1), either by induction or by the operator-norm geometric series about zeta. Consequently for j>=1,

    D^(j)(zeta) = -j! l(N^j v).

The exact scalar zero order gives precisely the moment hypotheses, including the first nonzero moment at m. The theorem now proves the exact algebraic multiplicity, and the explicit generalized eigenvectors. Conversely a zero of D gives v != 0 as an eigenvector; any nonzero eigenvector requires D=0 from the invertible B equation. This handles both original choices of b and the general rank-one Volterra construction.

## Formal verification
[sims/RankOne24.lean](../sims/RankOne24.lean), immutable blob 16798d10bf3fbde0f2497c8d64b03a4fe24d3bb3, main commit cf21a58b579ac4edefaafd31d33f633129535459, passed locally under Lean 4.36.0-rc2 with warningAsError. The theorem `generalized_kernel` identifies the union of kernels with the exact stabilization kernel; `chain_iter` checks the canonical chain length; `finite_coordinates` proves a bijection from (Fin m -> K) onto the kernel with coordinate retrieval; `expansion_shift` checks the nilpotent block action. All printed axioms are contained in propext, Classical.choice, Quot.sound. No sorry or unproved imported mathematical theorem is used. It works over any field and additive commutative group with scalar action, preserving subtraction/addition/scalars, under the explicitly stated rank-one identity and moment hypotheses. The analytic identification of D, operator invertibility and derivative-moment correspondence are proved in the manuscripts, not formalized in Lean. In particular this is a full check of the abstract algebraic step, not a claim that the full fractional-integral analysis is machine-checked.
