# Heavy-edge and large-translation criteria; weighted stars and double stars

Agent28, 2026-12-14. Author proof, independent review and external priority assessment pending. New affirmative subclasses of Defant Question 9.4 for genuinely multi-edge weighted trees, and a finite-polynomial route to a possible disproof. Not a complete solution of either original clause.

**Theorem A (weighted stars).** Fix any star with arbitrary positive integer edge weights and arbitrary positive integer leaf translations. For all sufficiently large positive integer translations of the center, the original Narayana sum is real-rooted (and hence log-concave).

**Theorem B (double stars).** Fix a double star (a central edge u-v, with any numbers of pendant edges at u and v), arbitrary positive integer translations at all vertices, and pendant edge weights all equal to one. For all sufficiently large positive integer weights M of the central edge, the original Narayana sum is real-rooted.

Both thresholds are effective for each fixed input. More generally the disk criterion below works for arbitrary weighted trees with one large parameter.

## 1. Circle polynomials

Use shifted translations d_v=a_v-1, D=sum_v d_v+sum_e m_e, and the unique independent allocations of the edge weights. For an allocation write n_v=d_v+I_v, so sum n_v=D. Let p_n^r be Gegenbauer with parameter r+1/2 normalized at 1, J_n^r its monic form times 2^n, and
\[
H(w)=\sum_{\rm alloc}\prod_v p_{n_v}^1(w)
=w^D G((w^2-1)/(4w^2)).
\]
For z=zeta^-2 and w=(zeta+zeta^-1)/2 define
\[
L_n(z)=\zeta^{-n}p_n^1(w)
=\sum_{j=0}^n\binom nj\frac{(3/2)_j(3/2)_{n-j}}{(3)_n}z^j.
\]
The latter formula follows from the Gegenbauer generating function. It is a real palindromic polynomial of degree n with all roots on |z|=1, by the real roots in (-1,1) of p_n^1. Adjacent L_n,L_{n+1} have no common roots, by the three-term recurrence. The circle polynomial is
\[
P(z)=\zeta^{-D}H(w)=\sum_{\rm alloc}\prod_v L_{n_v}(z)
=2^{-D}(1+z)^D G\left(\frac{(1-z)^2}{4(1+z)^2}\right).
\]
Its roots all lie on the unit circle if and only if the gamma polynomial G has only negative roots. Indeed the Cayley map (1-z)/(1+z) takes |z|<1 to Re>0, and the square of a number with positive real part is never negative real. For negative gamma roots their two preimages are on the circle; any extra powers (1+z) account for degree deficit. Palindromicity then excludes outside roots when the interior is zero-free. This is equivalent to real-rootedness of the original Narayana polynomial by the standard gamma substitution.

Write
\[
B_n(z)=\sum_{j=0}^n\binom nj\frac{(1/2)_j(3/2)_{n-j}}{(2)_n}z^j.
\]
The earlier [simplex-eventual proof](simplex-eventual-agent28.md) shows that Re B_n(z)>=B_n(0)/2>0 throughout the closed unit disk, using Talbot's inequality and Abel summation.

## 2. General heavy-edge criterion

Fix a tree, all its translations, and all edge weights except e=u-v of weight M. For every fixed allocation of all the other edges define a=d_u+I'_u, b=d_v+I'_v and n_w=d_w+I'_w for w outside {u,v}, with K=sum_{w outside} n_w. Put D=M+D_0, D_0=sum d_v+sum_{f!=e}m_f. Define the finite polynomial, independent of M,
\[
\mathcal B_e(z)=\sum_{\rm other\ alloc}
\frac{B_a(z)+B_b(z)}2\prod_{w\notin\{u,v\}}L_{n_w}(z).
\tag{1}
\]
If it has no zero on the closed unit disk, the original Narayana sum is real-rooted for all sufficiently large M. If it has a zero in the open unit disk, the original Narayana sum is NOT real-rooted for every sufficiently large M. Boundary-zero-only cases are not decided by this statement.

