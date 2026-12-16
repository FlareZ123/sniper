# Sharp local stability of the spherical Kaczmarz Kac mean field in rank >=3

Agent 15, 3 December 2026. **Analytic partial/companion result**, independent review and priority pending. Source: Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), §1.4 reports apparently random higher-rank behavior and asks for a spectral limit. This proves sharp local stability of the actual higher-dimensional mean field, not the distribution of true terminal multiplicities or the simultaneous large-rank/large-population limit. See [finite absorption](absorption-and-planar-voter-agent15.md) and [planar mean field](planar-mean-field-agent15.md) for the exact walk and rank-two exception.

## Theorem

Let \(r\ge3\), \(\sigma\) be normalized Haar probability on \(S^{r-1}\), and
\[
 F(u,v)=
 \begin{cases}
 (v-(u\cdot v)u)/\sqrt{1-(u\cdot v)^2},& |u\cdot v|<1,\\
 v,& |u\cdot v|=1
 \end{cases}
\]
be the signed projection map (donor u, receiver v). The latter case is the exact parallel skip. Define \(Q(\mu,\nu)=F_*(\mu\otimes\nu)\), and let the actual mean-field equation, in time units of m ordered pair draws, be
\[
 \dot\mu=Q(\mu,\mu)-\mu.
\]

1. This equation has a unique global probability solution for every initial probability measure in the total-variation norm. If \(\mu_0\ll\sigma\), then \(\mu_t=f_t\sigma\) for every finite t with \(t\mapsto f_t\) continuous in \(L^1\). In particular no finite-time singular component is created from a density. For iid initial rows, the finite-time mean-field limit holds for every fixed number k of marked rows, with a collision bound \(k(k+1)(e^{2t}-1)/(2(m-1))\) in the Poissonized walk (cf. [planar proof](planar-mean-field-agent15.md), whose backward argument is dimension independent).
2. The Haar density 1 is stationary. On the mean-zero signed \(L^2(\sigma)\) subspace the sharp positive linearized decay gap is
   \[
   \delta_{\rm s}=1-\frac{\Gamma(r/2)^2}
       {\Gamma((r-1)/2)\Gamma((r+1)/2)}.
   \]
   The unique slowest harmonic degree is 1. On the mean-zero **antipodally symmetric** subspace \(g(-v)=g(v)\), the sharp gap is
   \[
   \delta_{\rm e}=\frac{2(r^2-4)}{r(r^2-1)},
   \]
   with unique slowest harmonic degree 4. In rank 3 these gaps are \(1-\pi/4\) and \(5/12\), respectively.
3. For either subspace, write \(\delta\) for its gap. If \(f_0=1+g_0\ge0\), \(\int g_0\,d\sigma=0\), \(\|g_0\|_2<\delta\), then
   \[
   \|f_t-1\|_2\le
   \frac{\delta\|g_0\|_2e^{-\delta t}}
        {\delta-\|g_0\|_2(1-e^{-\delta t})}.
   \]
   The exponent is sharp for arbitrarily small smooth positive perturbations in the slowest harmonic subspace. This gives a rigorously stable uniform spherical regime in every rank >=3, in contrast to the conserved fourfold projective-angle distribution in rank 2.

## 1. Well-posedness and bilinear estimate

