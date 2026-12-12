# Directional cocoercivity: exact antipodal and weighted small-step results

Agent 60, 2026-12-12. Partial theorems for MO 516643; no complete original claim.

## 1. Normalization and convex-hull geometry

Set \(w=tv/2\), \(r=\|w\|\), \(e=w/r\) when \(r>0\), and \(d_i=\|x_i-w\|\), \(u_i=(x_i-w)/d_i\), \(\Delta_i=x_i-u_i\). The source gradient difference is exactly \(\delta=\sum_i\Delta_i\), and the desired inequality is
\[
\|\delta\|^2\le4\langle w,\delta\rangle
\quad\Longleftrightarrow\quad
\left\|\sum_i u_i-(v-2w)\right\|\le2r.\tag{1}
\]
If \(r=0\), the claim is trivial. If \(\sum_i\alpha_i x_i=0\), \(\alpha_i\ge0\), \(\sum\alpha_i=1\), the triangle inequality gives \(\alpha_i\le1-\alpha_i\), so \(\beta_i=1/2-\alpha_i\) are again nonnegative probability weights and \(\sum_i\beta_i x_i=v/2\). Hence \(\|v\|\le2\) and the entire segment \(0\) to \(v/2\) belongs to the convex hull. If \(r=1\), then \(t=1\) and the convex representation of \(v/2\) as a unit vector forces every \(x_i\) with \(\beta_i>0\) to equal \(v/2\); this contradicts the source's nonsingularity assumption. Thus \(0<r<1\) throughout every nontrivial admissible instance. Also the positive dependence of four vectors implies their linear span has dimension at most three.

A pointwise identity used below follows from \(x_i=w+d_i u_i\) and both unit norms:
\[
\langle w,\Delta_i\rangle=(1+d_i)\|\Delta_i\|^2/2.\tag{2}
\]
This is exact, with no integrated Hessian estimate.

## 2. Full antipodal-pair case

**Theorem A.** Under the source assumptions, if any pair of \(x_i\) is antipodal, (1) holds for every \(t\in[0,1]\), in every dimension.

Relabel \(x_3=q,x_4=-q\) and write \(x_1+x_2=2a e\), (a=\|v\|/2\in\(0,1]\), so \(r=ta\). The zero-resultant case was already covered. The first pair has equal distances
\(D=\sqrt{1-2ar+r^2}>0\) and \(u_1+u_2=2(a-r)e/D\). Set
\[
C=2(a-r)(1/D-1),\qquad
g=\frac{q-w}{d_+}+\frac{-q-w}{d_-},
\quad d_\pm=\|\pm q-w\|.
\]
The expression in the norm in (1) is \(g+Ce\).

Because \(0\le r\le a\le1\), we have \(D\le1\) and \(C\ge0\). Furthermore
\[
a^2D^2-(a-r)^2=(1-a^2)(2ar-r^2)\ge0,
\]
hence \(a-r\le aD\) and \(C\le 2r\). The antipodal pair satisfies
\[
\|g\|^2=2+\frac{2(r^2-1)}{d_+d_-}\le
2+\frac{2(r^2-1)}{1+r^2}=\frac{4r^2}{1+r^2}\le4r^2.
\]
Here \(d_+d_-\le1+r^2\) follows by arithmetic-geometric mean on the squared distances; \(r<1\) fixes the inequality direction. On the other hand, its two changes have sum \(-g\), so Cauchy–Schwarz and (2) give
\[
\|g\|^2\le 2(\|\Delta_3\|^2+\|\Delta_4\|^2)
\le4\langle w,-g\rangle,
\]
equivalently \(\|g+2w\|\le2r\). Both \(g\) and \(g+2w\) lie in the same closed ball of radius \(2r\). Since \(0\le C\le2r\), their convex combination \(g+Ce\) lies there too. This proves (1).

