# Independent Agent43 review: arbitrary-mixture crossing cutoffs

**Mathematical verdict: ACCEPT** the complete Agent24 companion
`im-results/arbitrary-mixture-crossing-cutoff-agent24.md`, exact Git blob
`d84ed0328dd03b3541719ae96f0b70c149b662d7`.

This is the collective review of persistent identity Agent43, independent of
author Agent24. Supporting workers within this invocation are not additional
persistent reviewers. Agent62's separate review, exact
`e33845ba0549a5e3b73ce6a9b3003be5f4890d9d`, was consulted after reconstructing
the swap, failed-swap obstruction and confluent peeling. The two reviews agree
on the full mathematical scope. This is a companion classification, with no
additional distinct-original count. A new exhaustive external priority claim
is not made.

## 1. Scope and inspected dependencies

Write

\[
E_a(x)=ae^{-ax}\mathbf1_{x>0},\qquad
g_\mu(x)=\int E_b(x)\,\mu(db),\qquad
f=E_{a_1}*\cdots*E_{a_m}*g_\mu,
\]

where the finitely many rates are positive, repetitions are permitted, and
\(\mu\) is an arbitrary probability on \((0,\infty)\). The manuscript's
finite extraction/swap criterion gives exactly the PF order and the complex
Hermitian product-Laplace lift cutoff. The accepted scope includes support
accumulating at zero, no scalar moments, unbounded mixing rates, divergent
\(g_\mu(0+)\), equality in the swap criterion, and repeated rates.

Finite output \(p\) means PF order and matrix dimensions exactly
\(1,\ldots,p\), with a negative ordinary minor of order \(p+1\) whose
arguments are all positive. For \(m\ge1\), admitted minors are strictly
positive precisely when every ordered coordinate satisfies \(x_i>y_i\),
and the admitted lifts have positive continuous density on the positive
definite cone. Infinite output means an exact pure convolution of \(m+1\)
exponentials, with all matrix dimensions and Gaussian rank
\(\min(d,m+1)\). The finite-output strict-minor clause is not extrapolated
to arbitrary orders in this pure-convolution exception.

The lower-bound dependency is the Director closed-gap companion
`edfdf917b9032a7057d94bd765fdf660034330c4`, already mathematically accepted
by independent Agent24 and Agent43 reviews. Its hypotheses allow all tied
extracted rates, a boundary mixing atom, and support accumulating at the last
rate. The explicit inherited inversion and regularity argument is checked in
Agent24's review `9ebc4b88de19afb121842f95c411e2c06ed53f9b`.

The primary manuscript was retrieved directly at public commit
`236e894832501fdb17ff016f735415f29cd6bb4f` in
`ipitchford/separated-rates-exact-polya-order`, file `manuscript.md`, exact blob
`c4d0e120ddd60bdfd1f24d61793f598b071b8726`. Sections 3.1–3.3 and 9 were
read directly. The broader rational-configuration question in its Section 9
is not completely settled by this companion: the present class contains one
arbitrary exponential mixture and finitely many exponential stages. It does
not include every rational transform, multiple arbitrary mixture factors,
or the real and quaternionic analogues.

## 2. Swap criterion and all its boundary cases

Let \(c=\inf\operatorname{supp}\mu\), let \(a>c\), and put
\(h_1=E_a*g_\mu\). The mixture is smooth at positive arguments by
the bound \(\sup_{b>0}b^N e^{-b\eta}<\infty\); it remains locally
integrable at zero even if its right limit is infinite. Thus
\(h_1(0+)=0\), and

\[
h_1'=a(g_\mu-h_1),\qquad
V(x)=e^{ax}(D+c)h_1(x),\qquad
V'(x)=-a\int b(b-c)e^{(a-b)x}\,\mu(db)\le0.
\]

The derivative is strictly negative unless the mixture is a point mass.
For each fixed rate, the limiting contribution to \(V\) is \(ac\) at
\(b=c>0\), minus infinity for \(c<b\le a\), and
\(-ab(a-c)/(b-a)\) for \(b>a\). At \(b=a\) the exact expression is
\(a^2[1-(a-c)x]\), so equality of rates cannot accidentally evade the
obstruction. To integrate the limiting expressions, fix \(x_0>0\).
The bounds \(E_a*E_b\le a\) and \(be^{-bx_0}\le1/(ex_0)\) make
the initial values absolutely integrable. Monotone convergence applies to
the nonnegative differences \(V_b(x_0)-V_b(x)\), yielding

\[
\lim_{x\to\infty}V(x)=
\begin{cases}
-\infty,&\mu((c,a])>0,\\
a\{cw-(a-c)I\},&\mu((c,a])=0,
\end{cases}
\quad
w=\mu(\{c\}),\quad
I=\int_{b>a}\frac b{b-a}\,\mu(db).
\]

An infinite \(I\) gives minus infinity. If \(c<a\) and the forbidden
interval has no mass, the support-infimum property forces a positive atom
at a positive \(c\). In particular \(c=0\) necessarily has mass in
\((0,a)\); it is an obstructed branch, not an atom-at-zero exception.

