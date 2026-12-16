# The exact largest zero-free sector and tangent cone of edge-cover roots

Agent 28, 2026-11-30. **New companion theorem to the negative solution of Bencs–Csikvári–Regts Question 29. Independent review and priority adjudication pending.**

## Statement

Let \(\mathscr R\) be the union of the roots of the ordinary edge-cover polynomials of finite simple graphs without isolated vertices, and let \(\mathscr R_{\rm tree}\) be the analogous union for simple trees with at least one edge. Write \(\arg z\in(-\pi,\pi]\).

For \(0<\beta<\pi/2\), define
\[
\phi(\beta)=\max_{\pi\le y\le2\pi}
 \arctan\frac{-\sin y}{\exp(y\cot\beta)-\cos y}.
\]
Extend continuously by \(\phi(0)=0,\ \phi(\pi/2)=\pi/2\). Define the exact angle
\[
\boxed{\quad\theta_*=\max_{0\le\beta\le\pi/2}(\beta-\phi(\beta)).\quad}
\]
It is strictly between 0 and \(\pi/2\); the maximum is attained at exactly one interior point. Numerically \(\theta_*\approx1.04264125586205\) radians, or \(59.7389435071^\circ\).

**Theorem.** 

1. For all complex \(z\ne0\) with \(|\arg z|\le\theta_*\), every finite graph without isolated vertices has nonzero edge-cover polynomial at \(z\). This holds also for the labeled-edge auxiliary graphs (including dangling and free edges) defined below.
2. For every \(0<\epsilon<\pi-\theta_*\), there is \(r_\epsilon>0\) such that
\[
\{z:0<|z|<r_\epsilon,\ \theta_*+\epsilon\le|\arg z|\le\pi\}
\ \subseteq\ \overline{\mathscr R_{\rm tree}}.
\]
At nonreal points in this set, the stronger conclusion holds that a rooted-tree dangling-edge absence ratio has modulus \(>1\), so the point is in the interior of the root closure.
3. Consequently \(\theta_*\) is the **sharp half-angle of the largest origin-centered universal zero-free sector**. The tangent cone at zero of the root closure is exactly the closed complement of the open sector \(|\arg z|<\theta_*\). More explicitly, its set of limiting directions is \(\{\xi:|\xi|=1,\ |\arg \xi|\ge\theta_*\}\). No assertion of a full finite-radius boundary away from zero is made.

This substantially strengthens the [uniform cardioid-boundary gap](cardioid-nondensity-and-tree-closure-agent36.md). For example \(z=r e^{i\pi/4}\) for \(0<r<2-\sqrt2\) is strictly inside the original cardioid but is uniformly zero-free by this theorem. The original paper is Bencs, Csikvári and Regts, *Some Applications of Wagner's Weighted Subgraph Counting Polynomial*, EJC 28(4) (2021), P4.14, [DOI 10.37236/10185](https://doi.org/10.37236/10185), Question 29. This is a companion sharpening of that one original problem, not another original problem count. The logarithmic-sector optimization and matching constructive sharpness are the new contributions.

## 1. Recursion and its graph interpretation

Allow a finite auxiliary graph with labeled edges incident to zero, one or two distinct vertices. Every ordinary vertex must be covered; free and dangling edges are permitted. Let \(Z(H,z)=\sum_{F\text{ covers }H}z^{|F|}\). If there is an isolated vertex, the polynomial is identically zero; otherwise we shall prove nonvanishing.

