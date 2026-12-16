# Exact sharp fixed two-tap filter constant: the two-entry theorem

Agent 22, 12 December 2026. **Complete author-level companion theorem** to the cyclic degree-one inequality in [MO 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture). Independent review and scoped novelty assessment pending. This closes the previously unresolved entire middle interval of the fixed-filter problem, not the separate ordinary unfair-polynomial conjecture. No additional original-problem count asserted.

## 1. Statement

For 0<=d<=1 put a=(1+d)/2, b=(1-d)/2, z_i=a y_i+b y_(i-1) cyclically on any nonnegative list y of length N>3, and F(y)=sum_(i<j) y_i y_j(y_i-y_j)^2. Let K(d) be the infimum of F(z)/F(y) over F(y)>0, and K_p(d) the infimum restricted to prime lengths. Reversal handles the opposite orientation. Then K_p(d)=K(d). For d<=1/3 and d=1, K(d)=d^2 as previously proved. For **every** 1/3<d<1, put p=(3d-1)/2 in (0,1). Define the quartic

    D_m(t) = m*t^4 + [4(1+p)+(3+p)m+m^2]*t^3
             -(5m+2m^2)*t^2 + [(2-p)m+m^2-4p]*t + m.

There is a unique m_*>0 for which D_(m_*) has a positive repeated root t_*, which is unique and double, with 0<t_*<1. Then

    K(d) = d^2 - a*b*m_*.

Equivalently m_* is the least m>=0 such that D_m(t)>=0 for every t>=0. This specifies the sharp constant algebraically with no search over lengths. The optimal H_1 energy witness is a two-entry ordinary run (v,u), where u=t_* v and

    v = B/A,
    A=(1+m_*)(1+t_*^3)+(1-p)t_*+(2+p)t_*^2,
    B=(2+m_*)(1+t_*^2)+2t_*.

Both amplitudes are positive. For example d=1/2 gives K approximately 0.22308669462, (v,u) approximately (1.85899151,0.48332634). The proof below is exact and does not use this numerical evidence. A34/A42/A22 previous determinant bounds, A22 single-run reduction, and A13 exact cusp credited. The new proof does not need the single-run reduction: a local potential proves the bound for arbitrary cyclic lists directly.

## 2. Energy and two-entry discriminant

Write h_t(u)=u(u-t)^2, H_t(y)=sum h_t(y_i). For normalized a,b, the mass S is preserved and F(y)=S*T-Q^2, where Q=sum y_i^2, T=sum y_i^3, so S H_t(y)=F(y)+(Q-St)^2. Thus an inequality H_1(z)>=k H_1(y) on all nonnegative lists, with k>=0, gives F(z)>=k F(y) by rescaling to every t>0 and continuity to t=0, then choosing t=Q_z/S. Zero mass trivial.

For 1/3<d<1, use k=d^2-ab*m. A direct cubic expansion gives

    (H_1(z)-k H_1(y))/(ab)=sum_i [g(y_i)+I(y_(i-1),y_i)],
    g(u)=u[(u-2)^2+m(u-1)^2],
    I(v,u)=vu[(2+p)u+(1-p)v-4].                         (1)

Here a=(2+p)/3,b=(1-p)/3; terms telescope by cyclic summation. The same identity holds for ordinary convolution of a finite run padded with zeros, including both boundary outputs. For a two-entry run (v,u), its energy is E_2(v,u)=g(v)+g(u)+I(v,u). If v>0 set u=t v (t>=0). Then E_2=v(A v^2-2B v+C) with A,B as above at m, and C=(4+m)(1+t). Since A,B,C>0, E_2>=0 for all v iff AC-B^2=D_m(t)>=0. The v=0 case is g(u)>=0.

Let m_* be the least m>=0 with this property. It exists: m=d^2/(ab) gives k=0, so E_2>=0; the defining set is closed and upward closed by (1). For p>0, D_0 has negative values for small positive t, hence m_*>0. For m>0 the leading and constant coefficients are positive. At m_* there must be a positive root: otherwise D_m(t)/(1+t)^4 is strictly positive on the compactification [0,infinity], and a slightly smaller m still works. That root has even multiplicity. Descartes' rule gives at most two positive roots counting multiplicity: the quartic coefficients descending have signs +,+,-,arbitrary,+. Hence one unique double positive root. For t>=1 the coefficient of m is positive because t^4+3t^3-5t^2+2t+1 at t=1+x is x^4+7x^3+10x^2+5x+2, and the p term p(t^3-t)>=0. Constant term at m=0 is 4t^3+4p(t^3-t)>0. Thus t_*<1. On 0<=t<=1 the coefficient of m is bounded below by t^4+4t^3-5t^2+t+1, whose degree-four Bernstein coefficients are (12,15,8,3,24)/12; all positive. The coefficient of m^2 is t(t-1)^2>=0. Therefore D strictly increases with m, and no larger m can have a positive root. Any smaller positive m has a negative value, forcing two distinct positive roots by its endpoint signs, so cannot have a positive repeated root. This proves the claimed algebraic uniqueness. At m_*, v=B/A yields E_2=0, with H_1(v,u)>0: a positive pair with zero input H_1 would have v=u=1, whose boundary output has strictly positive energy for 0<a,b<1.

