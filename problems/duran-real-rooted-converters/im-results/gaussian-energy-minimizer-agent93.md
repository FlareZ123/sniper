# Eventual exact Gaussian energy radius: the unique pair-spike extremizer (A93)

Status: new author-level analytic theorem, independent review and priority check pending. This strengthens the leading asymptotic in [Gaussian outliers](gaussian-energy-outliers-agent93.md), pinned blob 8339380b0a6472d2e595bed1f778a4efbc8cf177. Only its uniform subcritical Gaussian theorem and Hermite transfer/phase argument are used below. No new claim of solving a separately enumerated original question is made.

## Theorem

For a monic real polynomial Q of degree N define its translation-invariant complex-root energy
\[
 S(Q)=\sum_{j=1}^N |z_j-\bar z|^2,\qquad \bar z=N^{-1}\sum_j z_j .
\]
Let E_N(F) be the supremum of s such that every monic real degree-N Q with S(Q)<=s has F(D)Q real-rooted (multiplicities allowed). For the Gaussian F(z)=exp(-sigma z^2/2), sigma>0, the following holds for all sufficiently large N.

Write m=N-1, n=N-2. Use monic probabilists' Hermite polynomials H_j=exp(-D^2/2)x^j, let lambda be the largest zero of H_m, and set g(x)=H_m(x)/H_(m-1)(x), t(x)=g(x)/g'(x). There is a unique x_N in (lambda,lambda+4N^(-3/2)) solving
\[
 N g(x_N)=x_N+t(x_N).
\]
The exact universal radius is
\[
 \boxed{ E_N(F)/\sigma=2\{m+g(x_N)^2/g'(x_N)\}
                       -(x_N+t(x_N))^2/N . }
\]
Every minimum-energy input whose Gaussian output has a multiple root, after scaling by sqrt(sigma), translation and possibly reflection, is
\[
 Q(x)=x^{N-2}((x-u_N)^2+v_N^2),\quad
 2u_N=x_N+t(x_N),\quad
 v_N^2=m+g(x_N)^2/g'(x_N)-u_N^2>0 .
\]
Its output has exactly one double real root and N-2 distinct simple real roots. All inputs of strictly smaller energy have simple real outputs. In particular
\[
 E_N(F)/\sigma=2(N-1)-\lambda^2/N-8/N^2+o(N^{-2})
              =2N-6+o(1).
\]
With a_1<0 the largest zero of Ai, the standard Hermite edge expansion yields
\[
 E_N(F)/\sigma=2N-6-4a_1 N^{-2/3}+2/N+O(N^{-4/3}).
\]
This is an exact eventually valid finite-degree characterization, not just a conjecture based on restricted test polynomials. The proof does not identify a numerical cutoff N_0, nor claim the same extremizer for a general LP symbol.

## 1. Collision minimization and the first upper bound

Scale and translate to sigma=1. The energy is continuous as a function of the coefficients of a monic polynomial: roots are continuous as an unordered multiset. The centered inputs with bounded energy form a compact set of real coefficient vectors. The locus of inputs whose Gaussian output has a multiple root is closed by the discriminant.

Its least energy is exactly E_N. Indeed, any nonreal output can be reached from H_N by scaling all centered input roots continuously from zero to their actual values. The first loss of simple reality is a multiple real root at no larger energy, strictly earlier if the final output has a nonreal root. Conversely a multiple real output can be perturbed into a nonreal output by replacing two identical real root factors with an arbitrarily small conjugate pair and applying the inverse heat operator exp(D^2/2). The input energy converges by continuity. A minimum-energy multiple-root output must itself be all-real (otherwise the scaling argument gives an earlier collision). All strictly smaller energies give simple real outputs.

For Q=x^n((x-u)^2+v^2), put a=2u and c=u^2+v^2. The raising identity (x-D)H_j=H_(j+1) and Hermite derivative identity give
\[
 R=e^{-D^2/2}Q=(x-a)H_m+(c-m)H_(m-1),\qquad S(Q)=2c-a^2/N .
\]
Thus a=lambda, c=m gives an actual double root at lambda and energy B_N=2m-lambda^2/N. This input is feasible because the Hermite tridiagonal Jacobi matrix, with off-diagonal entries sqrt(j), j=1,...,m-1, gives lambda<=2sqrt(m-1). Consequently v^2=m-lambda^2/4>=1. The minimum exists and E_N<=B_N.

We use two elementary quantitative Hermite facts. A Rayleigh vector on the last L coordinates of the Jacobi matrix, the positive first sine eigenvector of the length-L path, gives lambda>=2sqrt(m-L)cos(pi/(L+1)). Taking L of order m^(1/3) proves lambda=2sqrt(m)+O(m^(-1/6)) and B_N=2N-6+O(N^(-2/3)). Also any adjacent Hermite zeros are separated by at least pi/sqrt(m+1/2). In fact y=e^(-x^2/4)H_m solves y''+(m+1/2-x^2/4)y=0. Integration between adjacent zeros gives the Dirichlet energy identity, and Wirtinger's inequality gives the stated bound. All Hermite roots are simple by irreducibility of the Jacobi matrix.

## 2. A single potentially dangerous pair

Take a minimum collision input centered at its total root mean. By the uniform subcritical theorem of [the pinned Gaussian paper](gaussian-energy-outliers-agent93.md), Corollary C, for large N some nonreal root has modulus >0.9sqrt(N); otherwise S<=2N and the output is simple real. Its conjugate is also present. The remaining n roots have total squared modulus <=(2-2*0.9^2)N=0.38N. Recenter these remaining roots by their own (real) mean, translating the entire polynomial simultaneously. Write
\[
 Q=Q_0((x-u)^2+v^2),\quad Q_0\text{ monic and centered},\quad v>0 .
\]
Let S_0 be the centered energy of Q_0, eta=S_0/N<=0.38, a=2u, c=u^2+v^2, delta=c-m. The exact translation-invariant energy identity is
\[
 S=S_0+2c-a^2/N .
\]
This follows by subtracting N times the squared mean a/N from the uncentered sum S_0+2c. In particular a^2<=4c.

Define P=e^(-D^2/2)Q_0, P_1=e^(-D^2/2)(xQ_0), L=e^(-D^2/2)(xQ_0'-nQ_0). The commutation of D with the heat operator and its raising identity give
\[
 P_1'=mP+L,\qquad R=(x-a)P_1+\delta P-L.                 \tag{1}
\]
Because Q_0 is centered, deg L<=n-2 (including L=0).

## 3. Uniform control of the transfer rows

This is the quantitative estimate that controls the entire background Q_0, without assuming its degree or the number of its nonzero roots is bounded. Let its roots scaled by sqrt(N) be xi_j. Write
\[
 f_N(w)=\prod(1-\xi_j w)=\sum_{j=0}^n b_j w^j .
\]
Here b_0=1, b_1=0, sum |xi_j|^2=eta. The centered-product estimate |f_N(w)|<=exp(eta|w|^2/2), obtained from |(1-z)e^z|<=exp(|z|^2/2), and Cauchy's inequality give
\[
 |b_j|\le(e\eta/j)^{j/2}\quad(j>=2).
\]
For eta<=0.4 this is bounded by eta*(e/j)^(j/2)*0.4^(j/2-1). Also for |w|=1 the centered log expansion gives |f_N(w)|>=exp(-0.4/[2(1-sqrt(0.4))])>0.

In the scaled variable z=x/sqrt(N), let p_k=N^(-k/2)H_k(sqrt(N)z), h=p_m and k=p_(m-1). The coefficient row v_j representing p_(m-j) in (h,k) is defined by
\[
 v_0=(1,0),\quad v_1=(0,1),\quad
 v_j={N\over N-j}(zv_{j-1}-v_{j-2}),\quad 2<=j<=m.
\]
Use these polynomial rows even at zeros of h or k. Define
\[
 (A,B)=\sum_{j=0}^n b_j v_j,\quad
 (C,D)=\sum_{j=0}^n b_j v_{j+1},\quad
 (E,F)=-\sum_{j=0}^n j b_j v_{j+1}.
\]
They represent respectively N^(-m/2)P_1(sqrt(N)z), N^(-n/2)P(sqrt(N)z), and N^(-n/2)L(sqrt(N)z) in (h,k).

Uniformly on |z|<=3 the row deviations from (1,0),(0,1),(0,0) are O(eta), and their derivatives on |z|<=5/2 are O(eta). To see this, on |z|<=M, M>=1, the max-norm growth of v_j is bounded by (M+1)^(j-1) times product_{l=2}^j (1-l/N)^(-1). The average of the increasing terms -log(1-l/N) up to j is at most the full average up to m, bounded by 4 by comparison of log((N-2)!) with its integral. Thus the growth is bounded by (M+1)^(j-1)exp(4(j-1)), and the superexponentially summable coefficient bound gives the row estimates, including the factor j in the last row. Cauchy's estimate gives the derivative bounds.

For all sufficiently large N and z in [-2,2], we have the uniform bound
\[
 AD-BC>=d>0 .                                             \tag{2}
\]
Proof: on any subsequence extract a locally uniformly converging f_N by the normal family bound; its limit f has |f(w)| bounded below by the preceding positive constant on the unit circle. The finite-j row recurrence tends to v_j=zv_(j-1)-v_(j-2), with uniform tail control just proved. Thus the first two rows converge uniformly on [-2,2], and the limiting second row is (-B,A+zB) in terms of the limiting first row. If z=w+w^(-1), |w|=1, the first row evaluated against (1,w) is f(w), because v_j evaluated against (1,w) is w^j. The limiting determinant is A^2+zAB+B^2=|f(w)|^2. This also holds at z=+-2, without division by Im(w). The subsequence argument proves (2) with a uniform positive d.

By the pinned Gaussian outlier theorem, P and P_1 have simple real roots for all sufficiently large N; moreover the m roots t_i of P_1 lie in (-2sqrt(N),2sqrt(N)). For precision about the scaling: apply that theorem in the natural degrees n and m, not N; since the scaled input energies are bounded and the normalized root moduli bounded by a fixed rho<1, every subsequence of reversed products has a nonvanishing limit on the unit circle, by the centered log bound. All outputs therefore have simple real roots inside their natural interval (-2sqrt(degree),2sqrt(degree)). The raising identity P_1=(x-D)P gives strict interlacing with P by evaluating at the simple roots of P.

At any t_i, the first transfer row vanishes against (h,k). The second does not, by (2) and the absence of a common zero of h,k. Therefore
\[
 \ell(t_i):=L(t_i)/P(t_i)=(AF-BE)/(AD-BC)
\]
has absolute value <=K eta, with an absolute constant K. The identities of the two ratios follow by expanding determinants; no individual basis value needs to be nonzero.

## 4. Every minimizer has a tiny background

If delta<-K eta, (1) at all t_i has sign opposite P(t_i). Since P interlaces P_1, these signs and the two end signs of the monic degree-N polynomial R force N distinct real roots, contrary to collision. Hence delta>=-K S_0/N. The energy identity and a^2<=4c imply
\[
 NS>=2(N-2)m+(N-2K)S_0 .
\]
For example, NS>=NS_0+2(N-2)(m+delta), then use the lower bound on delta and K>=0. Comparing with S<=B_N gives
\[
 S_0=O(N^{-2/3}),\qquad \eta=O(N^{-5/3}),\qquad
 \delta=O(N^{-2/3}).
\]
The upper bound on delta follows from S>=S_0+2c(1-2/N), and the lower bound was already obtained. The same energy comparison gives
\[
 a^2>=\lambda^2+NS_0+2N\delta>=\lambda^2
\]
for large N. Reflect the input if necessary so that a>=lambda. Also a=O(sqrt(N)) by a^2<=4c.

## 5. Only the upper-edge pair of output roots can collide

Let r_i be the ordered zeros of H_m. We first prove
\[
 |t_i-r_i|<=C\eta/\sqrt N .                               \tag{3}
\]
If eta=0 this is exact. Otherwise, at x=r_i+-D_0 eta/sqrt(N), the Hermite spacing bound and H_m'=mH_(m-1) give
\[
 |k/h|={\sqrt N\over m}\left|\sum_j(x-r_j)^{-1}\right|
 \le C/(D_0\eta)+C\log N .
\]
The first transfer row A=1+O(eta), B=O(eta) now shows P_1 has the same signs as H_m at these two endpoints, by taking a sufficiently large fixed D_0; eta log N tends to zero. The intervals are disjoint, and the degree m gives exactly one root in each. This proves (3). In particular t_m=lambda+O(eta/sqrt(N)), and all t_i have spacing >=c_0/sqrt(N) for an absolute c_0>0.

Use exact partial fractions in (1):
\[
 R/P_1=x-a+\sum_i\gamma_i/(x-t_i),\quad
 \gamma_i=(\delta-\ell(t_i))/(m+\ell(t_i)).
\]
The residue identity uses P_1'=mP+L. It is valid also for zero residues, since the remainder in (1) has degree at most m-1. Thus |gamma_i|<=C N^(-5/3).

Choose c_1>0 sufficiently small relative to c_0. On each circle |x-t_i|=c_1/sqrt(N) for i<m, the distance to a is >=c_2/sqrt(N), since a>=lambda and (3) holds. The reciprocal-distance sum is <=C sqrt(N) log N, by the ordered spacing. Thus the partial-fraction correction is O(N^(-7/6)log N)=o(N^(-1/2)). Rouché compared to (x-a)P_1 gives exactly one zero in each of these m-1 disjoint disks; it is real and simple by real coefficients.

Put r=C_3 N^(-5/6) with a sufficiently large fixed C_3. Near the upper edge the other poles contribute O(N^(-7/6)log N)=o(r). If |a-t_m|>=3r, then a>t_m for large N; the radius-r disks around a and t_m are disjoint. On their boundaries the term gamma_m/(x-t_m) is bounded by C N^(-5/3)/r=(C/C_3^2)r, while |x-a|>=r. Rouché gives exactly one root in each, contradicting a multiple root. If |a-t_m|<3r, the radius-5r disk about t_m contains a and t_m, and its boundary has |x-a|>=2r; the same comparison gives exactly two roots there. These disks are disjoint from all lower disks because r=o(N^(-1/2)). This accounts for all N roots. The collision output is all-real by Section 1, so it has exactly a double root x in the upper disk, with all other roots simple, and
\[
 |x-\lambda|<=C_4 N^{-5/6}.                              \tag{4}
\]

## 6. Removing the background strictly improves the collision energy

We compare a collision in (4) with a pure pair spike having a double zero at the same x. Write s=x-lambda, and M_0(x)=sum_{i<m}1/(x-r_i). Uniformly in the complex disk (4), the spacing bound gives |M_0|<=C sqrt(N) log N, |M_0'|<=CN and |M_0''|<=CN^(3/2). Hence sM_0=o(1), and the pure Hermite ratio g=H_m/H_(m-1) is regular there, with
\[
 g={ms\over1+sM_0},\quad
 g'={m(1-s^2 M_0')\over(1+sM_0)^2},\quad
 g=O(N^{1/6}),\quad g'=m(1+o(1)),\quad
 g''=O(N^{3/2}\log N).
\]
For real x in the disk, g'>cN.

