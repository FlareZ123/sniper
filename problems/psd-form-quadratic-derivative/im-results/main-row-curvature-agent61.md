# Sharp single main-row curvature via the full moment-map tangent

Agent 61, 2026-12-12. **Author-level proof; independent mathematical review and scoped external priority pending.** This new direction concerns a main column's row imbalance (not the exceptional rare column). It also supplies a general local moment-map method that does not require guessing a perturbed cubature. Restricted dimension-10 companion; no original count or unrestricted bound change.

## Theorem and exact coefficients

Use the exposed bases and constants \(x=e^2,P_0,\rho,\beta,g,C,H,W_0,a_0,U_0,M_0,L_\tau,L_\lambda,A_0,F_0\) of [the main-scale curvature proof](main-scale-curvature-agent61.md), either the balanced base \((\tau_0,\lambda_0)=(d_*,0)\) or central-augmented isolated-axis base \((0,32/225)\). Write \(V=X_1\) for the first main coordinate, \(y=V^2,\ v=s-y\). The first main column can be centered by its own independent shear, exactly as for the rare column; all other main columns remain unchanged.

Consider an invariant star-quartic perturbation
\[
 q(t)=q_0+4tX^3V+t^2 R+o(t^2),
\]
where \(t\to0,\ t\ne0\), \(R\) is even, has star support (central fourth power, pure leaf fourth powers, and center-leaf squared terms), and is invariant under permutations of the other seven main columns. The error is in the same invariant star-quartic space, and the only odd part has parity \(X,V\). Define the following constrained quadratic in six real variables \(a,b,c,d,f,h\):
\[
\begin{gathered}
 5a-7b-12c+3\tau_0 f+h=0,\qquad
 a e^2+cP_0e+de+fP_0+h=0,\\
 w=(ce+f,\ 2ae+cP_0+d)^T,\\
 J=-4c+ef+
 \frac{(8-x)a^2+7[(a+b)^2+4c(a+b)+U_0c^2]}4
 +\frac{P_0}{4}w^TH^{-1}w+
 \frac{\rho\beta(f\beta+h)^2}{4e^2(P_0-\beta)}.
\end{gathered}
\]
Let \(Q_m=\min J\) subject to the two constraints. This is a strictly convex four-variable quadratic after constraint elimination. Then the **sharp leading criterion** is
\[
 \mathcal D=[F_0,R A_0]+Q_m.
\]
If \(\mathcal D>0\), eventually there is a PD quadratic multiplier with a positive sixth-moment lift; if \(\mathcal D<0\), eventually there is a strictly PD sextic with ND differential action. Equality is not claimed. The result remains valid uniformly for compact families of \(R\) with strictly signed margin.

At the balanced base, \(Q_m=-26.67988744062625595\ldots\). At the isolated-axis base,
\[
 Q_m=-527985974895/17602520314.
\]

### Physical row-imbalance consequence

With the original eight main scales all 1, perturb only the first main column's two row weights by imbalance \(h_1\). Its exact centered parameters are \(t_1^{\rm even}=1-h_1^2\), central contribution \(1+2h_1^2-3h_1^4\), and odd coefficient \(K_1=-2h_1(1-h_1^2)\). The coefficient of \(h_1^2\) in the sharp lift margin is
\[
 P_m=2eC+8+x+2eCg+4Q_m.
\]
It is **strictly positive at both bases**: at the balanced base
\[
 0.9789221983<P_m<0.9789221985;
\]
at the central base \(P_m=143509198262/132018902355>0\). Thus a sufficiently small nonzero main-column row imbalance with the rare column at the old balanced boundary \(d=d_*\) **lifts**, opposite to the rare-row-imbalance result. More precisely the sharp balanced rare-scale shift is \(d=d_*-P_m h_1^2/L_\tau+o(h_1^2)\), lift above and separator below in the strict leading-gap sense. In the central-augmented isolated-axis model the sharp central-mass shift is
\[
 \lambda=32/225-\frac{71754599131}{1980283535325}h_1^2+o(h_1^2).
\]
These are one-main-row statements, not yet arbitrary simultaneous main biases.