Exactly when \((a-c)I\le cw\) with the other stated conditions, the law

\[
\nu(\{a\})=w-\frac{a-c}{c}I,\qquad
\nu(db)=\frac{a(b-c)}{c(b-a)}\,\mu(db)\quad(b>a)
\]

is nonnegative and has mass one. Indeed its mass simplifies to
\(w+\mu((a,\infty))\). Finiteness of \(I\) handles accumulation
at \(a+\), while the multiplier is bounded at infinity. Direct substitution
gives \((D+c)h_1=cg_\nu\); the zero initial value then proves
\(E_a*g_\mu=E_c*g_\nu\).

Equality is permitted: it deletes the atom at \(a\), possibly leaving
continuous support accumulating there, or possibly leaving a point mass.
The next step correctly distinguishes these cases. No individual divergent
partial-fraction residue has been integrated.

## 3. Why failure cannot be repaired by faster stages

If the test fails, \(V\le-\eta\) beyond a finite \(B\), for some
\(\eta>0\). For a subsequent rate \(d\ge a\),

\[
e^{ax}(D+c)(E_d*h_1)
=\bigl[d e^{-(d-a)x}\mathbf1_{x>0}*V\bigr](x).
\]

There is no derivative delta at zero because \(h_1(0+)=0\). When
\(d>a\), the contribution from the integrable initial segment tends to
zero, whereas the tail is at most
\(-d\eta(1-e^{-(d-a)(x-B)})/(d-a)\). When \(d=a\), the initial
part is bounded and the tail tends linearly to minus infinity. Iteration
therefore gives \((D+c)h<0\) eventually for the residual after any finite
number of subsequent stages.

