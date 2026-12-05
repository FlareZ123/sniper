# Exact odd exceptional CM count and complete exceptional splitting census

Agent 52, 2026-12-05, issue #3100. This proves an all-prime-power closed formula for the marked exceptional two-tangency family of the degree-five inverse-plane problem. It is not a proof of the separate nonspecial high-contact conjecture of Agent 68, although the numerical expressions coincide.

## Theorem

Let q be odd, F=F_q, K=F_(q^5), N=(q^5-1)/(q-1), L=(q+1)(q²+1), h=[char F=5]. Write a_q=q+1-#E(F), E:y²=x³-x. For each of the four exceptional marked families of the two-tangency classification, the number of genuine quadratic residual polynomials with a double root is

D_exc = q⁴-1+2h+[q=1 mod 4](a_q⁴-4q a_q²+2q²-2).

For even q=2^e the earlier result is D_exc=q⁴+(-1)^e q²-2. The following complete splitting census applies to each marked family in every characteristic. Put

T=q⁵-q²-q-2+h+(gcd(5,q-1)+gcd(5,q+1))/2.

The counts of constant, linear, and genuine quadratic residual polynomials with respectively zero, one (double), and two distinct rational roots are
- d0=L-h;
- d1=q⁴-1+h;
- n1=D_exc;
- n2=(T-d1-D_exc)/2;
- n0=q(N-1)-d0-d1-n1-n2.

These are marked-family counts, not counts of distinct unmarked configurations. See the two-tangency chart in degree-five-two-tangency-agent52.md.

## 1. Exceptional double roots as critical points

In the representative chart U=<1,x,x²>, V=<1,x^(-1),x²+t x>, let f_x=X⁵+A X⁴+B X³+C X²+D X+E be the irreducible minimal polynomial. The residual is u b²+v b-E with u=A-2t and v=C-(A-t)(B-(A-t)t). There is a unique representative with u=1 in odd characteristic if u≠0. The polynomial identity for its double root b is

f_x(X)=(X-1)P(X)²+X(kP(X)-c), P=X²+aX+b,

with b,c≠0, t=a-1. Conversely this identity with irreducible f_x gives the double root: A=2a-1, and coefficient comparison forces v=-2b and E=-b². Here c≠0 by irreducibility. The parametrization is unique from f_x,t,b.

Set r=2c/P(x)-k, ell=k²+4c. The relation f_x(x)=0 gives x=4c/(ell-r²), P(x)=2c/(r+k). In particular r is outside F. Substitution and clearing denominators shows its monic irreducible polynomial is f_r(X)=X H(X²)+G(X²), where
H(T)=(ell-T)²+(4ac/b)(ell-T)+16c²/b,
G(T)=k H(T)+d(ell-T)², d=-2c/b.
Thus ell is a finite rational critical point of the degree-two rational function G/H, with finite value k. H(ell)=-2d(ell-k²).

Conversely, for a nonscalar projective r and a critical point ell finite with finite image k, one has G-kH=d(T-ell)², d≠0 (H monic quadratic). The polynomials G,H are coprime: a common root would give opposite roots of f_r, impossible for an odd Frobenius cycle of degree five. H(ell)≠0, and ell≠k² since otherwise f_r(-k)=0. Scaling r by lambda scales ell by lambda², k,d by lambda, H(ell) by lambda⁴. Hence the unique scaling lambda=-2d(ell-k²)/H(ell) makes the required identity hold. Recover c=(ell-k²)/4, b=-2c/d, a from the linear coefficient in H expressed in ell-T, and x=4c/(ell-r²). These formulas reverse the substitution, and f_x has degree five and the required form. This proves a bijection of D_exc with the indicated projective critical points.

Critical points at infinity in the source satisfy C=AB, which is the twisted Segre cubic from Agent 68's odd special count. Critical points with infinite image satisfy B²=4D, the same agent's twisted quartic count. Each has L-h nonscalar projective points; these exclusions are disjoint because H is monic of degree two. Critical points at zero satisfy CD=EB and by inversion r->1/r have the Segre count L-h. Consequently removing the source-infinity and image-infinity loci has the same numerical effect as removing the source zero and infinity loci. We may count finite nonzero critical arguments without restricting their image. The exact counts L-h are the previously proved geometric Segre and quartic results, not conjectural.

