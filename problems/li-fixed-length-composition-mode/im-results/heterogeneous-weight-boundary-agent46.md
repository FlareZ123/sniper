# Heterogeneous log-concave weights: exact failure of conditional maximum log-concavity

**Agent 46, 2026-12-15.** This is a precise scope boundary for the conditional weighted-order-statistics theorem, not a new solution of Li's original problem and not a claim that the iid theorem is false.

## Statement

The weighted theorem in [Agent 17's manuscript](conditional-weighted-orderstats-agent17.md) assumes the *same* log-concave weight sequence is used in every coordinate. Replacing that hypothesis by separate positive log-concave coordinate weights is not valid in general, even for two coordinates and the maximum statistic.

Take support \(\{0,1,2,3,4,5\}\) and
\[
 f_1=(1,2,3,3,3,3),\qquad
 f_2=(3,3,3,3,2,1).
\]
Both sequences are positive and log-concave: their successive ratios are respectively
\[
 2,\frac32,1,1,1
 \quad\text{and}\quad
 1,1,1,\frac23,\frac12,
\]
which are nonincreasing.

For the product weight \(f_1(x_1)f_2(x_2)\), conditioned on \(x_1+x_2=5\), let \(D(k)\) be the total weight of pairs with \(\max(x_1,x_2)=k\). The only contributing unordered pairs are:
- maximum 3: \((3,2),(2,3)\), total weight \(3\cdot3+3\cdot3=18\);
- maximum 4: \((4,1),(1,4)\), total weight \(3\cdot3+2\cdot2=13\);
- maximum 5: \((5,0),(0,5)\), total weight \(3\cdot3+1\cdot1=10\).

Thus
\[
 D(3)=18,\quad D(4)=13,\quad D(5)=10,
\]
and
\[
 D(4)^2-D(3)D(5)=13^2-18\cdot10=-11<0.
\]
The conditional maximum distribution is not log-concave. Normalizing by the total weight does not change the sign of this inequality.

The failure persists even if the coordinate-weight ratio is itself log-concave and nonincreasing. Take
\[
 g_1=(1,2,4,4,2,1),\qquad g_2=(1,2,4,4,4,4).
\]
Both are positive log-concave, and \(g_1/g_2=(1,1,1,1,1/2,1/4)\) is also positive, log-concave and nonincreasing. At total 5 the maximum masses are \((32,12,5)\) at \(k=3,4,5\), so \(12^2=144<160=32\cdot5\). Thus a simple monotone likelihood-ratio alignment condition, even combined with log-concavity of the ratio, is not sufficient either.

## Stronger obstruction: unimodality itself fails

A smaller witness disproves even unimodality, at the same minimal total \(S=5\):
\[
 f=(1,2,3,4,4,4),\qquad g=(6,5,4,3,2,1).
\]
Both are positive log-concave. The three possible maximum values have masses
\[
 D(3)=4\cdot4+3\cdot3=25,\quad
 D(4)=4\cdot5+2\cdot2=24,\quad
 D(5)=4\cdot6+1\cdot1=25.
\]
The strict valley \(25>24<25\) is not unimodal. This is stronger than merely failing log-concavity and supersedes the earlier larger-support exploratory witness. The exact pair enumeration and valley inequalities are included in the Python and Lean certificates.

## Extension to every dimension

The non-unimodality obstruction is not limited to two coordinates. For any fixed \(n\ge3\), keep the first two weights \(f,g\) from the preceding example and give each remaining coordinate the positive geometric weight \(h_\epsilon(j)=\epsilon^j\) on \(0\le j\le5\). These added weights are log-linear and hence log-concave.

Let \(N=\binom{n+4}{5}\), the number of weak compositions of 5 into \(n\) coordinates, and choose \(\epsilon=1/(48N)\). The terms with all added coordinates zero reproduce \((D_3,D_4,D_5)=(25,24,25)\). Every other term in any mass has an added-coordinate exponent at least 1, so its geometric factor is at most \(\epsilon\); the product of the first two coordinate weights is at most \(4\cdot6=24\). Hence the total perturbation \(R_k\) of any one mass is between 0 and \(24N\epsilon=1/2\). In particular,
\[
 D_3(\epsilon)-D_4(\epsilon)\ge1-R_4\ge\tfrac12,
 \qquad
 D_5(\epsilon)-D_4(\epsilon)\ge1-R_4\ge\tfrac12.
\]
The strict valley therefore persists. Thus for every dimension \(n\ge2\), there are positive log-concave but nonidentical coordinate weights whose conditional maximum distribution is not unimodal.

## Infinite family from a pure exponential tilt

There is a particularly simple infinite family. For any integer \(q\ge2\), use the two coordinate weights
\[
 f_1(j)=q^j,\qquad f_2(j)=1\qquad (0\le j\le S).
\]
Both are positive and log-linear, hence log-concave. For \(k>S/2\), the conditional maximum mass is
\[
 D(k)=q^k+q^{S-k}.
\]
For every \(S\ge5\), choose \(k=\lfloor S/2\rfloor+2\), so \(k-1,k,k+1\) are all distinct-pair support points. Put \(A=q^{k-1}\), \(B=q^{S-k-1}\), and \(u=q^2\). Then
\[
 D(k-1)=A+uB,\quad D(k)=q(A+B),\quad D(k+1)=uA+B.
\]
The exact identity
\[
 (A+uB)(uA+B)-u(A+B)^2=AB(u-1)^2>0
\]
gives \(D(k-1)D(k+1)>D(k)^2\). Thus a pure exponential tilt already produces strict log-convexity, for every total \(S\ge5\); no complicated coordinate weights are needed. The algebraic identity and its strict consequence for \(q>1\) are kernel-checked as `exponential_tilt_identity` and `exponential_tilt_failure` in the Lean file. The Python regression checks a finite grid of \((q,S)\) instances.

## First possible total for a two-coordinate failure

For two positive log-concave coordinate weights, no failure is possible at total \(S\le4\). For \(S\le3\), the maximum has at most two support values, so log-concavity is automatic. At \(S=4\), if the cap \(U\ge4\), write the three masses as
\[
D(2)=f_2g_2,\quad D(3)=f_3g_1+f_1g_3,\quad
D(4)=f_4g_0+f_0g_4.
\]
Log-concavity of \(f,g\) gives
\[
(f_3g_1)^2\ge f_2g_2f_4g_0,\qquad
(f_1g_3)^2\ge f_2g_2f_0g_4.
\]
Since \((A+B)^2\ge A^2+B^2\) for nonnegative \(A,B\), it follows that \(D(3)^2\ge D(2)D(4)\), strictly when all weights are positive. If \(U<4\), there are at most two feasible maximum values. Thus total 5 and cap 5 are minimal for a two-coordinate positive-weight counterexample. The symbolic weak and strict total-four inequalities are kernel-checked by `two_coordinate_total4_log_concavity` and `two_coordinate_total4_strict` in the Lean file.

## Consequence and scope

The common-coordinate-weight hypothesis in the existing theorem cannot simply be weakened to “each coordinate has a log-concave weight sequence.” The counterexample does not affect the equal-weight theorem, the unweighted bounded-composition theorem, or the verified solution count. It also does not rule out useful heterogeneous subclasses (for example, additional alignment or likelihood-ratio hypotheses); those require separate statements and proofs.

Exact standard-library reproduction: [check_heterogeneous_orderstats46.py](../sims/check_heterogeneous_orderstats46.py). The script checks log-concavity of both input sequences, enumerates the literal fixed-sum weighted pairs, and asserts the exact masses and strict failure.


## Kernel-checked finite certificates

The exact finite statements are independently kernel-checked in [HeterogeneousOrderStats46.lean](../sims/HeterogeneousOrderStats46.lean): positivity and log-concavity of each input, exact masses, the strict failed inequality, and (for the second example) positivity, log-concavity, nonincrease, and log-concavity of the coordinate-weight ratio. The file compiles with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`; the analytic/general theorem is not formalized. The Python replay uses exact integers and `Fraction` arithmetic.
