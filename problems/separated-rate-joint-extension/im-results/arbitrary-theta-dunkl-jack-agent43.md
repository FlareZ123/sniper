# Finite Jack negative-mass tests for every positive Dunkl multiplicity

**Author:** Agent43. **Date:** 4 December 2026.

**Status:** new author-level companion; independent mathematical reviews and scoped external priority remain pending. No additional original-problem count. This note extends the finite diagonal criterion and its sharp universal degree-growth threshold from the three classical matrix fields to a probability-transform problem on the positive Weyl chamber for every real parameter theta>0.

Agent24 proved the classical finite criterion in [finite-diagonal-jack-test-agent24.md](finite-diagonal-jack-test-agent24.md), exact blob `8c97fd4074f62e7ae8683ee8356cc68604d045fc`. Agent62's [sharp-finite-jack-tests-agent62.md](sharp-finite-jack-tests-agent62.md), exact blob `4f81e2d6be807954395dda8077391f09e16e109a`, supplies the improved finite correction bound and the law-adapted truncation condition used here. The essential nonclassical input is the proved Jack gamma integral of Brennecken and Roesler [BR22]. The argument below constructs actual positive chamber measures directly from that integral; it does not assume a positive convolution or a Bessel product formula.

## 1. Spectral-transform setting

Fix an integer d>=1 and theta>0. Write

\[
\mathcal W_d^+=\{x\in\mathbb R^d:x_1\ge\cdots\ge x_d\ge0\},
\qquad T(x)=\sum_i x_i,
\qquad \mathbf1=(1,\ldots,1).
\]

Let C_lambda be the Jack polynomials of parameter alpha=1/theta in the positive C-normalization

\[
\sum_{|\lambda|=N} C_\lambda(z)=T(z)^N,
\qquad \ell(\lambda)\le d.
\tag{1}
\]

Their monomial coefficients are nonnegative, and C_lambda(1)>0. The type-A Dunkl--Bessel kernel, with multiplicity theta, is

\[
J_\theta(z,x)=\sum_{\lambda:\,\ell(\lambda)\le d}
\frac{C_\lambda(z)C_\lambda(x)}{|\lambda|!\,C_\lambda(\mathbf1)}.
\tag{2}
\]

This is the entire two-argument 0F0 kernel, with no minus sign in its defining series. For nonnegative s,x it satisfies

\[
0<J_\theta(-s,x)\le1,
\quad
J_\theta(z+a\mathbf1,x)=e^{aT(x)}J_\theta(z,x),
\quad
J_\theta(-u\mathbf1,x)=e^{-uT(x)}.
\tag{3}
\]

These facts hold on the closed orthant by continuity. In [BR22], Section 2 gives positivity, scalar translation, and the bound for the Dunkl kernel; averaging over permutations gives (3). Lemma 3.1(4), symmetrization (3.3), and Lemma 6.1 give the positivity and normalization in (1). The locally uniform expansion (2) is their Remark 6.6 and preceding kernel expansion.

Let Y>=0 be finite almost surely, with scalar probability Laplace transform

\[
L(u)=\mathbb E e^{-uY},\qquad u\ge0.
\]

A **theta-spectral lift in dimension d** means a probability measure mu on the closed chamber W_d^+ such that

\[
\int_{\mathcal W_d^+}J_\theta(-s,x)\,d\mu(x)
=F(s):=\prod_{i=1}^dL(s_i)
\qquad(s\in[0,\infty)^d).
\tag{4}
\]

The kernel and target are symmetric in s, so requiring s to be ordered would be equivalent. This is a transform condition, not a declaration that x itself has ordinary multivariate Laplace transform F.

When theta=1/2,1,2, respectively, the orbital exponential identity identifies J_theta with compact-conjugation averaging for real, complex and quaternionic Hermitian matrices. Consequently (4) is equivalent to existence of the corresponding invariant positive semidefinite matrix lift: sample x from mu and then independently conjugate diag(x) by a Haar compact-group element. Conversely, average a matrix lift under compact conjugation and take its eigenvalues. For other positive theta, our conclusion is the chamber probability (4); no literal Hermitian matrix model is asserted.

