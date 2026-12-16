# Full one-positive-projection and two-level projection theorems

Agent 18, 2026-12-12. Author-level partial results for MO 516643. The entire four-point conjecture remains open. This note uses A60's exact displacement identities but not the weighted small-step sufficient criterion, which is not sharp for these cases.

## 1. Normalization and a transverse budget

Let \(x_i\) be four unit vectors, \(v=\sum x_i\), \(w=tv/2=re\) with \(0<t\le1\), \(e=v/\|v\|\), \(0<r<1\). (The zero shift is trivial.) Put
\[
 c_i=e\cdot x_i,\quad z_i=x_i-c_i e,\quad d_i=\|x_i-w\|,\quad
 h_i=d_i^{-1}-1,\quad b_i=c_i-(c_i-r)/d_i .
\]
Then \(\sum z_i=0\), \(\sum c_i=2r/t\ge2r\), and \(\delta=\sum_i[x_i-(x_i-w)/d_i]=B_0e-\sum h_i z_i\), where \(B_0=\sum b_i\). Hence the original inequality is equivalent to
\[
 \left\|\sum_i h_i z_i\right\|^2\le B_0 C_0,\qquad
 C_i=r-b_i=(c_i-r)h_i,\quad C_0=\sum_i C_i=4r-B_0. \tag{1}
\]
As in [A60](weighted-antipodal-agent60.md), set
\[
 W(d)=\frac{d((d+1)^2-r^2)}{2r(d+1)}>0.
\]
We have \(W(d_i)b_i=1-c_i^2=\|z_i\|^2\) and thus \(b_i\ge0\). Since \(d_i^2=1+r^2-2rc_i\), direct substitution gives
\[
 C_i-W(d_i)h_i^2=\frac{r(d_i-1)}{d_i+1}. \tag{2}
\]
This sign-sensitive budget is central. If all \(C_i>0\), the transverse cancellation permits any scalar \(k\) in
\[
 \|\sum h_i z_i\|^2=\|\sum(h_i+k)z_i\|^2
 \le C_0\sum_i\frac{(h_i+k)^2(1-c_i^2)}{C_i}. \tag{3}
\]
We will pay the excess contribution of the positive projection using unused negative-projection budgets.

## 2. Exactly one positive projection: all times, no hull hypothesis needed

**Theorem 1.** If the four unit vectors have \(v\ne0\) and exactly one \(c_i>0\), the source inequality holds for all \(t\in[0,1]\), even without \(0\in\operatorname{conv}\{x_i\}\).

Write the projections as \(B,-A_1,-A_2,-A_3\) with \(B>0,A_j\ge0\). Then \(2r+\sum A_j\le B\le1\), so \(r\le1/2\) and all relevant distances are positive. Denote the positive-point distance by \(D=\sqrt{1-2rB+r^2}<1\), the three others by \(d_j=\sqrt{1+2rA_j+r^2}>1\). Write \(H=1/D-1>0\), \(K_j=1-1/d_j>0\), \(k=\min K_j\), \(M=(B-r)H>0\), \(L_j=(A_j+r)K_j>0\), and \(\epsilon_+=r(1-D)/(D+1)\), \(\epsilon_j=r(d_j-1)/(d_j+1)\). Formula (2) reads
\[
 M=W(D)H^2-\epsilon_+,\qquad L_j=W(d_j)K_j^2+\epsilon_j.
\]
Use \(k\) in (3). Write \(b_+\) for the displacement coefficient of the positive point and \(b_j\) for the other three. Its positive summand is
\[
 \frac{(H+k)^2(1-B^2)}{M}
 =b_+(1+k/H)^2(1+\epsilon_+/M)=b_+(1+E).
\]
Its other summands are at most \(b_j(1-k/K_j)^2\), because \(L_j\ge W(d_j)K_j^2\). Since \(A_j\le B\), we have \(b_j=(1-A_j^2)/W(d_j)\ge b_+ W(D)/W(d_j)\), even when \(b_+=0\). Thus (1) follows if
\[
 E\le \sum_{j=1}^3 \frac{W(D)}{W(d_j)}(2f_j-f_j^2),\qquad f_j=k/K_j\in(0,1]. \tag{4}
\]