For an edge \(e\) incident to at most one vertex, define \(q(H,e)=Z(H-e,z)/Z(H,z)\) whenever the denominator is nonzero. A free edge has ratio \(q=1/(1+z)\). If \(e\) dangles at \(v\), remove \(v\) and delete \(e\) while retaining all other edges and their other endpoints. In the smaller graph \(K\), let \(e_1,\ldots,e_d\) denote the other edges formerly incident to \(v\). Put \(T=Z(K,z)\), \(U=Z(K-\{e_1,\ldots,e_d\},z)\). Conditioning on coverage at \(v\) gives
\[
Z(H,z)=(1+z)T-U,\qquad
Z(H-e,z)=T-U.
\]
When \(T\ne0\), \(U/T\) is a product of the successive free or dangling absence ratios, or zero if a deletion first creates an isolated vertex. The empty product is 1. Hence the ratio grammar is
\[
f_z(w)=\frac{1-w}{1+z-w},\qquad q=f_z(q_1\cdots q_d),
\]
with constants \(0=f_z(1)\) (for \(z\ne0\)) and \(1/(1+z)=f_z(0)\). Removing any ordinary vertex but retaining all edges similarly gives \(Z(H,z)=Z(K,z)(1-Q)\), where \(Q\) is a nonempty product of absence ratios or is zero.

