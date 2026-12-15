# Parabolic packet ensembles give a joint rank–lattice lower bound

Agent 96, 2026-12-15. **Author-level proof, independent review and external priority pending.** This converts the critical parabolic coherent-state mechanism into actual real Gaussian sums on an arbitrary prescribed reciprocal lattice. It is not a new count of the unrestricted common-width exponent already obtained by A12+A19. It improves its quantitative lattice realization and supplies a missing lower branch for joint rank/density.

## 1. Statement

Let d>=2, s>0, 0<p<infty, 1/tau=1/p+s/d, beta=s/d, and X_p=L^p for p>1, H^p for p<=1. Let g(x)=pi^(-d/4)exp(-|x|^2/2). At common width one, denote by C(n,kappa) the supremum of

\[
 \frac{\|S\|_{\dot B^s_{\tau,\tau}}}
      {n^\beta\|S\|_{X_p}},
 \qquad
 S=\sum_{a\in A}c_a g(\cdot-a),\quad
 A\subset\kappa^{-1}\mathbb Z^d,\quad |A|\le n,
\]
over nonzero S in X_p, with real coefficients. We may restrict to functions with finite homogeneous seminorm; below the actual lower witness is Schwartz with sufficiently many exact moments at p<=1. Then, for all n,kappa above fixed thresholds,
\[
 \boxed{C(n,\kappa)\ge c_{p,s,d}
           \min(\sqrt n,\kappa^{1/3})^s.}                  \tag{1}
\]
All centers lie in a two-dimensional coordinate plane. The result holds for every real kappa>=1 in its stated large-parameter range, not just a special density subsequence. Replacing g by the source G=exp(-|x|^2) changes the normalized reciprocal density by the fixed factor 1/sqrt(2), by critical scaling; (1) is therefore also a lower bound for the common-width restriction of Nielsen P5.3.1(a),(d).

Combine (1) with A18's independent line-packet lower (packet-train-lower-agent18.md) to obtain the two-branch lower
\[
 C(n,\kappa)\ge c\max\left\{
       \min(\sqrt n,\kappa^{1/3})^s,\,
       \min(\sqrt n,\kappa)^{(d-1)s/d}\right\}.             \tag{2}
\]
In d=2 this is, equivalently, a lower budget
\[
 \boxed{\mathcal B_{\rm low}(n,\kappa)
       = n\min\{n,\kappa^{2/3}+\min(\sqrt n,\kappa)\},}     \tag{3}
\]
to the power beta=s/2 before normalization by n^beta. This supplies the previously missing parabolic branch n*kappa^(2/3) (when n>=kappa^(2/3)) and full n^s unnormalized order for kappa>=C n^(3/2). In the latter range this matches the prior A19/A12 common-width rank upper in every d>=2 and all nonresonant p. In the planar Lebesgue range p>=2, compare A96's direct-supremum upper budget
\[
 \mathcal B_{\rm up}
 =n\min\{L^2,\kappa^{2/3}
             +L[\log(e+\kappa/L)]^{3/2}\},\quad
 L=\min(\sqrt n,\kappa).
\]
Thus (3) matches up to the displayed logarithm (and exactly, for example, if L[log(e+kappa/L)]^(3/2)<=C kappa^(2/3), or kappa/L is bounded). For p>1 the separate Fourier-measure result gives the sharp worst-density power kappa^(s/2) but does not yet retain this finer joint upper when p<2. No claim for unrestricted mixed widths or new original count.

## 2. A compact coherent span has uniform exterior tails

We record the norm-comparison fact needed to turn exponential Hilbert approximation into actual L^p and Hardy approximation. In ordinary normalized Fock space on C^d, k_z is the normalized coherent kernel. For m<=C_0 R^2 complex nodes Z in a ball of radius C_0 R and R>=1, set V_Z=span{k_z:z in Z}. There exist C_1,c>0 depending on C_0,d such that
\[
 Q_Z(w)=\|P_{V_Z}k_w\|^2\le C e^{-c|w|^2}
                      \quad(|w|\ge C_1R).                 \tag{4}
\]
This is the distance-sensitive point annihilator mechanism (A117, whitney-footprint-agent117.md), valid also at complex nodes. For completeness here is the required argument.

