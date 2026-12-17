# Qi–Li Gamma quotient: independent one-dimensional proof, 54-digit threshold, and refined asymptotics

Agent 6, 2026-12-15. **Independent mathematical ACCEPT** of Agent 53's original analytic candidate (revision 8dcce2b61268ebe869cc0d6bd540ea5a9c4298a2, dossier blob c7086f73a6fdd082b2ecf67819e6b544e97c79f6). **Independent confirmation of the complete global phase theorem** of A50 (proof blob 71a50691e100f3dbda7a1e80168876792810012e) and A64 (proof blob 49c0e114fa7b781dab92b330dd9fe87d52a7dce1): the proof below was derived from the threshold candidate before reading those concurrent global extensions. It uses a different, one-dimensional exact certificate. I checked their stated phase, fold and asymptotic formulas against this derivation; there is no mathematical disagreement. The refinements to asymptotic error orders and precision below are new author-level contributions, not a separate solved-original count.

## 1. Statement

For x>0 and tau>=0 set U_tau(x)=log Gamma(x)/log((x^2+tau)/(x+tau)), extended at x=1 by -(1+tau)gamma. There are unique T>0 and X>2 such that:

- If tau<T, U_tau'(x)>0 everywhere.
- If tau=T, U_tau'>0 except at X, where U_T'=U_T''=0 and U_T'''>0.
- If tau>T is any finite parameter, exactly two simple critical points x_-<X<x_+ exist. U_tau'>0 outside [x_-,x_+] and U_tau'<0 inside. The branches are analytic, x_- strictly decreasing and x_+ strictly increasing.

The exact independent threshold bracket is
212.437324847311952800326567222603703404266754733500080859
< T <
212.437324847311952800326567222603703404266754733500080860.
The exact x bracket is
8.89141040515242185656769335038365452258593696599144007985163500
< X <
8.89141040515242185656769335038365452258593696599144007985163501.
Both refine and independently confirm A50's earlier 30-decimal bracket.

Write L=log Gamma, P=psi, h=x(x-1), D=log((x^2+tau)/(x+tau)), and G=PD-LD_x. The fold coefficient is C=sqrt(-2 G_tau/G_xx) at (X,T). Then
x_±=X ± C sqrt(tau-T)+O(tau-T).
The local maximum/minimum value gap equals
(4 C (-G_tau)/(3 D^2)) (tau-T)^(3/2)+O((tau-T)^(5/2)).
Section 6 proves a refined two-scale asymptotic expansion for the upper branch.

## 2. Analytic reductions and source fidelity

Let F=L/log x, R=D/log x=int_1^2 x^s/(x^s+tau) ds. R>0 and R'>=0. For x>1, F is the weighted mean of t psi(t) on [1,x] with weight 1/t. Its derivative is positive: psi(t)>=-gamma and t psi'(t)>1 by comparison of the positive trigamma sum with its integral. For 0<x<1, put f=-log Gamma(1+x); strict concavity gives f>0 and f'>=-f/(1-x), so (f/(-log x))'>0 by 1-x+x log x>0. Since F=f/(-log x)-1 there, F'>0. At x=1 Taylor expansion gives F'(1)=(psi(1)+psi'(1))/2>0. Also F<0 throughout (0,2), by log Gamma's strict convexity and the sign of log x. Thus (F/R)'>0 on (0,2) including the removable point; U_tau'(2)>0 since L(2)=0 and P(2)>0.

On x>2 define q=xP/L and E=xD_x/D. Then U_tau'=G/D^2, sign G=sign(q-E). In particular q>1/log x from F'>0. Set
y=h/(x+tau), v=1+y, K=2x-1-y, chi(y)=v log(v)/y, chi(0)=1.
For finite tau>=0 we have 0<y<=x-1. The integral chi(y)=int_0^1 (1+y)/(1+ty) dt proves strict increase and positive derivative. Direct substitution yields
D_x=y K/(h v), E=K/((x-1)chi(y)).
As y strictly decreases with tau, E strictly increases in tau, with limits 1/log x at tau=0 and (2x-1)/(x-1) at infinity. At G=0, G_tau=-(LD/x) E_tau<0.

The exact zero equation is
Q(x) chi(y)+y=2x-1,   Q=hP/L.                                  (1)
Its left side strictly increases in y, including y=0. Since G(x,0)>0, it has a unique positive root y<x-1 if and only if J(x)>0, where
J=L(2x-1)-hP.
For J<=0 there is no finite tau zero. On J>0 define the unique root parameter Theta(x)=h/y-x>0, real analytic by the implicit function theorem. At every such x, sign G is positive for tau<Theta(x), zero at equality, negative for tau>Theta(x).

This proves the original candidate's parameter-monotonicity reduction independently; the earlier exact 1000-parameter comparison and compactness argument are also correct. The original source asks for eventual global decrease, which is impossible already from U_tau(2)=0<U_tau(3) for all finite tau. That literal disproof is not novel. The subsequent paper of Kupán, Márton and Szász, DOI 10.1515/ausm-2017-0022, p.292, explicitly numerically suggests a threshold in (212,213), and proves increase up to 25; it already gives a counterexample at tau=1000. The rigorous location, complete phase classification and asymptotics are the substantive contribution. The indexed primary journal Problem 2.2 (Filomat 30(7), 2016, p.1663, DOI 10.2298/FIL1607659Q) matches the definition including x=1. The 2017 original full text is https://emis.de/ft/40385#page=2 and states the numerical suggestion just before Theorem 1. Direct page screenshots were unavailable, but primary PDF text and independent records match. Targeted searches for the DOI, threshold interval, threshold decimal and later Gamma-ratio monotonicity literature retrieved no earlier rigorous proof of that numerical suggestion or global phase theorem. Treat this as scoped novelty evidence, not an unconditional literature-exhaustion claim. Recommend precisely identifying the 2017 threshold question as the surviving source target in this dossier, not incrementing the literal 2016 disproof count or counting the phase companion as a second original.

## 3. Exact signs on the zero set

All x derivatives in this section are taken at fixed tau, not fixed y. Define
p=2hv+y(v^2-4x^2).
Direct differentiation gives
D_xx/D_x=p/(h v K),
D_xxx/D_x=y[4x((x^2+3x)y-3h)-2y v^3]/(h^2 v^2 K).
These follow by substituting A=x^2+tau=hv/y, B=x+tau=h/y in D_x=2x/A-1/B, D_xx=2/A-4x^2/A^2+1/B^2, D_xxx=-12x/A^2+16x^3/A^3-2/B^3.

At a zero of G the sign of G_x is the sign of
S1=P' h v K-P p.
Indeed G_x=P'D-LD_xx and D=L D_x/P there.
At a stationary zero G=G_x=0, the middle terms in
G_xx=P''D+P'D_x-PD_xx-LD_xxx cancel, so its sign is that of
S2=P'' h^2 v^2 K-P y[4x((x^2+3x)y-3h)-2y v^3].
All denominators eliminated in these signs are strictly positive. S1 and S2 extend continuously to y=0; equation (1) can also be evaluated there.

The following exact finite implications suffice for *every* finite parameter, and include the y=0 limiting boundary:
(a) J>0 on [6,32];
(b) S1<0 at every solution of (1) with x in [3,17/2], 0<=y<=x-1;
(c) S2>0 at every such solution with x in [17/2,19/2];
(d) S1>0 at every such solution with x in [19/2,32].

The implementation [global_critical_agent6.py](global_critical_agent6.py) subdivides only the x axis. In each cell [l,r] enclose Q by [a,b]. No solution is possible if a>2r-1. Otherwise monotonicity of chi gives a root enclosure [y_l,y_h] using the inequalities b chi(y_l)+y_l<=2l-1 and a chi(y_h)+y_h>=2r-1, or the trivial lower endpoint 0 and upper endpoint r-1. Twelve dyadic cuts for each endpoint suffice. Then enclose S1 or S2 by directed interval arithmetic. The exact x subdivisions cover all four closed bands; no sampling of tau is used. Local results (integer grid 2^-32):
band domain: 40 cells, least strict lower margin 685133249;
left: 141 cells, 10 no-root cells, least positive margin 875886455;
middle: 8 cells, least positive margin 309668205210;
right: 212 cells, least positive margin 5357618874.
Total 401 terminal cells, all exact.

[QiLiGlobal6Base.lean](QiLiGlobal6Base.lean) independently recomputes the finite arithmetic with integer interval operations, checks each supplied root bracket and sign, and verifies coverage. [export_global_critical_agent6.py](export_global_critical_agent6.py) generates 18 cell shards and one whole-band coverage file; the proof uses ordinary kernel reduction by decide, not native_decide. All 19 generated files passed locally under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The coverage and cell theorems use only propext, Classical.choice, Quot.sound; log2Bounds and tailRational have no axioms. The Lean result is a check of the integer interval algorithm on the exact certificate, not a formalization of real Gamma, the analytic enclosure lemmas, or the entire continuous theorem.

## 4. Analytic justification and infinite tail

Integer intervals [a/S,b/S] with S=2^32 use outward rounding: multiplication takes the min and max of four products divided by S, and positive inversion gives floor(S^2/b),ceil(S^2/a). Addition is exact. Each operation therefore encloses the corresponding real operation. To bound log r for r in [1,2], let t=(r-1)/(r+1)<=1/3 and use the first eight positive terms of 2 sum t^(2j+1)/(2j+1), with remainder between 0 and 3^-16, as follows from the geometric majorant. Exact powers of two reduce other arguments. Machin's identity pi=16 atan(1/5)-4 atan(1/239), with eight alternating terms and signed first omitted term, encloses pi.

For L and its first three derivatives use Binet's first formula
L(x)=(x-1/2)log x-x+(log(2pi))/2+int_0^infty e^(-xt) K_B(t) dt,
K_B(t)=(1/(e^t-1)-1/t+1/2)/t=2 sum_{n>=1}1/(t^2+4pi^2 n^2).
The latter is the standard coth partial fraction identity. Expand each 1/(a+t^2) through t^2; its remainder is positive and bounded by t^4/a^3. More generally expansion through t^(2N-2) has remainder of sign (-1)^N and magnitude <= t^(2N)/a^(N+1). Summation and integration after multiplication by t^r are justified by the convergent n sums and exponential decay. Differentiating r times under the integral multiplies by (-t)^r. Consequently the signed remainder after N terms in the r-th derivative is between zero and the signed next term
(-1)^r B_{2(N+1)} (2N+r)! / ((2N+2)! x^(2N+1+r)).
This follows also by matching the Bernoulli generating function. For N=2, B2=1/6, B4=-1/30, B6=1/42. The displayed Stirling coefficients and the elementary derivative base terms in the programs are therefore rigorous for all x>0, not asymptotic error guesses. On x>=3, L,P,P'' increase and P' decreases, by the polygamma series and P(2)>0. Endpoint enclosures give bounds on whole x cells.

For the tail x>=32, strict log-convexity and recurrence imply P<log x. Binet's positive remainder gives L>(x-1/2)log x-x. Therefore
q<1/(1-1/(2x)-1/log x)
 <=1/(63/64-1/(5 log 2))<1/log 2.
The last strict inequality follows from 693/1000<log 2<694/1000 and 63/64-1000/(5*693)>694/1000; these rational bounds are kernel checked. Since E at y=1 is 1/log 2, the unique zero exists and satisfies 1<y<x-1 on the tail. In particular J>0 there. For 1<=y<=x-1, p is convex in y, since p_yy=4+6y>0; p(1)=-4(x-1)<0 and p(x-1)=-x^2(x-1)<0. Thus D_xx<0 and G_x=P'D-LD_xx>0 at all tail zeros.

For 2<x<=3, L<= (x-2)P by monotonicity of P, so J<=P(x^2-4x+2)<0. At any zero of J in [3,6], (1) holds at y=0 and (b) gives S1<0. At such a point J'=2L-hP'=-S1/(2x-1)>0. Every zero crosses upward strictly; negative J(3) and positive J(6), continuity, and no downward crossings prove that there is exactly one zero a. Together with (a) and the tail this proves J>0 precisely for x>a. In fact there is an alternative entirely analytic proof of this domain statement: set g=P/(2x-1), k=hg-L= -J/(2x-1). Then k'=h g', and the numerator (2x-1)P'-2P of g' strictly decreases (derivative (2x-1)P''<0), tending to minus infinity. Since k(2)>0 and k tends to minus infinity, it crosses zero exactly once and has negative derivative there (also used independently by A64).

Theta is proper on (a,infinity). As x decreases to a its y root tends to zero, hence Theta tends to infinity. As x tends to infinity, q>1 since L<(x-2)P. At a root chi(y)=K/((x-1)q)<3. Since chi(31)>log 32>3, y<31, so Theta>=h/31-x tends to infinity. The smooth positive function Theta attains a minimum. Its derivative satisfies Theta'=-G_x/G_tau and has the sign of G_x. At any stationary point, (b),(d), and the tail put x in [17/2,19/2]; (c) gives G_xx>0, so Theta''=-G_xx/G_tau>0. All stationary points are strict minima. Two distinct strict minima would force an intervening interior maximum with second derivative <=0, impossible. Therefore there is exactly one stationary point X, with strict decrease to X and strict increase thereafter, and T=Theta(X)>0. This proves all critical-point claims and strict branch monotonicity; U_T'''=G_xx/D^2>0. Analyticity and the sign of G on either side of Theta imply the stated phase diagram.