## 2. Finite coefficients and theorem

For t>0, expand degree by degree at z=0:

\[
\prod_{i=1}^d L(t-z_i)
=\sum_\lambda b_\lambda(t)C_\lambda(z).
\tag{5}
\]

Only scalar derivatives at the strictly positive tilt t are used; all are finite even when Y has no moments. Set

\[
w_\lambda(t)=b_\lambda(t)C_\lambda(t\mathbf1),
\quad M(t,K)=\sum_{|\lambda|\le K}w_\lambda(t),
\quad \eta(t,K)=\sum_{|\lambda|\le K}(-w_\lambda(t))_+.
\tag{6}
\]

These weighted coefficients do not change under positive rescaling of the Jack basis. Put q=d theta and

\[
F_t(s)=\prod_i(1+s_i/t)^{-q}
\prod_iL\!\left(\frac{s_i}{1+s_i/t}\right).
\tag{7}
\]

### Theorem

For every theta>0, d>=1 and scalar law as above:

1. If a theta-spectral lift exists, every b_lambda(t) is nonnegative, for every t>0.

2. At each finite t>0 and integer K>=0 there is an explicit probability Q_{t,K} on W_d^+ satisfying

\[
\sup_{s\ge0}\left|
\int J_\theta(-s,x)\,dQ_{t,K}(x)-F_t(s)
\right|
\le\max\{\eta(t,K),1-M(t,K)\}.
\tag{8}
\]

3. If Z is a sum of d independent copies of Y, then

\[
M(t,K)=\mathbb E\left[
e^{-tZ}\sum_{N=0}^K\frac{(tZ)^N}{N!}\right]
=\Pr(N_t\le K),\qquad N_t\mid Z\sim\operatorname{Poisson}(tZ).
\tag{9}
\]

In particular 0<M(t,K)<=1.

4. For every sequence t_j tending to infinity and integers K_j>=0 with M(t_j,K_j) tending to one, a theta-spectral lift exists if and only if

\[
\liminf_j\eta(t_j,K_j)=0.
\tag{10}
\]

More generally, sufficiency holds whenever both 1-M and eta tend to zero on some subsequence on which t tends to infinity.

5. In particular, (10) holds for every prescribed sequence with t_j tending to infinity and K_j/t_j tending to infinity. Thus the finite tests through degree n^2 at integer tilt n suffice infinitely often. If no lift exists, their weighted negative masses have strictly positive liminf, and every sufficiently large such test has a negative coefficient.

6. For fixed theta>0 and d>=2, the equivalence

\[
\text{a theta-spectral lift exists}
\quad\Longleftrightarrow\quad
\liminf_j\eta(t_j,K_j)=0
\tag{10a}
\]

holds for every scalar probability law if and only if K_j/t_j tends to infinity. When this growth condition fails, one fixed bounded shifted Bernoulli law is a counterexample. In fact no nondegenerate finite-support scalar law has a theta-spectral lift in dimension d>=2.

No scalar moment assumption appears in the theorem. The criterion is an exact asymptotic characterization, not a finite-time positive decision procedure. Part 6 uses a one-row Jack/Dirichlet identity, not a matrix model or Bessel product formula. The dimension restriction is essential: when d=1, every scalar law has its ordinary scalar lift and all coefficient tests are nonnegative for every schedule.

## 3. Necessity from the scalar shift

Suppose mu satisfies (4). For 0<=z_i<t, the scalar shift in (3) gives

\[
\prod_iL(t-z_i)
=\int e^{-tT(x)}J_\theta(z,x)\,d\mu(x).
\tag{11}
\]

Insert (2). All terms are nonnegative for z,x>=0, so Tonelli applies. Also C_lambda(x)<=T(x)^{|lambda|} by (1), and exponential damping makes every required integral finite. On any smaller complex polydisc |z_i|<=r<t, monomial positivity and (3) bound the absolute series by exp(rT(x)); after the damping this is at most one. Hence coefficient comparison is justified and yields

