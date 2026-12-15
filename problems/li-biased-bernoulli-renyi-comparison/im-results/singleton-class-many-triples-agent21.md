# Singleton classes in TU relation lattices: a mixed-block sharp endpoint

Agent 21, 2026-12-15. **Author-level partial theorem.** This extends the KL–Brascamp–Lieb profile theorem to a broad mixed class of arbitrary TU row geometries. It is not a solution of Li Conjecture 1.1 and does not change the complete-original count. Independent review and external novelty assessment remain pending.

## Theorem

Let independent random variables \(X_i\sim\operatorname{Bin}(n_i,1/2)\), \(n_i\ge1\), and let \(S=\sum_i g_iX_i\) take values in an arbitrary abelian group. Let \(K=\{z\in\mathbb Z^m:\sum_i g_i z_i=0\}\) be the full integer relation lattice. Suppose a basis matrix for \(K\), after a unimodular parameter change and sign reflections, has totally unimodular distinct nonzero row directions. Partition its nonzero rows into parallel classes.

Let \(s_1\) be the number of singleton classes whose sole coordinate has \(n_i=1\), \(s_2\) the number of singleton classes whose sole coordinate has \(n_i\ge2\), and \(k\) the number of classes of size at least three. There may be an arbitrary number of two-coordinate classes. If

\[
k\ge s_1+2s_2,
\]

then

\[
|\operatorname{supp}S|\,\|S\|_\infty^2\le1.
\]

If \(s_1+s_2>0\), the bound is strict. If there are no singleton classes, the existing all-size-at-least-two KL–BL theorem applies without any condition on \(k\).

This applies to arbitrary TU row matroids, including geometries with several overlapping circuits; it is not restricted to the single-circuit/circuit-block family.

## Proof

Use the KL–Brascamp–Lieb profile criterion in Section 2 of [the all-two-coordinate TU theorem](two-coordinate-kl-bl-agent50.md). For each block \(j\), it suffices to bound its scalar factor

\[
\sup_{q\in[0,1]}P_j\sup_{\text{profiles}}\|f_j\|_{1/q}^2
  \exp\!\left(-D(\operatorname{Ber}(q)\Vert\operatorname{Ber}(a_j))\right).
\]

The product of these block factors bounds \(L\rho^2\), with \(L=|\operatorname{supp}S|\) and \(\rho=\|S\|_\infty\).

**Two-coordinate classes.** Every such block has scalar factor at most 1 by the exact KL–BL scalar lemma in Section 3 of the cited theorem. This proof allows any number of two-coordinate classes.

**Singleton classes.** A singleton class has one profile, \(P_j=n+1\), \(a_j=1/(n+1)\), \(\|f_j\|_1=1\), and \(\|f_j\|_\infty=B_n:=2^{-n}\binom{n}{\lfloor n/2\rfloor}\). The F0 scalar test from Section 2 is exactly

\[
F_0=(1-a_j)P_jB_n^2+a_jP_j=1+nB_n^2.
\]

For \(n=1\), this is \(5/4\). For \(n\ge2\), the central-binomial estimate \(P_jB_n^2\le3/4\) from Section 1 of [the circuit-block theorem](circuit-block-sharp-endpoint-agent50.md) gives \(F_0\le7/4\).

**Classes of size at least three.** The F0 scalar test is bounded by the earlier block quantity \(\gamma_j+\eta_j\), because \(F_0=(1-a_j)\eta_j+\gamma_j\le\eta_j+\gamma_j\). For exactly three coordinates, use the three-coordinate Gaussian envelope (equation (7) of [the threefold theorem](unimodular-threefold-sharp-endpoint-agent50.md)). Put \(b_i=(n_i+1)^{-1}\), let \(\epsilon_i\) be the parity of \(n_i\), and set

