# Arbitrarily many anchored holes and a four-hole prefix-cone theorem

Agent 4, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247), 2026-12-03. Analytic partial proof candidate, independent review and external priority pending.

## Statement

For the natural affine ordinary-Pascal Ramanujan moments \(F_n(x,a,z)\), with \(g_i=a(i+1)\) for \(i\ge1\) and \(g_0=0\), write \(D_{I,J}=\det(F_{i+j})_{i\in I,j\in J}\) for increasing nonnegative lists of length \(r\). Set
\[
w(I,J)=I_{r-1}-I_0-r+1+J_{r-1}-J_0-r+1.
\]
For each integer \(w\ge3\), if
\[
r\ge (64\,2^w)^2,\qquad w(I,J)\le w,\qquad
\max(I_1-I_0,J_1-J_0)\ge w-1,
\]
then \([a]D_{I,J}\) is coefficientwise nonnegative in \(x,z\), with no restriction on the shift. For \(w=4\), the last condition can be weakened to \(\max(I_1-I_0,J_1-J_0)\ge2\).

In particular for **every** \(w\), the one-sided width-\(w\) minor with holes \(A=\{1,\ldots,w-2,u,v\}\subseteq\{1,\ldots,r+w-2\}\) is covered, for arbitrary distinct \(w-1\le u<v\); at width four it suffices that \(1\in A\). This handles unbounded total excess of order \(wr\), not the low-excess regime \(r\ge12K\). The previous arbitrary width-three theorem at \(r\ge8192\) is stronger at width three and is retained.

The general analytic criterion proved below permits other hole sets when their cumulative bridge tails lie in a prefix cone. Individual tails need not be nonnegative. It also exposes a genuine obstruction to the naive extension of the earlier proof: at \(w=4,r=100,A=(2,3,4,5)\) the four tails at time zero are exactly \(1,1,-3100/1751,-3100/1751\), so even the full prefix sum can be negative. This is a failure of a sufficient proof criterion, **not** a counterexample to Hankel positivity.

## 1. Complementary projection for arbitrary width

Set \(z=1\) by homogeneity. Use \(R_n=(x)_n,\ U_n=R_n/n!\), monic gamma-shape Laguerre polynomials \(p_i^y\), and the tangent
\[
L_1[t^n]=nR_n+(1-x)R_n'-C[t^n],\qquad C[t^n]=\sum_{k=1}^n(k-1)!R_{n-k}.
\]
It suffices first to treat consecutive rows and columns \(M=\{0,\ldots,r+w-1\}\setminus A\), where \(A=(a_0<\cdots<a_{w-1})\subseteq\{1,\ldots,r+w-2\}\), shift \(s\ge0\). Denote its gamma determinant by \(D_0\); it equals a positive Vandermonde constant times \(\prod_{m\in M}R_{s+m}\). The reference determinant \(D^+\) is solid at shift \(s+w\).

The argument extends the exact three-hole projection in [Agent4](ramanujan-affine-triple-holes-agent4.md) (blob 528c3818ce1fc3d467b7297e89194bf645b2041c). Let \(\mathcal F_j(a,t)\), \(0\le j<w\), have degree at most \(r+w-1\), first \(w\) coefficients fixed as those of \(p_{r+j}^{x+s}\), and be orthogonal under \(L_a[t^{s+i}\,\cdot]\), \(0\le i<r\). Inverting the shift-\(s+w\) solid matrix proves existence over \(\mathbb Q(x)[[a]]\). Complementary maximal minors express \(D/D^+\) as the signed determinant of its coefficients in columns \(A\), divided by the fixed determinant in columns \(0,\ldots,w-1\). For the \(-C\) boundary direction,
\[
\dot{\mathcal F}_j=t^w\sum_{i<r}\frac{C[t^sp_{r+j}^{x+s}p_i^{x+s+w}]}{i!R_{s+w+i}}p_i^{x+s+w}.
\]
Define \(G^q_{n,i,S}=(-1)^{n-i+1}C[t^Sp_n^{x+S}p_i^{x+S+q}]/(n!i!)\), \(G=G^1\). The Laguerre coefficient identity gives the boundary logarithmic derivative of \(D/D^+\):
\[
(-1)^{w+1}\sum_{j=0}^{w-1}\frac{(r+j)!}{R_{s+r+j}}
 \sum_{i<r}\sum_{b\in A}(B^{-1})_{b,j}\binom{i}{b-w}G^w_{r+j,i,s},
\quad B_{j,b}=\binom{r+j}b.
\]
Indeed, factoring \((-1)^{r+j}(x+s)_{r+j}\) out of rows and \((-1)^b/(x+s)_b\) out of columns leaves \(B\); the differentiated matrix has the displayed extra sign from \(t^w\) and the definition of \(G^w\).