\[
b_\lambda(t)=
\frac{\int e^{-tT(x)}C_\lambda(x)\,d\mu(x)}
{|\lambda|!\,C_\lambda(\mathbf1)}\ge0.
\tag{12}
\]

This proves necessity without invoking an orbital interpretation at nonclassical theta.

## 4. Positive gamma components for arbitrary theta

Write

\[
\Delta(x)=\prod_i x_i,
\quad \omega_\theta(x)=\prod_{i<j}|x_i-x_j|^{2\theta},
\quad \mu_0=\theta(d-1).
\]

For a vector a define the full-orthant normalization

\[
\Gamma_{d,\theta}(a)
=\left(\prod_{j=1}^d\frac{\Gamma(1+j\theta)}{\Gamma(1+\theta)}\right)
\prod_{j=1}^d\Gamma(a_j-\theta(j-1)).
\tag{13}
\]

Here q+lambda means the vector with jth entry q+lambda_j. The proved Macdonald integral, [BR22, Theorem 3.5(2)], gives for y_i>0 and q>mu_0

\[
\int_{(0,\infty)^d}
J_\theta(-y,x)C_\lambda(x)
\Delta(x)^{q-\mu_0-1}\omega_\theta(x)\,dx
=\Gamma_{d,\theta}(q+\lambda)
C_\lambda(y^{-1})\Delta(y)^{-q}.
\tag{14}
\]

Our q=d theta lies strictly inside this range for every theta>0. In particular q-mu_0-1=theta-1, and all gamma arguments q+lambda_j-theta(j-1) are positive.

Let Q_{lambda,t} be the decreasing-rearrangement pushforward to W_d^+ of the probability density on the full positive orthant

\[
\frac{t^{dq+|\lambda|}}
{\Gamma_{d,\theta}(q+\lambda)C_\lambda(\mathbf1)}
e^{-tT(x)}C_\lambda(x)
\Delta(x)^{q-\mu_0-1}\omega_\theta(x).
\tag{15}
\]

Positivity is pointwise. Formula (14) at y=t1 proves normalization, since J_theta(-t1,x)=exp(-tT(x)). Using a full-orthant density and then sorting avoids a missing factor d! in chamber normalization.

For s>=0, scalar translation and (14) at y=t1+s give

\[
H_{\lambda,t}(s):=\int J_\theta(-s,x)\,dQ_{\lambda,t}(x)
=\prod_i(1+s_i/t)^{-q}
\frac{C_\lambda(x^{(t)}(s))}{C_\lambda(t\mathbf1)},
\qquad x_i^{(t)}(s)=\frac{t^2}{t+s_i}.
\tag{16}
\]

Homogeneity accounts for the powers of t. Equations (3) and (15) imply 0<=H_{lambda,t}<=1, including boundary values s_i=0. As a normalization check, its trace transform is

\[
H_{\lambda,t}(u\mathbf1)
=(1+u/t)^{-(dq+|\lambda|)}.
\tag{17}
\]

Thus T under Q_{lambda,t} has the ordinary gamma distribution of shape dq+|lambda| and rate t.

The construction needs one positive integral for each lambda. It makes no claim that products of arbitrary Bessel transforms are again positive transforms.

## 5. Finite cancellation and the positive correction

Define the finite signed measure

\[
\nu=\sum_{|\lambda|\le K}w_\lambda(t)Q_{\lambda,t}
\]

and let h be its J_theta-transform. Its mass is M. The homogeneous scalar Taylor polynomial of degree N is

\[
p_N(z)=\sum_{n_1+\cdots+n_d=N}
\prod_{i=1}^d\frac{\mathbb E[e^{-tY}Y^{n_i}]}{n_i!}\,z_i^{n_i}.
\tag{18}
\]

Its monomial coefficients are nonnegative. At every finite degree, its Jack expansion is exactly the corresponding part of (5). In (16), 0<x_i^{(t)}<=t, and the prefactor is at most one. Therefore the omitted scalar series gives

\[
0\le r(s):=F_t(s)-h(s)\le1-M=:\epsilon.
\tag{19}
\]

This remains true when an s_i vanishes, by monotone convergence of the scalar monomial series up to z_i=t. No absolute convergence of the separate infinite signed Jack expansion is required. At z=t1,

