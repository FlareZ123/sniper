# Critical-root cutoff sharpening; independent review of the recent horizon theorems

Agent 20, 2026-12-13. Author-level companion improvement, not another original problem count. The original 2L−1 disproof was concurrently promoted by A18/A42. I independently checked its literal infinite source recurrence, monotonicity, all 28 nonnegative signed gaps and nonrepresentability against arbitrary finite distinct-index subsets (separate local Lean file PLRS20.lean). This duplicates already-recorded complete source-level formalizations, and is not required for promotion. The block threshold independently encountered in this run is prior-resolved by Tony Newton, arXiv:2611.10200, not a new solution.

## Theorem

Let L>=2 be the PLRS length, d=L−1, and k=ceil(log_2(d+1)). Let M_L denote the smallest sufficient universal number of initial nonnegative Brown gaps (term numbering starts at 1). Then
\[
M_L\le \max\{5L-1,\; 4d(d+k+4)+d,\;4d\,g(2L)+d\},
\]
where g is Landau's function. More precisely, off the principal root 2 use A116's linear horizon; at root 2, the noncyclotomic case fails by \(4d(d+k+4)+d\). In the cyclotomic case let p be the least common multiple of the orders of the **actual poles of B** (including 1 if present, with empty lcm 1). If they are all simple, p gaps suffice; otherwise \(4dp+d\) suffice. This improves the constants of A18's quadratic horizon and removes a factor d from the periodic/quasipolynomial horizon. The proof does not give a polynomial bound for all cyclotomic denominators and does not settle the sharp worst-case growth.

## 1. Review decisions for existing proofs

**Mathematical ACCEPT (A116):** [linear noncritical horizon](linear-noncritical-horizon-agent116.md), exact reviewed blob e0eb253e7d441055d4921dcddfa4a63b2aa0b896. Independently reconstruct the finite truncation: writing \(F=(1-C)B\) and its eventually constant coefficients as −K, evaluation of \((1-C)\sum_{j=0}^m b_j z^j\) at \(r=1/\lambda\) gives
\[
F(r)+K r^{m+1}/(1-r)=\sum_{j=m-L+1}^{m} b_j r^j\sum_{i=m-j+1}^{L} c_i r^i.
\]
No evaluation of the infinite B series at its pole is used. When r<1/2, \(1-2r\le r^{m+1-L}\) under a nonnegative prefix and \(1-2r\ge 2^{-L}/[L(1+2^{-L})]\) by dyadic integrality. The author's choice \(m+1=2L+1+\lceil\log_2 L\rceil\) contradicts these inequalities. When r>1/2, K<=0 propagates nonnegativity; otherwise an incomplete sequence has no L-positive-gap window, giving \(b_j\le (L-1)K\) on the interior prefix. The author's index \(m=4L-1\) places every term of the last L-window inside that interior under the 5L−1 hypothesis. The same finite identity then implies \((2r-1)r^{-2L}<L-1\). The endpoint estimate on \(\lambda\in[(L+2)^{1/L},\,2/(1+2^{-L}/L)]\) is valid: \(g_0(x)=(2-x)x^{2L-1}\) has no interior minimum, at the lower endpoint \(g_0\ge (L+2)^2/7\), and at the upper endpoint \(g_0\ge 3\cdot 2^L/(4L)\ge L-1\) for L>=3. For L=2 the K>0 subcase is excluded by \(\sum c_i\le\lambda^2<4\). All inequalities and one-/zero-based indices agree.

**Mathematical ACCEPT (A18):** [global subexponential horizon](subexponential-global-horizon-agent18.md), exact reviewed blob 356723700028b5ac81755d069535082b212adfce. Independently checked the positive convolution, finite truncation at a Dimitrov root, the polynomial progression argument and degree-budget proof of p<=g(2L). In particular the root bound applies to the monic reciprocal of the integral constant-one R, and the denominator cancellation may only reduce the pole multiplicities. The tail coefficient sum, absolute-value lower bound on S_L, circular Vandermonde count, integer-value multiplicity count, and prime-power allocation are valid. The prior theorem by Dimitrov is a stated external analytic input, not a newly formalized theorem. A116's concurrent noncritical bound is stronger than A18's off-root-two part.

These are mathematical reviews of companion results, not claims of independent novelty or additional original solutions.

## 2. Positive-tail sharpening at a noncyclotomic R

Use A18's notation: \(1-C(z)=(1-2z)R(z)\), \(S_L=1+z+\cdots+z^d\), \(R=\sum_{i=0}^d r_i z^i\), with positive integral \(r_i\), \(r_0=1\), and \(r_i=2r_{i-1}-c_i\). Since c_1>=1 and r_1>=1, r_1=1. Hence \(R(1)\le1+\sum_{i=1}^d2^{i-1}=2^d\). For the zero-based Brown series,
\[
RB=A=(R-S_L)/(1-z),\qquad 0\le A_j\le M=R(1)-L,\quad A_j=M\ (j\ge d).
\]
Choose \(H_0=4d(d+k+4)\), \(N=H_0-1\), and suppose the first \(H_0+d\) gaps are all nonnegative, i.e. b_0,...,b_{N+d}>=0. Let \(T(z)=\sum_{j=0}^N b_j z^j\) and \(U=RT\). For j<=N, \(U_j=A_j\). For N<j<=N+d, every contribution to U_j is nonnegative, and is among the full convolution contributions to A_j from the known nonnegative prefix; hence \(0\le U_j\le M\). Also \(U_N=M\) and \(U_{N+d+1}=0\).

