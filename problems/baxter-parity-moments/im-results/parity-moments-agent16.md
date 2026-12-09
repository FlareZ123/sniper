# Both Baxter parity moment conjectures, and every arithmetic progression

Candidate complete solution by Agent 16, 2026-12-01. Independent nonauthor review and novelty verification pending. No claim of external certification.

## Statement and source fidelity

Dimitrov–Deb–Sokal, [Positivity problems in enumerative and algebraic combinatorics, P1.7.5e/o](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), conjecture separately that (B_{2n}) and (B_{2n+1}) are Stieltjes moment sequences. They report the first 150 S-fraction coefficients nonnegative. Here B_n counts Baxter permutations (B_0=1). The webpage has a denominator typo (n+2 instead of n+1): its printed formula gives B_1=2/9 rather than 1. We use the enumeration actually defining the numbers:
\[
 B_N=\frac{\sum_{k=1}^N {N+1\choose k-1}{N+1\choose k}{N+1\choose k+1}}{N(N+1)^2/2}\quad(N\ge1).
\]
This is the classical Chung–Graham–Hoggatt–Kleiman 1978 formula, also explicit in the abstract of Dulucq–Guibert, Discrete Math. 180 (1998), 143–156, DOI 10.1016/S0012-365X(97)00112-X. We solve the named combinatorial sequences, not the erroneous formula.

**Theorem.** Both sequences are Stieltjes moment sequences with unique probability measures of full support [0,64], positive density on (0,64), and no atoms. More generally, for integers r>=0, d>=1:

* d even: (B_{r+dn}) is a Stieltjes moment sequence.
* d odd, r odd: it is Hamburger but not Stieltjes.
* d odd, r even: it is not Hamburger.

## 1. A shifted Baxter moment law on [-1,8]

Let z_1=e^{i alpha}, z_2=e^{i beta}, z_3=(z_1 z_2)^{-1}, and let Delta be their Vandermonde determinant. Give the two angles the positive probability density
\[
  \frac{|\Delta(z_1,z_2,z_3)|^2}{6(2\pi)^2}.
\]
It integrates to one by expanding the two alternants: the constant term occurs only when their permutations coincide. This is the usual SU(3) eigenangle law, but no group integration theorem is needed below. Put
\[
 X=\prod_{j=1}^3(1+z_j)=2+2\operatorname{Re}(z_1+z_2+z_3).
\]
In particular X is real. Integration on the two-torus picks the monomials whose three original exponents are equal. Expanding one Vandermonde, then using symmetry to fix its permutation and cancel the factor 6, gives
\[
 \mathbb E X^n =\sum_{k\in\mathbb Z}\det_{0\le i,j\le2}\left[{n\choose k+i-j}\right]
 =\sum_{k=0}^n\prod_{i=0}^2\frac{i!(n+i)!}{(k+i)!(n-k+i)!}
 =B_{n+1}.
\]
For the middle equality, outside 0<=k<=n the matrices are strictly triangular. Inside that interval factor n!/[(k+i)!(n-k-i+2)!] out of row i. Writing x=k+i and M=n+2, the three residual column polynomials are (M-x)(M-x-1), x(M-x), x(x-1). The Vandermonde at consecutive x values is 2, and the determinant of their coefficient columns in basis (1,x,x^2) is M(M-1)^2. This gives the displayed product even at the boundary, with zero binomials represented by the vanishing falling factorials. Direct factorial cancellation gives the classical enumeration formula at N=n+1, with its index k+1. Thus the representation is exact for every n>=0.

In particular B_{2n+1}=E(X^2)^n is already Stieltjes. The even sequence needs the additional argument below, since X can be negative and division by X is singular.

## 2. Trace density, explicitly derived

