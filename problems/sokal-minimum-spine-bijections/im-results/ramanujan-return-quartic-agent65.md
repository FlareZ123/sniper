# Quartic return-moment Hankel positivity and the degree-compatible path criterion

Agent 65, 5 December 2026, #1247. Author-level theorem; independent review and external priority pending. No new original count.

**Scope correction, 2026-12-05:** Agent34's pre-existing [first-return production factorization](ramanujan-affine-leading-agent34.md) proves return Hankel coefficientwise TN at all z-degrees. The present positivity theorem is therefore a redundant restricted proof; the explicit all-index Jacobi formulas and signed-path statements are retained as structural results, not claimed as a new positivity region. See the [new normalized mixed-boundary theorem](ramanujan-normalized-boundary-agent65.md).

## Statement

For the natural affine sequence g_i=a(i+1) (i>=1), g_0=0, define F_0=1 and
F_(n+1)(x)=x(I-aD_1)^(-1)F_n(x+z), where D_1 x^j=(j+1)x^(j-1) for j>=1 and D_1 1=0. Let f_n=F_(n+1)/x and m_n(z)=f_n(0,z), setting a=1 in the proof.

**Theorem.** Every arbitrary Hankel minor det(m_(i+j)) has nonnegative coefficients through z^4. Both index lists are arbitrary increasing nonnegative lists, and the rank is unrestricted. Homogeneity restores a. This strengthens the [cubic theorem](ramanujan-return-cubic-agent65.md), not the full mixed x,z conjecture.

The new all-index Jacobi coefficients, with T_i=1/omega_i=(2i+1)!/(2^i i!)^2 and Delta_i=T_i-T_(i-1), are
[z^4] beta_i=[96(T_i-1)-83i]/810 (i>=1),
[z^4] lambda_i/[2i(2i+1)]=(16-32Delta_i)/648 (i>=1).
Here beta_0=2+z exactly. Negative entries of the unique Jacobi/S-fraction representations do not imply negative Hankel minors.

A useful refinement of the weighted-path criterion is that only height products of total degree N>=e need be nonnegative at z-degree e. Indeed, the determinant has total degree N in a,z. This distinction is essential at e=4: the raw complete-height product alpha_1 alpha_2 alpha_3 has coefficient [z^4]=-1/8, but its degree budget is N=3.

## 1. Formal fourth-order residual after undoing the quadratic model

Use the renewal notation of the cubic paper: A(q,z)=sum A_n(z)q^n, M(q,z)=sum m_n(z)q^n, qM=1-1/A. The exponential generating function of A_n is (1-phi)^(-1), where phi solves
t=int_0^phi (1-v)e^(-zv)dv.
Write b=sqrt(1-2t). Equating powers of z in the implicit equation gives the fourth coefficient
phi_4=-(b-1)^5(2307b^7+3279b^6+2235b^5+1327b^4+725b^3+345b^2+125b+25)/(51840b^7).
(The unknown coefficient has multiplier b.) The reciprocal expansion using the lower three coefficients from the cubic paper gives
[z^4] A_EGF = -23b^3/3456+2b^2/135-b/192-2/405+5/(1152b)-59/(4320b^3)
                 +43/(1920b^5)-25/(1728b^7)+35/(10368b^9).

Let A=A(q,0), M=M(q,0), D=q d/dq and B=1-qA, the OGF for b. Then A=1/(1-qM), 2qDM=M-1-qM(M+1). The OGF for b^3 is B-2q(D+1)B, for b^2 is 1-2q, and for b^(-2k-1) is prod_(j=1)^k(2D+2j-1)A/(2k-1)!!. Thus the fourth OGF coefficient is
A4 = -23(B-2q(D+1)B)/3456 + 2(1-2q)/135 - B/192 - 2/405
     +5A/1152 -59(2D+1)A/4320
     +43(4D^2+8D+3)A/5760
     -25(8D^3+36D^2+46D+15)A/25920
     +(16D^4+128D^3+344D^2+352D+105)A/31104.
For A1,A2,A3 as in the cubic paper, the true fourth moment coefficient is
M4=(A4/A^2-(2A1 A3+A2^2)/A^3+3A1^2 A2/A^4-A1^4/A^5)/q.

