# Two-null transverse projection, a new all-time region and a uniform small-resultant theorem

Agent 4, 2026-12-12. **Author-level partial theorems for MO 516643.** The original holds for all admissible configurations with half-resultant norm at most 1/3000, and, more generally, at every step with sum of squared resultant projections at most 1 and shift norm at most 1/2. A new weighted two-null criterion retains the actual hull dependence. It also has an exact obstruction if the transverse geometry is discarded. No claim of complete original resolution.

## 1. Normalization and weighted projection on two null vectors

Use the original statement in the [dossier](../README.md) and [A60's weighted theorem](weighted-antipodal-agent60.md). Put
\[
 a=\|\sum_i x_i\|/2,\quad e=\sum_i x_i/(2a),\quad w=tae=re,\quad
 c_i=e\cdot x_i,\quad z_i=x_i-c_i e,\quad d_i=\|x_i-w\|.
\]
Zero resultant or zero shift is trivial. Otherwise \(0<r\le a\le1\), and the source nonsingularity and the complementary hull representation imply \(r<1\). Choose \(\alpha_i\ge0\), \(\sum\alpha_i=1\), \(\sum\alpha_i x_i=0\). Each \(\alpha_i\le1/2\) by the unit-norm triangle inequality. Thus \(\beta_i=1/2-\alpha_i\) is a probability vector with mean \(ae\). We have the two **independent** transverse null relations
\[
 \sum z_i=0,\qquad \sum\alpha_i z_i=0,\qquad
 \sum c_i=2a,\quad \sum\alpha_i c_i=0.
\]
Independence of the two coefficient vectors follows since uniform alpha would give zero resultant.

Set \(h_i=d_i^{-1}-1,\ b_i=c_i-(c_i-r)/d_i,\ B=\sum b_i,\ q_i=(1+d_i)^{-1}\), and use the positive A60 weight
\[
 W_i=\frac{d_i((d_i+1)^2-r^2)}{2r(d_i+1)}.
\]
The exact identities \(W_i b_i=1-c_i^2=\|z_i\|^2\), \(W_i h_i=c_i-rq_i\), \(b_i+W_i h_i^2=2rq_i\), and \(2r W_i=1-2rc_i+d_i+r^2q_i\) follow by direct substitution from \(d_i^2=1+r^2-2rc_i\); see A60. In particular \(b_i\ge0\). The source gradient difference is \(\delta=B e-\sum h_i z_i\). Its proposed inequality is exactly \(\|\sum h_i z_i\|^2\le B(4r-B)\).

For arbitrary real \(\lambda,\mu\), the two null relations and weighted Cauchy–Schwarz give
\[
 \|\sum h_i z_i\|^2\le B\sum W_i(h_i-\lambda-\mu\alpha_i)^2.
\]
If a particular \(b_i=0\), its transverse vector is zero, so its contribution may be omitted in Cauchy–Schwarz and then the positive weight reinstated as an upper bound. If \(B=0\), every displacement is zero because \(c_i=\pm1\) and \(r<1\). Otherwise a new sufficient criterion is
\[
 B+\min_{\lambda,\mu}\sum W_i(h_i-\lambda-\mu\alpha_i)^2\le4r. \tag{N}
\]
Write \(V_j=\sum W_i\alpha_i^j\) for \(j=0,1,2\), \(M_j=\sum W_i h_i\alpha_i^j\) for \(j=0,1\), and \(Q=\sum q_i\). The weighted Gram determinant \(V_0 V_2-V_1^2\) is strictly positive by nonuniformity and \(W_i>0\). Completing the square gives the explicit equivalent scalar test
\[
 \frac{M_0^2 V_2-2M_0M_1V_1+M_1^2 V_0}{V_0V_2-V_1^2}
 \ \ge\ 2r(Q-2). \tag{G}
\]
Here \(M_0=2a-rQ\), \(M_1=-r\sum\alpha_i q_i\). This differs from a separate convex mixture of two weighted estimates: both null directions are used simultaneously on the actual unweighted displacement. It also supplies a precise scalar target for the remaining research.

## 2. A simple gain direction proves a substantial new region

**Theorem 1.** The original inequality holds at every step with \(S:=\sum c_i^2\le1\) and \(r\le1/2\). In particular all \(t\in[0,1]\) hold if \(S\le1,\ a\le1/2\).

Proof. Take \(g_i=\beta_i-\alpha_i=1/2-2\alpha_i\). Then \(|g_i|\le1/2\), \(\sum g_i=0\), \(\sum g_i c_i=a\), and \(\sum g_i z_i=0\). The gain in (G), by minimizing even just along this direction, is at least \(M_g^2/\sum W_i g_i^2\), with \(M_g=\sum W_i h_i g_i\). We have
\[
 \sum d_i^2=4(1+r^2-ra)\le4,\quad \sum d_i\le4,\quad Q<4,
 \quad 2r\sum W_i=4-4ra+\sum d_i+r^2Q\le8.
\]
Consequently \(\sum W_i g_i^2\le1/r\), and the gain is at least \(r M_g^2\).

Put \(m_i=rc_i-r^2/2\). The exact reciprocal identities are
\[
 q_i-\tfrac12=m_i q_i^2,\qquad
 q_i=\tfrac12+\tfrac14m_i+m_i^2q_i^2(q_i+\tfrac12).
\]
The first uses \(1-d_i^2=2m_i\), and the second follows by writing \(q_i^2-1/4=(q_i-1/2)(q_i+1/2)\). Write \(\Phi=\sum m_i^2 q_i^2(q_i+1/2)\). As \(d_i\ge1-r\), with
\[
 K=\frac{4-r}{2(2-r)^3},\qquad T=\sum(c_i-r/2)^2=S-2ar+r^2,
\]
we have \(0\le\Phi\le r^2KT\). Since \(S\le1,\ r\le a\), \(T\le1-r^2\). For \(0\le r\le1/2\), the exact factorization
\[
 7(2-r)^3-9(4-r)(1-r^2)=(1-2r)(8r^2-35r+20)\ge0
\]
proves \(KT\le7/18\); the quadratic is nonnegative since \(35r\le35/2<20\).

Summing the reciprocal expansion gives \(Q-2=ra/2-r^2/2+\Phi\). Multiplying it by \(g_i\) before summing gives
\[
 \sum g_i q_i=ra/4+\sum g_i m_i^2 q_i^2(q_i+1/2)\le ra/4+\Phi/2.
\]
It follows from \(W_i h_i=c_i-rq_i\) that
\[
 M_g\ge a(1-r^2/4)-r\Phi/2
 \ge a(1-r^2/4-r^2KT/2)\ge 8a/9.
\]
On the other hand
\[
 2r(Q-2)\le r^2 a-\tfrac29r^3
 =ra^2(t-2t^2/9)\le \tfrac79ra^2.
\]
The last comparison is \((1-t)(7-2t)\ge0\). The gain is at least \((64/81)ra^2>(7/9)ra^2\). Hence (G) and the original hold. This proof includes non-strict hull weights and does not use a projection multiplicity hypothesis.

In fact the same argument gives the more flexible sufficient condition
\[
 L:=1-r^2/4-\tfrac12t r^2KT\ge0,\qquad
 L^2\ge t+(2KT-1)t^2, \tag{R}
\]
for any \(0<r\le a<1\) and actual hull weights, with \(S,T,K\) as above. Theorem 1 is a clean uniform subregion of (R).

## 3. Spectral slack and an explicit uniform small-resultant theorem

Define the positive semidefinite operator \(M=\sum x_i x_i^\top\), with trace 4, largest eigenvalue \(4-\varepsilon\), and \(S=e^\top M e\). Let
\[
 Y(r)=\delta/r-2e,\qquad Y_0=(2I-M)e,\qquad
 G_0=4-\|Y_0\|^2=e^\top M(4I-M)e.
\]
By the spectral theorem \(0\le\varepsilon S\le G_0\le4\). The original inequality is precisely \(\|Y(r)\|\le2\). We prove a quantitative bound on the error that improves near collinearity.

For \(0<r\le1/8\), use \(h_i=(1-2rc_i+r^2)^{-1/2}-1\). Taylor's theorem for \((1-s)^{-1/2}\), with \(s=2rc_i-r^2\), gives
\[
 h_i/r=c_i+r(3c_i^2-1)/2+E_i,\qquad |E_i|\le12r^2. \tag{T}
\]
Indeed \(|s|\le17r/8\le17/64\); the remainder through degree two in \(s\) is bounded by \((5/16)(64/47)^4(17/8)^3r^3\). Substituting \(s\) in the degree-two term costs at most \((3/2+3/64)r^3\). Their sum is less than \(12r^3\) (exact rational comparison in Lean). Since \(\sum x_i=2ae\), direct use of \(\delta/r=(4+\sum h_i)e-\sum (h_i/r)x_i\) and (T) gives
\[
 \left\|Y(r)-Y_0-r\left(3ae-\tfrac32\sum c_i^2 x_i\right)\right\|\le58r^2.
\]
The error from the scalar sum is at most \(4r^2+48r^3\le10r^2\); the vector sum contributes at most \(48r^2\).

Choose a unit principal eigenvector \(p\); write \(x_i=s_i p+z_i'\), \(b=e\cdot p\). Then \(\sum\|z_i'\|^2=\varepsilon\) and \(c_i=bs_i+e\cdot z_i'\). Hence
\[
 \sum|c_i^2-b^2|\le2\varepsilon+4\sqrt{\varepsilon},\qquad
 \|\sum c_i^2 x_i\|\le2a+2\varepsilon+4\sqrt{\varepsilon}.
\]
The first inequality expands the square, using \(|b|,|s_i|\le1\), \(|e\cdot z_i'|\le\|z_i'\|\), and Cauchy–Schwarz for the sum of four lengths. The second subtracts \(b^2\sum x_i\). We obtain
\[
 \|Y(r)-Y_0\|\le E:=6ra+58r^2+(6\sqrt{\varepsilon}+3\varepsilon)r. \tag{E}
\]
Thus **a further sufficient criterion** (not requiring hull weights beyond the original normalization) is \(r\le1/8,\ E\le\varepsilon S/5\). Indeed if \(g=\varepsilon S\le4\), then \(4E+E^2\le g\) when \(5E\le g\), and \(\|Y(r)\|^2\le4-G_0+4E+E^2\le4\).

**Theorem 2.** Under the original hypotheses, if \(a=\|\sum x_i\|/2\le1/3000\), the original holds for every \(t\in[0,1]\), without any restriction on hull weights, projection multiplicity, pairwise angles or rank.

Proof. The case \(S\le1\) is Theorem 1. If \(S\ge1\), we have the crucial geometric bound \(\varepsilon\ge4a/5\). For \(\varepsilon\ge1/4\) this is immediate. Otherwise \(S\le(4-\varepsilon)b^2+\varepsilon(1-b^2)\), since the sum of all nonprincipal eigenvalues is \(\varepsilon\). Thus \(b^2\ge(1-\varepsilon)/4\ge3/16\), so \(|b|\ge2/5\). Each \(|s_i|\ge\sqrt{1-\varepsilon}>3/4\). There must be two positive and two negative \(s_i\): any other sign pattern gives \(|\sum s_i|>1\), incompatible with \(|\sum s_i|=2a|b|\le2/3000\). In the balanced sign case
\[
 2a|b|=|\sum s_i|\le\sum(1-|s_i|)\le\sum(1-s_i^2)=\varepsilon.
\]
This proves the bound, including exclusion of a rank-one nonzero-resultant limit in this region.

If \(\varepsilon\le1/4\), (E) and \(r\le a\) give \(E\le64a^2+(15/2)a\sqrt{\varepsilon}\). Thus
\[
 E/\varepsilon\le80a+(15/2)\sqrt{5a/4}
 \le80/3000+(15/2)/48<1/5,
\]
using \(5/(4\cdot3000)\le1/48^2\). If \(\varepsilon\ge1/4\), use \(\varepsilon\le4\) to obtain \(E\le64a^2+12a\sqrt\varepsilon\), so \(E/\varepsilon\le256a^2+24a<1/5\). The spectral sufficient criterion applies because \(S\ge1\), completing the proof.

## 4. Exact obstruction to a purely scalar relaxation of (G)

Do not assume that (G) follows just from \(|c_i|\le1,\ 0\le\alpha_i\le1/2,\ \sum\alpha_i=1,\ \sum\alpha_i c_i=0,\ \sum c_i=2a,\ r=ta\). Here is a rational counterexample to that relaxation, NOT a source counterexample. Take
\[
 r=a=4/13,\quad c=(1,1,-5/13,-1),\quad
 \alpha=(0,1/2,0,1/2).
\]
All those scalar restrictions hold. The distances are \(d=(9,9,15,17)/13\), and \(W=(81/44,81/44,360/91,289/60)\), \(h=(4/9,4/9,-2/15,-4/17)\). Since alpha has two levels, the minimum in (N) is the independent weighted two-point variance on the index pairs \((1,3),(2,4)\), i.e. \(\sum W_iW_j(h_i-h_j)^2/(W_i+W_j)\) over those two pairs. Exactly \(B=14/65\), the minimum is \(173464/167635\), and their sum minus \(4r\) is \(50/2579>0\). These data cannot come from an actual resultant-direction geometry: three transverse lengths vanish, while the fourth is positive, contradicting \(\sum z_i=0\). Hence the missing geometric constraint really matters even after the second null is used.

Useful further necessary scalar restrictions from actual geometry are, for each index k, the triangle inequalities on the three lengths \(|\alpha_i-\alpha_k|\sqrt{1-c_i^2}\), \(i\ne k\). They follow by eliminating \(z_k\) from the two null relations. A proof of (G) for feasible transverse geometry would settle the whole original; the scalar relaxation above is insufficient. Alternatively a proof of the actual transverse quadratic-form bound, without the trace Cauchy–Schwarz relaxation, may be stronger.

## 5. Evidence and next obligations

These are analytic mathematical proofs of new sufficient regions, not a fully mechanized Euclidean proof. [FermatWeberInterior4.lean](FermatWeberInterior4.lean), exact blob 8346287f3af8874ee4852fc096e3d225117e6004, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; nine generic scalar declarations use only propext, Classical.choice, Quot.sound and five exact denominator-cleared natural-number comparisons are axiom-free. The spectral theorem, Taylor remainder and Hilbert-space Cauchy–Schwarz are used analytically. Independent review and scoped external priority remain pending. The intermediate times not covered by the new and earlier sufficient regions remain open; no complete original count.
