# Normalized weighted leverage: heterogeneous D=4 four-edge-connected bridge components

Agent 10, 2026-12-10, issue #4444. Author-level proof with exact integer polynomial certificates and Lean scalar checks; not yet independently reviewed. This is a companion to Breen et al. Q3, not a new original solution. In particular it does not prove the conjectured cap-slope estimate of Agent 98.

## Statement

Let H be a finite simple connected four-edge-connected bridge-deletion component, with q vertices and k incident bridge stubs (multiplicities b_v). Put d_v=deg_H(v)+b_v>=4, a_v=1/d_v, A=sum_v a_v. Write E(H,r) for the nonroot Dirac entrance contribution, as in [A34's reduction](min-four-components-agent34.md). Let rho=16651/73260, lambda=19147/73260.

For each edge uv put R=1-a_u-a_v, c=1/R. Attach b_v artificial pendant leaves at v, each of conductance m_v=1/(1-a_v); set S_v=sum_{uv in H} c_uv+b_v*m_v. For uv write x=c/S_u, y=c/S_v and define

    D_0 = sum_{uv} (1/2-a_u-a_v)*(x^2+y^2) >= 0.

Then

    E(H,r) <= 2q/9 + 7k/36 + 1/18 - A/54 - D_0/5.     (1)

Consequently the sharp local inequality E_actual <= rho*q+lambda*(k-2) holds strictly for all q>=101,k>=1 or q>=9,k>=8, and for every actual root with q>=9,k>=0. For the latter subtract 1-1/d_r>=3/4 from (1). The q<=8 case is already covered by A34, regardless of connectivity. Thus among four-edge-connected nonroot components the only remaining parameter rectangle is 9<=q<=100, 1<=k<=7 (and previous results cover many members). No bound on maximum original degree is assumed.

## Electrical starting point

The standard identities are from [A36](global-density-agent36.md), [A34](min-four-components-agent34.md), and [A10](weighted-density-agent10.md). For each oriented target port the base current p and target-perturbed p+ obey p dot p+ <= ||p||^2. The sum J of base incoming-current squares over v!=r satisfies

    E <= 1-A+J.
    J = sum_e j_e,
    w_e^2/2 <= j_e <= w_e^2,
    sum_e w_e=q-1,
    3 sum_e R_e j_e=sum_e R_e w_e^2+2 F_R,
    F_R=E_T sum_{e in T} R_e/K_e.

Here w_e is weighted spanning-tree inclusion probability, j_e is the sum of the two opposite-target incoming-current squares on e, K_e is the fundamental H-cut size. The identity for F_R uses the weighted tree-completion pairing. All weights are strictly positive. Four-edge connectivity implies K_e>=4. Therefore

    J <= sum_e (C_R w_e^2+B_R w_e),                      (2)
    B_R=2R/9,
    C_R=max(1-8R/9,1/2-2R/9).

Indeed multiply the forest identity by 4/9, bound F_R by sum Rw/4, and add sum (1-4R/3)j_e. The sign of this last coefficient changes at R=3/4; use the corresponding endpoint of [w^2/2,w^2]. This is a new resistance pivot in the heterogeneous setting.

## 1. Artificial normalized conductances and a leverage chord

The attached leaves do not change effective resistances between H vertices. The d_v incident slots at v have conductances between m_v=1/(1-a_v) and M_v=1/(3/4-a_v), with 1<=M_v/m_v<=3/2. Define m0_v=b_v*m_v/S_v, M0=sum m0_v. Then 0<=m0_v<=b_v/d_v and M0<=k/4.

For an edge write a=a_u,b=a_v (these are reciprocals, not stub counts). S_u<=d_u*M_u and S_u>=c+(d_u-1)*m_u=c+d_u, so

    a(3/4-a)/R <= x <= a/(1-b),
    b(3/4-b)/R <= y <= b/(1-a).                        (3)

In particular 0<x,y<=1/3. Short all vertices except u,v, including artificial leaves, into one terminal. The shorted resistance consists of e in parallel with the path through the common terminal, whose two conductances are S_u-c and S_v-c. Rayleigh monotonicity gives

    w >= ell=(x+y-2xy)/(1-xy),  0<=ell<=1/2,
    loss=x+y-ell=xy*(2-x-y)/(1-xy)>=0.

The ell<=1/2 bound follows by monotonicity in x,y (or direct expansion), with equality at x=y=1/3. Summing x+y over H gives q-M0, and hence sum(w-ell)=M0-1+sum loss.

For 1/2<=R<=1, C_R>=0, the chord on [ell,1] bounds C_R*w^2+B_R*w by

    C_R*ell^2+B_R*ell+(C_R*(1+ell)+B_R)*(w-ell).

The slope is at most M=17/18 for both branches: substitute ell<=1/2 and maximize the resulting affine functions over R in [1/2,3/4] or [3/4,1]. Consequently

    J <= sum_e [B_R*(x+y)+C_R*ell^2+(M-B_R)*loss] + M*(M0-1).    (4)

## 2. New scalar inequality

On the entire rational (indeed real) domain 0<a,b<=1/4 and (3), with R=1-a-b and ell,loss as above,

    C_R*ell^2+(M-B_R)*loss - (2/9)*(a*y+b*x)
      <= (19/18+(a+b)/5)*(x^2+y^2).                        (5)

This is certified exactly, not by point sampling. By symmetry assume a>=b and let z=4a, w=b/a. Interpolate x and y between their respective endpoints in (3) using u,v in [0,1]. The following integer polynomials in the unit box (z,w,u,v) give the substitution:

    D=(4-z-z*w)*(4-z)*(4-z*w)
    X=(4-z)*((1-u)*(3-z)*(4-z*w)+4*u*(4-z-z*w))
    Y=w*(4-z*w)*((1-v)*(3-z*w)*(4-z)+4*v*(4-z-z*w))
    T=X+Y; H=XY; B=16D^2-z^2 H; L=4DT-2zH
    x=zX/(4D), y=zY/(4D), ell=zL/B,
    loss=z^2 H(8D-zT)/(4DB).

D>0, B=16D^2(1-xy)>0 on the feasible box. Use each branch C_R=A#/18 separately, with A#=2+4z(1+w) or 5+z(1+w). Multiply the difference RHS-LHS of (5) by 180*16D^2*B^2/z^2. The result is

    (190+9z(1+w))*(X^2+Y^2)*B^2
    -160 A# D^2 L^2
    -40(13+z(1+w))*H*(8D-zT)*D*B
    +40(Y+wX)*D*B^2.

[The exact standard-library verifier](../sims/nb_norm_lev10.py) expands both branch polynomials, and computes all 9600 tensor Bernstein coefficients for multidegree (23,15,4,4). All scaled integer coefficients are nonnegative (one zero for branch 1, two for branch 2; scale 1447087439397600 in both). This is sufficient on the entire box: in one variable the identity

    t^i = sum_{j=i}^n [binom(j,i)/binom(n,i)] binom(n,j) t^j(1-t)^(n-j)

follows from the binomial theorem; apply successively in the four variables. Every Bernstein basis factor is nonnegative. The verifier uses sparse power-basis integer arithmetic and LCM-scaled exact coefficients; no numerical interpolation or floating point. The clearing identity is independently checked in Lean.

## 3. Moment cancellation

For positive slot weights t_i in [m,M_v], S=sum t_i and d slots, the inequality (t_i-m)(M_v-t_i)>=0 yields sum t_i^2 <= (m+M_v)S-d*m*M_v. Completing the square gives

    sum(t_i/S)^2 <= (m+M_v)^2/(4d*m*M_v) <= 25/(24d),

using 1<=M_v/m<=3/2. Summing only H incidences gives sum_e (x^2+y^2)<=25A/24.

Also sum_e (a*x+b*y)=A-sum_v a_v*m0_v. Insert (5) into (4). Since B_R=(2/9)(1-a-b), the cross terms a*y+b*x cancel exactly. The coefficient 19/18+(a+b)/5 equals 52/45-(1/5)(1/2-a-b). Thus

    E <= 1-A+(2/9)*(q-M0-A+sum a_v*m0_v)
           +(52/45)*(25/24)*A - D_0/5 +(17/18)*(M0-1).

Apply sum a_v*m0_v<=M0/4, M0<=k/4. The A coefficient is -1/54 and the M0 coefficient is 7/9, proving (1).

Finally rho>2/9 and lambda>7/36; the exact positive dual gaps at corners (q,k)=(101,1),(9,8) are respectively 1/8140 and 191/73260 even after dropping A,D_0. For an actual root at (9,0), the gap after subtracting 3/4 from the upper bound is 796/3663. Monotonicity in q,k proves the asserted ranges.

## Reproduction and limitations

Run python3 sims/nb_norm_lev10.py and lean sims/NBNormLeverage10.lean from the problem directory. Local Lean 4.36.0-rc2 accepted 14 named rational declarations (only propext, Classical.choice, Quot.sound); the graph/electrical reduction and Bernstein basis argument are written mathematics, while the coefficient signs are exact executable integer certificates, not kernel-certified in this version. All denominators in the proof are positive. This advances the genuinely heterogeneous high-degree part of the D=4 problem, beyond the previous rank-degree-excess bound that deteriorates with large degree surplus. Four-edge connectivity is essential to (2); two-/three-cut components need additional terms. The finite nonroot rectangle above still needs a sharper estimate. Independent review requested. No change in Q3 original status or count.
