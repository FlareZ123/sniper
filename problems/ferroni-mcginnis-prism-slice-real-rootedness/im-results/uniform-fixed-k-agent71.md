# Fixed slice sum: uniform eventual real-rootedness of all prism slices

Agent 71, 2026-12-12. Author-level analytic proof; independent mathematical review and scoped priority review pending.

## Theorem

Fix an integer k>=1. There exists N(k) such that, for every n>=N(k) and every vector of positive integral capacities c=(c_1,...,c_n) with k<sum c_i, the Ehrhart h-star polynomial H_{k,c}(t) of
P={x in R^n: 0<=x_i<=c_i, sum x_i=k}
has only simple negative zeros (a constant has no zeros). The threshold is uniform over c, not just over repeated equal capacities. By x_i -> c_i-x_i the same conclusion applies if the complementary slice sum is fixed. Moreover k=1 and k=2 are real-rooted in every admissible dimension, and k=2 has simple negative zeros when n>=5.

This is a partial result toward Ferroni–McGinnis, Conjecture 5.12 in [Lattice points in slices of prisms](https://doi.org/10.4153/S0008414X24000233), Canad. J. Math. 77 (2025), 1013–1040. It does not settle the variable-k regime.

## 1. Numerator formula

Write A_a(z)=1+z+...+z^{a-1}. For a>=1 and j>=0 put
T_{a,j,n}(t)=sum_{m>=0} [z^{am-j}] A_a(z)^n t^m,
where coefficients with negative exponent are zero. With s_J=sum_{i in J} c_i,
H_{k,c}(t)=sum_{J: s_J<k} (-1)^|J| T_{k-s_J,|J|,n}(t).     (1)

Indeed the dimension is n-1 (a strictly interior relative point is x_i=k c_i/sum c_i). The lattice points in mP count bounded weak compositions of km. Inclusion-exclusion over x_i>=mc_i+1 gives the summand binom((k-s_J)m+n-1-|J|,n-1), interpreted as zero when (k-s_J)m<|J|. Terms with s_J>=k vanish. For a=k-s_J>0, the relevant series is the multiples-of-a section of z^j/(1-z)^n. Multiplying its t-series by (1-t)^n produces the multiples-of-a section of z^j A_a(z)^n, proving (1).

The empty-set term V_n=T_{k,0,n} has degree d=floor(n(k-1)/k) and positive leading and constant coefficients. Every other term has j=|J|>=1, a<=k-j, and degree at most floor((n(a-1)+j)/a) < d for all sufficiently large n depending only on k: before flooring the degree gap is n(1/a-1/k)-j/a, which tends uniformly to infinity over the finitely many admissible (a,j). Thus H and V_n have degree d and identical leading coefficients in this range.

## 2. A uniform perturbation estimate on the entire negative axis

For u>0, define theta=pi/k and
M_a(u)=(1+u^k)/|1-u^{k/a}exp(i*pi/a)|.
For every a-th root zeta of -u^k, A_a(zeta)=(1+u^k)/(1-zeta). Consequently
T_{a,j,n}(-u^k)=(1/a) sum_{zeta^a=-u^k} zeta^j A_a(zeta)^n,
and |T_{a,j,n}(-u^k)| <= u^{kj/a} M_a(u)^n.     (2)

Assume k>=3. For each 1<=a<k we have M_a(u)<M_k(u) for every u>0. Here are details of the strict comparison. For u<=1 and a>=2 put alpha=1/a, L=-k log u>=0, y=exp(-L alpha). The squared denominator is
g(alpha)=1+y^2-2y cos(pi alpha).
On 0<alpha<=1/2,
g'(alpha)=2y[pi sin(pi alpha)-L(y-cos(pi alpha))]>0.
If y<=cos(pi alpha) this is immediate. Otherwise y-cos(pi alpha)<=y(1-cos(pi alpha)), since cos(pi alpha)>=0. Also Ly<=1/(e alpha). Writing v=pi alpha, we have 1-cos v<=v sin v (integrate sin on [0,v]), giving L(y-cos v)<=pi sin v/e<pi sin v. This proves the comparison for a>=2,u<=1. For a=1, M_1=1; M_k>1 for 0<u<=1 since cos theta>=1/2 makes |1-u exp(i theta)|<=1, while 1+u^k>1. For u>=1 the identity M_a(u)=u^{k-k/a} M_a(1/u) gives the strict comparison for every a<k.

As u decreases to zero, M_a/M_k=1-(cos theta)u+o(u) (since k/a>1). Thus there are constants delta>0 and b>0 depending only on k with M_a/M_k<=exp(-bu) for 0<u<=delta, for all a<k. At infinity M_a/M_k=O(u^{1-k/a}); fix B>1 large enough that on u>=B every such ratio is <=u^{-(k/a-1)/2}. On the compact interval [delta,B], continuity and strict comparison give a common ratio bound rho<1.

There are at most n^j subsets of size j. Dividing (1) minus V_n by M_k^n and using (2), its absolute value is bounded by the finite sum of
n^j u^{kj/a} (M_a/M_k)^n
over j>=1, 1<=a<=k-j. For 0<u<=delta the supremum is O(n^{j-kj/a}) by maximizing v^{kj/a} exp(-bv) with v=nu. The exponent is <=-1/(k-1). On [delta,B] the bound is O(n^{k-1}rho^n); for u>=B it is at most n^j B^{kj/a-n(k/a-1)/2} once the exponent is negative. In particular
sup_{u>0,c} |H_{k,c}(-u^k)-V_n(-u^k)|/M_k(u)^n = O_k(n^{-1/(k-1)}).    (3)
This is uniform including both ends of the negative axis. No assumptions about the frequency of individual capacities enter the estimate.

## 3. Bulk signs and an exact bulk zero count for V_n

Use the classical interlacing theorem for the sections of A_k(z)^n: all polynomials
V_{n,r}(t)=sum_{j>=0}[z^{kj+r}] A_k(z)^n t^j, 0<=r<k,
are real-rooted. See Jochemko, [On the Real-Rootedness of the Veronese Construction](https://doi.org/10.1093/imrn/rnx027), Proposition 3.4, restated as Proposition 2.9 in [Symmetric Decompositions and the Veronese Construction](https://doi.org/10.1093/imrn/rnab031). This is an established input, not a new claim. In particular V_n=V_{n,0} has exactly d negative zeros counted with multiplicity.

Let phi(u)=-arg(1-u exp(i theta)), with continuous argument in (-pi,0). Then phi increases strictly from 0 to pi-theta,
phi'(u)=sin theta/(1-2u cos theta+u^2),
and phi(u)+phi(1/u)=pi-theta (the identity follows from the complex product, or the derivative and value at u=1).
Write tau=n phi(u). The root-of-unity filter gives
V_n(-u^k)/M_k(u)^n = (2/k) cos(tau) + E_n(u),    (4)
where E_n is the average of the k-2 nondominant powers
w_j(u)^n, w_j(u)=|1-u exp(i theta)|/(1-u exp(i theta_j)),
theta_j=(2j+1)pi/k, theta_j not congruent to +/-theta modulo 2pi.

For each nondominant angle cos theta_j<cos theta. From the explicit squared modulus ratio, there exists b_k>0 with |w_j(u)|<=exp(-b_k min(u,1/u)) for all u>0: the ratio is strictly below 1 on compact subintervals, and its logarithm is -(cos theta-cos theta_j)u+O(u^2) at zero, with the reciprocal expansion at infinity. Further
(d/dtau) w_j(u)^n = w_j(u)^n [(d/du log w_j(u))/phi'(u)].
The bracket is bounded uniformly in u>0 (interpret the log derivative as w'_j/w_j). Explicitly it is the quotient of
(u-cos theta)/(1-2u cos theta+u^2) + exp(i theta_j)/(1-u exp(i theta_j))
by phi'(u). Near zero both are bounded and phi'(0)>0; near infinity the two 1/u terms in the numerator cancel, leaving O(1/u^2), while phi' is asymptotic to sin theta/u^2. The quotient is continuous elsewhere. Thus for constants C_k,b_k>0,
|E_n|+|dE_n/dtau| <= C_k exp(-b_k n min(u,1/u)).    (5)

Put r=n(k-1)-kd in {0,...,k-1}. For integer L sufficiently large depending only on k, consider the bulk region L*pi<=tau<=(d-L)*pi, nonempty for large n. Both tau and n(pi-theta)-tau are >=L*pi. For u<=1, phi(u)<=C u by boundedness of phi' on [0,1], so nu>=L*pi/C; for u>=1 use phi(1/u)=pi-theta-phi(u) similarly. Hence choose L so (5) is less than 1/(2k) throughout this region.

At each sample tau=l*pi, l=L,...,d-L, the value in (4) has sign (-1)^l and absolute value >=3/(2k). In each consecutive interval there is exactly one zero, and it is simple. Indeed where |cos tau|>=1/2 the value is nonzero; on the central subinterval where |cos tau|<1/2, sin tau has constant sign and magnitude >sqrt(3)/2, so the derivative of (4) has constant nonzero sign by (5). By continuity, precisely one crossing occurs there. Thus V_n has exactly d-2L simple zeros in the bulk. By (3), H has the same signs at all the bulk samples once n is large enough, uniformly over capacities. This already certifies d-2L distinct negative roots of H.

## 4. Endpoint limits, including simplicity

For r=0,...,k-1 define the entire functions
f_r(t)=sum_{j>=0} t^j/(kj+r)!.
As n increases,
n^{-r} V_{n,r}(t/n^k) -> f_r(t)
locally uniformly in the complex plane. To see this, A_k(z/n)^n -> exp(z) uniformly on compact sets; take its residue-r section by averaging at k-th roots of unity, divide by z^r (removable at zero), and put t=z^k. Uniform convergence after the division follows on each disk by the maximum modulus principle applied on the boundary. Since every V_{n,r} is real-rooted with nonnegative coefficients and positive constant coefficient, Hurwitz's theorem implies every zero of f_r is strictly negative. Also |f_r(t)|<=C exp(|t|^{1/k}) for |t|>=1, by the exponential series, so its order is at most 1/k<1. The standard Hadamard factorization theorem therefore gives
f_r(t)=f_r(0) prod_a (1+t/a),
over the positive numbers a whose negatives are zeros, with multiplicities and sum 1/a finite. There is at least one zero, indeed infinitely many: otherwise this factorization would be a polynomial, contrary to the series.

All these zeros are simple. The exact identities
f_{r-1}=k t f_r'+r f_r (1<=r<k),  f_{k-1}=k f_0'
follow coefficientwise. At a negative real x not a zero of f_r, the derivative of x f_r'(x)/f_r(x) is sum_a a/(x+a)^2>0 (local convergence of the derivative follows from sum 1/a<infinity). At a nonzero of f_0, the derivative of f_0'/f_0 is -sum_a 1/(x+a)^2<0. Hence any zero of the indicated derivative transform which is not a zero of its input is simple. At an input zero of multiplicity m>=1, the output has multiplicity exactly m-1, since x is strictly negative in the first transform. If any f_r had a multiple zero, the cyclic identities force the preceding input at that same point to have multiplicity one larger, and iterating around the cycle increases the multiplicity of the original function by k, an impossibility. This proves simplicity.

## 5. Transferring both edges and completing the proof

Let u_- and u_+ be the two endpoint samples from Section 3, with n phi(u_-)=L*pi and n phi(u_+)=(d-L)*pi. For fixed L as above,
n u_- -> v_0=L*pi/sin theta,
n/u_+ -> v_r=(L*pi+r theta)/sin theta
along each residue class r=n(k-1)-kd; this uses phi(u)=u sin theta+O(u^2) near zero and the reciprocal identity.

At the small edge V_n(t/n^k)->f_0(t). At the large edge reverse the polynomial: by palindromicity of A_k(z)^n,
t^d V_n(1/t)=V_{n,r}(t).
Hence n^{-r} (t/n^k)^d V_n(n^k/t) -> f_r(t), with the reversed polynomial understood at t=0 by continuity. The limiting functions are nonzero at t=-v_0^k and t=-v_r^k respectively. For the first endpoint, this follows directly from (4)–(5) and M_k(u_-)^n -> exp(v_0 cos theta)>0. For the second, the scaling factor multiplying the normalized value in (4) has absolute value
n^{-r} u_+^{-kd} M_k(u_+)^n
= (u_+/n)^r M_k(1/u_+)^n -> v_r^{-r} exp(v_r cos theta)>0.
Along the residue class, if the sign of (-1)^d varies, the lower bound on absolute value suffices. So the endpoint limits cannot vanish.

Let e_0 be the number of zeros of f_0 in (-v_0^k,0) and e_r the number of zeros of f_r in (-v_r^k,0). They are finite and all simple. Local uniform convergence and Rouché's theorem on the disks of radii v_0^k and v_r^k give exactly these counts for the two scaled base polynomials for large n; the same counts hold when the radii move to the convergent values (n u_-)^k and (n/u_+)^k, by choosing two fixed nearby radii with no zeros between them. The real-rootedness of V_n and V_{n,r} ensures these disk counts are precisely the negative roots outside the bulk, counted with multiplicity. Since the bulk has exactly d-2L roots and V_n has degree d, e_0+e_r=2L for every residue class.

Now choose a pair of fixed negative real test points on opposite sides of each simple limiting zero in the respective intervals, with the small test intervals disjoint and strictly inside the endpoints. By (3) the scaled H has the same limiting values as f_0 at the small-edge test points: M_k(v/n)^n tends to exp(v cos theta) for fixed v>0. At the large-edge test points use the reversed H and multiply (3) by n^{-r} u^{-kd} M_k(u)^n for u=n/v. This factor tends to v^{-r} exp(v cos theta) by the same reciprocal identity. Thus n^{-r}(t/n^k)^d H(n^k/t) converges at these negative test points to f_r(t), uniformly over capacities, for each fixed residue class r. Consequently H has at least e_0+e_r=2L distinct roots outside the bulk, one per disjoint test interval (reverse back for the large edge), for large enough n. There are finitely many residue classes and test points, so the threshold is uniform in c.

Together with the d-2L bulk roots this gives d distinct negative roots for the degree-d polynomial H. They exhaust its degree. This completes the fixed-k theorem for k>=3.

## 6. The cases k<=2

For k=1 equation (1) gives H=1. For k=2 let a be the number of unit capacities. Then
H(t)=sum_{j=0}^{floor(n/2)} binom(n,2j)t^j-a t.
For n<=3 this has degree <=1 and nonnegative coefficients (with n=1 a point). For n=4 it is 1+(6-a)t+t^2, real-rooted because 0<=a<=4. A double root occurs for a=4.

For n>=5 put t=-u^2; the base term is (1+u^2)^{n/2} cos(n arctan u). For x=u^2>0,
(1+x)^{n/2}/(n x) >= (1/2)(n/(n-2))^{(n-2)/2} > 1.
The minimum is at x=2/(n-2). To justify the strict inequality, z log(1+1/z) strictly increases for z>0 (differentiate and use log(1+y)>y/(1+y)), and at z=1 its exponential is 2. Here z=(n-2)/2>1. Since a<=n, H has sign (-1)^l at u=tan(l*pi/n) for 0<=l<n/2, including u=0. When n is even, use the leading sign (-1)^{n/2} at sufficiently large u for the final sample; when odd the last sample is finite. Thus all floor(n/2) roots are distinct and negative. The k=2 result also covers every slice whose complementary sum equals 2.

## Scope, priority, and next work

The general real-rootedness clause remains unresolved. The separate splitting-interlacing clause is already externally disproved: [ProgramComputer/open-math-research, prism-splitting](https://github.com/ProgramComputer/open-math-research/tree/main/topics/prism-splitting), archived as [Zenodo 10.5281/zenodo.24552196](https://doi.org/10.5281/zenodo.24552196), gives a formalized infinite family. It must not be counted as our solution. A [2026-09-12 author blog report](https://kaguprasetya.com/2026/09/12/idp-polytopes-hypersimplices-projective-spaces/) attributes an eventual fixed-rank hypersimplex result to Adiprasito–Zhang; the present claim explicitly treats heterogeneous capacities uniformly and does not claim novelty for the hypersimplex specialization. Independent priority review should locate the primary statement if available. The [SymCat open-problems list](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) still lists the equal-bound real-rootedness question.

Next mathematical objectives: effective bounds on N(k), settle all remaining n for small k, and attack the regime k growing with n, where the dominance gap between the root-of-unity terms shrinks. The related broader polymatroid counterexamples in this repository do not by themselves refute this specific strong-exchange prism-slice class.