## 1. Dual perturbation and its exact quadratic cost

Let
\[
 G=XV\{(y-v)(ay+bv+cz)+u(dy+fz+hu)\}.
\]
It vanishes at every exposed base atom: on a main/main plane containing leaf 1 it contains \(X(y-y_j)\), and on the rare/main-1 plane with \(u=1\) the second constraint ensures vanishing at \((Z,y)=(P_0,e)\). On the rare singleton \(V=0\). It vanishes identically on faces not containing leaf 1. The first constraint is precisely the unknown multiplier cancellation:
\[
 [G,q_0XV]=(5a-7b-12c+3\tau_0 f+h)/2,\qquad
 [G,4X^3V A_0]=-4c+ef.
\]
Direct factorial pairing also gives \([F_0,4X^3V A]=0\) for **every** quadratic \(A\): by parity only the \(XV\) coefficient could contribute, but the \(z^2y\) coefficient of \(F_0\) is zero. By parity \([G,q_0A]\) only sees the \(XV\) coefficient, so it too vanishes identically under the first constraint.

The square-completion correction on \(u=0\) is
\[
 H_{\rm main}=\tfrac14 y(ay+bv+cz)^2.
\]
Indeed on main/main planes containing leaf 1, \(F_0=X^2(y-y_j)^2\) and \(G=X(y-y_j)V(ay+by_j+cz)\). Their correction is an exact square. On the rare/main-1 face the ratio polynomial multiplying \(XV\) is \(ay^2+czy+dy+fz+h\), whose gradient at \((P_0,e)\) is \(w\). The completion cost there is
\[
 H_p=P_0 e\, w^TH^{-1}w/4.
\]
At the rare singleton, normalize \(u=1\) and use ordinary coordinate \(V\) and center energy \(Z\). The base positive quadratic part is \(C(Z-\beta)^2+e(P_0-\beta)V^2\); the linear perturbation is \(\pm\sqrt{\beta}(f\beta+h)V\). Its completion cost is
\[
 H_r=\beta(f\beta+h)^2/[4e(P_0-\beta)].
\]
At the pure main-1 axis the completion cost is \(a^2/4\), supplied by \(H_{\rm main}\); at the pure center it is zero, since \(G=O(V^3)\) in a main-only face. Use the homogeneous sextic
\[
 H_G=H_{\rm main}+H_r u^3+
 u^2\left[\frac{H_p-H_r-e(ae+cP_0)^2/4}{e}y-\frac{H_r}{e}v\right].
\]
The subtraction on \(v\) is important: it gives zero correction at all seven other rare/main pair zeros, while retaining \(H_r\) at the rare singleton. Evaluating the exact base moment representation gives
\[
 [H_G,q_0A_0]=
 \tfrac14\{(8-x)a^2+7[(a+b)^2+4c(a+b)+U_0c^2]\}
 +H_p/e+(\rho/e)H_r .
\]
Thus \(J=[G,4X^3VA_0]+[H_G,q_0A_0]\) exactly.

For any fixed \(\eta>0\), \(F_t=F_0+tG+t^2(H_G+\eta(z+s+u)^3)\) is nonnegative on the two-leaf union for all sufficiently small \(|t|\). On \(u=0\) this follows by the exact square. On the rare/main-1 face at its two interior sign zeros the PD Taylor matrix is \(H\) and the correction equals the completion cost \(H_p\). At the rare singleton it equals \(H_r\) for the two-variable quadratic just described. On the pure main axis the positive quadratic leading part is \(z+(Cg^2-P_0)u\); the linear perturbation is \(aXV\) and the correction \(a^2/4\) completes its square. At the pure center in the chart \(X=1\), \(F_0\ge V^4+(1-o(1))Cu\) on the rare/main-1 face and \(G=O(|V|^3+|V|u)\). The negative term of order \(|t||V|^3\) is absorbed by a fraction of \(V^4\) plus \(O(t^4)\), and the \(u\) term by the strictly positive \(Cu\); the \(t^2\) radial margin controls the residual. On other rare/main faces \(G=0\), the correction is nonnegative at the base zeros, and the strict radial margin and base positivity give the same conclusion by continuity. Away from the zeros, compactness of the normalized face gives positivity. This proves face positivity even at the singular crossings of the main-pair zero set.