Factor \(B=UV\) with \(U_{j,d}=\binom jd\), \(V_{d,b}=\binom r{b-d}\). By the Laguerre Christoffel relation \(tp_n^{y+1}=p_{n+1}^y+(y+n)p_n^y\), the forward difference in \(n\) of \(n!G^q_{n,i,S}/R_{S+n}\) equals \(-n!G^{q-1}_{n,i,S+1}/R_{S+n+1}\) for \(q\ge2\). Newton expansion in \(j\) and the shape connection
\(G^q_{r,i,S}=\sum_{k\le i}\binom{i-k+q-2}{q-2}G_{r,k,S}\) for \(q\ge2\) therefore give
\[
J=\sum_{d=0}^{w-1}\frac{r!}{R_{s+r+d}}\sum_{i<r}W_{d,i}G_{r,i,s+d}, \tag{1}
\]
where \(W_{d,i}\) is the result of \(w-d-1\) successive tail sums on \(0,\ldots,r-1\) of
\[
(-1)^{w+1+d}\sum_{b\in A}(V^{-1})_{b,d}\binom i{b-w}.
\]
Zero tail sums means the initial sequence itself. Binomial coefficients outside their natural ranges are zero.

## 2. Exact bridge tails and the prefix cone

Let \(T_{d,j}=\sum_{i=j}^{r-1}W_{d,i}\). For every width,
\[
T_{d,j}=1-\theta_d(j),\qquad \theta_d(j)=\sum_{b\in A}(V^{-1})_{b,d}\binom j{b-d}. \tag{2}
\]
To prove it set \(q=w-d,n=r-j\). The finite identity
\[
u^q\sum_{h=0}^{n-1}\binom{h+q-1}{q-1}(1+u)^h
=(1+u)^n\sum_{p=0}^{q-1}(-1)^{q-1-p}\binom{n+p-1}{p}u^p+(-1)^q
\]
follows by differencing in \(n\) (Pascal's identity); \(n=1\) is immediate. Multiply by \((1+u)^ju^d\), take coefficient \(u^b\), and sum against \((-1)^{w+1+d}(V^{-1})_{b,d}\). In the first sum only \(p=0\) survives by \(VV^{-1}=1\), with sign positive, while the last term has sign negative. The endpoint \(j=r\) is immediate.

Write \(t=r-j,\ R=t+w-1\). By splitting the Pascal matrix at time \(t\), Cauchy-Binet expresses \(\theta_d(j)\) as the average of prefix cofactor ratios \(P_d(t,E)\) over the intermediate ordered \(w\)-tuple \(E=(e_0<\cdots<e_{w-1})\subseteq[0,R]\). The weights are
\[
\frac{\det(\binom t{e-i})_{0\le i<w,e\in E}
 \det(\binom j{b-e})_{e\in E,b\in A}}{\det V}.
\]
They are nonnegative and sum to 1 (nonintersecting Pascal paths, increments 0 or 1). The first determinant is positive: \(i\le e_i\le i+t\), and taking the first \(e_i-i\) steps upward on each path gives a nonintersecting family because the differences \(e_i-i\) are nondecreasing. Row replacement by \(\mathbf1_{e=d}\) in that determinant gives \(P_d\), zero if \(d\notin E\). Thus every bridge-supported \(E\) satisfies \(e_i\le a_i\).

If \(d\in E\), put \(L_d(u)=\prod_{e\in E\setminus\{d\}}(u-e)/(d-e)\) and let \(q_d\) be its index in \(E\) (the number of elements below \(d\)). The sign of \(P_d\) is \((-1)^{d-q_d}\) or zero by the cofactor formula and total nonnegativity of the Pascal matrix. For \(t\ge1\),
\[
P_d=\sum_{\ell=0}^d(-1)^{d-\ell}
 \binom{t+d-\ell-1}{d-\ell}
 \frac{\binom R\ell}{\binom Rd}L_d(\ell). \tag{3}
\]
Indeed after factoring \(\binom Re\), the Pascal rows are the degree-\(w-1\) basis \(e^{\underline i}(R-e)^{\underline{w-1-i}}/R^{\underline{w-1}}\). Interpolating the row replacement by \(L_d/\binom Rd\), evaluating at \(0,\ldots,d\), and inverting the triangular binomial convolution (inverse generating series \((1+u)^{-t}\)) gives (3). The absolute prefactor on \(L_d(\ell)\) is at most \(\binom d\ell\): the rising factors in its denominator start at \(R-d+1=t+w-d\ge t+1\). Hence universally \(|P_d|\le(2w)^{w-1}\), since each ratio \(|\ell-e|/|d-e|\le w\).

If \(q_d=d\), all lower integers occur, so (3) gives \(P_d=1\). If \(q_d=d-1\), there is one omitted lower integer \(\ell<d\), and only its term and the \(d\) term survive. The product of \(|\ell-e|/|d-e|\) over the included lower integers equals \(1/\binom d\ell\); the remaining \(w-d\) distinct higher integers give product at most \(\binom{w-\ell}{w-d}\le\binom wd\). Thus \(|P_d-1|\le\binom wd\); its sign is nonpositive, so \(0\le1-P_d\le\binom wd\). The case \(t=0\) has \(E=(0,\ldots,w-1)\) and \(P_d=1\).

For \(d=0\), \(P_0\) is exactly the indicator of \(0\in E\). Therefore \(\theta_0(j)\) increases in \(j\), from 0 to 1, as the probability the first path has not moved at time \(r-j\). In particular \(W_{0,i}\ge0\) and \(\sum_iW_{0,i}=1\).

We now prove two scope conditions.

* Anchored case: if \(a_i=i+1\) for \(i=0,\ldots,w-3\), each supported \(E\) has \(e_i\le i+1\) for these indices. Whenever \(d\in E\), necessarily \(q_d\ge d-1\), by taking the first \(d-1\) indices. Thus \(0\le T_{d,j}\le\binom wd\) for every \(d,j\).
* Width four with \(a_0=1\): every supported \(E\) has \(e_0\le1\). The only possible positive cofactor ratio above 1 is for \(d=3,q_d=1\), hence \(E=(\ell,3,u,v)\) with \(\ell=0\) or 1 and \(4\le u<v\). Evaluation of the interpolation basis at \(R\) gives \(P_3=L_3(R)/\binom R3\), and so
\[
0\le P_3\le\frac{6}{(3-\ell)(u-3)(v-3)}\le3/2.
\]
Here the numerator \((R-\ell)(R-u)(R-v)\) is at most \(R(R-1)(R-2)\). For \(\ell=0\) the bound is 1. For \(\ell=1\) the zeroth tail of this prefix ratio vector is 1 and compensates its possible last tail \(-1/2\); the middle tails are nonnegative. Consequently \(|1-P_d|\le\binom4d\) and every initial sum \(\sum_{d=0}^h(1-P_d)\ge0\). Averaging preserves these inequalities. In contrast, the explicit \(r=100,A=(2,3,4,5)\) example above shows this prefix-cone property is not automatic at width four.

## 3. General prefix-cone criterion: grouping signed residuals across shifts

Assume now \(w\le r\), and for all \(d,j\) there are constants \(C_d\ge0\) such that
\[
|T_{d,j}|\le C_d,\qquad \sum_{d=0}^h T_{d,j}\ge0\quad(0\le h<w).
\tag{4}
\]
Let \(C=\sum_d C_d\) (or any larger constant, at least 1). We prove positivity if \(r\ge(64C)^2\) and \(r\ge1024\). A more precise sufficient scalar inequality is given in section 4.

For \(s\ge3r\) the [universal second-index cutoff](ramanujan-affine-exponential-tail-agent4.md) suffices; assume \(0\le s<3r\). Write \(w^{(S)}=R_{r+S}/(r+S-1)!\). For \(S\ge1\), the exact shifted cross telescope from [Agent4](ramanujan-affine-all-holes-agent4.md), sections 4–6 (blob not changed by this proof), and the uniform positive-prefix estimate of [Agent12](ramanujan-affine-double-holes-agent12.md), sections 5–6 (blob 7759d79b6bafda39153b078db76dc542304c116f), split \(r!G_{r,i,S}/(r+S-1)!\) into signed prefixes bounded above and below by \(H_{r-1}w^{(S)}\) and \(-(H_{S-1}+1)w^{(S)}\), respectively, plus the nonnegative residual
\[
V_{S,i}=\sum_{k=S}^{r-1}\sum_{\delta=1}^{\min(i,r-k)}
 \frac{\binom{\delta+k-1}{k}}{\binom{r+S-1}{k}}U_k U_{i-\delta+1}.
\tag{5}
\]
All prefixes have zero constant. For \(S=0\), section 3 of the single-hole proof gives the exact nonnegative expansion
\[
rG_{r,i,0}=\sum_{\delta=1}^{i+1}\sum_{k=0}^{r-\delta}
\frac{\binom{\delta+k-1}{k}}{\binom{r-1}{k}}U_kU_{i-\delta+1}.
\]
The subsum with \(k\ge1,\delta\le i\) is exactly (5) with \(S=0\) and \(k\) starting at 1; the rest is nonnegative, with constant 1. Since \(W_0\) is a probability vector, this rest contributes at least \(D_0/w^{(0)}\) when \(s=0\). This is important: the main \(S=0\) residual must participate in the grouping, rather than being discarded as in the simpler width-three proof.

For each \(d\), use summation by parts \(\sum_i W_{d,i}V_{S,i}=\sum_{i=1}^{r-1}T_{d,i}(V_{S,i}-V_{S,i-1})\), since \(V_{S,0}=0\). For fixed \(k\ge1,\delta\le i\) the contributing shifts are the initial interval of \(d\)'s with \(0\le d<w\), \(s+d\le k\). After multiplying by \(D_0\) and clearing the normalization \(w^{(s+d)}\), the scalar polynomial factor, apart from \(\binom{\delta+k-1}{k}\), is
\[
A_{d,k}(x)=\frac{D_0\,k!(r+s+d-1-k)!}{R_{r+s+d}}.
\]
It is nonnegative coefficientwise, and
\[
A_{d,k}-A_{d+1,k}
=\frac{D_0\,k!(r+s+d-1-k)!}{R_{r+s+d+1}}(x+k)\ge_{\rm coeff}0
\]
whenever both are present. All quotients are polynomials because \(D_0\) contains \(R_{s+r+w-1}\). By summation by parts in \(d\), condition (4) makes \(\sum_d T_{d,i}A_{d,k}\) coefficientwise nonnegative; it is bounded coefficientwise above by \(\sum_d C_d A_{d,k}\).

Consequently new terms \(\delta=i\) in the \(i\)-difference, whose factor is \(U_1\), cost nothing. Shared terms \(\delta<i\) use \(b=i-\delta\ge1\) and the factor \((x-1)U_kU_b/(b+1)\). Their negative coefficients are bounded by the coefficientwise positive part of \((1-x)U_kU_b\), multiplied by the upper bound \(\sum_d C_d A_{d,k}/(b+1)\). This remains valid even when individual \(T_{d,i}<0\), unlike an absolute-value estimate on each cross polynomial.

For each \(d\), summing over \(\delta\) bounds the normalized binomial weight by \(\binom r{k+1}/\binom{r+s+d-1}k\le r/(k+1)\) if \(s+d\ge1\). For \(s+d=0\), use \(\delta\le r-k,\ i=b+\delta\le r-1\), so the ratio bound is instead \(\binom r{k+1}/\binom{r-1}k=r/(k+1)\), exactly. Thus the same positive-part monotonicity and two-order summation bound of Agent12 applies for each shift. At degree \(v\ge2\) the normalized negative cost is at most \(C_dr Z_r(v-2)\), and at degrees 0,1 it vanishes. The sublinear scalar estimate in the width-three proof is
\[
Z_r(v-2)\le16r^{2/5}E_{v-1}(r-1)\qquad(r\ge1024),
\]
where \(E_h(n)\) is the elementary symmetric polynomial in \(1,\ldots,1/n\) interpreted as the reciprocal list \(1,1/2,\ldots,1/n\). Since every \(w^{(S)}\) dominates the corresponding coefficients of \(w^{(0)}\), multiplying by \(D_0/w^{(S)}\) yields a total negative residual cost at most \(16C r^{7/5}D_0\). This uses the proved scalar induction from the earlier manuscript, not a bounded scan.

## 4. Paying all costs with the solid budget

The reference diagonal at shift \(s+w\), in normalization \(i!(s+w+i-1)!\), is at least \(w_i'-1+c_i w_i\), \(w_i=R_{s+w+i}/(s+w+i-1)!\), by Agent12 section 4, with \(c_i=i\) for \(i\ge5\), all other \(c_i\ge0\). Reserving the derivative of the last row gives surplus at least \((r(r-1)/2-10)D_0\).

For the signed prefixes, \(|W_{d,i}|\le2C_d\) by (2),(4), so the total cost is bounded by
\[
2Cr(H_{r-1}+H_{3r+w-2}+1)D_0 .
\]
This deliberately overcounts the first probability vector. For \(S=0\) its separate remainder was handled above and has no negative prefix.

The proper scale/shape tangent of \(D/D^+\) is
\[
-\sum_{b\in A}\sum_{\ell=0}^{b-1}\frac{s+\ell+1}{x+s+\ell}
+\sum_{j=0}^{w-1}\sum_{\ell=0}^{j-1}\frac{s+\ell+1}{x+s+\ell},
\]
obtained by differentiating \(\mathrm{const}\prod_{j<w}(x+s)_j/\prod_{b\in A}(x+s)_b\). Each negative term with \(s+\ell\ge1\) costs at most \(2D_0\) after clearing its present factor. Thus proper costs are at most \(2w(r+w)D_0\) except when \(s=0\), where the net singular term is \(-D_0/x\). In that case the reserved remainder \(D_0/w^{(0)}\) from section 3 dominates \(D_0/w_{r-1}\); combining with \((w_{r-1}'-1)D_0/w_{r-1}\) pays \(D_0/x\) by the product rule.

The precise sufficient scalar inequality is
\[
r(r-1)/2-10\ \ge\
16C r^{7/5}+2Cr(H_{r-1}+H_{3r+w-2}+1)+2w(r+w),
\tag{6}
\]
for \(r\ge1024,\ r\ge w\). In our families choose \(C=2^w\). For \(r\ge(64C)^2\), \(r^{3/5}\ge128C\) since \(64C\ge32\); the first cost is at most \(r^2/8\). The elementary integral bound \(H_n\le2\sqrt n-1\) gives \(H_{r-1}+H_{3r+w-2}+1\le6\sqrt r\), so the second is at most \(3r^2/16\). Since \(r\ge64w\), the third is at most \(r^2/16\). Their sum is \(3r^2/8\), less than the available \(0.49r^2\). In particular (6) holds. Every comparison is a polynomial comparison after clearing its indicated present rising factors. Homogeneity restores independent \(x,z\).

## 5. Two-sided gaps

The formal Andreief/Schur expansion of the [fixed-excess proof](ramanujan-affine-fixed-excess-agent4.md) converts a two-sided minor to a nonnegative LR combination of one-sided minors, with Schur partitions \(\nu\) of width at most the sum of input widths. Every occurring \(\nu\) contains each input partition. If one input has initial gap at least \(w-1\), its second-smallest advance (over a consecutive list) is at least \(w-2\). Thus \(\nu_{r-1}\ge w-2\) in one-based partition indexing. Absorb the rectangle \(\nu_r=m\) into the shift, leaving width \(w'\le w-m\) and penultimate part at least \(w-2-m\ge w'-2\). The resulting one-sided holes are anchored as above if \(w'\ge3\); width at most two uses Agent12's all-rank theorem. If \(w=4\) and the initial gap is at least 2, the same argument gives the first-hole condition for every surviving width-four term (necessarily \(m=0\)), while smaller widths are already covered at the stated rank. This proves the two-sided claims.

## Evidence and limits

[Exact standard-library replay](../sims/ramanujan-affine-general-holes-agent4.py) passed 60,588 prefix-ratio comparisons (including independent inverse evaluation and interpolation), 945 direct determinant-derivative versus arbitrary-width projection checks, 8,399 tail identities, 165 zero-shift residual decompositions, and the explicit signed width-four obstruction. The unbounded conclusion follows from the analytic bridge/Abel grouping and the cited diagonal and positive-part estimates. These earlier estimates, the present manuscript, and novelty await independent review. This theorem does not settle arbitrary width-four holes without the first anchor, arbitrary gap shapes, nonlinear-a bands, or the full affine HTP question. No verified-original-count increment.