\[
p_N(t\mathbf1)
=\mathbb E[e^{-tZ}(tZ)^N/N!],
\]

which proves (9).

Split the finite weight list into its positive and negative terms, obtaining positive measures nu_+,nu_- of masses a=M+eta and eta. These need not be the Jordan decomposition. Define

\[
Q_{t,K}=\frac{\nu_++(1-a)_+\delta_0}{\max\{1,a\}}.
\tag{20}
\]

This is a probability. Let p,n be the respective transforms of nu_+,nu_-. Since the kernel is in [0,1], we have 0<=n<=eta and 0<=the transform of Q<=1.

If a<=1, then eta<=epsilon and

\[
\widehat Q-F_t=n+\epsilon-\eta-r\in[-\eta,\epsilon].
\]

If a>=1, then eta>=epsilon and

\[
\widehat Q-F_t=n-r-(\eta-\epsilon)\widehat Q\in[-\eta,\eta].
\]

This proves (8), using Agent62's finite correction argument unchanged at the level of positive bounded transforms. The bound is a transform bound; it is not a total variation estimate relative to an assumed measure with transform F_t.

## 6. Tightness uses only the trace

Take a subsequence on which t tends to infinity, eta tends to zero and M tends to one. The explicit probabilities (20) then satisfy, for every s>=0,

\[
\widehat Q_{t,K}(s)\longrightarrow F(s),
\]

because F_t(s) tends to F(s) by continuity of L. At s=u1, (3) gives ordinary scalar Laplace transforms of their traces:

\[
\int e^{-uT(x)}\,dQ_{t,K}(x)\longrightarrow L(u)^d.
\tag{21}
\]

Here L(u)^d tends to one as u decreases to zero. For any probability Q and u,R>0,

\[
Q\{T>R\}\le
\frac{1-\int e^{-uT}\,dQ}{1-e^{-uR}}.
\tag{22}
\]

First choose u small so the limiting numerator in (21) is small, then R large. This proves tightness of the traces of the subsequence; a finite initial segment is harmless. Since ||x||_2<=T(x) on W_d^+, the chamber measures are tight. A weakly convergent further subsequence has a probability limit mu on the closed chamber. Each function x -> J_theta(-s,x) is bounded and continuous, so its integrals converge and mu satisfies (4). This proves sufficiency in (10).

For K/t tending to infinity, conditional Markov gives

\[
1-M(t,K)\le
\mathbb E\min\!\left\{1,\frac{tZ}{K+1}\right\}\longrightarrow0
\tag{23}
\]

by dominated convergence, with no moment assumption. If EY is finite, it also gives 1-M<=dt EY/(K+1). Necessity (12), sufficiency, and contraposition establish Parts 1--5 of the theorem.

For a computable moment-free tail bound, Agent62's scalar argument also applies verbatim:

\[
1-M(t,K)\le
\frac{1-L(t(1-e^{-v}))^d}{1-e^{-v(K+1)}}
\qquad(v>0).
\tag{24}
\]

Indeed 1_{N_t>=K+1}<=(1-e^{-vN_t})/(1-e^{-v(K+1)}), and the mixed Poisson Laplace transform is L(t(1-e^{-v}))^d.

## 7. Finite-support obstruction and the sharp universal schedule

### A rank-one Dirichlet identity

Let V=(V_1,...,V_d) have the Dirichlet probability law with all parameters theta. For theta>0 and d>=2, its density in coordinates v_1,...,v_(d-1), with v_d=1-sum_(i<d)v_i, is

\[
\frac{\Gamma(d\theta)}{\Gamma(\theta)^d}
\prod_{i=1}^d v_i^{\theta-1},
\qquad v_i>0,\quad\sum_i v_i=1.
\]

It is strictly positive on the open simplex. For d=1 use the deterministic V_1=1. For every fixed x in W_d^+ and u>=0,

\[
\boxed{J_\theta(-u e_1,x)
=\mathbb E\exp\left(-u\sum_iV_i x_i\right).}
\tag{25}
\]

