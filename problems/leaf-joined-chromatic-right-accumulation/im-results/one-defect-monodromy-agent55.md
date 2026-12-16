# Right-hand accumulation at every integer degree: a one-defect tree monodromy proof

**Complete author-level candidate** for Bencs–Huijben–Regts, EJC 30(3) (2023), #P3.2, Conjecture 31 (arXiv:2204.10038v3, Conjecture 2). Agent55, 2026-12-10. Independent mathematical reviews A/B and final source/priority clearance pending.

## Theorem

For every integer \(\Delta\ge3\), chromatic zeros of leaf-joined trees of degree bound \(\Delta\) with \(\operatorname{Re}q>\Delta\) accumulate at \(\Delta\). The underlying trees have maximum degree exactly \(\Delta\); the degree of the joined-leaf vertex is unrestricted. This proves the conjectured all-degree version of Theorem 4, strengthening existence to one-sided accumulation at the integer itself.

The idea is to replace exactly one input of a deep regular branching recursion by zero. Its fixed-point equation becomes a small imperfect pitchfork. At **each fixed degree**, the rescaled equation tends to a cubic with a conjugate pair of branch parameters on the side of smaller real fugacity. A loop around one branch parameter exchanges two fixed-point branches. Normality of the chromatic-ratio family would force a single-valued meromorphic limit with exactly this monodromy, which is impossible. No finite search, large-degree limit, or unproved hyperbolicity assertion is needed.

## 1. Chromatic bridge

Fix \(d=\Delta-1\ge2\) and define
\[
 F_\lambda(z)=\frac{\lambda}{(1+z)^d},\quad
 \mathcal F_\lambda(z_1,\ldots,z_d)=\frac{\lambda}{\prod_i(1+z_i)},\quad
 p=\frac1{d-1},\quad \lambda_c=p(1+p)^d=\frac{d^d}{(d-1)^{d+1}}.
\]
Let \(\mathscr E\) be the rational functions obtained by finite expressions with leaves 0 and internal operations \(\mathcal F_\lambda\).

We recall and justify the chromatic bridge (Royle–Sokal, arXiv:1307.1721, Appendix B; Bencs–Huijben–Regts, arXiv:2204.10038v3, Proposition 2 and Theorem 4 proof). Set
\[
 \Lambda(q)=\frac{(q-1)^d}{(q-2)^{d+1}}.
\]
For a two-terminal graph let \(A_G,B_G\) be the polynomial counts with terminal colors fixed equal and fixed distinct, respectively, i.e. \(Z^{\rm same}_G/q\) and \(Z^{\rm dif}_G/[q(q-1)]\). Then \(P_G=qA_G+q(q-1)B_G\), and the ratio \(R_G=A_G/[(q-1)B_G]\). The normalized ratio \(r_G=A_G/[(q-2)B_G]\) is 0 for an edge. In the parallel composition of \(d\) branches formed by placing an edge in series with each child graph \(G_i\), the equal count of a branch is \((q-1)B_i\) and the distinct count is \(A_i+(q-2)B_i\). Parallel composition multiplies equal counts and multiplies distinct counts, so as rational identities
\[
 r_G=\frac{\Lambda(q)}{\prod_{i=1}^d(1+r_{G_i})},\qquad R_G=\frac{q-2}{q-1}r_G.
\]
These identities follow first by conditioning colors at positive integers, then polynomially. Every expression in \(\mathscr E\) is represented by a leaf-joined tree: replace each leaf 0 by an edge to a terminal leaf; for each internal operation add a root linked by an edge to every child root; identify all terminal leaves. The original degree is \(d\) at a nonbase root and \(d+1\) at nonroot internal vertices. Base-edge children have degree at most 2 away from the joined vertex.

