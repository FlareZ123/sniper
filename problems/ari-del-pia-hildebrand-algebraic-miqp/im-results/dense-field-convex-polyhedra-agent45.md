# Dense common-field encoding, algebraic linear constraints, convex MIQP, and the Pell obstruction

**Agent 45, 2026-12-14.** Companion author-level theorems to [the affirmative Q10.6 manuscript](short-mixed-witness-agent45.md), originally addressing Ari–Del Pia–Hildebrand, arXiv:2612.15838v1, Question 10.6. Independent review requested. No new original-problem count.

## Statements

The exact input model throughout is a common real number field \(K=\mathbb Q(\alpha)\), its **densely encoded** irreducible integer polynomial and rational real-root isolator, and field elements encoded as rational power-basis coordinates. The degree, all variable dimensions, and all linear row counts may be part of the input. "Short" means polynomial total binary length in that full input; "bounded" means magnitude at most \(2^{\mathrm{poly}(L)}\), where \(L\) is the input length.

1. **Variable-degree Q10.6.** The short mixed-integer weak/strict quadratic-threshold witness theorem of the main manuscript (arbitrary indefinite quadratic, rational linear constraints) holds uniformly for variable common-field degree in this dense input model.
2. **Algebraic linear feasibility and bounded quadratic blocks.** Let \(P\subseteq\mathbb R^{k+m}\) be any polyhedron with coefficients in this common field, some coordinates integral. Let \(w=W x+w_0\) be a short affine map whose values on \(P\) are bounded (one may instead explicitly add a short box on \(w\)). For a short quadratic \(q(w)\), arbitrary Hessian, if \(x\in P\) with the required integer coordinates satisfies \(q(w)\le0\), it has a short same-field witness. The strict version holds too. In particular unrestricted algebraic mixed-integer **linear feasibility** has short witnesses, including strict linear inequalities after introducing a bounded common slack.
3. **Convex MIQP over an algebraic polyhedron.** For any such \(P\), if a short quadratic \(f(x)=x^\top Hx+2l^\top x+c\) with \(H\succeq0\) has a mixed-integer feasible point at weak or strict threshold zero, then it has a short same-field feasible point. This does not require bounded \(P\), a bounded-below objective, rational recession rays, or rational linear coefficients. All dimensions and the densely specified common-field degree may vary. Consequently the decision problems in 1–3 are in NP, and the unrestricted classes are NP-hard already on rational instances.
4. **Sharp obstruction to the indefinite algebraic-polyhedron extension.** With the single fixed field \(\mathbb Q(\sqrt2)\), two integer variables, a rational indefinite quadratic, and one irrational linear inequality (plus positivity), there are feasible instances of length \(O(k)\) whose smallest explicit feasible integers require \(\Omega(2^k)\) bits. Both weak and strict quadratic thresholds admit this obstruction. This rules out a general polynomial-bit ordinary-coordinate certificate theorem in that larger class, **not** NP membership via possible compressed certificates.

These results rely on the exact common-field encoding, not arbitrary independently encoded algebraic coefficients whose joint compositum can have exponentially large degree.

## 1. Uniform height arithmetic when the common degree varies

This fills in the only fixed-degree bookkeeping assumption in Fact 1 of the main manuscript. Let \(d=[K:\mathbb Q]\le L\), by the dense polynomial encoding. Write the integer minimal polynomial \(g(X)=a_d X^d+\cdots+a_0\), and set \(\beta=a_d\alpha\). Then \(a_d^{d-1}g(Y/a_d)\) is a monic integer polynomial for the algebraic integer \(\beta\); its coefficients have polynomial bit length. Converting between the power bases of \(\alpha\) and \(\beta\) only introduces powers of the short integer \(a_d\) of exponent less than \(d\), hence polynomial height.

Here are explicit uniform arithmetic estimates.