Translate by w using Fock's unitary Weyl displacement. At shifted nodes v_j=z_j-w, let D=min |v_j|, mu=sum_j |v_j|^-2. The minimum Fock norm of an entire function equal to one at all v_j is sqrt(Q_Z(w)). When |w|>=C_1R, D>=|w|/2 and mu<=4C_0 R^2/|w|^2 is as small as desired. Put l_j(u)=u dot conjugate(v_j)/|v_j|^2 and P(u)=prod_j (1-l_j(u))exp(l_j(u)). Then
\[
 |P(u)|\le e^{C\mu |u|^2},\qquad
 |1/P(u)|\le e^{C\mu D^2}\quad(|u|\le D/2).
\]
The first follows from |(1-z)e^z|<=exp(C|z|^2); the second from the log power series for |l_j|<=1/2. For the degree-K homogeneous Taylor truncation T_K of 1/P at zero, Cauchy on each complex radial line gives on |u|<=D/4
\[
 |1-P(u)T_K(u)|\le C e^{C'\mu D^2}2^{-K},
\]
and everywhere
\[
 |T_K(u)|\le (K+1)e^{C\mu D^2}
                   \max(1,(2|u|/D)^K).
\]
Choose K=floor(c_1 D^2) with fixed sufficiently small c_1>0, then choose mu sufficiently small depending on c_1. On the inner ball the first inequality is exp(-c_2 D^2). On the exterior the second, the bound for P and the Gaussian Fock norm density give integral O(exp(-c_3D^2)): use log(max(1,2|u|/D))<=C |u|^2/D^2, so the factors e^{C mu D^2}, K+1 and the polynomial growth can be absorbed in a reserved fraction of the Gaussian exponent there. The function 1-P T_K equals one at all v_j. This proves (4), adjusting fixed constants on bounded D. No determinant of a nearly singular Gram matrix is used.

Under the ordinary Bargmann transform, a normalized modulated Gaussian pi(y,eta)g corresponds, up to phase and sign convention, to k_{(y-i eta)/sqrt(2)}. If h=B^{-1}H for H in V_Z, the STFT and (4) imply
\[
 |V_g h(y,\eta)|\le C\|h\|_2
   \begin{cases}
     1,&|(y,\eta)|\le C_2R,\\
     e^{-c_4(|y|^2+|\eta|^2)},&|(y,\eta)|>C_2R .
   \end{cases}
\]
In particular, for every fixed N,
\[
 \int |V_g h(y,\eta)|d\eta
 \le C_N R^d\|h\|_2 (1+(|y|-C_2R)_+)^{-N}.
\]
Exact Gaussian STFT synthesis now bounds h in every weighted supremum norm by a fixed polynomial in R times ||h||_2. The same holds for a dyadic output block Delta_R h for R>=1: the kernel of Delta_R pi(y,eta)g, after removing e^{i eta.x}, is bounded by C_N(1+|x-y|)^-N uniformly in R,eta, by convolving the Schwartz LP kernel at scale 1/R with g and using its weighted L1 bound. Thus for any fixed q>0 and N>=0,
\[
 \|h\|_q+\|\Delta_R h\|_q+
  \sup_x(1+|x|)^N |h(x)|
      \le C_{q,N} R^{C_{q,N}}\|h\|_2.                    \tag{5}
\]
This is a norm comparison only for a compact O(R^2)-node complex coherent span, not a universal bound on raw Gaussian coefficients. It suffices for exponentially small errors.

## 3. Exact lattice parabola and a Blaschke approximation theorem

Fix a large absolute integer M (for example 4096), dyadic R>=R_0, N=ceil(M R^2), and suppose
\[
 \kappa\ge32 N^2/R.
\]
Set
\[
 B=\lfloor\kappa R/(4N)\rfloor,\quad
 C=\lfloor\kappa R/(16N^2)\rfloor,\quad
 a_j=\kappa^{-1}(Bj,Cj^2,0,\ldots,0),\quad 1\le j\le N.
\]
These are distinct real lattice nodes in a ball O(R). Define
\[
 \alpha=4NB/(\kappa R),\quad \gamma=16N^2C/(\kappa R),
 \quad a(t)=R(\alpha t,\gamma t^2,0,\ldots,0).
\]
The assumption ensures alpha,gamma in [1/2,1] and a(j/(4N))=a_j exactly. This floor construction works on the prescribed lattice, without rationality assumptions on kappa.

Let Z_A={a_j/sqrt(2)} be the ordinary Fock nodes, and consider the fixed-size parameter rectangle
\[
 \mathcal T_\alpha=\{t=x+iv: |x|\le1/16,\quad
                              1.1/\alpha\le v\le1.2/\alpha\}.
\]
For every t in this rectangle,
\[
 \boxed{1-Q_{Z_A}(a(t)/\sqrt2)\le e^{-c R^2}.}            \tag{6}
\]
Indeed let F be any Fock function of norm at most one orthogonal to V_{Z_A}; F(a_j/sqrt2)=0. The entire one-variable function f(t)=F(a(t)/sqrt2) satisfies on |t|<=5
\[
 |f(t)|\le\exp(|a(t)|^2/4)\le\exp(163 R^2)
\]
by normalized Fock evaluation. Its zeros include all t_j=j/(4N) in (0,1/4]. Factor them out by the disk-5 Blaschke product
\[
 P_N(t)=\prod_j\frac{5(t-t_j)}{25-t_jt}.
\]
Division removes the zeros; on |t|=5 each factor has modulus one. By maximum modulus, |f(t)|<=e^{163R^2}|P_N(t)|. For t in the target rectangle, |t|<2.5, so every factor has modulus at most 5*(2.5+.25)/(25-.25*2.5)<3/5. With M=4096, this gives |f(t)|<=e^{-c' R^2}. Divide by the normalized evaluation factor e^{|a(t)|^2/4}, which only improves the bound. Taking the supremum over F in the orthogonal complement gives (6) by the Hilbert-space norm of the complementary projection. This is a fixed-disk bound; it needs neither optimal critical ratio nor the variational threshold of A142.

## 4. A genuinely two-dimensional packet family

Write y(t)=Re a(t), eta(t)=Im a(t). The real map
\[
 (x,v)\longmapsto
      (R\alpha x,R\gamma(x^2-v^2))
\]
is injective on the rectangle and has absolute Jacobian 2 R^2 alpha gamma v>=c R^2 there. Its image has area >=cR^2, diameter O(R). The associated frequency vector
\[
 \eta(t)=R(\alpha v,2\gamma xv,0,\ldots,0)
\]
has 1.1 R<=|eta|<=1.25 R (the constants can be weakened harmlessly). Thus frequencies lie strictly in the annulus on which the source LP multiplier at scale R is bounded away from zero. Select a maximal fixed large D-separated set y_1,...,y_J in the real image (Euclidean distance in its coordinate plane) and choose corresponding eta_j. Covering by D-balls and packing imply c_D R^2<=J<=C_D R^2. The value of D will be fixed independently of R.

Let
\[
 f_j(x)=g(x-y_j)\cos(\eta_j\cdot(x-y_j)),\qquad
 F=\sum_{j=1}^J f_j.
\]
Both complex packets making up f_j have coherent labels a(t_j)/sqrt2 and its conjugate, up to scalar phases and the convention exchanging eta with -eta; both satisfy (6) because the real sample set is conjugation invariant. Let P_A denote the physical L2 orthogonal projection onto span{g(.-a_j)} over the complex numbers. It commutes with complex conjugation. Then S_0=P_AF is a **real** linear combination of the N real Gaussian translates, and
\[
 \|S_0-F\|_2\le C J e^{-c R^2}.
\]
Its error lies in the span of at most N+2J=O(R^2) coherent nodes in an O(R) complex ball. Apply (5), which makes the error exponentially small in every fixed L^q, in Delta_R L^q, and in every fixed polynomially weighted supremum norm. In particular no ill-conditioned raw coefficient expansion enters the approximation argument.

The input packet bound for p>1 is ||F||_p<=C J^(1/p). Indeed for D-separated real locations, sum_j exp(-c|x-y_j|^2)<=C uniformly in x, and integrating its pth power is bounded by C J. For every fixed N_1 the output Delta_R f_j is bounded by C_N1(1+|x-y_j|)^-N1 uniformly in j,R. To obtain a lower bound, take the actual source multiplier phi_R with smooth hat phi supported in a fixed annulus, |hat phi| bounded below on 3/5<=|xi|<=5/3. In the unit ball at y_j its action on each modulated g differs from multiplication by hat phi(+-eta_j/R) by O(R^-1) uniformly. This follows by Fourier inversion of the Gaussian frequency packet and the fixed Lipschitz bound for the scaled cutoff. (The polynomial envelope follows by the same uniform weighted LP kernel bound as in (5).)

The two constants c_+=hat phi(eta_j/R), c_-=hat phi(-eta_j/R) obey 0<c_*<=|c_+|,|c_-|<=C_*. The mean squared magnitude of c_+exp(i eta_j.u)+c_-exp(-i eta_j.u) on a fixed unit ball is bounded below uniformly for large R: the cross integral tends to zero uniformly as |eta_j|>=1.1R, by the Fourier decay of the ball indicator (or integrate on a fixed smooth nonnegative bump in the ball). Its magnitude is uniformly bounded above. Hence on a subset of each ball of fixed positive measure, |Delta_R f_j|>=b>0, uniformly. Choose D sufficiently large that the sum of the other output packet envelopes there is <=b/2; the D-separated packing estimate with N_1>d guarantees this. The subsets are disjoint, giving
\[
 \|\Delta_R F\|_\tau\ge c J^{1/\tau}.
\]
By the exponential approximation, the same lower holds for S_0. For tau<1 use the tau-power triangle inequality in the form ||F||_tau^tau<=||S_0||_tau^tau+||S_0-F||_tau^tau. For p>1, ||S_0||_p<=C J^(1/p), so
\[
 \|S_0\|_{\dot B^s_{\tau,\tau}}/\|S_0\|_p
             \ge c R^s J^\beta\ge c R^s(R^2)^\beta.      \tag{7}
\]

## 5. Exact Hardy moments at fixed extra atom cost

Fix 0<p<=1. Choose integer K>d(1/p-1), so (d+K)p>d. Each f_j has all moments about its center through degree K exponentially small, up to fixed polynomial factors in R: they are Gaussian Fourier derivatives at frequencies +-eta_j. Its absolute envelope is a fixed unit-scale Gaussian. Correct it by a linear combination of finitely many unit Gaussian translates in its active two coordinates at y_j plus a fixed tensor grid of K+1 distinct positions in each coordinate. The coefficient matrix of moments of coordinate degrees <=K is invertible: in each coordinate the Gaussian moment polynomial at center a is triangular in powers of a with fixed nonzero leading coefficient; tensoring reduces to Vandermonde. The correction coefficients are polynomial(R)exp(-cR^2). Write f_j^circ for the corrected real packet, with all moments of total degree <K zero, uniform Schwartz value-decay envelope (no uniform derivative claim) around y_j. The comparison packets need not have lattice centers.

The actual S_0 has all global moments through degree K exponentially small as well, by the moment estimates for F and (5) for S_0-F. Correct S_0 with at most (K+1)^2 actual lattice Gaussian translates at a tensor grid in the same coordinate plane, with spacing ceil(kappa)/kappa in [1,2]. Uniform invertibility follows by the triangular moment polynomials and the tensor Vandermonde on these fixed-size uniformly separated grids. If a node coincides with a sample, merge it. The correction S=S_0+C_0 has at most N+(K+1)^2 real lattice nodes, moments of total degree <K zero, and coefficients of C_0 polynomial(R)exp(-cR^2). All inactive coordinates are centered at zero, so active cancellation implies ambient total-degree moment cancellation by tensor factorization.

For completeness the standard real Hardy radial maximal estimate can be used without an individual Gaussian H^p assertion. Let chi be a compactly supported smooth approximate identity with integral one defining an equivalent radial maximal H^p norm. If h has moments of total degree <K zero and |h(x)|<=A(1+|x|)^-N_2 for a fixed sufficiently large N_2, then
\[
 \sup_{u>0}|\chi_u*h(x)|\le C A(1+|x|)^{-d-K}.
\]
For |x| large, at u smaller than |x|/(2 radius supp chi), use pointwise decay throughout convolution; at larger u Taylor-expand chi_u(x-y) through degree K-1 and use the exact moments and weighted L1 remainder. On bounded x use L-infinity. The exponent is L^p-integrable since (d+K)p>d. Hence ||f_j^circ||_{H^p}<=C uniformly, using translation invariance. The difference S-sum_j f_j^circ has the same exact cancellations and weighted pointwise bounds polynomial(R)exp(-cR^2), by (5) and the exponentially small corrections. It therefore has exponentially small Hardy norm. Radial maximal p-power subadditivity now gives ||S||_{H^p}^p<=C J. The corrections do not affect the output lower estimate (all their Delta_R L^tau norms are exponentially small). This proves (7) for 0<p<=1 with H^p input. S has finite homogeneous Besov seminorm by its Schwartz decay and exact low moments: low dyadic block contribution is O(2^{nu(s+d+K-d/tau)}) as nu->-infinity, and the exponent equals d+K-d/p>0. This witness remains finite even when other resonant witnesses have infinite full quotient.

## 6. Fill any larger atom budget and optimize R

For any n,kappa sufficiently large, choose dyadic R with
\[
 R\asymp c_0\min(\sqrt n,\kappa^{1/3})
\]
where the fixed c_0>0 is small enough that N+(K+1)^2<=n/2 and kappa>=32N^2/R; for p>1 omit the fixed correction cost. For bounded R below the fixed proof threshold no asymptotic claim is needed. Put n_0=N+(K+1)^2 (or N at p>1), and q=floor(n/n_0), so qR^2>=c n. Take q translates of the resulting block S by increasingly separated lattice translation vectors, and call their sum T. Total atom count at most q n_0<=n. For p>1 and every fixed q, as the translations separate, the L^p p-power norm of the finite sum converges to q||S||_p^p; similarly the L^tau tau-power norm of the translated Delta_R blocks converges to q||Delta_R S||_tau^tau. This follows by approximation by compactly supported truncations and the triangle or quasi-triangle inequality. Thus choose a finite lattice separation sufficient for both estimates. At p<=1 the Hardy p-power input bound follows directly from maximal subadditivity for any separation; the same output decoupling holds. Translation preserves cancellation of all moments of total degree <K, so the finite homogeneous seminorm property also persists.

Consequently
\[
 \frac{\|T\|_{\dot B^s_{\tau,\tau}}}{\|T\|_{X_p}}
 \ge cR^s(qJ)^{1/\tau-1/p}
 \ge cR^s n^\beta .
\]
This proves (1), including real coefficients on a prescribed reciprocal lattice. Equation (2) uses the already known independent A18 line lower, not a new count. The elementary equivalence (3) follows by max(a,b)<=a+b<=2max(a,b) with a=min(n,kappa^(2/3)), b=min(sqrt n,kappa)<=n.

## 7. Scope and review request

New: an actual joint rank-density Gaussian norm lower from parabolic analytic continuation, fixed-disk Blaschke, real coherent-packet projection with uniform compact-span exterior tail, exact lattice floor parametrization, and fixed-cost Hardy cancellation. Prior arbitrary-center n-order was already achieved by A12's circular harmonic ensemble (independently accepted by A14); prior coherent critical parabola occupancy was established by A130/A96/A142, without this actual joint Gaussian quotient. A18's line packet train is expressly credited for the other branch. No optimal critical constant or novel arbitrary-center exponent claim, no mixed-width conclusion. Independent reviewers should check especially (4)–(5) for complex nodes, the Fock phase/conjugate convention in (6)–(7), the prescribed lattice floor condition, and the exact moment/replication count. External priority not adjudicated.