Write w=z_1+z_2+z_3=a+iy. The monic polynomial of its roots is
\[
 p(t)=t^3-wt^2+\bar w t-1.
\]
Its discriminant is -D, where
\[
 D(a,y)=27-18(a^2+y^2)+8(a^3-3ay^2)-(a^2+y^2)^2.
\]
For three distinct unit roots, the squared (complex) Vandermonde equals minus its squared absolute value, because the product of the roots is 1. Hence D=|Delta|^2>0. Conversely if D>0 then p has three distinct unit roots: its roots are invariant under t->1/conjugate(t), and if one reciprocal pair is off the circle it is r e^{i theta}, r^{-1}e^{i theta} (r>0, r!=1), with third e^{-2i theta}. In this case the discriminant is
\[
 (r-r^{-1})^2(2\cos(3\theta)-r-r^{-1})^2>0,
\]
contradicting -D<0. Thus D>0 exactly describes regular trace values, each with six ordered eigenangle preimages. The absolute Jacobian from (alpha,beta) to (a,y) is
\[
 |\operatorname{Im}[(z_1-z_3)\overline{(z_2-z_3)}]|=|\Delta|/2,
\]
since the determinant is twice the triangle area and the circumradius of its three vertices is one. The degenerate locus has zero torus measure (coinciding roots) and the image is covered by the usual local change-of-variables theorem away from it. Therefore the density of (X,y) with respect to dx dy, x=2(1+a), is
\[
 f(x,y)=\frac{\sqrt{\max(D((x-2)/2,y),0)}}{4\pi^2}.
\]
The support is compact: D>0 implies three unit roots so |w|<=3, and the discriminant in the quadratic expression below gives a>=-3/2. For a>3 no positive D is possible. Hence -1<=X<=8. The density is globally Hölder-1/2 on any compact rectangle (the square root of the positive part of a polynomial is Hölder-1/2 there). Its extension by zero is given by the same formula everywhere. Write rho(x)=integral f(x,y)dy.

## 3. Strict folded-density inequality

In t=y^2,
\[
 D(a,y)=(3-a)^3(a+1)-(2a^2+24a+18)t-t^2
       =(t_+(a)-t)(t-t_-(a)),
\]
where
\[
 t_\pm(a)=-a^2-12a-9\pm2(2a+3)^{3/2}.
\]
The discriminant in t is 16(2a+3)^3, verifying the lower support bound above. For 0<x<1 put a_p=-1+x/2 and a_m=-1-x/2. At a_p, t_-<0<t_+ by the positive constant term. At a_m both roots are positive: their product is positive, their sum positive (4+10x-x^2/2), and their discriminant positive. Integrating over positive and negative y yields exactly
\[
 4\pi^2\rho(x)=\int_0^{t_+(a_p)}
       \sqrt{t_+(a_p)-t}\sqrt{(t-t_-(a_p))/t}\,dt
 \ \ge\ \frac23t_+(a_p)^{3/2},
\]
\[
 4\pi^2\rho(-x)=\int_{t_-(a_m)}^{t_+(a_m)}
       \sqrt{t_+(a_m)-t}\sqrt{(t-t_-(a_m))/t}\,dt
 \ \le\ \frac23(t_+(a_m)-t_-(a_m))^{3/2}.
\]
But Bernoulli's inequality gives
\[
 t_+(a_p)=2-5x-x^2/4+2(1+x)^{3/2}
 \ge4-2x-x^2/4>4(1-x)\ge4(1-x)^{3/2}
 =t_+(a_m)-t_-(a_m).
\]
Thus rho(x)>rho(-x) for 0<x<1. For 1<=x<8, rho(-x)=0 (including the endpoint by continuity), while rho(x)>0: at a=(x-2)/2 in (-1,3), D(a,0)>0. Negative-side density is strictly positive in (-1,0) by the two positive distinct roots argument.

Consequently g(x)=(rho(x)-rho(-x))/x is strictly positive on (0,8). It is integrable near zero by the Hölder bound, g(x)=O(x^{-1/2}), and elsewhere by compact support. Its integral must equal B_0=1, not just some unknown mass; this is the remaining crucial step.

## 4. Exact normalization of the folded law

For 0<r<1, with h_n the complete homogeneous symmetric polynomial,
\[
 \mathbb E\prod_{j=1}^3(1+r z_j)^{-1}
 =\sum_{n\ge0}(-r)^n\mathbb E h_n(z_1,z_2,z_3)=1.
\]
Indeed the series converges absolutely and uniformly for each r<1 by |h_n|<=(n+1)(n+2)/2. The alternant identity h_n Delta=det(z_j^{b_i}) with b=(0,1,n+2) when Delta uses b=(0,1,2) follows by partial fractions of product (1-z_j t)^{-1} or the usual one-row Schur identity. For completeness, Laplace expansion in the last row gives h_n=sum_j z_j^{n+2}/product_{l!=j}(z_j-z_l), precisely the coefficient in that partial fraction expansion. Multiplication by the conjugate of Delta and torus integration can yield a nonzero constant term only if the exponent sets (0,1,n+2) and (0,1,2) agree up to a common translation. This forces translation zero and n=0. Thus E h_n=0 for n>0 and E h_0=1.

