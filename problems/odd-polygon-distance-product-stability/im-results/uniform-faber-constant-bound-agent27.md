# Bounded normalized maximum distance product for every order

Agent 27, 2026-12-02. Candidate new theorem; independent review and literature priority pending. Supersedes the square-root asymptotic bound as an upper estimate, but uses that bound as a bootstrap. All constants in the argument are absolute. No numerical optimization or unproved geometric conjecture is used.

## Theorem
Let D_n=max prod_{i<j}|z_i-z_j|^2 over diameter-at-most-two configurations in the plane. There exists an absolute finite M such that
\[
 1\le D_n/n^n\le M \qquad(n\ge2).
\]
In addition, for an extremizer with nondegenerate convex hull K and logarithmic capacity c, as n tends to infinity,
\[
 1-c=O(n^{-2}),\qquad d_H(K-b,\overline{\mathbb D})=O(n^{-1})
\]
for a suitable translation b. This does not give the sharp proposed universal constant exp(pi^2/8), or settle exact optimality at odd orders. It improves the classical exp(O(n^{6/7})) normalized upper bound to O(1). The current-source comparison is provisional.

## Setup and bootstrap

Use the preceding [square-root-bound proof](uniform-faber-square-root-bound-agent27.md), with exterior map c g(w), g(w)=w+a_0+O(1/w), and delta^2=1/c-1. Let H be the filled normalized convex polygon with boundary g(e^{it}), translated so a_0=0. For an extremizer, the previous argument gives
\[
 0\le \delta=O(n^{-3/4}),\quad
 \sup_t|g(e^{it})-e^{it}|\le C\delta,\quad
 {1\over 2\pi}\int |\sqrt{g'(e^{it})}-1|^2dt\le\delta^2.
\]
We may take n sufficiently large. Collinear sets already satisfy the ordinary disk Hadamard bound, strictly for n>=3 if all n points are distinct, so a maximizing hull is nondegenerate for large n. The delta=0 case is immediate by the disk bound. The extremal points are Fekete points of K (and after normalization, H): replacement by any other points of K respects diameter, since the convex hull has the same diameter. All the points are distinct, and they belong to the boundary by the maximum modulus principle applied to the one-variable product with the other n-1 points fixed. Write z_i=g(w_i), w_i=e^{i theta_i}, for the normalized points.

## 1. Uniform derivative and chord estimates

For a convex polygon the exterior Schwarz–Christoffel formula for its normalized derivative reads
\[
 g'(w)=\prod_{\ell}(1-u_\ell/w)^{\beta_\ell},
\]
where u_l are the prevertices on the circle, beta_l is the positive turning angle at vertex l divided by pi, and sum beta_l=2. For completeness, the local wedge-power behavior of g at u_l gives precisely this zero exponent of the derivative, with a nonzero leading factor. On each open side the argument of g' has derivative -1 with respect to the circle parameter since the boundary tangent is constant there. The proposed product has the same argument derivative (each factor contributes -beta_l/2), the same positive jumps beta_l*pi at prevertices, and its quotient with g' extends continuously and nonvanishingly to the boundary, including the vertices. The quotient is nonzero analytic in the exterior including infinity and has a logarithm. Its boundary argument is constant modulo 2pi, hence a continuous lift is constant. By the maximum principle the imaginary part of its log is constant throughout; the quotient is therefore constant, and is 1 by the normalization at infinity. This proves the formula. In particular |g'|<=4 for |w|>=1.

Put f(t)=|g'(e^{it})-1|. The preceding square-root energy and |sqrt(g')|<=2 give
\[
 \|f\|_{L^2(dt)}\le C\delta,\qquad \|f\|_{L^1(dt)}\le C\delta.
\]
Writing g(w)=w+sum_{m>=1}a_m w^{-m}, Parseval gives sum m^2|a_m|^2<=C delta^2. For any |w|,|v|>=1, using |w^{-m}-v^{-m}|<=min(2,m|w-v|), Cauchy–Schwarz gives
\[
 |g(w)-g(v)-(w-v)|\le C\delta\sqrt{|w-v|}.
\]
Indeed sum min(4,m^2d^2)/m^2<=C d for d=|w-v|, by splitting at 1/d; the case d>=1 is immediate. The Laurent series is absolutely convergent at the boundary by the weighted square-sum. Thus for d>=1/n, since delta sqrt(n)=O(n^{-1/4}), we have |g(w)-g(v)|>=d/2 for all sufficiently large n. On the boundary we also have the upper Lipschitz bound |g(e^{it})-g(e^{iu})|<=4 s, where s is shorter circular angular distance.