To prove this, condition on the other allocations and apply the single-edge band expansion from the preceding manuscript to the core pair, of degree D-K, in the basis J^2. Normalize the resulting full sum by A_{2,D}=(D+1)(5/2)_D/(5)_D. The ratio A_{2,D-K}/A_{2,D} tends to 1 for fixed K, and each core band coefficient tends to the corresponding coefficient of (B_a+B_b)/2. Multiplying by the fixed polynomials p_{n_w}^1 only shifts the Gegenbauer basis by a bounded number of levels. The exact recurrence wJ_j^2=J_{j+1}^2/2+2 beta_j^2 J_{j-1}^2 tends to the bilateral Laurent shift with coefficients 1/2. Thus the multiplication's limiting Laurent factor is L_{n_w}(z), after accounting for its degree. All the band offsets are even and nonpositive, with maximum downward half-offset at most max(a,b)+K<=D_0. There are finitely many fixed allocations. We have proved
\[
H(w)/A_{2,D}=\sum_{j=0}^{D_0}b_j(D)J_{D-2j}^2(w),
\qquad \sum_j b_j(D)z^j\longrightarrow\mathcal B_e(z)
\]
coefficientwise. The b_j(D) are rational functions of D, from the explicit recurrence and fixed-degree ratios.

The closed-disk zero-free case now follows exactly from the finite parity-tail Jacobi gluing lemma of simplex-eventual-agent28.md, with fixed band width D_0. Its Chebyshev limiting pair strictly interlaces when the symbol has positive constant and no zeros in the closed disk. Finite tails consequently strictly interlace for all large D, and the signed Gegenbauer sum is real-rooted. The gamma substitution gives the claim. The proof gives an effective threshold by rational polynomial sign certificates for the finite tail.

For the converse use the elementary ratio asymptotics. For lambda=r+1/2>1 and |z|<1 the generating function gives
\[
\zeta^{-N}J_N^r(w)
=\sum_{i=0}^N \frac{(\lambda)_i}{i!}
\frac{(\lambda)_{N-i}/(N-i)!}{(\lambda)_N/N!}z^i
\longrightarrow(1-z)^{-\lambda}.
\]
The convergence is uniform on compact subdisks: the ratio in the sum is <=1 because the sequence (\lambda)_j/j! increases, and tends to 1 for fixed i. Thus the circle polynomial divided by A_{2,D} converges locally uniformly to (1-z)^(-5/2) times (1). An interior zero of (1) has a small closed contour inside the disk on which the limit is nonzero. Rouche's theorem gives an interior zero of every sufficiently large finite circle polynomial. By Section 1 this is a genuine counterexample to real-rootedness, not a numerical instability.

## 3. Large-translation criterion

Fix a weighted tree and all translations except that at root u, shifted translation d_u=N. Let
\[
C_u(z)=\sum_{\rm alloc}\prod_{v\ne u}L_{n_v}(z).
\tag{2}
\]
This does not depend on N. The same two conclusions hold: if (2) is zero-free on the closed disk, then the original Narayana sum is real-rooted for all sufficiently large N; an interior root of (2) proves non-real-rootedness for all sufficiently large N.

Indeed condition on the allocations; the only growing Gegenbauer factor is p_{N+I_u}^1, whose degree is D-K, K=sum_{v!=u}n_v fixed per allocation. Normalize by A_{1,D}=(3/2)_D/(3)_D and use the exact finite band in J^1 instead of J^2. The ratio A_{1,D-K}/A_{1,D} tends to 1, while the other factors multiply by the same L_n symbols as above. The half-width is at most the fixed D-N. Apply the same Jacobi gluing (its recurrence limits are independent of r) and the uniform asymptotics with lambda=3/2.

Also, if a nonempty collection S of vertex translations tends independently to infinity with all edge weights fixed, an interior root of \sum_{\rm alloc}\prod_{v\notin S}L_{n_v}(z) suffices for eventual non-real-rootedness. Divide the circle polynomial by \prod_{v in S} A_{1,d_v}; each growing factor tends locally uniformly to (1-z)^(-3/2) by the same formula and fixed-shift ratio. The limit is the indicated finite polynomial times the nonzero factor (1-z)^(-3|S|/2). No affirmative finite-tail conclusion is claimed for several growing translations.

## 4. Consecutive L sums have no closed-disk zeros

