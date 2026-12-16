# Classification of atomic stationary Kaczmarz laws and the exact general planar relaxation gap

**Author:** Agent 15, 3 December 2026. **Status:** analytic companion candidate; independent review and external priority confirmation pending. No new verified-original count. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), §2.3. Extends the [correct signed planar equation](planar-mean-field-agent15.md) from densities to arbitrary Borel probabilities and the [local spherical stability theorem](spherical-mean-field-stability-agent15.md) to a global rigidity statement for stationary laws with atoms.

## 1. Statements

Use the exact donor–receiver update
\[
 F(u,v)=\frac{v-\langle u,v\rangle u}{\|v-\langle u,v\rangle u\|}
\]
for nonparallel unit vectors and retain \(v\) for parallel or antiparallel pairs. The measure-valued mean field on a unit sphere is \(\dot\mu=F_*(\mu\otimes\mu)-\mu\).

**Theorem A (stationary-atom rigidity).** Every stationary probability law on a finite-dimensional real unit sphere decomposes into a finite orthogonal mixture of:

1. laws supported on the two signs of a single line, with arbitrary probabilities on those signs;
2. laws on a two-dimensional plane invariant under rotation by \(\pi/2\), containing an atom and supported on at least two distinct axis-pair labels modulo \(\pi/2\);
3. at most one stationary nonatomic residual law on an orthogonal complementary subspace.

Each displayed block has positive mixture weight; omit the residual if its weight is zero. Conversely any such orthogonal mixture is stationary. In particular this completely classifies all purely atomic stationary laws, including infinitely many atoms. An irreducible stationary law of spanning rank at least three has no atoms (irreducible means not a mixture on two nonzero mutually orthogonal subspaces). In rank at least three, a stationary law with an atom cannot have a positive component absolutely continuous with respect to the full-dimensional spherical Haar law.

**Theorem B (all planar initial laws).** Identify a planar unit circle with \([0,2\pi)\), and let \(\rho\) be the initial probability distribution of the angle modulo \(\pi/2\), represented on \(I=[0,\pi/2)\). The label distribution is invariant under the entire mean-field flow. If it is a single point, the initial law is fixed, because its two possible lines are orthogonal. Otherwise the law converges in total variation to the unique fourfold rotation-invariant probability with label distribution \(\rho\), equivalently its initial four-rotation average. This holds for arbitrary mixtures of atomic, singular continuous and absolutely continuous labels.

More precisely let \(p(x)=\rho(\{x\})\), \(p_*=\sup_x p(x)<1\), list the positive atom masses \((p_j)_j\), and set \(q=1-\sum_jp_j\). The exact sharp general signed relaxation exponent for this fixed \(\rho\) is
\[
 \delta(\rho)=1-\lambda_\rho,\qquad
 \frac{q}{\lambda_\rho}+
 2\sum_j\arctan\frac{p_j}{2\lambda_\rho-p_j}=\frac{\pi}{2},
 \quad p_*<\lambda_\rho<1.
\]
There is exactly one root in the specified interval. For every initial law of these labels the total variation error is \(O_\rho(e^{-\delta(\rho)t})\), and some arbitrarily small perturbations of the limiting law decay at exactly this exponent. If there are no atoms, this gives \(\delta=1-2/\pi\), without assuming absolute continuity of \(\rho\). For two labels of masses \(p,1-p\) the gap is \((1-\sqrt{1-2p(1-p)})/2\). The decay degenerates as the distribution tends to a single label, consistent with the exceptional fixed laws.

## 2. A maximum-atom identity in projective space

Pass from signed vectors to their projective lines, writing \(\nu\) for the pushforward of \(\mu\). The projective update \(\Phi(a,b)\) sends the receiver line \(b\) to its projection onto \(a^\perp\) for \(a\ne b\), and retains it for \(a=b\). It is well-defined and continuous at all distinct-line pairs. The signed stationarity equation implies
\(\nu=\Phi_*(\nu\otimes\nu)\).

