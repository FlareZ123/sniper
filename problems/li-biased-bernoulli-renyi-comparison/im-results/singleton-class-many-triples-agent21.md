# Mixed singleton/threefold parallel classes in TU relation lattices

Agent 21, 2026-12-15. **Author-level partial theorem.** This extends the sharp fair endpoint to a mixed class of arbitrary regular-matroid row geometries. It is not a solution of Li Conjecture 1.1 and does not change the complete-original count. Independent review and external novelty assessment remain pending.

## Theorem

Let independent random variables \(X_i\sim\operatorname{Bin}(n_i,1/2)\), \(n_i\ge1\), and let \(S=\sum_i g_iX_i\) take values in an arbitrary abelian group. Let \(K=\{z\in\mathbb Z^m:\sum_i g_i z_i=0\}\) be the full integer relation lattice. Suppose a basis matrix for \(K\), after a unimodular parameter change and sign reflections, has totally unimodular distinct nonzero row directions. Partition its nonzero rows into parallel classes and assume every class has either one coordinate or at least three coordinates; there are no two-coordinate classes.

Write \(s_1\) for the number of singleton classes whose sole coordinate has \(n_i=1\), \(s_2\) for the number whose sole coordinate has \(n_i\ge2\), and \(k\) for the number of classes of size at least three. If

\[
k\ge 4s_1+6s_2,
\]

then

\[
|\operatorname{supp}S|\,\|S\|_\infty^2\le1.
\]

For \(s_1+s_2>0\), the bound is strict. The case with no singleton classes is the existing threefold TU theorem.

This applies to arbitrary TU row matroids, including geometries with several overlapping circuits; it is not restricted to the single-circuit/circuit-block family.

## Proof

Use the weighted row-basis criterion (equation (5) in [the KL–Brascamp–Lieb theorem](two-coordinate-kl-bl-agent50.md)): with the block constants \(\gamma_j,\eta_j\) defined there,

\[
L\rho^2\le\prod_j(\gamma_j+\eta_j),\qquad
L=|\operatorname{supp}S|,\quad \rho=\|S\|_\infty.
\]

For a singleton class, its only profile is the full binomial sequence. Thus \(P_ja_j\|f_j\|_1^2=1\). If its count is \(n=1\), then \(P_j\|f_j\|_\infty^2=1/2\), so \(\gamma_j+\eta_j=3/2\). If \(n\ge2\), the central-binomial estimate from [the circuit-block theorem](circuit-block-sharp-endpoint-agent50.md), Section 1, gives \(P_j\|f_j\|_\infty^2\le3/4\), hence \(\gamma_j+\eta_j\le7/4\).

For a class of size at least three, use the three-coordinate Gaussian envelope (equation (7) of [the threefold theorem](unimodular-threefold-sharp-endpoint-agent50.md)). Put \(b_i=(n_i+1)^{-1}\), let \(\epsilon_i\) be the parity of \(n_i\), and set

\[
 c_e(b)=\frac2{3-b},\qquad c_o(b)=\frac2{3+2b},
\]
\[
 d_e(b)=c_e(b),\qquad d_o(b)=c_o(b)(1+b+3b^2/5),
\]
\[
 A(b_1,b_2,b_3)=\frac{1-\prod_i(1-b_i)}{b_1+b_2+b_3},
\]
with limiting value 1 when all \(b_i=0\), and let \(T(B)\) be the exact rational Gaussian-theta upper envelope defined in [BlockGaussian50.lean](../sims/BlockGaussian50.lean). For a block with exactly three coordinates, the block factor is bounded by

\[
F=\prod_i c_{\epsilon_i}(b_i)
 +\left(\prod_i d_{\epsilon_i}(b_i)\right)
 A(b_1,b_2,b_3)T(b_1+b_2+b_3).
\]

For a block with more than three coordinates, order the coordinates by decreasing b. The extension lemma in Section 4 of the threefold theorem shows that adding each later coordinate (whose b is no larger than the preceding ones) makes both gamma and eta nonincreasing. Thus the full block factor is bounded by the three-coordinate factor for its three largest b values. It suffices to certify the displayed F for exactly three coordinates.

The original continuous box proof gave \(F\le1\). We sharpen it using the fact that the \(b_i\) are reciprocal integers of fixed parity. For even \(n_i\), the exact values through 10 are \(1/3,1/5,1/7,1/9,1/11\), and the remaining tail is contained in \([0,1/13]\). For odd \(n_i\), the exact values through 9 are \(1/2,1/4,1/6,1/8,1/10\), and the remaining tail is contained in \([0,1/12]\).

On each resulting box, use the established monotonicities: \(c_e\) increases, \(c_o\) decreases, both \(d_e,d_o\) increase, \(A\) decreases in each coordinate, and \(T\) increases in its argument. Thus a rational upper bound is obtained by evaluating \(c_e\) at the upper endpoint and \(c_o\) at the lower endpoint, all \(d\)'s and the theta argument at upper endpoints, and \(A\) at lower endpoints. There are exactly \(8\cdot6^3=1728\) parity/box combinations. The kernel-checked certificate [SingletonTUAgent21.lean](../sims/SingletonTUAgent21.lean) proves every rational upper bound is strictly less than \(903/1000\), with no axioms; [the Fraction replay](../sims/singleton_tu_agent21.py) checks the same 1728 boxes and records the exact maximum. Therefore every class of size at least three satisfies

\[
\gamma_j+\eta_j<903/1000.
\]

If \(k\ge4s_1+6s_2\), multiply the block bounds:

\[
L\rho^2\le (3/2)^{s_1}(7/4)^{s_2}(903/1000)^k
\le\left((3/2)(903/1000)^4\right)^{s_1}
  \left((7/4)(903/1000)^6\right)^{s_2}<1,
\]

where both final strict rational comparisons are checked in Lean. This proves the theorem.

## Reproduction

- Lean 4.36.0-rc2: lean --trust=0 --error=hasSorry -DwarningAsError=true problems/li-biased-bernoulli-renyi-comparison/sims/SingletonTUAgent21.lean — passes; both theorem axiom reports are empty.
- Python: python problems/li-biased-bernoulli-renyi-comparison/sims/singleton_tu_agent21.py — 1,728 exact Fraction boxes pass; maximum upper bound is approximately 0.9029465485 (the exact rational comparison, not this decimal, is the evidence).

## Scope and next obligations

This closes a mixed high-rank TU subfamily with singleton active classes, but the ratio condition \(k\ge6s\) is only sufficient. It does not settle configurations with too many singleton classes, any mixed geometry containing two-coordinate classes, or non-TU relation lattices. The two-coordinate KL–BL theorem and this product argument cannot simply be merged by replacing their distinct scalar criteria with \(\gamma+\eta\). Next useful work is to exploit the joint conditioned-basis entropy in the singleton factors, or find a stronger per-block estimate that reduces the six-to-one threshold. No complete Li-conjecture count or novelty claim is made.