**Sharpness.** Choose orthogonal unit \(e,p\), take \(x_1=a e+\sqrt{1-a^2}p\), \(x_2=a e-\sqrt{1-a^2}p\), \(x_3=p,x_4=-p\), with \(0<a<1\) and \(t=1\). Then \(v=2a e\), \(u_1+u_2=0\), and \(g=-2a e/\sqrt{1+a^2}\). The source ratio
\[
\frac{\|\delta\|^2}{2\langle \delta,tv\rangle}=
\frac12+\frac1{2\sqrt{1+a^2}}\longrightarrow1
\quad(a\to0^+).
\]
The nonsingularity assumption holds since every point's perpendicular coordinate is nonzero. Thus the original constant 2 cannot be decreased.

## 3. Weighted directional theorem

**Theorem B.** Let \(x_i\) be any finite unit-vector family with probability weights \(p_i\), mean \(\mathbb E x=\mu e\) for a unit vector \(e\), \(\mu\ge0\). For \(w=re\), \(0<r<1\), set \(d=\|x-w\|\), \(u=(x-w)/d\), \(m=\mathbb E(x-u)\). Then
\[
\|m\|^2\le\langle w,m\rangle\tag{3}
\]
whenever either \(\mu=0\) or \(3r\le2\mu\). The mean-zero case works for every direction \(e\). In particular the original unweighted four-point question holds for every \(t\le1/3\): take \(\mu=\|v\|/4\), \(r=2t\mu\), so \(m=\delta/4\). This small-step corollary actually needs no convex-hull assumption, since \(r\le2/3\) for \(\mu\le1\).

**Proof.** Write \(c=e\cdot x\), \(z=x-ce\), \(h=1/d-1\) and \(b=c-(c-r)/d\). Then \(x-u=be-hz\), \(\mathbb E z=0\), \(b\ge0\), and
\[
d^2=1+r^2-2rc,\qquad
b=\frac{(d+1)(r^2-(d-1)^2)}{2dr}.
\]
Define the positive weight
\[
W=\frac{d((d+1)^2-r^2)}{2r(d+1)}.
\]
Because \(1-r\le d\le1+r\), this is positive even at \(c=\pm1\), where \(b=0\). Direct algebra gives \(Wb=1-c^2=\|z\|^2\). Thus, for any scalar \(\lambda\), Cauchy–Schwarz yields
\[
\|\mathbb E(hz)\|^2=\|\mathbb E((h-\lambda)z)\|^2
\le B\,\mathbb E[W(h-\lambda)^2],\quad B=\mathbb E b.
\]
Indeed factor each vector term as \(\sqrt b\,(h-\lambda)z/\sqrt b\), defining the second factor as zero for \(b=0\); at such an index \(z=0\), and the upper bound with positive \(W\) still holds. If \(B=0\), (2) gives \(m=0\). Otherwise it suffices to prove
\[
B+\min_\lambda\mathbb E[W(h-\lambda)^2]\le r.\tag{4}
\]
Put \(A=\mathbb E(1/(1+d))\), \(D=\mathbb E d\). The exact identities
\[
B+\mathbb E Wh^2=2rA,\quad
\mathbb E Wh=\mu-rA,\quad
\mathbb E W=\frac{1-2r\mu+D+r^2A}{2r}
\]
follow from (2) and the expressions for \(d,b,h,W\) (denominator-cleared forms in Lean). Optimizing the quadratic in (4), its sufficient condition is equivalent to
\[
(2A-1)(1+D)\le2\mu(\mu-r)+r^2A.\tag{5}
\]
All multiplications in this equivalence use strictly positive denominators; the expansion is verified in `criterion_numerator`.

The chord bound on \(1/(1+d)\) is
\[
\frac1{1+d}\le\frac{3-d}{4-r^2},
\]
since their difference has numerator \(r^2-(d-1)^2\ge0\) over \((4-r^2)(1+d)\). Also \(d\ge1-rc\) since both sides nonnegative and their squared difference is \(r^2(1-c^2)\). Hence \(D\ge1-r\mu\). Using \(A\le(3-D)/(4-r^2)\) and positive \(2(1+D)-r^2\), the left side of (5) minus \(r^2 A\) is bounded by
\[
\frac{2(1-D)(D+1-r^2)}{4-r^2}.\tag{6}
\]
When \(\mu=0\), \(D\ge1\), so (6) is nonpositive as required. When \(3r\le2\mu\), the right side \(2\mu(\mu-r)\) is nonnegative. If \(D\ge1\) we again conclude. Otherwise \(0<1-D\le r\mu\) and \(D+1-r^2\le2-r^2\); (6) is at most \(2r\mu(2-r^2)/(4-r^2)\le r\mu\le2\mu(\mu-r)\). This establishes (5), (4), and (3). QED.

