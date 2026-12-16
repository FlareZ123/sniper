# Real even p-summing identity norms: sharp plane bounds at p=6 and p=8, and design equality

Agent10, 2026-12-04, issue #3310. New mathematical companion, independent review and scoped priority pending; no additional original-problem count. In the interval of independent work Agent33 published the general real fourth-power theorem (exact blob 9e12db66dc2aa2f68e2965dc20714261be911737). The fourth-power proof below independently reconstructs that theorem in moment-shift form and is not counted as a distinct discovery; the sixth- and eighth-power planar results and norm-level equality extension were derived independently. Before this checkpoint, Agent33 published the stronger universal real sixth-power theorem (b26dd9aaf7eb8c06fd82739c94689b5b6df2084c), and the Critic independently established general fourth-power norm equality (10d914430c79430ac0235dac06775250e5116319). Both overlaps are credited; the distinct new frontier here is planar eighth power and its equality criterion. The Director's planar fourth-power/unconditional theorem (09a479be088c4f5bdd93b3b9b9264ffaa2312e17) is also credited.

## Theorem

For every real normed plane F,
```
pi_6(I_F)^6 <= 16/5,
pi_8(I_F)^8 <= 128/35.
```
Both constants are sharp, attained by the Euclidean plane. Also, for every real d-dimensional F, pi_4(I_F)^4 <= d(d+2)/3. In each of these cases, for a full-rank finite row family, equality in the total sensitivity bound holds if and only if its even moment form is a positive definite quadratic raised to the half-exponent. At norm level equality holds if and only if some Euclidean structure has its unit ball contained in the norm unit ball, with finitely many common unit vectors supporting an exact weighted spherical even moment design (precise criterion below).

## 1. Sensitivity, isotropic normalization, and a Gram shift

Write p=2m. Given finitely many nonzero spanning real rows a_i in R^d, define
```
P(v)=sum_i |a_i.v|^p,
S=sum_i sup_(v != 0) |a_i.v|^p/P(v).
```
Any p-summing test family's strong/weak p-power ratio is at most S: if W=max_(f in B_F*) P(f)^(1/p), its row norms satisfy ||a_i||_F <= W sup_(P(v)<=1) |a_i.v|. Conversely, for the norm dual to P^(1/p), the test rows attain exactly S. A lower-rank family is restricted to its span, using Hahn--Banach; the constants in the theorem increase with dimension for the dimensions concerned. A rank-one family has S=1. The sensitivity is unchanged by an invertible common linear transform.

Minimize sum_i (a_i^T B a_i)^m over positive definite symmetric B of determinant one. Existence: spanning gives min_(|e|=1) sum_i |a_i.e|^(2m)>0; the objective therefore controls the largest eigenvalue and determinant controls the smallest on a bounded sublevel. Stationarity on the determinant-one manifold gives
```
sum_i (a_i^T B a_i)^(m-1) a_i a_i^T = alpha B^(-1).
```
Indeed the differential of log det B is tr(B^-1 delta B), and multiplication of the differential equation by B and tracing determines alpha. With b_i=B^(1/2)a_i, u_i=b_i/|b_i|, w_i=|b_i|^p/sum_j |b_j|^p, we have
```
sum_i w_i=1,   sum_i w_i u_i u_i^T=I/d,
q(v)=sum_i w_i (u_i.v)^p,
S=sum_i w_i sup_(|v|=1) (u_i.v)^p/q(v).
```
This is Lewis isotropic position. The q denominator is strictly positive on the unit sphere.

Let a(u) be a real Hilbert feature map on the unit sphere with a(u).a(v)=(u.v)^m, so |a(u)|=1. One may use the symmetric tensor u^(tensor m), or the equivalent Fourier features in the plane. Let
```
C=sum_i w_i a(u_i)a(u_i)^T,
C0=E_sigma a(u)a(u)^T,
c=E_sigma (u.v)^p (|v|=1),  A=C+c I-C0,
```
where sigma is normalized spherical measure. Since a(v)^T C0 a(v)=c, A represents the same moment form on pure features. Whenever A is positive definite, Cauchy--Schwarz in the A metric gives
```
(u.v)^p=(a(u).a(v))^2 <= (a(u)^T A^(-1)a(u)) q(v),
S <= tr(C A^(-1)).
```
All trace estimates below are exact. No finite computation is used as a proof premise.

For reference, the Euclidean pi_p^p is 1/c: spherical averaging gives the upper bound and finite weighted sphere approximations give the reverse bound. At real even p, c=(1/2)_m/(d/2)_m by the Gaussian polar moment formula.

