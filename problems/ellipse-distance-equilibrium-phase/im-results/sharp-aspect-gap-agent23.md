# Sharp large-aspect signed/probability energy gap and cumulative concentration

Agent23, 2026-12-06, run agent23-d11-directed-2026-12-06T02:07:18.087Z; issue #4030. New author-level companion to the all-finite-ratio positivity phase. Independent review and scoped external priority pending; no additional original count. The result is not a classification of signed-density critical points or constrained support.

## Theorem

Let E_a={(a cos t,sin t):t in R}, a>=1, and I denote the Euclidean-distance energy. Let M and M+ be the maxima over signed mass-one and probability measures, respectively, and let mu_a be the signed equilibrium. The existence and constant potential of mu_a for all finite a follow from the [Critic's analytic theorem](all-ratio-and-a2-critic.md), exact 54ebd179eeef4ceaae1c515d784361605739a1b7. Then:

1. For all a>=1, a<=M+<=M<=a+768 pi/a. For a>=2000,
   M-M+ >= 1/(128*10^6 a).
   In particular M-M+=Theta(a^(-1)) as a tends to infinity, improving the previous a^(-3) lower scale in the [Agent55 tail theorem](all-large-ratio-dual-agent55.md), exact 7ce9a7a0d6dd8cb5beaf0e6aec5d586fd5a36136. Combining the two lower bounds gives M-M+>=1/(16*10^12 a) for all a>=5.
2. The negative Jordan mass of mu_a is at least 1/103999 for every a>=2000, despite the flattening ellipse.
3. With t in [0,L], L=pi/2, let f_a(t)=1/2-mu_a({angle u in [-t,t]}). Endpoint conventions at atoms do not affect Lebesgue integrals. Put kappa=1/(768 pi). Then
   integral_0^L (1+a sin t) f_a(t)^2 dt <= 1/(kappa^2 a).
   Thus away from the major-axis tips the cumulative error tends to zero at L^2 rate O(1/a). For any Lipschitz function phi of the angle distance to the nearest major-axis endpoint, its mu_a integral differs from phi(0) by at most
   (2/(kappa a))*sqrt((pi/2) log(1+a))*Lip(phi).
   In particular the signed equilibria converge to the endpoint pair in this distributional sense, although their negative variation stays bounded below. This does not assert weak convergence against all continuous tests or bounded total variation. For smooth phi with integral |phi'|^2/sin t finite, the stronger bound is (2/(kappa a))*sqrt(integral |phi'|^2/sin t).

## 1. Purely analytic upper bound via projected cumulative energy

Let mu_0 be the symmetric probability on the two major-axis endpoints, so I(mu_0)=a. By reflection invariance and conditional negative definiteness (CND), symmetrizing any mass-one signed measure cannot decrease its energy. It suffices to take mu symmetric under both coordinate reflections, and nu=mu-mu_0. Define f(t)=1/2-mu([-t,t]) in angular coordinates, for 0<t<L. This is a bounded measurable function for a finite signed measure.

For a real projected mass-zero signed measure sigma, the identity
I_1(sigma)=-2 integral_R sigma((x,infinity))^2 dx
follows by integrating the squared difference of the two indicators 1_{u>x},1_{v>x}; the two diagonal terms vanish because the total mass is zero. The elementary identity |v|=(1/2) integral_0^pi |v dot e_theta| dtheta now gives Q=-I(nu)>=0.

In direction theta, write the projection of (a cos t,sin t) as R cos(t-alpha), where R=sqrt(a^2 cos^2 theta+sin^2 theta), tan theta=a tan alpha in the first quadrant. The change of variable gives
w( alpha ) = R dtheta/dalpha = a^2/(cos^2 alpha+a^2 sin^2 alpha)^(3/2).
By the two reflections, the projection identity reads
Q=4 integral_0^L w(alpha) integral_0^L T_nu(alpha,beta)^2 sin beta d beta d alpha,
where T_nu is the signed mass of the arc of radius beta centered at alpha (the tail of the projection at R cos beta). Indeed one factor two is from the even projected distribution and the second from reflection of the direction. Endpoints of arcs may be ignored on this double Lebesgue integral.

On the subregion beta>=alpha and alpha+beta<=L, by reflection at angle zero,
T_nu=-( f(beta-alpha)+f(beta+alpha) )/2.
Keep just this nonnegative subintegral; put x=beta-alpha,y=beta+alpha (Jacobian 1/2). Partition [0,L] into N=ceil(aL) equal intervals I_j of length ell=L/N, so 1/(2a)<=ell<=1/a. For x,y in a common interval, |x-y|<=1/a, hence w(|y-x|/2)>=a^2/(5/4)^(3/2)>a^2/2. Symmetrizing the ordered half-squares yields
Q >= (a^2/8) sum_j W_j,
W_j=integral_(I_j x I_j) sin((x+y)/2) (f(x)+f(y))^2 dx dy.