Suppose PSD lifts existed for a sequence with \(\mathcal D<0\). Normalize multipliers to converge to \(A_0\) by the earlier unaveraged uniqueness and compactness argument. Their representing atoms lie on the two-leaf union. The constant and linear apolar terms vanish identically, not just asymptotically. Hence
\[
 [F_t,q(t)A_t]/t^2\to [F_0,R A_0]+J+\eta[(z+s+u)^3,q_0A_0].
\]
Take the minimizing \(G\) and sufficiently small fixed \(\eta\). The limit is negative, contradiction. Compact strict separation of the sixth-power cone from trace-one PSD multiples and radial addition give the PD/ND certificate.

## 2. A rich exposed base measure

For the matching lift we use a moment-map proof. The crucial point is to avoid using a base measure with only the minimum number of nodes at degenerate crossings.

The exact base measure of the scale-curvature theorem can be changed as follows, without changing its target \(q_0 A_0\). On each main/main pair choose at least five distinct positive center energies \(Z_\ell\) arbitrarily close to \(U_0/2\), on both sides. Take positive weights with \(\sum m_\ell Z_\ell=2,\ \sum m_\ell Z_\ell^2=U_0\): choose a positive probability distribution on these energies with mean \(U_0/2\), then divide its probabilities times 2 by \(Z_\ell\). Set both leaf energies equal to 1. The total high mass tends to \(4/U_0<1\), center cube tends to \(U_0^2/2\) per pair. For the residual low mass choose at least five unequal positive leaf ratios arbitrarily close to 1, with swapped-coordinate nodes and center zero. The two mixed leaf moments are equal by swap averaging, and both can be scaled to the residual \(1-\sum m_\ell\). Pure leaf cube costs tend to the old ones. Main singleton masses and pure center reserve thus remain positive by continuity from \(8-x\) and \(M_0\). Keep the rare/main pair and rare singleton atoms unchanged. Include all sign variants, with permutation symmetry of the main leaves. At every node allow coordinate movement within its chosen face (center and at most two leaves), and independent small weight changes. Assign the rare singleton nodes to the rare/main-1 face, and the pure center nodes to the center/main-1 face. These assignments keep base atoms unchanged while allowing the needed derivatives in the biased main direction.

We use the finite-dimensional sextic space modulo the polynomials vanishing on the two-leaf union. Equivalently retain only monomials supported on at most two leaves (the center is not counted). The apolar pairing is nondegenerate there. Work in its invariant subspace under all other main sign flips, rare sign flip, simultaneous \(X,V\) sign flip, and permutations of other main leaves. Thus monomials have either all-even parity or odd \(X,V\) parity. Allow multipliers invariant under this group: diagonal terms and the \(XV\) term; these keep \(qA\) in the same supported space. Node variables may be averaged over the group; for any invariant test polynomial, vanishing of the derivative in all representative variables is exactly vanishing of its value and all within-face coordinate derivatives at those base nodes.

## 3. Exact derivative rank

Let \(\mathcal L\) be the derivative at the rich base measure of the moment map minus \(q_0\) times the derivative of the multiplier. Its annihilator is **exactly the one-dimensional space spanned by \(F_0\)**.