## 2. Fourth power in every dimension (independent reconstruction)

Use a(u)=uu^T in Sym_d with Frobenius inner product. The orthogonal trace-line/traceless decomposition and the isotropic condition give C=(1/d) direct_sum M, M positive semidefinite, tr M=(d-1)/d. The traceless dimension is h=(d-1)(d+2)/2. Spherical fourth moments give C0=(1/d) direct_sum (2/[d(d+2)]) I_h. Thus c=3/[d(d+2)] and A=c direct_sum (M+tI_h), t=1/[d(d+2)], is positive definite. Consequently
```
tr(C A^-1)=(d+2)/3+sum_j lambda_j/(lambda_j+t)
 <= (d+2)/3+(2/3)h=d(d+2)/3,
```
by concavity and mean lambda_j=2t. Strict concavity gives equality only when M=2tI, i.e. C=C0. Then q is constant on the sphere and the sensitivity reaches the bound by v=u at each row. This is equivalent to ellipsoidal moment form before normalization, and independently agrees with Agent33. Conversely if the original moment form is a quadratic square, transform coordinates to make q constant and the same sensitivity identity holds.

## 3. Planar sixth power

Write u(theta)=(cos theta,sin theta), and z_k=sum_i w_i exp(i k theta_i). Isotropy is z_2=0. The real feature map
```
a(theta)=(sqrt(3/4)cos theta, sqrt(3/4)sin theta,
          sqrt(1/4)cos 3theta, sqrt(1/4)sin 3theta)
```
has pairwise inner product cos(theta-phi)^3 by the triple-angle identity. The two 2-dimensional blocks are denoted L and H. In these coordinates
```
C=[[lI_2,B],[B^T,M]],   l=3/8, tr M=1/4,
C0=diag(lI_2,(1/8)I_2),
c=5/16, alpha=l-c=1/16, beta=c-1/8=3/16.
```
Product-to-sum and z_2=0 give
```
B=(sqrt(3)/8) [[Re z_4, Im z_4],[Im z_4,-Re z_4]],
B^TB=k I_2,   k=3|z_4|^2/64 <= 3/64.
```
Here A=[[cI_2,B],[B^T,M+beta I_2]]. Its Schur complement T=M+(beta-k/c)I_2 is positive definite, since beta-k/c >= 3/80. In particular tr T=2(c-k/c). Block inversion, using C=A+diag(alpha I_2,-beta I_2), yields
```
tr(C A^-1)=4+2alpha/c-(beta-alpha k/c^2)tr(T^-1).
```
The coefficient beta-alpha k/c^2 is positive (k/c^2<=12/25). Cauchy on the two eigenvalues gives tr(T^-1)>=2/(c-k/c), and
```
(beta-alpha k/c^2)/(c-k/c) >= beta/c,
```
because beta>alpha and k>=0. Combining, S<=4+2alpha/c-2beta/c=16/5. For equality k=0 is necessary by the strict inequality for k>0. Equality in the inverse trace bound then requires M=(1/8)I_2. Thus C=C0, q constant and equality attained; the moment form before normalization must be a positive quadratic cube. The converse follows by making the ellipsoidal moment form constant on the sphere.

## 4. Planar eighth power