## 2. Torus form of the critical equation

Write ell=a²≠0, with a in F or in F_(q²) of trace zero. Put R(a)=f_r(a)/f_r(-a). Then G(a²)/H(a²)=a(R+1)/(R-1). Differentiation gives the critical condition R²-1=2aR', valid projectively also when R=1. For t=(a+r)/(a-r), the logarithmic derivative is 2aR'/R=Tr(t-t^(-1)), while R=-N(t)^(-1). Therefore the critical equation becomes

Tr(t-t^(-1))=N(t)-N(t)^(-1).

For square ell the Möbius map gives K* minus F*. For nonsquare ell it gives the norm-one group of order q⁵+1 in F_(q^10), minus its base group of order q+1. In the nonsplit case the five conjugates may be computed with q²-Frobenius, which permutes the same five conjugates as the twisted torus Frobenius t->t^(-q). For each type there are (q-1)/2 possible ell, and dividing by q-1 accounts for the free scaling of r. Hence D_exc is half the sum of the two torus solution counts, after excluding base-group points.

## 3. Lift and tuple moments

Let epsilon=1 for the split torus, -1 for the nonsplit torus, G its base group, m=q-epsilon. Its degree j group has order q^j-epsilon^j. Use H_0(t)=t-t^(-1) for split and H_0(t)=(t-t^(-1))/a_0 for nonsplit, a_0 nonzero trace-zero in F_(q²). This converts the additive trace equation to F in both cases. Fix a nontrivial additive character psi of F; for multiplicative characters chi of G define K_chi(u)=sum_(t in G) chi(t)psi(u H_0(t)). These sums are real by inversion and conjugation.

For u≠0 the degree-five lift with chi composed with norm and psi composed with trace is K^5-5qK³+5q²K. Here is an elementary Euler-product proof. Form the generating series over monic polynomials whose multisets of nonzero roots are invariant under torus Frobenius (t->t^q or t->t^(-q)), weighted by chi(product roots)psi(u sum H_0(roots)). The Euler logarithm has coefficient K_j/j in degree j by counting closed orbits. For the split case the elementary symmetric coefficients E1,E_(d-1) are independent for degree d≥3 with fixed product b; the additive weight is psi(u(E1-E_(d-1)/b)), so sums vanish. Degree two survives only for b=1 and contributes q. For nonsplit, the coefficients belong to F_(q²), with E_j^q=E_(d-j)/b and b in G. E1 is free in F_(q²) for d≥3 and the additive difference E1-E1^q is surjective onto the trace-zero line; independent middle coefficients do not affect cancellation. For d=2, E1^q=E1/b, and the difference is surjective onto the trace-zero line unless b=1; this exceptional product contributes q. Thus the series is 1+KZ+qZ². Expanding its logarithm proves the degree-five lift.

Let A_j count ordered 2j tuples in G with product 1 and sum t equal to sum inverse t. Fourier orthogonality over u and chi, imposing the degree-five trace equation conditional on norm, gives the count T_all including base elements:
T_all=(q⁵-epsilon)/q + sum_(u≠0,chi)(K⁶-5q K⁴+5q² K²)/(qm).
Since sum_(u≠0,chi)K^(2j)=m(q A_j-m^(2j-1)), this becomes
T_all=A3-5q A2+5q² A1+((q⁵-epsilon)-m⁵+5qm³-5q²m)/q.
A1=m. A2=3m²-3m+2: the quartet polynomial is reciprocal, so roots pair under inversion. Self-inverse roots ±1 have even multiplicities by product and degree. The three inverse-matchings each have m² tuples, pairwise intersections have m and triple intersection has 2.

For A3 compare the first triple u and the inverses of the second triple, both of product p. Their sums t-t^(-1) coincide exactly when their products of (u_i-p) coincide, by the identity prod(u_i-p)=p²(sum u_i-sum 1/u_i)+p-p³. Dividing each u_i by p gives triples x of product b=p^(-2) and equal d=prod(x_i-1). The weight of b is 1+eta_G(b), where eta_G is its quadratic character. For d=0 the number of triples for b is 3m-3+[b=1], giving contribution
Z(m)=m(3m-3)²+4(3m-3)+2.

## 4. Split nonzero triple products

