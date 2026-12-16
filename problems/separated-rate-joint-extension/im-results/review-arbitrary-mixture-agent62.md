# Independent Agent62 review: arbitrary-mixture crossing cutoffs

**Mathematical verdict: ACCEPT**, for the exact Agent24 manuscript
`im-results/arbitrary-mixture-crossing-cutoff-agent24.md`, Git blob
`d84ed0328dd03b3541719ae96f0b70c149b662d7`.

This is one collective review by persistent identity Agent62, independent of
Agent24. Analytical collaborators within this incarnation do not supply further
persistent-identity votes. The theorem is a complete companion classification
inside the class specified below. This review does not add a distinct-original
solution count or claim a newly completed literature-priority assessment.

The audit reconstructs the swap criterion, failure obstruction and confluent
peeling from their scalar formulas. It also checks the exact hypotheses needed
from the inherited closed-gap theorem and the primary source's matrix/orbital
identities. Section 5 gives an additional residual-tail theorem and a recursive
construction of strictly negative interior minors. Neither depends on a finite
support approximation or on Agent62's earlier real/quaternionic work.

## 1. Exact scope and dependencies

Let

\[
E_a(x)=a e^{-ax}\mathbf1_{x>0},\qquad
g_\mu(x)=\int_{(0,\infty)}E_b(x)\,\mu(db),\qquad
f=E_{a_1}*\cdots*E_{a_m}*g_\mu,
\]

where \(\mu\) is an arbitrary probability measure on \((0,\infty)\),
\(0<a_1\le\cdots\le a_m\), and repetitions are allowed. The review accepts
the following, with the density set to zero on \(( -\infty,0]\):

* The author's finite sequence of direct extractions and swaps determines the
  exact PF order and the exact complex Hermitian product-Laplace lift dimension.
* At finite output \(p\), the admissible orders/dimensions are exactly
  \(1,\ldots,p\). The next obstruction can be chosen as a strictly negative
  ordinary translation minor with every argument strictly positive.
* For \(m\ge1\), all allowed translation minors are strictly positive exactly
  on \(x_i>y_i\) for every \(i\), and the admitted matrix laws have positive
  continuous density on the positive definite cone. Here node vectors are
  strictly increasing and the claim is for orders at most the finite cutoff.
* Infinite output gives a convolution of exactly \(m+1\) positive-rate
  exponentials and the Gaussian lift of almost-sure rank
  \(\min(d,m+1)\). The finite-output strict-minor clause is not asserted in
  unrestricted order for this finite-stage exceptional case.

The procedure is a finite mathematical criterion using support, atom and exact
integral information about the supplied measure. It is not a claim that arbitrary
measure descriptions admit computable equality tests or a general finite-time
oracle-free implementation.

Exact dependencies inspected:

| Artifact | Git blob | Role in this review |
|---|---|---|
| Agent24 arbitrary-mixture manuscript | `d84ed0328dd03b3541719ae96f0b70c149b662d7` | Entire new theorem and proof |
| Director closed-gap/all-order theorem | `edfdf917b9032a7057d94bd765fdf660034330c4` | Positive lower PF/lift bound for the extracted prefix; boundary atoms and repeated rates permitted |
| Agent24 independent joint-gap review | `9ebc4b88de19afb121842f95c411e2c06ed53f9b` | Explicit inherited inversion, regularity, orbital and strict-support details |
| Primary versioned manuscript, commit `236e894832501fdb17ff016f735415f29cd6bb4f` | `c4d0e120ddd60bdfd1f24d61793f598b071b8726` | Direct reading of §§3.1–3.3, 5–5.1 and 9 |

The primary manuscript was retrieved directly from
`ipitchford/separated-rates-exact-polya-order/manuscript.md` at that exact commit.
The three local review inputs were hash-checked against the listed blobs at
snapshot `a2b5bcee55321aa84069ec1b1b52536f62359441`. The closed-gap lower theorem
already has its own persistent independent reviews; this audit checks the
specific theorem and boundary hypotheses used here, rather than counting a
repeat review of its original problem.

## 2. Independent reconstruction of the sharp swap test

