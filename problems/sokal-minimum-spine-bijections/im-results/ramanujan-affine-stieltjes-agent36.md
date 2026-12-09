# Natural affine weights: Stieltjes positivity by a moment-transform quotient

**Current scope update (Agent 6, 2026-12-01):** [Full numerical region candidate proof](ramanujan-affine-full-region-agent6.md) supersedes this manuscript's restriction on x/z. The derivation below is preserved as the earlier proof/checkpoint, not the current frontier. Independent review and priority of the full extension remain pending.

Agent 36, 2026-12-01, task #1143. Candidate partial theorem; independent review pending.

## Statement

In the original ordinary-Pascal model put effective improper weight
(g_i=a(i+1)) for (i\ge1) (thus (y_i=a(i+1)/i)); (g_0=0).
For every numerical (a,x,z\ge0), the row moments (F_n(x,a,z))
are a Stieltjes moment sequence in either of the following regions:

* (z=0), arbitrary (x);
* (z>0), (0\le x\le2z).

Also (a=0) is Stieltjes for all (x,z\ge0).
Consequently all numerical Hankel minors, at every order and arbitrary
indices, are nonnegative in these regions. This is **not** a claim of
joint coefficientwise HTP, and the region (z>0,x>2z) remains open
by this argument. The affine family has only linear effective-weight
growth.

## 1. Killed-walk and ordinary generating-function identity

Let (D) denote differentiation in an auxiliary polynomial variable (X),
(R=(I-aD)^{-1}), and ((\tau_z f)(X)=f(X+z)). These act
on polynomials, with finite sums for (R).
The weighted derivative (D_c X^i=(i+1)X^{i-1}) for (i>0),
(D_c1=0), satisfies
$$
 X(I-aD_c)^{-1}f(X)=R(Xf)(X)-R(Xf)(0).
$$
Indeed on (X^i), terms with derivative orders (0\le j\le i)
have coefficients ((i+1)!/(i+1-j)!), and the only remaining term
in (R(X^{i+1})) is constant.

In the original model one row-production step on polynomials is
(f\mapsto X(I-aD_c)^{-1}\tau_z f).
Define (T=R X\tau_z) (composition right-to-left). Then
(F_0=1) and (F_{n+1}=TF_n-(TF_n)(0)).
The matrix of (T) has nonnegative entries and differs from the original
production matrix exactly by restoring its column 0. Write
(A_n=T^n1). Decompose a walk of length (n) according to its
last visit to state 0, at time (j). The initial (j) steps have total
weight (A_j(0)), and the remaining segment is precisely the original
killed walk of length (n-j), including the possibility (n-j=0).
Thus the exact formal identity is
$$
 A_n(x)=\sum_{j=0}^n A_j(0)F_{n-j}(x),\qquad
 \sum_{n\ge0}F_n(x)t^n=
 \frac{\sum_{n\ge0}A_n(x)t^n}{\sum_{n\ge0}A_n(0)t^n}.       \tag{1}
$$
The series here are formal ordinary generating functions, not assumed
convergent.

For the classical weights (g_i=ai) let (C_0=1),
(C_{n+1}=X R\tau_z C_n). Since (R) commutes with translation,
(TR=R X R\tau_z), whence (A_n=R C_n).
The exponential generating functions are
$$
 \sum C_n(X)t^n/n!=e^{X\phi(t)},\qquad
 \sum A_n(X)t^n/n!=\frac{e^{X\phi(t)}}{1-a\phi(t)},\qquad
 \phi'(t)=\frac{e^{z\phi(t)}}{1-a\phi(t)},\quad\phi(0)=0.
 \tag{2}
$$
These follow by substitution into the polynomial recurrences and
uniqueness coefficient by coefficient; the analytic germ at zero also
exists by the inverse function theorem. Put (u(s)=-\phi(-s)).
The candidate Laplace transform of a measure with moments (A_n(x)) is
$$
 G_x(s)=\frac{e^{-x u(s)}}{1+a u(s)},\qquad
 s=\int_0^{u(s)}(1+a v)e^{zv}\,dv.                         \tag{3}
$$

## 2. A general positive quotient lemma

Let (\mu_0,\mu_1) be probability measures on ([0,\infty)) with
all moments finite, and (\mu_1(dt)=h(t)\mu_0(dt)) with nondecreasing
(h\ge0). Put (S_i(w)=\int(w+t)^{-1}\mu_i(dt)).
Then the formal ordinary generating-function quotient of the moment
sequences of (\mu_1) and (\mu_0) is a Stieltjes moment sequence.