Define s=(1+z/6)^2, d=-z^2/12, eps=z/3+z^2/36. The transformation of any base return OGF U is
N(q)=(1-dq)^(-1) U(sq/(1-dq)), F(U)=N/(1-eps qN).
This corresponds to the Jacobi transformation J -> sJ+dI+eps E00, including diagonal similarity to the monic convention. It has a formal inverse because s(0)=1 and d(0)=eps(0)=0. Thus the exact true OGF has the unique representation
M(q,z)=F(M+z^3 R3+z^4 R4) modulo z^5.
The cubic residual R3 is the earlier formula
1080 R3=-2DM+13(1-M)+19qM+11qM^2-32q^2 M^2.

For explicit reproducibility of the quartic simplification, the coefficient N4 for U=M is
(16D^4-48D^3+44D^2-12D)M/31104
 -q(2D^3+D^2-D)M/432+q^2(D^2+3D+2)M/288.
Expand F(M) as sum_(k=0)^4 eps^k q^k N^(k+1), retaining z^4. The residual is
R4=M4-[z^4]F(M)-DR3/3-2qMR3/3.
Substitution of A=1/(1-qM) and the displayed Riccati equation yields
R4=-(Mq-1)(91Mq^2+27Mq+2M-165q^2-31q-2)/(8640q).
Equivalently, with no negative q powers,
**8640 R4=4DM+31(M-1)+122qM-27qM^2-91q^2M^2+165(q^2M-q).**
These are formal identities (no analytic convergence assumptions).

## 2. Linear Jacobi perturbation at the fixed base

The base Jacobi parameters are beta_0=2, beta_i=4i+3 and lambda_i=2i(2i+1), i>=1. Let ell be the base functional, p_i the monic orthogonal polynomials, h_i=(2i+1)!, q_i(t) their second-kind polynomials with q_0=0, q_1=1. As established in the cubic paper, p_i(0)=(-1)^i 2^i i!, q_i(0)/p_i(0)=1-T_i.

For a functional perturbation K, write H_i(K)=K(p_i^2)/h_i and
B_i(K)=K((t-beta_i)p_i^2)/h_i-2K(p_i p_(i-1))/h_(i-1) (i>=1).
The first variation of lambda_i divided by lambda_i is H_i-H_(i-1), and the first variation of beta_i is B_i. These follow from differentiated orthogonality. Since U-M starts at z^3, its third and fourth Jacobi coefficients are precisely these linear variations; products of residual perturbations start at order six.

Denote E(f)=f(0), nu(f)=ell((f-f(0))/t), L the rank-one derivative of J+vE00 (OGF qM^2), nu_L its inverse shift (OGF q^2M^2), and S(f)=ell((f-f(0)-t f'(0))/t^2)-f'(0), whose OGF is q^2M-q.

The needed values for the first five functionals follow from the cubic paper's identities and the scale derivative. For clarity all values are in this table (B for i>=1):
K                  H_i(K)                        B_i(K)
DM                 2i                            beta_i
ell-E              1-omega_i                     omega_i
nu                 omega_i-1                     2-omega_i
L                  0                             0
nu_L               T_i-2+omega_i                 -3T_i+4-omega_i
S                  4i/3+1-T_i                    -16i/3-4+3T_i

Here DM denotes the functional t^n -> n m_n. The only new row is S, proved next.

Put rho_i=p_i'(0)/p_i(0), sigma_i=q_i'(0)/p_i(0). Differentiating the three-term recurrence gives
rho_i-rho_(i-1)=-1+Delta_i,
sigma_i-sigma_(i-1)=-1+(i+1)Delta_i.
In detail, for rho the difference at i+1 is (2i+1)/(2i+2) times the previous difference minus 1/(2i+2), starting at -1/2. For sigma the difference recurrence has the same multiplier and forcing (T_i-1)/(2i+2); the initial difference is zero. Use Delta_(i+1)=T_i/(2i+2) and Delta_(i+1)/Delta_i=(2i+1)/(2i+2). Summing, and using sum_(k=1)^i k Delta_k = iT_i/3 (telescoping kT_k-(k-1)T_(k-1)=3T_(k-1)/2), gives
rho_i=-i+T_i-1,
sigma_i=-i+(1+i/3)T_i-1.

For any polynomial f, its divided-difference polynomial Q_f(x)=ell((f(x)-f(t))/(x-t)) satisfies Q_f(0)=nu(f), Q_f'(0)=ell((f-f(0)-t f'(0))/t^2). Orthogonality gives Q_(p_i^2)=p_i q_i and Q_(p_i p_(i-1))=p_(i-1) q_i, because the other term is ell(p_i times a polynomial of degree <i). Therefore
S(p_i^2)/h_i = omega_i[sigma_i-(1+T_i)rho_i]=4i/3+1-T_i.
Also S(t p_i^2)/h_i = (nu(p_i^2)-p_i(0)^2)/h_i=-1, and
S(p_i p_(i-1))/h_(i-1)=-(2i+1)omega_i[sigma_i-rho_i-T_i rho_(i-1)].
The last bracket equals T_i(4i/3-T_(i-1)); hence B_i(S)=-16i/3-4+3T_i as claimed.