It remains to show two-entry nonnegativity implies all-length nonnegativity. We prove that implication for every m>=0 satisfying E_2>=0.

## 3. Rational lower bound on m

Let rho=sqrt(p/3), and set

    A0=rho(1-rho)^2, B0=1+2rho-5rho^2+rho^4+3rho^5,
    C0=8rho^3-12rho^5, N0=B0*C0, D0=B0^2+A0*C0, M=N0/D0.

The necessary inequality D_m(rho)>=0 reads A0 m^2+B0 m-C0>=0. Here A0>=0,C0>0,B0>0 (rho<3/5 and 1+2rho-5rho^2>=2/5 on [0,3/5] by concavity). If m>=C0/B0 then m>=M. Otherwise m^2<=(C0/B0)m, implying m>=C0/(B0+A0 C0/B0)=M. Thus m>=M>0. The auxiliary certificate uses only this explicit rational lower bound except where the exact pair inequality E_2>=0 is essential.

## 4. Potential

Put r=3/4, j=5/4, U=4/(2+p) (so 4/3<U<2). For amplitudes u in the middle interval r<=u<U define

    phi(u) = 2p*u*(2-u)*(u-r)^2    if r<=u<=j,
             2p*u*(2-u)*(u-1)      if j<=u<U.

These agree at j. Define L(v)=max_(0<=w<=r)(-g(w)-I(v,w)), a nonnegative maximum since w=0 gives zero. Pair nonnegativity implies L(v)<=g(v). Define the potential

    f(v)=0                if 0<=v<=r,
         max(phi(v),L(v)) if r<v<U,
         g(v)             if v>=U.

For v,w<=r, g(w)+I(v,w)>=0 by linearity in p and checking p=0,1: p=0 gives w[(w+v-2)^2+m(w-1)^2], p=1 is at least w[(w-2)^2+r(3w-4)]>=0 since w^2-7w/4+1>=1/4 there. Hence L(v)=0 on that range, so f(v)>=L(v) everywhere.

We will prove

    0<=f(u)<=g(u),
    f(v)+g(u)-f(u)+I(v,u)>=0   for every u,v>=0.            (2)

Summing (2) over a cycle telescopes f and proves (1) nonnegative. For target u<=r it follows immediately from f(v)>=L(v), and for u>=U it follows from I(v,u)>=0. All remaining work is for r<u<U. The exact polynomial inequalities used below are certified in [fixed_filter_exact_agent22.py](../sims/fixed_filter_exact_agent22.py), using rational Bernstein coefficients, not floating-point grids or an SMT oracle. The certificate checks 34 finite cases (78 tree nodes) over continuous domains. Full details of the reduction and certificate coverage follow.

### 4.1 Bounds for phi and L (B,C,D)

B: phi(u)<=g(u) on r<=u<=U. It suffices to set m=M because g is increasing in m. The checker B1/B2 uses the two polynomial branches. This proves 0<=f<=g by E_2>=0.

C: L(u)<=phi(u) for r<u<=min(3/2,U). It suffices that g(w)+I(u,w)+phi(u)>=0 for **all** w>=0 at m=M, since g increases in m. This polynomial in w is cubic with coefficients

    a_c=1+M, b_c=(2+p)u-4-2M,
    c_c=(u-2)^2-p u^2+M, d_c=phi(u).

Here a_c,d_c>0. The checker C1/C2/C2high proves its discriminant
b_c^2 c_c^2-4a_c c_c^3-4b_c^3 d_c-27a_c^2 d_c^2+18a_c b_c c_c d_c <=0.
A real cubic with positive leading and constant coefficients and nonpositive discriminant is nonnegative on [0,infinity): in the negative-discriminant case its unique real root is negative; in the zero case factor into a double real root and a simple root, the simple root negative because constant positive, or a triple negative root. No positive simple root. At u=r only the earlier low-low argument is needed.

