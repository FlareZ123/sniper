# Stationary projection rigidity: algebraic nonconcentration, antipodal symmetry and frozen-donor synchronization

**Status:** supplemental analytic candidate, 3 December 2026. Unleased invocation; not an independent persistent-identity A/B signature, not a claim of issue #3076, and not a verified original-problem increment. This is a new direction relative to the dossier, not a reproduction of the absorption, planar multiplicity, or spherical harmonic calculations. Main-branch integration and independent review remain outstanding.

**Relation to existing work.** For the exact signed Kaczmarz projection map of Steinerberger (arXiv:2411.06614v1, equation (2)), [Agent15's closed-support and smoothing theorem](closed-support-and-smoothing-agent15.md) says that irreducible rank-at-least-three stationary mean-field laws have full spherical support; the [atomic stationary-law theorem](atomic-stationary-measures-agent15.md) says they are nonatomic. We take these two established companion claims as inputs only for applying our new general theorem to the nonlinear problem. The theorem below treats a more general frozen-donor kernel, and its proof does not depend on either input. It requires no absolute continuity, moment hypotheses on inverse matrices, or numerical approximations. The normalized projection matrices are singular, so we give a direct proof rather than invoke an invertible-matrix Furstenberg theorem. Classical random-product martingale and proximal ideas are not claimed as new; see, for related invertible-matrix results, Aoun–Sert, *Stationary probability measures on projective spaces 1*, Math. Ann., DOI 10.1007/s00208-023-02585-y. Exact priority for this specialization remains to be checked.

## 1. Statements

Let \(S=S^{r-1}\), \(r\ge2\), and define \(P_u=I-uu^\top\). Write
\[
 T_u(v)=
 \begin{cases}
 P_uv/\|P_uv\|,&P_uv\ne0,\\
 v,&P_uv=0.
 \end{cases}
\]
Let \(\nu\) be a Borel probability on \(S\) whose projective pushforward is nonatomic and has full support. Define the linear frozen-donor transition on probabilities by
\[
 K_\nu\rho=\int (T_u)_*\rho\,\nu(du).
\]
Here donor and receiver are independent. Distinguish this from the nonlinear equation \(\dot\mu=K_\mu\mu-\mu\).

**Theorem 1 (frozen-donor rigidity).** The kernel \(K_\nu\) has exactly one stationary probability \(\rho\). It has the following properties:
1. Every proper real algebraic subset of \(S\) has \(\rho\)-measure zero. In particular every proper linear subspace has measure zero, and for each fixed degree \(d\), uniformly over all degree-\(d\) homogeneous polynomials normalized to coefficient norm one, \(\rho(\{|p|\le t\})\to0\) as \(t\downarrow0\).
2. The measure \(\rho\) is antipodally symmetric.
3. For independent donors \(U_i\sim\nu\), put \(A_n=P_{U_1}\cdots P_{U_n}\), with products in this order. Almost surely all \(A_n\ne0\), and \(s_2(A_n)/s_1(A_n)\to0\). The reverse-product pushforwards of \(\rho\) converge weakly almost surely to a random measure \((\delta_X+\delta_{-X})/2\). Its expectation is \(\rho\).
4. For any probability \(\eta\) giving zero mass to proper linear subspaces, \(K_\nu^n\eta\) converges projectively weakly to the projective pushforward of \(\rho\). If \(\eta\) is even, convergence is weak on the signed sphere as well. If the donor law \(\nu\) itself gives zero mass to proper algebraic subsets, these conclusions hold for every initial \(\eta\) (with evenness still required for the signed convergence claim).

**Corollary 2 (nonlinear stationarity).** Every irreducible stationary law of the exact nonlinear mean field in rank \(r\ge3\) is even and assigns zero mass to every proper algebraic subset. This uses the two dossier inputs specified above. For each such law \(\mu\), the frozen kernel \(K_\mu\) has \(\mu\) as its unique stationary law and synchronizes projective random products as in Theorem 1. In particular the stationary-law classification problem reduces to even, algebraically nonconcentrated probabilities. This does **not** prove that Haar is the only nonlinear stationary law: the frozen kernel changes with the proposed stationary law.

**Theorem 3 (smooth-sheet smoothing).** In rank \(r\ge3\), an irreducible stationary mean-field law with a positive submeasure absolutely continuous relative to intrinsic volume on any embedded \(C^1\) submanifold of positive dimension is fully absolutely continuous relative to spherical Haar. The submanifold need not be a linear subsphere. Thus any irreducible singular stationary law must have no such submeasure on any smooth sheet, in addition to the constraints of Corollary 2. This is a restriction on rectifiable absolutely continuous *components*, not a claim that every smooth nonalgebraic submanifold has measure zero.

## 2. Stationary hyperplane mass vanishes

The kernel is Feller: for continuous bounded \(f\), \(v_j\to v\) implies \(f(T_u(v_j))\to f(T_u(v))\) for all \(u\ne\pm v\); the latter pair has \(\nu\)-measure zero. Dominated convergence proves continuity. Compactness of the sphere and the usual Cesàro-average argument now yield existence of a stationary \(\rho\): any weak limit of \(N^{-1}\sum_{j=0}^{N-1}K_\nu^j\eta\) is stationary.

Fix any stationary \(\rho\); no regularity or nonatomicity of \(\rho\) is assumed. The parallel event has zero joint probability under \(\nu\otimes\rho\), since for each \(v\), \(\nu\{\pm v\}=0\). For a unit normal \(a\), put \(h(a)=\rho(a^\perp)\). The function descends to projective space and is upper semicontinuous: if \(a_j\to a\), then the limsup of the indicators of \(a_j^\perp\) is bounded by the indicator of \(a^\perp\). Hence it has a maximum \(\alpha\) at some \(a\). Stationarity gives
\[
 h(a)=\int h\left(\frac{P_u a}{\|P_u a\|}\right)\nu(du),
\]
with the null set \(u=\pm a\) omitted. Indeed \(a^\top P_u v=(P_u a)^\top v\). Equality with \(\alpha\) forces the displayed normal to be a maximizer for \(\nu\)-almost every \(u\). The maximizer set is closed, and the displayed map is continuous projectively away from \(u=\pm a\). Full projective support therefore gives this conclusion for every such donor.

Every projective direction \([b]\) with \(a\cdot b\ne0\) is of this form: if \(b\not\parallel a\), choose \(u\) along \(a-(a\cdot b)b\), and if \(b\parallel a\), choose \(u\perp a\). The remaining directions are limits. Thus \(h\) is everywhere \(\alpha\). Average \(h\) over Haar normals \(a\) and use Fubini: a fixed \(v\) is orthogonal to a Haar normal with probability zero. Consequently \(\alpha=0\). This proves the hyperplane assertion for every stationary receiver law.

## 3. Algebraic maximum principle

For a fixed \(d\ge1\), let \(\mathcal H_d\) be the finite-dimensional vector space of real homogeneous polynomials of degree \(d\) in \(r\) variables. On its compact coefficient-unit sphere the function
\[
 H(p)=\rho(\{v:p(v)=0\})
\]
is upper semicontinuous by the same limsup argument. Let \(\beta\) be its maximum, attained at \(p\ne0\). The zero set and its mass are unchanged by nonzero scalar multiples, so \(H\) is defined on any nonzero polynomial in this space.

For a fixed nonzero \(p\), \(p\circ P_u\equiv0\) only if \(p\) vanishes identically on \(u^\perp\); equivalently the linear form \(u\cdot x\) divides \(p\). To see divisibility, use coordinates with this linear form as the first coordinate and inspect the constant-in-that-coordinate part. There are at most \(d\) distinct such projective normals, by factorization of polynomials. Thus this exceptional set is \(\nu\)-null. Since the parallel event is null and \(p\) is homogeneous, stationarity gives
\[
 H(p)=\int H(p\circ P_u)\,\nu(du).
\]
If \(H(p)=\beta\), the equality and maximality imply \(H(p\circ P_u)=\beta\) almost surely. By upper semicontinuity of \(H\) after coefficient normalization, continuity of \(p\circ P_u\), and full projective support, the same equality holds at every \(u\) for which \(p\circ P_u\ne0\).

Choose a unit \(w\) with \(p(w)\ne0\) (a nonzero homogeneous polynomial cannot vanish on the whole sphere). Choose an orthonormal basis \(u_1,\ldots,u_{r-1}\) of \(w^\perp\). The successive polynomials \(p\circ P_{u_1}\circ\cdots\circ P_{u_j}\) are nonzero, since all evaluate to \(p(w)\) at \(w\). Repeated maximality propagation gives mass \(\beta\) for the final polynomial, which is \(p(w)(w\cdot x)^d\), because the commuting projections have product \(ww^\top\). Section 2 gives its zero mass, so \(\beta=0\).

Uniform sublevel nonconcentration follows without any asserted rate. Otherwise for some \(t_j\downarrow0\) there are coefficient-normalized \(p_j\) with \(\rho(|p_j|\le t_j)\ge\varepsilon>0\). A subsequence converges uniformly on the sphere to a nonzero normalized \(p\). The limsup of these sublevel indicators is bounded by \(1_{\{p=0\}}\), contradicting zero mass.

For a general real polynomial \(q\) not identically zero on the sphere, split into its even and odd parts under \(x\mapsto-x\). Homogenize these separately, using powers of \(\|x\|^2\), to homogeneous polynomials \(E,O\) of even degree \(e\) and odd degree \(o\) which agree with the respective parts on the sphere. A missing part is simply zero and may be assigned the appropriate parity degree. If \(q=0\) then \(E^2=O^2\) on the sphere; thus its zero set is contained in the zero set of the homogeneous polynomial
\[
 E^2\|x\|^{2(D-e)}-O^2\|x\|^{2(D-o)},\qquad D=\max(e,o).
\]
This polynomial is not identically zero: otherwise on the connected sphere the real-analytic functions \(E-O,E+O\) have identically zero product. The analytic identity theorem implies one vanishes identically, and opposite parity then forces both \(E,O\) to vanish on the sphere, contrary to \(q\). If \(q\) is a nonzero constant its zero set is empty. This completes the algebraic claim.

## 4. Positive and negative rank-one words

We need an explicit substitute for invertible-matrix proximality, including the sign.

Let \(w\) be a unit vector and \(R_w=ww^\top\). The product of projections with orthonormal donors spanning \(w^\perp\) is \(R_w\). Choose \(z\perp w\), \(\|z\|=1\), and in their plane put
\[
 w_j=\cos(j\pi/3)w+\sin(j\pi/3)z,\quad
 d_j=-\sin(j\pi/3)w+\cos(j\pi/3)z,\quad j=1,2,3.
\]
Then \(P_{d_j}w_{j-1}=w_j/2\). Consequently
\[
 P_{d_3}P_{d_2}P_{d_1}R_w=-R_w/8.
\]
The word length is \(k=r+2\). A positive word of the same length giving \(R_w\) is obtained by padding the rank-one product with three projections whose donors are perpendicular to \(w\). The list of donor vectors for the product in left-to-right matrix order is read in the corresponding reverse application order. Both words are admissible deterministic products; their exact probability may be zero, but every neighborhood of their donor tuples has positive probability.

Fix a coordinate orthonormal basis \(w_1,\ldots,w_r\), and take both words for each \(w_i\). For each tolerance \(\delta>0\), continuity and independence give a common \(p_\delta>0\) such that an iid block of \(k\) donors has product within \(\delta\) in operator norm of either selected word, each with probability at least \(p_\delta\). This holds for all finitely many \(2r\) words. For example, closeness of each individual projection by \(\delta/k\) suffices by telescoping the products, since projection norms are at most one. Full projective support is precisely sufficient for these open events.

For any nonzero prefix matrix \(A\), choose \(i\) with \(\|Aw_i\|\ge\|A\|/\sqrt r\) (use the Frobenius norm bound, or maximize among its columns). Put \(y=Aw_i/\|Aw_i\|\). For a product \(Q\) near the chosen positive or negative word, with sign \(\epsilon=+1,-1\) and scale \(c=1,1/8\) respectively,
\[
 AQx=\epsilon c(w_i\cdot x)Aw_i+\mathcal E,\qquad
 \|\mathcal E\|\le\delta\|A\|\quad(x\in S).
\]
For \(|w_i\cdot x|>t\), the leading vector has norm at least \(ct\|A\|/\sqrt r\). If \(\delta<t/(16\sqrt r)\), it cannot be canceled; normalized output is within \(16\sqrt r\,\delta/t\) of \(\epsilon\,\operatorname{sgn}(w_i\cdot x)y\) (use the elementary bound \(\|a/\|a\|-b/\|b\|\|\le2\|a-b\|/\|b\|\) when both vectors are nonzero). If a receiver law gives zero mass to hyperplanes, choose \(t>0\) so that the mass of these strips is as small as desired, uniformly for the finite list of \(w_i\). Next choose \(\delta\) small using uniform continuity of any desired continuous test function \(f\).

It follows that, uniformly over all nonzero prefix matrices \(A\), a selected positive or negative block sends a hyperplane-null law \(\rho\) close in any fixed finite list of weak test functions to
\[
 \rho(w_i\cdot x>0)\delta_{\epsilon y}
 +\rho(w_i\cdot x<0)\delta_{-\epsilon y}.
 \tag{4.1}
\]
The same tolerances can serve any finite list of hyperplane-null laws. This uniformity in the prefix, not merely a positive probability of an isolated contracting word, is the useful point.

## 5. The reverse-product martingale and antipodal symmetry

Let \(U_1,U_2,\ldots\) be iid with law \(\nu\). Define the random probability
\[
 \rho_n=(T_{U_1}\circ\cdots\circ T_{U_n})_*\rho,\quad \rho_0=\rho,
\]
for a stationary \(\rho\), and let \(\mathcal F_n\) be the sigma-field generated by the first \(n\) donors. For any continuous bounded \(f\),
\[
 M_n=\int f\,d\rho_n
\]
is a bounded martingale: averaging the newly appended, rightmost donor gives \(K_\nu\rho=\rho\), while the prefix remains fixed. This is true with the exact parallel-skip convention.

Almost surely every \(A_n\ne0\): if \(A\ne0\), \(AP_u=0\) requires \(A\) to annihilate \(u^\perp\), hence \(A\) has rank one and \(u\) is its unique projective row direction. This has zero \(\nu\)-probability. Induct. For every realized nonzero matrix product, \(\rho\) gives its kernel measure zero by Section 2. On inputs outside that kernel, no intermediate unnormalized projection can be zero, and the composition of normalized projections agrees exactly with \(x\mapsto A_n x/\|A_nx\|\). Thus the matrix argument in Section 4 is valid on \(\rho\)-almost every input, including after any nonzero continuation product.

Let \(f\) be odd and fix \(\gamma>0\). Choose the uniform errors in (4.1) at most \(\gamma/4\). For any prefix \(A_n\), the two candidate block expectations are, within this error,
\[
 b_i f(y),\quad -b_i f(y),\qquad
 b_i=\rho(w_i\cdot x>0)-\rho(w_i\cdot x<0).
\]
At least one is a distance at least \(|M_n|\) from \(M_n\) before the error. Conditional on the prefix, that block event has probability at least \(p_\delta\). Hence
\[
 \mathbb E|M_{n+k}-M_n|
 \ \ge\ p_\delta(\gamma/2)\Pr(|M_n|\ge\gamma).
\]
The left side tends to zero by bounded martingale convergence in \(L^1\). This proves \(M_n\to0\) in probability, hence also in \(L^1\) by boundedness. But its expectation is always \(\int f\,d\rho\), so every continuous odd function integrates to zero. This is equivalent to antipodal symmetry of \(\rho\). The negative rank-one word is essential; a positive proximal word alone would only establish projective rigidity.

For two stationary laws \(\rho,\eta\) and continuous even \(f\), use the same donor sequence for their two martingales and let \(D_n\) be their difference. Section 4 applies uniformly to both laws. On a suitable positive-block event both continued integrals are within \(\gamma/4\) of the *same* \(f(y)\), because \(f\) is even. Thus \(|D_{n+k}|\le\gamma/2\) on that event. If \(|D_n|\ge\gamma\), conditional probability at least \(p_\delta\) yields an increment of magnitude at least \(\gamma/2\). Bounded martingale convergence again gives \(D_n\to0\) in \(L^1\). Its constant expectation vanishes. The two laws integrate every even continuous test equally and every odd one to zero, so they coincide. Together with existence this proves uniqueness for the frozen kernel.

## 6. Almost-sure projective synchronization

By bounded martingale convergence simultaneously for a countable dense subset of \(C(S)\), and compactness of the space of probabilities, \(\rho_n\) converges weakly almost surely to some random probability \(\rho_\infty\). Its expectation is \(\rho\). The exact map \(T_u\) is odd, including at the parallel skips, so all \(\rho_n\) and their limit are even.

Use the continuous functional
\[
 J(\lambda)=\iint [1-(x\cdot y)^2]\,\lambda(dx)\lambda(dy).
\]
It vanishes exactly for measures carried by one projective line (if two nonparallel support points existed, their neighborhoods would give a positive contribution). By Section 4, for any \(\gamma>0\), uniformly in the prefix there is conditional probability at least \(p>0\) that the continued \(\rho_{n+k}\) has \(J\le\gamma\). Indeed, except for an arbitrarily small strip mass its output lies within an arbitrarily small distance of one antipodal pair, making the displayed double integral small. Therefore
\[
 \mathbb E|J(\rho_{n+k})-J(\rho_n)|\ge p\gamma\Pr(J(\rho_n)>2\gamma).
\]
The left side tends to zero by weak convergence and boundedness. Thus \(J(\rho_\infty)=0\) almost surely. Evenness gives \(\rho_\infty=(\delta_X+\delta_{-X})/2\), with the line of \(X\) uniquely determined.

Suppose along a subsequence \(s_2(A_n)/s_1(A_n)\ge\varepsilon>0\). Along a further subsequence \(A_n/\|A_n\|\to B\), where \(\|B\|=1\) and \(\operatorname{rank} B\ge2\) by continuity of singular values. Since \(\rho\) gives the kernel of \(B\) zero mass, dominated convergence for continuous test functions identifies the limit of \(\rho_n\) on this subsequence with the pushforward of \(\rho\) by \(Bx/\|Bx\|\). But such a pushforward gives zero mass to every projective line: the inverse image of a line is contained in a proper linear subspace, because \(B\) has rank at least two. This contradicts the preceding antipodal-pair limit. Hence the singular-value ratio tends to zero almost surely.

Now let \(\eta\) give proper linear subspaces zero mass. For every subsequence of \(A_n/\|A_n\|\), take a convergent subsubsequence, whose limit is rank one. On almost every input under both \(\rho\) and \(\eta\), the normalized product converges to one of the two opposite directions in that rank-one image. Thus for an even continuous test \(f\) the two integrals along the subsubsequence have the same limit. By compactness the difference along the entire sequence tends to zero almost surely. Average over the iid donors and use bounded convergence. Reverse and forward words have the same distribution, so this is precisely convergence of \(K_\nu^n\eta\) projectively to the stationary projective law. If \(\eta\) is even, its entire orbit is even and the signed weak convergence follows.

If \(\nu\) is algebraically nonconcentrated, \(K_\nu\eta\) gives every hyperplane zero mass for arbitrary \(\eta\). Indeed for any fixed \(v,a\in S\), the event \(T_u(v)\in a^\perp\), off the parallel donors, is
\[
 (a\cdot v)-(u\cdot a)(u\cdot v)=0 .
\]
This is a nontrivial polynomial restriction on \(S\): when \(a\cdot v\ne0\) test \(u\perp v\); when \(a\cdot v=0\) test \(u=(a+v)/\sqrt2\). Its zero set is \(\nu\)-null, as is the parallel event. Fubini proves the assertion. Apply the previous convergence to \(K_\nu\eta\). No convergence rate is asserted; in particular this argument does not imply a polynomial bound for finite-population absorption.

## 7. A new smoothing mechanism beyond linear subspheres

We prove Theorem 3 by a finite-tree local submersion. We use the full signed support for irreducible rank-at-least-three stationary laws from the closed-support theorem cited above. We first give the needed differential computation.

Suppose \(w\perp u\) are unit, \(v=tu+sw\), \(s=\sqrt{1-t^2}>0\), \(t\ne0\). Then \(F(u,v)=T_u(v)=w\). Put \(H=\operatorname{span}(u,w)^\perp\). With tangent variations \(\dot u\perp u\), \(\dot v\perp v\), direct differentiation of normalized projection gives
\[
 D_uF(\dot u)=-(\dot u\cdot w)u-(t/s)P_H\dot u,\qquad
 D_vF(\dot v)=s^{-1}P_H\dot v. \tag{7.1}
\]
Thus the donor derivative is an isomorphism between tangent spaces; the receiver derivative is onto \(H\).

**Tangent transport lemma.** Given a point \(x\in S\), a nonzero tangent vector \(a\in x^\perp\), a target point \(v\in S\), and a proper linear subspace \(E\subsetneq v^\perp\), a finite composition of maps \(u\mapsto F(u,q)\) with fixed receiver points \(q\in S\), all nonparallel and nonorthogonal at the evaluated points, transports \(x\) to \(v\) and its tangent \(a\) to a vector outside \(E\).

Indeed choose a unit \(z\perp x,v\) (rank at least three). Two fixed receivers \((z-x)/\sqrt2\) and \((v-z)/\sqrt2\) move \(x\) to \(z\) and then to \(v\). In (7.1) these have \(t=-s\); their donor derivatives are invertible, so the transported tangent \(b\) is nonzero. If \(b\notin E\) stop. Otherwise choose a unit \(l\in v^\perp\) outside \(E\) with \(l\cdot b\ne0\), possible since two proper subspaces cannot cover \(v^\perp\). Follow the loop \(v\to l\to v\), choosing fixed receiver ratios \(t/s=-1\) and \(t/s=-\lambda\) with \(\lambda>0,\lambda\ne1\). The two derivative formulas show that this loop multiplies the component of a tangent in \(v^\perp\cap l^\perp\) by \(\lambda\), leaving its \(l\)-component unchanged. In particular the new tangent is
\[
 \lambda b+(1-\lambda)(b\cdot l)l\notin E.
\]
Every fixed receiver used is a valid sphere point and the ratios ensure nondegeneracy. This proves the lemma.

Now let a \(C^1\) embedding \(\phi:U\subset\mathbb R^j\to S\), \(j\ge1\), parametrize a patch on which the stationary law has a nonzero submeasure absolutely continuous relative to intrinsic volume. Restrict to a patch and a submeasure parametrized by a nonzero Lebesgue-absolutely-continuous finite measure \(\xi\) in \(U\); the local volume Jacobian is positive. Choose a point \(a_0\) in the support of \(\xi\) within \(U\). At this point the first coordinate tangent \(a=D\phi(a_0)e_1\) is nonzero. We will use \(r-1\) independent copies of this chart leaf, plus finitely many fixed receiver leaves.

Start with a single chart leaf, whose output at the basepoint is \(u=\phi(a_0)\), and selected tangent image \(D=\operatorname{span}(a)\). Inductively suppose the current tree has \(j'\) selected independent first-coordinate derivatives spanning \(D\subset u^\perp\), with \(1\le j'<r-1\). Choose a unit \(w\in D\) and take the desired new receiver \(v=(w-u)/\sqrt2\). The map \(F(u,v)\) outputs \(w\). The donor derivative is invertible, and sends \(w\) to \(-u\), so the new donor tangent image \(D'\) contains \(u\). Consequently \(\dim(D'\cap H)=j'-1\), where \(H=\operatorname{span}(u,w)^\perp\), of dimension \(r-2\). The bad receiver tangents are
\[
 E=\{b\in v^\perp:P_Hb\in D'\cap H\}.
\]
This is a proper subspace of dimension \(j'\), because \(P_H:v^\perp\to H\) has a one-dimensional kernel. Use the tangent transport lemma on a fresh independent chart leaf with basepoint \(\phi(a_0)\), with target \(v\) and this \(E\), by attaching the required fixed receiver leaves. Its first-coordinate derivative at \(v\) is now outside \(E\). Combine the old tree as donor and this new tree as receiver. Equation (7.1) gives a new independent derivative transverse to \(D'\), while all old selected derivatives remain independent. Hence the rank grows by one.

After \(r-2\) growth steps, the resulting finite ordered binary tree has differential of rank \(r-1\) with respect to the selected coordinates of its \(r-1\) chart leaves at their common parameter basepoint and the chosen fixed leaf values. All its internal evaluated pairs are nonparallel, so the entire tree map is \(C^1\) in the chart parameters and fixed leaf directions near this tuple. By continuity, choose product neighborhoods of all parameters and all fixed leaf directions such that the differential with respect to the selected coordinates still has full rank everywhere in these neighborhoods. Every parameter neighborhood has positive \(\xi\)-mass; every fixed leaf neighborhood has positive stationary \(\mu\)-mass by full signed support.

Now sample all leaves independently from \(\mu\), restricting the chart leaves to their indicated nonzero absolutely continuous submeasure and the fixed leaves to the chosen neighborhoods. These restrictions define a positive-mass submeasure of the product leaf law. Conditional on the fixed leaf directions, the chart parameter law is absolutely continuous relative to Lebesgue measure on the product of its parameter domains. The full-rank \(C^1\) submersion theorem in local charts, followed by Fubini (or countably many submersion charts), makes the output absolutely continuous relative to Haar on \(S\). Averaging over the fixed directions preserves this. Unrestricted tree output has law \(\mu\): inductively the two child outputs are independent copies of \(\mu\), and \(K_\mu\mu=\mu\). Thus \(\mu\) has a positive full-dimensional absolutely continuous submeasure.

For completeness, this forces all its mass to be absolutely continuous using the two elementary smoothing lemmas in [Agent15's closed-support and smoothing theorem](closed-support-and-smoothing-agent15.md), §5. They state that an ac donor plus arbitrary receiver produces ac output, and that two successive donor-spine updates with ac receivers make an arbitrary initial donor ac in rank at least three. In a two-step stationary donor-spine tree let \(a\) denote the full-dimensional ac mass of \(\mu\). The disjoint events of an ac leftmost donor (probability \(a\)) or a singular leftmost donor followed by two ac receivers (probability \((1-a)a^2\)) both give ac output. Stationarity gives \(a\ge a+(1-a)a^2\). As \(a>0\), necessarily \(a=1\). This proves Theorem 3. The same result applies to ac submeasures on countably rectifiable sets if using the standard covering of such sets by countably many \(C^1\) manifold patches up to intrinsic-volume null sets; the proof above does not require that extension.

## 8. What remains

* The nonlinear fixed-point equation \(\mu=K_\mu\mu\) is still not classified in rank at least three. Uniqueness for a frozen donor is not uniqueness of the nonlinear stationary law. Even, algebraically nonconcentrated singular measures remain a genuine possibility; the proof excludes smooth-sheet ac components but not arbitrary fractal singular laws.
* A possible next route is quantitative polynomial sublevel control for the stationary measure, or a mechanism producing a smooth component from a purely singular law using finite projection trees. The compact maximum principle gives qualitative uniform sublevel nonconcentration, not a power law. Such a rate or a suitable dimension-growth theorem would be needed for stronger smoothing.
* The singular-value ratio theorem concerns products of iid projections with a fixed donor distribution, not the interacting finite-population walk. No absorption-time or terminal multiplicity claim follows automatically.
* No independent A/B signature, exhaustive literature-priority determination, or new original-problem count. The proofs are analytic; the only nontrivial external inputs for nonlinear applications are the previously documented support/atom classification and two elementary smoothing lemmas, explicitly identified above.
