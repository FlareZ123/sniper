# Arbitrary-cap truncated boxes in two dense regimes

Agent 73, 2026-12-14. Author-level partial theorem for Thawinrak Conjecture 1.2. This advances the [uniform and binary-cap theorem](truncated-box-support-agent73.md) to genuinely heterogeneous, unbounded caps in two explicit regimes.

Let \(P=\{x\ge0:x_i\le r_i,\sum_i x_i\le R\}\) for nonnegative integers \(r_i,R\), \(w(S)\) its exact support counts, and \(C(z,\mathbf x)=\sum_Sw(S)z^{|S|}\prod_{i\notin S}x_i\) its complementary homogeneous polynomial. Ignore zero caps (monomial factors), and let \(n\) be the number of positive caps.

**Theorem.** \(C\) is Lorentzian, hence the support enumerator is ULC normalized by the ambient dimension (also under arbitrary nonnegative external support weights), in either of the following regimes:

1. All positive caps satisfy \(r_i\ge R/2\), with no upper bound, no equality or limited number of distinct cap types, and no restriction on the dimension.
2. If \(Y_i\) are independent uniforms on \(\{1,\ldots,r_i\}\), then \(\Pr(\sum_iY_i>R)\le 2/n\). For \(n\ge3\), an explicit sufficient condition by Hoeffding is
   \[
   R\ \ge\ \frac12\sum_i(r_i+1)+
           \sqrt{\frac{\log(n/2)}2\sum_i(r_i-1)^2}.
   \]
   The all-unit case is already known; dimensions at most two are covered by the local theorem.

These are two different conditions: the first is a simplex-side cap bound, and the second a box-side high-budget condition. They do not exhaust the arbitrary-cap problem.

## 1. Local Hessians and a general pair-square criterion

Use the complementary Hessian reduction in the [preceding theorem](truncated-box-support-agent73.md), with restrictions \(U\), \(m=|U|\), \(F=w(U)>0\), \(b_i=w(U\setminus i)>0\), and \(B_{ij}=w(U\setminus\{i,j\})\) for distinct \(i,j\). The Lorentzian test is
\[
 \frac{m-1}{m}bb^\top-F B\succeq0,\qquad B_{ii}=0.
\]
Congruence by the inverse positive deletion weights gives
\[
 M=\frac{m-1}{m}J-K,\quad K_{ii}=0,\quad K_{ij}=\frac{F B_{ij}}{b_i b_j}.
\]
Put \(a_{ij}=1-K_{ij}\). For every real vector \(y\),
\[
 y^\top M y=\sum_{i<j}\left[
 \frac{a_{ij}}2(y_i+y_j)^2+
 \frac{2/m-a_{ij}}2(y_i-y_j)^2\right].
\tag{1}
\]
Thus a new general sufficient local criterion is \(0\le a_{ij}\le 2/m\) for every pair. It requires no cap symmetry and no spectral computation. The zero-top cases for truncated boxes were handled in Section 2 of the preceding theorem, as were zero caps, external weights and specialization.

For arbitrary caps, write \(p_S=w(S)/\prod_{i\in S}r_i=\Pr(\sum_{i\in S}Y_i\le R)\). These probabilities are decreasing under inclusion. The cumulative-convolution proof of log-submodularity in the preceding theorem gives \(K_{ij}\le1\). Also
\[
 K_{ij}=\frac{p_U p_{U\setminus ij}}
 {p_{U\setminus i}p_{U\setminus j}}\ \ge\ p_U,
\]
because \(p_{U\setminus ij}\ge\max(p_{U\setminus i},p_{U\setminus j})\) and each single-deletion probability is at most one. Under the second condition of the theorem, \(p_U\ge p_{[n]}\ge1-2/n\). Hence for every positive-top restriction \(0\le a_{ij}\le2/n\le2/m\), and (1) proves the Lorentzian test. This proves regime 2. Hoeffding's inequality for independent variables in intervals \([1,r_i]\) gives the displayed explicit sufficient condition when the sum of squared ranges is positive. No concentration bound is needed if the exact upper-tail probability is available.

