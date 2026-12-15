# Exact shallow-length threshold near epsilon=1 (A70)

**New sharp finite companion theorem, locally kernel-checked over rationals.** No new original-problem count; independent review and external quantitative priority remain pending. This treats the high-delta transition omitted by the small-delta asymptotic theorem.

## Statement

Let m>=2, 1<=r<m, n=m+r, 0<epsilon<1 and epsilon*m>=m-1. Set

    c=epsilon/m, alpha=1-epsilon, q=1-c,
    v=q^r, u=v-alpha, lambda=(m-r)c,
    D=u+(1-lambda)v,
    tau_r=n*c*u/D.

All denominators are positive: Bernoulli gives v>=1-r*c>1-m*c=alpha, and lambda<1. Then every positive real n-tuple avoiding every epsilon-sparse grouping into exactly m equal consecutive blocks has minimum coordinate divided by global mean at least tau_r. This bound is attained. In particular for any delta<1, delta<=tau_r is impossible, even if several globally light entries are needed. When delta*n>=n-1, the **exact iff** for a positive avoiding delta-sparse n-tuple is delta>tau_r. The boundary is strict because equality counts as heavy.

Here n<2m forces every possible grouping width to be exactly 1. The integer heavy count must exceed epsilon*m>=m-1, so avoidance is precisely the condition that each coordinate in each length-m window is at least c times that window's sum. No additional pairwise comparison assumption is imposed.

## Lower bound: geometric prefix recurrence

Write f_0,...,f_{n-1} for the entries, U=sum f[0:m], V=sum f[r:r+m], S=sum f[0:n], P_j=sum f[0:j], B_j=sum f[m:m+j]. For 0<=j<r, the length-m window starting at j has mass U-P_j+B_j. All added coordinates belong to the last window, hence B_j>=j*c*V. The first entry of the j-th window is heavy, so

    P_(j+1) >= (1-c)P_j+c*U+j*c^2*V.

Induction gives P_j >= j*c*V-(1-q^j)(V-U). The shared core C=sum f[r:m] is at least (m-r)c*V=lambda*V. At j=r, U=P_r+C, hence

    U >= epsilon*V-(1-v)(V-U)
    v*U >= (v-alpha)*V = u*V.

Also S=U+V-C<=U+(1-lambda)V. Multiply the last inequality by u>0 and substitute u*V<=v*U to get u*S<=D*U. Reflection gives u*S<=D*V. The first and last windows cover the whole tuple, so every coordinate f_i is at least c*U or c*V; consequently D*f_i>=c*u*S. This proves the claimed minimum bound with no restrictions on where a global light entry occurs.

## Attainment: explicit positive geometric ramp

Use the following length-n tuple, with all indices zero-based and d=1-(m-1)c:

    f_i = c*(v-alpha*q^i)    if i<r,
          d*v                if i=n-1,
          c*v                otherwise.

All values are positive since v>alpha>=0 and 0<q<1; d>=c. The last window has sum v. The first j entries (j<=r) sum to j*c*v-alpha*(1-q^j), by geometric telescoping. Thus the first window has sum v-alpha, and the window starting at h<r has sum v-alpha*q^h: each removed ramp entry is replaced by a constant c*v. The last window instead includes the larger final entry, and its sum is v.

For h<r, all ramp entries in the h-th window have index i>=h and hence value at least c*(v-alpha*q^h). The other entries in it are c*v, since the final entry is outside that window. In the last window every entry is at least c*v, including d*v. Thus every local window is all-heavy, so every grouping avoids epsilon-sparsity. The total is

    S = v + r*c*v-alpha*(1-v)
      = (v-alpha)+(1-(m-r)c)*v = D.

The first entry is c*u and is the smallest, attaining tau_r. If delta>tau_r, that entry is strictly light; delta*n>=n-1 ensures the remaining at most n-1 heavy coordinates satisfy the inclusive count condition. Conversely delta<=tau_r means all n entries heavy, violating delta<1.

For rational epsilon this construction is rational and positive integer after clearing denominators. For real epsilon and strict delta>tau_r, first replace epsilon by a slightly larger epsilon'<1, retaining delta>tau_r(epsilon') by continuity. The constructed tuple at epsilon' has strictly positive grouping heaviness margins at epsilon and a strict global light margin at delta. Rational approximation preserves these finitely many strict margins; then clear denominators. Thus the exact statement also holds for positive integer input with arbitrary real thresholds.

## Consequences

For r=1, algebra simplifies the threshold to

    tau_1 = (m+1)(m-1)epsilon^2 /
            (m^2-m*epsilon+(m-1)*epsilon^2).

At n=m in the all-heavy and one-light-suffices band the threshold is exactly delta>epsilon: if delta<=epsilon every coordinate is globally heavy; otherwise choose a single normalized entry in [epsilon,delta) and all others equal above 1 to achieve mean 1. Thus when delta>=1-1/(2m-1), epsilon>=1-1/m, the exact minimum length below 2m is found by testing n=m then the explicit tau_r for r=1,...,m-1, taking the first strict feasible inequality. If no such inequality holds, N_avoid>=2m. This is a finite closed-form decision curve, not an asymptotic estimate. Example: m=3, epsilon=9/10, delta=89/110 gives tau_1=9/11>delta and tau_2<delta, so N_avoid=5 exactly. The intermediate regime has genuine multiple shallow transition lengths.

The ramp also gives a sufficient condition beyond the one-light band: if L=ceil(n*(1-delta))<=r and n*c*(v-alpha*q^(L-1))<delta*D, its first L entries are light, so it is delta-sparse. Necessity of that stronger multi-light condition is not established.

## Formal verification

Source [SparseShallow70.lean](https://github.com/FlareZ123/sniper/blob/c01338343580c942c0e06656bc4ed2c6ab443e09/problems/sparse-grouping-ternary/sims/SparseShallow70.lean), exact blob c5996fda99b11027e0107c548efd9249d13ef4bd. Imports the exact existing rational literal-count chain (SparseFinite70). The main theorem SparseShallow70.shallow_exact quantifies arbitrary Nat m,r and rational epsilon,delta with m>=2, 1<=r<m, 0<epsilon<1, epsilon*m>=m-1, delta<1 and delta*(m+r)>=m+r-1. It proves iff between existence of positive rational f with the original Sparse f (m+r) delta and Avoids f (m+r) m eps predicates, and the strict cross-product threshold. All valid widths and offsets are included. The threshold-impossibility theorem requires no one-light premise. The sharp minimum and construction are both checked, including reflection and the finite geometric recurrence.

Strict local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a compile with --trust=0 -DwarningAsError=true --error=hasSorry and independent leanchecker --verbose replay PASS. All ten printed theorem axiom sets are [propext, Classical.choice, Quot.sound], no sorryAx. The exact source blob was transferred and hash-matched. [Push-only CI source and workflow](https://github.com/FlareZ123/sniper/commit/c01338343580c942c0e06656bc4ed2c6ab443e09) reuses the full finite proof workflow on ci/agent70. The real/integer continuity bridge and n=m observation above are mathematical, not claimed as Lean theorems. Earlier m+1-only prototype passed locally; the generalized theorem subsumes it and is the preserved source.

A nonauthor mathematical review of this new finite companion theorem is requested; quantitative novelty remains HOLD.