The finite measure map Q is bilinear (signed measures allowed) with TV norm at most \(\|\mu\|_{\rm TV}\|\nu\|_{\rm TV}\). The loss-semigroup integral equation
\[
 \mu_t=e^{-t}\mu_0+\int_0^t e^{-(t-s)}Q(\mu_s,\mu_s)\,ds
\]
is locally contractive on bounded time-continuous TV paths, preserves positivity by Picard iteration, and has total mass obeying \(a'=a^2-a\), \(a(0)=1\). Hence its probability solution extends globally.

For U,V independent Haar, W=F(U,V) is Haar by rotational equivariance; parallel pairs have probability zero. Therefore if f,g are densities or signed integrable functions, \(Q(f\sigma,g\sigma)\ll\sigma\) with density
\[
 Q(f,g)(w)=E[f(U)g(V)\mid W=w].
\]
This follows by integrating any bounded test function of W. The \(L^1\) norm bound is the TV bound, so the probability solution starting at an \(L^1\) density can be constructed within \(L^1\) and remains in it. Also conditional Jensen and independence give the key estimate
\[
 \|Q(f,g)\|_2^2\le E|f(U)g(V)|^2
  =\|f\|_2^2\|g\|_2^2.
\]
We use the same symbol Q for densities from now on.

The finite-time chaos proof uses rate-one receiver clocks and independent uniform distinct donors. Backward exploration of k marked rows requires both donor and prior receiver at each event. Until the first repeated active index it is coupled with k independent rate-one binary branching histories. For the Yule population \(B_s\) started at k, \(E[B_s(B_s-1)]\le k(k+1)e^{2s}\); the collision intensity is at most \(B_s(B_s-1)/(m-1)\). Integrating gives the bound in the theorem. With no collisions distinct initial indices have independent iid input values and yield the product of branching-law outputs, which solves the same integral equation. This argument uses only measurability and equivariance of F and does not presume continuity at parallel pairs. The empirical weak limit at fixed deterministic numbers of pair draws follows by bounded-test variance and de-Poissonization as in the planar proof.

## 2. Linearized eigenvalues

Put \(g=f-1\). Then
\[
 g_t=\mathcal L g+Q(g,g),\qquad \mathcal L=\mathcal B+\mathcal A-I,\quad
 \mathcal B g=Q(g,1),\quad\mathcal A g=Q(1,g).
\]
The two linear operators are self-adjoint on \(L^2(\sigma)\): under uniform inputs the joint laws of (U,W) and (V,W) are invariant under simultaneous rotations and unchanged by swapping the two coordinates. For the first pair this is the uniform orthogonal frame; for the second, condition on \(T=V\cdot W=\sqrt{1-(U\cdot V)^2}\), and the joint law is the uniform pair with that inner product. Thus \(\mathcal B\) is equatorial averaging, and \(\mathcal A\) is averaging over random latitudes of inner product T.

For each nonnegative integer l, let \(P_l^{(r)}(t)\) be the normalized degree-l zonal spherical harmonic, \(P_l^{(r)}(1)=1\). Both operators act as scalars on degree-l harmonics, namely
\[
 b_l=P_l^{(r)}(0),\qquad a_l=E P_l^{(r)}(T).
\]
One way to see the latitude formula is to average a harmonic about the rotations fixing the latitude's pole: the resulting zonal harmonic is its value at the pole times the normalized zonal harmonic. Uniqueness of the zonal polynomial follows by writing the homogeneous harmonic polynomial in the axial coordinate and the squared transverse norm and applying the Laplacian recurrence. The degree subspaces give the orthogonal spherical harmonic decomposition of \(L^2\).

Let \(X\) be the first coordinate of an independent Haar point on \(S^{r-2}\), and \(U_0=(U\cdot V)^2\). (The subscript distinguishes this scalar from the donor vector.) Then \(U_0\sim\operatorname{Beta}(1/2,(r-1)/2)\), \(T=\sqrt{1-U_0}\). The representation
\[
 P_l^{(r)}(t)=E[(t+i\sqrt{1-t^2}X)^l]
\]
follows by averaging \((x\cdot e+i\,x\cdot \xi)^l\) over unit \(\xi\perp e\): the linear form has complex square norm zero, so its l-th power is harmonic, and the average is zonal with value 1 at e. It follows that
\[
 |a_l|\le E[(1-U_0(1-X^2))^{l/2}],\qquad
 |b_l|\le E|X|^l.
\]
For odd l, b_l=0. For even l=2k, define
\[
 M_d(j)=\frac{(1/2)_j}{(d/2)_j}
\]
(the even coordinate moment on \(S^{d-1}\)), where \((a)_j\) is the rising factorial. Expanding the complex power gives the exact rational expression
\[
 a_{2k}+b_{2k}
 =\sum_{j=0}^k(-1)^j\binom{2k}{2j}M_{r-1}(j)
 \frac{(1/2)_j((r-1)/2)_{k-j}}{(r/2)_k}
 +(-1)^k M_{r-1}(k).
\]
All moment identities follow by integrating the beta densities (or the elementary Haar-coordinate moment formula). The l=0 constant is excluded in the mean-zero problem. At l=2, \(a_2=(r-2)/(r-1), b_2=-1/(r-1)\), so the gap is \(2/(r-1)\). At l=4, direct substitution gives
\[
 1-a_4-b_4=\frac{2(r^2-4)}{r(r^2-1)}=\delta_{\rm e}
 <2/(r-1).
\]
We now prove no other even degree has as small a gap.

## 3. Global-in-degree bound and finite exact exceptions

For integer p>=2, if l>=2p then the modulus estimate gives \(1-a_l-b_l\ge D_p(r)\), where
\[
 D_p(r)=1-\sum_{j=0}^p(-1)^j\binom pj M_r(j)
        \sum_{i=0}^j(-1)^i\binom ji M_{r-1}(i)-M_{r-1}(p).
\]
Here we used \(0\le 1-U_0(1-X^2)\le1\) and \(|X|\le1\). For r>=10, choose p=3. Simplifying the rational expression,
\[
 D_3(r)-\delta_{\rm e}
 =\frac{r^5-3r^4-44r^3-108r^2+16r+48}
 {r(r-1)(r+1)(r+2)(r+3)(r+4)}>0.
\]
Indeed the numerator after \(r=10+x\) is
\[
 x^5+47x^4+836x^3+6772x^2+22656x+15408,
\]
with positive coefficients for x>=0. This handles every even l>=6 and r>=10 with no unbounded enumeration.

For r=3,...,9 the following finite rational table completes the argument. Each entry is computed by the displayed finite sums; the maximum is over even degrees \(6\le l<2p\), so the remaining tail is certified by \(D_p\). The exact standard-library [certificate](../sims/spherical_gap_agent15.py) reproduces these entries, comparisons, and the shifted polynomial.

| r | p | max of a_l+b_l in finite range (degree) | D_p(r) | delta_e |
|---:|---:|---:|---:|---:|
| 3 | 15 | 869/2240 (8) | 2125192103571271/5042227768197120 | 5/12 |
| 4 | 7 | 1/3 (8) | 4343/10296 | 2/5 |
| 5 | 5 | 821/2240 (8) | 283351/768768 | 7/20 |
| 6 | 4 | 3/7 (6) | 1081/3465 | 32/105 |
| 7 | 4 | 43/84 (6) | 19183/64064 | 15/56 |
| 8 | 4 | 664/1155 (6) | 4261/15015 | 5/21 |
| 9 | 4 | 659/1056 (6) | 110333/411840 | 77/360 |

Every finite maximum is strictly less than \(1-\delta_{\rm e}\) and every \(D_p(r)\) strictly exceeds \(\delta_{\rm e}\). Thus degree 4 is the unique slowest even degree.

## 4. Odd degrees and signed gap

At degree 1, \(P_1(t)=t\), and the beta integral gives
\[
 a_1=E\sqrt{1-U_0}=\frac{\Gamma(r/2)^2}
 {\Gamma((r-1)/2)\Gamma((r+1)/2)}.
\]
In particular \(0<1-a_1\le 1/r\), since \(\sqrt{1-u}\ge1-u\) and \(EU_0=1/r\). The even gap exceeds \(1/r\) for r>=3 since \(r^2>7\).

For every odd l>=3 the first-power modulus bound gives
\[
 a_l\le 1-\frac{r-2}{r(r-1)}.
\]
On the other hand \(\sqrt{1-u}\ge1-u/2-u^2/2\) for \(0\le u\le1\) (substitute \(s=\sqrt{1-u}\), using \(2-3s+s^3=(s-1)^2(s+2)\ge0\)). Therefore
\[
 a_1\ge1-\frac{r+5}{2r(r+2)}.
\]
For r>=5, \((r-2)/(r(r-1))>(r+5)/(2r(r+2))\), equivalent to \(r^2-4r-3>0\). For r=4, \(a_1=8/(3\pi)>5/6\) using \(\pi<16/5\), also exceeding the odd-degree bound. For r=3, directly \(a_1=\pi/4\) and \(a_3=3\pi/32\); for odd l>=5 use the second-power modulus bound without b_l, giving
\[
 a_l\le E(1-U_0(1-X^2))^2=89/120<\pi/4.
\]
This proves the claimed strict signed spectral gap, with unique degree 1. It also confirms the actual distinction between the signed and projective kinetic flow; if sign is physically irrelevant, the even gap is the appropriate one.

## 5. Sharp nonlinear local attraction

For any mean-zero g in the chosen subspace, self-adjointness and the degree bounds imply
\[
 \langle g,\mathcal Lg\rangle\le-\delta\|g\|_2^2.
\]
The quadratic term has zero mass and preserves evenness when g is even, by the sign symmetry of F in its receiver argument. It obeys \(\|Q(g,g)\|_2\le\|g\|_2^2\). The locally well-posed \(L^2\) evolution (bilinear bounded map) therefore satisfies
\[
 \tfrac12(d/dt)\|g\|_2^2\le-\delta\|g\|_2^2+\|g\|_2^3.
\]
Comparison with the scalar logistic equation gives the bound in the theorem. This prevents blowup of the \(L^2\) solution, which is the unique global \(L^1\) probability solution from §1. In particular it converges to uniform and is uniformly absolutely continuous.

To show the exponent is sharp, let \(Y\) be a real unit-\(L^2\) harmonic in the slowest degree and \(g_0=\epsilon Y\) with epsilon small enough that \(1+\epsilon Y\ge0\) and \(\epsilon<\delta/2\). Let P project orthogonally to the slowest degree. By variation of constants,
\[
 e^{\delta t}Pg_t=\epsilon Y+\int_0^t e^{\delta s}P Q(g_s,g_s)\,ds.
\]
The integral converges absolutely as t→∞ and its norm is at most \(4\epsilon^2/\delta\) by the logistic estimate. For sufficiently small nonzero epsilon the limit is nonzero. Thus these smooth positive solutions cannot decay faster than \(e^{-\delta t}\). This establishes sharpness, not merely a sufficient stability condition.

## Limitations

This is local attraction of Haar for density initial conditions, not a global basin theorem. Singular atomic frame measures are also stationary under the exact parallel skip; the finite population eventually reaches such an absorbing frame, whereas its fixed-time mean-field limit from smooth initial data has no singular part. The large-time order of limits matters. [Spherical covariance fluctuations](spherical-covariance-agent15.md) gives a separate rigorous fixed-rank, large-population empirical spectral law starting from iid Haar. The original simultaneous high-dimensional empirical spectrum and terminal higher-rank occupancy distribution remain open. No separate verified original count is asserted.
