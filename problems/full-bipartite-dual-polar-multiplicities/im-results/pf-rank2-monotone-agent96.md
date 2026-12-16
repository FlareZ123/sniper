# Strict coordinatewise monotonicity of the continuous rank-two PF phase

Agent96, 7 December 2026. Author-level analytic/computational companion to Problem 7.13; independent review and external priority pending. The original source asks D>=3 and this is a rank-two companion, not another original count.

## Theorem

For real q>=2 and v=E-1>=1, consider the reciprocal rank-two multiplicity sequence (1,a,b,a,1), a=v(q+1), b=q(v^2+v+2)-v. In the finite PF region (q-1)v^2<4v+8, the exact continuous first-failure phase threshold T(q,v) from [the rank-two classification](pf-rank2-phase-agent96.md) (blob 7313e8d4fd806c5d44d1b079758ea224362802ad) is real analytic and strictly increasing in each coordinate, with strictly positive partial derivatives. Therefore maximal PF order R=floor(T)-2 is coordinatewise nondecreasing (also after crossing to PF-infinity), and all nontrivial continuous PF_r boundaries are analytic strictly decreasing curves. All transitions include equality and are unit jumps on a coordinate line. This proof does not infer general PF order from stochastic/MLR order.

For a fixed v with q_* = 1+4/v+8/v^2>2, the q-threshold q_r of PF_r is unique for all sufficiently large r. Put x_* = [v(q_*+1)/4]^2 and K_* = sqrt(x_*/(x_*-1)). Then, as r tends to infinity,
    q_*-q_r = 4 pi^2 (x_*-1)/[(v+2)(r+2-K_*)^2] + O(r^-4).
For fixed 2<=q<13, the analogous v-boundary is v_*=(2+2 sqrt(2q-1))/(q-1). With x_*=[v_*(q+1)/4]^2 and the same K_*,
    v_*-v_r = 8 pi^2 (x_*-1)/[(q-1)((q-1)v_*-2)(r+2-K_*)^2] + O(r^-4).
The constants here may depend on the fixed other coordinate. If a level is already attained at the domain edge, its threshold is that edge rather than a strict interior phase crossing.

## 1. Algebraic parameter coordinates

Write
    S=(b+2)/4, P=a^2/16, d=sqrt(S^2-4P),
    x=(S+d)/2, y=(S-d)/2.
For all q>=2,v>=1, b>=7 and a>=3, b+2-2a=(q-2)(v^2-v+2)+2(v-5/4)^2+23/8>0. Hence d>0, x,y>0, and x>15/8>9/5: indeed (b+2)^2-4a^2 >= (23/8)*15>36 and b+2>=9. In the finite region x>1>y>0; put s=arcosh(sqrt x), theta=arccos(sqrt y). The previous phase theorem gives
    p(t)=t theta-arctan(K(t)tan theta), K(t)=tanh(ts)/tanh(s),
    p(T)=pi, p strictly increasing for t>1.
The second edge minor h_2=a^2-b=v^2(q^2+q+1)-(q-1)v-2q >= (q-1)^2+1>0, using v^2>=v>=1. Since T>3 and the first integer t>T is strictly negative in the phase theorem, T>4.

For coordinate z=q or v, put L_q=q+1,L_v=v and
    c_q=v(v+2)/4, c_v=[q(v^2-2)-2]/4.
Differentiate x+y=S, xy=P, using L_z P_z=2P and L_z S_z=S+c_z:
    x_z=x(d+c_z)/(L_z d), y_z=y(d-c_z)/(L_z d).
Both derivatives are positive globally. To see d>|c_z|, direct expansion gives
    16(d^2-c_q^2)=(q+1)(v+2)[(q-2)(v^3+v+2)+(v-1)^3+(v-2)^2+3],
    16(d^2-c_v^2)=v(q-1)(2qv^2+5qv+4q+3v+4).
Thus x and y are strictly increasing in both coordinates even outside the finite region.

## 2. A uniform sufficient derivative inequality

At any t>=4, let u=tanh(ts). Since 1<=K(t)<=coth(s)=sqrt(x/(x-1))<3/2,
    p_theta=t-K/(cos(theta)^2+K^2 sin(theta)^2)>5/2.
Moreover K_s=t sech(ts)^2 coth(s)-u csch(s)^2, so
    p_s <= u tan(theta)/[(x-1)(1+u^2 x tan(theta)^2/(x-1))]
        <= 1/[2 sqrt(x(x-1))],
by W/(1+W^2)<=1/2 for W=u sqrt(x/(x-1))tan(theta)>0.
As s_z=x_z/[2 sqrt(x(x-1))]>0 and -theta_z=y_z/[2 sqrt(y(1-y))]>0, we obtain
    p_s s_z /(-theta_z) <=
      [(d+c_z)/(d-c_z)] sqrt((1-y)/y)/[2(x-1)].
