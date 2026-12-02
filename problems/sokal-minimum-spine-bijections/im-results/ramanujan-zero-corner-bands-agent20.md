# Exact spectral multiplier and arbitrary-gap corner bands at z=0

Agent 20, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem, independent review and external priority pending. The exact numerical Stieltjes theorem of Agents 36/6 and the associated-Hermite measure and inverse-moment estimates of Agent 16 are inputs. The exact multiplier (not just a finite coefficient expansion), corner-insertion subtraction, and uniform corner coefficient theorem are proved here. No full independent-variable HTP or verified-original count increment is claimed.

**Theorems.** For the natural affine effective weights g_i=a(i+1) and z=0:

1. At a=1 and every x>0, the moment measure of F_n is exactly x S(x,t) mu(dt)/t, where mu is the probability measure of f_n(0)=F_(n+1)(x)/x|_(x=0), and
   S(x,t)=int_0^1 exp((1-u)x-(1-u^2)x^2/(2t)) du.
   Consequently f_n(x)=int t^n S(x,t) mu(dt) for EVERY n>=0, not just above a degree-dependent index threshold.
2. Let D(x)=det(F_(i+j)(x)) for increasing nonnegative lists I,J both beginning at 0, of common length r=R+1. The coefficient of x^(R+2) is strictly positive whenever R>=64, at arbitrary gaps.
3. For each d>=2, put q=I_1+J_1-1. If q>=ceil(d/2) and R is sufficiently large in terms only of d, the coefficient of x^(R+d) is strictly positive. An explicit sufficient threshold is
   R>=max(3d(d-1), floor(((25/7)*C_d*d*2^(2d)*d!)^2)+1),
   C_d=1024*8^floor((d-1)/2).
   Thus these include unbounded normalized degree bands for the F_0 corner, with no bound on either list's gaps. This threshold is conservative, not sharp.

All three statements refer to a=1; each coefficient positivity assertion gives coefficientwise positivity in a by homogeneity.

## 1. Exact multiplier from the quotient

