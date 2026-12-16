# Metric genericity and topological failure of first-order electrostatic zero pairing

Agent 105, 2026-12-14. Companion theorem to the [fixed-weight counterexample](fixed-weight-collision-agent105.md) and [separation criterion](cluster-law-agent105.md), with exactly their exponent-one weight conventions. No separate original-problem count. The metric conclusion is global within the real reciprocal quartic family, not only near the counterexample.

## 1. Statements

Put \(\Omega=\{(\theta_1,\theta_2):0<\theta_1<\theta_2<\pi\}\), and
\[
f_\theta(z)=\prod_{j=1}^2(z^2-2\cos\theta_j\,z+1).
\]
For \(\theta\in\Omega\) let \(P_n\) be the OPUC for \(|f_\theta|^2\), and \(S_n\) its electrostatic partner, with the normalization of the linked papers (nonzero constant factors immaterial). Set \(M=n+5\). The cubic low block \(\ell_M=ML\) is as in the counterexample.

**Theorem A (global metric bound in the quartic family).** For every compact \(K\subset\Omega\) and fixed \(0<\epsilon<\rho<1\), there are constants \(C,\delta_0>0,M_0\) such that, for every \(M\ge M_0\) and \(0<\delta<\delta_0\), the parameters \(\theta\in K\) for which \(\ell_M\) has two roots, counted with multiplicity, at distance at most \(\delta\) from each other in \(\epsilon\le|z|\le\rho\) have planar Lebesgue measure at most \(C\delta^2\). Moreover they admit a cover by at most \(CM^2\delta^{-2}\) squares of side \(C\delta^2/M\). The same estimates allow one of the two roots in a slightly larger annulus.