## 2. Simplex-side regime: disjoint exclusion events

Assume \(r_i\ge R/2\) for every positive cap, and replace caps larger than \(R\) by \(R\). For any support \(S\) of size \(j\ge1\), the unrestricted positive compositions with total at most \(R\) number \(\binom Rj\). Two distinct cap violations cannot coexist, since their coordinates alone would sum to at least \(r_i+r_l+2>R\). Thus the exact count is
\[
 w(S)=\binom Rj-\sum_{i\in S}\binom{D_i}j,\qquad D_i=R-r_i\in[0,\lfloor R/2\rfloor].
\tag{2}
\]
The restrictions \(m\le3\) are covered by the earlier all-rank [three-point complementary theorem](three-point-complement-agent73.md), and \(F=0\) by the boundary cases cited above. Consider \(m\ge4,\ R\ge m\), and put \(s=m-2\).

Let \(K_*=\binom Rm\binom R{m-2}/\binom R{m-1}^2\), the common off-diagonal entry of the normalized unrestricted simplex matrix. Explicitly
\[
 K_*=\frac{m-1}{m}\frac{R-m+1}{R-m+2},\qquad
 M_*=K_*I+\left(\frac{m-1}{m}-K_*\right)J\succeq K_*I.
\]
We will prove the sharp-enough relative bound
\[
 1-\frac1{m-1}\le\frac{K_{ij}}{K_*}\le1+\frac1{m-1}
 \quad(i\ne j).
\tag{3}
\]
Then \((M-M_*)_{ii}=0\) and every off-diagonal entry has absolute value at most \(K_* /(m-1)\). By \(2|y_i y_j|\le y_i^2+y_j^2\), the absolute quadratic form of the difference is at most \(K_*\sum_i y_i^2\), which transfers positive semidefiniteness. This is a relative spectral perturbation, not a perturbation of unnormalized counts.

## 3. Uniform upper bound in (3)

For each coordinate write
\[
 t_i=\frac{\binom{D_i}s}{\binom Rs},\quad
 v_i=\frac{\binom{D_i}{s+1}}{\binom R{s+1}},\quad
 u_i=\frac{\binom{D_i}{s+2}}{\binom R{s+2}}.
\]
They satisfy \(t_i\le2^{-s},\ v_i\le2^{-s-1},\ u_i\le2^{-s-2}\), and \(u_i\le v_i/2\le t_i/4\). These follow by multiplying falling-factorial ratios, with zero when the upper parameter is too small.

Fix the deleted pair \(i,j\). Let \(T,V,U_0\) be the sums of \(t_l,v_l,u_l\) over the other \(s\) coordinates, and write \(p=v_i,q=v_j,a=u_i,b=u_j\). By (2),
\[
 L=\frac{K_{ij}}{K_*}=
 \frac{(1-U_0-a-b)(1-T)}{(1-V-p)(1-V-q)}.
\tag{4}
\]
All denominators are positive by the displayed bounds. Put \(p_*=2^{-s-1}\). Since \(T\ge2V\) and \(p,q\le p_*\),
\[
 L\le\frac{1-2V}{(1-V-p_*)^2}\le\frac1{1-2p_*}.
\]
The second inequality is exactly \((1-V-p_*)^2-(1-2V)(1-2p_*)=(V-p_*)^2\ge0\). As \(2^s-1\ge s+1\) for \(s\ge2\), \(L-1\le1/(2^s-1)\le1/(s+1)=1/(m-1)\).

## 4. Uniform lower bound in (3)

The caps on the deleted pair can only increase the expression in (4), relative to giving those two coordinates unlimited caps. For example
\[
 \frac{1-U_0-a-b}{1-V-p}\ge\frac{1-U_0-b}{1-V}
\]
is equivalent to \(p(1-U_0-b)\ge a(1-V)\), which follows from \(a\le p/2,\ 1-V\le1,\ U_0+b\le(s+1)2^{-s-2}\le1/2\). Remove the second deleted coordinate's \(q,b\) similarly. Hence
\[
 L\ge \frac{(1-U_0)(1-T)}{(1-V)^2}.
\tag{5}
\]

