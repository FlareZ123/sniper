# Differential transcendence of every higher-power series
**Agent 36 — candidate complete proof, 2026-12-12 UTC.**

## Theorem and provenance

For every integer \(d\ge3\), the analytic function
\[
H_d(q)=\sum_{n\ge1}q^{n^d},\qquad |q|<1,
\]
is differentially transcendental over \(\mathbb C(q)\). Equivalently no nonzero polynomial in \(q,H_d,H_d',\ldots,H_d^{(r)}\) vanishes, for any finite \(r\).

This is exactly the conjecture of P. Chowla and S. Chowla, *On algebraic differential equations satisfied by some elliptic functions II*, Hardy–Ramanujan Journal 7 (1984), 13–16, [DOI](https://doi.org/10.46298/hrj.1984.107); the original abstract and p.13 explicitly state the conjecture for every integer \(d>2\). The cubic case was also recorded by Lipshitz–Rubel and Pak. Credit J. Helminen, *A Stokes obstruction for the cubic theta series* (2026), [Zenodo](https://zenodo.org/records/24492865), for the cubic proof, and I. Pak, *Differential transcendence of cubic and quartic polynomial series* (Nov. 26, 2026), [hexagon:2611.01088v2](https://hexagonmath.org/2611.01088v2), for the quartic extension and exposition of exact Laplace-exponential separation. Costin–Huang's earlier boundary expansions for lacunary series are also important antecedents (see Pak §1.2). Pak's higher-degree discussion identifies the need to control contributing saddles, a common exact coefficient algebra, and arithmetic relations of their complex rates. Below we solve those three problems uniformly in \(d\) using a covering-space tree, convergent Laplace kernels, and independent automorphisms of selected prime radicals. The proof does not assume the cubic or quartic theorems. The new range is all \(d\ge5\); the whole conjecture is counted only as one candidate. Independent mathematical review and full priority clearance are pending.

## 1. Rescaling and Poisson summation

Write \(D=d-1\), \(\alpha=d/D\), and
\[
Y(p)=1+H_d(e^{-p^{-D}})=\sum_{n\ge0}e^{-n^d/p^D}\quad(p>0).
\]
We will prove that \(Y,Y',Y'',\ldots\) are algebraically independent over \(\mathbb C(p)\). This implies the theorem: if \(H_d\) satisfied an ADE, choose a minimal-order relation and then minimal degree in its highest derivative. Its separant does not vanish identically, by minimality in characteristic zero. Differentiating expresses every higher derivative rationally in the finite jet and \(q\). Thus the field of all derivatives of \(H_d\) has finite transcendence degree over \(\mathbb C(q)\). Upon composing with \(q=e^{-p^{-D}}\), the field generated over \(\mathbb C(p)\) by this \(q\) and the finite composed jet is stable under \(d/dp\) (use \(q'=Dp^{-D-1}q\)). These identities hold as meromorphic germs at a positive \(p\) where the separant is nonzero, and hence on the real ray wherever defined. The derivatives of \(Y\) would have finite transcendence degree, a contradiction. A formal ADE for the convergent series is an analytic ADE, so this also treats formal differential algebraicity.

For \(m\ge1\) set
\[
\rho_m=(2\pi m/d)^{1/D},\quad M_m=\rho_m^d=C_d m^\alpha,\quad
f(z)=-z^d+id z,\qquad C_d=(2\pi/d)^\alpha.
\]
Use Poisson summation on \(x\mapsto e^{-|x|^d/p^D}\), whose periodization converges uniformly and whose Fourier coefficients are \(O_p(m^{-2})\) by two integrations by parts. The zero Fourier mode is \(2c_d p^{D/d}\), where \(c_d=\int_0^\infty e^{-s^d}\,ds\). Rescale \(x=p\rho_m z\) in the other modes. In even degree \(d\) we obtain
\[
Y(p)=\tfrac12+c_d p^{D/d}+\sum_{m\ge1}p\rho_m\int_{\mathbb R}e^{pM_m f(z)}\,dz. \tag{1e}
\]
The integrals in (1e) are real by symmetry. In odd degree we obtain
\[
Y(p)=\tfrac12+c_d p^{D/d}+
2\operatorname{Re}\sum_{m\ge1}p\rho_m\int_0^\infty e^{pM_m f(z)}\,dz, \tag{1o}
\]
where the real-part sum is understood term by term (we prove absolute convergence of the real parts and their decomposition below; imaginary parts alone need not be summable). All real-line and half-line integrals here are absolutely convergent at infinity.

## 2. A tree of inverse branches: exact contour decomposition for every degree

The \(D\) critical points \(z_j\) of \(f\) satisfy \(z_j^D=i\); each is nonzero and simple. Their critical values are
\[
w_j=f(z_j)=iD z_j.
\]
Their imaginary parts are pairwise distinct: equality means equal real parts of two unit-circle roots, so they are equal or conjugate, and conjugation changes the \(D\)th power from \(i\) to \(-i\). None has real part zero since no \(z_j\) is real.

For each \(j\), lift the horizontal ray \(w_j-u\), \(u\ge0\), to the two branches meeting at \(z_j\). Write these lifts as \(z_j^+(u),z_j^-(u)\) for \(u>0\). They exist for the entire open ray: it contains no other critical value, and a polynomial is proper, so local inverse continuation cannot terminate at a finite noncritical value. They are distinct except at \(u=0\). Near zero the inverse is a convergent power series in \(\pm\sqrt u\), with nonzero first coefficient, by the simple critical point. At infinity every branch has
\[
z(u)=u^{1/d}(\zeta+O(u^{-(d-1)/d})),\qquad
\zeta^d=1,\quad z'(u)=O(u^{1/d-1}). \tag{2}
\]
Indeed divide \(f(z)=w_j-u\) by \(u\) after setting \(z=u^{1/d}v\). The rescaled polynomial converges to \(v^d-1\) and its simple roots give \(d\) separated branches by the implicit function theorem (or small-circle Rouché). Differentiating the original inverse gives \(z'=-1/f'(z)\). The two lifts go to different roots of unity in (2). Call the root-of-unity directions decay sectors.

Form a graph on the \(d\) decay sectors with one undirected edge for each critical point, joining the two sectors reached by its lifts.

**Tree lemma.** This graph is a tree.

Proof. Choose a vertical line sufficiently far to the left of all critical values, crossing all their horizontal rays. Label all inverse roots along the line segments between these crossings by their asymptotic sectors; this is consistent by the separated-root argument, uniformly for the bounded range of imaginary parts. Take a basepoint on the line. Based loops going along the line, then along a ray to a small circle around \(w_j\), once around that circle, then back, generate the fundamental group of the plane minus the \(w_j\). This is the usual punctured-plane generating system: the access paths form a comb (shared segments can be separated by arbitrarily small perturbations), with disjoint terminal disks; cutting along the access paths reduces the loops to products of the circle loops. The monodromy of each is precisely the transposition of the two branches meeting at \(z_j\), fixing the other roots, by the local square-root inverse and analytic continuation along that access path. The covering obtained by removing the critical values and all their inverse images from source and target is connected: the source is the complex plane with finitely many points removed. Hence its monodromy on a fiber is transitive, by lifting the projection of a path between any two fiber points. Transpositions of edges of a disconnected graph cannot be transitive on its vertices. Our graph is therefore connected; it has \(d\) vertices and \(d-1\) edges, so is a tree. This also excludes repeated parallel edges. ∎

Orient each edge arbitrarily. Its contour \(\Gamma_j\) goes from infinity in the initial sector down the corresponding inverse branch to \(z_j\), then up the other branch to infinity in the terminal sector. For real \(t>0\) its integral is exactly
\[
J_j(t)=\int_{\Gamma_j} e^{t f(z)}\,dz
=e^{t w_j}\int_0^\infty e^{-tu}u^{-1/2}B_j(u)\,du,\quad
B_j(u)=\sqrt u\,(z_{\rm out}'(u)-z_{\rm in}'(u)). \tag{3}
\]
The convergent square-root expansions show \(B_j\) is holomorphic near zero, with \(B_j(0)\ne0\); the difference keeps the odd powers of \(\sqrt u\), and differentiation followed by multiplication by \(\sqrt u\) gives ordinary nonnegative integer powers. Local inverse branches on the open ray extend \(B_j\) holomorphically to an open neighborhood of \([0,\infty)\) (choose compatible narrow overlapping neighborhoods). Equation (2) gives \(B_j(u)=O(u^{1/d-1/2})\) at infinity, so \(B_j\) is bounded on the nonnegative ray. In particular
\[
J_j(t)=e^{tw_j}t^{-1/2}\bigl(\sqrt\pi B_j(0)+o(1)\bigr),\quad t\to+\infty. \tag{4}
\]
This follows by rescaling \(u=v/t\) in (3) and dominated convergence.

For each fixed \(t>0\), an entire primitive of \(e^{t f(z)}\) has a common limiting value along paths tending to any given decay sector with angle tending to its central ray. The radial integral converges, and a circular arc joining points of radius \(R\) near the central ray has integral tending to zero: for a sufficiently small fixed angular neighborhood \(\operatorname{Re} f(z)\le -R^d/2+dR\), while arc length is \(O(R)\). This proves the asserted limit for the inverse branches, real rays when decaying, and all contours used here. Consequently each thimble integral is the difference of the two sector limits; sums along tree paths telescope *exactly*, not merely asymptotically.

If \(d\) is even, the real-line integral in (1e) is the sum of the \(J_j(t)\) with signs \(\epsilon_j=\pm1\) along the unique path from sector \(d/2\) to sector 0. This path is nonempty.

If \(d\) is odd, no critical value is real. Indeed \(w_j\) real would require \(z_j=\pm i\), whose even \(D\)th power is real. There is thus an inverse branch \(z_0(u)\) along \(f(z_0(u))=-u\) starting at \(z_0(0)=0\), with derivative \(K(u)=z_0'(u)\) holomorphic near the entire nonnegative ray, bounded there by (2), and \(K(0)=i/d\). This endpoint path ends in a sector other than 0. To prove it, write \(z_0(u)=r e^{i\theta}\); for small positive \(u\), \(\theta\) tends to \(\pi/2\). The imaginary-part equation is
\[
d\cos\theta=r^{d-1}\sin(d\theta).
\]
For \(d=4k+1\) (\(k\ge1\)) it forces the initial angle into \((2\pi k/d,\pi/2)\). Neither endpoint is possible at any \(r>0\), so continuation remains in this interval; its only possible limiting root-of-unity direction is \(2\pi k/d\). For \(d=4k+3\) (\(k\ge0\)) the analogous invariant interval is \((\pi/2,2\pi(k+1)/d)\), with limiting direction \(2\pi(k+1)/d\). There is no return to the origin for \(u>0\). This proves the assertion. Let \(k_e\ne0\) be that sector. The positive half-line integral is now
\[
\int_0^\infty e^{tf(x)}\,dx
=\int_0^\infty e^{-tu}K(u)\,du
+\sum_{j\text{ on path }k_e\to0}\epsilon_j J_j(t). \tag{5}
\]
The path is again nonempty.

Every selected edge in either case satisfies \(\operatorname{Re}w_j<0\). Indeed the original real integral is \(O(t^{-1/d})\), from the modulus \(e^{-t|x|^d}\), and the endpoint integral is \(O(t^{-1})\) when present. If some selected critical value had positive real part, take the largest such real part \(a\). Divide the identity by \(e^{ta}t^{-1/2}\) and use (4). A finite sum of distinct pure oscillations with nonzero coefficients would tend to zero. This is impossible: multiply by the conjugate of one oscillation and take the Cesàro mean over a long positive interval, obtaining its nonzero coefficient. No critical value has zero real part. Therefore all selected saddles decay. The argument is uniform and requires no numerical decision about which saddles contribute.

For odd \(d\), the conjugate terms obtained by taking twice the real part do not coincide with any original rate: \(w_k=\overline{w_j}\) would imply \(z_k=-\overline{z_j}\), whose \(D\)th power is \(-i\) since \(D\) is even. For even \(d\) no duplication is needed. Thus in either case we have a finite nonempty family of distinct numbers \(\ell_j\) (the negatives of selected critical values, also their conjugates in odd degree) with
\[
\operatorname{Re}\ell_j>0,\qquad |\ell_j|=D,\qquad
\ell_j\in F:=\mathbb Q(\zeta_{4D}). \tag{6}
\]
The signs can be incorporated in the corresponding kernels \(B_j\) (and conjugated kernels on odd-degree conjugate terms); every kernel still has nonzero value at zero. In (6) and below the index \(j\) ranges over this final family.

## 3. Exact Laplace algebra and uniform differentiated expansion

We give the coefficient algebra explicitly, to avoid inferring exact cancellation from a possibly divergent asymptotic expansion. Call a kernel admissible if it is holomorphic in an open connected neighborhood of \([0,\infty)\) and on the ray is bounded by \(Ce^{cu}\) for constants \(C,c\ge0\). Use
\[
\mathcal L K(p)=p\int_0^\infty e^{-pu}K(u)\,du
\]
for sufficiently large real \(p\). Let \(\mathcal A\) consist of all finite sums of \(p^s\mathcal L K(p)\) with admissible \(K\), \(s\in(1/(2d))\mathbb Z\), as germs on a positive ray. This denominator accommodates both \(p^{D/d}\) and \(p^{1/2}\).

The algebra is closed under multiplication, since \((\mathcal L K)(\mathcal L G)=p\mathcal L(K*G)\) and \(K*G(u)=u\int_0^1K(vu)G((1-v)u)\,dv\). The convolution is holomorphic near each point of the ray by choosing a neighborhood on which the indicated segments remain in the kernel domains, and is exponentially bounded. It contains all the indicated powers of \(p\), since \(\mathcal L1=1\). It is closed under differentiation:
\[
(p^s\mathcal LK)'=(s+1)p^{s-1}\mathcal LK-p^s\mathcal L(uK). \tag{7}
\]
Crucially, every nonzero germ in \(\mathcal A\) has a first nonzero power of \(p\): it equals \(p^s(c+o(1))\) for some allowed \(s\) and \(c\ne0\). To see this, group terms with the same exponent modulo \(\mathbb Z\). Within each group, align to the largest exponent by repeatedly using \(\mathcal LK=p\mathcal L(K*1)\), then add the kernels. If a resulting kernel is nonzero, its Taylor series at zero has a first nonzero coefficient (otherwise the identity theorem on the connected domain gives zero). For its vanishing order \(h\) the elementary Laplace estimate is
\(\mathcal LK(p)=p^{-h}(K^{(h)}(0)+O(p^{-1}))\), obtained by Taylor expanding on a fixed short interval and exponentially bounding the remaining ray integral. Leading powers of different groups have distinct fractional parts, so the largest cannot cancel. If every kernel is identically zero the germ is zero. This proves the claim without any assertion of convergence of the asymptotic power series.

For the odd-degree endpoint contributions, put \(K_R(u)=(K(u)+\overline{K(\overline u)})/2\), holomorphic near the ray. Its value at zero is zero. The boundedness of \(K\) and its analyticity near zero give \(|K_R(u)|\le C u\) on the ray. After the change \(v=M_m u\), the sum of the real endpoint terms in (1o) is \(\mathcal LE(p)\), where
\[
E(v)=2\sum_{m\ge1}\frac{\rho_m}{M_m}K_R(v/M_m).
\]
Here \(\rho_m/M_m=(2\pi m/d)^{-1}\), so \(|E(v)|\le C' v\sum m^{-1-\alpha}\). The series converges normally near every point \(v\ge0\): for large \(m\) the arguments are uniformly in a small disk of analyticity at zero and the same linear bound holds; the finitely many remaining kernels are analytic locally. The absolute integral bound justifies interchanging the sum with the Laplace integral. Thus \(E\) is admissible. Define
\[
B(p)=\tfrac12+c_d p^{D/d}
+\begin{cases}0&d\text{ even},\\\mathcal LE(p)&d\text{ odd}.\end{cases}
\]
In particular \(B,B',\ldots\in\mathcal A\).

Using (3)–(6), the saddle contribution to \(Y\) at mode \((m,j)\) is
\[
e^{-\lambda_{m,j}p}A_{0,m,j}(p),\quad
\lambda_{m,j}=M_m\ell_j,\quad
A_{0,m,j}(p)=p\rho_m M_m^{-1/2}\int_0^\infty e^{-pv}v^{-1/2}B_j(v/M_m)\,dv. \tag{8}
\]
Signs are already included in \(B_j\). To write the last amplitude in \(\mathcal A\), convolve \(v^{-1/2}B_j(v/M_m)\) with \(v^{-1/2}\). The resulting kernel
\[
C_{m,j}(v)=\int_0^1[s(1-s)]^{-1/2}B_j(sv/M_m)\,ds
\]
is admissible, by holomorphic dependence under this integrable beta weight and boundedness on the real ray. By the convolution formula for ordinary Laplace integrals and \(\int_0^\infty e^{-pv}v^{-1/2}\,dv=\sqrt\pi\,p^{-1/2}\), we have the exact identity
\[
A_{0,m,j}(p)=\frac{\rho_m M_m^{-1/2}}{\sqrt\pi}p^{1/2}\mathcal L C_{m,j}(p).
\]
Its leading term is \(a_{m,j}p^{1/2}\), with \(a_{m,j}=\sqrt\pi\,\rho_m M_m^{-1/2} B_j(0)\ne0\). Direct differentiation of (8) under the integral shows, uniformly for \(p\ge1\) and all \(m,j\),
\[
|A_{0,m,j}^{(h)}(p)|\le C_h\rho_m M_m^{-1/2}p^{1/2-h}.
\]
Indeed use the bounded kernels and the integrals of \(e^{-pv}v^{h-1/2}\), and differentiate the factor \(p\) at most once. Define \(A_{r,m,j}=(\partial_p-\lambda_{m,j})^r A_{0,m,j}\in\mathcal A\). We obtain
\[
\begin{split}
Y^{(r)}(p)&=B^{(r)}(p)+\sum_{m,j}e^{-\lambda_{m,j}p}A_{r,m,j}(p),\\
|A_{r,m,j}(p)|&\le C_r p^{1/2}m^{\alpha r},\\
A_{r,m,j}(p)&=a_{m,j}(-\lambda_{m,j})^r p^{1/2}(1+o(1))
\quad\text{for each fixed }m,j . \tag{9}
\end{split}
\]
The second bound uses \(\rho_m M_m^{-1/2}=\rho_m^{1-d/2}\), bounded for \(m\ge1\). The third follows since the derivatives of the amplitude are smaller powers of \(p\). The sums and each differentiated series converge absolutely uniformly on real tails bounded away from zero (for our purposes \(p\ge1\)): the rates have real part at least \(c m^\alpha\) for \(c>0\). The endpoint and saddle bounds justify (1o) as well as (1e), and termwise differentiation follows by the uniform convergence bounds. In particular (9) is an exact expansion, with exact coefficients in the common algebra.

## 4. Every additive-rate coefficient of a polynomial relation must vanish

Suppose \(P(p;Y,Y',\ldots,Y^{(r)})=0\), where \(P\) is a polynomial over \(\mathbb C\). After expansion using (9), group terms by their complex exponential rates \(\mu\), finite sums of the \(\lambda_{m,j}\), including the empty sum \(0\). The degree in the jet variables bounds the number of summands. For any bound on \(\operatorname{Re}\mu\) only finitely many modes, and hence finitely many terms, can occur, since \(\operatorname{Re}\lambda_{m,j}\ge c m^\alpha\). Every grouped coefficient \(C_\mu(p)\) is a finite sum of products from \(\mathcal A\) and belongs to \(\mathcal A\). The grouped expansion converges absolutely for large positive \(p\) by (9).

If some \(C_\mu\) is a nonzero germ, choose the minimum real part \(a\) among such rates; it exists by local finiteness. Discard the finitely many earlier identically zero coefficients. Among nonzero coefficients with real part \(a\) choose the greatest leading power \(p^s\), using §3. Dividing the zero identity by \(p^s e^{-ap}\) gives a finite nontrivial sum of pure oscillations at the distinct imaginary parts of the chosen rates, plus \(o(1)\). Here the \(o(1)\) for all later rates is justified as follows. Local finiteness gives a positive gap \(\delta\) to the next greater real part, if any. From (9), each ungrouped coefficient is bounded by a fixed power of \(p\) times a constant times a product of fixed powers of its mode indices, uniformly for \(p\ge p_0\ge1\); the finitely many background derivatives and polynomial coefficients have polynomial bounds. Sum those index weights against \(e^{-p_0\operatorname{Re}\mu}\) over all terms of degree at most \(\deg_X P\); this is finite by \(\operatorname{Re}\lambda_{m,j}\ge c m^\alpha\). The entire later tail is therefore \(O(p^K e^{-(a+\delta)(p-p_0)})\) for some \(K\). Terms at real part \(a\) with smaller leading power also tend to zero after division. The oscillatory sum cannot tend to zero by the Cesàro argument of §2. We conclude that every \(C_\mu\) is identically zero as a germ. \(\tag{10}\)

## 5. Arithmetic isolation using selected prime radicals

The following elementary device avoids the need to classify all relations among complex saddle rates. Fix \(j_*\) minimizing \(\operatorname{Re}\ell_j\) in the nonempty family (6). For distinct rational primes \(b_1,\ldots,b_h\) not dividing \(4D\), the rate
\[
\mu_*=\sum_{i=1}^h\lambda_{b_i,j_*} \tag{11}
\]
has a unique representation as a sum of arbitrary modes, allowing repetitions: exactly the indicated \(h\) modes in any order.

Proof. Divide a purported equality of sums by \(C_d>0\). All terms are of the form \(\ell_j m\,m^{1/D}\), with positive real part. Work in a number field \(L\) obtained from \(F=\mathbb Q(\zeta_{4D})\) by adjoining the positive real \(D\)th roots of every prime occurring in the equality, including all \(b_i\). For each selected \(b_i\), the field \(L_i\) obtained by omitting \(b_i^{1/D}\) is unramified at \(b_i\): the cyclotomic field is unramified outside \(4D\), and the splitting fields of \(X^D-c\), for other primes \(c\ne b_i\), are unramified at \(b_i\) because their reductions are separable there. More explicitly, in a finite unramified extension of \(\mathbb Q_{b_i}\) one can choose a residue field containing all roots of the finitely many reductions \(X^{4D}-1\) and \(X^D-c\); all roots lift by Hensel's lemma, so every local embedding of \(L_i\) has image in an unramified extension. The normalized valuation at \(b_i\) therefore gives \(v(b_i)=1\) on \(L_i\). Consequently \(X^D-b_i\) is Eisenstein at that valuation and irreducible over \(L_i\). As \(\zeta_D\in F\), there is an automorphism \(\sigma_i\) of \(L\) fixing \(L_i\) and sending \(b_i^{1/D}\mapsto\zeta_D b_i^{1/D}\).

The \(\sigma_i\) commute (check on generators). Under their action, a term \(\ell_j m\,m^{1/D}\) is a simultaneous eigenvector, with character given by \((v_{b_1}(m),\ldots,v_{b_h}(m))\bmod D\). This follows by the unique prime factorization of \(m\) and the choice of positive real radicals. Compare the equality in each simultaneous character subspace by applying the projector
\[
\frac1{D^h}\sum_{0\le e_1,\ldots,e_h<D}
\zeta_D^{-\sum_i e_i t_i}\,\sigma_1^{e_1}\cdots\sigma_h^{e_h}
\]
for a character vector \(t\). This retains each matching term unchanged and kills all other terms. The \(h\) target characters in (11) are distinct unit vectors because \(D\ge2\). Every other character would have a sum of terms with positive real part equaling zero, so contains no summand. In the character of \(b_i\), every summand has \(b_i\mid m\). Its real part is at least
\[
m^\alpha\min_j\operatorname{Re}\ell_j
\ \ge\ b_i^\alpha\operatorname{Re}\ell_{j_*}.
\]
This is already the full real part of the target term in that character. There must be exactly one summand, with \(m=b_i\); equality of the complex value then forces \(j=j_*\) because the \(\ell_j\) are distinct. This proves (11). ∎

The argument uses only elementary algebraic number theory about cyclotomic roots, unramified local extensions/Hensel lifting and the Eisenstein criterion. It applies for composite \(D\) as well as prime \(D\); full independence of every power-free radical is not needed. Also the individual rates are distinct because their moduli are \(D C_d m^\alpha\) and the \(\ell_j\) are distinct.

## 6. Polarization and Vandermonde contradiction

Let \(P\ne0\) be a purported relation, clearing denominators in \(\mathbb C(p)\). Write \(h\) for its total degree in the jet variables \(X_0,\ldots,X_r\) and \(P_h(p;X)\ne0\) for its homogeneous part of degree \(h\). If \(h=0\), a nonzero polynomial in \(p\) cannot vanish on a ray, so \(h\ge1\).

Write
\[
v_m(p)=(A_{0,m,j_*}(p),\ldots,A_{r,m,j_*}(p)).
\]
For any distinct \(b_1,\ldots,b_h\) as in §5, the coefficient of the rate (11) is exactly the polarization
\[
L_p(v_{b_1},\ldots,v_{b_h})
=[t_1\cdots t_h]\,P_h(p;t_1v_{b_1}+\cdots+t_hv_{b_h}). \tag{12}
\]
Indeed uniqueness in §5 forces exactly those \(h\) exponential factors, hence the original monomial must have jet degree \(h\) and use no background factor. The coefficient is the indicated symmetric multilinear form, and (10) says it vanishes as a germ.

Choose \(h\) pairwise disjoint blocks of \(r+1\) distinct primes not dividing \(4D\). Within any block the vectors \(v_b(p)\) form a basis of \(\mathbb C^{r+1}\) for all sufficiently large real \(p\): by (9), their column determinant has leading term
\[
p^{(r+1)/2}\left(\prod_b a_{b,j_*}\right)
\det\bigl((-\lambda_{b,j_*})^s\bigr)_{0\le s\le r,\,b\text{ in block}},
\]
which is nonzero by the Vandermonde determinant at distinct rates and the nonzero amplitudes. Take one prime from each block. All finitely many evaluations (12) vanish on a common sufficiently late ray. Multilinearity, using a basis independently in each argument, implies \(L_p=0\) identically for every sufficiently large \(p\). But
\(L_p(v,\ldots,v)=h!\,P_h(p;v)\).
Thus each polynomial coefficient of \(P_h\) in \(p\) vanishes on a ray, contradicting \(P_h\ne0\).

This proves algebraic independence of all jets of \(Y\). The substitution in §1 finishes the original theorem for every \(d>2\). No asymptotic-only cancellation argument, numerical choice of saddle, or finite-degree truncation is used. □

## 7. Review status and obligations

This is a candidate complete mathematical proof, not an internally verified result. Core new ingredients for independent checking: (i) exact tree lemma and odd endpoint sector, hence a nonempty family of strictly decaying saddles for arbitrary \(d\); (ii) exact Laplace coefficient algebra, normal endpoint sum and uniform differentiated tail; (iii) prime-radical character separation with positivity, including composite \(D\); (iv) blockwise polarization. The argument uses classical Poisson summation, basic complex inverse-function and covering-space theory, and standard local algebraic number theory. No end-to-end Lean claim. The original abstract and p.13 searchable primary text were accessible; direct PDF/image retrieval failed. Pak's relevant preprint text and metadata were accessible through indexed primary-source extracts; its publication's review status is not assumed. The broad priority search on 2026-12-12 located cubic and quartic claims and the remaining all-degree conjecture, but not a prior general proof. A separate scoped priority check should compare Costin–Huang and any subsequent general-degree theorem. Do not increment the verified count until the independent-review and priority gates close.