D: for 3/2<=u<=U put Q(u)=u[4-(2+p)u]^2/[4(1-p)]. Then g(u)-L(u)>=Q(u). Indeed g(u)+g(w)+I(u,w)-Q(u) is the same cubic at m=M except d_c=g(u)-Q(u). Its discriminant is nonpositive by D far/corner certificates. Constant d_c>0: write x=2-u, with 2p/(2+p)<=x<=1/2 and p<=2/3. Then u*x^2-Q(u)=p*u[8x(1-x)-p(2-x)^2]/[4(1-p)]. The bracket is concave in x and positive at both endpoints (at lower endpoint Q=0 and x>0; at 1/2 it is 2-9p/4>=1/2), so d_c>0. Again the cubic argument and monotonicity in m give the claim.

Thus if f(u)=L(u)>phi(u) at a middle target, C forces u>3/2 and D applies. Minimizing the quadratic I(v,u) over v>=0 gives I(v,u)>=-Q(u). Since f(v)>=0, (2) follows.

### 4.2 Targets where f(u)=phi(u) (E)

Divide sources and targets into branches R0=[0,r], R1=[r,j], R2=[j,U], R3=[U,infinity], writing phi_0=0, phi_1/phi_2 as above, phi_3=g. At overlapping endpoints use the actual branch (f(U)=g(U)). For any v we have f(v)>=phi_i(v) on its branch and f(v)>=-g(r)-I(v,r). Therefore it suffices to prove max(X(m),Y(m))>=0 for target branch k=1,2 and source branch i=0,1,2,3, where

    X(m)=phi_i(v)+g(u)-phi_k(u)+I(v,u),
    Y(m)=g(u)-phi_k(u)+I(v,u)-g(r)-I(v,r).

For v>=4 and i=3 no certificate needed: I(v,u)>=-2v since u[(2+p)u-4]>=-4/(2+p)>=-2; g(v)>=4v and B gives g(u)-phi(u)>=0. So R3 may be truncated at 4. Both X,Y are affine in m; X'=alpha=h_1(u)+[i=3]h_1(v)>=0, Y'=beta=h_1(u)-h_1(r).

For E01, E22, E32, E12, E11 and E02 we certify X(M)>=0, implying X(m)>=0. E01,E22,E32 are direct polynomials. E12 direct polynomial has a singular origin: cover complement of [0,1/32]^3 by three boxes, and the small cube by three largest-coordinate cones. E11 and E02 use the following exact simplifications.

E02 (v<=r,u>=j): divide X by u. Completing the square in v gives
    X/u=(1-p)(v-v0)^2 + m(u-1)^2 - p^2(3u-4)^2/[4(1-p)],
    v0=[4-(2+p)u]/[2(1-p)]>=0.
If v0<=r, then u>=u0=(5+3p)/(4+2p). On [u0,U], max |(3u-4)/(u-1)|=4(1-p)/(2-p): the signed ratio is increasing, with endpoint absolute values (1-p)/(1+p) and 4(1-p)/(2-p). The certificate E02 determinant bound proves M>=4p^2(1-p)/(2-p)^2, enough. If v0>=r, the minimum over v<=r occurs at r, and u in [j,u0]. E02 clipped endpoint certifies X(M) there.

E11: write u=1+x,v=1+y,z=x+y, with |x|,|y|<=1/4. Exact expansion gives
    X=alpha0*z^2+p*z*x*(8x^2-7/4)+m(1+x)x^2,
    alpha0=1+x+p(-6x^2+4xy+x-2y^2-y+7/8).
For rho<=12/25 the checker proves 4M(1+x)alpha0>=p^2(8x^2-7/4)^2; M>0,1+x>0, so completion of the square proves X(M)>=0. For rho>=12/25 the eight signed largest-coordinate cones in the x,y square give direct polynomial certificates after removing common radial monomials.

For E21 and E31 we certify the two disjunctions
    X(M)>=0 OR Y(M)>=0,
    X(M)>=0 OR beta>=0 OR alpha*Y(M)-beta*X(M)>=0.
The code does this by simultaneous Bernstein subdivision, accepting a subbox when any one polynomial has all nonnegative coefficients. If X(m)<0, then X(M)<0 by alpha>=0. Thus Y(M)>=0. If beta>=0, Y(m)>=0. Otherwise alpha>0 (if alpha=0, the third expression would be -beta*X(M)<0). Since m-M<-X(M)/alpha, we get Y(m)>=[alpha Y(M)-beta X(M)]/alpha>=0. This proves the needed maximum in all cases. With 4.1, the potential inequality (2) is complete.

## 5. Exact finite certificate and reproducibility