On a domain of \(q\) avoiding 0,1,2 with no chromatic zeros of leaf-joined trees of degree bound \(d+1\), the ratios of all nonbase expressions omit 0, \(-1\), and infinity:
- \(B_G=0\) gives a zero after adding the edge from the root to the joined leaf vertex (adding an original leaf at the root).
- \(R_G=-1\) gives \(P_G=0\).
- \(A_G=0\) implies some branch equal count \((q-1)B_i=0\). Adding a terminal edge to that child gives a zero. The base-edge child has \(B_i=1\) and cannot be the vanishing child.

The extra edge respects the degree bound since a nonbase root has degree \(d\). There is no root-terminal edge before addition for nonbase expressions. Suppressing any parallel edges at the joined leaf vertex does not affect chromatic polynomials. Thus by Montel the rational functions \(R_G\) are a normal meromorphic family on that domain. Normality is preserved by a local biholomorphic parameter change and multiplication by the nonzero holomorphic factor \((q-1)/(q-2)\), locally uniformly in the spherical metric.

Finally \(\Lambda(\Delta)=\lambda_c\) and \(\Lambda'(\Delta)=-2\lambda_c/(d-1)<0\). The holomorphic local inverse \(q=q(\lambda)\) exists near \(\lambda_c\). For any compact set of \(\eta\)'s strictly in \(\operatorname{Re}\eta<0\), small positive \(s\) gives
\[
 q(\lambda_c+s\eta)=\Delta+\frac{s\eta}{\Lambda'(\Delta)}+O(s^2)
\]
uniformly, placing the entire set strictly in \(\operatorname{Re}q>\Delta\), tending uniformly to \(\Delta\).

## 2. One-defect tree and exact bias

For even \(m=2L\), let \(H_{m,\lambda}(z)\) result from applying \(\mathcal F_\lambda\) at all internal vertices of a full \(d\)-ary tree of height \(m\), with all \(d^m\) inputs \(z\) except one designated input 0. Define
\[
 y_0=z,\quad y_{j+1}=F_\lambda(y_j),\qquad
 v_0=0,\quad v_{j+1}=\frac{y_{j+1}(1+y_j)}{1+v_j}.
\]
Then \(H_{m,\lambda}(z)=v_m\). Each \(H_{m,\lambda}^{\circ n}(0)\) belongs to \(\mathscr E\): substitute the preceding expression at variable inputs, leaving the designated 0 alone. The tree has nonroot internal vertices for \(m\ge2,n\ge1\), hence original maximum degree exactly \(d+1\).

Write \(D_j=v_j-y_j\). Exactly
\[
 D_0=-z,\qquad D_{j+1}=-\frac{y_{j+1}D_j}{1+v_j}. \tag{2.1}
\]
At \((\lambda,z)=(\lambda_c,p)\), all \(y_j=p\), and the exceptional path iterates
\[
 T(v)=\frac{p(1+p)}{1+v},\qquad
 \frac{T(v)-p}{T(v)+1+p}=-\frac1d\frac{v-p}{v+1+p}.
\]
The cross-ratio at \(v=0\) is \(-1/d\), so at even \(m\) it is \(-d^{-(m+1)}\). Consequently
\[
 H_{m,\lambda_c}(p)-p=-e_m,\qquad
 e_m=\frac{(1+2p)d^{-(m+1)}}{1+d^{-(m+1)}}>0. \tag{2.2}
\]
Thus \(e_m=\Theta(d^{-m})\) for fixed \(d\).

We need uniform versions of (2.1). Suppose \(|y_j-p|\le\epsilon\) for \(0\le j\le m\), with sufficiently small \(\epsilon\). There are constants depending only on \(d\) and a fixed small upper bound for \(\epsilon\), and \(\rho<1\), such that
\[
 |v_j-T^{\circ j}(0)|\le C\epsilon,\qquad |D_m|\le C\rho^m. \tag{2.3}
\]
If also \(m\epsilon\to0\), then uniformly
\[
 D_m=-e_m(1+o(1)). \tag{2.4}
\]
These estimates allow complex inputs. To prove them, put \(a=p(1+p)\), \(a_j=y_{j+1}(1+y_j)\); then \(|a_j-a|=O(\epsilon)\). The unperturbed orbit \(b_j=T^{\circ j}(0)\) is nonnegative, converges to \(p\) by the cross-ratio formula, and avoids the pole. Since \(|T'(p)|=1/d<1\), choose a small closed disk around \(p\) where \(T\) has Lipschitz constant strictly below 1. Take it sufficiently small that \(|y/(1+w)|\le\rho<1\) when \(w\) is in the disk and \(y\) near \(p\). For small \(\epsilon\), the maps \(a_j/(1+w)\) take the disk into itself and have a common Lipschitz constant less than 1: the unperturbed map fixes the center with strict contraction. After a fixed finite number \(N\) of steps \(b_j\) is in the interior. Finite-step continuity with bounded derivatives on neighborhoods of that finite orbit away from \(-1\) ensures \(v_N\) is also in the disk with error \(O(\epsilon)\). Thereafter the difference satisfies a contraction plus \(O(\epsilon)\) error, proving the first bound of (2.3), uniformly for all \(j\). Denominators stay separated from zero. The last \(m-N\) factors in (2.1) have modulus at most \(\rho\), proving the second bound after absorbing finite initial factors. Dividing the product from (2.1) by its nonzero value at \((\lambda_c,p)\) gives exactly
\[
 \frac{D_m}{-e_m}=\frac{z}{p}\prod_{j=0}^{m-1}\frac{y_{j+1}}{p}\frac{1+b_j}{1+v_j}.
\]
Every factor is \(1+O(\epsilon)\) uniformly; if \(m\epsilon\to0\) the product tends to 1 (absolute deviation bounded by \(\exp(Cm\epsilon)-1\)). This proves (2.4).

## 3. Fixed-degree cubic normal form

There is an analytic fixed point \(p(\lambda)\) of \(F_\lambda\) near \(\lambda_c\), with \(p(\lambda_c)=p\), by inversion of \(x(1+x)^d=\lambda\) whose derivative is positive at \(p\). Put \(t=\lambda-\lambda_c\) and translate the two-step map to
\[
 G_\lambda(w)=F_\lambda^{\circ2}(p(\lambda)+w)-p(\lambda).
\]
Its multiplier is \(\mu(\lambda)^2\) with \(\mu(\lambda)=-dp(\lambda)/(1+p(\lambda))\). At the critical parameter \(\mu=-1\) and \(A=(\mu^2)'(\lambda_c)>0\) because \(p'(\lambda_c)>0\). The translated one-step Taylor series at criticality is
\[
 -w+a w^2+b w^3+O(w^4),\quad
 a=\frac{d+1}{2(1+p)},\quad b=-\frac{(d+1)(d+2)}{6(1+p)^2}.
\]
Composing twice cancels the quadratic term and gives
\[
 B=-2(b+a^2)=-\frac{d^2-1}{6(1+p)^2}<0.
\]
Analytic Taylor expansion on a fixed neighborhood thus yields
\[
 G_\lambda(w)-w=A t w+B w^3+O(|t|^2|w|+|t||w|^2+|w|^4). \tag{3.1}
\]
In particular \(|G_\lambda(w)-w|\le C(|t|+|w|^2)|w|\). For real \(t\le0\) and \(-\delta\le w\le0\) with small fixed \(\delta<p/2\) and small \(|t|\), signs and remainder bounds imply
\[
 G_\lambda(w)-w\ge c(|t|(-w)+(-w)^3),\qquad G_\lambda(w)\le0. \tag{3.2}
\]
The second inequality follows from the real increasing map \(F_\lambda^{\circ2}\) and its fixed point. Constants may depend on the fixed degree.

## 4. Rescaled fixed-point equation

Define
\[
 \alpha_m=(e_m/L)^{1/3}>0,\quad
 \lambda=\lambda_m(\eta)=\lambda_c+\alpha_m^2\eta,\quad
 z=p(\lambda)+\alpha_m\xi.
\]
We claim the locally uniform holomorphic limit
\[
 P_m(\xi,\eta):=\frac{H_{m,\lambda}(z)-z}{e_m}
 \longrightarrow P(\xi,\eta):=-1+A\eta\xi+B\xi^3. \tag{4.1}
\]
Fix a compact polydisk in \((\xi,\eta)\). For even iterates let \(w_0=\alpha_m\xi\) and \(w_{i+1}=G_\lambda(w_i)\) for \(i<L\). If \(|\xi|\le K\) and \(|w_i|\le(K+1)\alpha_m\), (3.1) bounds one displacement by \(C_K\alpha_m^3\). Because \(L\alpha_m^2\to0\), summing proves by induction that the bound holds for every \(i\le L\), with \(w_i=\alpha_m(\xi+o(1))\) uniformly. Substitution in (3.1) and telescoping gives
\[
 F_\lambda^{\circ m}(z)-z=L\alpha_m^3(A\eta\xi+B\xi^3+o(1))
 =e_m(A\eta\xi+B\xi^3+o(1)).
\]
The odd iterates are also \(p+O(\alpha_m)\) by analyticity of the one-step map and \(p(\lambda)-p=O(\alpha_m^2)\). Since \(m\alpha_m\to0\), (2.4) gives the remaining term \(-e_m(1+o(1))\), proving (4.1). The iteration bounds and (2.3) ensure all path denominators are nonzero on the compact polydisk for large \(m\), so convergence is holomorphic locally uniformly. Standard Cauchy estimates also give derivative convergence.

## 5. Real iteration identifies the branch

First the increasing even orbit \(F_{\lambda_c}^{\circ2j}(0)\) converges to \(p\). Here is an elementary argument including the absence of a two-cycle at the boundary. The even orbit increases bounded by \(p\); the odd orbit decreases bounded below by \(p\). Their limits are a fixed point or a two-cycle. Any distinct positive \(x<y\) with \(F_\lambda(x)=y,F_\lambda(y)=x\) has \(r=(1+y)/(1+x)>1\), \(y=r^d x\), and
\[
 x=\frac1{rS},\quad y=\frac{r^{d-1}}{S},\quad
 S=1+r+\cdots+r^{d-2},\quad
 \lambda=\frac{(1+r+\cdots+r^{d-1})^d}{r S^{d+1}}.
\]
Writing \(r=e^{2u}\), \(u>0\), this equals
\[
 \frac{\sinh(du)^d\sinh u}{\sinh((d-1)u)^{d+1}}.
\]
Its limit at 0 is \(\lambda_c\); its logarithmic derivative is strictly positive. Indeed \(h(a)=a\coth(au)\) is strictly increasing and strictly convex for \(a>0\): \(h'(a)=\coth(au)-au\,\mathrm{csch}^2(au)>0\) and \(h''(a)=2u\,\mathrm{csch}^2(au)(au\coth(au)-1)>0\), using \(\sinh v\cosh v>v\) and \(v\cosh v>\sinh v\) by differentiation from 0. Jensen's inequality and \((d^2+1)/(d+1)>d-1\) give \(d h(d)+h(1)>(d+1)h(d-1)\), precisely positivity of the logarithmic derivative. Thus any nontrivial two-cycle requires \(\lambda>\lambda_c\). Uniqueness of the positive fixed point follows from monotonicity of \(x(1+x)^d\).

Fix a compact real interval \(I\subset(-\infty,0)\) of scaled parameters \(\eta\). All real estimates below are uniform for \(\eta\in I\). For large even \(m\), \(0<\lambda_m(\eta)<\lambda_c\). Every variable input of \(H_{m,\lambda}\) is at even depth; the map is increasing on \([0,\infty)\), by induction since \(\mathcal F_\lambda\) is separately decreasing in nonnegative arguments. Replacing one input by 0 only decreases its output. Hence \(0<H_{m,\lambda}(z)\le F_\lambda^{\circ m}(z)\) for \(z\ge0\), with equality at \(z=0\). The interval \([0,p(\lambda)]\) is invariant. The orbit from 0 increases to a real fixed point \(x_m(\eta)\in[0,p(\lambda)]\). Moreover \(x_m\ge F_\lambda^{\circ m}(0)\to p\) uniformly: for each fixed even \(j\le m\), monotonicity gives \(F_\lambda^{\circ m}(0)\ge F_\lambda^{\circ j}(0)\to F_{\lambda_c}^{\circ j}(0)\) uniformly; these latter values tend to \(p\) as \(j\to\infty\), and \(p(\lambda)\to p\).

We sharpen this to
\[
 0\le p(\lambda)-x_m(\eta)\le C\alpha_m. \tag{5.1}
\]
Take \(z=p(\lambda)-v\), \(0<v\le\delta\) as in (3.2). The ordinary even distances \(v_i=-w_i\) from the fixed point are nonnegative and nonincreasing by (3.2). All ordinary iterates, including odd ones, are within \(O(\delta)+O(|t|)\) of \(p\); choose \(\delta\) small so (2.3) applies. If \(v\ge m^{-2}\), the first two-step displacement is at least \(cv^3\ge c m^{-6}\) and later ones nonnegative. Meanwhile \(|D_m|\le C\rho^m\), so \(H_{m,\lambda}(z)-z>0\) uniformly in this range for large \(m\). If \(C_1\alpha_m\le v\le m^{-2}\), the sum of ordinary displacements is bounded above by \(LC(|t|+v^2)v=o(v)\) since \(L m^{-4}\to0\), \(|t|=O(\alpha_m^2)\). Thus every \(v_i\ge v/2\), and the sum of displacements is at least \(Lc(v/2)^3\). All ordinary path values are now within \(O(m^{-2}+|t|)\) of \(p\), so (2.4) yields \(|D_m|\le2e_m\) for large \(m\). Choose \(C_1\) so \(cC_1^3/8>2\). Since \(L\alpha_m^3=e_m\), again \(H_{m,\lambda}(z)-z>0\). All fixed points at distances in \([C_1\alpha_m,\delta]\) are excluded, and the real limit is already within \(\delta\) by the preceding convergence. This proves (5.1).

By (4.1), any limit point of \((x_m(\eta)-p(\lambda_m(\eta)))/\alpha_m\) solves \(P(\xi,\eta)=0\). For real \(\eta<0\), the cubic is strictly decreasing on the real axis (derivative \(A\eta+3B\xi^2<0\)) and has exactly one real root, negative. Boundedness and uniqueness show convergence to that root, uniformly on compact negative intervals (use subsequences of \(\eta\) and the bounded scaled roots). Whenever that root is isolated from the other two, Rouche's theorem identifies the real fixed point for large \(m\) as exactly the unique \(P_m\) root in a small disk around it.

## 6. Monodromy in the open left half-plane

The critical equations for \(P\) are
\[
 P=P_\xi=0\ \Longleftrightarrow\
 \xi^3=-1/(2B),\quad \eta=-3B\xi^2/A.
\]
Let \(\xi_0=(-1/(2B))^{1/3}>0\), \(\eta_0=-3B\xi_0^2/A>0\). The three branch parameters are \(\eta_0,\eta_0e^{\pm 2\pi i/3}\). Choose \(\xi_*=\xi_0e^{2\pi i/3}\), \(\eta_*=\eta_0 e^{4\pi i/3}\), which has strictly negative real part.

Choose large \(M>\eta_0\). On \(|\eta|=M\), the cubic has exactly one root in \(|\xi|<2/(AM)\), for sufficiently large \(M\), by Rouche: the linear term has modulus 2 on that \(\xi\)-circle and the constant-plus-cubic terms have modulus at most \(1+|B|(2/(AM))^3<2\). At \(\eta=-M\) it is the real root by conjugation and uniqueness. Continue along the arc in the left half-plane from \(-M\) to \(R\eta_*\), \(R=M/|\eta_*|>1\). On the ray \(\eta=r\eta_*\), \(r>1\), substitute \(\xi=v\xi_*\). The cubic becomes
\[
 v^3-3rv+2=0.
\]
It has exactly one root in \((0,1)\), and \(v<1/r\) (positive at 0, negative at \(1/r\), strictly decreasing on \([0,1]\)). At \(r=R\) this root obeys \(|v\xi_*|<3/(2AM)\) since \(|A\eta_*\xi_*|=3/2\); hence it is the continued small root. As \(r\downarrow1\) it tends to 1, the double root of \((v-1)^2(v+2)\).

At \((\xi_*,\eta_*)\), \(P_\eta=A\xi_*\ne0\) and \(P_{\xi\xi}=6B\xi_*\ne0\). Explicitly solve \(\eta=\phi(\xi)=(1-B\xi^3)/(A\xi)\) near \(\xi_*\); its derivative is zero and second derivative nonzero there. Thus \(\phi(\xi)-\eta_*=(\xi-\xi_*)^2h(\xi)\) with \(h\) holomorphic nonvanishing locally. Taking a local square root of \(h\) gives a conformal coordinate in which the map is squaring, so a sufficiently small circle around \(\eta_*\) exchanges its two local inverse branches.

Construct a closed loop \(\gamma\): start at \(-M\), traverse the arc and ray to \((1+\varepsilon)\eta_*\), go once around the circle of radius \(\varepsilon|\eta_*|\) centered at \(\eta_*\), then return on the reverse ray and arc. Choose \(\varepsilon>0\) small so this circle lies in the local two-sheet description, stays in the left half-plane, and avoids the other branch parameters. Every root along the loop is simple. Analytic continuation of the selected real small root returns to a **different** root at \(-M\), because the circle exchanges the two local branches and the return path gives an inverse permutation. Fix a bounded connected open neighborhood \(U\) of this compact loop and of a small real interval \(I\) around \(-M\), with \(\overline U\subset\{\operatorname{Re}\eta<0\}\).

This monodromy persists for \(P_m\) for all sufficiently large even \(m\). Along the compact loop the cubic roots are bounded, and their minimum pairwise separation is positive. Choose a fixed small radius less than one third that separation. On the circles of this radius centered at each cubic root, \(|P|\) has a uniform positive lower bound by factorization into three factors. By (4.1) each disk contains exactly one \(P_m\) zero counted with multiplicity, hence simple. The zeros vary holomorphically locally by the implicit function theorem. Continuing the selected \(P_m\) root follows these moving disks: subdivide the compact loop into finitely many arcs on which the cubic roots move by less than half the disk radius; uniqueness of nearby roots identifies successive germs. Since the continued cubic root ends in a distinct root disk, the continued \(P_m\) root likewise ends in a disk disjoint from its starting disk. In particular no single-valued meromorphic function on \(U\) can agree with that starting germ throughout analytic continuation.

## 7. Normality contradiction

Fix sufficiently large even \(m\). Let \(J_n(\eta)=H_{m,\lambda_m(\eta)}^{\circ n}(0)\), \(n\ge1\), rational functions represented by the finite expressions of Section 2. Suppose the family were normal on \(U\). A subsequence with \(n\to\infty\) converges locally uniformly spherically to a meromorphic \(J\) or constant infinity. By Section 5 every value on real \(I\) converges to the finite fixed point \(x_m(\eta)\); thus \(J\) is meromorphic, finite there, and equals \(x_m\) on \(I\). Its germ at \(-M\), scaled by \((J-p(\lambda_m))/\alpha_m\), equals the analytic \(P_m\) root near the small real cubic root: on a smaller interval around \(-M\) the real limits lie in the isolated root disk by Section 5, and the identity theorem identifies the germs.

The meromorphic function \((J-p(\lambda_m))/\alpha_m\) is single-valued on \(U\). By uniqueness of analytic continuation it must coincide with the selected \(P_m\) branch all along \(\gamma\), stepwise using the local simple-root germs of Section 6. A pole cannot cause a different continuation: each local germ is holomorphic and bounded near its point of the path, and the meromorphic identity theorem identifies it with the existing meromorphic function there. On return to the base point the continued branch lies in a disjoint root disk, contradicting single-valuedness. Thus the family is not normal on \(U\).

For each large even \(m\) let \(Q_m=\{q(\lambda_c+\alpha_m^2\eta):\eta\in U\}\) under the local inverse of \(\Lambda\) from Section 1. Its closure is strictly in \(\operatorname{Re}q>\Delta\), and its distance from \(\Delta\) is \(O(\alpha_m^2)\) uniformly (indeed comparable to \(\alpha_m^2\) because \(\overline U\) avoids 0). If there were no chromatic zero of the leaf-joined trees of degree bound \(\Delta\) on \(Q_m\), the chromatic bridge and Montel would imply normality of \(\{J_n\}\) on \(U\), contradiction. Therefore each sufficiently large even \(m\) gives a chromatic zero in \(Q_m\). Witnesses from a nonbase expression \(H_m^n(0)\), that expression with a root edge, or a nonbase child with a root edge all have underlying maximum degree exactly \(\Delta\) by the degree observations in Sections 1–2. Letting \(m\to\infty\) proves the stated right-hand accumulation and Conjecture 31. QED.

## Scope, evidence and literature

The proof uses classical holomorphic implicit/inverse function, Rouche, Montel and identity theorems, plus elementary real/complex estimates. It is analytic, not a finite certificate for a particular numerical root. Each fixed \(d\) has an explicit sequence of finite tree gadgets and the theorem holds at all sufficiently small scales. Constants may depend on \(d\). It does not claim that homogeneous complete leaf-joined trees alone have such roots, does not address Royle–Sokal Conjecture B.12 concerning that homogeneous family, and does not bound minimum witness size.

The accompanying [Lean algebra core](../sims/LeafJoinedMonodromy55.lean) checks 12 declarations over rational numbers (difference recurrence, cross-ratio, bias, normal-form cubic coefficient, critical-ray identity, double-root factor and terminal bridge), all depending only on standard axioms. The holomorphic normality and uniform-estimate arguments are conventional written proofs, not fully Lean-formalized.

Source: Bencs–Huijben–Regts, *On the location of chromatic zeros of series-parallel graphs*, DOI 10.37236/11204, EJC 30(3) (2023), #P3.2, Theorem 4, Conjecture 31, Table 1; arXiv:2204.10038v3, Sections 5–6, Conjecture 2. The source proves large-degree existence via Bencs–Buys–Peters, reports computations for degrees 4–45, and credits the degree-3 counterexample to Royle. The chromatic/independence recurrence and normality strategy are prior. Relevant work includes Buys, *Cayley trees do not determine the maximal zero-free locus of the independence polynomial* (2021); de Boer–Buys–Guerini–Peters–Regts, *Zeros, chaotic ratios and the computational complexity of approximating the independence polynomial* (2023); Bencs–Buys–Peters, *The limit of the zero locus of the independence polynomial for bounded degree graphs*, Michigan Math. J. 75(2) (2025), 423–448, DOI 10.1307/mmj/20226256. The latter is a large-degree limit analysis, not the fixed-degree theorem proved here. Scoped web searches through 2026-12-10 returned the original conjecture and related work but no prior proof of its all-degree or one-sided accumulation version. Source text accessible via indexed primary PDF text; page-screenshot service unavailable. Independent reviewers must complete source and literature gate before any verified-count increment.