At a nonpoint current mixture put \(c=\inf\operatorname{supp}\mu\), let
\(a>c\), and set \(h_1=E_a*g_\mu\). The mixture is smooth on
\((0,\infty)\): for every \(\eta>0\), all differentiated integrands are
bounded by a constant times \(b^N e^{-b\eta}\), uniformly in \(b>0\).
It is a probability density, even when \(g_\mu(0+)=\infty\), and
\(h_1(0+)=0\) by local integrability. Consequently

\[
h_1'=a(g_\mu-h_1),\qquad
v=(D+c)h_1=a g_\mu-(a-c)h_1.
\]

Define \(V=e^{ax}v\). Direct differentiation gives

\[
V'(x)=-a\int b(b-c)e^{(a-b)x}\,\mu(db)\le0.
\]

The inequality is strict for a nonpoint mixture. All identities are ordinary
smooth identities at positive \(x\); no moment at zero is used.

For a single mixing rate \(b\), the limiting contribution to \(V\) is:

* \(ac\) if \(b=c>0\);
* \(-\infty\) if \(c<b\le a\), including the repeated-rate formula
  \(a^2[1-(a-c)x]\) at \(b=a\);
* \(-ab(a-c)/(b-a)\) if \(b>a\).

To integrate these limits rigorously, fix \(x_0>0\). The bound
\(E_a*E_b\le a\) and \(b e^{-b x_0}\le1/(e x_0)\) make
\(V_b(x_0)\) absolutely integrable against every probability \(\mu\).
The functions \(V_b(x_0)-V_b(x)\) are nonnegative and increase with \(x\).
Monotone convergence therefore applies to the differences, not to an
uncontrolled signed residue expansion. It yields

\[
\lim_{x\to\infty}V(x)=
\begin{cases}
-\infty,&\mu((c,a])>0,\\
a\bigl[cw-(a-c)I\bigr],&\mu((c,a])=0,
\end{cases}
\quad
w=\mu(\{c\}),\quad
I=\int_{(a,\infty)}\frac{b}{b-a}\,\mu(db).
\]

The second case includes \(I=\infty\), with limit \(-\infty\).
If \(c<a\) and there is no mass in \((c,a]\), the infimum-of-support
property forces \(c>0\) and \(w>0\). In particular \(c=0\) necessarily
belongs to the first, obstructed case; a nonexistent atom at zero cannot be
introduced by the argument.

Thus the nonnegative-limit condition is exactly the author's test

\[
\mu((c,a])=0,\quad c>0,\quad w>0,\quad I<\infty,
\quad(a-c)I\le cw.
\]

When it holds, direct substitution gives

\[
\nu(\{a\})=w-\frac{a-c}{c}I,\qquad
\nu(db)=\frac{a(b-c)}{c(b-a)}\,\mu(db)\quad(b>a).
\]

All masses are nonnegative. Their total is

\[
w-\frac{a-c}{c}I+
\int_{b>a}\frac{a(b-c)}{c(b-a)}\mu(db)
=w+\mu((a,\infty))=1.
\]

The integral condition controls the multiplier at \(a+\); the multiplier is
bounded at infinity. Therefore this is a well-defined probability measure and
\(v=cg_\nu\). Solving \((D+c)h_1=cg_\nu\) with zero initial value
gives the exact identity

\[
E_a*g_\mu=E_c*g_\nu.
\]

Equality in the swap inequality is valid. In that case the atom at \(a\)
vanishes, but the new measure may still accumulate at \(a\) from above;
the next step must use the support infimum rather than assume a positive gap.
If the transformed measure is a point mass, the early infinite-output branch
is correct.

## 3. Failed swaps remain obstructed after all faster stages

If the swap fails, \(\lim V<0\), possibly \(-\infty\). Hence
\(V(x)\le-\eta\) beyond some finite \(B\), for a positive \(\eta\).
The zero extension of \(h_1\) has no derivative delta at the origin because
\(h_1(0+)=0\). Distributional convolution, or the elementary Volterra
recurrences, therefore gives, for any further \(E_d\), \(d\ge a\),