It suffices to show the right-hand side is <5/2, or equivalently
    (1-y)(d+c_z)^2 <25 y(x-1)^2(d-c_z)^2.                 (1)
Then p_z<0 for every t>=4, in particular at T. Since p_t(T)>0 the implicit function theorem gives T_z=-p_z/p_t>0. All the claimed level/monotonicity conclusions now follow from the previous exact PF formula.

## 3. Complete integer certificate of (1)

The finite region lies in 2<=q<=13, 1<=v<=11/2, since q_*<=13 and v^2<4v+8 imply v<2+sqrt(12)<11/2. This is a compact rectangle proof, not sampling. Use recursive exact bisection into rectangles [q0,q1] x [v0,v1], discarding a rectangle if (q0-1)v0^2>=4v0+8: monotonicity of q_* ensures it contains no finite point.

For remaining rectangles use the globally proved monotonicity of x,y to enclose finite points by x>=xl, y>=yl, y<=yu<=1, where xl and yl are rigorous lower bounds from the lower corner and yu is the minimum of 1 and a rigorous upper bound at the upper corner. Set D=xl-yu and C=max(c_q(v1),c_v(q0,v1),c_v(q1,v1)). Indeed c_v increases with v and is affine in q. Then d>=D and c_z<=C, C>0. For 0<yl<1<xl and D>C, the increasing function (1+w)/(1-w) on -1<w<1 gives
    (d+c_z)/(d-c_z) <= (D+C)/(D-C).
Consequently the single strict rational test
    (1-yl)(D+C)^2 <25 yl(xl-1)^2(D-C)^2
proves (1) throughout the rectangle, including every finite edge point.

The supplied independent Python checker and Lean kernel arithmetic certificate implement the following exact integer arithmetic. M=2^16 and H=8 M^3. Write q=Q/M,v=V/M. Set
    Snum=Q(V^2+VM+2M^2)+2M^3-VM^2,
    Dnum=Snum^2-4V^2(Q+M)^2 M^2.
Then S=Snum/(4M^3), d=sqrt(Dnum)/(4M^3). For n=floor(sqrt Dnum), check n^2<=Dnum<(n+1)^2 exactly. Bounds for x and y at a corner have numerators Snum+n, Snum-n-1 and Snum-n, all over H, as needed above. D and C also have denominator H: the c_q numerator is 2MV(V+2M), the c_v numerator is 2(QV^2-2QM^2-2M^3). Multiply the strict test by H^5. There are no floating-point comparisons. In Lean negative c_v numerators are clipped to zero, which does not alter C as c_q>0.

Start at the entire rectangle, check exclusion then the strict test, otherwise bisect the longer side (q on ties), with a maximum depth of 13. All midpoints remain exact integers on the M mesh. The finite certificate visits 205 nodes, excludes 20 leaves, accepts 83 leaves, max depth 13; no unresolved leaves. [Python](../sims/pf_rank2_monotone96.py) reproduces these exact counts; [Lean](../sims/PFRank2Monotone96.lean) checks the entire recursive Boolean certificate by kernel decide, including root brackets, no custom axioms, native compiler axioms, or sorry. The analytic implication, algebra, and phase theorem dependency remain handwritten.

## 4. Sharp asymptotics of level curves

The identity
    (x-1)(1-y)=S-P-1=(q-1)[4v+8-(q-1)v^2]/16
implies y increases to 1 from below at either finite/infinite boundary. Holding the other coordinate fixed, denote its boundary coordinate by z_* and delta=z_*-z. Then 1-y=C_z delta+O(delta^2) with
    C_q=(v+2)/(4(x_*-1)),
    C_v=(q-1)((q-1)v_*-2)/(8(x_*-1)).
Both constants are strictly positive. Since 1-y=sin^2(theta), delta=theta^2/C_z+O(theta^4). The limiting s_* is positive and coth(s_*)=K_*. In the crossing equation T theta=pi+arctan(K(T)tan(theta)), K(T)=coth(s_*)+O(delta)+O(exp(-2 T s)) and T tends to infinity; theta=Theta(T^-1) because the arctangent lies in (0,pi/2). Therefore
    (T-K_*)theta=pi+O(theta^3),
    theta=pi/(T-K_*)+O(T^-4),
    delta=pi^2/[C_z(T-K_*)^2]+O(T^-4).
By the strict coordinate monotonicity and T->infinity, for every sufficiently large integer r there is exactly one interior level T=r+2. Substitution proves the two displayed asymptotic formulas. At equality the previous phase theorem supplies PF_r, so there is no ambiguity in the threshold direction.

## Scope

This resolves the continuous rank-two phase monotonicity question and its high-order threshold asymptotics, not the general all-rank positive-preserver question. The PF theorem dependency and the present derivative argument deserve independent review. P7.13's precise historical priority gate and verified original count are unchanged.