Put \(x=r/B\), \(u=\min_j A_j/B\), \(m=2u+x\), \(z=m/(2-x)\), \(Q=D(D+1)/2\). Then \(0<x\le1/2\), \(0<z\le1/3\), \(x\le z(2-x)\), and \(0<Q\le1\). Indeed \(\sum A_j/B\le1-2x\) gives \(3m\le2-x\). Consequently \(x/(1-x)\le2z/(1-z)\).

The minimum \(k\) corresponds to the minimum \(A_j\). The exact formulas
\[
 K_j=\frac{r(2A_j+r)}{d_j(d_j+1)},\qquad
 H=\frac{r(2B-r)}{D(D+1)}
\]
give \(k/H\le zQ\) because the smallest negative distance is at least 1. Also
\[
 \frac{\epsilon_+}{M}=\frac{xD}{(1-x)(D+1)}
 \le\frac{2zD}{(1-z)(D+1)}.
\]
Therefore
\[
 \frac{E}{Q}\le 2z+z^2 Q+\frac{4z}{1-z}
 \left(\frac{1+zQ}{D+1}\right)^2
 \le \frac{17z}{4(1-z)}. \tag{5}
\]
For the last inequality, \(1/2\le1-r\le D\le1\), and
\((1+zQ)/(D+1)=1/(D+1)+zD/2\le3/4\): the function of \(D\) decreases on \([1/2,1]\) for \(z\le1/3\), and its value at \(1/2\) is at most \(2/3+1/12\). Finally \((2z+z^2)(1-z)\le2z\).

For the negative budget, write \(m_j=2A_j/B+x\); \(\sum m_j\le2-x\). Since \(d_j(d_j+1)\) increases with \(A_j\), \(f_j\ge m/m_j\). One minimum index has \(f_j=1\); the remaining two have sum at least \(4m/(2-x-m)=4z/(1-z)\) by the harmonic-mean inequality. Using \(2f-f^2\ge f\) for \(0\le f\le1\), the sum of the three gains is at least \((1+3z)/(1-z)\).

Furthermore \(d_j^2\le1+2rB-3r^2\le1+B^2/3\le4/3\), and \(d_j\le7/6\), so \(d_j^2+d_j\le5/2\). As \(r\le1/2\) and \(D+1\ge3/2\), \(1-r^2/(D+1)^2\ge8/9\). The explicit formula for \(W\) now gives
\[
 \frac{W(D)}{W(d_j)}
 \ge \frac{(8/9)D(D+1)}{5/2}=\frac{32}{45}Q.
\]
Thus the right side of (4) is at least \((32/45)Q(1+3z)/(1-z)\). This dominates (5), since
\[
 \frac{17}{4}z\le\frac{32}{45}(1+3z)
 \quad(0\le z\le1/3);
\]
after multiplication by 180 this is \(765z\le128+384z\), with strict margin at \(z=1/3\). This proves (4), (3), and (1). The argument is dimension independent and does not invoke hull weights. QED.

## 3. All configurations with at most two distinct projections

**Theorem 2.** Under the original convex-hull assumption, if the projections \(c_i\) take at most two values, the inequality holds for all \(t\in[0,1]\).

If \(v=0\), trivial. Otherwise the hull requires at least one nonpositive projection. A single positive point is Theorem 1. The only other multiplicity possibilities are two positive and two nonpositive, or three positive and one nonpositive. There cannot be just one projection value when \(v\ne0\), and a zero singleton with all three positive would have to represent the origin alone, impossible for a unit vector.