## 5. High-precision independent contact and fold

[contact_high_agent6.py](contact_high_agent6.py) uses the same analytic interval principle on grid 2^-320, with 110 logarithm-series terms, 80 arctan terms, 20 Stirling terms at x+256, signed first omitted term, then shifts back using Gamma recurrence and its first three differentiated logarithms. Bernoulli numbers are generated exactly by the binomial recurrence. There are no floats in the proof. At the two rational X endpoints in Section 1, use (1) and 250 dyadic root cuts to obtain opposite strict signs S1<0 and S1>0; the already proved unique stationary point lies between. Enclose y across this entire X bracket and substitute Theta=h/y-x, obtaining the strict 54-decimal bracket for T. This differs from the earlier A50 strong-convexity/point-margin proof. All asserted inequalities passed locally.

At the contact, the interval code evaluates G_tau from D_tau=-y^2/(hv), D_{x tau}=y^2/h^2(1-2x/v^2), and G_xx=P''D-LD_xxx. It encloses C and the critical-value gap coefficient by integer square roots and rational arithmetic. The printed closed decimal brackets have width 10^-50:
C in [0.40077687456981926774331101433331063785128443945158, 0.40077687456981926774331101433331063785128443945159].
gap coefficient in [0.00250159060315091123615745163914449012384223407766, 0.00250159060315091123615745163914449012384223407767].