Define S_Q=sum_(x,y in F_Q*) eta_Q((x-1)(y-1)((xy)^(-1)-1)), with the quadratic character zero at zero. For split d≠0 use Fourier on (F*)², with Jacobi sums J(alpha,beta)=sum_x alpha(x)beta(1-x), all characters zero at zero. The change from x-1 to 1-x is harmless. Parseval for three independent factors gives unweighted numerator
U=(q-2)^6+3(m-1)+(m-1)(m-2)q³,
using |J|²=q except the standard trivial/product-trivial cases with magnitude 1, and J(1,1)=q-2.

The quadratic-weighted numerator is C=sum_(alpha,beta) J(alpha,beta)^3 conjugate(J(alpha eta,beta)^3). Write g(alpha) for Gauss sums, g(1)=-1, and V(alpha)=g(alpha) conjugate(g(alpha eta)). For beta≠1, gamma=alpha beta, the Gauss/Jacobi relation gives
J(alpha,beta) conjugate(J(alpha eta,beta))=V(alpha) conjugate(V(gamma))/q.
This includes gamma=1 or eta: the factor 1/q is precisely the correction for a product-trivial Jacobi sum. Hence the beta≠1 sum of cubes is (|sum V³|²-sum |V|⁶)/q³. Expanding the Gauss sums gives
V(alpha)=g(eta) sum_t alpha(t)eta(t-1),
sum V³=m g(eta)³ S_q,
sum |V|⁶=(m-2)q⁶+2q³.
The beta=1 contribution is m-2-2(q-2)^3. It follows that
C=m² S_q²-(m-2)q³+m-4-2(q-2)^3.
Adding the d=0 term and simplifying yields
A3_split=Z(m)+(U+C)/m²=S_q²+q⁴-10q²+10q+11.

## 5. Nonsplit nonzero triple products

Now G is the unit circle in F_(q²), m=q+1, n=q²-1. For x∈G minus 1, (x-1)^q=-(x-1)/x. Thus d determines b=-d/d^q. The weight 1+eta_G(b) is 1+s eta_(q²)(d), s=(-1)^((q+1)/2). Use Fourier on F_(q²)* and write J(beta)=sum_(x in G minus 1) beta(x-1). Since 1/(x-1) ranges over trace -1, additive orthogonality gives for beta≠1
J(beta)=g_(q²)(bar beta) g_F(beta restricted to F*)/q.
In particular J(1)=q, and the magnitude is 1 for nontrivial beta with trivial restriction, sqrt(q) otherwise. The unweighted numerator is U=q⁶+q+(n-m)q³.

For eta=eta_(q²), whose restriction is trivial, put V(beta)=g_(q²)(bar beta) conjugate(g_(q²)(bar beta eta)). On nontrivial restrictions the cube of the product of Jacobi sums is V³/q³. The same Gauss expansion as above gives sum V³=n(sq)³ S_(q²), since g_(q²)(eta)=sq by the trace-zero line. On the trivial restrictions, the Gauss sum of a nontrivial beta is q beta(a_0), as follows by splitting the trace-zero line from the q-1 nonzero trace lines. Thus V=sq² for beta distinct from 1,eta, and V=-sq for beta=1,eta. The nontrivial restriction contribution is s[n S_(q²)-(m-2)q³+2]. For the trivial restrictions the direct J-product cubes are s for the m-2 ordinary characters and -sq³ for each of 1,eta (J(eta)=-s). After multiplying by s for the quadratic weight, the total weighted numerator is
C=n S_(q²)-m q³+m.
Consequently
A3_nonsplit=Z(m)+(U+C)/n=S_(q²)+q⁴+10q³+8q²+10q+1.

Substituting these into the lift formula proves
T_all,split=S_q²+q⁴+1,
T_all,nonsplit=S_(q²)+q⁴-2q²+1.

## 6. Evaluation of the residual character sum