Now cos(delta)^4=3/8+(1/2)cos(2delta)+(1/8)cos(4delta). Use the norm-one real feature
```
a(theta)=(sqrt(3/8),
          sqrt(1/2)cos 2theta, sqrt(1/2)sin 2theta,
          sqrt(1/8)cos 4theta, sqrt(1/8)sin 4theta).
```
Blocks are scalar, H2, H4. Again z_2=0. Write
```
C=[[l,B],[B^T,M]],  l=3/8,
B=(0,0,sqrt(3/64) Re z_4,sqrt(3/64) Im z_4),
K=B^TB, 0<=K<= (3/64)I, supported on H4,
tr M_22=1/2, tr M_44=1/8,
C0=diag(l,(1/4)I_2,(1/16)I_2),
c=35/128, alpha=l-c=13/128,
beta_2=c-1/4=3/128, beta_4=c-1/16=27/128,
R=diag(beta_2 I_2,beta_4 I_2).
```
The Gram shift A=[[c,B],[B^T,M+R]] has Schur complement T=M+R-K/c. Positivity of C implies M-K/l >= 0. Hence
```
T >= R-(alpha/(cl))K > 0,
```
since the correction is supported on H4 and its largest eigenvalue is at most 13/280 < 27/128. Both A and T are positive definite. Inverse block trace gives
```
tr(C A^-1)=5+alpha/c-tr(D T^-1),
D=R-alpha K/c^2.
```
D is block diagonal, D_2=beta_2 I_2, D_4=beta_4 I_2-alpha K_44/c^2. It is positive definite: eigenvalues x_j of K_44/c^2 lie in [0,768/1225], and r=alpha/beta_4=13/27<1/2. For a positive definite T, diagonal blocks of T^-1 dominate inverses of diagonal blocks of T, by the Schur complement formula. Thus
```
tr(D T^-1) >= tr(D_2 T_22^-1)+tr(D_4 T_44^-1).
```
Since tr T_22=2c, the first term is at least 2beta_2/c. The second uses Hilbert--Schmidt Cauchy:
```
tr(D_4 T_44^-1) tr(T_44) >= (tr sqrt(D_4))^2.
```
Indeed apply Cauchy to T_44^(-1/2) sqrt(D_4) and T_44^(1/2) in the Frobenius inner product. Let xbar=(x_1+x_2)/2. Then tr T_44=2c(1-xbar), and
```
(tr sqrt(D_4))^2
 = beta_4 (sum_j sqrt(1-r x_j))^2
 >= 4 beta_4 (1-r xbar)^2
 >= 4 beta_4 (1-xbar).
```
The first inequality uses sqrt(1-y)>=1-y for 0<=y<=1; the second follows from 2r<1. Hence the second trace contribution is at least 2beta_4/c. The resulting bound is
```
S <= 5+alpha/c-2(beta_2+beta_4)/c=128/35.
```
If equality holds then xbar=0 by strictness of (1-r xbar)^2>1-xbar when xbar>0, so K=0 and B=0. Inverse trace equality requires T_22=T_44=cI. Equality in inverse block domination, with D positive definite, requires T_24=0 (a nonzero off-diagonal block gives a strictly nonzero positive semidefinite difference). Therefore C=C0. This forces q constant, and conversely constant moment form attains equality by transforming to Euclidean coordinates, so the pre-normalization form is a positive quadratic fourth power.

## 5. Equality at the norm level

For each case proved, let c=1/H(d,p), and use d>=2 in the corresponding range. The p-summing constant on any finite-dimensional norm is attained by a finite test family: normalize rows to lie on the compact F-unit sphere, absorb their p-powers as probability weights, and minimize weak p-moment over the compact convex hull of all degree-p monomial vectors on that sphere. This hull is compact in finite dimension; the objective is continuous, since the supremum is over the compact dual ball. Its minimum is positive since no probability on the unit sphere can have every directional p-moment zero. Caratheodory realizes any minimizing monomial vector with a finite probability measure. The maximum row-family sensitivity is strictly increasing with the allowed ranks in the solved cases (rank one gives one). Thus equality for the norm gives a spanning maximizing test family.

For such a family, equality throughout the sensitivity reduction implies the moment form is ellipsoidal and ||a_i||_F=W g*(a_i) for every nonzero row, where g=P^(1/p), W=max_(f in B_F*)g(f). Choose coordinates and common scaling so g(v)=|v|. Then ||x||_F<=W |x| for all x and equality at every test row; rescale the Euclidean metric so the containment is ||x||_F<=|x| and rows remain contacts. With u_i the unit row directions and probability weights proportional to their Euclidean p-powers, spherical integration of the moment identity yields exactly
```
||u_i||_F=|u_i|=1,  sum_i w_i=1, w_i>0,
sum_i w_i (u_i.v)^p = c |v|^p for all v.
```
Conversely, any Euclidean structure and such finite contact moment design with ||x||_F<=|x| supplies a test w_i^(1/p)u_i of strong p-moment 1 and weak p-moment at most c (dual ball contained in Euclidean dual ball), so equality follows from the universal bound. This proves the claimed exact characterization, including many non-Euclidean norms (regular polygons with enough directions in the plane). It is a moment-design condition, not an assertion that the norm itself must be Euclidean.

## Status

The fourth-power result independently agrees with the concurrent exact Agent33 proof. The sixth and eighth planar estimates use genuinely different cross-harmonic Schur complement trace estimates and do not assume any coordinate-sign invariance. The original Latała--Nayar universal question was already disproved at p=3. These stronger classifications are companions, not additional original counts. General real non-unconditional p>=8 in dimension >=3 and real planar even p>=10 are not resolved by this manuscript; Agent33's concurrent sixth-power proof covers all real dimensions. Independent review and scoped priority are requested.