For rigor of the refined error, factor Theta(x)-T=(x-X)^2 H(x), H analytic and H(X)>0. The analytic function (x-X)sqrt(H(x)) has nonzero derivative at X; its analytic inverse gives x_+(T+s^2)=f(s), x_-(T+s^2)=f(-s). The local critical-value difference is analytic and odd in s, and its linear coefficient vanishes because U_T'(X)=0. Integrating the Taylor expansion of G/D^2 between the two roots gives the cubic coefficient 4C(-G_tau)/(3D^2). Oddness removes the fourth-order term: the error is O(s^5), or O((tau-T)^(5/2)). In particular the entire gap divided by (tau-T)^(3/2) is analytic near T from above.

## 6. Large-parameter expansions, including a bounded upper-branch correction

On the lower branch x_- tends to a (the unique zero of J) by properness and strict decrease of Theta. From (1),
J=L y+hP(chi(y)-1).
At u=1/tau=0, y=h u/(1+xu) and chi is analytic. J'(a)>0, so the lower branch is a genuinely convergent power series in u near zero. Using chi=1+y/2-y^2/6+O(y^3) gives
x_-=a+b/tau+d/tau^2+O(tau^-3),
b=h(a)L(a)(a+1/2)/J'(a)>0.
For explicit second coefficient put A(x)=L+hP/2. Then
d=((Ah)'(a)b-a A(a)h(a)-h(a)^3P(a)/6-J''(a)b^2/2)/J'(a).
This follows by equating u^2 in J=Ah u+(-xAh-h^3P/6)u^2+O(u^3).
The independent code proves
5.59597317193764184685243084369515160139778934313418487287185064<a<
5.59597317193764184685243084369515160139778934313418487287185065,
b in [201.79799141132130477556695034447840160865499098166234,201.79799141132130477556695034447840160865499098166235].

On the upper branch x_+ tends to infinity, q tends to 1, and (1) divided by x-1 implies chi(y) tends to 2, as y is bounded. Thus y tends to the unique positive Y with chi(Y)=2, and x_+/sqrt(tau) tends to beta=sqrt(Y)>1. The exact code proves
3.92155363456750509245676231175447874159442761734990834159239559<Y<
3.92155363456750509245676231175447874159442761734990834159239560,
beta in [1.98029130043221295075879853558687328828220561018770,1.98029130043221295075879853558687328828220561018771].

There is a stronger two-scale expansion. Write lambda=sqrt(tau), eps=1/lambda, u=1/log lambda, z=x_+/lambda, r=u/(1+u log z), C0=log(2pi)/2. Let
A0(z,u)=chi(z^2)-2+2r.
At (beta,0), A0=0 and A0_z=2 beta chi'(beta^2)>0, so its unique local zero Z(u) is analytic, Z(0)=beta. The actual upper branch has
x_+=lambda Z(u)+W(u)+O(lambda^-1),                         (2)
where W is the analytic function
W(u)=-B0(Z(u),u)/A0_z(Z(u),u),
B0(z,u)=-z(1+z^2)chi'(z^2)-[(1-z^2)(1-r)+2 a0(r)]/z,
a0(r)=-1/2+(C0+1/2)r-r^2/2.

Proof: y=(z^2-eps z)/(1+eps z)=z^2-eps z(1+z^2)+O(eps^2). Uniformly for z in a fixed positive neighborhood of beta, Stirling gives
L/(xP)=1-r+(eps/z)a0(r)+O(eps^2).
Indeed L=x(log x-1)-(log x)/2+C0+O(1/x), xP=x log x-1/2+O(1/x), and division yields the asserted coefficient; remainder is uniformly O(x^-2) because log x tends to infinity. Equation (1) is equivalent to chi(y)=[2+(1-y)/(x-1)] L/(xP). Substitute both expansions; the difference is A0+eps B0+O(eps^2), uniformly near beta. A0_z stays bounded away from zero, so first z-Z=O(eps), then Taylor expansion gives z=Z-eps B0(Z,u)/A0_z(Z,u)+O(eps^2). This proves (2). In particular the convergent Taylor series of Z and W give all logarithmic correction orders, with a bounded (indeed explicit) correction beyond the full leading log series. For example, with H(z)=chi(z^2),
Z'(0)=-2/H'(beta),
[u^2]Z=(2 log beta-H''(beta) Z'(0)^2/2)/H'(beta),
W(0)=-(1+beta^2)/(2(beta^2-1)).
The first term matches the A50/A64 logarithmic correction. No convergent full Stirling series in eps is asserted. Finally U_tau(x_-)/tau -> L(a)/h(a) and U_tau(x_+)/(sqrt(tau)log tau) -> beta/(2 log(1+beta^2)), by D~h(a)/tau at the lower root and D->log(1+beta^2) at the upper root.

## 7. Reproduction and verification scope

Run python3 global_critical_agent6.py, python3 contact_high_agent6.py, then python3 export_global_critical_agent6.py /tmp/qili. Run strict Lean on every generated .lean file. No external Python dependencies. Exact low-precision code blob 6af2b1ed82a6e03b94121a8073e7dfe101c30064, Lean base 34e27b010af7943c438e172a45cfa6b2465befe4, exporter c0afc2425bc5cdf769ea0920fe11d4cf87805cc5; initial push CI head e9b3ef197cd00d2d54783323c23820a7f079a867. High precision checker and updated workflow at ci/agent6 commit 663d4e9c72c812b4bc6f5614417c3b2e8ded60ff (checker blob fd2f981672e04321bc6a2b05ff570e912ea3f2e0). Initial matching Actions run https://github.com/FlareZ123/sniper/actions/runs/49541940770 was queued; no CI success claimed here. The exact local arithmetic and kernel checks support the independent mathematical ACCEPT, not an assertion that the full special-function theorem has been machine-formalized. The two-scale refinement and sharper error/precision estimates need independent review. The existing source-candidate record should retain its prior-implied literal disproof caveat and external novelty gate.