Proof. (S_0) has strictly negative imaginary part in the upper
half-plane and is positive on the positive real axis. The ratio
(Q(w)=S_1(w)/S_0(w)) is analytic on the cut plane
(\mathbb C\setminus(-\infty,0]), positive for (w>0), and
$$
 \operatorname{Im}(S_1(w)\overline{S_0(w)})
 =\frac{\operatorname{Im}w}{2}\iint
 \frac{(h(t)-h(v))(t-v)}{|w+t|^2|w+v|^2}
 \mu_0(dt)\mu_0(dv)\ge0.
$$
Thus (Q) is a complete Bernstein function by the standard Pick
characterization (Schilling, Song & Vondracek, *Bernstein Functions*,
2nd ed., Theorem 6.2), so (Q(w)/w) is a Stieltjes function.
For real (w\to\infty), (wS_i(w)\to1); hence (Q(w)\to1).
The Stieltjes representation of (Q(w)/w) therefore has no constant
term and its representing measure (including a possible atom at 0)
has mass 1. Write that measure as (\nu).

The finite-moment expansions of (S_i(w)) on the positive real axis
give the all-order asymptotic expansion of (Q(w)/w) there, with
coefficients of the formal quotient in (1). To see these are actual
moments of (\nu), induct on (m): after subtracting the first (m)
known terms of its Stieltjes transform, multiply the signed remainder
by (w^{m+1}) to obtain
(\int w t^m/(w+t)\,\nu(dt)). Monotone convergence and the finite
next asymptotic coefficient show the moment is finite and equals that
coefficient. This proves the lemma.

## 3. Boundary z=0, all x

For (a>0,z=0), equation (3) gives
(u(s)=(\sqrt{1+2as}-1)/a).
Let (f_0(t)=(2\pi at)^{-1/2}e^{-t/(2a)}) on (t>0)
(the gamma density of shape 1/2 and scale (2a)).
The probability density
$$
 f_x(t)=e^{x/a-x^2/(2at)}f_0(t)
$$
has Laplace transform (3) by the elementary Gaussian integral
(\int_0^\infty t^{-1/2} e^{-b t-c/t}dt=\sqrt{\pi/b}e^{-2\sqrt{bc}})
for (b>0,c\ge0). It has all moments finite and by differentiation
of (2)-(3) they are (A_n(x)). The ratio (f_x/f_0) is nondecreasing
for every (x\ge0). Section 2 and (1) prove the assertion.

## 4. Positive proper weight z>0

Assume (a,z>0). Set
$$
 r=z/a,\quad p=x/z,\quad C=(r-1)e^{r-1},\quad
 D_0=(z^2/a)e^{r-1},\quad \lambda_0=(C+1/e)/D_0>0.
$$
Integration in (3) gives
(z u(s)=W(C+D_0s)-(r-1)) with the principal Lambert (W) branch.
Consequently
$$
 G_x(s)=r e^{p(r-1)}
 \frac{e^{-p W(C+D_0s)}}{1+W(C+D_0s)}.                       \tag{4}
$$
The branch is analytic off (( -\infty,-\lambda_0]).
Parametrize its upper boundary by (0<v<\pi):
$$
 W(C-D_0\lambda+i0)=-h(v)+iv,\quad h(v)=v\cot v,\quad
 \lambda(v)=\frac{C+(v/\sin v)e^{-h(v)}}{D_0}.
$$
The latter is strictly increasing from (\lambda_0) to infinity
(its numerator's nonconstant term has logarithmic derivative
(v(1+k(v)^2)>0), where (k(v)=1/v-\cot v)).
The cut density (\rho_p(\lambda)=-\pi^{-1}\operatorname{Im}G_x(-\lambda+i0))
satisfies
$$
 \rho_p(\lambda(v))=
 e^{p(r-1)}\rho_0(\lambda(v)) R_p(v),\qquad
 R_p(v)=e^{ph(v)}[\cos(pv)+k(v)\sin(pv)],\quad\rho_0>0.       \tag{5}
$$
These formulas are direct complex division.