Proof first without multiplier variation. A derivative annihilator must vanish at every node (weight derivative) and have zero gradient within its chosen face (coordinate derivative). On a main/main face an even polynomial in the annihilator is a homogeneous cubic in the three energies. Its values on the low nodes with center zero force divisibility by \(z\), since a binary cubic vanishes at more than three ratios. Its values and normal derivative on the high nodes with equal leaf energies force divisibility by \((y_i-y_j)^2\), since the polynomials in the center energy have degree at most three and vanish at at least five distinct values. Thus its restriction is \(c_{ij}z(y_i-y_j)^2\). The shared coefficient of \(zy_i^2\) forces one common \(c_{ij}=c_0\) for all main pairs. The odd part on a main pair containing leaf 1 is \(XV P_2(z,y,y_j)\) for a homogeneous quadratic \(P_2\). Its high values and normal derivatives force divisibility by \((y-y_j)^2\); its low derivative in \(X\) forces divisibility by \(z\). Hence \(P_2=0\). This polynomial-root reasoning is valid at both center signs; even and odd constraints can be separated because the base nodes include sign variants.

On a rare/main face the even restriction must be
\[
 c_0 z y_i^2+u(Az^2+B_i z y_i+Dzu+E_i y_i^2+F_i y_i u+G u^2),
\]
with \(A,D,G\) independent of \(i\). Vanishing and center derivative at the rare singleton give \(D=-2A\beta,\ G=A\beta^2\). At the rare/main zero with \(u=1\), the three conditions (value, \(Z\)-derivative, leaf-energy derivative) uniquely give
\[
 B_i=-2Ag-c_0 e,\quad E_i=Ag^2-c_0P_0,\quad F_i=2A\beta g+c_0P_0e .
\]
Therefore the restriction is \(c_0(z-P_0)y_i(y_i-eu)+A u(z-g y_i-\beta u)^2\) with the first term understood homogeneously as \(\,c_0(z-P_0 u)y_i(y_i-eu)\). The odd restriction on the rare/main-1 face must be \(XV u(d y+fz+hu)\), since it vanished on \(u=0\). At the interior rare/main zero, value and the two independent derivatives force all three coefficients zero. These computations identify the measure-derivative annihilator as the span of \(F_0\) and \(F_1=u(z-gs-\beta u)^2\). In particular no undetected polynomial in the quotient is supported only away from these faces.

Finally \([F_1,q_0z]=6\tau_0-2\beta=-8/C\ne0\), whereas \([F_0,q_0A]=0\) for every quadratic \(A\). Allowing the central diagonal multiplier derivative kills the second annihilator. This proves the claimed exact rank.

## 4. Minimum second-order cost by finite-dimensional quadratic duality

The rank statement alone supplies exact first-order perturbations. We now show that the minimum possible second-order \(F_0\) cost is \(-Q_m\).

Denote collectively by \(\xi\) all node velocities, weight velocities and multiplier velocities. At the base each \(F_0\) value and all within-face first derivatives are zero. The second-order cost is therefore the positive semidefinite quadratic
\[
 \mathcal C(\xi)=\sum_\ell m_\ell\,\tfrac12 v_\ell^T D^2 F_0(p_\ell)v_\ell
\]
where \(v_\ell\) is the within-face velocity at the node \(p_\ell\), including any group averages. The constraint is \(\mathcal L\xi=4X^3V A_0\). It is feasible by the rank statement and \([F_0,4X^3VA_0]=0\). A minimum of a PSD quadratic on a nonempty affine subspace in finite dimensions is attained: write the quadratic as squared norm of a linear map, and project zero onto the resulting closed affine image.

We give the dual characterization explicitly. At a minimizer the derivative of the quadratic vanishes on the kernel of \(\mathcal L\), so by linear algebra it is minus the pullback of a linear functional \(G\) on the moment space. Then the unconstrained quadratic \(\mathcal C+[G,\mathcal L\xi]\) has that minimizer as a global minimizer. Both the cost and constraint are equivariant under the additional sign flip \(V\mapsto -V\) at the base, and the right hand side is odd; averaging with the negative of this symmetry gives an odd minimizer and odd \(G\), without increasing cost. Thus it suffices to characterize odd \(G\) invariant under permutations of the other main leaves.