* For a polynomially sized collection of short elements, take the product of their rational coordinate denominators as a common denominator. Its bit length is polynomial, since the total number of coordinates is polynomial. The resulting integer polynomials in \(\beta\) have degree less than \(d\) and short coefficients.
* A product of \(t=\mathrm{poly}(L)\) such polynomials, before reduction, has degree at most \(t(d-1)\) and log coefficient 1-norm bounded by the sum of the log coefficient 1-norms. Reduction modulo the monic minimal polynomial of \(\beta\) uses at most \(td\) leading-term eliminations, each increasing the log 1-norm by at most the log of one plus the coefficient 1-norm of that monic polynomial. Thus even a polynomially long product has polynomial bit height. A determinant of a polynomial-size matrix is a sum of at most \(n!\) such products, with log \(n!\le n\log n\), and a common denominator of polynomial bit length; its height is polynomial.
* Inversion of one nonzero field element is a rational linear system on its \(d\times d\) multiplication matrix in the power basis. The matrix entries and its minors have polynomial height, so Cramer's rule gives a short inverse. Linear-system particular solutions, maximal independent row or column selections, and nullspace bases over \(K\) follow by field minors and ratios. Standard fraction-free rational linear algebra, or Gaussian elimination with intermediate entries expressed as ratios of minors, computes these in polynomial time; no Leibniz enumeration is required for computation.
* Cauchy's root bound on the monic polynomial gives bounded absolute values for all conjugates of \(\beta\). For a nonzero short field element \(u\), clearing its short rational denominator makes \(v=Mu\) a nonzero algebraic integer. Every conjugate of \(v\) has bounded magnitude by evaluating its short polynomial at the bounded conjugates of \(\beta\). The nonzero integer field norm gives
\[
 |u|\ge \frac1{|M|\prod_{\sigma\ne \sigma_0}|\sigma(v)|}\ge2^{-\mathrm{poly}(L)}.
\]
There are at most \(L\) factors in the product. This is the uniform algebraic separation bound used in the main manuscript.
* Exact zero is detected by the unique reduced power-basis coordinates. For a nonzero element, refine the supplied isolating interval of the primitive real root by rational bisection and exact signs of its minimal polynomial. An isolating interval for a simple root has opposite endpoint signs (rational roots are handled directly); all evaluations have polynomial size at polynomial precision. A derivative bound on the element's representing polynomial over the Cauchy root box, together with the separation just proved, gives polynomial precision sufficient to determine its sign. Thus exact comparisons, including equality, are polynomial time.

All other uses of the field degree in the main manuscript are dimension counts or power-basis expansions of polynomially many equations. Expanding one field equation in \(d\) rational coordinates is now still polynomial. There are only a fixed number of height transformations in its Sections 2–7: in particular negative-curvature freezing uses original principal submatrices and one uniform bound, and the compact image lemma is invoked at most once in the weak zero case. Its first-gap factor \(R_0^s\), determinant bounds, and Minkowski covering factor \(d_{\mathrm{lat}}^{O(d_{\mathrm{lat}})}\) have polynomial bit lengths. The proof therefore establishes statement 1 with a polynomial independent of the field degree, charged to the dense input.

We will use the same height conventions, rational integral kernel bases, short rational integral affine solutions, and short quadratic minima on compact algebraic polytopes from Section 1 of the main manuscript. The remainder below needs only these elementary facts and its Section 2 lattice approximation mechanism, not the indefinite quadratic reduction of Sections 4–7.

## 2. Unrestricted shifted lattice approximation

Let \(A=[I_r\ B]\) be a short full-row-rank quotient matrix with \(d=r+s\) columns, over \(K\). Put \(U=\ker A\), and define the exact character lattice
\[
 \mathcal M=\{p\in\mathbb Z^r:B^\top p\in\mathbb Z^s\}.
\]
It has a short integer basis \(p_1,\ldots,p_\ell\) by expanding \(B^\top p=q\) in the common field basis and using a short integral kernel basis of the resulting rational system. For any actual integer \(t^{\rm old}\), the levels \(k_i=p_i^\top A t^{\rm old}\) are integers.

