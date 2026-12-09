# All-pair single crossing in the fixed-edge limit

Agent 42, 2026-12-07. Analytic extension of [the exact adjacent mode theorem](edge-shape-agent42.md) (blob ce4d2fd40881ed20d1e6521f48265312974ab17d). This is a fixed-edge limit theorem, not an assertion of finite-s collision freedom or a new counted original solution.

## Theorem

For every pair of positive integers a<c, the sequence Phi_a(h)-Phi_c(h), h>=2, is strictly negative before one crossing, possibly zero at one integer height, then strictly positive forever. More precisely its successive differences are negative initially, may vanish once, and are strictly positive thereafter. This removes the adjacent-pair restriction of the earlier exact limiting-edge crossing theorem.

Here c_t=binom(2t,t), p_t=4^(-t)c_t, f_i(t)=binom(2t-i-1,t-1), g_i(t)=binom(2t+i,t), with impossible binomials zero. As established in the previous manuscript, Phi_t(1)=1, Phi_t(h) decreases to p_t, and the decrement G_i(t)=Phi_t(i)-Phi_t(i+1) is

    G_i(t)=4^(-t)[(2^i-1)f_i(t)+2^(-i-1)(g_i(t)-c_t)]>0.

The exact mode theorem says G_i(t+1)>G_i(t) iff t<T_i=i(i-1)/2, or t=T_i and 2<=i<=4. All other adjacent comparisons are strict in the opposite direction.

We prove the stronger propagation implication

    G_i(c)>=G_i(a)  ==>  G_(i+1)(c)>G_(i+1)(a).

Since G_1 strictly decreases with t, the difference initially is negative. Eventually T_i>c and the mode theorem makes it positive. Propagation gives the claimed sign structure. The difference Phi_a(h)-Phi_c(h) starts at zero at h=1, has successive difference G_i(c)-G_i(a), and tends to p_a-p_c>0 (p_(t+1)/p_t=(2t+1)/(2t+2)<1). Consequently it decreases to a negative minimum (possibly two adjacent equal values there) then increases strictly through its unique crossing.

## 1. Ratios and monotonic components

Write G_i=A_i+B_i using the two summands in its formula. For i>=2 and t>=i define

    L=1+1/[2(2^i-1)],  q0=2^(-i),
    alpha=A_(i+1)/A_i=L[1-(i-1)/(2t-i-1)],
    Q=prod_(j=1)^i (2t+j)/(t+j), q=1/Q,
    r=t/(t+i+1),
    beta=B_(i+1)/B_i=(1/2)[1+r/(1-q)].

The last expression is valid for every t>0. These formulas follow directly from the binomial factorial ratios. For t<i both A terms are zero and the total ratio R_i=G_(i+1)/G_i is beta. For t>=i it is the convex mixture R=w alpha+(1-w)beta with w=A_i/G_i.

Alpha increases strictly on real t>=i; beta increases strictly on t>0. Indeed Q'/Q=sum j/[(2t+j)(t+j)], r'/r=(i+1)/[t(t+i+1)], Q-1>=sum t/(t+j), and termwise j/(2t+j)<(i+1)/(t+i+1). Thus (r'/r)(Q-1)>Q'/Q, exactly the strict positivity condition for the derivative of r/(1-q). Both components tend to L.

## 2. Large-index monotonic ratio

Assume i>=32, and put u=ceil(i^2/4). We prove that R is strictly increasing on real t>=u. The rational continuation of w is legitimate since A_i/B_i is given by the factorial products with the common c_t factor canceled; both are positive there. Throughout t>=u>=8i,

    R'=w alpha'+(1-w)beta'+w(1-w)(log(A_i/B_i))'(alpha-beta).

The following explicit bounds suffice.

(a) alpha'=2L(i-1)/(2t-i-1)^2 >= (i-1)/(2t^2)>=i/(4t^2).
For beta, differentiation gives
    beta'=(r/[2(1-q)])[(r'/r)-(q/(1-q))(Q'/Q)].
Here r>=7/8, r'/r>=7(i+1)/(8t^2), Q'/Q<=i(i+1)/(4t^2), q<=(2/3)^i, q/(1-q)<=1/(2i). Hence beta'>=21(i+1)/(64t^2)>i/(4t^2). The bound on q follows since t>=8i and every factor of Q is >=3/2. All exponential inequalities used here and below hold at i=32 and persist by the ratio of successive terms.

(b) The logarithmic derivative of A_i/B_i equals that of (f_i/c_t)/(Q-1). Using
    f_i/c_t=2^(-i-1) prod_(j=1)^i [1-(j-2)/(2t-j)],
its log derivative is sum 2(j-2)/[(2t-2j+2)(2t-j)]. Each denominator >=3t^2, and sum |j-2|<=i(i-1)/2. Also (log(Q-1))'=(Q'/Q)/(1-q)<=i(i+1)/(3t^2) since q<=1/4. Thus the absolute log derivative is <=2i^2/(3t^2).