Consequently, for almost every \(\theta\in\Omega\), for each compact interior annulus and each \(\beta>1/2\), all sufficiently large \(M\) have no such pair at distance at most \(M^{-\beta}\). The original first-order pairing
\[
\xi=s-s/n+o(1/n)
\]
holds uniformly in the subsequential sense of the [separation criterion, §5](cluster-law-agent105.md#5-sharp-necessity-of-separation-even-for-non-injective-pairing) for every compact subdisk for almost every \(\theta\). On every fixed annulus away from zero the isolated-root error is \(O(M^{-2+\beta})\) for any \(1/2<\beta<1\), by that paper's §6. The exceptional set for the first-order pairing in \(\Omega\) has Hausdorff dimension at most \(5/3\). More generally the set of parameters admitting infinitely many pairs at distance \(\le M^{-\beta}\) in a fixed such annulus has dimension at most \(\min(2,(3+2\beta)/(1+2\beta))\) for \(\beta>0\).

**Theorem B (topological genericity, arbitrarily rapid collisions).** In a nonempty open rectangle \(U\subset\Omega\) and at a fixed \(r\in(0,1)\), there is a dense \(G_\delta\) subset \(G\subset U\), of Hausdorff dimension zero, such that each \(\theta\in G\) has a subsequence of degrees on which two OPUC roots satisfy \(\xi-r=o(M^{-k})\) for every fixed positive integer \(k\). The first-order pairing fails there. The simple-root requirement in every degree may be imposed on \(G\). In fact the same topological conclusion can be imposed simultaneously at any countable dense set of \(r\)'s in some fixed open interior interval \(J\subset(0,1)\); the collision subsequence may depend on \(r\).

Thus failure is comeagre in \(U\) but null even globally in \(\Omega\). This explains why ordinary random tests can systematically miss the counterexample, without asserting that all quartics or all weights of higher degree satisfy the first-order formula.

## 2. Smooth phase extension and a nonvanishing gradient

Use the notation of the fixed-weight construction. For independent phases \(\psi=(\psi_1,\psi_2)\in\mathbb T^2\), the degree-at-most-three real polynomial
\[
\ell(\tau,\theta,\psi;z)=\sum_{j=1}^4 d_j w_j f_j(z),
\quad d=\overline{(I+\tau E)^{-1}\mathbf1}
\]
is smooth, indeed real analytic, in all real variables near \(\tau=0\) on compact separated-node sets. Here the four \(w_j\) are the two conjugate pairs \(e^{\pm i\psi_l}\), \(a_j=e^{\pm i\theta_l}\), \(f_j=f_\theta/(z-a_j)\), and \(E\) is the bounded off-diagonal matrix from the counterexample. At \(\tau=1/M,\psi=M\theta\) modulo \(2\pi\), this is exactly \(\ell_M\). The coefficients and all derivatives used below are uniformly bounded on these compact sets. At \(\tau=0\),
\[
F(z)=f_\theta(z)Q(z),\qquad
Q(z)=2\sum_{l=1}^2\Re\frac{e^{i\psi_l}}{z-e^{i\theta_l}}
\quad(z\in\mathbb R).
\]
The real-variable expression for \(Q\) is used only on the real axis. The polynomial \(F\) is nonzero for every phase and every \(\theta\in\Omega\), since \(F(a_j)=w_j f_j(a_j)\ne0\).

At any real zero \(x\ne0\) of \(F\) strictly inside the disk, **at least one of \(F_{\psi_1}(x),F_{\psi_2}(x)\) is nonzero**. Indeed, \(f_\theta(x)\ne0\); if both derivatives vanished, both summands \(u_l=e^{i\psi_l}/(x-e^{i\theta_l})\) would be real. As \(Q(x)=0\), \(u_1=-u_2\), hence \(|x-e^{i\theta_1}|=|x-e^{i\theta_2}|\). But their squared-distance difference is \(2x(\cos\theta_2-\cos\theta_1)\ne0\). This is a contradiction. This scalar observation is the reason no assumption about transversality of the full two-phase double-zero Jacobian is needed for the metric theorem, including at a triple root.

## 3. Nearby roots imply two small real evaluations

For a compact angular set and a fixed annulus as in Theorem A, all coefficients of \(\ell_M\) are bounded uniformly for large \(M\). Any two roots \(\lambda,\mu\) in the annulus with \(|\lambda-\mu|\le\delta\), counted with multiplicity, give a real \(x\) in a fixed slightly larger compact real annulus, such that
\[
|\ell_M(x)|+|\partial_z\ell_M(x)|\le C_0\delta^2. \tag{1}
\]
Here and below constants may depend on the compact sets. This remains true when the degree drops. For sufficiently small \(\delta\), consider the possible root configurations of the nonzero real polynomial of degree at most three.

* If both roots are real or are a conjugate pair, take \(x=(\lambda+\mu)/2\) real and \(h=(\lambda-\mu)/2\). Factor \(\ell_M(z)=((z-x)^2-h^2)B(z)\), with \(B\) real of degree at most one. Polynomial division (or the highest two coefficient equations) shows the coefficients of \(B\) are bounded because \(\lambda,\mu\) and all original coefficients are bounded; this does not divide by the leading coefficient. Then \(\ell_M(x)=-h^2B(x)\), \(\ell'_M(x)=-h^2B'(x)\), proving (1).
* If one is real \(x\) and the other nonreal \(\mu\), the third root must be \(\bar\mu\). The polynomial is \(a(z-x)(z-\mu)(z-\bar\mu)\) with bounded real \(a\). Then \(\ell_M(x)=0,\ell'_M(x)=a|x-\mu|^2\), again (1).
* Two nonreal roots which are not conjugate, including a repeated nonreal root, would force at least four roots counted with multiplicity. Impossible. The preceding cases exhaust degree at most three.

The chosen \(x\) stays away from zero since \(|x-\lambda|\le\delta\) or \(|x-\mu|\le\delta\). It also remains strictly inside the disk. In particular approximate double-root conditions (1) hold even if a third root is nearby or tends to infinity.

## 4. A uniform phase-space estimate, including triple roots

Let \(K'\subset\Omega\) be a compact neighborhood of \(K\) and \(I\) a slightly enlarged compact real annulus containing the centers in (1). The exact double-root locus
\[
\mathcal D=\{(b,\phi,x):b\in K',\,\phi\in\mathbb T^2,\,x\in I,\,
F(b,\phi;x)=F_x(b,\phi;x)=0\}
\]
is compact. At each point of it, the multiplicity is \(m=2\) or 3 (the polynomial is nonzero). Choose local lifts of the two phases and write the perturbed function
\[
A(\tau,b,\phi;x)=\ell(\tau,b+\tau\phi,\phi;x).
\]
The substitution \(b+\tau\phi\) is precisely what will be needed in each degree-\(M\) grid cell. At \(\tau=0\) it gives \(F(b,\phi;x)\). By §2 a phase derivative, say \(A_{\phi_1}\), is nonzero at the point. The implicit function theorem solves \(A=0\) as
\[
\phi_1=g(\tau,b,\phi_2,x)
\]
on a product neighborhood. At the base point \(g_x=0\), since \(A_x=0\). If the root multiplicity is two, \(g_{xx}=-A_{xx}/A_{\phi_1}\ne0\). If it is three, \(g_{xx}=0\) and \(g_{xxx}=-A_{xxx}/A_{\phi_1}\ne0\). These identities follow by differentiating \(A(\tau,b,g,\phi_2;x)=0\), with the other variables fixed, using the lower vanishing derivatives of \(g\). Consequently one may shrink each product neighborhood so that the appropriate derivative, \(g_{xx}\) or \(g_{xxx}\), is bounded away from zero, with constant sign throughout it. On a smaller neighborhood the graph and its derivatives have uniform bounds on a larger product neighborhood, and \(|A_{\phi_1}|\) is bounded away from zero. The same argument works if the chosen phase is \(\phi_2\), interchanging coordinates.

Finitely many such smaller charts cover \(\mathcal D\). Compactness, continuity and the bounded phase lifts imply that for sufficiently small \(|\tau|\) and sufficiently small \(\delta\), every point satisfying (1) for \(A\), in the compact parameter and \(x\) range, lies in one of these charts. Otherwise a sequence \(\tau,\delta\to0\) outside their union would have a limit in \(\mathcal D\). If \(\mathcal D\) is empty there are no such events eventually. The phase lifts may be chosen in a uniformly bounded neighborhood of a fundamental square; if a lift differs by \(2\pi k\), shift \(b\) by \(-2\pi k\tau\), which leaves the actual angle unchanged and remains in the compact neighborhood for small \(\tau\).

Within one chart, write \(u\) for the phase not solved for, \(v\) for the solved phase. The mean-value theorem, \(|A_v|\ge c>0\), and (1) give
\[
|v-g(\tau,b,u,x)|\le C_1\delta^2.
\]
At the graph \(A_x=-A_vg_x\). The bounded derivatives and (1) then give
\[
|g_x(\tau,b,u,x)|\le C_2\delta^2. \tag{2}
\]
All estimates are uniform on the smaller chart; the segment from \(v\) to \(g\) lies in the larger one for \(\delta\) small.

Fix \(\tau,b,u\). On the chart's \(x\)-interval, \(g_x\) is strictly monotone if \(g_{xx}\) is nonzero; if \(g_{xxx}\) is nonzero, \(g_x\) is strictly convex or strictly concave. In either case the set of \(x\)'s satisfying (2) is a union of at most two intervals (possibly empty or degenerate). On each interval the oscillation of \(g\) is bounded by \(C_2\delta^2\) times the interval length. Thus the admissible \(v\)'s lie in at most two intervals of total length \(O(\delta^2)\), after allowing the additional \(C_1\delta^2\) error. This proves an \(O(\delta^2)\) two-dimensional phase-area bound by integrating in the bounded \(u\)-interval.

For the covering bound, discretize the \(u\)-interval by mesh of order \(\delta^2\) within the larger chart. For every \(u\) use the nearest grid value \(u_*\), with \(|u-u_*|\le\delta^2\); bounded derivatives in \(u\) show that (2) and the graph approximation remain true at \(u_*\) with larger uniform constants. Apply the same at-most-two-interval argument at each grid point. A strip of width \(O(\delta^2)\) in \(u\) and total \(v\)-length \(O(\delta^2)\) is covered by a bounded number of squares of side \(C_3\delta^2\). There are \(O(\delta^{-2})\) grid values. This proves a uniform cover of the approximate double-root phase event by \(O(\delta^{-2})\) such squares for each fixed \(\tau,b\). Constants can be taken simultaneously for the finitely many charts, including the triple-root charts.

## 5. Pullback to actual angular parameters; metric and dimensional consequences

For a given \(M\), partition the angular plane into squares of side \(2\pi/M\). In each cell write
\[
\theta=b+\phi/M,\qquad b\in(2\pi/M)\mathbb Z^2,\quad \phi\in[0,2\pi)^2.
\]
Then \(\ell_M(\theta;x)=A(1/M,b,\phi;x)\) exactly, not an independent-phase approximation. Only \(O(M^2)\) cells meet \(K\); all associated \(b\)'s are in \(K'\) for large \(M\), also after the bounded lift shifts described above. The estimates in §4 therefore give measure \(O(\delta^2/M^2)\) per cell and an \(O(\delta^{-2})\)-square cover of side \(O(\delta^2/M)\) per cell. Summing proves Theorem A's uniform finite-degree claims.

For \(\delta=M^{-\beta}\), \(\beta>1/2\), the measure series \(\sum_M CM^{-2\beta}\) converges. The first Borel--Cantelli lemma gives the almost-everywhere eventual separation on each compact annulus, with no independence assumption. Exhaust \(\Omega\) and the interior annuli by countably many compact sets and rational radii and take rational \(\beta>1/2\). Given any real \(\beta>1/2\), a smaller rational exponent between \(1/2\) and \(\beta\) gives the claim. An \(O(1/M)\) close pair tending to a nonzero interior point would violate separation for some \(1/2<\beta<1\) and an annulus from this exhaustion. The necessary-and-sufficient separation criterion in the linked paper now proves first-order pairing almost everywhere, including zero-limit clusters (where the derivative perturbation \(p-rp'\) equals \(p\)). The quantitative estimate follows from its isolated-root theorem with \(h_M=M^{-\beta}\), using a slightly larger annulus to control all roots close to a root in the smaller one. Exponential OPUC/low-block matching transfers the separation itself.

For the dimension claim, at threshold \(\delta=M^{-\beta}\), the cover at stage \(M\) has \(O(M^{2+2\beta})\) squares of diameter \(O(M^{-1-2\beta})\). Its sum of \(s\)-powers of diameters over all \(M\ge N\) tends to zero as \(N\to\infty\) whenever
\[
2+2\beta-s(1+2\beta)<-1,
\]
giving dimension at most \((3+2\beta)/(1+2\beta)\) for the limsup event. Use also the ambient upper bound two. Failure of first-order pairing requires a pair with distance \(\le c/M\) infinitely often in some compact interior annulus, for some positive integer \(c\), by the separation criterion. The same estimate with \(\beta=1\) and constant multiplier \(c\), followed by countable unions over \(c,K,\epsilon,\rho\), gives dimension at most \(5/3\) for the entire exceptional set in \(\Omega\).

## 6. Residual subset of Hausdorff dimension zero

Choose the nondegenerate phase branch at \(\theta^0=(\pi/4,3\pi/4)\) from the fixed-weight proof, where at \(r=0\) the low polynomial equals \(-4z^2\), with invertible Jacobian of \((F(r),F'(r))\) in the two phases. By the implicit function theorem it continues for \(\theta\) in a small open rectangle \(U\) and \(r\) in a small positive interval \(J\), with uniform lower bounds for \(|F''(r)|\) and the absolute phase-Jacobian determinant. Fix \(r\in J\) and a relatively compact choice of \(U\). Extend the branch to the cell function \(A\) in §4 with \(\tau=1/M\). For all sufficiently large \(M\), every cell whose base \(b\) is in a fixed neighborhood of \(\overline U\) has a solution of
\[
A(1/M,b,\phi;r)=A_x(1/M,b,\phi;r)=0
\]
on this phase branch, with a bounded smooth phase lift \(\phi_*(1/M,b,r)\); the actual parameter is \(b+\phi_*/M\). These points are dense in \(U\) as \(M\to\infty\) in the sense that any nonempty open subset contains one for every sufficiently large \(M\). This is the grid IFT argument from the original manuscript.

We must describe a specific small-phase neighborhood of the chosen branch, rather than all possible phase solutions at \(r\). Choose a sufficiently narrow fixed tubular phase neighborhood of it, so the two-equation phase map has a uniformly locally invertible Jacobian there, including its perturbation in each cell. The compactness and local inverse function theorem yield a uniform estimate: for points on this neighborhood with
\[
|A(1/M,b,\phi;r)|,\ |A_x(1/M,b,\phi;r)|<M^{-k},
\]
their phase distance to \(\phi_*(1/M,b,r)\) is \(O(M^{-k})\). For completeness, one can take \(U,J\) and the phase tube sufficiently small about the base point so the Jacobian throughout the tube differs from the fixed invertible base matrix by less than half its smallest singular value; integrating the Jacobian on the straight segment to the exact solution proves the estimate directly. Use a single bounded phase lift, with a finite adjustment of grid cells if needed. The phase neighborhoods can be defined using the actual \(\theta\) and the continuous limiting branch; all grid solutions lie inside for large \(M\).

For every integer \(k\ge1\), let \(O_{M,k}\subset U\) be the open set where the actual phase is in this tube, \(|\ell_M(r)|,|\ell'_M(r)|<M^{-k}\), and \(|\ell''_M(r)|>1\) (shrink the neighborhoods to ensure the latter at grid solutions). Every tail union \(\bigcup_{M\ge N}O_{M,k}\) is open dense by the exact cell solutions. Thus
\[
G_r=\bigcap_{k\ge1}\bigcap_{N\ge1}\bigcup_{M\ge N}O_{M,k}
\]
is dense \(G_\delta\) in \(U\). For each \(k\), the inverse estimate covers \(O_{M,k}\) by \(O(M^2)\) disks of radius \(O(M^{-k-1})\) in angular space. The same Hausdorff-series argument bounds the dimension of its limsup by \(3/(k+1)\); taking \(k\to\infty\) proves \(\dim_H G_r=0\).

For any fixed \(\theta\in G_r\), select an increasing sequence \(M_j\) with \(\theta\in O_{M_j,4j}\). On the circle \(|z-r|=M_j^{-j}\), Taylor expansion and \(|\ell''_{M_j}(r)|>1\) show the quadratic term dominates the constant, linear and cubic terms for sufficiently large \(j\), using bounded coefficients and \(M_j\to\infty\). To transfer to actual OPUC also require the exponential remainder \(M_j z^{M_j-1}H(z)\) to be smaller than \(M_j^{-2j}\) there; we can impose this for each \(j\) by selecting \(M_j\) sufficiently large from the infinite event set. Rouché gives exactly two roots of \(\ell_{M_j}\) and of the OPUC numerator within that circle. Hence both OPUC roots approach the same \(r\) faster than every fixed power on the selected subsequence. The cluster law (or the original \(t(t-2r)\) calculation) excludes the first-order matching. The optional simple-OPUC-root dense-open conditions from the fixed-weight proof may be intersected without altering density or the zero dimension upper bound.

Finally, choose any countable dense \(D\subset J\), and intersect the sets \(G_r\) for all \(r\in D\). Their intersection is again dense \(G_\delta\) and has Hausdorff dimension zero, being contained in any one \(G_r\). Each such \(r\) has its own superpolynomial collision subsequence. In particular the set of nonzero interior limiting collision locations for these parameters contains \(D\); by diagonal choice and the separation criterion it also contains \(J\), in the weaker sense of pairs with separation \(o(1/M)\) approaching each point of \(J\). This last statement does not assert superpolynomial convergence to every irrational target \(r\) itself.

## 7. Verification boundary

The adjacent OriveMetric105.lean file was kernel-checked with Lean 4.36.0-rc2, strict flags --error=hasSorry -DwarningAsError=true, eight named scalar theorems (distance-square difference and inequality, phase-gradient contradiction, pair/triple-center identities, implicit-derivative implication). Only standard axioms propext, Classical.choice, Quot.sound occur. The measure theory, analytic implicit function theorem, root arguments, Hausdorff cover and Baire proof are textual, not Lean-formalized. The metric result relies on the earlier finite block and separation law; both remain independently reviewable. The proof does not assume the degree is exactly three or that all roots are simple. No higher-degree claim, exact Hausdorff dimension lower bound for the full exceptional set, or separate original count is asserted.