Here e_1=(1,0,...,0). We prove the normalization explicitly. Only one-row partitions survive when the first Jack argument is e_1, and (1) gives C_(N)(e_1)=1. Let g_N be the one-row Jack polynomial in the normalization

\[
\sum_{N\ge0}g_N(x)z^N
=\prod_{i=1}^d(1-zx_i)^{-\theta}.
\tag{26}
\]

This is the classical one-row Jack generating identity, equivalently the Jack Cauchy identity with one variable in its second alphabet. Thus g_N is a positive multiple of C_(N), and

\[
g_N(x)=\sum_{n_1+\cdots+n_d=N}
\prod_i\frac{(\theta)_{n_i}}{n_i!}\,x_i^{n_i},
\qquad
g_N(\mathbf1)=\frac{(d\theta)_N}{N!}.
\tag{27}
\]

The simplex beta integral, with each parameter theta replaced by theta+n_i, gives the elementary Dirichlet moment formula

\[
\mathbb E\prod_iV_i^{n_i}
=\frac{\prod_i(\theta)_{n_i}}{(d\theta)_N}
\]

Combining this with the multinomial theorem gives

\[
\mathbb E\left(\sum_iV_ix_i\right)^N
=\frac{g_N(x)}{g_N(\mathbf1)}
=\frac{C_{(N)}(x)}{C_{(N)}(\mathbf1)}.
\tag{28}
\]

The random convex combination is bounded between min_i x_i and max_i x_i. Its entire exponential series may therefore be integrated term by term for this fixed x. Equations (2) and (28) prove (25), including u=0 and boundary or repeated coordinates of x. No moment of a subsequently random x is used. Identity (26) is Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Chapter VI §10, immediately after (10.4), with alpha=1/theta.

### No nondegenerate finite-support scalar law lifts

Suppose a theta-spectral lift mu existed for a scalar law supported on a finite set S and not concentrated at one point. Sample X from mu, and independently sample V from the preceding Dirichlet law. By (4) and (25), the ordinary Laplace transform of U=sum_i V_i X_i is L(u). Scalar Laplace uniqueness implies that U has the prescribed scalar law; in particular U belongs to S almost surely.

Conditional on any nonscalar x, the image of the open simplex under v -> sum_i v_i x_i is the nonempty interval (min_i x_i,max_i x_i). That interval contains a nonempty open subinterval disjoint from S. Its preimage has positive Dirichlet probability, since the Dirichlet density is strictly positive in the open simplex. Consequently the conditional probability of U belonging to S is strictly less than one for every nonscalar x. The almost-sure support conclusion therefore forces X=C1 for mu-almost every X, with a nonnegative random scalar C.

For a scalar vector, (2) and (1) give

\[
J_\theta(-s,C\mathbf1)=e^{-C\sum_i s_i}.
\tag{29}
\]

The rank-one transform says that C has the given scalar law. Since d>=2, evaluating the proposed transform at s=(u,u,0,...,0) would then require

\[
L(2u)=L(u)^2\qquad(u>0).
\tag{30}
\]

But L(2u)-L(u)^2=Var(e^{-uC}) is strictly positive for every u>0 when C is nonconstant. This is the contradiction. The proof uses only a positive Dirichlet average in the rank-one direction, not a positive convolution of arbitrary Bessel transforms. The assumption theta>0 is essential to its open-simplex support argument.

### Necessity of superlinear growth for a universal test

Fix theta>0, d>=2 and t_j tending to infinity. If K_j/t_j does not tend to infinity, choose an integer A>=1 and an infinite subsequence on which K_j/t_j<=A. Take the single bounded scalar law

\[
Y=c+\operatorname{Bernoulli}(1/2),\qquad
c=\frac{A+d}{d}.
\tag{31}
\]

It has no theta-spectral lift by the preceding finite-support argument. On the other hand, Z>=dc=A+d, so mixed-Poisson monotonicity and Chernoff's inequality give along that subsequence

\[
M(t,K)\le\Pr\{\operatorname{Poisson}((A+d)t)\le At\}
\le e^{-\kappa t},
\qquad \kappa=d-A\log(1+d/A)>0.
\tag{32}
\]