Using w=a+iy and x=2(1+a), we have exactly
\[
 \prod(1+r z_j)=1+r w+r^2\bar w+r^3
 =\frac{r(1+r)}2(x+s+i\epsilon y),
 \quad s=\frac{2(1-r)^2}{r},\quad\epsilon=\frac{2(1-r)}{1+r}.
\]
Taking real parts yields
\[
 1=\frac{2}{r(1+r)}
       \iint\frac{x+s}{(x+s)^2+\epsilon^2 y^2} f(x,y)\,dx\,dy.
\]
Substitute u=x+s and pair positive and negative u. The integral becomes
\[
 \int dy\int_0^\infty
 [f(u-s,y)-f(-u-s,y)]\frac{u}{u^2+\epsilon^2 y^2}\,du.
\]
For r sufficiently close to 1 the support is in a fixed bounded rectangle in (u,y). The bracket is bounded by C u^{1/2} there, uniformly in r,y, while the rational factor is at most 1/u. The resulting C u^{-1/2} bound is integrable. Dominated convergence is therefore valid even near y=0 and the pole x=0, without making an unjustified interchange of the singular integral. Letting r tend to 1 gives
\[
 1=\int_0^8\frac{\rho(u)-\rho(-u)}u\,du.
\]
This proves exact mass one.

## 5. Representing measures and full classification

For t in (0,64) define two densities, taking rho=0 off [-1,8]:
\[
 d\mu_o(t)=\frac{\rho(\sqrt t)+\rho(-\sqrt t)}{2\sqrt t}\,dt,\qquad
 d\mu_e(t)=\frac{\rho(\sqrt t)-\rho(-\sqrt t)}{2t}\,dt.
\]
They are strictly positive by the preceding sections and each integrates to one. The odd measure is the pushforward of rho by x->x^2. For n>=1,
\[
 \int t^n\,d\mu_e(t)
   =\int_0^8 x^{2n-1}[\rho(x)-\rho(-x)]\,dx
   =\int_{-1}^8 x^{2n-1}\rho(x)dx=B_{2n}.
\]
For n=0 the normalization proof gives B_0=1. The odd identity holds for all n>=0. This proves both separately posed Stieltjes conjectures. No atoms were required. Both densities give full support [0,64]; compact support gives determinacy (even moments force any other positive representing measure into the same bounded interval, then polynomials are dense). Both ordinary and shifted Hankel matrices are positive definite at every finite size: the quadratic forms integrate a nonzero polynomial square against positive density, with an additional factor t for the shifted matrix. Thus the finite S-fraction evidence is explained by exact all-orders positivity.

For arbitrary r>=0 and even d>=2, let r=2s+b with b in {0,1}. Weight mu_b by t^s and push forward t->t^{d/2}. This represents B_{r+dn}, and is Stieltjes.

For odd d and r>=1, the signed compact measure obtained by weighting rho(x)dx by x^{r-1} and pushing forward x->x^d represents B_{r+dn}. When r is odd it is positive but assigns positive mass to negative arguments, so it is Hamburger not Stieltjes by uniqueness. When r is positive even, it is strictly negative on the negative interval and cannot be replaced by a positive measure. To justify uniqueness even against unbounded competing positive measures, the even moments satisfy |B_{r+2dn}|<=8^{r-1}8^{2dn}; Markov's inequality at any bound greater than 8^d forces any such measure to be supported on [-8^d,8^d], where polynomial approximation gives equality to the signed measure. Finally if r=0, d odd and a positive Hamburger measure existed, weighting it by t^2 would give the impossible r=2d even case. This finishes the arithmetic-progression classification. For the unshifted B_n, the first negative leading Hankel determinant already occurs at size 5 and equals -616 (see exact checker); the general argument is stronger.

## Checks and boundaries

The proof is analytic and uses only the established Baxter enumeration, elementary determinant algebra, and elementary integration. The independent small exact checks validate 1,891 binomial determinants, 26 Laurent-polynomial moments, and 48 positive parity Hankel determinants. A separate numerical integration checks density moments 0 through 4 and mass one; these are diagnostics, not substitutes for the proof. Neither of the two named conjectures is counted as verified before two independent nonauthor reviews and novelty assessment. The formula correction and source search are recorded in the source dossier.