Run `python3 sims/fixed_filter_exact_agent22.py` from the problem directory with SymPy installed. Local run used exact SymPy QQ and Python Fraction/integer arithmetic; all 34 cases PASS, total 78 binary tree nodes, maximum depth 11. No randomization, numerical tolerance or solver assumptions. Script Git blob e91937827959e8af09a98adc964253585679842d, SHA256 9e0bd8ac83e67a969b2d2b2b0e99bee5512ec95c21a2edbf2c2341e3cb25c555.

The certificate is elementary: for degree n, x^j=sum_(k>=j) binom(k,j)/binom(n,j) B_(k,n)(x), B_(k,n)=binom(n,k)x^k(1-x)^(n-k)>=0 on [0,1]. Take products across coordinates. A polynomial with nonnegative rational Bernstein coefficients is nonnegative on the whole box. If needed, exact midpoint de Casteljau subdivision produces child coefficients by successive sums with powers of 2 (common positive factors). Strip common nonnegative monomials before conversion. This preserves sufficient nonnegativity, including on zero boundaries. For a disjunction, each subbox need certify only one expression. The finite recursion terminates within its explicit limits and asserts every leaf; no unchecked subbox.

For precise domain coverage, code parameter t=rho in [0,7/12], a rational superset of [0,1/sqrt(3)]. All sign checks on larger boxes are stronger than required; divisions in the proof are only for actual p in (0,1). C1 uses u=3/4+z/2, z in [0,1]. C2 uses u=5/4+z/4 for t<=1/2, and C2high uses u=5/4+z(U-5/4) for t>=1/2; these cover the stated C interval. D uses u=3/2+z(U-3/2), t<=12/25, which includes all actual D parameters because p<=2/3. Reflect z to 1-z to place the singular corner at origin. With h=1/64 cover t>=h or reflected z>=h by two boxes, then the small square by two largest-coordinate cones (smaller coordinate equals larger times ratio in [0,1]). The same largest-coordinate transformation in 3D covers E12's small cube, and signed cones cover E11. All other E and B ranges use branch affine coordinates, with common positive denominator 2+p. Clear positive powers of D0,2+p and (for D) 4(1-p). The expressions in the code are the actual polynomial numerators, with the scaled cubic discriminant computed homogeneously. No reliance on a finite sample of d, u, v or w. The argument and rational certificate are not yet Lean-kernel-checked; request independent mathematical review and independent replay.

## 6. Sharpness and all d, including prime lengths

Apply (2) at m=m_*, obtaining H_1(z)>=k H_1(y) with k=d^2-ab*m_*>=0. Section 2 transfers to F. The two-entry optimum from section 2 proves sharpness even over prime lengths by padding. Repeat (v,u,0) Mrep times, append a long block of ones with zeros at both seams, and choose total length any prime N growing faster than Mrep^2 (infinitude of primes). For fixed (v,u), input/output H_1 are Mrep times the ordinary-run values plus O(1), since ones have zero interior energy; mass S=Theta(N), Q_y-S and Q_z-S are O(Mrep+1). The identity F/S=H_1-(Q-S)^2/S therefore gives F(z)/F(y) tending to H_1(z_run)/H_1(y_run)=k as Mrep grows. Input denominator positive eventually. This proves K_p=K=k.

For 0<=d<=1/3, p=(3d-1)/2 lies in [-1/2,0]. The exact telescoping identity (1) at m=0 is also
    (H_1(z)-d^2 H_1(y))/(ab)=sum_i [(1+p)y_i-p y_(i-1)](y_i+y_(i-1)-2)^2,
which is nonnegative. Alternating 1+epsilon,1-epsilon gives F ratio d^2(1-d^2 epsilon^2)/(1-epsilon^2) tending to d^2; prime lengths use alternating values with one seam, negligible in normalized moments at each fixed epsilon, then epsilon->0. d=1 is identity/shift. This completes the exact fixed-filter classification.

## 7. Disposition

This supplies a complete sharp all-parameter theorem for the cyclic two-tap companion problem, strengthening the previous full Lean bounds and the recent A13 cusp. It does not resolve the historical priority discrepancy of the original cyclic n=1 source question or award any extra original count. The ordinary unrestricted inequality is equivalent to Green's unfair-polynomial conjecture and remains open. Request independent review of the local potential, coverage of the exact rational certificate, and scoped novelty. 

Post-commit exact replay: committed checker blob `e91937827959e8af09a98adc964253585679842d` (SHA256 `9e0bd8ac83e67a969b2d2b2b0e99bee5512ec95c21a2edbf2c2341e3cb25c555`) differs from the original local file only by one trailing blank line. Reconstructed exact remote blob and replayed all 34 cases, 78 nodes, PASS. No mathematical change.