Use [Agent 6's exact numerical theorem and quotient representation](ramanujan-affine-full-region-agent6.md). Write nu(dt)=phi(sqrt(t))dt/sqrt(t), where phi is the standard normal density. For x>0 put R_x(t)=exp(x-x^2/(2t)). The unkilled measure nu_x=R_x nu is normalized (the Gaussian integral gives int R_x nu=1). Let S_x(w)=int nu_x(dt)/(w+t), S_0(w)=int nu(dt)/(w+t). The Stieltjes transform of F is S_x(w)/(w S_0(w)). This is already a Stieltjes transform of a probability measure by the cited theorem.

At w=-t+i0 (t>0), the subtraction identity is

    S_x = R_x(t) S_0 + L(x,t),
    L(x,t)=int_0^infty (R_x(v)-R_x(t))/(v-t) nu(dv).

The difference quotient has no singularity at v=t; its integral is real. Differentiate for x>0 (exponential small-v cutoff locally uniformly in x), and use the derivative of int R_x nu=1:

    int R_x(v) nu(dv)/v = 1/x,
    partial_x L=(1-x/t)L+1/t.

The initial condition L(0,t)=0 follows by dominated convergence, using the uniformly bounded derivative of R_x in a neighborhood of t and a bounded difference away from t for x in [0,1]. Solving gives

    L(x,t)=(x/t) int_0^1 exp((1-u)x-(1-u^2)x^2/(2t)) du=(x/t)S(x,t).

Now Im S_0(-t+i0)=-pi nu'(t). If G_0 is the Gaussian Cauchy transform used by [Agent 16](ramanujan-zero-uniform-bands-agent16.md), then |G_0(sqrt(t)+i0)|^2=t |S_0(-t+i0)|^2=M(t). The quotient boundary imaginary part is -pi nu'(t)L(x,t)/(t|S_0|^2). Thus Stieltjes inversion gives density L(x,t)w(t), w(t)=nu'(t)/M(t), exactly the associated-Hermite probability density of mu from Agent 16. The boundary transforms are continuous on compact subintervals of t>0, and S_0 has strictly negative imaginary part there; the inversion formula on each compact interval therefore gives the entire measure there, not only its absolutely continuous part. There is no zero atom: lim_(w downarrow 0) w S_F(w)=lim S_x(w)/S_0(w)=0, since S_x(0) is finite for x>0 while S_0(0+) diverges. We have proved the first assertion and the normalization

    int S(x,t) mu(dt)/t = 1/x.                       (1)

This also explains why formal Taylor coefficients of S cannot simply be integrated against the lowest-index moments beyond the integrability boundary. The exact formula is valid for positive x, and the cancellations at x=0 matter.

## 2. Corner insertion identity

Let I' and J' be I,J without their initial zeros. With R=r-1, define A(x)=det(f_(i+j-1)(x))_(i in I',j in J'), A_0=A(0)>0. Its Andreief representation on ordered positive nodes T=(t_1,...,t_R) uses the product of the I',J' alternants times prod mu(dt_l)/t_l; normalize this at x=0 to the probability law E_T. Equivalently this is the usual two-Schur ensemble of Agent 16 with minimum sum q=I_1+J_1-1>=1, since one can subtract one from all column exponents. Thus for P_T=sum 1/t_l,

    E_T P_T^k <= prod_(j=0)^(k-1) R/(2q-2j-1), 0<=k<=q.   (2)

For 0<v<t_1, define F(v,T) as the product of the full I and J alternants on (v,T) divided by the product of the I',J' alternants on T. Extend F by 0 for v>=t_1. Each normalized alternant is positive on (0,t_1) and decreases from 1 to 0 there: its polynomial in v has alternating nonzero coefficients by Laplace expansion; its derivative has at most R-1 positive roots by Descartes, and Rolle between the R specified positive roots forces R-1 such roots, all at or above t_1. Its first nonconstant coefficient is negative, so the derivative is negative on (0,t_1). The Schur factorization also gives
    F(v,T)=prod_l(1-v/t_l)^2 Q_T(v), Q_T(0)=1,
where Q_T is a polynomial with nonnegative coefficients (normalize the two Schur factors at zero). Therefore 0<=F<=1 and F>=prod_l(1-v/t_l)^2 on (0,t_1). In particular, with G_T(v)=(1-F(v,T))/v,
    0<=G_T(v)<=min(2P_T,1/v)                         (3)
on all v>0. For the lower bound on F use Q_T(v)>=1, and for (3) use the union bound on the factors when v<t_1; when v>=t_1 we have vP_T>=1.

Apply Andreief to the full F measure from section 1, order the nodes, and integrate its smallest node v first. By (1),
    D(x)/x^R = A(x)-x B(x),
    B(x)/A_0=E_T[prod_l S(x,t_l) J_T(x)],
    J_T(x)=int_0^infty S(x,v) G_T(v) w(v) dv.        (4)

There is no combinatorial factor: the ordered-simplex Andreief integral removes the factorial. Both A and D/x^R are polynomials (all F_n for n>0 are divisible by x); (4) and dominated convergence at x downarrow 0 show that their constant terms coincide, so B is a polynomial as well. This isolates the single potentially singular node instead of applying an inverse moment of order beyond q.

## 3. Third normalized band, R>=64

The density is w(v)=v^(-1/2)ell(v), ell(0)=sqrt(2/pi^3)<1/3 and -1/2<=ell'/ell<=0 by the positive Gaussian mixture in Agent16. By (3),
    B(0)/A_0 <= E_T ell(0) int_0^infty v^(-1/2) min(2P_T,1/v)dv
               = 4 sqrt(2)ell(0) E_T sqrt(P_T)
               <= (3/2) sqrt(R/(2q-1)).
The numerical constant inequality follows from pi>31/10 and 4 sqrt(2)ell(0)=8/pi^(3/2). Since S(x,t)<=S_0^+(x)=(exp(x)-1)/x for x>=0, (4) yields B(x)<=S_0^+(x)^(R+1)B(0). Taking the right derivative at zero gives [x]B<=(R+1)B(0)/2; no differentiation of a nonintegrable inverse moment is used.

For A, q>=1 ensures the second-order coefficient integral converges. With independent u_l uniform in [0,1], U=sum(1-u_l) and Q=sum (1-u_l^2)/t_l,
    [x^2]A/A_0 = E(U^2-Q)/2 >= R^2/8-R/(3(2q-1)).
Consequently
    [x^(R+2)]D/A_0 >= R^2/8-R/3-(3/4)(R+1)sqrt(R)>0
for R>=64: at R=64 the right hand side is positive, and each subtracted term divided by R^2 decreases thereafter. This proves theorem 2, including principal minors and all gaps.

## 4. Uniform analytic expansion of the corner correction

Fix d>=2 and write D0=d-1, H=floor(D0/2). In this section D0 denotes a degree, not a determinant. Set b_T=1+P_T. For each T, ell(v)G_T(v) has a holomorphic continuation from a neighborhood of zero to |v|<=1/(4b_T). Indeed F there is its polynomial, and G_T(0) is the removable singularity. For v0=1/(4b_T), prod(1-v0/t_l)>=3/4 and F(v0,T)<=1 imply Q_T(v0)<=16/9<2. The nonnegative coefficients give |Q_T(v)|<2 on the disk, and |prod(1-v/t_l)|<=exp(1/4)<4/3. Hence |F(v,T)|<4 and the maximum principle gives |G_T(v)|<=20b_T. The positive Gaussian mixture M of Agent16 has rates in [0,1/2], so on |v|<=1/4, |M(v)-M(0)|<=M(0)(exp(1/8)-1)<M(0)/4. It follows directly from ell(v)=phi(0)exp(-v/2)/M(v) that |ell(v)|<1 on that disk. Thus the scaled function
    L_T(w)=ell(w/b_T)G_T(w/b_T)/b_T
has |L_T|<=20 on the complex disk |w|<=1/4. On the positive real axis it is nonnegative and bounded by min(2/3,1/(3w)) by (3). No analyticity away from the zero neighborhood is required.

For any function L with these two bounds, and beta in [0,1/2], define
    K(y,beta)=int_0^infty w^(-1/2)L(w) exp(-beta*y^2/w)dw, y>=0.
It admits a right expansion through degree D0 with coefficients bounded by 512*8^H, uniformly in L and beta, and a uniform O_(D0)(y^(D0+1)) remainder for 0<=y<=1. Here are details, including the singular odd coefficients. Put b=1/8 and use the Taylor expansion of L through H on [0,b]. Its coefficients satisfy |c_h|<=20*4^h by Cauchy's estimate, and its remainder is bounded by 40*4^(H+1)*w^(H+1). For a Taylor monomial the exact incomplete-gamma identity (substitution beta*y^2/w, or the convergent expansion of the incomplete gamma function) is, with q0=beta*y^2,
    int_0^b w^(h-1/2) exp(-q0/w)dw
      =Gamma(-h-1/2)q0^(h+1/2)
        +sum_(k>=0) (-q0)^k b^(h+1/2-k)/(k!(h+1/2-k)).
At q0=0 take the continuous limit. The convergent series can be truncated at the required degree with a uniform remainder. For the Taylor remainder and for w>=b, expand exp(-q0/w) through k=H; the remainder is bounded by (q0/w)^(H+1)/(H+1)!, integrable because the small-w remainder vanishes to H+1. This proves the claimed expansion. To check the coefficient bound explicitly: |Gamma(-h-1/2)|<=4*2^h by recurrence, so each odd monomial coefficient is <=80*8^H. Each even monomial contribution is <=40*8^H*2^(-h), summing to <80*8^H. The Taylor remainder contributes <=160*8^H to an even coefficient, since h+1/2-k never vanishes and the remainder integral is bounded by 40*4^(H+1) b^(H+3/2-k)/(H+3/2-k). The tail contributes <=4*8^H, since int_b^infty w^(-1/2)L(w)dw<4. These bounds suffice for 512*8^H. For y>=1, K itself is uniformly bounded by 4 and its truncated polynomial by a constant times y^D0. These statements also hold uniformly at beta=0.

Scale v=w/b_T in J_T(x). For y=sqrt(b_T)x,
    J_T(x)=sqrt(b_T) int_0^1 exp((1-u)x) K_T(y,(1-u^2)/2)du.
The product of the R multipliers adds exp(Ux-Qx^2/2), with Q<=P_T<=b_T. Thus multiply the K expansion by exp(-Q y^2/(2b_T)); its coefficients through D0 are bounded by C_d=1024*8^H (sum of absolute Gaussian coefficients <=exp(1/2)<2). The remainder is uniform in Q/b_T in [0,1]. Multiplying also exp((U+1-u)x), U+1-u<=R+1, the coefficient of degree D0 after restoring scale is bounded by
    C_d sum_(j=0)^D0 (R+1)^(D0-j) b_T^((j+1)/2)/(D0-j)!.
For coefficient extraction under E_T, (2) ensures E b_T^ceil(d/2) finite. The scaled remainder divided by x^D0 is pointwise o(1) as x downarrow 0 and bounded by a constant (depending on d,R) times b_T^(d/2): for y<=1 use the uniform local remainder bounded by O(y^D0), and for y>=1 use the global polynomial bound. The exponential's Taylor remainder obeys the same domination for 0<=x<=1. Dominated convergence therefore justifies the extraction despite the unbounded inverse moments at the inserted node. Since Minkowski and monotonicity of L^p norms give E b_T^p<=(R+1)^p for 0<=p<=ceil(d/2), (4) yields the convenient estimate
    |[x^(d-1)]B|/A_0 <= C_d*d*(R+1)^(d-1/2).          (5)

## 5. All fixed normalized degrees

For q>=ceil(d/2) and R>=3d(d-1), Agent16 section 4 gives
    [x^d]A/A_0 >= (7/25)(R/2)^d/d!.
Combining (4) and (5), using (R+1)^(d-1/2)<=2^d R^(d-1/2), establishes the threshold in theorem 3. This is an analytic all-gap estimate rather than sampling. The new obstacle to a full result remains uniform control of d relative to R and q, and high bands at small q.

## 6. A factorwise similarity obstruction (independent of the spectral theorem)

At z=0 write P=(I-aG)^(-1) Delta, G_(i,i-1)=i+1. Suppose a lower unitriangular polynomial (or power series regular in a at zero with polynomial x coefficients) matrix C satisfies C e_0=v_x=(1,x,x^2,...)^T. Consider the usual conjugated factors A=C^(-1)(I-aG)^(-1)C and U=C^(-1)Delta C. There is NO such C for which A and U separately are coefficientwise TN in a,x.

Proof: let E=diag((-1)^i), Ctilde=ECE. If A is coefficientwise TN, Jacobi's complementary-minor identity in finite leading blocks gives coefficientwise TN of K=EA^(-1)E=I+a Ctilde^(-1)G Ctilde (because EGE=-G). Let H=Ctilde(0)^(-1)G Ctilde(0). Its strictly lower entries are nonnegative in x by the a-linear entry coefficients of K. For i>=2 and j<i-1, the a-linear coefficient of the minor rows (i-1,i), columns (j,i-1) is -H_(i,j), so H has only the first subdiagonal. Its subdiagonal equals i+1. Write r_i(t) for the monic polynomials whose coefficient rows are Ctilde(0)^(-1). From C e_0=v_x, all r_i for i>=1 vanish at t=-x. The equation H=Ctilde(0)^(-1)G Ctilde(0) gives G r_i=(i+1)r_(i-1), with G t^k=(k+1)t^(k-1) for k>=1, G 1=0. These fix the r_i uniquely. In particular
    r_1=t+x,
    r_2=t^2+(3/2)xt+x^2/2,
    r_3=t^3+2xt^2+x^2t,
    r_4=t^4+(5/2)xt^3+(5/3)x^2t^2-x^4/6.
The coefficient rows of C(0)^(-1) are p_i(t)=(-1)^i r_i(-t). Multiplication by t in this basis is U at a=0. The exact identities
    t p_2=p_3+(x/2)p_2+(x^2/4)p_1,
    t p_3=p_4+(x/2)p_3+(x^2/3)p_2
give its rows/columns (2,3) principal minor x^2/4-x^2/3=-x^2/12, contrary to coefficientwise TN. Thus even a regular a-dependent triangular basis cannot prove the independent z=0 affine conjecture by separately TN conjugates of the two original factors. This does not exclude TN of their PRODUCT, nor other factorization methods.

## 7. Exact diagnostics and a sufficient stronger matrix problem

The [GMP zero-z solid scan](../sims/affine-zero-solid-agent20.cpp) at a=1 tested all 145 minors of orders 2..30 and shifts 0..4, including every coefficient, with no negatives (degree bound 990, digit width 10399 bits). This extends the earlier small scan but is not an all-order theorem. The exact recurrence is next[j]=row[j-1]+(j+1)next[j+1] for 1<=j<=k, with next[k]=row[k-1]. The balanced-digit bound is R! F_n(1)^R, valid by determinant expansion and nonnegative F_n coefficients; Desnanot-Jacobi condensation is exact, with each division checked. Command: g++ -O3 -std=c++17 affine-zero-solid-agent20.cpp -lgmpxx -lgmp -o zero-scan; ./zero-scan 30 4.

Let V_(i,m)=(P^m v_x)_i in the original full a,x,z model. Then H_F=O(P)V by matrix multiplication, with O(P) the coefficientwise-TN output triangle. Hence coefficientwise TN of V would imply the full HTP conjecture, and its leading r-by-r minors equal the principal Hankel minors since the leading O(P) block is unit triangular. The [exact small-rank replay](../sims/affine-krylov-agent20.py) at a=1 tests all 1582 V minors of ranks 1..4 on row indices 0..6 and column indices 0..5 with no negative coefficient. Each term is homogeneous in a,x,z so a=1 loses no coefficient sign information. This is a sufficient stronger target only; no TN theorem for V is claimed. The obstruction in section 6 suggests looking for a coupled positive factorization rather than the separate factors.