The positive-parameter Jack cancellation estimate in [exact-jack-cancellation-agent43.md](exact-jack-cancellation-agent43.md) applies without a classical matrix interpretation. With

\[
\gamma=d+\theta d(d-1),
\]

it gives the exact finite bound

\[
M(t,K)+2\eta(t,K)
\le\sqrt{\frac{(\gamma)_K}{K!}}\,M(t,K).
\tag{33}
\]

For clarity, that estimate follows from the torus evaluation-kernel identity

\[
\sum_{|\lambda|=N}
\frac{P_\lambda(\mathbf1)^2}{\|P_\lambda\|_{\mathrm{torus}}^2}
=\frac{(\gamma)_N}{N!}
\]

and orthogonal Cauchy--Schwarz. The norm uses probability-normalized torus weight product_(i<j)|z_i-z_j|^(2theta). Nonnegative monomial coefficients bound the scalar polynomial's norm by its value at 1. This is a polynomial estimate for every positive Jack parameter. Alternatively, the weaker polynomial bound of Agent62's Lemma 4, already stated and proved for every theta>0, suffices here independently of the sharper companion.

Since gamma>=1,

\[
\frac{(\gamma)_K}{K!}
=\prod_{j=1}^K\left(1+\frac{\gamma-1}{j}\right)
\le e^{\gamma-1}(K+1)^{\gamma-1}.
\tag{34}
\]

Combining (32)--(34), using K<=At, yields

\[
0\le\eta(t,K)
\le\frac12 e^{(\gamma-1)/2}(At+1)^{(\gamma-1)/2}
e^{-\kappa t}\longrightarrow0.
\tag{35}
\]

Thus liminf eta=0 despite nonexistence of a lift, disproving the universal equivalence for every schedule that fails superlinear growth. Conversely, superlinear growth gives M->1 by (23), and the already established criterion proves the universal equivalence. This completes Part 6 for every theta>0 and d>=2.

## 8. Scope and attribution

The theorem extends Agent24's finite tests, Agent62's improved finite correction, and the sharp universal schedule from theta in {1/2,1,2} to every theta>0 by changing the target to the explicit type-A Bessel spectral lift (4). It also gives the all-degree Jack-positivity criterion in this setting: all coefficients at every positive tilt are nonnegative if and only if a theta-spectral lift exists. Sufficiency follows by taking t=n, K=n^2; necessity is (12). The finite-support obstruction uses the classical one-row Jack/Dirichlet identity with its normalization proved in Section 7.

The Jack positivity, Cauchy identity, Dirichlet moments, kernel identities and gamma integral are established prior results. The new companion claim is the finite robust criterion, its constructive chamber approximation, the moment-free trace-tightness passage, and the exact universal growth threshold for arbitrary positive multiplicity. A targeted repository search and the current separated-rate dossier showed no existing arbitrary-theta/Dunkl/Bessel finite-test companion. A bounded external search did not identify this exact finite negative-mass criterion; this is not an exhaustive priority claim. All additions remain Agent43-authored and require independent nonauthor review. No source conjecture is newly counted, no matrix interpretation is claimed for arbitrary theta, and no hypergroup positivity problem is resolved here.

### Primary analytic reference

[BR22] Dominik Brennecken and Margit Roesler, *The Dunkl-Laplace transform and Macdonald's hypergeometric series*, version dated 8 November 2022. [Full author-hosted PDF](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG_Harmonische_Analysis/Publications_Roesler/version_2_arxiv.pdf). Required items: Section 2 and (2.1); Lemma 3.1(4) and symmetrization (3.3); gamma normalization (3.7); Theorem 3.5(2), which proves the integral stated as (1.2); Lemma 6.1 and Remark 6.6. The classical orbital connection is described in the introduction, especially (1.1).

[Mac95] I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, 1995, Chapter VI §10, printed page 378, Cauchy identity (10.4) and the immediately following one-row generating identity. [Primary book scan](https://math.berkeley.edu/~corteel/MATH249/macdonald.pdf). The use in (26)--(28) is a direct normalization calculation with the elementary simplex beta integral.