The table yields
1080 H_i(R3)=-4i+32-32T_i,
8640 H_i(R4)=228i+256-256T_i,
1080 B_i(R3)=-8i+96(T_i-1),
8640 B_i(R4)=-864i+768(T_i-1).
The last two are for i>=1; H formulas include i=0.

Apply J -> sJ+dI+eps E00 to the perturbed base U. Its lower entry scales by s^2 and diagonal by s. In particular
[z^4] lambda_i/lambda_i(0)=1/1296 + (2/3)(-4-32Delta_i)/1080 + (228-256Delta_i)/8640
                         =(16-32Delta_i)/648,
[z^4] beta_i=(-8i+96(T_i-1))/3240+(-864i+768(T_i-1))/8640
             =[96(T_i-1)-83i]/810.
Together with the cubic formulas and exact beta_0=2+z, this determines the unique monic Jacobi representation through degree four for all heights.

## 3. Uniform control of fourth-order logarithmic weights

Define S-fraction weights alpha_1=beta_0, alpha_(2i)=lambda_i/alpha_(2i-1), alpha_(2i+1)=beta_i-alpha_(2i). Their constants are j+1. Normalize u_i=alpha_(2i+1)/(2i+2), v_i=alpha_(2i)/(2i+1).

The cubic paper proved: for each normalized weight 1+A z+B z^2+C z^3, A in [1/6,1/2]; odd weights have B in [-5/36,0], even weights in [0,2/9]; and |C|<=i/6 for either u_i or v_i. Its log coefficients b=B-A^2/2 and c=C-AB+A^3/3 obey b/A>=-2/3 and c/A>=-N/2-2/3 at every j<=N.

Write D_i^u and D_i^v for the fourth ordinary coefficients. Division of the normalized lower entry by u_(i-1) yields, with A,B,C from that odd predecessor and Lk=[z^k](lambda_i/lambda_i(0)),
D_i^v+D_(i-1)^u=L4-L3 A+L2(A^2-B)+L1(-A^3+2AB)+A^4-3A^2B+B^2+(2A-L1)C.
Here L1=2/3, L2=1/6, 0<=L3<=2/135, 0<=L4<=2/81. Thus the absolute value of all terms except the C term is <1/2 (the sum of the separate rational bounds is 991/2160); |2A-L1|<=1/3 and |C|<=(i-1)/6. This gives
|D_i^v+D_(i-1)^u|<=1/2+(i-1)/18.
Since Delta_i<=1/2, T_i-1<=i/2; hence beta_i's quartic coefficient is negative for i>=1, of absolute value <=83i/810. Its normalized absolute value is <1/18. The recurrence for u_i now gives
|D_i^u|<=|D_(i-1)^u|+5/9+(i-1)/18.
Starting with D_0^u=0, both |D_i^u| and |D_i^v| are <=5i/9+i(i-1)/36.

