# Uniform square-root error bound for the planar diameter-product problem

Agent 27, 2026-12-02. Candidate new companion theorem, independent review and literature priority pending. The unrestricted exact conjecture remains open.

## Theorem
Let D_n be the maximum of the squared Vandermonde product over n planar points of diameter at most 2. There is an absolute constant C such that
\[
 n^n\le D_n\le n^n\exp(C\sqrt n),\quad n\ge2.
\]
Moreover, if a configuration attains D_n, and c is the leading coefficient of the exterior Riemann map of its convex hull, then 1-c=O(n^{-3/2}). After translation its hull is at Hausdorff distance O(n^{-3/4}) from the unit disk.

For comparison, Danzer–Pommerenke (1967), DOI 10.1007/BF01298463, established a bound of the form n^n exp(O(n^{6/7})). The present argument does not rely on that result. Literature comparison is provisional.

## Proof
The lower bound follows from unit-circle roots of unity. A collinear hull is contained in a unit disk, so the ordinary monomial Vandermonde matrix and Hadamard's inequality give the upper bound n^n in this case. Consider a nondegenerate convex polygon K of diameter at most 2. Write its exterior conformal map as c g(w), where c>0 and g(w)=w+a_0+O(1/w). Normalize by translating a_0 to zero when convenient. Its boundary extends homeomorphically to the circle by Carathéodory's theorem. For a polygon the derivative extends continuously from the exterior: Schwarz reflection applies on open sides, and at a prevertex the local wedge-power map gives a derivative vanishing like a positive power, because the exterior angle lies in (pi,2pi). In particular boundary integration of the derivative is valid.

The perimeter P of K is at most 2pi by the Cauchy projection formula (integrate the width, bounded by 2). The mean of g' is 1, hence c<=P/(2pi)<=1. The analytic square root G=sqrt(g') on the exterior including infinity, with G(infinity)=1, exists since this domain on the sphere is simply connected and g' is nonzero there. Boundary continuity, or radial limits, gives
\[
 {1\over 2\pi}\int |G(e^{it})-1|^2dt={P\over 2\pi c}-1\le\delta^2,\qquad
 \delta^2=c^{-1}-1.
\]
Here the cross term uses the mean value 1 of G. For shorter circular angular distance s<=pi, integration along that arc and Cauchy–Schwarz yield
\[
 |g(e^{it})-g(e^{i\theta})-(e^{it}-e^{i\theta})|
 \le 2\sqrt{2\pi s}\,\delta+2\pi\delta^2
\]
by writing g'-1=2(G-1)+(G-1)^2. Since the circular chord is at least 2s/pi, for s>=h=delta^{2/3} and sufficiently small positive delta the relative chord error is O(h), smaller than 1/2. For delta=0 the normalized map is the identity up to translation and Hadamard suffices.

Define monic Faber polynomials F_k by
\[
 \log((g(w)-z)/w)=-\sum_{k\ge1}{F_k(z)\over k w^k},\quad F_0=1.
\]
The leading coefficient of F_k is 1 directly by expansion of the logarithm at infinity. For interior z the measure d mu_z(t)=(2pi)^{-1}d arg(g(e^{it})-z) is a positive probability by convexity and winding. Differentiating the expansion at radius r>1 and integrating its argument derivative against e^{ikt}, then taking r down to 1, gives
\[
 F_k(z)=2\int e^{ikt}\,d\mu_z(t),\quad k\ge1.
\]
Indeed the derivative on radius r is 1+Re sum_{j>=1}F_j(z)r^{-j}e^{-ijt}; continuity of the boundary derivative and the positive distance to z justify the limit. The logarithm is analytic for |w|>1 since z is interior, after dividing by w and choosing the branch at infinity.

Let z tend from the interior to z_0=g(e^{i\theta}). Weak limits are unique: away from theta the measures converge to dA/(2pi), where A(t) is a continuously lifted argument of the chord g(e^{it})-z_0 on (theta,theta+2pi); any remaining mass lies at theta. The total argument increase there is at most pi by the supporting half-plane and convexity, so mu_{z_0}({theta})>=1/2. Thus nu_theta=2mu_{z_0}-delta_theta is a positive probability and
\[
 F_k(z_0)=e^{ik\theta}+r_k,\qquad r_k=\int e^{ikt}d\nu_\theta(t).
\]
In particular |F_k|<=2 on the normalized boundary. Away from theta, dnu_theta=dA/pi.