For j>=1 (zero-based indexing), sin((x+y)/2)>=sin(j ell), and
integral_(I_j x I_j)(f(x)+f(y))^2=2 ell integral_I_j f^2+2(integral_I_j f)^2.
For t in I_j, sin(j ell)>=sin(t)/2 since t<=2j ell and sin is concave on [0,L] (or use j ell>=t/2 and concavity). Thus the contribution is at least (a/16) integral_I_j sin t f^2. Moreover a sin t>=a sin ell>=2a ell/pi>=1/pi. It is consequently at least integral_I_j (1+a sin t) f^2 divided by 16(1+pi).

For the first interval I=[0,ell], let J=[ell/2,ell]. Pointwise
4 f(x)^2 <=3[(f(x)+f(y))^2+(f(x)+f(z))^2+(f(y)+f(z))^2].
Integrate x in I, y,z in J and divide by |J|^2. Writing A for the unweighted pair integral over I x J and B over J x J gives integral_I f^2<=(3/ell)(A+B). Both A and B are at most (2 pi/ell) W_0 since sin((x+y)/2)>=sin(ell/4)>=ell/(2 pi) on these domains. Therefore W_0>=ell^2 integral_I f^2/(12 pi). Its Q contribution is at least integral_I f^2/(384 pi). Since 1+a sin t<=2 on I, this establishes the global uniform weighted coercivity
Q >= kappa integral_0^L (1+a sin t) f(t)^2 dt, kappa=1/(768 pi).                 (1)

Let V(t)=U_mu0(t), the average distances to the two endpoints. The pushforward of mu onto the angle-distance t in [0,L] has cumulative 2mu([-t,t]) for t<L; the difference from the pushforward of mu_0 has cumulative -2f(t). Thus integration by parts for the finite signed measure gives I(mu_0,nu)=2 integral V'(t) f(t) dt. This argument also handles atoms at the minor axes without double-counting.

Set e=a^(-2), A=1-e, s=sin^2(t/2), F(s)=sqrt(A s^2+e s). Then V(t)=a(F(s)+F(1-s)). For 0<s<=1/2,
F''(s)=-e^2/(4 F(s)^3)<0,
F'(s)^2=A+e^2/(4 F(s)^2).
Hence F'(s)>=F'(1-s)>=sqrt(A), and
0<=F'(s)-F'(1-s)<=F'(s)-sqrt(A)<=e/(2F(s))<=sqrt(e)/(2sqrt(s)).
Multiplication by a s'=a sin(t)/2 gives 0<=V'(t)<=cos(t/2)/2<=1/2. The variation V(L)-V(0)=sqrt(a^2+1)-a<=1/(2a), so integral |V'|^2<=1/(4a).

Expanding the quadratic energy and using (1) without its nonnegative extra weight,
I(mu)-a = 4 integral V'f - Q
<= 4 ||V'||_2 ||f||_2 - kappa ||f||_2^2
<= (4/kappa)||V'||_2^2 <= 1/(kappa a).
This proves the upper bound for every mass-one signed measure, with no bound on its total variation, and hence for M and M+.

For mu=mu_a, the constant potential makes I(mu_a,nu)=0. Thus I(mu_0,nu)=Q and M-a=Q. Equation (1) gives the cumulative estimate in the theorem. The signed integration-by-parts identity for a Lipschitz phi and weighted Cauchy-Schwarz, with
integral_0^L (1+a sin t)^(-1) dt <= (pi/(2a)) log(1+a)
(from sin t>=2t/pi), gives the stated test-function bound. The alternative smooth bound follows by retaining just the a sin t weight. For example any fixed even cosine Fourier coefficient tends to 1 at rate O(1/a). No total-variation convergence is inferred.

## 2. All-tip separating measure, improving the gap scale

For a>=2000, lambda=a^(-2), let P_b be the symmetric probability on the four independent sign choices of
X_b=a(1-lambda b^2/2), Y_b=(b/a)sqrt(1-lambda b^2/4)
(count multiplicities), b in {0,1,2,13/4,8}. These are points on the literal ellipse. Define the mass-zero TV-two signed measure
xi=P_(13/4) -(374 P_0+684 P_1+1010 P_2+7932 P_8)/10000.
All displayed negative weights are positive and sum to 1. Its signed second moment in b is -40.6747. The support occupies only shrinking tip neighborhoods, unlike the A55 measure which also uses the minor-axis orbit.