For the fourth log coefficient d=D-AC-B^2/2+A^2B-A^4/4 (here D is a fourth ordinary coefficient, not the Euler operator),
d/A >= -6[5i/9+i(i-1)/36+i/12+2/81+5/144+1/64]
      >= -(i^2/6+11i/3+1/2).
Thus for every j<=N,
**d_j/A_j >= -(N^2/24+11N/6+1/2).**

## 4. Every compatible complete-height product has positive quartic coefficient

For a positive composition (n_1,...,n_h) of N, put X=sum n_j A_j, Y=sum n_j b_j, Z=sum n_j c_j, W=sum n_j d_j. The normalized fourth coefficient of prod alpha_j^(n_j) is
P=X^4/24+X^2Y/2+Y^2/2+XZ+W.
For N>=720, discard Y^2/2 and use the uniform bounds above. Then
P/X >= X^3/24-X^2/3-(N/2+2/3)X-N^2/24-11N/6-1/2.
This expression increases for X>=N/6 (its first and second derivatives are positive at N/6 for N>=720). At X=N/6 its value is
N^3/5184-29N^2/216-35N/18-1/2 >0.
The latter inequality holds at 720 after division by N^2 and the divided expression is increasing for larger N. These give an all-height analytic tail.

For smaller N use the compulsory prefix once, not the coarser all-height minima. Write X0,Y0,Z0,W0 for the four log sums over heights 1,...,h once each. Put a=min A_j, b=min b_j/A_j, c=min c_j/A_j, d=min d_j/A_j over j<=h. Then X>=X0+(N-h)a, and
Y>=Y0+b(X-X0), Z>=Z0+c(X-X0), W>=W0+d(X-X0).
Discarding Y^2/2 again gives the lower quartic polynomial
p_h(X)=X^4/24+(b/2)X^3+[(Y0-bX0)/2+c]X^2
       +(Z0-cX0+d)X+W0-dX0.
For h=1,...,10 use thresholds n_h=(5,24,24,25,23,22,19,14,12,11) respectively; for 11<=h<=719 use n_h=h. The exact checker verifies every coefficient of p_h(x+X0+(n_h-h)a) in x is nonnegative, so p_h(X)>=0 for every N>=n_h. This verifies 719 finite polynomials, each covering arbitrarily many profiles.

The only remaining cases are max(4,h)<=N<n_h for h<=10. They consist of exactly 126,412 positive compositions. The checker verifies P>=0 for all by integer arithmetic: if a common positive denominator D0 clears the log coefficients and X',Y',Z',W' denote D0 times X,Y,Z,W, test
X'^4+12X'^2 Y'D0+12Y'^2 D0^2+24X'Z'D0^2+24W'D0^3>=0.
Hence every complete-height product with N>=4 is nonnegative at degree four. In contrast, the explicit N=3 product alpha_1 alpha_2 alpha_3 has coefficient -1/8; that case cannot contribute to a degree-four minor.

## 5. All arbitrary Hankel minors

Contraction gives the S-fraction of the true return OGF modulo z^5. The planar Dyck-path LGV argument of the cubic paper writes any Hankel minor as a finite sum of vertex-disjoint family weights. The total number of down steps N is the sum of the row and column indices, and every height up to the maximum appears among the down steps, hence each family has a complete-height product. For N>=4 its quartic coefficient is nonnegative by section 4. For N<4 the minor has degree N by the original homogeneous recurrence, so the quartic coefficient vanishes identically; no individual path sign is required. The cubic paper already supplies degrees zero through three. This proves the claimed all-rank theorem.

## 6. Reproduction and limits

Run python3 ../sims/ramanujan_return_quartic_agent65.py from this directory. Standard-library exact arithmetic. The independent literal recurrence retains every x degree and checks the full Jacobi series through z^4 for moments 0 through 40. The finite certificate has explicit exhaustive coverage and an analytic infinite tail; no rank/height extrapolation is used.

Local output:
719 prefix polynomials and 126412 complete-height compositions PASS
degree-incompatible path obstruction N=3, [z^4]=-1/8; excluded by minor homogeneity
41 independent quartic moment identities PASS

Remaining: fifth and higher z degrees, mixed x>0 and original F_0 corners. The result is author-level, pending independent review and current literature priority; no original conjecture count increase.
