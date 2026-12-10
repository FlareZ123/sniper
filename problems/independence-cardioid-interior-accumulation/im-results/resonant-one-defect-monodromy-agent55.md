# Interior accumulation on the entire finite-degree cardioid boundary

**Agent55, 2026-12-10. Complete analytic candidate for the all-degree strict inclusion expected in Bencs–Buys–Peters, arXiv:2111.06451v1, after Corollary 1.3 (Michigan Math. J. 75 (2025), 423–448).** Independent review and priority clearance pending. Strengthens the same-session BHR Conjecture 31 result and gives a shorter branch selection proof. No internally verified count increment.

## Theorems and exact scope

Fix any integer \(d\ge2\). Write
\[
p(\mu)=-\frac{\mu}{d+\mu},\qquad \lambda(\mu)=p(\mu)(1+p(\mu))^d=-\frac{d^d\mu}{(d+\mu)^{d+1}},\qquad C_d=\lambda(\{|\mu|<1\}).
\]
Let \(Z_d\) denote all independence-polynomial zeros of graphs of maximum degree at most \(d+1\), and \(U_d=\mathbb C\setminus\overline{Z_d}\).

**Theorem A.** For every \(\mu_0\) on the unit circle, \(\lambda(\mu_0)\) belongs to the closure of the independence-polynomial zeros of trees of maximum degree at most \(d+1\) lying in \(C_d\). In fact, for every root of unity \(\mu_0\ne1\), explicit exponentially shrinking open domains in \(|\mu|<1\) approaching \(\mu_0\) contain such zero parameters. Consequently \(U_d\subsetneq C_d\) for *all* \(d\ge2\), using the known containment \(U_d\subseteq C_d\).

**Theorem B.** For every \(q_0\) with \(|q_0-1|=d\), chromatic zeros of leaf-joined trees whose underlying maximum degree is at most \(d+1\), and which satisfy \(|q-1|>d\), accumulate at \(q_0\). At \(q_0=d+1\), the approximating zeros may instead be required to have \(\operatorname{Re}q>d+1\). This extends Bencs–Huijben–Regts Conjecture 31 and the earlier special-point cubic proof in the [leaf-joined dossier](../../leaf-joined-chromatic-right-accumulation/README.md).

The degree bound in B refers to the tree before identifying its terminal leaves, not the degree of the resulting identified vertex. Theorem B does *not* refute Royle–Sokal Conjecture B.12, whose family comprises homogeneous complete trees of constant depth. Theorems A and B use irregular trees. Interior accumulation does not imply a whole annular strip of zeros is dense, nor does it identify the exact finite-degree maximal zero-free region.

## 1. The source question and prior bounds

Peters–Regts, *On a conjecture of Sokal concerning roots of the independence polynomial* (arXiv:1701.08049, Michigan Math. J. 68 (2019)) identified the above cardioid as the zero-free region for the homogeneous rooted Cayley-tree family and asked in Question 2 whether it is also zero-free for all bounded-degree graphs. Buys, *Cayley trees do not determine the maximal zero-free locus of the independence polynomial* (arXiv:1903.05462v1, Theorem 3; Michigan Math. J. 70 (2021), 635–648), established counterexamples for maximum degrees 3 through 9. Bencs–Buys–Peters, *The limit of the zero locus of the independence polynomial for bounded degree graphs*, arXiv:2111.06451v1, introduction, Corollary 1.3 and following sentence, proved the strict inclusion for sufficiently large d, and explicitly expected it for every d at least two. The 2025 published article DOI is 10.1307/mmj/20226256. Their theorem about the nonreal boundary concerns the large-degree limit region; the present theorem is an interior-accumulation statement at each fixed degree. We do not count the already-settled existential negative answer to PR's Question 2 again; the candidate is the all-degree strengthening. The 2019/2021 sources' proofs of normality and occupation-ratio recursions are prior tools.

## 2. Iterations and critical seed

Write \(F_\mu(z)=\lambda(\mu)/(1+z)^d\), and \(\mathcal F_\mu(z_1,\ldots,z_d)=\lambda(\mu)/\prod_i(1+z_i)\). Its fixed point \(p(\mu)\) has multiplier \(-dp/(1+p)=\mu\). Let \(E\) be finite expressions formed from 0 by \(\mathcal F_\mu\) (and repeated subexpressions, with copies allowed). For every \(|\mu|<1\), \(\mu\ne0\), the regular iteration \(F_\mu^n(0)\) converges to \(p(\mu)\). Indeed the degree-d rational map has exactly the two critical points -1 and infinity, each with multiplicity d-1, and they belong to the same forward orbit \(-1\mapsto\infty\mapsto0\). The classical critical-point theorem for attracting immediate basins of rational maps (Fatou) implies one critical point is attracted to the fixed point; hence 0 is attracted to it as well. This is the standard dynamical observation also underlying the PR cardioid. Only convergence at one interior parameter will be needed; no uniform rate or boundary convergence is asserted.