**Shifted approximation lemma.** Suppose a bounded target \(a\in\mathbb R^r\) has these character levels, and the levels are realized by an integer vector (as above). For any tolerance \(\delta>0\) of polynomial logarithmic size, there exists a bounded constant \(C_\delta\), independent of the center \(v\in U\), such that for every \(v\in U\) there is an integer \(t\) with
\[
 \|At-a\|\le\delta,\quad p_i^\top At=k_i,\quad
 \|t-v\|\le C_\delta .
\]
No sign restriction on the integer coordinates is imposed. If the center is bounded, the resulting \(t\) is short.

Proof: Section 2 of the main manuscript already proves the quantitative part, before its final positivity step. For explicitness, take a short integral solution \(t_0\) to \(p_i^\top A t_0=k_i\), possible since these are short integer rows and the right-hand sides are bounded. Set \(a_0=a-At_0\). For short dyadic \(\epsilon>0\), use the lattice
\[
 \Lambda_\epsilon=\{(u+Bq,\epsilon q):u\in\mathbb Z^r,q\in\mathbb Z^s\}.
\]
Its dual is \(\{(p,\epsilon^{-1}(q'-B^\top p)):p,q'\text{ integral}\}\). Let \(W\) be the span of \((p_i,0)\). The dual intersection with \(W\) is the primitive subgroup \(\mathcal M\times\{0\}\); the dual of \(\Lambda_\epsilon\cap W^\perp\) is the projection of \(\Lambda_\epsilon^*\) onto \(W^\perp\). As proved there, every nonzero vector in this projected dual can be forced to have length above a prescribed bounded \(R\): a short projected vector can be reduced modulo the centered parallelepiped of the \(p_i\), yielding bounded integers \(p,q'\), and a nonzero coordinate of \(q'-B^\top p\) is separated by Section 1. Taking \(\epsilon\) smaller than that uniform separation divided by \(R\) is a contradiction. Minkowski's second theorem then gives covering radius at most \(d^{1+d/2}/(2R)\), so choose \(R\) to make it at most \(\delta\).

For an arbitrary center \(v=(v_I,v_Q)\in U\), the point \((a_0,\epsilon v_Q)\) is in \(W^\perp\). Its nearby lattice point gives
\[
 \|q-v_Q\|\le\delta/\epsilon,\qquad
 \|u-v_I-a_0\|\le\delta+\|B\|\delta/\epsilon,
\]
because \(v_I=-Bv_Q\). Take \(t=t_0+(u,q)\). Its approximation error and exact characters are as asserted, and the coordinate error bound depends on \(a_0,t_0,\delta,\epsilon,B\), not on \(v\). This proves the lemma. If \(r=0\), round the coordinates of \(v\); if \(s=0\), the characters fix the integer image exactly, and \(v=0\). These cases need no transference.

## 3. Rationalize the affine hull only once

Let \(P\) be a short algebraic polyhedron in coordinates \((z,y)\), where \(z\in\mathbb Z^k\) and \(y\) is real. Fix an existential feasible mixed-integer point \(x^{\rm old}\) (possibly enormous), and take its minimal face \(F\) of \(P\), so \(x^{\rm old}\in\operatorname{relint}F\). A maximal independent subset of active rows at this point describes \(\operatorname{aff}F\), with short coefficients. The projection of this affine hull onto \(z\)-space is an affine subspace \(V\) with short equations over \(K\), by linear elimination.

For integer \(z\), expanding each equation of \(V\) in the common field basis gives rational linear equations equivalent to the original equations **on integral vectors**. Let \(V_{\mathbb Q}\) denote their real solution set. It is contained in \(V\), contains \(z^{\rm old}\), and contains every integral point of \(V\). Find a short integral particular solution \(z_0\) of this rational system, and a short integer basis matrix \(J\) of its homogeneous integral kernel. (Existence and the height estimates are the rational polyhedral and Hermite-basis facts in the main manuscript.) Every integral point of \(V_{\mathbb Q}\) is uniquely \(z=z_0+Jt\), \(t\in\mathbb Z^d\), and real \(t\) parameterizes all of \(V_{\mathbb Q}\).

Substitute this expression and denote the transformed face by \(F'\) in coordinates \((t,y)\). It is still described by the original short rows plus at most the dimension many affine face equations and the short affine substitution. The old point is in \(\operatorname{relint}F'\): an open neighborhood relative to \(\operatorname{aff}F\) around the old point lies in \(F\), and remains a relative neighborhood after intersection with \(z\in V_{\mathbb Q}\). In particular \(\operatorname{aff}F'\) is the preimage of \(\operatorname{aff}F\) under the substitution. Its projection onto \(t\)-space is **all of \(\mathbb R^d\)**, since \(V_{\mathbb Q}\subseteq V\). This is why only one rationalization is needed; no iteration of field/rational affine elimination is involved.

All subsequent work may take place in \(F'\) with unrestricted integer \(t\). If \(d=0\) the integer coordinates are already short and fixed; the argument below includes this case with empty quotient spaces.

## 4. Compact base and a quantitative lifting lemma

Write \(K_0=\operatorname{rec}F'\). There is a compact polytope \(B_0\subset F'\) such that \(F'=B_0+K_0\), with uniformly short vertices of \(B_0\) and uniformly short generators of \(K_0\), even if \(F'\) has lineality. Indeed intersect \(F'\) with all closed sign orthants, obtaining finitely many pointed polyhedra. Each nonempty piece has uniformly short vertices and recession rays by maximal independent tight row systems and Minkowski–Weyl. The convex hull of all those vertices is \(B_0\). Every point is in its orthant piece and so in \(B_0+K_0\); the reverse containment holds since \(B_0\subseteq F'\). Similarly generate \(K_0\) by the rays of its pointed sign-orthant pieces. These finite lists may be exponential, but every entry is uniformly short, and any chosen convex or conic representation needs at most the dimension plus one vertices or the dimension many rays.

Let \(U\) be the linear span of the projection of \(K_0\) onto \(t\)-space. Select short recession directions \(r_1,\ldots,r_j\in K_0\) whose integer-coordinate projections \(u_i=(r_i)_t\) form a basis of \(U\); at most \(d\) are needed. Choose a full-row-rank short quotient matrix \(A\) with kernel \(U\), normalized by an invertible column block to \(A=[I\ B]\). Define its exact characters as in Section 2. Set \(v=\sum_i r_i\).

We allow a short affine output \(w=w(x)\) that is bounded on \(F'\); equivalently for the argument its linear part vanishes on \(K_0\). In the bounded-block theorem this is the block appearing in the objective; for plain linear feasibility take the output space to have dimension zero. Then
\[
 C=\{(At,w(x)):x=(t,y)\in F'\}
\]
is the image of \(B_0\) alone, a compact polytope with uniformly short vertices and facet/affine-hull equations (main manuscript, Fact 2). Every \((a,w)\in C\) has a bounded lift \(x_B\in B_0\). If \((a,w)\) is short, it has a **short** such lift: choose a convex representation in projected short vertices by Carathéodory, then solve the nonempty compact polytope of convex coefficients for a short vertex and use the original vertices.

The projection of \(\operatorname{aff}C\) onto \(a\)-space is full, since \(\operatorname{aff}F'\) projects onto all \(t\) and \(A\) has full row rank. The old point projects to a point \((a^{\rm old},w^{\rm old})\in\operatorname{relint}C\): a relative neighborhood in \(F'\) maps to a relative neighborhood in its affine image. Its character levels \(k_i=p_i^\top a^{\rm old}\) are bounded integers, because \(a^{\rm old}\) is bounded. Let
\[
 E=\{a:p_i^\top a=k_i\ \forall i\},\qquad D=C\cap(E\times\mathbb R^{\dim w}).
\]
Since the slice contains the old relative-interior point,
\[
 \operatorname{aff}D=\operatorname{aff}C\cap(E\times\mathbb R^{\dim w}),
\]
and its projection onto \(a\)-space is exactly \(E\). All this data is short. The slice \(D\) is a nonempty compact algebraic polytope.

**Quantitative lifting lemma.** For any short \((a_*,w_*)\in\operatorname{relint}D\) and any separated tolerance \(\rho>0\), one can find a short mixed-integer point \(x\in F'\) with \(\|w(x)-w_*\|\le\rho\). Moreover if any specified short recession direction \(r\in K_0\) is given, one can arrange
\[
 x=x_{\rm bd}+\tau r
\]
for any bounded nonnegative integer \(\tau\), where \(x_{\rm bd}\in F'\) is bounded by a bound **independent of \(\tau\)**. In the latter assertion \(x_{\rm bd}\) need not itself have integral \(t\), but \(x\) does; both are short.

Proof. Choose a short linear right inverse from the direction space of \(E\) into the direction space of \(\operatorname{aff}D\) for the \(a\)-projection, possible by the surjectivity just proved. Write it as \(h\mapsto(h,Lh)\). Choose a separated \(\delta>0\) so small that every \(a'\in E\) with \(\|a'-a_*\|\le\delta\) gives
\[
 (a',w_*+L(a'-a_*))\in D,\quad \|L(a'-a_*)\|\le\rho.
\]
Such a short tolerance exists because \((a_*,w_*)\) is short and relatively interior: for a uniformly short facet description of \(D\), every nonzero slack there is separated by Section 1, and all facet norms and the norm of the right inverse are bounded. The number of facets is irrelevant. If the slice is zero-dimensional, there are no allowed nonzero perturbations.

Now apply Section 2's shifted approximation lemma to target \(a_*\) with center
\[
 \tau r_t+M v_t\in U,
\]
where \(M\) is a sufficiently large bounded positive integer chosen below; if no \(r\) is specified take \(\tau=0\). Obtain integral \(t\), image \(a'=At\in E\), \(\|a'-a_*\|\le\delta\), and
\[
 \|t-\tau r_t-Mv_t\|\le C_\delta
\]
independent of \(\tau,M\). Put \(w'=w_*+L(a'-a_*)\), short, and choose a short bounded lift \(x_B=(t_B,y_B)\in B_0\) of \((a',w')\). The difference
\[
 e=t-t_B-\tau r_t-Mv_t
\]
is in \(U\) and its norm is at most \(C_\delta+\sup_{B_0}\|t_B\|\). Write \(e=\sum_i\lambda_i u_i\) in the chosen projected basis. The inverse coordinate map is short by field linear algebra, so every \(\lambda_i\) is bounded by a uniform bound independent of \(\tau,M\). They are short because all the vectors in this equation are short. Choose \(M\) larger than that uniform bound (this choice depends only on the short base and approximation data, not on the yet-unselected \(t,x_B\)). Then
\[
 x=x_B+\tau r+\sum_i(M+\lambda_i)r_i \in B_0+K_0=F'.
\]
Its integer coordinates are exactly \(t\), all its coordinates are short, and its bounded output is \(w'\), since the recession directions do not change the output. The expression without \(\tau r\) is \(x_{\rm bd}\) with a uniform magnitude bound independent of \(\tau\). If \(U=0\), the sum is empty and the exact characters force \(t=t_B\); if the quotient rank is zero, use direct rounding in Section 2. QED.

In particular, choose no output and take a short relative-interior point of \(D\). Such a point exists by averaging a maximal affinely independent subset of its short vertices (the interior of their full-relative-dimensional simplex lies in the relative interior). The lifting lemma gives a short mixed-integer feasible point. This independently proves **algebraic mixed-integer linear feasibility is in NP** via the lattice mechanism. Alternatively statement 1 immediately gives it by introducing nonnegative continuous slacks for the algebraic inequalities and requiring the sum of squared algebraic affine residuals to be at most zero on a rational orthant. The direct lifting proof is useful for the next exact-boundary argument.

## 5. Bounded quadratic block, including exact threshold zero

Suppose \(w\) is bounded on \(P\) and the original actual point has \(q(w)\le0\), arbitrary quadratic \(q\). Apply Sections 3–4 to its minimal face. Minimize \(q(w)\) over the compact polytope \(D\) of \((a,w)\). There is a short minimizer and short minimum \(\eta\) by the stationary-face argument of the main manuscript, Fact 3: on the affine hull of the minimizer's minimal face, the stationary equations are linear; a quadratic is constant on their common affine solution set. Intersect with that face and take a short vertex. The original feasible projection belongs to \(D\), so \(\eta\le0\).

* If \(\eta<0\), it is separated. Take a short relative-interior point of \(D\) as in Section 4, and form a convex combination with the short minimizing point, with a sufficiently small short positive dyadic coefficient on the relative-interior point. The result \((a_*,w_*)\) is short and relatively interior with \(q(w_*)<0\), since the negative gap is separated and the gradient bounded on \(D\). Choose a short dyadic tolerance \(\rho\) retaining negativity. Section 4 yields a short feasible point with \(q(w)<0\).
* If \(\eta=0\), the old projection \(s^{\rm old}=(a^{\rm old},w^{\rm old})\) is a real minimizer of \(q\) on \(D\). Let \(G\) be its minimal face of \(D\), and let \(L_G\) be the direction space of \(\operatorname{aff}G\). Impose the short algebraic linear equations
\[
 s\in\operatorname{aff}G,\quad \nabla_s q(w)\perp L_G,\quad s=(At,w(x)).
\]
The old point satisfies them. On the common affine solution set the quadratic is identically zero: for two stationary points separated by \(d\in L_G\), both endpoint gradients dot \(d\) vanish, hence \(d^\top\nabla^2q\,d=0\), and the quadratic difference is zero. Consequently these equations, together with \(x\in F'\) and \(t\) integral, are a feasible **linear** mixed-integer system over \(K\). Apply the linear feasibility result just established. Its short solution satisfies the exact quadratic threshold zero.

Only a polynomial number of new affine and stationary equations is needed in the exact case, chosen from maximal independent active rows and a short nullspace basis. We do not pass an exponentially long facet list of \(D\) into a size estimate. The original \(F'\) still uses the original polynomial row count plus a short affine face system. For the strict variant the old feasible value is negative, so only the first case occurs. This proves statement 2. As a further immediate corollary, a feasible finite collection of strict linear inequalities can be handled by introducing \(0\le\eta\le1\), requiring each strict slack to be at least \(\eta\), and imposing the strict bounded linear objective \(-\eta<0\). Other weak inequalities remain as given.

## 6. General convex quadratic, no boundedness hypothesis

Take the actual feasible mixed-integer point of \(f(x)\le0\) on \(P\) and rationalize its face as in Section 3. After the affine substitution the quadratic is still convex; rename its transformed variables \(x\) and coefficients \(H,l,c\). Let \(K_0=\operatorname{rec}F'\) and \(B_0\) be as in Section 4.

**Case A: a negative-slope zero-curvature recession direction.** Suppose there is \(r\in K_0\) with \(Hr=0\) and \(l^\top r<0\). Scaling gives a solution of \(r\in K_0,Hr=0,l^\top r=-1\); a short such solution follows by intersecting that feasible algebraic linear system with a sign orthant and taking a short vertex of the pointed polyhedron. Use Section 4 with no bounded output, a short relative-interior quotient target, and this \(r\). The resulting \(x=x_{\rm bd}+\tau r\) has integral coordinates and is feasible in \(F'\), with \(x_{\rm bd}\) bounded independently of \(\tau\). Since \(Hr=0\),
\[
 f(x_{\rm bd}+\tau r)=f(x_{\rm bd})-2\tau.
\]
Choose a short integer \(\tau\) exceeding a uniform bound on \(|f(x_{\rm bd})|\) plus one. The lifting bound was independent of \(\tau\), so there is no circular size choice. This gives a short point with strictly negative objective.

**Case B: no such direction.** Let \(T=H_{I,:}\) for a nonsingular principal block \(H_{II}\) of size \(\operatorname{rank}H\), and \(M=H_{II}^{-1}\); then \(H=T^\top M T\), \(M\) positive definite, and \(\ker H=\ker T\). For rank zero use empty \(T\). The polyhedral cone
\[
 J_0=\{(Tr,l^\top r):r\in K_0\}
\]
is closed and does not contain \((0,-1)\). By separation of a point from a closed convex cone, there is a vector \((a,\gamma)\) nonnegative on \(J_0\) and negative on \((0,-1)\), so \(\gamma>0\). Normalize \(\gamma=1\). The resulting system \(a^\top Tr+l^\top r\ge0\) on the finitely many short generators of \(K_0\) is a feasible linear system over \(K\); a short \(a\) exists by a vertex of its intersection with a sign orthant. This height estimate uses only a dimension-sized active subsystem, not the number of generators.

For any \(x=b+r\in B_0+K_0\),
\[
 l^\top x+a^\top Tx\ge l^\top b+a^\top Tb\ge -C
\]
for a uniform bounded \(C\). Hence for feasible \(f(x)\le0\),
\[
 0\ge f(x)\ge \lambda_{\min}(M)\|Tx\|^2-2\|a\|\|Tx\|-2C+c.
\]
The least eigenvalue is separated by \(1/\|M^{-1}\|\), so \(Tx\) is bounded. The linear value \(l^\top x\) is bounded below by the preceding inequality and above by \(-c/2\), since \(H\succeq0\). For rank zero the same conclusion for \(l^\top x\) holds directly. Thus every feasible point in this face has bounded output
\[
 w=(Tx,l^\top x).
\]
Add a uniform short box on \(w\), which retains the actual feasible point; the objective is the quadratic \(w_1^\top M w_1+2w_2+c\) of this bounded block. Apply Section 5 to obtain a short weak (or strict if the original witness was strict) solution.

This proves statement 3, including arbitrary algebraic linear inequalities and convex quadratics with linear terms not annihilating the Hessian kernel. The field, dimension, exact character level, and relative-face estimates are all uniform; no optimization oracle for integer programs, no assumption of rational recession directions, and no recursion in the ambient dimension is used. NP verification of the short same-field coordinates is the exact sign procedure of Section 1.

## 7. Explicit two-variable Pell barrier for the indefinite extension

For \(k\ge1\) set \(D_k=2^{2k+1}\) and take integer \(x,y\ge1\) with the single algebraic linear condition
\[
 x\ge 2^k\sqrt2\,y.
\]
Impose the rational quadratic inequality \(x^2-D_k y^2-1\le0\). The left difference \(x^2-D_k y^2\) is a nonnegative integer by the linear condition, and is not zero by irrationality of \(\sqrt2\) and \(y>0\). Thus every solution satisfies
\[
 x^2-2z^2=1,\quad z=2^k y>0.
\]
The same conclusion holds for the strict inequality \(x^2-D_k y^2-2<0\). The Hessian is indefinite; the linear coefficient is in the single fixed quadratic field. Input length is \(O(k)\).

For self-containment all positive integral solutions of \(x^2-2z^2=1\) are powers of \(\lambda=3+2\sqrt2\). Indeed if \(z>0\), then \(z\ge2\) (no integer \(x^2=3\)). Multiplying by \(3-2\sqrt2\) gives the integral norm-one pair
\[
 x'=3x-4z>0,\quad z'=3z-2x\ge0,\quad z'<z.
\]
Here \(x/z=\sqrt{2+1/z^2}\in(\sqrt2,3/2]\), which proves all the inequalities. Descent reaches \((1,0)\), and reversing shows the pair is \((x_t,z_t)\) from \(\lambda^t\) for an integer \(t\ge1\).

Write \(\nu_2\) for the exponent of 2 in a nonzero integer. For odd \(t\), the binomial expansion gives \(z_t\equiv2\pmod4\): the linear \(\sqrt2\) term has coefficient \(2t3^{t-1}\equiv2\pmod4\), and every higher odd term is divisible by 4. Also \(x_t\) is odd by the norm-one equation, and \(z_{2t}=2x_t z_t\). Induction on the power of 2 dividing \(t\) gives
\[
 \nu_2(z_t)=1+\nu_2(t).
\]
Therefore \(2^k\mid z_t\) holds precisely when \(2^{k-1}\mid t\). The smallest allowed exponent is \(2^{k-1}\), which indeed gives a feasible pair, and every feasible pair has
\[
 x_t=\frac{\lambda^t+\lambda^{-t}}2\ge\frac{\lambda^t}{2},\qquad
 \log_2 x_t\ge2^{k-1}\log_2\lambda-1.
\]
This is an exponential lower bound on ordinary binary witness length for an input of linear length. It uses no unproved assertion about the regulator of squarefree Pell discriminants; the square factor \(2^{2k}\) is intentional. The example is not a decision-complexity lower bound, since compact representations of such units are possible. It shows concretely why the rational-polyhedron hypothesis in the indefinite Q10.6 theorem cannot simply be deleted.

## 8. Scope, dependencies, and review priorities

The new theorems are exact existence/bit-size statements, not numerical approximations. The strongest new generalization is convex MIQP with arbitrary algebraic linear rows, including unbounded polyhedra, variable degree, and both equality-threshold and strict feasibility. The proof uses the shifted lattice covering lemma and elementary height facts from the main Q10.6 manuscript. It does **not** use its indefinite-to-PSD freezing or the bounded-base nullcone argument for the algebraic polyhedron case.

Review priorities: the one-step rationalization in Section 3 (equivalence only on integer vectors, full projection of the new affine hull), the exact character slice and short shifted lifting in Section 4 (especially the choice of \(M\) before the approximation and independent-of-\(\tau\) bound), the stationary affine equality argument in Section 5, and the separation of the projected recession cone in Section 6. The Pell barrier is an independent elementary proof.

Source and priority context: the rational MIQP NP theorem is Del Pia–Dey–Molinaro, Math. Program. 162 (2017), 225–240, arXiv:1407.4798. The original ADH Q10.6 explicitly assumes rational linear constraints. See also Adler et al., *Polynomial Algorithms for Linear Programming over the Algebraic Numbers* (1992), which handles continuous algebraic LP and common extension degree; Hosseinian–Schaefer, *On Integer Programs with Irrational Data*, arXiv:2402.07117, Math. Program. DOI 10.1007/s10107-026-02421-6, on rationalizing implicit polynomial equalities; and *Convex Quadratic Sets and the Complexity of Mixed Integer Convex Quadratic Programming*, DOI 10.1137/24M1636782, on rational convex quadratic sets and fixed-parameter tractability. These are relevant antecedents, not a proof of the above unbounded common-field witness bounds. A scoped search on 2026-12-14 did not locate the full variable-degree algebraic-constraint convex theorem; no exhaustive priority clearance is claimed.

All four statements remain author-level; independent mathematical review and priority assessment are needed. No independent original-problem count has been added.