## 2. Angular separation of the maximizing points

Define the Lagrange polynomial L_i(z)=prod_{j!=i}(z-z_j)/(z_i-z_j). Fekete optimality yields |L_i|<=1 on H. The elementary exterior maximum modulus argument for L_i(g(w))/w^{n-1}, analytic on the exterior including infinity, yields |L_i(g(w))|<=|w|^{n-1} for |w|>=1. Fix r=1+1/n. The region bounded by g(r e^{it}) contains H, and |L_i|<=e throughout it by maximum modulus. For any j, every point g(r e^{it}) is at distance >=1/(2n) from z_j by the chord estimate in section 1. Hence the open disk of radius 1/(2n) around z_j lies in that region. Cauchy's estimate on the disk of radius 1/(4n) around each point of the segment from z_j to z_i shows |L_i'|<=4en there if |z_i-z_j|<1/(4n). Since L_i(z_i)-L_i(z_j)=1 when j!=i, we obtain |z_i-z_j|>=1/(4en) in either case. By the boundary Lipschitz bound, the shorter circular separation of theta_i and theta_j is at least kappa/n for a positive absolute kappa. Consequently
\[
 \#\{i:\theta_i\in I\}\le C(n|I|+1)
\]
for any circular arc I, including closed arcs. In particular this bound applies uniformly to arcs centered at any angular variable, not just another Fekete point.

## 3. Turning measure and Faber probabilities

Let sigma be the positive exterior turning-angle measure of the convex polygon transported to the circle by g. Its atoms are the vertex turning angles and total mass is 2pi. From the uniform closeness of g(e^{it}) to e^{it}, convexity implies H contains the disk of radius 1-C delta centered at zero and is contained in the disk of radius 1+C delta. For any boundary point z and any supporting unit outward normal N, Re(z conjugate(N))>=1-C delta. Since |z|<=1+C delta, the angle between z and N is O(sqrt(delta)). Hence both one-sided lifted tangent directions at parameter t differ from t+pi/2 by O(sqrt(delta)) up to a common multiple of 2pi. The lift is consistent because arg(g(e^{it})) differs uniformly from t and supporting normals remain in a small cone about it. Taking differences of one-sided tangent angles, including endpoint jumps, gives
\[
 \sigma(I)\le |I|+C\sqrt{\delta}
\]
for any circular arc I (and trivially for the full circle).

For the monic Faber polynomials of g, the previous proof represents, for k>=1,
\[
 F_k(z_i)=e^{ik\theta_i}+r_{ik},\qquad
 r_{ik}=\int e^{ikt}d\nu_i(t),
\]
where nu_i is a positive probability. Off theta_i, dnu_i=dA_i/pi, A_i(t)=arg(g(e^{it})-z_i) on the lifted interval (theta_i,theta_i+2pi). Its only possible atom is at theta_i. Let B_i(s) denote the closed symmetric circular arc of radius s centered at theta_i (the full circle for s>=pi). We claim
\[
 \nu_i(B_i(s))\le \sigma(B_i(s))/\pi,\quad 0<s<\pi.
\]
Indeed the mass equals 1-[A_i(theta_i+2pi-s)-A_i(theta_i+s)]/pi. This is the exterior turn of the triangle with consecutive points g(e^{i(theta_i-s)}), z_i, g(e^{i(theta_i+s)}), divided by pi. For a collinear triangle use the corresponding limiting angles. If sigma(B_i(s))>=pi the claim is immediate. Otherwise all forward tangents along this arc belong to an angular cone of width sigma(B_i(s))<pi, and both forward secants belong to that cone by integrating tangents. Their positive turn is therefore bounded by sigma(B_i(s)). The claim also holds when B_i(s) is full by total masses.