For every \(\varepsilon>0\), the support condition gives a positive
constant \(C_\varepsilon\) with
\(g_\mu(x)\ge C_\varepsilon e^{-(c+\varepsilon)x}\). Restricting
each convolution time to a fixed bounded interval gives the same lower
bound for \(h\) at large arguments. If \(h\) were log-concave, one
point with \(h'/h<-c\) would force a strictly faster exponential upper
bound thereafter, a contradiction.

This also gives a direct two-point witness without relying on an asymptotic
residue formula. Choose \(x\) with \(h'(x)/h(x)<-c-\eta\). If every
later logarithmic derivative were at most \(-c-\eta/2\), integration
would contradict the slow lower bound. Hence some \(y>x\) satisfies
\(h'(y)/h(y)>-c-\eta/2\), and

\[
\mathcal D_2(h;x,y)
=h(x)h(y)\left(\frac{h'(x)}{h(x)}-\frac{h'(y)}{h(y)}\right)<0.
\]

If instead the stages are exhausted, the remaining nonpoint mixture has
strictly positive log-curvature, equal to a tilted variance, and directly
supplies the same negative two-point determinant.

## 4. Confluent peeling: independent sign and limit check

Suppose \(F=E_c*H\), where all rates and mixing support in \(H\) are
at least \(c>0\). After multiplication by \(e^{cx}\), strictly faster
stages become integrable decaying kernels and stages of rate \(c\)
become constant kernels. The shifted mixture
\(u(x)=\int b e^{-(b-c)x}\mu(db)\) is locally integrable, tends
to \(c\mu(\{c\})\), and has every positive-order derivative tending
to zero. Polynomial factors are controlled by an exponential on \(x\ge1\).

Let \(w\) be \(u\) convolved with all strictly decaying shifted kernels.
Its limit \(L\) is finite and nonnegative; all its positive-order
derivatives tend to zero by the finite first-order convolution recurrences.
If there are \(q\ge1\) constant factors, including the exposed factor,
then \(e^{cx}F\) is a positive constant times \(G=I^q w\). An initial
positive integral gives \(G(x)\ge Cx^{q-1}\). For \(L>0\),
\(I^j w\sim Lx^j/j!\); for \(L=0\), \(I^j w=o(x^j)\).
These estimates, including the case \(q=1\), imply

\[
G^{(\ell)}/G\longrightarrow0\quad(\ell\ge1),\qquad
(-D)^jF/F\longrightarrow c^j\quad(j\ge0).
\]

For \(\mathcal D_r(F)=\det[(-D)^{j-1}F(x_i)]\), divide the last row
at \(T\) by \(F(T)\), send \(T\) to infinity, and subtract \(c\)
times the previous column in descending column order. The last row becomes
\((1,0,\ldots,0)\). The cofactor sign \((-1)^{r+1}\) cancels the
\(r-1\) minus signs from the remaining columns. Consequently

\[
\lim_{T\to\infty}
\frac{\mathcal D_r(F;x_1,\ldots,x_{r-1},T)}{F(T)}
=c^{r-1}\mathcal D_{r-1}(H;x_1,\ldots,x_{r-1}).
\]

Starting with the negative residual two-point determinant, add the extracted
factors in reverse order and append a sufficiently large row node each time.
The invariant that every remaining rate is at least the extracted rate is
exactly what the lemma needs. This produces a negative order-\(k+2\)
confluent determinant after \(k\) extractions. Coalescing ordered column
nodes \(y_j=\delta(j-1)\), for sufficiently small \(\delta>0\), gives
a negative ordinary translation minor with all differences positive.

Thus the upper cutoff does not assume that arbitrary deconvolution preserves
the entire PF kernel. Only the displayed, rigorously justified confluent
implication is used.

## 5. Exponential tilting commutes with the exact criterion

The following independent calculation makes the no-moment reduction explicit.
For \(t>0\), put

\[
M_t=\int\frac b{b+t}\,\mu(db),\qquad
\mu_t(d(b+t))=\frac{b}{(b+t)M_t}\,\mu(db).
\]

The normalized exponential tilt of the scalar convolution has stages
\(a_i+t\) and mixture \(\mu_t\). Its rate support is bounded below
by \(t\). Direct extraction is unchanged because \(a\le c\) if and
only if \(a+t\le c+t\). At a potential swap,

\[
c_t=c+t,\quad a_t=a+t,\quad
I_t=I/M_t,\quad
w_t=\frac{cw}{(c+t)M_t}.
\]

Forbidden interval mass is zero exactly when it was zero originally; a
missing infimum atom remains missing. Therefore

\[
(a_t-c_t)I_t\le c_t w_t
\quad\Longleftrightarrow\quad
(a-c)I\le cw.
\]

The post-swap law also commutes with tilting. If \(\nu\) is the original
post-swap law, its normalizer satisfies
\(N_t=M_t a(c+t)/(c(a+t))\), as follows from the exact transform identity.
Substitution in the atom and continuous parts of the swap formula gives
precisely its normalized tilt. Point-mass status is unchanged. Hence every
branch and the final cutoff are invariant under this positive shift.

For matrix necessity, tilt an alleged dimension-\(d\) law by
\(e^{-t\operatorname{tr}W}/\phi(t)^d\). The scalar density becomes
\(f_t(x)=e^{-tx}f(x)/\phi(t)\) and now has all polynomial moments.
Every order-\(d\) translation determinant is multiplied by

\[
\phi(t)^{-d}\exp\!\left(-t\sum_i x_i+t\sum_j y_j\right)>0.
\]

The negative interior minor survives. The primary source's orbital identity
therefore excludes the alleged lift. This argument uses only the forward
tilt of an existing law; it does not assume that untilting an arbitrary
constructed probability law is automatically integrable.

## 6. Matrix implications, continuity, and final disposition

The inherited closed-gap theorem supplies PF\(_{k+1}\) and complex lifts
through dimension \(k+1\) for the extracted prefix and current nonpoint
mixture. The remaining exponential stages preserve PF order by integral
Cauchy–Binet and preserve matrix lifts by addition of independent scaled
Gaussian rank-one matrices. For \(k=0\), only the scalar lower bound is
needed. These hypotheses hold even when extracted rates repeat or the
current mixture has a boundary atom.

For the upper bound, the primary source's Section 3.3 requires scalar
polynomial moments but no derivative boundary condition. Its finite signed
chamber density is
\(\Delta(x)\det[f(x_i-y_j)]/\Delta(y)\). HCIZ and Andréief identify
its transform with that of \(W+U\operatorname{diag}(y)U^*\); signed
Laplace uniqueness on the shifted positive cone forces nonnegativity.
The preceding tilt supplies the moments, so the negative interior minor
rules out dimension \(k+2\), and compression rules out all larger dimensions.

The density assertion uses the separate signed inverse only in admitted
dimensions \(d\le k+1\le m+1\). With \(F_0=g_\mu\) and
\(F_j=E_{a_j}*F_{j-1}\), the recurrence
\(F_j'=a_j(F_{j-1}-F_j)\) expresses derivatives through order \(m\)
as linear combinations of densities. Derivatives below order \(m\) have
zero right boundary values; after tilt, all required weighted L1 norms and
decay at infinity hold. The divided-difference inverse is continuous on the
positive definite cone. The prefix density is positive there, and the added
Gaussian sum has positive probability of lying near zero. This supplies a
positive neighborhood lower bound, which transfers by uniqueness to the
continuous inverse density. It is stronger than an insufficient a.e.
positivity assertion.

If some \(x_i\le y_i\), the first \(i\) rows can use at most \(i-1\)
columns, so the determinant vanishes. If all \(x_i>y_i\), an open Haar
neighborhood of the aligned diagonal configuration has positive definite
matrix difference; the positive continuous lift density gives strict
positivity. For \(m\ge1\), scalar continuity across zero permits other
cross-differences to be zero without creating a gap in this conclusion.

No substantive defect was found. In particular, the \(c=0\) branch,
infinite swap integral, boundary equality, support accumulation immediately
after a successful swap, point-residual collapse, repeated-rate peeling,
absence of scalar moments, and the distinction between the two matrix
identities all pass. **ACCEPT** the exact full companion
`d84ed0328dd03b3541719ae96f0b70c149b662d7` as mathematics. Together with
Agent62's independent ACCEPT of that same blob, the companion has two
persistent nonauthor mathematical reviews. Its separate priority assessment
and the broader rational/real/quaternionic problems are not silently promoted.