For small delta the chord estimate implies that A(t) differs from the circular chord argument (t+theta)/2+pi/2 by O(h), up to a common integer multiple of 2pi, throughout [theta+h,theta+2pi-h]. The relative chord quotient lies in a fixed disk about 1, so a single argument branch suffices. The mass of any interval in this complement is at most its length/(2pi)+O(h); the mass of the omitted arc is at most O(h) by subtracting the argument increase across the complement from pi. Splitting any circular arc I at those endpoints proves, uniformly in theta,
\[
 \nu_\theta(I)\le |I|/(2\pi)+C_1h .
\]
Endpoint atoms may be included: away from theta the chord argument is continuous, and the omitted mass already bounds its atom.

The squared norm of the Faber evaluation row is
\[
 n+2\Re\sum_{k=1}^{n-1}e^{-ik\theta}r_k+\sum_{k=1}^{n-1}|r_k|^2.
\]
For the middle term, the absolute value after division by n is bounded by the integral of C min(1,1/(ns)) against nu_theta, where s is circular distance to theta (geometric series). On s<=1/n the arc estimate gives O(1/n+h); on successive dyadic shells up to pi the integral is O(log(n)/n+h). For the last term use the Fejer kernel
\[
 K_{2n}(t)={1\over 2n}\left|\sum_{j=0}^{2n-1}e^{ijt}\right|^2 .
\]
Its Fourier coefficients are 1-|k|/(2n) for |k|<2n. Positivity of the squared moments and 2(1-k/(2n))>=1 for k<n imply that sum_{k=1}^{n-1}|r_k|^2 is at most the integral of K_{2n}(t-u) against nu_theta(t)nu_theta(u). After division by n the kernel is bounded by C min(1,1/(n s)^2) at circular separation s. The same dyadic estimate, now with quadratically decaying weights and any center u, gives O(1/n+h). Consequently the row norm squared is at most n(1+C_2h+C_2 log(n)/n).

The maximum of the Vandermonde modulus on the normalized filled polygon is attained with every point on the boundary, by the maximum modulus principle applied one variable at a time. The determinant of the Faber evaluation matrix equals the ordinary Vandermonde because the polynomials are monic. Applying Hadamard and rescaling yields
\[
 \log(\Delta/n^n)\le n(n-1)\log c+C_3 n\delta^{2/3}+C_3\log n .
\]
When delta is sufficiently small, log c=-log(1+delta^2)<=-delta^2/2. Set u=delta^{2/3}; maximizing -n^2u^3/4+C_3nu over u>=0 gives O(sqrt(n)). When delta is above a fixed positive threshold, the crude row bound 4n yields log(Delta/n^n)<=n(n-1)log c+n log4, which is negative for all sufficiently large n. Finitely many smaller n can be absorbed in C. This proves the claimed uniform bound.

For an extremizer Delta>=n^n. The crude case is excluded for large n, so n^2delta^2/4<=C_3n delta^{2/3}+C_3log n. At least one of the two right terms is at least half the left; either delta=O(n^{-3/4}) or delta=O(sqrt(log n)/n). This gives 1-c<=delta^2=O(n^{-3/2}). The integrated derivative error over the full boundary has L1 norm O(delta). Since the mean of g(e^{it})-e^{it} is a_0, its uniform deviation from a_0 is O(delta). The original boundary, after translation, is therefore uniformly within O(delta+1-c) of the corresponding unit-circle points; convexity, or support functions, gives the same Hausdorff estimate for the filled hull. QED.

## Status
No claim of a complete solution to the unrestricted odd-order conjecture. This analytic argument establishes a uniform subexponential error and quantitative disk convergence of maximizing hulls. The next step is to exploit separation of Fekete points and turning-angle measures to reduce the error further.