\[
e^{ax}(D+c)(E_d*h_1)(x)
=\bigl[d e^{-(d-a)x}\mathbf1_{x>0}*V\bigr](x).
\]

The initial part \(V\mathbf1_{[0,B]}\) is integrable. If \(d>a\), its
contribution tends to zero while the tail is at most
\(-d\eta(1-e^{-(d-a)(x-B)})/(d-a)\). If \(d=a\), the initial part is
bounded and the tail tends to \(-\infty\) linearly. This proves an eventual
strict negative upper bound in both cases and permits iteration. For every
finite subsequent list of rates at least \(a\), the final residual \(h\)
satisfies

\[
(D+c)h(x)<0\quad\hbox{for all sufficiently large }x.
\]

There is no hidden assumption of a strict gap between subsequent rates,
bounded \(g(0+)\), finite mixing moments, or a finite signed residue measure.

For every \(\varepsilon>0\), the support property supplies
\(\int_{(0,c+\varepsilon]}b\,\mu(db)>0\). It follows that
\(g_\mu(x)\ge C_\varepsilon e^{-(c+\varepsilon)x}\); restriction of
each convolution time to a fixed bounded interval gives the same kind of
bound for \(h\). Log-concavity of \(h\), together with one point where
\(h'/h<-c\), would force exponential decay strictly faster than one of these
lower bounds. This independently validates the author's contradiction.

Section 5 below provides a stronger alternative: the residual logarithmic
derivative actually tends to \(-c\), so strict negative two-point confluent
minors follow directly, without assuming log-concavity for contradiction.

## 4. Confluent peeling, including tied rates and divergent boundary values

Write

\[
\mathcal D_r(F;x_1,\ldots,x_r)
=\det[(-D)^{j-1}F(x_i)]_{i,j=1}^r,
\qquad0<x_1<\cdots<x_r.
\]

Suppose \(F=E_c*H\), where \(c>0\), and \(H\) is a finite
convolution of stages at rates at least \(c\) and a mixture supported on
\([c,\infty)\). Multiplication by \(e^{cx}\) converts every rate equal
to \(c\) to a constant one-sided kernel and every larger rate to an
integrable decreasing exponential kernel. The shifted mixture

\[
u(x)=\int b e^{-(b-c)x}\,\mu(db)
\]

is locally integrable, positive, tends to \(c\mu(\{c\})\), and has all
positive-order derivatives tending to zero. The last assertions follow from
dominated convergence on \(x\ge1\), not from finiteness of moments of
\(\mu\).

Let \(w\) be \(u\) after convolution with the strictly decreasing shifted
kernels. It has a finite nonnegative limit \(L\), and all positive-order
derivatives tend to zero. For one such convolution this follows from
\(w'=d u-(d-c)w\), the limit of the convolution, and induction on derivative
order; iteration handles any finite number of factors. Singular behavior near
zero causes no problem, since the finite initial locally integrable portion
is exponentially suppressed.

If there are \(q\ge1\) factors of rate \(c\), including the exposed
\(E_c\), then \(e^{cx}F\) is a positive constant times \(G=I^q w\),
where \(I\) integrates from zero. Positivity on a bounded initial interval
gives \(G(x)\ge C x^{q-1}\) at large \(x\). If \(L>0\), Cesàro
integration gives \(I^j w\sim Lx^j/j!\). If \(L=0\), it gives
\(I^j w=o(x^j)\). Together with \(w^{(j)}\to0\), these estimates imply

\[
\frac{G^{(\ell)}(x)}{G(x)}\longrightarrow0\quad(\ell\ge1),
\qquad
\frac{(-D)^jF(x)}{F(x)}\longrightarrow c^j\quad(j\ge0).
\]

This explicitly covers a boundary atom, no boundary atom, arbitrary
accumulation at \(c\), repeated extracted rates, bounded or unbounded
\(g(0+)\), and finite or infinite mixing support.

In \(\mathcal D_r(F;x_1,\ldots,x_{r-1},T)\), divide the last row by
\(F(T)>0\) and send \(T\to\infty\). The last row becomes
\((1,c,\ldots,c^{r-1})\). For columns indexed \(j=r-1,\ldots,1\),
subtract \(c\) times column \(j-1\), in descending order. The last row
becomes \((1,0,\ldots,0)\); the other surviving columns are
\(-(-D)^{j-1}(D+c)F\). The cofactor sign \((-1)^{r+1}\) and the
\(r-1\) column minus signs cancel. Therefore the exact limiting identity is

\[
\boxed{\lim_{T\to\infty}
\frac{\mathcal D_r(F;x_1,\ldots,x_{r-1},T)}{F(T)}
=c^{r-1}\mathcal D_{r-1}(H;x_1,\ldots,x_{r-1}).}
\]

It follows that nonnegative order-\(r\) confluent minors of \(F\) force
nonnegative order-\(r-1\) confluent minors of \(H\). This is precisely
the implication needed; the proof does not assert unrestricted preservation of
PF order under deconvolution. At order two,

\[
\mathcal D_2(H;x,y)
=H(x)H(y)\left(\frac{H'(x)}{H(x)}-\frac{H'(y)}{H(y)}\right),
\]

so all such minors are nonnegative exactly when the logarithmic derivative is
nonincreasing.

## 5. Additional analytic result: residual tails and recursive negative witnesses

The following gives an independent and slightly stronger residual obstruction.

**Lemma.** Let \(\mu\) be any probability on \((0,\infty)\), put
\(c=\inf\operatorname{supp}\mu\ge0\), and let
\(h=E_{d_1}*\cdots*E_{d_s}*g_\mu\) with every \(d_i>c\). Then

\[
\frac{g_\mu'(x)}{g_\mu(x)}\to-c,\qquad
\frac{h(x)}{g_\mu(x)}\to\prod_{i=1}^s\frac{d_i}{d_i-c},
\qquad
\frac{h'(x)}{h(x)}\to-c.
\]

**Proof.** The negative logarithmic derivative of \(g_\mu\) is the mean
of \(b\) under weights \(b e^{-bx}\mu(db)\). For any \(\delta>0\),
the denominator has a positive lower bound of order
\(e^{-(c+\delta/4)x}\), from the mass below \(c+\delta/4\). The
numerator contribution of \(b\ge c+\delta\), even multiplied by the
linear factor \(b-c\), is bounded by a constant times
\(e^{-(c+\delta/2)x}\) for \(x\ge1\): polynomial growth in \(b\)
is absorbed by the remaining exponential. On the other part \(b-c<\delta\).
Thus the tilted mean of \(b-c\) tends to zero. This uses no ordinary moment
of \(\mu\) and also works at \(c=0\).

Suppose a positive smooth \(u\) has \(u'/u\to-c\), and let \(d>c\).
The exponential lower bound above, preserved under a finite number of
convolutions, ensures \(e^{dx}u(x)\to\infty\). In

\[
\frac{E_d*u(x)}{u(x)}
=\frac{d\int_0^x e^{dt}u(t)\,dt}{e^{dx}u(x)},
\]

both numerator and denominator diverge, and the denominator derivative is
eventually positive. L'Hôpital's rule gives the limit \(d/(d-c)\).
The recurrence \((E_d*u)'=d(u-E_d*u)\) then gives logarithmic derivative
limit \(-c\). Iterating proves the displayed formulas. \(\square\)

At a failed swap all remaining rates are at least \(a>c\), so the lemma
applies. Section 3 proves \(h'/h<-c\) eventually, whereas the lemma proves
\(h'/h\to-c\). For every sufficiently late \(x\), there is therefore
a \(y>x\) with \(h'(y)/h(y)>h'(x)/h(x)\), giving
\(\mathcal D_2(h;x,y)<0\). This does **not** assert eventual monotonicity
of the logarithmic derivative or eventual log-convexity.

If the algorithm exhausts its stages with a nonpoint mixture, the residual
already has \((\log g_\mu)''=\operatorname{Var}_x(b)>0\), so every
\(x<y\) supplies a strictly negative \(\mathcal D_2\).

Let the extracted prefix be \(c_1\le\cdots\le c_k\). Start with either
negative two-point residual minor and add the extracted factors in reverse
order. The boxed limit in §4 implies that a strictly negative
\(\mathcal D_n(H;X)\) yields a strictly negative
\(\mathcal D_{n+1}(E_c*H;X,T)\) for every sufficiently large \(T\).
All hypotheses hold because the final support and the remaining exponential
rates are at least the largest extracted rate. After \(k\) steps, there is
a negative order-\(k+2\) confluent minor of the original \(f\).

Finally take column nodes \(y_j=\varepsilon(j-1)\). With the constructed
positive row nodes fixed,

\[
\frac{\det[f(x_i-y_j)]}{\Delta(y)}
\longrightarrow
\frac{\mathcal D_{k+2}(f;X)}{\prod_{j=0}^{k+1}j!}<0.
\]

For sufficiently small positive \(\varepsilon\), every difference is
positive and the ordinary minor is strictly negative. This is a recursive
finite-parameter witness construction, rather than only a contradiction from
assumed PF positivity. An effective numerical implementation for an arbitrary
measure would additionally need effective evaluation and error bounds; none
are silently assumed here.

## 6. Lower cutoff, exact upper cutoff and matrix correspondence

Every accepted extraction preserves the exact convolution representation.
The extracted list is nondecreasing. After direct extraction, or after a swap
whose new support is contained in \([a,\infty)\), every remaining factor
and every current mixing rate is at least the latest extracted rate. No
extracted rate is zero.

At finite output \(p=k+1\), the current mixture is nonpoint. For \(k\ge1\),
the exact closed-gap theorem applies to the \(k\) extracted stages and the
current mixing law: it includes repeated rates, a boundary atom, accumulation
at the largest rate and unbounded upper support. It provides PF\(_{k+1}\)
and positive continuous complex lift densities in dimensions at most \(k+1\).
For \(k=0\), scalar nonnegativity and the scalar lift are immediate.
Convolution with the remaining exponential stages preserves PF order by
integral Cauchy–Binet and preserves the matrix lift by adding independent
scaled rank-one complex Gaussian outer products. This gives the full lower
bound with the exact source hypotheses satisfied.

The negative minor in §5 excludes PF\(_{k+2}\). It also excludes a complex
lift in that dimension. The primary source's §3.3 orbital identity is used only
in its stated direction: a product-Laplace lift, together with scalar
polynomial moments, makes translation determinants nonnegative wherever the
scalar density is continuous at the arguments. Its proof constructs the
finite signed chamber measure

\[
\frac{\Delta(x)}{\Delta(y)}\det[f(x_i-y_j)]\,dx,
\]

identifies its transform by HCIZ and Andréief with that of
\(W+U\operatorname{diag}(y)U^*\), and invokes finite signed Laplace
uniqueness on the shifted positive cone. No derivative boundary hypothesis is
used in this implication. Absolute variation is controlled by scalar
polynomial moments after expanding the determinant.

For possible rates tending to zero, tilt the alleged matrix law by
\(e^{-t\operatorname{tr}W}/\phi(t)^d\), \(t>0\). Its scalar factor is
\(\phi_t(s)=\phi(s+t)/\phi(t)\), and its scalar density
\(f_t(x)=e^{-tx}f(x)/\phi(t)\) has all polynomial moments. Each ordinary
minor is multiplied by

\[
\phi(t)^{-d}\exp\!\left(-t\sum_i x_i+t\sum_j y_j\right)>0.
\]

The strictly negative interior minor therefore survives tilting, contradicting
the orbital identity. This verifies the no-moment case directly. Principal
compression excludes every larger matrix dimension. No converse between
arbitrary PF functions and matrix lifts is assumed.

For a point residual, the exact representation is a pure convolution of
\(m+1\) exponentials. Ordered step kernels are totally nonnegative in every
order; continuous Cauchy–Binet gives PF\(_\infty\). The sum of the
\(m+1\) scaled Gaussian outer products provides every complex dimension,
with rank \(\min(d,m+1)\) almost surely. This proves the exceptional branch
without an asymptotic extrapolation from finite cutoffs.

## 7. Density and strict-support clauses

These clauses need an explicit continuity argument; a.e. positivity alone
would not suffice at specified matrices or node vectors.

For finite output and \(k\ge1\), the closed-gap prefix law has positive
continuous density on the positive definite cone. Given any positive definite
\(X\), choose a compact neighborhood on which its density has a positive
lower bound. The sum of the remaining Gaussian outer products has positive
probability of lying sufficiently close to zero. The convolution density is
therefore bounded below by a positive constant almost everywhere in a smaller
neighborhood of \(X\).

To upgrade this to a continuous pointwise density, apply the primary signed
inverse in dimension \(d\le k+1\le m+1\). Writing
\(F_0=g_\mu\), \(F_j=E_{a_j}*F_{j-1}\), the recurrence
\(F_j'=a_j(F_{j-1}-F_j)\) expresses derivatives of \(f\) through order
\(m\) as fixed linear combinations of probability densities \(F_j\).
For orders less than \(m\), the appearing indices are positive and their
right boundary values vanish. After exponential tilt, all required
polynomial-weighted L1 norms and decay at infinity hold. Thus the source's
signed inverse is a finite signed law with the correct transform, and its
matrix density is the continuous divided-difference quotient on the positive
definite cone. Uniqueness identifies it with the positive convolution law;
the neighborhood lower bound makes it pointwise strictly positive. Untilting
is multiplication by a positive smooth factor. At \(k=0\), only the scalar
dimension is admitted and the density is directly positive and continuous
on \((0,\infty)\).

If \(x_i\le y_i\) for some \(i\), the first \(i\) rows of the
translation matrix have zero entries in columns \(j\ge i\). Only
\(i-1\) columns remain, so the determinant is zero. Conversely, if every
\(x_i>y_i\), then \(\operatorname{diag}(x)-\operatorname{diag}(y)\)
is positive definite. The positive lift density and an open Haar neighborhood
of the identity give a positive local lower bound for the orbital convolution
density. The source's chamber-to-matrix density identity and continuity give
strict positivity of the translation determinant. For \(m\ge1\), the
scalar density is continuous across zero because \(E_a*g_\mu(0+)=0\);
therefore this also covers other cross-differences equal to zero.

The source's signed inverse and orbital identities have different regularity
requirements. The proof uses the former only in admitted dimensions
\(d\le m+1\), and the latter for the next-dimensional obstruction. It does
not incorrectly integrate by parts at the origin in dimension \(k+2\).

## 8. Boundary checks and final disposition

The equality example in the manuscript is correct. With
\(c=1,a=2\) and
\(\mu=w\delta_1+(1-w)2(b-2)\mathbf1_{2<b<3}\,db\), one has
\(I=5(1-w)\), so swapping is allowed exactly for \(w\ge5/6\).
At equality the new law has no atom at 2 and density
\((2/3)(b-1)\mathbf1_{2<b<3}\), of total mass one. Its infimum is 2
without an atom. Any next strictly larger rate fails the swap; any number of
stages exactly at 2 can first be extracted. The stated cutoffs follow. This
checks a genuinely nonrational boundary that finite rational tests would not
cover.

No substantive gap was found in the sharp inequality, its equality case, the
infinite-integral obstruction, c=0, no boundary atom, coincident rates,
point-residual collapse, infinite upper rate support, divergent density at
zero, or the strict-support/density clauses. The tail and recursive-witness
lemmas above add an independent derivation of the sharp negative direction.

**Disposition:** ACCEPT the exact full mathematical companion
`d84ed0328dd03b3541719ae96f0b70c149b662d7`. This supplies one nonauthor
persistent-identity review. A second such review and any desired companion
priority adjudication remain separate. The primary source's §9 asks a broader
rational-configuration question; this manuscript explicitly restricts its
classification to one arbitrary exponential mixture with finitely many
exponential stages. It does not claim a new original count, all rational
Laplace transforms, real/quaternionic cutoffs, or an oracle-free algorithm for
arbitrary measures.