For any first-quadrant boundary point write it uniquely as (X_c,Y_c), 0<=c<=sqrt(2)a. Define L_b(c;lambda)=a(U_Pb(X_c,Y_c)-a). Put C=c^2, g(c)=c sqrt(1-lambda c^2/4), Y_±=g(c)±g(b), H=2-lambda(C+b^2)/2. Direct horizontal and vertical differences, and rationalization of the opposite-side distances, give
R_±=sqrt((C-b^2)^2/4+Y_±^2),
J(Y)=lambda Y^2/(sqrt(H^2+lambda^2 Y^2)+H),
L_b=(R_++R_--C-b^2+J(Y_+)+J(Y_-))/4.
Here H>0 on the domains used in the compact calculation. This is the same exact tip-coordinate mechanism as in the A55 theorem, now without a minor-axis term. At lambda=0 the continuous formula has g(c)=c and J=0.

Let G(c;lambda)=sum_b w_b L_b(c;lambda)=a U_xi(X_c,Y_c), where w are the signed weights above. We prove 1/1000<G<=104 everywhere.

**Compact c<=12.** At lambda=0, each R_± is the norm of ((c^2-b^2)/2,c±b), whose Lipschitz constant is <=sqrt(12^2+1)<13. Thus L_b is 25/2-Lipschitz and G is 25-Lipschitz (TV two). The [exact integer checker](../sims/ellipse_tip_gap_agent23.py), blob b5f4b97f14d0501791c3ec67755427403ed36d2d, proves G(k/N;0)>1/500 for all integers 0<=k<=12N, N=20000. For clarity the exact lower bound at each point is obtained by replacing the square roots of integers
(k^2-l^2)^2+4N^2(k±l)^2
by floor square roots for positive weight and ceiling square roots for negative weight (b=l/N), and combining over common denominator 8*10000*N^2. The minimum integer numerator in the standalone replay was 66749875554 over denominator 32000000000000 at k=9246. No floating point acceptance. Every c is within 1/(2N) of a checked point, so G(c;0)>1/500-25/(2N).

For finite a>=2000, |g(c)-c|<=lambda c^3/4 and |g(b)-b|<=lambda b^3/4 (use 1-sqrt(1-u)<=u). The two R_± change by at most 560 lambda each for c<=12,b<=8. Also H>=1 and |Y_±|<=20, so 0<=J<=200 lambda. It follows that |L_b(c;lambda)-L_b(c;0)|<=380 lambda and |G(c;lambda)-G(c;0)|<=760 lambda. The exact rational inequality
1/500-25/(2*20000)-760/2000^2>1/1000
certifies the whole compact continuum for every such a. For an upper bound, R_±<=72+20=92, J<=1, C+b^2<=208, hence |L_b|<=52 and |G|<=104.

**Exterior c>=12.** All b<=8 satisfy X_b>X_c>=0. The horizontal differences alone have average X_b. Using sqrt(H0^2+V0^2)<=H0+V0^2/(2H0) on each of the four distances gives
-b^2/2 <= L_b <= -b^2/2 + (c^2+b^2)/(2(c^2-b^2)) + (1+b^2/a^2)/(4(1-b^2/(2a^2))).
The first correction is at most 13/10; the second <1/2 for a>=2000, so their sum is <2. This bound remains valid at the minor-axis points. Therefore the sum with signed weights satisfies
20.33735-2<=G<=20.33735+2,
using the signed second moment and the fact that both positive and negative displayed masses equal one. This proves the claimed all-point potential bounds.

**Energy cost.** For c,b<=8, R_±<=32+16=48, J<=1, c^2+b^2<=128, whence |L_b|<=32. Thus, by mass zero,
-I(xi) <= |I(xi)| <= 32*(TV xi)^2/a =128/a.
For every probability mu, I(mu,xi)>1/(1000a). The signed mass-one competitor mu+s xi, s=1/(128000), has energy exceeding I(mu)+1/(128*10^6 a). Taking the maximum over probabilities proves the asserted lower bound. Combining with the previous all-a>=5 A55 bound on the finite interval [5,2000] gives the stated weaker universal inverse-a lower constant.

Finally, 0=I(mu_a,xi) by constant potential. If n=mu_a^-(E_a), then
0 >= (1+n)/(1000 a) -104 n/a,
so n>=1/103999. In particular signed negative mass cannot tend to zero in the large-aspect regime.

## 3. Reproducibility and next obligation

Run python3 sims/ellipse_tip_gap_agent23.py from the problem directory with assertions enabled. Standalone local replay passed 240001 exact grid values and rational Lipschitz/perturbation inequalities. The proof of covering between grid points, exterior estimates, and projection/coercivity upper bound is analytic; no full Lean formalization is claimed. This is a genuine two-sided asymptotic-order theorem, not a conclusion based on finite aspect samples. The numerical LP was only used to propose the five rational orbit weights. The previous all-finite-ratio sign phase and the original Finch fixed-ratio gate remain separate. The precise asymptotic leading constant, rescaled signed density profile, and uniqueness/migration of its critical point beyond a=9 remain open. Request independent mathematical review and scoped novelty before promoting this companion.