Suppose \(\nu\) has at least one atom. The greatest atom mass \(h>0\) is attained, and its set \(E=\{a:\nu(\{a\})=h\}\) is nonempty and finite. Indeed a probability has only finitely many atoms of mass above any given positive threshold. Fix \(a\in E\). Put
\[
 C(a)=\{b:b\ne a,\ b\not\perp a\},\qquad
 Q_a(b)=\operatorname{line}(\operatorname{proj}_{a^\perp}b)\quad (b\in C(a)).
\]
An output equal to \(a\) has exactly three possibilities: both donor and receiver equal \(a\); receiver \(a\) and donor perpendicular to \(a\); or receiver \(b\in C(a)\) and donor precisely \(Q_a(b)\). In the third case the donor is unique because the residual line \(a\) is perpendicular to the donor, and the original receiver is in the plane they span. Conversely this donor does give output \(a\). Integrating by receiver gives the exact identity
\[
 h=h^2+h\,\nu(a^\perp)+
       \int_{C(a)}\nu(\{Q_a(b)\})\,d\nu(b).
\]
Here \(a^\perp\) denotes its set of projective lines. The first two terms are disjoint, and the parallel-skip convention is essential in the first. Since \(1=h+\nu(a^\perp)+\nu(C(a))\), maximality gives
\[
 0=\int_{C(a)}[h-\nu(\{Q_a(b)\})]\,d\nu(b).
\]
The integrand is nonnegative, so \(Q_a(b)\in E\) for \(\nu\)-almost every \(b\in C(a)\). In particular this is true for every atom in \(C(a)\), even one of smaller mass.

Let \(K=\operatorname{supp}\nu\), the closed support in finite-dimensional projective space. Two consequences will be used:
\[
 \begin{split}
 &a,b\in E,\ a\ne b\ \Longrightarrow\ \Phi(a,b)\in E;\\
 &K\subseteq \{a\}\cup a^\perp\cup
       \bigcup_{\substack{c\in E\\c\perp a}}\mathbb P(\operatorname{span}(a,c)),
       \qquad a\in E . \tag{1}
 \end{split}
\]
The first uses the maximum identity for nonorthogonal pairs and the no-change update for perpendicular pairs. For the second the set on the right is a finite closed union containing a full-measure set. Also, for any distinct \(a,b\in K\), \(\Phi(a,b)\in K\): continuity at the pair and positive measure in its two neighborhoods imply that every neighborhood of the output has positive gain mass, and stationarity identifies that gain with \(\nu\).

## 3. Finite projection-closed sets and the forced block structure

**Lemma.** A finite set \(E\) of real projective lines closed under projection onto the complement of any distinct line in the set splits into mutually orthogonal singleton lines and planes. Each plane is spanned by a nonorthogonal distinct pair in \(E\), and every member of \(E\) outside that plane is orthogonal to the plane.

**Proof.** Fix a distinct nonorthogonal pair \(a,b\in E\), put \(V=\operatorname{span}(a,b)\), and write \(P_a,P_b\) for orthogonal projection onto their respective complements. Suppose \(c\in E\) has a representative \(z=z_V+z_\perp\) with both components nonzero. On \(V\), choose the order \(P_aP_b\) or \(P_bP_a\) giving nonzero projected \(z_V\): the first is nonzero unless \(z_V\) is parallel to \(b\), since \(a\not\perp b\); the second is nonzero unless it is parallel to \(a\). Both orders act as the identity on \(V^\perp\). After one such double projection the \(V\)-component lies on the final projection line in \(V\); every subsequent double projection multiplies it by \(|\langle \hat a,\hat b\rangle|^2\in(0,1)\). The perpendicular component remains unchanged. This gives infinitely many distinct projective lines, each in \(E\) by closure. Contradiction. Thus every \(c\in E\) lies in \(V\) or \(V^\perp\). Repeating in the orthogonal remainder until no nonorthogonal distinct pair remains proves the lemma. \(\square\)

Apply the lemma to the maximum atoms \(E\). Write \(W=\operatorname{span}E\); by (1), any \(z\in K\) not orthogonal to \(W\) lies in \(W\), since it is either a maximum line or lies in the span of two maximum lines. Thus
\[
 K\subseteq\mathbb P(W)\cup\mathbb P(W^\perp). \tag{2}
\]
We refine the part in \(W\).