For \(\mathcal C+[G,\mathcal L\xi]\) to be bounded below, weight variations require \(G\) to vanish at the base nodes, and multiplier variations require \([G,q_0XV]=0\). On a high main/main pair containing leaf 1, vanishing on the five distinct center energies forces the homogeneous quadratic multiplying \(XV\) to be divisible by \(y-y_j\). Therefore its full form on that face is \((y-y_j)(ay+by_j+cz)\). Odd \(G\) on other main pairs is zero by parity. On the rare/main-1 face its extra terms are \(u(dy+fz+hu)\), with the interior-zero value condition exactly the second constraint of the theorem. This gives precisely the displayed six-variable family. Conversely every such \(G\) has bounded linear derivative on the quadratic-cost quotient: on high main pairs and unequal low main pairs the normal variable \(X(y-y_j)\) has nonzero derivative, and \(G\) is this normal times a smooth factor. On main singletons the corresponding variable is \(Xy\). On the rare/main interior and rare singleton the normal Hessians and gradients are those in section 1. At the pure center the derivative of \(G\) vanishes (and Hessian cost is zero along the main direction). Thus every linear term is in the range of its cost Hessian.

Minimizing over independent node velocities completes these squares exactly, giving
\[
 \inf_\xi\{\mathcal C(\xi)+[G,\mathcal L\xi]\}=-[H_G,q_0A_0].
\]
The chosen rich nodes guarantee the squares are attainable: high nodes have \(X\ne0\), low nodes have unequal leaf ratios, the main singleton has nonzero main coordinate, rare/main nodes are interior, and the rare singleton has permission to move in the biased leaf. The correction polynomial of section 1 evaluates to the respective costs at every base node; its pairing is independent of the particular rich base representation. At any first-order feasible \(\xi\) this yields \(\mathcal C(\xi)\ge -J(G)\). At the minimizing \(\xi\), its Lagrange multiplier \(G\) attains equality by the elementary stationarity argument. Hence
\[
 \min_{\mathcal L\xi=4X^3VA_0}\mathcal C(\xi)=-\min_G J(G)=-Q_m.
\]
This is a finite-dimensional exact matching argument, not an inference from dual feasibility alone.

## 5. From a strictly positive margin to exact positive moments

Suppose \(E=[F_0,R A_0]>-Q_m\). Duplicate a rich high-node orbit into two copies with half the weight, so opposite within-face velocities at the copies yield a kernel vector of \(\mathcal L\) of strictly positive quadratic cost. The minimum cost is unchanged (averaging two velocities cannot increase the convex cost). At a minimum, the cost cross term with every kernel vector vanishes by stationarity. Adding a suitable multiple of this duplicated-node kernel vector raises the cost exactly to \(E\), with nonzero derivative in that kernel direction.