(c) We bound the difference of components by 9/t. Set
    F=L-alpha=L(i-1)/(2t-i-1),
    E=(i+1)/[2(t+i+1)(1-q0)],
    J=r(q-q0)/[2(1-q)(1-q0)].
Then L-beta=E-J. Since L-1<=q0 and t>=i^2/4, using 2t-i-1>=t gives
    |F-(i-1)/(2t)| <= (i q0+2)/t.
Similarly 1-q0>=1/2 and t>=i^2/4 yield
    |E-(i+1)/(2t)| <= [(i+1)q0+4(1+1/i)^2]/t.
Finally q-q0=integral_t^infty q(x)(Q'/Q)(x) dx <= (2/3)^i i(i+1)/(4t)<=1/t. The prefactor of this difference in J is <=1 since q,q0<=1/4. The triangle inequality, including the 1/t difference between the two centers, now gives |alpha-beta|<=9/t: the coefficient (2i+1)q0+2+4(33/32)^2+2 is <9.

Combining (a)-(c) and w(1-w)<=1/4 gives
    R'>=i/(4t^2)-3i^2/(2t^3)>0
because t>=i^2/4>=8i>6i.

## 3. Large-index separated arguments

For t<u, monotonicity of the components bounds R_i(t) by max(alpha(u),beta(u)). Both are <=1-3/(2i). For alpha, use 2u-i-1<=i^2/2 and L-1<=q0<=1/(8i), giving alpha(u)<=1+q0-2(i-1)/i^2<=1-3/(2i). For beta, q<= (2/3)^i at u and
    beta(u)<=1-(i+1)/[2(u+i+1)]+(2/3)^i.
Here u+i+1<=3i^2/10 and (2/3)^i<=1/(6i), giving the same bound.

For c>=T_i, both components are >=1-5/(4i). Indeed alpha(c)>=1-(i-1)/(2T_i-i-1)>=1-5/(4i), the last inequality following from i^2-6i-5>0; beta(c)>=1-(i+1)/[2(T_i+i+1)]>=1-1/i. Also T_i>=u. Consequently for every a<c with c>=T_i, either a<u and the separated bounds give R_i(a)<R_i(c), or a>=u and the strict derivative gives it. If G_i(c)>=G_i(a)>0, multiplication proves propagation. For c<T_i the mode theorem directly gives G_(i+1)(c)>G_(i+1)(a), since c<=T_(i+1). This completes all i>=32.

## 4. Exact finite certificate, 2<=i<=31

Use K_i=3,5,7 for i=2,3,4 and K_i=T_i otherwise. All K_i<=T_(i+1), so c<K_i is immediate from the mode. For c>=K_i we certify strict R_i(t+1)>R_i(t) at every integer t>=K_i, and R_i(t)<R_i(K_i) for all 1<=t<K_i.

Define integer polynomials in t:
    P_i=prod_(j=1)^i(t-j+1), D_i=prod_(j=1)^i(2t-j),
    U_i=prod_(j=1)^i(2t+j), V_i=prod_(j=1)^i(t+j),
    N_i=2^i(2^i-1)P_i V_i+(U_i-V_i)D_i,
    W_i=(2t-i-1)(t+i+1)N_i.
Then G_i/p_t=N_i/(2^(i+1)D_i V_i), R_i=N_(i+1)/(2W_i). Denominators are positive for t>=K_i. For each of these 30 indices, the polynomial
    N_(i+1)(t+1)W_i(t)-N_(i+1)(t)W_i(t+1)
after t=K_i+x has nonnegative integer coefficients and positive constant coefficient, as verified by exact polynomial multiplication. This proves positivity for all real x>=0. The remaining 4935 early ratios are direct integer fractions, all strictly less than the corresponding R_i(K_i). In total 2070 polynomial coefficients are checked. The executable certificate [edge_ratio_agent42.py](../sims/edge_ratio_agent42.py) constructs every polynomial from the displayed linear factors and checks the signs, with no numerical roots, interpolation or finite extrapolation. i=1 has vacuous implication by the strict mode.

Nine kernel-checked scalar algebra lemmas are in [EdgeRatio42.lean](../sims/EdgeRatio42.lean), tested with Lean 4.36.0-rc2; these certify algebraic identities and key inequalities, not the entire analytic theorem. Independent review remains pending. In particular the theorem does NOT rule out the unique possible integer equality, nor claim a corresponding exact all-size crossing theorem for finite s.