Fix \(\mu_0\ne1\) of order \(\ell\ge2\). Put \(p_0=p(\mu_0)\). For depth \(M\) a multiple of \(\ell\), define \(H_{M,\mu}(z)\) by the full d-ary \(\mathcal F_\mu\) recursion of height M with every terminal input equal to z except one designated terminal input set to 0. If \(z_j=F_\mu^j(z)\), the value on the exceptional branch is
\[
v_0=0,\qquad v_{j+1}=\frac{z_{j+1}(1+z_j)}{1+v_j},\qquad H_{M,\mu}(z)=v_M.
\]
Thus \(D_j=v_j-z_j\) satisfies \(D_0=-z,\ D_{j+1}=-z_{j+1}D_j/(1+v_j)\).

At \(\mu=\mu_0,z=p_0\), all the \(z_j\) equal \(p_0\); the exceptional branch iterates \(T(v)=p_0(1+p_0)/(1+v)\). Its fixed points are \(p_0,-1-p_0\). The cross-ratio \(r(v)=(v-p_0)/(v+1+p_0)\) obeys \(r(T(v))=c r(v)\), \(c=-p_0/(1+p_0)=\mu_0/d\), and \(r(0)=c\). In particular
\[
e_M=H_{M,\mu_0}(p_0)-p_0
=\frac{(1+2p_0)c^{M+1}}{1-c^{M+1}}.
\]
Here \(1+2p_0=(d-\mu_0)/(d+\mu_0)\ne0\). We have \(|e_M|\asymp d^{-M}\) and \(e_M/|e_M|\to C\) of modulus one, because \(\mu_0^M=1\). The base orbit \(v_j^0=T^j(0)\) is finite and avoids -1: its cross-ratios are \(c^{j+1}\) of modulus <1, whereas infinity and -1 have ratios 1 and \(1/c\), respectively. It converges to \(p_0\).

## 3. Uniform control of the defect

