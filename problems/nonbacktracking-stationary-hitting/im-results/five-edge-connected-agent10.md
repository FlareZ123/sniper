# All-order five-edge-connected heterogeneous bridge components at D=4

Agent 10, 2026-12-11. Author-level companion to Breen et al. Question 3; no additional original-solution count. This closes the whole five-edge-connected sublane of the heterogeneous D=4 frontier without enumerating any graph topology. It does not assert the stronger cap-slope conjecture.

## Theorem

Let H be a finite simple five-edge-connected component after deleting bridges of a graph of minimum degree at least four. Let q be its order, k the number of incident bridge stubs, b_v their multiplicities, d_v=deg_H(v)+b_v (so d_v>=5), and a_v=1/d_v, A=sum a_v. Let E(H,r) be the augmented Dirac entrance contribution of [A34's exact decomposition](min-four-components-agent34.md). With rho=16651/73260 and lambda=19147/73260, every nonroot entrance satisfies E(H,r)<=rho*q+lambda*(k-2), strictly for q>=9. Every actual root (including k=0) satisfies the same bound after subtracting 1-1/d_r. More precisely, define the normalized incidence shares below and D0=sum_{uv in H}(2/5-a_u-a_v)(x_uv^2+y_uv^2). Then

    E(H,r) <= (8/45)q+(139/1125)k+6/25-(919/6480)A-D0/10.     (1)

The sharp D=4 finite global bound Delta<=rho*n-2*lambda, and the sharp normalized density 4*rho=16651/18315, therefore extend to the union of all previously proved classes and the class of arbitrary five-edge-connected components (arbitrary heterogeneity, maximum degree, and bridge-port allocation). The hub/cap lower construction is unchanged.

## 1. Electrical pivot and normalized leverage

Use the analytic weighted two-forest identity proved in [A36](global-density-agent36.md) and the [A10 normalized method](normalized-leverage-agent10.md). Write R_e=1-a_u-a_v, c_e=1/R_e, w_e for weighted spanning-tree inclusion probability and j_e for the sum of squares of the two opposite-target incoming currents across e. Then

    E<=1-A+J,   J=sum j_e,   w_e^2/2<=j_e<=w_e^2,   sum w_e=q-1,
    3 sum R_e*j_e=sum R_e*w_e^2+2 F,
    F=E_T sum_{e in T} R_e/K_e.

Here K_e is the fundamental H-cut size. Five-edge connectivity gives K_e>=5, so multiplying the identity by 4/9, using F<=sum R_e*w_e/5 and adding sum (1-4R_e/3)j_e yields

    J <= sum_e (C_R*w_e^2+B_R*w_e),
    C_R=max(1-8R/9, 1/2-2R/9), B_R=8R/45.

Attach b_v artificial pendant leaves of conductance m_v=1/(1-a_v) at each v (their presence does not alter H effective resistances). Let S_v=sum_{uv in H}c_uv+b_v*m_v and m0_v=b_v*m_v/S_v, M0=sum m0_v. At an edge put a=a_u,b=a_v,x=c/S_u,y=c/S_v. Every incidence weight at v lies in [1/(1-a_v),1/(4/5-a_v)], so

    a*(4/5-a)/R <= x <= a/(1-b),
    b*(4/5-b)/R <= y <= b/(1-a).
    0<=m0_v<=b_v/d_v, M0<=k/5, x,y<=1/4.

The upper bound follows from S_u>=c+(d_u-1)m_u=c+d_u. Shorting all other vertices gives the Rayleigh floor ell=(x+y-2xy)/(1-xy), with w_e>=ell, ell<=2/5. Put loss=x+y-ell=xy*(2-x-y)/(1-xy). The convex chord on [ell,1] gives

    C_R*w^2+B_R*w <= C_R*ell^2+B_R*ell+(C_R*(1+ell)+B_R)*(w-ell).

For R>=3/5 the chord slope is at most M=19/25: use ell<=2/5 and maximize the resulting affine function of R on each side of 3/4. Since sum_e(x+y)=q-M0 and sum(w-ell)=M0-1+sum loss, we have

    J <= sum_e [B_R*(x+y)+C_R*ell^2+(M-B_R)*loss]+M*(M0-1).       (2)

## 2. New scalar inequality

On the entire real domain of the preceding incidence-share inequalities, for 0<a,b<=1/5,

    C_R*ell^2+(M-B_R)*loss-(8/45)*(a*y+b*x)
      <= [137/135-(2/5-a-b)/10]*(x^2+y^2).                         (3)

The constant 137/135 is sharp for this scalar relaxation: equality at a=b=x=y=1/5. The proof is exact, not numerical sampling. By symmetry assume a>=b and substitute z=5a,w=b/a; interpolate x,y between their respective endpoints with u,v in [0,1]. With Z=z(1+w), use the polynomials

    D=(5-Z)*(5-z)*(5-z*w)
    X=(5-z)*((1-u)*(4-z)*(5-z*w)+5*u*(5-Z))
    Y=w*(5-z*w)*((1-v)*(4-z*w)*(5-z)+5*v*(5-Z))
    T=X+Y; H=XY; B=25D^2-z^2 H; L=5DT-2zH.

Then x=zX/(5D), y=zY/(5D), ell=zL/B and loss=z^2 H(10D-zT)/(5DB). All denominators are positive for actual shares (D>0, B=25D^2(1-xy)>0). For each branch write C_R=Cnum/90, with Cnum=2(5+8Z) or 25+4Z. Multiply RHS minus LHS of (3) by 1350*25D^2B^2/z^2. The resulting integer polynomial is

    (1316+27Z)*(X^2+Y^2)*B^2
     -375*Cnum*D^2*L^2
     -30*(131+8Z)*H*(10D-zT)*D*B
     +240*(Y+wX)*D*B^2.

[The standalone exact verifier](../sims/nb_high_connectivity10.py) converts these sparse integer power-basis polynomials to tensor Bernstein coefficients of multidegree (23,15,4,4). The conversion is the binomial identity t^i=sum_{j=i}^n [binom(j,i)/binom(n,i)] binom(n,j)t^j(1-t)^(n-j), applied successively in four variables; clearing each coordinate's binomial denominators by its positive LCM gives scaled integers. All 9600 coefficients of each polynomial are nonnegative, one zero in the first branch and no zeros in the second. Scale 1447087439397600 in both; minimum second-branch scaled coefficient 3822926508764020324329062400000. Every Bernstein basis factor is nonnegative on the unit box; thus (3) holds for each branch separately, even on the relaxed full box. The clearing identity is checked in Lean.

## 3. Moment cancellation and all large parameter ranges

For slot weights t_i in [m,M_v] with sum S, (t_i-m)(M_v-t_i)>=0 implies sum t_i^2 <= (m+M_v)S-d_v*m*M_v. Completing the square gives sum(t_i/S)^2 <= (m+M_v)^2/(4d_v*m*M_v). Here the ratio M_v/m<=4/3, hence sum_e(x^2+y^2)<=49A/48 (we may discard artificial slots). Also sum_e(a*x+b*y)=A-sum a_v*m0_v. Insert (3) into (2); the terms a*y+b*x cancel with the off-diagonal terms from B_R=(8/45)(1-a-b). Consequently

    E <= 1-A+(8/45)*(q-M0-A+sum a_v*m0_v)
           +(137/135)*sum(x^2+y^2)+M*(M0-1)-D0/10.

The bound sum a_v*m0_v<=M0/5 and M0<=k/5 give (1).

For q<=8 use the prior A34 exact bounded-component theorem. For q>=9, k=1 or 2, the degree-sum bound sum d_v<=q(q-1)+k and Cauchy imply A>=q^2/[q(q-1)+k]>=1. Dropping D0, the positive dual gaps at (q,k)=(10,1),(9,2) are 790853/65934000 and 6612341/65934000 respectively. For q>=9,k>=3 even dropping A,D0 gives a gap of at least 88157/915750, its value at (9,3). These statements extend monotonically since rho>8/45 and lambda>139/1125. For actual roots subtract at least 4/5; the gap at (9,0) after dropping A,D0 is 176873/366300, and monotonicity covers every root.

## 4. The last (q,k)=(9,1) nonroot case

There is precisely one vertex with a stub. Its original degree is at most nine; all other original degrees are at most eight. Every d_v>=5. At any vertex without a stub all neighbor reciprocals are at least 1/9, so its slot-weight ratio is at most

    (1-a_v-1/9)/(4/5-a_v) <= 31/27.

(The ratio increases with a_v<=1/5.) The normalized second moment is therefore at most (841/837)*a_v, by the same square bound. Its reserve in the inequality for E above is at least

    [1+8/45-(137/135)*(841/837)]*a_v + (1/10)*(1/5-a_v)*a_v
      = (17866/112995)*a_v+(1/10)*(1/5-a_v)*a_v.

Indeed D0>=sum_v(1/5-a_v)sum_{e at v} x_{v,e}^2, and for a vertex without stubs the inner sum is >=a_v by Cauchy. The displayed concave quadratic is at least its smaller endpoint value on [1/8,1/5], namely 1497077/72316800. At the single stub vertex retain the universal reserve (919/6480)*a_v>=919/(6480*9), discarding its nonnegative D0 share. Thus

    E <= (8/45)*9+139/1125+6/25-8*(1497077/72316800)-919/(6480*9)
      = 9*rho-lambda-18727691/9197793000.

This strictly closes the last case, with no graph census.

## Reproduction and limits

Run python3 sims/nb_high_connectivity10.py and lean sims/NBHighConnectivity10.lean from the dossier directory. Python standard-library exact integers and fractions verify both entire-box scalar certificates and all five corner gaps. Lean 4.36.0-rc2 accepted 15 named rational declarations, each depending only on propext, Classical.choice and Quot.sound. The electrical identities, Rayleigh/finite-vector arguments, graph bridges and Bernstein nonnegativity are analytic/executable rather than a full Lean formalization. Independent nonauthor review and scoped novelty assessment pending. The remaining four-edge-connected sublane has connectivity exactly four and q=9..100,k=1..7 (fewer cases by earlier results); the arbitrary lower-cut heterogeneous frontier also remains. The Q3 original status and count do not change.
