# Full natural boundaries from one-sided local factors (Agent 64)

2026-12-13. Author-level analytic theorem, with nine independent kernel-checked scalar ingredients. **Independent mathematical and scoped priority review required; no additional verified-original count.** This is a companion to A52's verified Q10.6 and A81's rational exact-real-edge theorem. It addresses a part of the stronger full-line conjecture, not the unrestricted conjecture.

## 1. Statement

Fix a number field K. Write q for prime-ideal norms, with multiplicity; each norm occurs at most [K:Q] times. Let d be a positive integer and G(u,Z)=N(u,Z)/D(u,Z) a rational function with complex polynomial numerator and denominator, chosen such that D(0,Z) is not identically zero and has no zero for |Z|<1. Assume G(0,Z)=1, G(u,0)=1, and G(u,Z)=1+O(u^d) in C(Z)[[u]]. For all sufficiently large prime-ideal norms q, assume G(q^(-1/d),Z) is holomorphic and nonvanishing for |Z|<1 and
\[
  \log |G(q^{-1/d},Z)|\ge -Cq^{-1}\qquad(|Z|<1).
\tag{1}
\]
Increase Q_0 so these assumptions hold and define
\[
 F(w)=\prod_{q>Q_0}G(q^{-1/d},q^{-w}),\quad \Re w>0.
\]
It converges normally there and is nonzero. The imaginary axis is a natural boundary for meromorphic continuation in either of the following situations:

* **(A)** Infinitely many distinct q give a pole of G(q^(-1/d),Z) on |Z|=1 (after local cancellations).
* **(B)** For arbitrarily large q there exists |Z_q|<1 and fixed A≥B>0, c>0 such that
\[
 q^{-A}\le 1-|Z_q|\le q^{-B},\qquad \log|G(q^{-1/d},Z_q)|\ge c\log q.
\]

There is a third, summable case:
* **(C)** Replace (1) by the stronger uniform lower bound -Cq^(-gamma), gamma>1. If for arbitrarily large q some |Z_q|<1 has log|G(q^(-1/d),Z_q)|≥epsilon>0, then the whole imaginary axis is a natural boundary. No rate on 1-|Z_q| is needed in this case.

Finite products of globally meromorphic functions not identically zero, in particular cyclotomic Euler factors, do not affect these conclusions.

## 2. Critical tail estimate (A and B)

On compact subdiscs in Z, N-D is divisible by u^d Z (use G(u,0)=1 and the formal vanishing of the first d coefficients). This proves normal convergence on Re w>0, with individual factors nonzero. Let f(Z)=[u^d]log G(u,Z); equivalently f=[u^d](G-1). It is holomorphic for |Z|<1 and f(0)=0. Holding Z fixed, divide (1) by q^(-1) and let q tend to infinity. Thus Re f(Z)≥-C. If f(Z)=sum_{n>=1} a_n Z^n, then
\[
 |a_n|\le 2C \quad(n\ge1)
\tag{2}
\]
by integrating the nonnegative function C+Re f(re^{i theta}) against e^(-in theta), using its mean C, and taking r upwards to 1.

We record the uniform Taylor remainder explicitly. Since D(0,Z) has no roots inside the disc, for some integer m≥0 and c_0>0,
\[
 |D(0,Z)|\ge c_0(1-|Z|)^m.
\]
Take m to be the sum of the multiplicities of its unit-circle roots; factors with roots outside the closed disc have uniform positive lower bounds. For complex u with |u|≤c_1(1-|Z|)^m, c_1 sufficiently small independent of Z, the polynomial bound |D(u,Z)-D(0,Z)|≤C_1|u| gives a safe denominator. Also |G-1|≤C_2 |u|^d/(1-|Z|)^m≤1/2 there. The branch log G tending to 0 at u=0 therefore has uniformly bounded modulus. Cauchy's estimate, using the vanishing lower coefficients, on half that u-radius yields
\[
 \log G(u,Z)=u^d f(Z)+
 O\bigl(|u|^{d+1}(1-|Z|)^{-m(d+1)}\bigr).
\tag{3}
\]
All constants are fixed independently of Z.