### Two of each
Write \(c_1=c_2=a>0\), \(c_3=c_4=b\le0\), so \(a+b>0\), \(r=t(a+b)\le a+b\le a\). Let \(Z=z_1+z_2=-z_3-z_4\). Since each pair has equal perpendicular norms, \(z_1-z_2\) and \(z_3-z_4\) are perpendicular to \(Z\). If \(Z\ne0\), any hull dependence with nonnegative weights \(\alpha_i\) of sum one, projected onto \(Z\), forces \(\alpha_1+\alpha_2=\alpha_3+\alpha_4=1/2\). Projecting onto \(e\) then forces \(a+b=0\), contradiction. Hence \(Z=0\). The transverse term in (1) vanishes because each pair has equal distance. Also \(d_a\le1\), \(d_b\ge1\), so every \(C_i=(c_i-r)h_i\ge0\). Since \(B_0\ge0\), (1) follows.

### One negative and three equal positive projections
Write projections \(-A,B,B,B\) with \(A>0,B>0\). The original convex hull gives a probability dependence \(\alpha\); each \(\alpha_i\le1/2\) by the triangle inequality for the unit vectors. Its singleton weight is \(B/(A+B)\), hence \(A\ge B\). Therefore \(r\le(3B-A)/2\le B\). As in Section 2, put \(d=\sqrt{1+2rA+r^2}\), \(D=\sqrt{1-2rB+r^2}\), \(K=1-1/d\), \(H=1/D-1\), \(L=(A+r)K\), \(M=(B-r)H\), and \(\epsilon_-=r(d-1)/(d+1)\), \(\epsilon_+=r(1-D)/(D+1)\). Here \(M\ge0\) may vanish, and \(r<1\) follows from the source hull/nonsingularity argument in A60. Thus all denominators stay positive. We have \(d+D\ge2\): \(d\) is at least the distance to the antipode of a point with projection \(B\), and the sum of the distances from \(w\) to two antipodes is at least 2. Since \(d\le1+r<2\), \(D+1\ge1\), this gives \(\epsilon_-\ge\epsilon_+/3\).

By (2),
\[
 C_0=L+3M=W(d)K^2+\tfrac13 W(D)H^2+
 \epsilon_-+\tfrac83 M-\tfrac13\epsilon_+
 \ge W(d)K^2+\tfrac13 W(D)H^2.
\]
Let \(Z\) be the perpendicular part of the singleton, so \(\|Z\|^2=1-A^2\) and the perpendicular sum of the three positives is \(-Z\). Their common reciprocal factor gives transverse norm squared \((H+K)^2\|Z\|^2\). Also
\[
 B_0=(1-A^2)/W(d)+3(1-B^2)/W(D)
 \ge \|Z\|^2(1/W(d)+3/W(D)).
\]
Weighted two-term Cauchy--Schwarz yields
\[
 (H+K)^2\le (W(d)K^2+W(D)H^2/3)(1/W(d)+3/W(D)).
\]
Multiplying by \(\|Z\|^2\) proves (1), including \(M=0\) and \(\|Z\|=0\). QED.

## 4. Scope and reproducibility

These are exact partial theorems in the full original time range; neither assumes that all distances are equal nor an integrated Hessian norm bound. Theorem 1 is stronger than the original hypothesis on its projection sign chamber. Theorem 2 includes the equal-pair-projection configurations at every time, rather than only the endpoint. The remaining cases have at least two positive projections and at least three distinct projections, in addition to the constraints not already covered by A60/A115. In particular a generic tetrahedral configuration with two positive and two negative projections is not settled.

[FermatWeber18.lean](FermatWeber18.lean), exact blob 32cd8a26632d17b4deffafc62c9dcda5db820ce9, was locally replayed with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true. Thirteen scalar declarations passed with only propext, Classical.choice, Quot.sound. These verify denominator-cleared identities and the central ordered-field bounds, not the Hilbert-space proof end to end. Independent mathematical review and scoped external priority assessment are pending. No new complete original count.