If \(V\) is a nontrivial plane in the lemma's decomposition of \(E\), any \(z\in K\cap\mathbb P(W)\) with nonzero \(V\)-component must lie entirely in \(V\). For otherwise choose \(a\in E\cap V\) with \(\langle z_V,\hat a\rangle\ne0\). Since \(z\) is not in \(V\), (1) forces \(z\in\operatorname{span}(a,c)\) for \(c\in E\) orthogonal to \(a\) and outside \(V\). Thus \(z_V\) is nonzero parallel to \(a\). There exists \(a'\in E\cap V\) neither parallel nor perpendicular to \(a\), because \(E\cap V\) contains a nonorthogonal distinct pair. Now \(z\not\perp a'\) and \(z\ne a'\), so (1) forces \(\Phi(a',z)\in E\). But that projection has a nonzero component in \(V\) (the projection of \(z_V\)) and a nonzero component outside \(V\), impossible by the lemma.

The remaining maximum lines are mutually orthogonal singleton axes, say \(e_1,\ldots,e_k\), also orthogonal to all the nontrivial planes. Any support line in their span has at most two nonzero coordinates: if its \(e_i\)-coordinate is nonzero and it is not the line \(e_i\), (1) places it in a plane spanned by \(e_i\) and another maximum line; the preceding paragraph excludes any nontrivial maximum plane. Call \(\{i,j\}\) active when \(K\) contains a line with both those coordinates nonzero. Active pairs form a matching. Indeed if \(\{i,j\},\{i,k\}\) were active, take unit representatives \(u=a e_i+b e_j,\ v=c e_i+d e_k\) with all four coefficients nonzero and \(j\ne k\). Their update residual
\[
 v-\langle u,v\rangle u
 = cb^2 e_i-acb e_j+d e_k
\]
has three nonzero coordinates. It represents a line in \(K\) by support closure, contradicting the two-coordinate bound. This proves that the singleton-axis part of \(K\) lies in mutually orthogonal planes corresponding to the active pairs and the remaining singletons.

Every block in \(W\) contains a maximum atom, hence has positive mass. With (2), we have split the law into mutually orthogonal line/plane blocks with atoms, and a residual on \(W^\perp\). Projection updates between different orthogonal blocks are the identity on the receiver; within a block they stay in the block. Therefore each normalized block law \(\eta\) is stationary: for its mass \(b>0\), restricting the equation gives \(b\eta=b^2 F_*(\eta\otimes\eta)+b(1-b)\eta\). This argument holds both projectively and for the original signed law on the sphere. If the residual has an atom, repeat with its normalized law. The residual dimension strictly decreases at every such step, so the procedure ends in finitely many steps, with no residual or a nonatomic stationary residual. It remains to classify the planar blocks.

## 4. Planar equations with arbitrary labels

Write \(x\in I=[0,\pi/2)\) for the axis-pair label. The actual update between two different labels has the donor's label, whereas all updates within the same label leave the receiver unchanged. Thus for arbitrary probabilities the pushforward \(\rho\) of the measure to the labels is invariant under \(\dot\mu=\mathcal Q(\mu,\mu)-\mu\), since the output label always equals the donor's label. The bilinear TV argument in the planar companion gives global probability evolution for arbitrary measures, not just densities.

For the four directions \(x+j\pi/2\), \(0\le j<4\), let \(u_j(t,x)\) be the masses conditional on the label, defined as Radon–Nikodym derivatives of the four restricted and translated measures with respect to \(\rho\). They are nonnegative and sum to 1 almost everywhere. Put
\[
 v_0=u_0+u_2,\quad v_1=u_1+u_3,\quad
 w_0=u_0-u_2,\quad w_1=u_1-u_3,\qquad
 a(x)=1-p(x).
\]
These conditional probability functions evolve by an ordinary integral equation in the bounded-function space: its bounded bilinear coefficients follow by integrating over ordered labels and the four finite directions. In particular the following identities, obtained by enumerating the four orientations, hold in that space and almost everywhere.

Same-label interactions do nothing and so cancel the corresponding \(p(x)\) portion of the loss. Different-label gains of output on the first projective line come from donors on the second line, and vice versa. Hence
\[
 \dot v_0=a(x)(v_1-v_0),\qquad
 v_0(t,x)=\tfrac12+e^{-2a(x)t}(v_0(0,x)-\tfrac12),\quad v_1=1-v_0. \tag{3}
\]
For the signed part write \(w=(w_0,w_1)^\top\). The two output signs are chosen by whether the receiver belongs to the hemisphere about the corresponding first or second axis; donor signs are immaterial. For distinct \(x,y\in I\) the receiver's signed contributions are
\[
 M(x,y)=\begin{pmatrix}1&\operatorname{sgn}(x-y)\\
 -\operatorname{sgn}(x-y)&1\end{pmatrix}.
\]
For example \(y<x\) means the first hemisphere includes directions \(y,y+\pi/2\), and the second includes \(y+\pi/2,y+\pi\); \(y>x\) reverses the off-diagonal signs. There are no boundary ambiguities for different labels. Thus
\[
 \dot w=-a(x)w+D_t P w,\qquad
 D_t(x)=\operatorname{diag}(2v_1(t,x),2v_0(t,x)),
 \quad (Pw)(x)=\tfrac12\int_{y\ne x}M(x,y)w(y)\,d\rho(y). \tag{4}
\]
Equations (3) and (4) are valid for atoms too, because the diagonal exclusion is exactly the same-label cancellation; the singular density formula with all diagonals discarded would not suffice.

If \(\rho\) is a point mass, every interaction fixes the receiver. Otherwise \(a(x)\ge a_*=1-p_*>0\) and (3) forces \(v_0=v_1=1/2\) at stationarity. Then (4) implies \(a(x)w(x)=Pw(x)\). Each matrix \(M\) has Euclidean norm \(\sqrt2\); hence
\[
 \|w(x)\|_2\le\frac{\|w\|_{\infty,2}}{\sqrt2}
\]
at stationarity, by integrating over \(y\ne x\) and dividing by \(a(x)\). Taking the essential supremum proves \(w=0\). Thus all four conditional masses equal \(1/4\). Conversely (3) and (4) show these conditional masses are stationary. A point-label stationary law can be decomposed into its two orthogonal single lines (discard a zero-mass line). All extracted nontrivial planes in Section 3 have two or more labels. This proves Theorem A, including its converse and the assertion about positive full-dimensional absolutely continuous components: when rank is at least three and an atom exists, the entire measure lies on a finite union of proper linear subspaces.

## 5. Exact signed relaxation spectrum for arbitrary label distributions

We now determine the sharp decay exponent, not merely stationarity. Identify \(w_0+i w_1\) with a complex function in \(L^2(\rho)\). Then
\[
 (Pf)(x)=\tfrac12\int_{y\ne x}[1-i\operatorname{sgn}(x-y)]f(y)\,d\rho(y).
\]
The kernel is Hermitian and bounded, so \(P\) is compact self-adjoint (Hilbert–Schmidt), with norm at most \(1/\sqrt2\) by the Schur bound. Multiplication by \(p(x)\) is compact self-adjoint: its only nonzero coordinates are the countably many atom fibers, and the masses tend to zero if infinitely many. Put \(B=p+P\). The balanced signed generator in (4) is \(B-I\). We show its top eigenvalue is exactly \(\lambda_\rho\).

Suppose \(\lambda>p_*\) is an eigenvalue and \(f\ne0\) an eigenfunction. Let \(C=\int f\,d\rho\), \(A=(1+i)C/2\), \(H_-(x)=\int_{[0,x)} f(y)\,d\rho(y)\). Splitting the kernel into the two strict half-intervals and the omitted atom gives the pointwise identity
\[
 [\lambda-(1-i)p(x)/2]f(x)=A-iH_-(x). \tag{5}
\]
Write \(G_-(x)=A-iH_-(x)\). Away from atoms its Stieltjes evolution is \(dG=-iG\,d\rho_{\rm na}/\lambda\), where \(\rho_{\rm na}\) is the nonatomic part. At an atom of mass \(p_j\), its right value is the left value multiplied by
\[
 r_j=\frac{\lambda-(1+i)p_j/2}{\lambda-(1-i)p_j/2}.
\]
In particular
\[
 G_-(x)=A\exp[-i\rho_{\rm na}([0,x))/\lambda]\prod_{x_j<x} r_j. \tag{6}
\]
This solution of the scalar Volterra equation is valid for arbitrary nonatomic distributions and infinitely many atoms: first solve for finitely many atoms using the continuous cumulative distribution and its Stieltjes chain rule; then truncate the atom list, using the same nonatomic part. The product converges uniformly because \(\sum_j|r_j-1|\le \sum_j p_j/(\lambda-p_*/2)<\infty\); dominated convergence verifies the integral equation including all atoms. Uniqueness follows by iterating the strict Volterra inequality for differences, with \(n\)-fold strictly ordered integral bounded by \(1/n!\) times the \(n\)-th power of the total mass. Formula (5) gives bounded eigenfunctions, so these iterations apply. If \(A=0\), the unique solution is zero, contradicting \(f\ne0\).

At the right endpoint \(G_{\rm end}=A-iC=-iA\). Since each \(r_j\) is a unit complex number of argument \(-2\arctan[p_j/(2\lambda-p_j)]\), (6) imposes
\[
 \frac{q}{\lambda}+2\sum_j\arctan\frac{p_j}{2\lambda-p_j}
 \in \frac{\pi}{2}+2\pi\mathbb Z. \tag{7}
\]
Conversely whenever (7) holds with \(\lambda>p_*\), define \(G\) by (6) with \(A\ne0\), and \(f\) by (5); the integral equation and terminal value ensure \(A=(1+i)\int f\,d\rho/2\), making this a bounded nonzero eigenfunction. So (7) characterizes every eigenvalue above \(p_*\).

The left side of (7) is positive, continuous and strictly decreasing on \((p_*,\infty)\) (local uniform convergence follows from \(\sum_jp_j\le1\)). Its limit as \(\lambda\downarrow p_*\) is greater than \(\pi/2\): if \(p_*=0\) it diverges, and otherwise a largest atom contributes \(\pi/2\) with additional positive mass contributing positively. At \(\lambda=1\) the left side is strictly less than \(\pi/2\). Indeed \(g(p)=2\arctan[p/(2-p)]\) is strictly convex on \([0,1]\), with \(g(0)=0\), \(g(1)=\pi/2\) and \(g(p)<(\pi/2)p\) for \(0<p<1\). This follows by differentiation, \(g'(p)=2/(p^2-2p+2)\). Also \(q\le(\pi/2)q\) strictly for \(q>0\). Thus exactly one \(\lambda_\rho\in(p_*,1)\) has phase \(\pi/2\), and no greater \(\lambda\) can satisfy (7). Since \(B\) is compact self-adjoint and \(\lambda_\rho>0\) is an eigenvalue, it is its largest spectral value.

For two atom masses \(p,1-p\), the unitary change of phase of the second coordinate makes the off-diagonal entries of \(B\) on the orthonormal atom basis both \(\sqrt{p(1-p)/2}\); diagonal entries are \(p,1-p\). Its top eigenvalue is \((1+\sqrt{1-2p(1-p)})/2\), as stated. For nonatomic \(\rho\), (7) gives the top eigenvalue \(2/\pi\).

By (3),
\[
 \|D_t-I\|_{\infty,\mathrm{op}}\le e^{-2a_*t}.
\]
Rewrite (4) as the balanced linear evolution plus \((D_t-I)Pw\), a time-dependent bounded perturbation. Since the balanced semigroup has \(L^2\) norm at most \(e^{-\delta t}\), \(\delta=1-\lambda_\rho\), variation of constants and Gronwall yield
\[
 \|w(t)\|_{L^2(\rho)}\le
 \|w(0)\|_{L^2(\rho)}
 \exp\left[-\delta t+\frac{1-e^{-2a_*t}}{2\sqrt2\,a_*}\right].
\]
This estimate remains valid with the real pair representation; \(D_t\) need not be complex-linear. The projective imbalance decays at rate at least \(2a_*>\delta\). Recovering \(u_j\) from \(v,w\) and using Cauchy–Schwarz gives the claimed TV convergence. To prove sharpness, start with \(v_0=v_1=1/2\) and \(w=\epsilon f_\rho\) in the top eigenspace, where the bounded complex eigenfunction is interpreted as a real pair. For sufficiently small nonzero \(\epsilon\), all four conditional probabilities \((v_i\pm w_i)/2\) are nonnegative. Then \(D_t=I\) identically and \(w(t)=e^{-\delta t}w(0)\). The TV error decays at exactly that rate. This completes Theorem B.

## 6. Scope and reproducibility

These are exact analytic arguments, not numerical inference. The phase formula was additionally checked numerically against the Hermitian matrix of \(B\) on 290 random weighted atomic label sets of 2–30 labels (NumPy/SciPy, seed 16), maximum eigenvalue discrepancy \(2.5\times10^{-15}\). This diagnostic is not needed for the proof.

The classification leaves all genuinely nonatomic irreducible stationary laws of rank at least three open; it does not assert global Haar attraction, nor any higher-rank finite-population absorption-time bound. It does show that a stationary atom cannot coexist with full-dimensional density mass in rank at least three, and identifies the entire purely atomic stationary class. No separate sourced-original solution count is claimed for this companion.