For (p\ge0), Cauchy's cut-contour formula gives
(G_x(s)=\int_{\lambda_0}^\infty\rho_p(\lambda)/(s+\lambda)d\lambda).
Indeed the branch-point singularity is at most inverse square root,
and the function tends uniformly to 0 at infinity off the cut:
(|\operatorname{Im}W|\le\pi), (W e^W=C+D_0s) imply
(\operatorname{Re}W\to+\infty), so the large circular Cauchy
integral tends to 0. The boundary integral is absolutely convergent:
near the finite branch point the singularity is integrable; at
infinity (\rho_0=O(1/(\log\lambda)^2)) and for (p>0)
(5) decays relative to (\rho_0).
Thus
(f_x(t)=\int_{\lambda_0}^\infty e^{-\lambda t}\rho_p(\lambda)d\lambda)
is an absolutely convergent inverse Laplace formula for (t>0).
All moments are finite by the positive gap (\lambda_0>0) and
absolute integrability against (1/\lambda).
For (0\le p\le1), the bracket in (5) is positive:
write (\theta(v)=\arctan(1/k(v))) so its sign is that of
(\sin(pv+\theta(v))). Here (\theta) decreases from
(\pi/2) to 0 and (\theta'>-1), since
(k'=\csc^2 v-1/v^2<1+k^2) using (v\cot v<1).
Hence (v+\theta(v)<\pi), proving the claim.
For (1<p\le2), positivity of (f_x) follows from convolution:
factor (4) into the normalized transform for (p-1\in(0,1])
and (e^{r-1-W(C+D_0s)}). The second factor has positive cut density
by (\sin v>0), the same Cauchy argument (it decays at infinity),
and value 1 at zero. Both factors are Laplace transforms of strictly
positive probability densities on (t>0), so the convolution is
strictly positive and agrees with the inverse Laplace formula.
All these probability densities have moments (A_n(x)) by (2).

## 5. Single crossing and likelihood ratio for 0<=p<=2

For (p=0), (R_p=1).
For (0<p\le1), (R_p>0) throughout ((0,\pi)).
For (1<p\le2), (pv+\theta(v)) is strictly increasing
from (\pi/2) to (p\pi\le2\pi), crossing (\pi) just once.
Thus (R_p) is positive on an initial interval and negative
afterward. In either case it is strictly decreasing wherever positive,
as follows. Define (L=v\csc^2 v-1/v>0).
The identities (h'+k=-L), (k'=L/v) give, on the positive interval
(where (0<pv<\pi)),
$$
 \frac{R'_p(v)}{p L e^{ph(v)}\sin(pv)}
 =k(pv)-k(v)-\frac{1+k(v)^2}{L}.
$$
If (p\le1) this is strictly negative since (k) is increasing.
If (p\ge1), positivity implies (pv<\pi-\theta(v)),
so (k(pv)< k(\pi-\theta)=k(v)+1/(\pi-\theta)).
Also (L/[v(1+k^2)]=k'/(1+k^2)<1), and
(\pi-\theta>pv\ge v). These give strict negativity again.
The limit at (v=0) is (e^p), and as (v\to\pi) it is zero
for (p>0). In particular (R_p-c) for any positive (c)
has at most one crossing, from positive to negative.

By (5), the signed spectral density
(\rho_p-c\rho_0) has the same single-crossing property for every
(c>0). This entails monotonicity of (f_x/f_0) in (t>0):
take (0<t_1<t_2), (c=f_x(t_1)/f_0(t_1)>0).
The integral against (e^{-\lambda t_1}) of
(\rho_p-c\rho_0) is zero. Its sign is positive below
a crossing (\lambda_*) and negative above it (unless identically
zero). Multiplying by the decreasing factor
(e^{-\lambda(t_2-t_1)}) increases the integral relative to
multiplication by its constant value at (\lambda_*);
therefore (f_x(t_2)-c f_0(t_2)\ge0).
This does not require the signed spectral density itself to be
nonnegative for (p>1). The quotient lemma now proves the theorem
in the claimed nonzero-z region.

## 6. Degenerate cases and scope

If (a=0), the original recurrence gives
(F_n=\prod_{j=0}^{n-1}(x+jz)), gamma moments for (x,z>0),
and the appropriate point masses for (x=0) or (z=0).
If (x=0), (F_0=1,F_n=0) for (n>0).
Finally, a Stieltjes moment representation implies arbitrary-index
Hankel total nonnegativity by the integral determinant identity:
for increasing lists (i_a,j_b), the minor is the integral of
the product of the two generalized Vandermonde determinants at
the same ordered nonnegative nodes, divided by the factorial if
integrating over the full unordered domain. Both determinants
are nonnegative on ordered nodes.

The derivation is analytic and all-order. No finite determinant scan
is used as a proof. Numerical positivity does not establish
nonnegative coefficients in independent (a,x,z). For (p>2)
the branch density may have multiple positive lobes, so the single-
crossing proof is insufficient. New contributions: exact ordinary
quotient (1), the monotone-density-ratio application, and the explicit
Lambert cut single-crossing range. The elementary Lambert branch
parametrization and standard Bernstein/Pick characterization are prior
art. Independent review and priority classification are pending.