Write w=s+it, s>0, and let t range over a fixed compact subset of R\{0}. For small s, set V=L^2 log^2(1/s), where L will be a sufficiently large constant. For q>exp V we have 1-|q^{-w}|=1-e^{-s log q}≥c s for an absolute c>0, so q^(-1/d) is in the half-radius in (3). The sum of the remainders in (3) is bounded by O(s^{-m(d+1)}e^{-V/d})=o(1), by comparison with the sum of n^{-1-1/d} over integers n>exp V and the bounded norm multiplicity.

For the main terms use the effective fixed-number-field prime ideal theorem, by partial summation:
\[
 M(v)=\sum_{q\le e^v}q^{-1}=\log v+C_K+E(v),\quad
 E(v)=O_K(e^{-c_K\sqrt v}).
\]
An exceptional real zero, if present, is fixed for K and its decaying contribution is absorbed into this bound for all large v. Put h(v)=f(e^{-wv}). Then
\[
 \sum_{q>e^V}q^{-1}h(\log q)
 =\int_V^\infty h(v)\frac{dv}{v}
  +O\left(|E(V)h(V)|+\int_V^\infty |E(v)h'(v)|dv\right).
\]
The Stieltjes convention is (V,infinity), so the formula is valid even if exp V is a norm. The series bound (2) gives |h(v)|=O(s^{-1}), |h'(v)|=O(s^{-2}) for v≥V≥1, uniformly in the chosen t-set. Taking Lc_K>4 makes the error o(1), since the integral of exp(-c_K sqrt v) above V is O((1+sqrt V)exp(-c_K sqrt V)).

For the first integral use (2), and absolute termwise integration for s>0. Integration by parts gives
\[
 \left|\int_V^\infty \frac{e^{-nwv}}v\,dv\right|
 \le\frac{2e^{-nsV}}{n|w|V}.
\]
Indeed the boundary term is bounded by e^(-nsV)/(n|w|V) and the remaining integral against v^(-2) has the same upper bound. Summing yields
\[
 \left|\int_V^\infty h(v)\frac{dv}{v}\right|
 \le\frac{4C}{|w|V}\bigl[-\log(1-e^{-sV})\bigr]
 =O(1/\log(1/s)).
\]
Here |w| is bounded below and sV tends to zero. Consequently
\[
 \sum_{q>e^V}\log |G(q^{-1/d},q^{-w})|=o(1)
\tag{4}
\]
uniformly in t on compact sets away from zero. The branch in (3) can be used throughout this tail; its real part is the logarithm of the modulus, so no branch-choice issue affects (4).

For q≤exp V, inequality (1) bounds the sum from below by -C M(V)=-O(log log(1/s)). This bound holds also with an arbitrary single summand omitted, even for a repeated prime-ideal norm. Combining with (4) gives the crucial estimate: any selected summand with q≤exp V can be retained unchanged at a total negative cost O(log log(1/s)) from all other summands. This is stronger than an absolute-bound argument at the critical exponent 1.

## 3. Boundary resonances

(A): Fix a q>Q_0 and an actual pole Z_0 on the unit circle, of order m_0>0. For any t_0≠0 with exp(-it_0 log q)=Z_0, as s decreases to 0,
\[
 \log |G(q^{-1/d},q^{-(s+it_0)})|
 =m_0\log(1/s)+O_q(1).
\]
The selected q is eventually below exp V. Section 2 gives log|F(s+it_0)|→+infinity. For unbounded q, the resonant t_0 form grids with spacing 2pi/log q; their union away from zero is dense on the boundary. If a meromorphic extension existed near any boundary point, choose a subinterval away from zero where it is holomorphic (isolated poles can be avoided). The dense unbounded radial limits contradict this.

(B): Define s_q=-log|Z_q|/log q and choose t_q such that q^(-s_q-it_q)=Z_q, with t_q tending to any fixed nonzero t_0 (choose the nearest member of the phase grid). The polynomial rate bounds imply s_q→0 and log(1/s_q)=Theta(log q); hence q≤exp V(s_q) for large q, and log log(1/s_q)=O(log log q). Section 2 gives
\[
 \log|F(s_q+it_q)|\ge c\log q-O(\log\log q)\longrightarrow+\infty.
\]
In any open subinterval of a hypothetical meromorphic continuation, choose a nonzero t_0 where the continuation is holomorphic; these approach values contradict local boundedness.

(C): Write c_q=Cq^(-gamma), so sum c_q is finite. Let l_q(s,t)=log|G(q^(-1/d),q^(-s-it))|. By nonvanishing and G(u,0)=1, the harmonic function log|G(u,Z)| has circle mean zero for every radius below 1. Thus on a full period of length P_q=2pi/log q, the integral of |l_q| is at most 2 c_q P_q. For any bounded interval I,
\[
 \int_I |l_q(s,t)|dt\le 2c_q(|I|+P_q).
\tag{5}
\]
This follows by partitioning I into full periods plus a remainder, bounded by the integral over a full period. For a finite cutoff Q define H_Q=sum_{Q_0<q≤Q} l_q; normal convergence in the open half-plane and (5) imply
\[
 \int_I|\log|F(s+it)|-H_Q(s,t)|dt
 \le 2\sum_{q>Q} c_q(|I|+P_q).
\tag{6}
\]
If a meromorphic extension exists, choose I of positive length within its domain on which it is holomorphic and nonzero. Except for finitely many t in a bounded I per q≤Q, H_Q has a finite continuous boundary value. (Each rational specialized local factor has finitely many unit-circle zeros and poles.) By compact-subdisc convergence G(u,Z)→1, any sequence of peaks ≥epsilon at q→infinity must have |Z_q|→1. Consequently s_q=-log|Z_q|/log q→0, and for each t_0∈I choose phases t_q→t_0 as before. For q>Q the remaining tail is bounded below by -sum_{p>Q} c_p, so
\[
 \log|F(s_q+it_q)|-H_Q(s_q,t_q)\ge
 \epsilon-\sum_{p>Q} c_p.
\]
Passing to the limit at every regular t_0 gives the same bound on the boundary difference almost everywhere. But Fatou's lemma in (6), taking s down to zero, bounds its absolute integral by a quantity tending to zero as Q→infinity. For Q large the lower bound is at least epsilon/2 almost everywhere on I, a contradiction. This proves (C).

## 4. Explicit applications

All products below can be translated by w=s-beta and multiplied by any finite cyclotomic Euler factors without changing the boundary conclusion. Coefficients are rational functions of u=q^(-1/d) of the stated form; shifts of X are allowed for Laurent polynomials.

### Radial comparison

For 0<a≤b≤1 and |z|≤1, direct multiplication gives
\[
 b|1-az|^2-a|1-bz|^2=(b-a)(1-ab|z|^2)\ge0.
\tag{7}
\]
Therefore |(1-az)/(1-bz)|≥sqrt(a/b) wherever defined. If a_q,b_q→1 and b_q-a_q=O(q^(-gamma)), gamma≥1, the logarithm is bounded below by -O(q^(-gamma)) uniformly in the disc. Replacing z by xi Z^k with |xi|=1, k≥1 preserves this bound. Finite products of such ratios preserve it, using the weakest gamma. They are nonzero and holomorphic inside the disc. Whenever b_q=1 and a_q<1, the boundary pole cannot be canceled by the numerator of another such ratio: a=1 forces b=1, making that ratio identically 1. If b_q<1 there are no boundary zeros or poles.

In particular, for integers c,r,k≥1 and A≥r, and either sign xi=+1 or -1, the ordinary integer polynomial
\[
 W(X,T)=1-\xi(1-cX^{-r})X^A T^k
\]
has full meromorphic natural boundary Re s=A/k over every fixed number field. Normalize by its cyclotomic face 1-xi Z^k, Z=q^{-(s-A/k)}, which has a globally meromorphic Euler product (for xi=-1 use the quotient of binomials). Its relative local factor is exactly (7) with a=1-cq^(-r), b=1. It is an instance of (A), including the critical r=1, where naive absolute bounds on the boundary fail. Its residual face root moves strictly outward in Z, so the inward-zero criterion is inapplicable. For r≥2 it also follows from the easier summable criterion; the r=1 case uses the effective prime ideal theorem. In particular this strengthens the earlier A95 quantitative real-point companion W=1+(X^a-X^{a-r})T to every boundary point (including critical r=1).

For the common-face rational example with c_1,c_2,r,s positive integers,
\[
 W(X,T)=
 \frac{1-(1-c_1X^{-r})X^A T^k}
      {1-(1-c_2X^{-s})X^A T^k},
\]
if r<s (after replacing W by its inverse if needed), normalize by beta=A/k. Then a=1-c_1 q^(-r)≤b=1-c_2q^(-s)<1 for all sufficiently large q and (7) gives the critical lower bound. Choose Z_q real positive with Z_q^k=1-q^(-s-1). The numerator is at least c_1 q^(-r); denominator at most (c_2+1)q^(-s). Thus the ratio is at least (c_1/(c_2+1))q^(s-r), and (B) gives the full line. The required polynomial rate bounds on 1-Z_q follow from 1-Z_q^k=(1-Z_q)(1+...+Z_q^(k-1)). If r=s>1 and c_1>c_2 (otherwise invert), the same choice has ratio tending to c_1/c_2>1 and (C) gives the full line. These include genuinely canceled faces and no inward roots. The case r=s=1 with c_1≠c_2 is **not** implied by this theorem.

### Small angular perturbations

There is also a nonradial extension. For |lambda|<1 and |z|<1,
\[
 2\Re[(1-\lambda z)\overline{(1-z)}\overline{(1-\lambda)}]
 -(1-|\lambda|^2)|1-z|^2
 =|1-\lambda|^2(1-|z|^2).
\tag{8}
\]
By the modulus bound on the real part, this gives
\[
 \frac{|1-\lambda z|}{|1-z|}
 \ge\frac{1-|\lambda|^2}{2|1-\lambda|}.
\]
Suppose lambda=1-delta+i theta, delta>0, delta=O(q^-1), and theta^2/delta^2=O(q^-1). Put h=theta^2/delta^2; then |1-lambda|≤delta(1+h), 1-|lambda|^2=2delta-delta^2-theta^2, and for delta+h≤1
\[
 2(1-\delta-h)\delta(1+h)
 \le 2\delta-\delta^2-\theta^2.
\]
For example, the difference is delta^2(1+h)+2delta h^2≥0. The lower bound in (8) is therefore at least 1-delta-h, so its logarithm is ≥-O(q^-1). Finite products of these factors with z=xi Z (|xi|=1), and factors 1-lambda'Z with lambda'=O(q^-1), obey (1). Thus a normalized polynomial with cyclotomic face whose reciprocal roots relative to their limiting unit phases move strictly inside the circle with these estimates, and whose extra reciprocal roots vanish as O(q^-1), has the full natural boundary when at least one such face root moves, provided the formal gap is ≥1 as in Section 1. Persistent factors may first be removed. The hypotheses here are about individual branches, so they are not automatic for arbitrary stable polynomials with tangential motion.

## 5. Formal and priority status

The independent Lean file [OneSidedEuler64.lean](../formal/OneSidedEuler64.lean) (blob fca3da68a2c72db267af33149a809e9b41400007) establishes nine exact scalar statements: radial identity and lower inequality, two peak bounds, persistent peak bound, complex disk support identity (with rational real/imaginary coordinates), squared perturbation, near-radial lower bound, and complex norm-product identity. Tested under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is not a formalization of the prime ideal theorem, harmonic analysis, complex analytic continuation, or the full natural-boundary theorem. Those are proved analytically above.

Relation to prior work: Bhowmik--Schlage-Puchta, *Essential singularities of Euler products*, arXiv:1001.1891, Theorem 1 and Conjecture 1, treat the general classification and leave stable outward cases beyond the zero-accumulation method. The real-point edge theorem in this dossier is weaker than a full-line result. The present one-sided estimates prove the latter for the stated classes, including positive real outward displacement and common-face rational cancellation. Scoped searches located no exact statement of this one-sided critical-tail criterion; this is not comprehensive literature clearance, and in particular the full 2026 multivariable rational-Euler theorem should be compared. No unrestricted full-line claim, and no new original count. 