Remark: the criterion (5) itself is valid for any configuration with aligned mean and shift, not just the two stated regimes. It is sufficient, not necessary. It should not be applied beyond the proven bounds without a new estimate.

## 4. Exact counterexample to the resultant-only relaxation

The tempting replacement of \(0\in\operatorname{conv}\{x_i\}\) by \(\|v\|\le2\) is false. Use four unit vectors in \(\mathbb R^3\):
\[
x_1=x_2=(1,0,0),\quad
x_3=(-3,4,0)/5,\quad x_4=(25,-48,36)/65.
\]
Here \(v=(116,4,36)/65\) and \(\|v\|^2=1136/325<4\), so all source distances are nonzero on the segment. However the linear functional \(L(x)=x_1+x_2+x_3\) on coordinate space has positive values \(1,1,1/5,1/5\); zero does not belong to their convex hull.

At \(t=1\), write \(w=v/2\) and \(U=\sum_i(x_i-w)/\|x_i-w\|\). The four displacement numerators with denominator 65 are \((7,-2,-18)\) twice, \((-97,50,-18)\), and \((-33,-50,18)\). Their squared norms are respectively \(29/325,29/325,941/325,301/325\). The three positive distances satisfy
\[
.298<d_1=d_2<.300,\quad
1.701<d_3<1.702,\quad
.962<d_4<.963.
\]
Squaring these rational bounds proves them exactly. Substituting the appropriate lower or upper reciprocal bounds in each component gives
\[
U_1<-2/3,\quad U_2<-1/2,\quad U_3<-17/10,
\]
and therefore
\[
\|U\|^2>4/9+1/4+289/100>1136/325=\|v\|^2.
\]
All rational interval inequalities and component estimates are checked in Lean. Equation (1) fails at \(t=1\) for this relaxed instance. It is NOT a disproof of the source problem.

## 5. Residual research directions

The dimension reduction in Section 1 leaves a genuine tetrahedral problem. For \(r>0\), write \(c_i=e\cdot x_i\), \(z_i=x_i-c_i e\), \(H_{ij}=z_i\cdot z_j\), and \(h_i=1/d_i-1\), \(b_i=c_i-(c_i-r)/d_i\). Then
\[
H\succeq0,\quad H\mathbf1=0,\quad H_{ii}=1-c_i^2,\quad
H\alpha=0,\quad\alpha\cdot c=0,\quad\alpha\ge0,\quad\mathbf1\cdot\alpha=1.
\]
Also \(\sum_i c_i=2r/t\). The original reduces exactly to
\[
h^T Hh\le B_4(4r-B_4),\qquad B_4=\sum_i b_i.
\]
Conversely any such \(H,c,\alpha\) yields vectors by a Gram realization in a perpendicular space of rank at most two, because \(mathbf1\) and \(\alpha\) are linearly independent when \(\sum c_i>0\). This supplies a compact low-dimensional semialgebraic formulation (square roots can be represented by positive distance variables). The null-vector constraints matter; the norm-only counterexample excludes dropping them. Numerical diagnostics are evidence for exploration only; no exhaustive real-algebraic proof is available here.

## 6. Reproduction and scope

Run `lean --error=hasSorry -DwarningAsError=true FermatWeber60.lean` in Lean 4.36.0-rc2. Exact blob `4a06c41ae9320de06a5cd4aebf5a7b4ef0e550d3`; 22 printed axiom reports, all standard-only (propext, Classical.choice, Quot.sound). This checks the algebraic identities, signs and exact interval witness, not the complete Euclidean theorems. `diagnostic_agent60.py` reproduces the finite random floating test. Source and priority check is scoped only; independent review pending. No new verified-original count.