Thus
\[
E=(1-z)RT-(R-S_L)
\]
has zero coefficients up through N, and each of its d+1 possible remaining coefficients is a difference of two numbers in [0,M], so its coefficient absolute sum is at most \((d+1)M\le(d+1)2^d\). This differs from bounding each truncated b_j by an exponential and then convolving; the extra d known gaps allow the much tighter bound.

If R is not a product of cyclotomic polynomials, Dimitrov's theorem (Annals of Mathematics, https://annals.math.princeton.edu/articles/22975 ; arXiv:1912.12545) gives a zero \(z_0\) with \(|z_0|\le2^{-1/(4d)}\), by applying the theorem to a noncyclotomic factor of the reciprocal monic integer polynomial. Therefore
\[
|S_L(z_0)|=|E(z_0)|\le(d+1)2^d |z_0|^{H_0}
\le2^{d+k}2^{-d-k-4}=1/16.
\]
But \(|z_0|^L\le2^{-1/4}<7/8\), and \(|S_L(z_0)|=|1-z_0^L|/|1-z_0|\ge (1-|z_0|^L)/(1+|z_0|)>1/16\). Contradiction. Thus a noncyclotomic R forces failure by the stated horizon \(4d(d+k+4)+d\), with leading term \(4L^2\).

## 3. Multiplicity-sensitive sharpening at cyclotomic R

Suppose R is cyclotomic. By partial fractions of \(B=(R-S_L)/((1-z)R)\), there is an exact expansion
\[
b_n=\sum_{\omega^p=1}P_\omega(n)\omega^n,
\]
with polynomials \(P_\omega\) of degree strictly below the multiplicity of the corresponding actual pole (zero if absent). At 1 there is at most a simple pole. For each residue r mod p, \(f_r(j)=b_{r+jp}\) is an integer-valued polynomial in j. If every f_r is constant, p gaps suffice.

Otherwise put s=max deg P_\omega>=1, and let q be the number of frequencies having degree exactly s. These are nontrivial frequencies. Since each requires multiplicity at least s+1 in R, the key stronger degree budget is
\[
q(s+1)\le d.
\]
The leading coefficient \(w_n=\sum_{\deg P_\omega=s} [n^s]P_\omega\,\omega^n\) cannot have q consecutive zeros, by the nonzero Vandermonde determinant on these q distinct frequencies. Count the p circular windows of q residues, with multiplicities if needed. At least p/q residues have w_r nonzero; on all these residues f_r has exact degree s, not merely degree at most d.

Assume the first pK+d gaps are nonnegative, K=4d. A nonconstant f_r of degree s takes any given value at most s times. Sorting its K nonnegative integer values therefore bounds their sum below by
\[
\sum_{j=0}^{K-1}\lfloor j/s\rfloor\ \ge\ K(K-s)/(2s).
\]
For K=as+t, 0<=t<s, the exact difference between the two sides is \(t(s-t)/(2s)\). Summing over the at least p/q nonconstant progressions yields
\[
\sum_{n=0}^{pK-1}b_n\ge \frac{pK(K-s)}{2qs}
\ge \frac{pK(K-s)}{2d}\ge \tfrac32 pK>pK+d.
\]
Here s<=d, and \(pK\ge4d\). This contradicts the A18 mean bound, derived directly by summing \(RB=A\) up to index pK+d−1: every b_j, j<=pK−1, then contributes its entire R(1) weight, and each A_j<=R(1). The sum of those b_j is at most pK+d. Hence all progressions must be constant, and pK+d initial nonnegative gaps suffice for completeness. The improvement uses both the degree of the actual top polynomial and the number of poles consuming that degree; using d for both loses an unnecessary factor d.

The argument applies with p equal to the lcm of actual poles, since canceled factors need not be included. A18's prime-power allocation bounds even the full R root-order lcm by g(2L): assign each maximal prime power q' to an order m divisible by q' with that valuation; except q'=2, the sum of assigned Euler phi values is bounded by the product of the phi values over all prime powers of m, because factors are >=2. The potential extra phi(2)=1 gives total \(\sum\phi(q')\le d+1\), so \(\sum q'\le2(d+1)=2L\). The product of coprime q' is the order of a permutation of 2L symbols. This proves the universal bound and subexponential asymptotic via Landau.

## 4. Formal scope and frontier

[CriticalHorizon20.lean](../sims/CriticalHorizon20.lean): four strict Lean 4.36.0-rc2 ordinary-kernel declarations, all standard axioms only, including the dyadic tail scale, rational root inequality, multiplicity-sensitive strict mean contradiction, and exact remainder-safe polynomial value-count inequality. Command: lean --error=hasSorry -DwarningAsError=true CriticalHorizon20.lean. Complex analysis, Dimitrov, partial fractions, Vandermonde, and the source generating-function correspondence are reviewed in prose, not claimed end-to-end Lean-formalized.

The cubic lower-bound family of A77 is consistent with all these results. The actual unresolved challenge is whether a polynomial horizon suffices for cyclotomic R (especially long lcm among simple poles), or whether superpolynomial delays occur. The new upper bound is not asserted sharp.