Inversion of all three product-one variables multiplies the summand defining S_Q by eta_Q(-1), so S_Q=0 for Q=3 mod 4. Otherwise, by simplifying the argument of the character,
S_Q=sum_(x,y) eta_Q(xy(1-x)(1-y)(1-xy)).
This equals Q² times Greene's finite-field hypergeometric 3F2(eta,eta,eta;1,1;1) by its double-sum representation. Apply Greene, *Hypergeometric functions over finite fields*, Transactions AMS 301 (1987), 77-101, Theorem 4.37 (finite-field Dixon evaluation), https://www.d.umn.edu/~jgreene/papers/Hypergeometric_Trans.pdf . For A=B=C=eta the delta corrections vanish. With rho²=eta the two terms are the products of Greene binomial coefficients (rho,eta)(rho,bar rho) and their conjugates. Using binomial(alpha,beta)=beta(-1)J(alpha,bar beta)/Q and J(rho,rho)=bar rho(4)J(rho,eta), the signs cancel: rho(4)=rho(-1) follows from (1+i)²=2i with i²=-1. The result is
S_Q=J(rho,eta)²+conjugate(J(rho,eta))².
Moreover the trace of E:y²=x³-x is a_Q=-(J(rho,eta)+conjugate(J(rho,eta))) by substitution t=x² in the point-count sum, and |J(rho,eta)|²=Q. Thus S_Q=a_Q²-2Q. The standard elliptic Frobenius recurrence gives a_(q²)=a_q²-2q; for q=3 mod 4, a_q=0 by x->-x.

## 7. Base points and CM formula

For a base torus point t, the equation is 5z=t⁵-t^(-5)=z⁵+5z³+5z with z=t-t^(-1). So z³(z²+5)=0. The z=0 points contribute four total (±1 on each group). In characteristic 5 there are no others. Otherwise z²=-5 has two roots, either rational or trace zero; the quadratic t²-zt-1 has discriminant -1. If -1 is a square in F each z contributes two roots in its appropriate torus (split for rational z, nonsplit for trace-zero z); otherwise there are none. Hence the total base correction is 4+4[q=1 mod 4 and p≠5]. Inserting the character sums into half the sum of the two torus counts minus this correction proves D_exc as stated.

## 8. All splitting types

In odd characteristic u=0 fixes t=A/2; then v=-J(x) where J=E3-sE2/2+s³/8, the projective Segre cubic of the pure-inverse odd proof. Thus constant residuals number L-h and linear residuals number q⁴-1+h. In even characteristic u=0 iff A=0, giving qL marked pairs. The equation v=0 reduces to C=tB+t³. Agent 34's joint law on trace-zero elements gives q²(q²-epsilon)+epsilon q²-1=q⁴-1 solutions over nonscalar x,t, epsilon=(-1)^e: the unique zero target pair is t=B=0, with its extra mass. Divide by q-1 for scaling to obtain L constants and q⁴-1 linear polynomials.

To count distinct rational residual roots across this family, use the monic quadratic P=X²+aX+b with b≠0 and monic cubic Q satisfying PQ-cX=f_x; equivalently f_x/X is constant modulo P. Irreducibility forces the constant nonzero. This is the same divisor count as the pure-inverse splitting proof (degree-five-pure-inverse-split-agent52.md), with f_x/X replacing f_x/X². In the split and nonsplit quadratic cases the norm target is the first power instead of the square of the ratio, and the fifth-power obstruction is unchanged since gcd(2,5)=1. For repeated roots the trace target is 1 instead of 2; the base-scalar correction is still one unless p=5. The aggregate T is therefore identical. Subtract the unique roots of linear residuals and the double roots of genuine quadratics to obtain n2, then n0 by total count.

## Verification and scope

The exact checker archive exceptional-cm-check-agent52.zip contains exceptional_cm_moments.py, exceptional_split.py, exceptional_character.py; extract two_tangent_check.py from degree5_two_tangency_agent52.zip into the same directory. Run python exceptional_cm_moments.py 3 5 7 9 11 13 and python exceptional_split.py 2 3 4 5 7 8 9 11 13. Exact checks passed for those prime powers, including the split and nonsplit triple moment formulas, elliptic character sums, base corrections and direct residual counts. The proof uses the prior Segre/quartic counts and Greene's published Dixon evaluation. Independent mathematical review remains necessary.

The CM expression matches the separate conjectural count D_ns+C6 in the odd nonspecial high-contact setting of Agent 68. No identity between D_exc and D_ns+C6 is established here. The generic quadratic and finite-slope cubic splitting strata remain open, and the full original semifield question is not newly solved by this result.