In this region put G=P_1/P, ell=L/P. From the transfer rows, with z=x/sqrt(N) and g_*=g/sqrt(N)=h/k,
\[
 G=\sqrt N\,(Ag_*+B)/(Cg_*+D),\qquad
 \ell=(Eg_*+F)/(Cg_*+D).
\]
The denominator is 1+O(eta), since g_*=O(N^(-1/3)); k is nonzero by the preceding formula for g (or H_m'=mH_(m-1) and 1+sM_0!=0). In particular P is nonzero. The row estimates in Section 3, g_*'=O(N) in the z variable, and the quotient rule give the uniform unscaled estimates
\[
 |G-g|=O(\sqrt N\eta),\quad |G'-g'|=O(N\eta),\quad
 |\ell|=O(\eta),\quad|\ell'|=O(\sqrt N\eta).
\]
For real x, G'>c'N. The value and derivative equations at the double zero are
\[
 (x-a)G+\delta-\ell=0,\qquad G+(x-a)G'-\ell'=0.
\]
Thus T=(G-\ell')/G', a=x+T, delta=ell+GT. For the pure pair at this same x set t=g/g', a_0=x+t, delta_0=gt=g^2/g'>=0, c_0=m+delta_0. The comparison estimates imply
\[
 |T-t|=O(\eta/\sqrt N),\qquad
 |\delta-\delta_0|=O(\eta),\qquad
 |a^2-a_0^2|/N=O(\eta/N).
\]
Indeed g=O(N^(1/6)), t=O(N^(-5/6)), and G' is of order N. The pure input is feasible: a_0=lambda+O(N^(-5/6)), so a_0^2/4<=N-2+O(N^(-1/3))<m<=c_0. The pure collision equations are exactly satisfied at x, giving a multiple root of its output.

The pure collision energy S_p=2c_0-a_0^2/N satisfies
\[
 S_p<=S-S_0+C\eta=S-(1-C/N)S_0 .
\]
For large N this is a strict improvement if S_0>0, contradicting global minimality. Therefore S_0=0: every minimizing collision input has all n background roots coincident. Notice that this compares against *arbitrary* backgrounds, not merely real ones, nor only backgrounds of bounded support.

## 7. Exact minimizer and edge correction

After the preceding reduction a minimizing collision is feasible in the interval (4), and its energy is
\[
 J_N(x)=2(m+g(x)t(x))-(x+t(x))^2/N,\quad t=g/g'.
\]
Every nearby x in this real interval gives a feasible pure pair by the same margin in Section 6 and the exact collision equations. Hence the minimizing collision is a stationary point. Differentiating, using g't=g, gives
\[
 J_N'=2(1+t')\{g-(x+t)/N\},\qquad
 t'=1-gg''/(g')^2=1+o(1)
\]
uniformly on (4). The factor in braces is strictly increasing there since its derivative is g'-(1+t')/N>0. At lambda it is -lambda/N<0, and at lambda+4N^(-3/2) it is positive by g'=m(1+o(1)) and lambda/sqrt(N)->2. The latter short interval is contained in the localization region for all large N. Thus there is exactly one possible minimizing x after reflection, namely the x_N in the theorem. Existence of a minimizer from Section 1 establishes the claimed formula and uniqueness of the translated/reflected input, without needing to prove that other stationary points outside the localized interval are nonminimizing.