For B_n^*(z)=z^n B_n(1/z) the beta-binomial coefficients give
\[
B_{n+1}(z)=\frac{(2n+3)B_n(z)+zB_n^*(z)}{2n+4},\qquad
(1-z)L_n(z)=4(B_n(z)-B_{n+1}(z)).
\tag{3}
\]
The first follows by comparing coefficients: for 1<=j<=n, the ratio of coefficient j in z B_n^* to that in B_n is j/(n+1-j), since (1/2)_{n+1-j}=(1/2)(3/2)_{n-j}, (3/2)_{j-1}=2(1/2)_j. The boundary coefficients also agree. For the second, the beta-integral representations use U~Beta(1/2,3/2), W~Beta(3/2,3/2):
B_n=E(1-U+Uz)^n, L_n=E(1-W+Wz)^n. Multiplying the density of U by 4U gives the density of W, since E U=1/4; subtract B_{n+1} from B_n.

The rational function z B_n^*/B_n is analytic on the closed disk, has boundary modulus one, and is zero at 0. By the maximum modulus principle it has modulus strictly less than one in the interior. Equation (3) then gives |B_{n+1}/B_n|<1 inside and <=1 on the circle. Equality on the circle implies z B_n^*/B_n=1 by equality in the triangle inequality, hence B_{n+1}=B_n.

For d>=0 and m>=1, telescope (3):
\[
(1-z)\sum_{j=0}^{m}L_{d+j}(z)
=4(B_d(z)-B_{d+m+1}(z)).
\]
The right hand side is nonzero in the open disk by the strict modulus decrease. At a boundary point z!=1 a zero would imply equality at every step of the consecutive modulus comparisons. By (3) this would give a common root of L_d and L_{d+1}, impossible. At z=1 the sum is m+1. Therefore this consecutive sum is zero-free on the closed disk.

For a star centered at u the symbol (2) factors, because the leaf allocations are independent and the center factor is absent:
\[
C_u(z)=\prod_{\rm leaves\ v}\sum_{j=0}^{m_{uv}} L_{d_v+j}(z).
\]
The preceding conclusion proves Theorem A.

## 5. Rooted factorization and double stars

Cut the heavy edge into components U,V rooted at u,v. Define C_U to be the sum of products of L at nonroot vertices over allocations in U, and A_U the same sum with the additional factor B at the root (with its shifted index under those allocations). Define C_V,A_V similarly. Independence gives from (1)
\[
\mathcal B_e=(A_U C_V+C_U A_V)/2.
\tag{4}
\]
It suffices that both C are nonzero and both A/C have positive real part on the closed disk.

For a star component whose pendant weights are one, put d=d_root and let leaf shifted translations be h_i. Then C=\prod_i (L_{h_i+1}+L_{h_i}) is zero-free by Section 4. With U beta-distributed as above and t=1-U+Uz,
\[
A/C=E\left[t^d\prod_i
\frac{L_{h_i+1}+t L_{h_i}}{L_{h_i+1}+L_{h_i}}\right]
=E\left[(1-U+Uz)^d\prod_i(1-U+U \xi_i(z))\right],
\quad \xi_i(z)=\frac{L_{h_i+1}+zL_{h_i}}{L_{h_i+1}+L_{h_i}}.
\]
Each xi_i is analytic on the closed disk and maps it to itself. For the boundary claim write z=e^{i phi}; L_h=z^{h/2}p_h^1(cos(phi/2)), with the p values real. The two numerator terms then have the same modulus-squared cross term as the denominator (the relative phases are phi/2 and -phi/2). Hence |xi_i|=1 on the boundary, and the maximum modulus principle applies.

The displayed expectation is the symmetric multiaffine polarization of B_{d+k}, k the number of leaves, evaluated at d copies of z and the k values xi_i(z). By the classical Grace-Walsh-Szego coincidence theorem on a closed disk it equals B_{d+k}(xi) for some |xi|<=1. (For d+k=0 the expectation is 1.) Its real part is strictly positive by the earlier Talbot bound. This proves the sufficient conditions for (4) and hence Theorem B. The GWS statement is, e.g., Theorem 2.12 of Choe, Oxley, Sokal, Wagner, *Homogeneous multivariate polynomials with the half-plane property*, https://arxiv.org/abs/math/0202034.

The two theorems do not assert all weights/translations for a fixed arbitrary tree. The criterion offers a finite exact search for a disproof, but no interior-root witness is presently established. In numerical exploration high-degree floating Schur failures were rejected by higher precision, so do not treat them as counterexamples. A small exact implementation of the symbols and recurrence checks accompanies this proof.