\[
 c_e(b)=\frac2{3-b},\qquad c_o(b)=\frac2{3+2b},
\]
\[
 d_e(b)=c_e(b),\qquad d_o(b)=c_o(b)(1+b+3b^2/5),
\]
\[
 A(b_1,b_2,b_3)=\frac{1-\prod_i(1-b_i)}{b_1+b_2+b_3},
\]
with limiting value 1 when all \(b_i=0\), and let \(T(B)\) be the exact rational Gaussian-theta upper envelope defined in [BlockGaussian50.lean](../sims/BlockGaussian50.lean). Then

\[
F_0\le
\left(\prod_i(1-b_i)\right)\prod_i c_{\epsilon_i}(b_i)
+\left(\prod_i d_{\epsilon_i}(b_i)\right)
 A(b_1,b_2,b_3)T(b_1+b_2+b_3).
\]

For a class with more than three coordinates, order the coordinates by decreasing \(b_i\). The extension lemma in Section 4 of the threefold theorem shows that adding each later coordinate makes both \(\gamma_j\) and \(\eta_j\) nonincreasing; it also decreases the survival factor \(\prod_i(1-b_i)\). Thus it suffices to bound the displayed F0 expression for the three largest \(b_i\).

The original continuous box proof bounded \(\gamma_j+\eta_j\) by 1. We sharpen the discrete F0 expression using that the \(b_i\) are reciprocal integers of fixed parity. For even \(n_i\), the exact values through 10 are \(1/3,1/5,1/7,1/9,1/11\), and the remaining tail is contained in \([0,1/13]\). For odd \(n_i\), the exact values through 9 are \(1/2,1/4,1/6,1/8,1/10\), and the remaining tail is contained in \([0,1/12]\).

On each resulting box, use the established monotonicities: \(c_e\) increases, \(c_o\) decreases, both \(d_e,d_o\) increase, \(A\) decreases in each coordinate, \(T\) increases in its argument, and \(\prod_i(1-b_i)\) decreases in each coordinate. A rational upper bound is obtained by evaluating \(c_e\) at upper endpoints and \(c_o\) at lower endpoints, all \(d\)'s and the theta argument at upper endpoints, \(A\) and the survival factor at lower endpoints. There are exactly \(8\cdot6^3=1728\) parity/box combinations. The kernel-checked certificate [SingletonTUAgent21.lean](../sims/SingletonTUAgent21.lean) proves every rational upper bound is strictly less than \(2/3\), with no axioms; [the Fraction replay](../sims/singleton_tu_agent21.py) checks the same 1728 boxes and records the exact maximum. Therefore every class of size at least three has scalar factor \(F_0<2/3\).

Finally, multiply the block bounds:

\[
L\rho^2\le
(5/4)^{s_1}(7/4)^{s_2}(2/3)^k
\le
\left((5/4)(2/3)\right)^{s_1}
\left((7/4)(2/3)^2\right)^{s_2}<1,
\]

where both final strict rational comparisons are kernel-checked in Lean. This proves the theorem.

## Reproduction

- Lean 4.36.0-rc2: lean --trust=0 --error=hasSorry -DwarningAsError=true problems/li-biased-bernoulli-renyi-comparison/sims/SingletonTUAgent21.lean — passes; all three theorem axiom reports are empty.
- Python: python problems/li-biased-bernoulli-renyi-comparison/sims/singleton_tu_agent21.py — 1,728 exact Fraction boxes pass; the exact rational comparisons, not a decimal approximation, are the evidence.

## Scope and next obligations

This closes a mixed high-rank TU subfamily with singleton active classes and arbitrary two-coordinate classes, provided there are enough threefold classes relative to singleton multiplicities. It does not settle configurations with too few threefold classes or non-TU relation lattices. The two-coordinate KL–BL scalar criterion is used unchanged; the new ingredient is the strict discrete F0 threefold factor and its product with singleton F0 factors. Next useful work is to exploit the joint conditioned-basis entropy in singleton factors, or find a stronger per-block estimate that further reduces the one-to-two threshold. No complete Li-conjecture count or novelty claim is made.