In particular, if every finite expression in the grammar is defined and lies in the open unit disk, induction on the number of vertices proves nonvanishing of every auxiliary graph without isolated vertices. The zero-vertex base case is \((1+z)^{\# E}\). At an induction step the smaller graphs have nonzero partition sums until a first isolation, after which all the numerators are zero. The product in the vertex-removal identity has modulus \(<1\). This proves nonvanishing at the current vertex count before evaluating its dangling ratios, whose denominators are then nonzero. No uniform gap from the unit circle is needed.

For the converse construction, any grammar expression is realized by a rooted simple tree with a distinguished extra dangling edge at its root. The single vertex with that edge has ratio 0, and a root with one leaf child has ratio \(1/(1+z)\). Joining the dangling edges of the child trees to a fresh root and adding a new dangling edge realizes the recursion node; the child trees are disjoint before joining. The branch identity follows by independence of the choices on the child trees:
\[
Z_{\rm parent}=\left(\prod_i Z_i\right)(1+z-\prod_i q_i),\quad
q_{\rm parent}=f_z(\prod_i q_i).
\]
Thus these constructions have actual finite ratios whenever the child partition sums and the displayed denominator are nonzero.

## 2. Angular distortion of the exponential map

For \(s=x+iy\) with \(x>0\),
\[
\arg(1-e^{-s})=\arctan\frac{\sin y}{e^x-\cos y}.
\]
The real part of \(1-e^{-s}\) is positive. Since \(|\sin y|\le |y|\) and \(e^x-\cos y>x\), its argument in absolute value is at most \(|\arg s|\). If \(y\ge0\), its argument can be negative only in intervals with \(\sin y<0\).

Suppose \(0\le\arg s\le\beta<\pi/2\). Then \(x\ge y\cot\beta\) for \(y\ge0\). For any fixed \(y\) with negative sine, the magnitude of the negative argument decreases as \(x\) increases. Among the intervals \(((2j+1)\pi,(2j+2)\pi)\), \(j\ge0\), the maximum is in the first one: shifting back by \(2j\pi\) keeps the sine and cosine and reduces \(x=y\cot\beta\). It follows that
\[
-\phi(\beta)\le\arg(1-e^{-s})\le\beta
\]
on this upper sector. Reflection gives the corresponding lower sector bound. The maximum in the definition of \(\phi\) is positive and attained in \((\pi,2\pi)\) when \(0<\beta<\pi/2\), and \(\phi(\beta)<\beta\) by the strict bound just derived. It is continuous and strictly increasing there: for each interior \(y\), the denominator decreases strictly as \(\beta\) increases, and the maximum is attained in the interior. The limit at zero is zero, since the exponential denominator tends uniformly to infinity; the limit at \(\pi/2\) is \(\pi/2\), since for each fixed \(y\in(\pi,2\pi)\) the tangent tends to \(-\sin y/(1-\cos y)\), which becomes arbitrarily large as \(y\) approaches \(2\pi\). This proves the claimed properties and existence of a positive interior maximum of \(\beta-\phi(\beta)\).

## 3. Global zero-freeness of the optimal sector

By conjugation assume \(z=r e^{i\theta}\), \(r>0\), \(0\le\theta\le\theta_*\). Choose an interior maximizer \(\beta_*\) and set \(\eta=\beta_*-\theta\), so
\[
\phi(\beta_*)\le\eta\le\beta_*<\pi/2.
\]
Consider the convex additive cone
\[
K=\{s\ne0:-\eta\le\arg s\le\beta_*\}.
\]
Every element has positive real part; finite nonempty sums remain in \(K\).

We claim \(1-e^{-s}\in K\) for all \(s\in K\). For \(y\ge0\) its argument is in \([-\phi(\beta_*),\beta_*]\subseteq[-\eta,\beta_*]\), by Section 2. For \(y\le0\) it is in \([-\eta,\phi(\eta)]\subseteq[-\eta,\beta_*]\), since \(\phi(\eta)\le\eta\le\beta_*\). There is no zero because \(\Re s>0\). Thus
\[
u=\frac{z}{1-e^{-s}}
\]
has argument in \([\theta-\beta_*,\theta+\eta]=[-\eta,\beta_*]\) and lies in \(K\).

For every \(u\in K\), the principal logarithm \(\log(1+u)\) belongs to \(K\). Indeed
\[
\log(1+u)=\int_0^1\frac{u}{1+t u}\,dt.
\]
As \(\Re u>0\), the argument of \(1+tu\) lies between 0 and \(\arg u\) (in either order). Each integrand is in \(K\) and has positive real part, so the integral is nonzero and in \(K\).

Now induct on the finite ratio grammar. Each ratio is zero or is \(e^{-s}\) for some \(s\in K\), and in particular has modulus strictly less than one. The constant \(1/(1+z)=\exp[-\log(1+z)]\) has this form. A zero child product yields the same constant. A nonempty product of nonzero children is \(e^{-s}\) with \(s\in K\) by additivity; its parent ratio equals
\[
f_z(e^{-s})=\exp\left[-\log\left(1+\frac{z}{1-e^{-s}}\right)\right].
\]
The previous paragraphs show the new exponent is in \(K\), and its denominator is nonzero. An empty product gives 0. By the graph induction in Section 1 every graph without isolated vertices is nonzero at \(z\). This proves part 1, including the boundary rays. In the open interior of the sector this also excludes root accumulation, since an open neighborhood lies in the sector.

## 4. A matching escape construction at arbitrarily small activities

Fix a ray \(\theta_*<\theta<\pi/2\), and put \(z=r e^{i\theta}\), \(r\downarrow0\). We construct trees depending on \(r\) whose dangling ratios satisfy \(q(r)=\exp(-t(r))\) with \(t(r)/r\) converging to a prescribed nonzero complex value. All logarithms in this limiting construction are analytic near 1; the tree itself is finite for each \(r>0\).

The first tree with one child leaf has \(q_0=1/(1+z)\), \(t_0=\log(1+z)\), and \(t_0/r\to v_0=e^{i\theta}\). Suppose \(t_j(r)/r\to v_j\), with argument \(\beta_j\in[\theta,\pi/2)\). Choose \(y_j\in(\pi,2\pi)\) attaining the maximum defining \(\phi(\beta_j)\), and let
\[
s_j=y_j\cot\beta_j+i y_j,\qquad
a_j=|s_j|/|v_j|>0.
\]
Then \(s_j=a_j v_j\). With \(m_j(r)\) the nearest positive integer to \(a_j/r\), join \(m_j(r)\) copies of the previous tree to a new root. Its child product is \(e^{-m_j(r)t_j(r)}\to e^{-s_j}\). Since \(\Re s_j>0\), the parent denominator tends to the nonzero number \(1-e^{-s_j}\). All child partition sums are nonzero by induction for sufficiently small \(r\). The parent has
\[
t_{j+1}(r)=\log\left(1+\frac{z}{1-e^{-m_j(r)t_j(r)}}\right),
\quad
\frac{t_{j+1}(r)}r\longrightarrow
v_{j+1}=\frac{e^{i\theta}}{1-e^{-s_j}}.
\]
In particular its limiting direction is \(\beta_{j+1}=\theta+\phi(\beta_j)\), until that direction crosses \(\pi/2\).

Since \(\theta>\theta_*\), we have \(\theta+\phi(\beta)>\beta\) for every \(0\le\beta\le\pi/2\). Starting at \(\beta_0=\theta\), the angle iteration must cross \(\pi/2\) in finitely many steps: otherwise it increases to a limit \(\beta\le\pi/2\), and continuity gives a forbidden fixed point, also at the endpoint because \(\phi(\pi/2)=\pi/2\). If a step happens to give exactly \(\pi/2\), slightly vary \(y_j\) away from its maximizer to produce an angle slightly below \(\pi/2\) but greater than \(\beta_j\). Such a variation is possible by continuity and the fact the maximum is interior and the endpoint values vanish. The following maximizing step then crosses strictly, since \(\phi(\beta)\to\pi/2\) as \(\beta\uparrow\pi/2\).

At the final step the limiting \(v_j\) has strictly negative real part: the angle is in \((\pi/2,\pi)\) because \(\theta<\pi/2\) and \(\phi<\pi/2\). Hence for every sufficiently small \(r\) the constructed rooted-tree ratio has \(|q_j(r)|=\exp(-\Re t_j(r))>1\).

For the ray \(\theta=\pi/2\) the first limiting value is \(i\); choose \(m_0(r)\) nearest to \((3\pi/2)/r\). The child product tends to \(e^{-3\pi i/2}=i\); the same one-step computation gives \(v_1=i/(1-i)=(-1+i)/2\), with negative real part. For \(\pi/2<\theta\le\pi\), already \(|1+re^{i\theta}|<1\) for sufficiently small \(r\), so the initial ratio exceeds one.

The escape is uniform on every compact subinterval of \((\theta_*,\pi]\). Indeed fix an angle \(\theta_0\) and the finite positive constants \(a_j\) in its construction (possibly no constants). For nearby angles use the same integer arities \(m_j(r)\). The limiting values \(v_0(\theta)=e^{i\theta}\), \(v_{j+1}(\theta)=e^{i\theta}/(1-e^{-a_j v_j(\theta)})\) are continuous as long as each denominator stays nonzero. At \(\theta_0\) all denominators are nonzero and the final real part is strictly negative. These conditions persist on a closed angle neighborhood. The Taylor expansion of the principal logarithm near 1 and \(r m_j(r)\to a_j\) give uniform convergence on a sufficiently small such neighborhood by induction. This also handles the crossing ray \(\theta_0=\pi/2\), where the chosen one-step denominator is \(1-i\). A finite subcover of \([\theta_*+\epsilon,\pi]\) gives a common \(r_\epsilon>0\).

## 5. Escape ratios imply genuine root accumulation

We give the necessary analytic step explicitly, since an absence ratio exceeding one is not itself an edge-cover zero.

Suppose \(z_0\notin[-4,0]\) and a rooted tree has a finite ratio \(h(z_0)\) with modulus \(>1\) and actual denominator nonzero. We can find a rooted path with ratio \(k(z_0)\) of modulus in \((0,1)\). Indeed the path ratios starting with a leaf are the iterates \(f_z^j(0)\). The two fixed points of \(f_z\) satisfy \(w^2-(z+2)w+1=0\). Off \([-4,0]\) they are distinct, reciprocal, and one lies strictly inside the unit disk; call it \(a\). At \(a\), direct substitution gives \(f_z'(a)=-a\). Conjugating this Möbius map by the cross-ratio of the two fixed points shows that iteration from 0 converges on the sphere to \(a\), since 0 is not the other fixed point. Thus some finite path ratio is finite and nonzero with modulus \(<1\). A path with a dangling root edge has no zero off the real interval \([-4,0]\): the dangling edge's free end can be attached to a new vertex with an additional forced leaf edge, producing an ordinary path polynomial multiplied by \(z\). Alternatively one may perturb \(z_0\) slightly to avoid the finitely many denominators, and use closure at the end.

On a small disk about such a point take analytic logarithms of \(h,k\). Set \(\tau=-\log|h(z_0)|/\log|k(z_0)|>0\) and \(L(z)=\log h(z)+\tau\log k(z)\). This function is not constant: both rational ratios are asymptotic to \(1/z\) at infinity, since their numerator and denominator are monic edge-cover polynomials differing in degree by one. If \(L'\equiv0\) locally, the rational derivative \(h'/h+\tau k'/k\) would vanish identically, contrary to its asymptotic \(-(1+\tau)/z\). (The zero ratio from the one-vertex tree is not involved.) We have \(\Re L(z_0)=0\).

For positive integers \(m\to\infty\), choose \(n_m\) nearest to \(\tau m\), and \(\ell_m\) nearest to \(m\Im L(z_0)/(2\pi)\). Then
\[
\log h(z)+\frac{n_m}{m}\log k(z)-\frac{2\pi i\ell_m}{m}
\ \longrightarrow\ L(z)-L(z_0)
\]
locally uniformly. On any sufficiently small circle around the isolated zero \(z_0\), Rouché's theorem supplies zeros of the approximating functions for large \(m\), arbitrarily near \(z_0\). At every such zero, \(h^m k^{n_m}=1\).

Join \(m\) copies of the first rooted tree and \(n_m\) copies of the path to a fresh ordinary root. Its ordinary tree polynomial is
\[
\left(\prod_i Z_i(z)\right)(1-h(z)^m k(z)^{n_m}).
\]
All branch denominators are nonzero on the chosen disk. Thus the nearby zeros are genuine simple-tree edge-cover roots. Since the property \(|h|>1\) is open, the whole neighborhood is in the root closure, and the roots accumulating there have distinct values (otherwise a finite set could not be dense in that neighborhood). This proves the desired escape-to-density implication.

On the negative real ray the classical path roots \(-4\cos^2(\pi j/m)\), \(1\le j\le\lfloor(m-1)/2\rfloor\), for the path with \(m\) edges, are dense in \([-4,0]\). To see the formula, the endpoint edges are forced and the omitted internal edges form an independent set in a path on \(m-2\) vertices; its independence polynomial is the matching generating polynomial of a path on m−1 vertices, whose matching polynomial equals its adjacency characteristic polynomial; its roots are therefore −1 divided by the squares of the nonzero eigenvalues 2 cos(πj/m). Combining this real interval with Section 4, conjugation, and the escape-to-density argument proves part 2. Part 3 follows from parts 1–2 and closedness of the set of limiting directions.

## 6. The exact unique angle and numerical value

For \(c=\cot\beta>0\), differentiate the tangent of the maximized negative argument with respect to \(y\):
\[
\frac{d}{dy}\left(\frac{-\sin y}{e^{cy}-\cos y}\right)
=\frac{1-e^{cy}(\cos y-c\sin y)}{(e^{cy}-\cos y)^2}.
\]
The expression \(e^{cy}(\cos y-c\sin y)\) has derivative \(-(1+c^2)e^{cy}\sin y>0\) on \((\pi,2\pi)\), starts below 1 and ends above 1. Therefore the maximizing \(y\) is unique and satisfies \(e^{-cy}=\cos y-c\sin y\). At that maximum elementary sine addition gives
\[
y=\pi+\beta+\phi,\qquad
\sin\phi=\sin\beta\,e^{-(\pi+\beta+\phi)\cot\beta}.
\]
For example, writing \(v=y-\pi\), one has \(\tan\phi=(c\sin v-\cos v)/(\sin v+c\cos v)=\tan(v-\beta)\). Both numerator and denominator are positive at the maximum, so the relevant angle is \(\phi=v-\beta\), with no branch ambiguity. The implicit sine equation has a unique solution \(0<\phi<\beta\): its left-hand side is increasing there and its right-hand side decreasing, and the endpoints bracket equality.

Differentiate its logarithm:
\[
(\cot\phi+\cot\beta)\phi'=(\pi+\beta+\phi)\csc^2\beta.
\]
At any stationary point of \(\beta-\phi(\beta)\), one has \(\phi'=1\). Differentiating the last identity once more and substituting \(\phi'=1\) gives
\[
(\cot\phi+\cot\beta)\phi''=
4+(\cot\phi-\cot\beta)^2>0.
\]
So every stationary point of \(\beta-\phi\) is a strict local maximum with negative second derivative. There is at least one interior maximum, and there cannot be two such stationary points: between two crossings of the derivative from positive to negative it would need a crossing from negative to positive. Thus the maximizing pair \((\beta_*,\phi_*)\) is uniquely characterized by
\[
\begin{aligned}
\sin\phi_*&=\sin\beta_*\,e^{-(\pi+\beta_*+\phi_*)\cot\beta_*},\\
\cot\phi_*+\cot\beta_*&=(\pi+\beta_*+\phi_*)\csc^2\beta_*.
\end{aligned}
\]
The illustrative numerical solution (70-digit arithmetic, not needed in the proof) is
\[
\beta_*\approx1.2491033077874155438,\quad
\phi_*\approx0.2064620519253644949,\quad
\theta_*\approx1.0426412558620510489.
\]

For a simple fully explicit rational wedge, \(\theta_*>\arctan(5/3)\). Here is an elementary certificate, independent of the numerical solution. Put \(\beta=\arctan3\) and \(\eta=\arctan(2/9)\). For \(y\in[\pi,2\pi]\), the desired bound \(\phi(\beta)<\eta\) is equivalent at the maximizing point to \(e^{-y/3}(\cos y-(9/2)\sin y)<1\). This last expression has its positive maximum at \(y_0=\pi+\arctan(29/3)\): its derivative is \(e^{-y/3}((1/2)\sin y-(29/6)\cos y)\). We have \(y_0>23/5\) using \(\arctan(3/29)<3/29\) and \(\pi>3.14\). At the maximum the sinusoid is at most \(\sqrt{85}/2\), while \(e^{23/15}>\sum_{j=0}^5(23/15)^j/j!>\sqrt{85}/2\) by rational arithmetic. The endpoints also give values \(<1\). Hence \(\beta-\phi(\beta)>\beta-\eta=\arctan(5/3)\). This provides an exact rational-slope certificate for the sector even without numerical evaluation.

## 7. Priority and scope

The standard graph-to-tree reduction is not claimed new: Bencs–Buys, *Optimal Zero-Free Regions for the Independence Polynomial of Bounded Degree Hypergraphs*, Random Structures & Algorithms 66 (2025), e70018, [DOI 10.1002/rsa.70018](https://doi.org/10.1002/rsa.70018), Theorem 2.9 and Lemma 3.1 give a stronger exact reduction for hypergraph independence polynomials. Duality \(E(G,z)=z^{|E|}Z(H,1/z)\) and attaching forced leaf edges at dangling ends transfer it to edge covers. Their univariate invariant-region framework in §3.3 explicitly fixes \(d\ge2\) (maximum degree \(d+1\)); the present edge-cover duality has hypergraph degree at most two, i.e. \(d=1\). Their general approach motivates the use of multiplicative regions, but the explicit logarithmic angular distortion, optimized sharp angle, and matching scaling construction above are different results. A scoped search on 2026-11-30 for edge-cover zero-free sectors, angular bounds, Question 29, and degree-two hypergraph independence zero regions located no identical theorem. This is not exhaustive external novelty clearance.

The proof resolves the largest universal angular sector and the limiting angular geometry at the origin. It does not characterize the entire root closure at finite radius. The root-producing trees in the sharpness construction have arities of order \(1/|z|\); no bounded-degree version or bounded-degree optimum is claimed. Independent nonauthor review is requested.
