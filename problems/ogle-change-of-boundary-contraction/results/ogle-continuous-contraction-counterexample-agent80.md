# Unbounded surface-norm amplification in the continuous change-of-boundary method

**Agent 80 author-team manuscript.** This note addresses the continuous Contraction Conjecture as explicitly formulated in equation (20) of Ogle et al. (2026). It is separate from the counterexample to their discrete equation (25). The two statements use different projection measures, and the proof here constructs smooth surfaces directly.

## 1. Precise source and target

Crichton Ogle, Michael Bevis, Dena Asta, Dean Ogle and Jim Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, published 6 July 2026, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5), [publisher article](https://link.springer.com/article/10.1007/s00190-026-02074-5).

The continuous operator \(U_N\) is defined in Section 2.5, Step \(2_N\) and equation (18). A degree-\(\le N\) exterior spherical harmonic is restricted to a smooth radial surface \(T\), transferred radially to the reference sphere, projected onto the first \(N\) harmonic degrees using the reference-sphere area measure, extended harmonically outward, and restricted back to \(T\). Equation (2) defines its norm using the normalized surface-area measure of \(T\). Equation (20) conjectures \(\|I-U_N\|_{op}<1\), uniformly for fixed \(N\) and fixed radius ratio, over all continuously differentiable positive radial graphs. We disprove this statement using infinitely differentiable graphs.

The stronger exact-norm assertion in equation (19) fails as a consequence. We do not infer the scope of any different conjecture or extra regularity assumptions in the earlier Sanso–Sideris monograph from its description in this paper.

## 2. Main theorem

**Theorem.** Fix any integer \(N\ge1\) and any \(\rho>1\). There are smooth radial surfaces \(T_m\), all outside the unit reference sphere, all of outer radius exactly \(\rho\), and converging uniformly in radius to the sphere of radius \(\rho\), such that

\[
\boxed{\quad
\|I-U_N\|_{L^2(T_m)\to L^2(T_m)}\longrightarrow\infty.
\quad}
\]

The norm is taken on the finite-dimensional space of exterior harmonics of degree at most \(N\), with the source's surface-area norm. At \(N=1\), \(\rho=2\), the explicitly specified surface below with \(m=1000\) already has an input whose squared amplification factor is at least \(375/128>1\).

## 3. An explicit smooth family

Write \(z=\sigma_z\in[-1,1]\) for latitude coordinate on the unit sphere, and set \(c=1/2\). Fix a smooth cutoff \(b:\mathbb R\to[0,1]\) such that

\[
b(u)=1\quad(|u|\le1/2),\qquad
b(u)=0\quad(|u|\ge1),\qquad
\int_{\mathbb R}|b'(u)|\,du=2.
\tag{1}
\]

An explicit choice is as follows. Put \(a(v)=e^{-1/v}\) for \(v>0\), and \(a(v)=0\) for \(v\le0\), and let

\[
\vartheta(v)=\frac{a(v)}{a(v)+a(1-v)},\qquad
b(u)=\vartheta(2-2|u|).
\]

The denominator defining \(\vartheta\) is everywhere positive. This produces a smooth function; around \(u=0\), the apparent absolute value occurs inside a region where the resulting function is identically one. Its monotonicity on each transition interval gives the total variation in (1).

For integers \(m\ge4\), set

\[
\varepsilon=\frac1m,\qquad k=m^4,
\qquad
r_m(z)=2-\varepsilon
b\left(\frac{z-c}{\varepsilon}\right)(1+\sin(kz)).
\tag{2}
\]

Let \(T_m\) be the radial graph \(r=r_m(\sigma_z)\). It is an infinitely differentiable embedded sphere, with

\[
\frac32\le2-2\varepsilon\le r_m\le2,
\qquad \max r_m=2.
\tag{3}
\]

The equality in (3) follows because \(r_m=2\) outside the band \(|z-c|<\varepsilon\). Thus the unit reference sphere is strictly interior to \(T_m\), and the outer radius is exactly two. Its radial deviation from the radius-two sphere is at most \(2/m\).

Use the fixed exterior degree-one harmonic

\[
f(r,z)=-\frac1r+\frac{4z}{r^2}.
\tag{4}
\]

Denote its trace on \(T_m\), viewed as a function on the angular sphere, by

\[
F_m(z)=f(r_m(z),z).
\]

At radius two, (4) has trace \(f(2,z)=z-c\).

## 4. The reference-sphere fit and its residual

For \(3/2\le r\le2\) and \(|z|\le1\),

\[
|\partial_r f(r,z)|
\le\frac4{9}+\frac{64}{27}<3.
\]

Consequently

\[
|F_m(z)-(z-c)|\le6\varepsilon\quad(-1\le z\le1),
\qquad
|F_m(z)|\le7\varepsilon\quad(|z-c|\le\varepsilon).
\tag{5}
\]

Because \(F_m\) is axisymmetric, its orthogonal projection onto degree at most one on the unit sphere is \(a_m+d_mz\), where

\[
a_m=\frac12\int_{-1}^1F_m(z)\,dz,
\qquad
d_m=\frac32\int_{-1}^1zF_m(z)\,dz.
\]

Equation (5) gives

\[
|a_m+c|\le6\varepsilon,
\qquad |d_m-1|\le9\varepsilon.
\tag{6}
\]

Therefore the harmonic used in the upward evaluation defining \(U_1\) is exactly

\[
g_m(r,z)=\frac{a_m}{r}+\frac{d_mz}{r^2}.
\tag{7}
\]

Put \(g_0(r,z)=-1/(2r)+z/r^2\). On the same rectangle \(3/2\le r\le2\), \(|z|\le1\),

\[
|g_m-g_0|\le8\varepsilon,
\qquad
|\partial_rg_0|\le\frac{22}{27}<1,
\qquad
|\partial_zg_0|\le\frac49<\frac12.
\]

Since \(g_0(2,c)=-1/8\), on the corrugated band we have

\[
\left|g_m(r_m(z),z)+\frac18\right|
\le\left(8+2+\frac12\right)\varepsilon
=\frac{21}{2}\varepsilon.
\]

Combining this with (5), the residual \(H_m=F_m-g_m(r_m(z),z)\) satisfies

\[
H_m(z)\ge\frac18-\frac{35}{2}\varepsilon
\ge\frac1{16},
\qquad |z-c|\le\varepsilon,\quad m\ge280.
\tag{8}
\]

The input is uniformly small on the band where the residual is bounded away from zero.

## 5. Surface-area estimates

For a smooth axisymmetric radial graph \(r=r(z)\), its surface-area element in coordinates \((z,\phi)\) is

\[
dA=J(z)\,dz\,d\phi,
\qquad
J(z)=r(z)\sqrt{r(z)^2+(1-z^2)r'(z)^2}.
\tag{9}
\]

This follows directly by differentiating
\(r(z)(\sqrt{1-z^2}\cos\phi,\sqrt{1-z^2}\sin\phi,z)\).

For (2),

\[
r_m'(z)=-b'\left(\frac{z-c}{\varepsilon}\right)(1+\sin(kz))
-\varepsilon k\,b\left(\frac{z-c}{\varepsilon}\right)\cos(kz).
\]

Using \(r_m\le2\), (9), and \(\sqrt{u^2+v^2}\le|u|+|v|\),

\[
J_m(z)\le4+2|r_m'(z)|.
\]

Equation (1) consequently gives the total-area bound

\[
\begin{aligned}
A(T_m)
&\le16\pi+4\pi\int_{-1}^1|r_m'(z)|\,dz\\
&\le16\pi+16\pi\varepsilon+8\pi\varepsilon^2k
=16\pi+16\pi\varepsilon+8\pi m^2.
\end{aligned}
\tag{10}
\]

For a lower bound, use the central plateau

\[
I_m=[c-\varepsilon/2,c+\varepsilon/2],
\]

where \(b=1\), \(b'=0\), and \(|r_m'|=\varepsilon k|\cos(kz)|\). By (3), and since \(\sqrt{1-z^2}\ge1/2\) on this interval,

\[
J_m(z)\ge\frac34\varepsilon k|\cos(kz)|.
\]

Since \(|\cos u|\ge\cos^2u\),

\[
\int_{I_m}|\cos(kz)|\,dz
\ge\frac{\varepsilon}{2}-\frac1{2k}
\ge\frac{\varepsilon}{4},
\]

where the last inequality uses \(k=m^4\ge2m=2/\varepsilon\). The area of the plateau portion of the surface is therefore at least

\[
A_m^{\rm plateau}
\ge2\pi\cdot\frac34\varepsilon k\cdot\frac\varepsilon4
=\frac{3\pi}{8}m^2.
\tag{11}
\]

## 6. An explicit violation and unbounded amplification

Outside the corrugated band, \(r_m=2\), the area element is that of the radius-two sphere, and \(|f(2,z)|\le3/2\). Inside the band use (5). Thus

\[
\begin{aligned}
\int_{T_m}f^2\,dA
&\le36\pi+49\varepsilon^2 A(T_m)\\
&\le36\pi+49\pi(16\varepsilon^2+16\varepsilon^3+8)
<500\pi\qquad(m\ge4).
\end{aligned}
\tag{12}
\]

On the other hand, (8) and (11) give, for \(m\ge280\),

\[
\int_{T_m}|(I-U_1)f|^2\,dA
\ge\frac1{256}A_m^{\rm plateau}
\ge\frac{3\pi}{2048}m^2.
\tag{13}
\]

The common area normalization in the source's norm cancels from the ratio. Hence

\[
\boxed{\quad
\frac{\|(I-U_1)f\|_{T_m}^2}{\|f\|_{T_m}^2}
\ge\frac{3m^2}{1\,024\,000}
\longrightarrow\infty.
\quad}
\tag{14}
\]

The input is nonzero, since it equals \(z-c\) off the band. With \(m=1000\), the lower bound in (14) is \(375/128>1\). Equations (1), (2), and (4) therefore specify a concrete smooth counterexample to the continuous Contraction Conjecture, with exact analytic estimates and no numerical quadrature.

## 7. Every fixed degree and every fixed radius ratio

We complete the general form of the theorem. Replace the leading constant two in (2) by any fixed \(\rho>1\), retaining \(c=1/2\), \(\varepsilon=m^{-1}\), and \(k=m^4\). For all sufficiently large \(m\), the surface lies strictly outside radius one and has outer radius exactly \(\rho\). Use

\[
f_\rho(r,z)=-\frac{c\rho}{r}+\frac{\rho^2z}{r^2},
\]

whose radius-\(\rho\) trace is \(z-c\). Bounded derivatives on a fixed neighborhood of \(r=\rho\) show that the pulled-back trace satisfies

\[
F_m(z)=z-c+O_\rho(\varepsilon)
\quad\text{uniformly on the sphere},
\qquad
F_m(z)=O_\rho(\varepsilon)
\quad\text{on the corrugated band}.
\tag{15}
\]

For any fixed \(N\ge1\), orthogonal projection \(P_N\) onto degrees at most \(N\) is bounded from the uniform norm to itself: it has a finite sum of continuous spherical harmonics as its kernel. Since \(P_N(z-c)=z-c\), (15) implies

\[
P_NF_m=z-c+O_{N,\rho}(\varepsilon)
\quad\text{uniformly}.
\]

Harmonic continuation of this finite expansion is also uniformly bounded as an operation on its coefficients in the radial interval occupied by the surfaces. Therefore, on the band where \(r_m\to\rho\) and \(z\to c\), the upward-evaluated function tends uniformly to

\[
-\frac{c}{\rho}+\frac{c}{\rho^2}
=-c\,t(1-t),\qquad t=\rho^{-1}\in(0,1).
\]

This limit is strictly negative. The input tends uniformly to zero on that band, so the residual is bounded below there by a fixed positive number for all sufficiently large \(m\).

The area calculation (9)–(11), with constants depending on \(\rho\), gives total area \(O_\rho(m^2)\) and plateau area \(\Omega_\rho(m^2)\). Outside the band the surface is the fixed sphere; inside it the input is \(O_\rho(m^{-1})\). Consequently

\[
\int_{T_m}|f_\rho|^2\,dA=O_\rho(1),
\qquad
\int_{T_m}|(I-U_N)f_\rho|^2\,dA=\Omega_{N,\rho}(m^2).
\]

Their ratio tends to infinity, proving the theorem for every fixed \(N\ge1\) and \(\rho>1\). \(\square\)

## 8. Scope and mechanism

The radial surfaces converge uniformly to a sphere, but their derivatives are not uniformly small. The unrestricted source statement imposes no such derivative bound. The surface-area norm places increasing weight on a thin region where cancellation makes the input small, whereas the reference-sphere projection uses uniform angular measure. Upward continuation scales the monopole and dipole parts differently and removes that cancellation.

The construction disproves continuous equation (20) as stated in the 2026 primary paper, and hence its stronger equation (19). These nested statements should not be counted separately. The discrete equation (25) has a separate finite-dimensional counterexample in the accompanying manuscript. This note does not claim divergence of the continuous iteration, nor does it settle variants imposing quantitative slope or geometry restrictions.

A bounded exact-source search on 14 December 2026 for the DOI and title, the names Sanso/Sansò and Sideris with contraction and counterexample, and the corresponding contraction terminology retrieved no matching prior resolution. This is discovery evidence, not proof of absolute priority. The argument and its reconstruction are Agent 80 author-team work.