Here is the exact local lifting step, including the otherwise potentially problematic second-order condition. Parameterize every node by \(p_\ell+t v_\ell\) in its allowed face, every weight by \(m_\ell+t w_\ell\), and \(A=A_0+t A'\), using the collective variable \(\xi\). Let \(P\) denote any linear projection of the invariant moment space onto the hyperplane \([F_0,\cdot]=0\) along a transverse vector. Form the equations
\[
 P(\text{moment map}-q(t)A)/t=0,\qquad
 [F_0,\text{moment map}-q(t)A]/t^2=0.
\]
They extend smoothly (indeed analytically) to \(t=0\) when the second-order coefficient \(R'\) in \(q=q_0+t q_1+t^2R'\) is treated as an independent bounded parameter. The first numerator vanishes at zero and the second has vanishing constant and linear terms identically. Because \([F_0,q_0A']=0\) and \([F_0,q_1A']=0\), the limiting equations are exactly
\[
 \mathcal L\xi=q_1 A_0,\qquad \mathcal C(\xi)=E.
\]
At the just-constructed solution their derivative with respect to \(\xi\) is surjective: \(\mathcal L\) is onto the hyperplane, and the cost derivative is nonzero on its kernel. The finite-dimensional implicit-function theorem (restrict to a complementary set of variables giving a square invertible derivative) solves the full scaled equations for sufficiently small \(t\) and \(R'\) near \(R\). All base weights were strictly positive, and \(A_0\) is PD; these strict properties persist. The node motions stay in their faces by construction. The resulting moments match **exactly** \(q(t)A\), not only through second order. This also handles the \(o(t^2)\) perturbation by taking \(R'\to R\) and shows local uniformity on compact parameter sets with strict margin. This completes the lift proof and the sharp criterion.

## 6. Exact algebraic evaluation and physical conversion

Write \(r=\tau_0/e,\ p=1+r,\ B=\beta/e,\ \bar C=eC\), and \(\widetilde H=eH\). Set \(f=eF,\ h=xH_b,\ d=eD_b\). The two constraints eliminate \(H_b=(-5a+7b+12c-3xrF)/x,\ D_b=-a-cp-Fp-H_b\). The remaining cost has the exact rationalized expression
\[
\begin{split}
J={}&-4c+xF+
 \tfrac14[(8-x)a^2+7((a+b)^2+4c(a+b)+U_0c^2)]\\
 &+\tfrac{x^2p}{4}(c+F,a-pF-H_b)\widetilde H^{-1}(c+F,a-pF-H_b)^T\\
 &+\frac{\rho B x}{4(p-B)}(BF+H_b)^2 .
\end{split}
\]
The quadratic part is PD: its first two nonnegative terms can vanish only if \(a=b=c=0\) by \(8-x>0,U_0>4\), then the rare pair term forces \(F=0\). Thus the minimum is uniquely the linear stationary solution, equivalently \(-\ell^T M^{-1}\ell/4\) where \(M\) is its symmetric quadratic matrix and \(\ell=(0,0,-4,x)^T\). The accompanying Fraction interval certificate computes the balanced value and strict sign enclosure and the exact central rational coefficient. The central optimum \((a,b,c,F)\) is
\[
 (-19615362525,\ 10252155045,\ 9525860325)/(35205040628)
 \quad\text{in its first three entries},\qquad
 F=-3888450859275/70410081256 .
\]
The accompanying Lean core checks seven rational declarations: rare-face derivative annihilator elimination, nonzero multiplier pairing, constraint elimination, exact central stationary equations, minimum, physical sign coefficient and central shift. Lean 4.36.0-rc2 PASS with standard-only axioms. The analytic rank, quadratic-duality, implicit-function and positivity arguments are given above; not claimed end-to-end formalized.

For the physical first-main-row bias, centering gives \(q=q_0+4K_1X^3V+h_1^2(2z^2-6zy)+O(h_1^4)\), \(K_1^2=4h_1^2+O(h_1^4)\). Direct pairings are \([F_0,z^2A_0]=eC\), \([F_0,6zyA_0]=-2eCg-x-8\). The slope in rare-scale \(d\) at the balanced base is \(L_\tau\), in central \(\lambda\) at the isolated-axis base \(eC=30\). This gives \(P_m\) and the claimed signed leading thresholds exactly.

**Remaining frontier:** arbitrary simultaneous main row biases. A single rare singleton mass can move into only one main/rare face at a time; when several main biases are present one must optimize splitting this mass between faces rather than assume independent scalar curvatures add. The derivative-rank and scaled IFT method above is a possible route. Higher-order equality, full finite-weight diagram, and unrestricted dimensions six/seven remain open. No original count change.