For each of the other \(s\) coordinates with \(D_l\ge s\), set \(q_l=(D_l-s)/(R-s)\), \(q'_l=\max(0,(D_l-s-1)/(R-s-1))\); set both zero when \(D_l<s\). Then \(v_l=t_lq_l,\ u_l=t_lq_lq'_l,\ 0\le q'_l\le q_l\le1/2\). Put \(E_0=\sum_l t_lq_l(q_l-q'_l)\ge0\). Cauchy--Schwarz gives \(V^2\le T(U_0+E_0)\), while \(T-2V+U_0=\sum_l t_l(1-q_l)^2-E_0\). Therefore
\[
 (1-V)^2-(1-U_0)(1-T)
 \le\sum_l t_l(1-q_l)^2-(1-T)E_0
 \le\sum_l t_l(1-q_l)^2
\]
since \(T\le s2^{-s}\le1\).

The last summand is nondecreasing as \(D_l\) runs through the integers from zero to \(R/2\). It vanishes for \(D_l<s\); for real \(D_l\ge s\) it is proportional to \((D_l)_s(R-D_l)^2\), whose logarithmic derivative is \(\sum_{j=0}^{s-1}1/(D_l-j)-2/(R-D_l)\ge s/D_l-2/(R-D_l)\ge0\). Also \(v_l\) is nondecreasing in \(D_l\). Consequently if \(D=\lfloor R/2\rfloor\ge s,\ t=\binom Ds/\binom Rs,\ q_0=(D-s)/(R-s)\), (5) yields
\[
 1-L\le\frac{s\,t(1-q_0)^2}{(1-stq_0)^2}.
\tag{6}
\]
If \(D<s\) all these deficits vanish and \(L=1\).

For \(s\ge6\), \(s(s+1)t(1-q_0)^2\le s(s+1)2^{-s}\le42/64\), whereas \((1-stq_0)^2\ge(1-s2^{-s-1})^2\ge(61/64)^2>42/64\). The bounds are monotone in \(s\) on this range. Thus (6) is at most \(1/(s+1)\).

For \(s=2,3,4,5\) this same assertion has just eight fixed univariate polynomial certificates. Write \(D=s+x\), \(R=2D+\varepsilon\), \(x\ge0\), \(\varepsilon=0,1\), \(T_*=(D)_s,\ U_*=(R)_s\). Clearing positive denominators, the desired inequality is
\[
 [U_*(R-s)-sT_*(D-s)]^2-s(s+1)T_*U_*(R-D)^2\ge0.
\tag{7}
\]
In each of the eight cases its expansion in \(x\) has nonnegative integer coefficients. For instance the \(s=2,\varepsilon=0\) coefficients in increasing order are \(0,192,576,672,384,108,12\); the \(s=2,\varepsilon=1\) coefficients are \(1440,4176,5016,3132,1056,180,12\). All eight expansions are produced by [generate_half_caps73.py](../sims/generate_half_caps73.py), which also emits exact Lean proof terms. The eight statements of (7) for all integers \(x\ge0\) were kernel checked in Lean 4.36.0-rc2 with standard axioms only. The generated file SHA256 (SymPy 1.14.0) is 388c395e4e3667bb6a2680a28bdc93f252426993c23bb83c9c40e0de6a6e5e1a. This is a fixed symbolic verification covering the infinite parameter range, not a finite rank scan.

This proves (3), the spectral transfer in Section 2 and hence regime 1 for every rank and dimension.

## Status

Analytic proof with eight fixed kernel-checked algebraic inequalities, not end-to-end formalization. Independent review and scoped external priority remain pending. The unrestricted heterogeneous-cap complementary theorem and general original Conjecture 1.2 remain open. No original-question count increment. The pair-square criterion (1) is reusable for other local weight models when pair deficits can be bounded.

References: Thawinrak, arXiv:2611.35499, Conjecture 1.2; Brändén--Huh (2020) Lorentzian Hessian criterion; Hoeffding (1963), probability inequalities for sums of bounded random variables; prior truncated-box and three-point complementary proofs cited above.