Combining separation with integration against sigma yields
\[
 \sum_i\sigma(B_i(s))\le C(ns+1),\qquad
 \sum_i\sigma(B_i(s))^2\le C(s+\sqrt{\delta})(ns+1)
\]
for s<=pi. For s above pi the same upper estimates remain valid. Indeed count the number of centers at distance <=s from each point in the measure, and multiply the first estimate by the uniform upper bound for sigma(B_i(s)).

## 4. Cancellation in the cumulative linear row correction

Write K_n(s)=n^{-1}sum_{k=1}^{n-1}cos(ks). This real kernel has zero integral against uniform probability and satisfies |K_n(s)|<=C min(1,1/(ns)) at shorter angular distance s. We bound
\[
 X=\sum_i {1\over n}\Re\sum_{k=1}^{n-1}e^{-ik\theta_i}r_{ik}
   =\sum_i\int K_n(t-\theta_i)d\nu_i(t).
\]
Subtract uniform probability d t/(2pi) in each integral. On B_i(1/n) the total absolute contribution over i is O(1), by the claim of section 3 and the first turning-measure sum bound, plus n times the uniform arc mass O(1/n).

Off this arc, put w=e^{it}, s=dist(t,theta_i)>=1/n. The chord lower bound of section 1 applies with a changed constant also for circular chord 2 sin(s/2)>=2s/pi: directly its relative error is O(delta sqrt(n))=o(1). Thus |g(w)-g(w_i)|>=C^{-1}s. Using dA_i/dt=Re(w g'(w)/(g(w)-g(w_i))) and Re(w/(w-w_i))=1/2, subtract the disk density to get
\[
 |A'_i(t)-1/2|
 \le C\left({f(t)\over s}+{1\over s^2}\int_{\text{shorter arc from }\theta_i\text{ to }t}f(u)du\right).
\]
This follows by subtracting the two fractions and using the chord lower bounds; the chord error of g-w is at most the integral of f along the shorter arc. Off theta_i the argument is locally absolutely continuous (in fact continuously differentiable by boundary derivative continuity), so this is a density estimate valid almost everywhere.

Multiplying by the kernel bound C/(ns) and summing the first term, separation implies
\[
 {1\over n}\int f(t)\sum_{i:s_i(t)>=1/n}s_i(t)^{-2}dt
 \le C n\int f(t)dt=O(n\delta).
\]
Here s_i(t)=dist(t,theta_i). The sum of inverse squares is O(n^2) uniformly: dyadic shells of radius 2^j/n contain O(2^j) centers. For the other term, integrate in both directions from each theta_i and use Fubini with f>=0. For either sign,
\[
 \int_{1/n}^{\pi} s^{-3}\int_0^s f(\theta_i\pm v)dv\,ds
 \le {1\over2}\int_0^\pi {f(\theta_i\pm v)\over\max(v,1/n)^2}dv.
\]
Separation gives the same O(n^2) uniform bound for the sum of these truncated inverse-square weights. Consequently the second cumulative contribution is O(n delta) as well. We conclude
\[
 |X|\le C(1+n\delta).
\]
In particular no logarithmic divergence is lost to taking absolute values of the original kernel before subtracting uniform probability.

## 5. Bounded cumulative quadratic row correction

Set
\[
 Y=\sum_i {1\over n}\sum_{k=1}^{n-1}|r_{ik}|^2.
\]
The Fejer kernel estimate from the previous proof bounds each summand by C times
\[
 \iint {d\nu_i(t)d\nu_i(u)\over1+(n\operatorname{dist}(t,u))^2}.
\]
Partition the circle into m=ceil(2pi n) equal half-open cells, length comparable to 1/n, starting at theta_i, and let p_j denote the nu_i mass of each cell (suppress i in notation). If the cyclic cell-index distance is d, the integrand is bounded by C/(1+d^2); using 2p_jp_l<=p_j^2+p_l^2 and the bounded sum of this discrete kernel gives a bound C sum_j p_j^2.

Group cells into dyadic shells about theta_i: a near group of cells meeting distance <=2/n, then groups of cells whose minimum distance lies between successive powers 2^r/n (r>=1), with a harmless adjustment for cells touching the near group. Each shell lies inside B_i(C2^r/n); the number of shells is O(log n). Its total mass is bounded by C sigma(B_i(C2^r/n)). The near group satisfies the same with r=0 and thus contributes at most C sigma(B_i(C/n))^2.

For a far cell with endpoints a,b on the circle (complex notation), order them by increasing shorter-arc distance along the appropriate direction from w_i, and write U=g(a)-z_i and V=g(b)-g(a). Except for cells crossing the antipodal parameter, the oriented arc from w_i through the cell is contained in B_i(C2^r/n); for an antipodal cell take the full circle in this assertion. The chord lower bound and Lipschitz upper bound give |V|/|U|<=C2^{-r}. For all sufficiently large absolute r this ratio is <=1/2. Then
\[
 |\arg((U+V)/U)|\le 2 {|V|\over|U|}|\sin(\arg(V/U))|.
\]
This follows from the real part of 1+V/U being >=1/2 and the bound |arctan x|<=|x|. If the total turning of the connecting arc is less than pi, the directions of U,V are in the common tangent cone (reversed for a backward arc), so the sine is at most that total turning. If the turning is >=pi the same estimate with the sine bound 1 is immediate. By choosing the continuous argument, whose total variation is at most pi by convexity, the cell mass away from theta_i is this angular change divided by pi. Thus each cell mass in shell r is bounded by C2^{-r} sigma(B_i(C2^r/n)). For the finitely many smaller r the shell mass bound itself gives this inequality with an enlarged absolute C. The possible antipodal cell has large r, a full-circle turning bound, and the same chord estimate, regardless of which orientation is chosen.

Multiplying the maximum cell mass by the shell mass gives
\[
 \sum_j p_j^2\le C\sum_{0\le r\le O(\log n)}
       2^{-r}\sigma(B_i(C2^r/n))^2.
\]
More precisely the upper index can be taken as ceil(log_2(pi n))+1. Sum over i and use section 3, obtaining
\[
 Y\le C\sum_r2^{-r}(2^r/n+\sqrt{\delta})(2^r+1)
   \le C(1+\sqrt{\delta}\log n)=O(1).
\]
The last step uses the initial bootstrap delta=O(n^{-3/4}); no uniform smoothness of the polygon is assumed.

## 6. Hadamard and optimization

The monic Faber evaluation determinant equals the Vandermonde. Its ith squared row norm, divided by n, is
\[
 1+{2\over n}\Re\sum_{k=1}^{n-1}e^{-ik\theta_i}r_{ik}
      +{1\over n}\sum_{k=1}^{n-1}|r_{ik}|^2.
\]
Taking logarithms of Hadamard's inequality, using log(1+x)<=x (each row norm is positive), and restoring c gives
\[
 0\le \log(D_n/n^n)\le n(n-1)\log c+2X+Y
             \le -n^2\delta^2/4+C(1+n\delta)
\]
for sufficiently large n. Maximizing the last quadratic expression over n delta>=0 gives an absolute constant, proving D_n/n^n<=M (absorb the finitely many smaller n by compactness or any crude bound). Its nonnegativity also forces n delta=O(1), whence 1-c<=delta^2=O(n^{-2}) and the earlier uniform disk estimate improves to Hausdorff O(n^{-1}). QED.

## Scope and next target

The normalized maximum is bounded by an absolute constant for every n. This is not the sharp universal bound exp(pi^2/8) proposed by Cambie et al., arXiv:2603.07088, nor the exact odd-order maximum. The proof uses the classical exterior-map and Faber representations but the turning-measure summation and cancellation are the new steps. Danzer–Pommerenke's 1967 result (DOI 10.1007/BF01298463) gives an exp(O(n^{6/7})) upper bound; modern source priority remains to be independently established. The new O(1/n) disk convergence creates a scale on which a more precise variational analysis of the diameter constraint may be possible.