Let d_N=x_N-lambda. From the stationarity equation and g'=m(1+o(1)) in the short interval,
\[
 d_N={\lambda\over Nm}(1+o(1))\sim 2N^{-3/2},
 \quad g(x_N)=m d_N(1+o(1)),\quad t(x_N)=d_N(1+o(1)).
\]
Subtracting B_N from J_N(x_N) yields
\[
 J_N(x_N)-B_N=
 2m d_N^2(1+o(1))-4\lambda d_N/N\,(1+o(1))
 =-2\lambda^2/(N^2m)\,(1+o(1))
 =-8/N^2+o(N^{-2}).
\]
This proves the exact correction relative to the Hermite edge even without an Airy expansion. For the displayed Airy form use the standard largest-zero estimate (DLMF 18.16.17--18, https://dlmf.nist.gov/18.16.E17), converted from physicists' to monic probabilists' Hermite by multiplying roots by sqrt(2):
\[
 \lambda=\sqrt{4m+2}+a_1(m+1/2)^{-1/6}+O(m^{-5/6}).
\]
Squaring and setting m=N-1 gives lambda^2/N=4-2/N+4a_1 N^(-2/3)+O(N^(-4/3)). Rescaling sigma proves the theorem.

## 8. Consequence, verification scope, remaining questions

For any normalized LP F with Gaussian coefficient sigma>0, all the other canonical factors (real shifts and locally uniform limits of real-root-preserving finite differential products) preserve real-rootedness. Consequently E_N(F)>=E_N(exp(-sigma z^2/2)), giving the universal lower estimate 2sigma N-6sigma+o(1). Equality of the correction for arbitrary LP symbols is not asserted.

The proof above uses the preceding independently unreviewed Gaussian analytic theorem. [AppellEnergyMinimizer93.lean](../sims/AppellEnergyMinimizer93.lean) checks eleven exact generic ordered-field scalar identities/inequalities used in the reduction: centered pair split, transfer determinant ratio/nonzero, edge budget, strict removal of positive background, collision parameters and converse, Hermite Riccati, energy stationarity factorization, feasible pair and background budget. Compiled with Lean 4.36.0-rc2 with warningAsError true, no sorry, all eleven depending only on propext, Classical.choice, Quot.sound. This is not a formalization of the analytic estimates, Hermite zero theorem, or Rouché steps.

Novelty: no matching exact minimizer theorem found in the initial targeted search; the standard Hermite Airy expansion is prior art. A fuller literature review and independent proof review remain necessary. Source scope is the same open-ended converter subclass (Durán), not a new numbered original solution. Further work: effective N cutoff and all small N, arbitrary LP finite-type and Gaussian-free radii, and unit-circle transition regimes.