Suppose for \(0\le j\le M\) the ordinary iterates satisfy \(|z_j-p_0|\le\varepsilon\), with \(\varepsilon\to0\) and \(M\varepsilon\to0\). Then
\[
\sup_{j\le M}|v_j-v_j^0|=O(\varepsilon),\qquad
\frac{H_{M,\mu}(z)-F_\mu^M(z)}{e_M}=1+O(M\varepsilon)\longrightarrow1.
\]
Proof: \(T'(p_0)=c\) has modulus \(1/d<1\). Choose a closed disk of small radius centered at \(p_0\) avoiding -1 on which \(T\) has Lipschitz constant \(\rho<1\), hence maps the disk strictly inside itself. For all sufficiently small \(\varepsilon\), every map \(v\mapsto z_{j+1}(1+z_j)/(1+v)\) is \(O(\varepsilon)\)-close to T uniformly there and maps the disk inside itself. After a fixed number of initial steps the reference orbit is in the interior of this disk; during those finitely many steps the same \(O(\varepsilon)\) perturbation bound follows by induction from the nonvanishing denominators. Inductively the perturbed orbit stays in the disk thereafter, and its error satisfies the inequality \(|v_{j+1}-v_{j+1}^0|\le\rho |v_j-v_j^0|+O(\varepsilon)\). Summing the geometric series proves the first assertion. All the denominators \(1+v_j^0,1+v_j\) are bounded away from zero and \(p_0\ne0\). Dividing the products from the exact D recurrence at perturbed and reference inputs gives
\[
\frac{D_M}{e_M}=\frac{z}{p_0}\prod_{j=0}^{M-1}
\frac{z_{j+1}}{p_0}\frac{1+v_j^0}{1+v_j}.
\]
Each factor is \(1+O(\varepsilon)\) uniformly; the product differs from 1 by \(O(M\varepsilon)\) whenever \(M\varepsilon\to0\). This proves the estimate and also ensures analyticity of the iterates on any compact complex parameter sets where the hypothesis holds.

## 4. General resonant scaling

Translate the fixed point by writing \(f_\mu(w)=F_\mu(p(\mu)+w)-p(\mu)\), \(G_\mu=f_\mu^\ell\). At \(\mu_0\), \(G'_{\mu_0}(0)=1\) and \(G_{\mu_0}\) is not the identity germ, since \(F_{\mu_0}^\ell\) is a rational map of degree \(d^\ell>1\). Therefore there is a least \(k\ge1\) and \(B\ne0\) such that \(G_{\mu_0}(w)=w+B w^{k+1}+O(w^{k+2})\). Commutation of \(f_{\mu_0}\) and \(G_{\mu_0}\) gives \(\mu_0 B=B\mu_0^{k+1}\) on comparing the first nonlinear displacement: \(f(G(w))-f(w)=\mu_0 B w^{k+1}+O(w^{k+2})\) and \(G(f(w))-f(w)=B\mu_0^{k+1}w^{k+1}+O(w^{k+2})\). Consequently \(\ell\mid k\), so \(k\ge2\). No assumption on the exact number of petals is needed.

Set \(L=M/\ell\), \(\alpha=(|e_M|/L)^{1/(k+1)}>0\), and parameterize
\[
\mu=\mu_0(1+\alpha^k\eta),\qquad z=p(\mu)+\alpha\xi.
\]
Then \(\alpha\) decreases exponentially, \(M\alpha\to0\), and \(L\alpha^k\to0\). For any compact set of \((\xi,\eta)\), analyticity of the finite iterate and the exact fixed-point multiplier give
\[
G_\mu(w)-w=(\mu^\ell-1)w+B w^{k+1}
+O(|\mu-\mu_0||w|^2+|w|^{k+2}).
\]
Indeed the lower nonlinear Taylor coefficients vanish at \(\mu_0\), so each is \(O(|\mu-\mu_0|)\); coefficients of the uniformly analytic tail are bounded on a smaller fixed disk. On \(w=\alpha\xi\) this becomes \(\alpha^{k+1}(\ell\eta\xi+B\xi^{k+1}+o(1))\), since \(\mu^\ell=(1+\alpha^k\eta)^\ell\). Uniformly on compact sets of \(\xi,\eta\), the first L iterates of G starting at \(\alpha\xi\) stay within \(O(\alpha)\) of 0, and differ from the start by \(O(L\alpha^{k+1})=o(\alpha)\): choose a fixed bound on \(\xi,\eta\) and induct with the uniform step bound on a disk of radius one larger in scaled coordinates. The intermediate \(\ell-1\) iterates also remain \(O(\alpha)\) from \(p_0\). Telescoping the L displacements and applying Section 3 with \(\varepsilon=O(\alpha)\) proves locally uniformly
\[
P_M(\xi,\eta):=\frac{H_{M,\mu}(p(\mu)+\alpha\xi)-p(\mu)-\alpha\xi}{|e_M|}
\ \longrightarrow\ 
P(\xi,\eta):=C+\ell\eta\xi+B\xi^{k+1}. \tag{1}
\]
All these functions are holomorphic on arbitrary fixed compact polydisks for large enough M. Cauchy estimates give locally uniform derivative convergence as well. The first nonlinear exponent \(k+1\) is finite and at least three, with no numerical cutoff and no large-d limit.

## 5. Monodromy in the inward half-plane

Solve \(P=P_\xi=0\): \(C=kB\xi^{k+1}\), \(\eta=-(k+1)B\xi^k/\ell\). The \(k+1\) distinct critical parameter values lie equally spaced on a circle centered at zero (because k and k+1 are coprime). As \(k+1\ge3\), one value \(\eta_*\) has strictly negative real part. Let \(\xi_*\) be its unique double root. The other roots are simple there: a second double root would give the same parameter from a different root of \(\xi^{k+1}=C/(kB)\), contradicting distinctness. Further \(P_{\xi\xi}(\xi_*,\eta_*)=k(k+1)B\xi_*^{k-1}\ne0\) and \(P_\eta=\ell\xi_*\ne0\), so locally the inverse branches exchange on a small circle around \(\eta_*\). Explicitly solve \(\eta=-(C+B\xi^{k+1})/(\ell\xi)\); its first derivative at \(\xi_*\) vanishes and its second derivative is nonzero. Its Taylor expansion is \(\eta_*+(\xi-\xi_*)^2 h(\xi)\) with \(h(\xi_*)\ne0\); a local holomorphic square root of h gives the usual two-sheeted square map.

For large positive \(J\), the circle \(|\eta|=J\) has a distinguished small root inside \(|\xi|<R=4/(\ell J)\) by Rouché: the linear term has modulus 4, while the constant plus nonlinear term has modulus at most \(1+|B|R^{k+1}<2\). Start at \(\eta=-J\), travel on that circle entirely in the left half-plane to \(r\eta_*\) with \(r=J/|\eta_*|\), then travel down its ray. On the ray, put \(\xi=v\xi_*\); the root equation, multiplied by \(k/C\), is
\[
v^{k+1}-(k+1)rv+k=0.
\]
For \(r>1\) it has precisely one root \(0<v<1\), since its derivative is negative on that interval and signs differ at the ends. Moreover \(v<1/r\) (from the equation). At \(r=J/|\eta_*|\) the root has modulus less than \(|\xi_*\eta_*|/J=(k+1)/(k\ell J)<R\), hence it is the continued small root. As r decreases to 1 this root tends to 1, the unique root in [0,1] at r=1, and approaches the double root. Pick sufficiently small \(\tau>0\). Stop at \((1+\tau)\eta_*\), travel once around the circle centered at \(\eta_*\) of radius \(\tau|\eta_*|\), and return on the reverse ray and arc. The compact loop \(\gamma\) stays strictly in the left half-plane and avoids all critical parameters, and the distinguished small root is exchanged with another root. Enlarge slightly to a bounded connected open neighborhood U of the loop with \(\overline U\subset\{\operatorname{Re}\eta<0\}\); U contains a small disk around -J.

The same branch exchange holds for \(P_M\) for every sufficiently large multiple M of \(\ell\). Along the compact loop all \(k+1\) roots of P are simple and uniformly separated, and their moduli are uniformly bounded. Choose disjoint small disks around them of common radius less than one third the minimal separation. On the circles of those disks the product factorization of P bounds its modulus below uniformly. By (1) and Rouché each disk contains exactly one simple root of \(P_M\). Locally these are holomorphic by the implicit function theorem, and along a finite partition of the path they continue in the corresponding moving root disks. Thus the small root's continuation returns to a different root disk at the basepoint. This establishes exchange for the exact finite rational map, not merely its formal limit.

## 6. Selecting the small branch by regular seeding

Take J larger if needed so that \((k+1)|B|R^k<\ell J/8\). Write \(\beta_M=L\alpha^k=|e_M|/\alpha>0\). The scaled exceptional map is exactly
\[
K_{M,\eta}(\xi)=\frac{H_{M,\mu}(p(\mu)+\alpha\xi)-p(\mu)}{\alpha}
=\xi+\beta_M P_M(\xi,\eta).
\]
For \(\eta\) in a sufficiently small fixed disk about -J and M large, derivative convergence in (1) gives \(|\partial_\xi P_M+\ell J|\le\ell J/3\) for \(|\xi|\le R\) and \(|P_M(0,\eta)|<2\). Since \(\beta_M\to0\) and is positive real, for large M
\[
|\partial_\xi K_{M,\eta}|\le1-(2/3)\ell J\beta_M.
\]
Also \(|K_{M,\eta}(0)|<2\beta_M\); the derivative bound on the convex disk yields a strict self-map of its closure because \((2/3)\ell J\beta_M R=(8/3)\beta_M>2\beta_M\). Banach contraction yields convergence to the unique fixed point there, the small root of \(P_M\). That fixed point is holomorphic near -J by the simple-root theorem, or by locally uniform contraction.

Fix M sufficiently large. At \(\eta=-J\), \(\mu=\mu_0(1-\alpha^k J)\) lies inside the unit circle and is nonzero. Section 2's Fatou argument yields an integer \(N=N_M\) such that \(F_\mu^N(0)\) differs from \(p(\mu)\) by less than \(\alpha R/2\) at this single parameter. Continuity of this finite rational expression then gives the same seed inside the contraction disk throughout a possibly smaller open neighborhood of -J. No uniform convergence to the fixed point at boundary parameters is used. Therefore the exact expressions
\[
J_{M,n}(\eta)=H_{M,\mu}^{\,n}\big(F_\mu^{N_M}(0)\big)
\]
converge on that open neighborhood to the selected fixed branch, after scaling. All \(J_{M,n}\) are in E after substitution for the variables (each occurrence is a disjoint tree copy). If their meromorphic family were normal on U, a subsequence \(n\to\infty\) would converge spherically locally uniformly there to a single-valued meromorphic function (not identically infinity because of the finite limit on the seed neighborhood). By the identity theorem and continuation along \(\gamma\), the scaled limit would continue the selected simple root of \(P_M\), including through the loop. But this root is exchanged by Section 5. Contradiction. Thus the exact parameter family is not normal on U for every sufficiently large M.

## 7. Two graph bridges and the interior conclusion

For independence polynomials, interpret each nonbase expression in E as the root occupation ratio of a finite rooted tree of branching at most d: replace a terminal 0 by absence of that child; all nonterminal operations introduce a root with at most d actual children. The recurrence follows by decomposing independent sets according to whether the root belongs to the independent set. If on a domain of nonzero \(\lambda\) all trees of maximum degree at most \(d+1\) have nonzero independence polynomial, then each such ratio \(R_T=\lambda Z_{T-N[v]}/Z_{T-v}\) is finite and nonzero (induced forests are products of permitted tree polynomials), and is not -1 by \(Z_T=Z_{T-v}(1+R_T)\). Therefore the ratios omit 0, -1, infinity and are normal by Montel. The same applies after composition with \(\lambda(\mu)\).

For chromatic polynomials use \(q=1-d/\mu\) (so \(p=1/(q-2)\) and \(\lambda=(q-1)^d/(q-2)^{d+1}\)). For each E expression, replace a terminal 0 by a single edge to an identified terminal; each operation adds a new root linked to its d child roots, with all terminal leaves subsequently identified. For fixed equal/different terminal colors let the corresponding polynomial counts be \(A,B\), obtained by dividing the restricted color counts by q and \(q(q-1)\) respectively. The normalized ratio \(r=A/((q-2)B)\) is exactly the E expression: adding an edge in series with a child changes A to \((q-1)B\) and B to \(A+(q-2)B\), while parallel composition multiplies A's and B's. These are polynomial identities, first verified for integer colors. The unnormalized ratio \(R=A/((q-1)B)\) satisfies \(P_G=q(q-1)B(1+R)\) and \(r=(q-1)R/(q-2)\). Away from q=0,1,2, if all leaf-joined trees of underlying degree bound \(d+1\) have nonvanishing chromatic polynomial, then each nonbase expression's R is finite (B=0 would make the graph with a direct terminal edge have chromatic zero), is not -1, and is nonzero (A=0 implies a vanishing child B, whose direct-terminal-edge graph is a witness; a base-edge child has B=1). Adding a terminal edge means adding one original leaf at a root of degree d, so the bound is respected. Thus R omits 0,-1,infinity and is normal; multiplying by the fixed nonzero holomorphic factor \((q-1)/(q-2)\) preserves meromorphic normality on compact subsets.

For M large, the image of U under \(\mu=\mu_0(1+\alpha^k\eta)\) lies strictly inside the unit circle, since \(|1+\alpha^k\eta|^2=1+2\alpha^k\operatorname{Re}\eta+\alpha^{2k}|\eta|^2<1\) uniformly on the compact closure of U. Its diameter and distance to \(\mu_0\) are \(O(\alpha^k)\). Its \(\lambda\) image belongs to \(C_d\); its q image lies in \(|q-1|>d\), away from 0,1,2 for all sufficiently large M (d at least 2, and the interior perturbation avoids these even if \(q_0\) is 0,1 or 2). In fact \(|q_0-1|=d\ge2\) excludes 0,1,2. If either image were zero-free for the corresponding whole tree family, the relevant Montel bridge would contradict Section 6. Hence both images contain actual polynomial zeros. At \(\mu_0=-1\), \(q=1+d/(1+\alpha^k\eta)=d+1-d\alpha^k\eta+O(\alpha^{2k})\), placing the whole image in \(\operatorname{Re}q>d+1\).

This proves the claimed interior/exterior accumulation at every root of unity except 1. Such multipliers are dense on the circle. Continuity of \(\lambda(\mu)\) on the closed disk and of \(1-d/\mu\) on the circle, together with a diagonal choice of zeros, extends accumulation to every boundary parameter. The image of the unit circle contains the boundary of \(C_d\), by compactness, continuity and the open mapping theorem. This completes A and B.

## Evidence and remaining checks

The proof is analytic; no finite numerical experiment is a premise. Six denominator-cleared algebra identities, including the multiplier and cross-ratio formulas, resonant coefficient elimination and critical-ray relations, were checked in Lean 4.36.0-rc2 with standard axioms only: [CardioidMonodromy55.lean](../sims/CardioidMonodromy55.lean). The complex-analytic arguments, rational dynamics theorem and graph bridges are conventional mathematics, not kernel-formalized. Source text consulted from primary indexed PDFs, including Buys Theorem 3 and Bencs–Buys–Peters Corollary 1.3 and its subsequent expectation. Page screenshot service was unavailable. Scoped literature search through 2026-12-10 found no prior all-fixed-degree interior accumulation theorem; a full independent literature check is pending. The 2025 large-degree limit theorem is prior and the 2021 finite degree bounds are prior. For priority use the exact Bencs–Buys–Peters all-degree expectation, not the already negative existential PR question. Independent A/B reviewers should check the uniform perturbation estimate and the finite-parameter monodromy/contraction argument.
