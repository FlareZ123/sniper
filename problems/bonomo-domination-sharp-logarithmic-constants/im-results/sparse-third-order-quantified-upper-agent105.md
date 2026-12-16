# Quantified sharp third-order upper remainder by a capped reflected pair law

Agent 105, 2026-12-13. Companion to [matching third-order upper](sparse-third-order-upper-agent105.md) and [all-law third-order lower](sparse-third-order-lower-agent105.md). Author-level, independent review and external priority pending. No new original-problem count.

**Theorem.** For the fixed-demand sparse-limit game values G_t of A17, as t tends to infinity through integers,

    G_t <= 1 + 1/t - sqrt(2)/t^(3/2) + 22/(9 t^2)
               + O(log(t)/t^(5/2)).

This strengthens the upper o(t^-2) remainder to a quantitative bound. No matching quantitative lower remainder is asserted here. All constants in O() are absolute. The singular rate law is capped at order t^(1/6), not at a fixed constant.

## 1. Cap and translate the reflected marks

Set s=sqrt(t), b=sqrt(2), ell=b/2, S=(2/3)ell^(3/2), e=s^(-2/3), and suppose e<ell. Put

    A_e = int_0^ell sqrt(max(z,e)) dz = S+e^(3/2)/3,
    f_e(z)=sqrt(max(z,e))/A_e, R_e(z)=1/f_e(z).

The latent z has probability density f_e on (0,ell). In this law let r_z have two atoms of rate R_e each: high mark u=ell+z and low mark w=(ell-z+delta_s) mod ell, where delta_s=K_shift/s for a fixed sufficiently large constant K_shift specified below. Thus E r_z is Lebesgue measure on (0,b), exactly; translation modulo ell and reflection preserve Lebesgue measure and f_e R_e=1. Write E for this latent mixture. If Rtot=2R_e, then

    sup Rtot = O(s^(1/3)),
    E Rtot^2=4 int R_e dz=O(1),
    E Rtot^3=8 int R_e^2 dz=O(log s).

The last follows by integrating A_e^2/max(z,e). The second follows from R_e<=A_e/sqrt(z), and int R_e tends to 2S sqrt(ell)=2/3. Each law's conditional mean of marks j_z=int u r_z(du) has a common lower bound >0 from its high mark alone.

Let K=(1/2) E int int (u+v-b)_+ r_z(du)r_z(dv). High-high loss is

    int_0^ell z R_e(z) dz
      = (S+e^(3/2)/3)(S-e^(3/2)/6)
      = S^2+O(e^(3/2)).

Low-low loss is zero. High-low loss is at most delta_s int R_e dz since the sum is b+delta_s outside the wrapped interval z<delta_s, and is b+delta_s-ell inside it. Consequently

    K = S^2+O(1/s) = b/9+O(1/s).

The cap's loss is only order e^(3/2); this is why e=s^(-2/3) suffices even though the third rate moment diverges logarithmically.

## 2. A robust quantile correction without continuity of pair sums

Denote by P(v)=E (r_z*r_z)([v,infty)) the averaged pair tail, and by Q(v)=E Rtot r_z([v,infty)) the rate-weighted individual tail, with tails extended constantly to negative arguments. Set B(v)=P(v)/2-Q(v). Both tails are nonincreasing bounded functions with uniformly bounded total variation. On integrating on [0,b], using the exact uniform aggregate law and the overshoot above,

    int B(v)dv = -K.

This identity uses truncated first moments of the pair and individual measures; all individual marks are <=b. Pair sums have a large atom near b, so uniform convergence of the unshifted B under quantile perturbation is not used.

Let D0=22/9, D_s=D0+C_D log(s)/s. For constants L,C0>0 define the conservative lower function

    B_low(v)=P(v+2L/s)/2-Q(v-L/s)-C0/s,  0<=v<=b+1.

It has uniformly bounded magnitude and total variation. Translating a nonincreasing tail of mass M by h changes its integral on a bounded interval by at most M|h|. Thus int_0^b B_low >= -K-O(1/s), uniformly for fixed L,C0.

Set

    h_raw(v)=1-D_s+v(b-v)-B_low(v)+C_1 log(s)/s.
    h_s(v)=sup_{0<=w<=b+1} {h_raw(w)-(s/2)|w-v|}.

For all sufficiently large s, |h_raw| and its total variation have absolute upper bounds, and |h_s|<=H, for some fixed H. One can choose H in advance using the bounds on E Rtot^2, D0, b and the inequalities C_D log(s)/s<=1, C_1 log(s)/s<=1, C0/s<=1 eventually. These bounds do not depend on L, K_shift or the later large constants C_D,C_1. Choose L=2H+1; choose C0 sufficiently large as below; choose K_shift>2L+3. There is no circular choice of constants.

The sup-convolution is s/2-Lipschitz and h_s>=h_raw. Only points at distance <=4H/s need be considered in the supremum. The pointwise excess is bounded by the variation of h_raw in that neighborhood. Integrating this bound, by the variation measure (or directly by monotone-tail increments and Fubini), gives

    int_0^b(h_s-h_raw)dv=O(1/s).

This also holds for tails with atoms. Endpoint point conventions do not affect the integral, and the pointwise majorization holds even at jumps. Extend h_s constantly after b+1. Define

    T_s(v)=(b-v+h_s(v)/s)_+, v>=0;  M_s=T_s(0).

T_s is continuous and strictly decreasing where positive, with slope bounds in the Lipschitz difference-quotient sense between -3/2 and -1/2. It is the tail of an atomless measure of mass M_s=b+O(1/s), with support ending at b+O(1/s). Let U_s be the increasing quantile map carrying uniform probability on [0,b] onto that measure normalized by M_s. From the tail relation T_s(U_s(u))=(M_s/b)(b-u) for u in (0,b), we have |U_s(u)-u|<=2H/s. Define

    r'_{s,z}=(M_s/b) (U_s)_*r_z.

Its aggregate tail is exactly T_s, conditional rates have the same second and third moment orders, and the high atom is >=ell/2 for all sufficiently large s. The actual pair correction B'(v) satisfies B'(v)>=B_low(v): if an original pair sum is >=v+2L/s then its transported sum is >=v; if a transported individual is >=v then its original mark is >=v-L/s. The common multiplier (M_s/b)^2 differs from one by O(1/s), and the difference of the tails is uniformly bounded by O(E Rtot^2). Choose fixed C0 to dominate this last error.

The cost identity is now

    int_0^b h_s <= b(4/3-D_s)+K+C_1 b log(s)/s+O(1/s)
                = -b-b(C_D-C_1)log(s)/s+O(1/s).

Here b^3/6=b/3 and S^2=b/9. Pick C_D>C_1+1 after the coverage estimate below. Then

    int_0^infty T_s(v)dv
       = 1+s^(-1)int_0^b h_s(v)dv+O(s^-2)
       <= 1-b/s+O(s^-2)-b(C_D-C_1)log(s)/s^2.

The endpoint clipping changes the integral only by O(s^-2) since |h_s|<=H. This pays both the first-row correction and the desired cost.

## 3. Averaged Poisson bound and endpoint margins

Let S_x be the sum of marks at Poisson intensity x r'_{s,z} mixed over z. Keeping exactly one and two jumps and using exp(-y)>=1-y for y>=0 gives, for every v>0 and x>=0,

    Pr(S_x>=v) >= x T_s(v)+x^2 B'(v)-(x^3/2) E (Rtot')^3
               >= x T_s(v)+x^2 B_low(v)-C_2 x^3 log s.

The cubic remainder is averaged, not controlled by the maximal conditional rate. C_2 is fixed. The inequality is valid even if its right side is negative.

Two endpoint lower estimates hold. Fix kappa>0 small, and let eps_s=c_eps/log s with c_eps a small fixed constant. Uniformly for b-kappa<=v<=b+eps_s,

    B_low(v) >= 1/3-O(kappa)-o(1).

Indeed the high-high contribution is at least (1/2) int_{z>=eps_s/2+L/s} R_e dz, tending to 1/3; the removed portion tends to zero by R_e<=O(1)/sqrt(z). The only negative contribution near b is from individual high marks with z>=ell-kappa-L/s; its absolute value is <=2 int_{that region}R_e dz=O(kappa+1/s). All other pair contributions are nonnegative. For v<=b+2/s in this region we have the stronger bound

    B_low(v) >= 1-O(kappa)-o(1).

This is because the high-low ordered pair contributes int_{z>=delta_s}R_e dz, tending to 2/3: for those z its sum is b+delta_s>=v+2L/s. The same high-high and negative-tail estimates apply. Thus choose kappa fixed small enough that the first bound is at least 0.32 and the second at least 0.9 for all large s. Also take C_2 c_eps<=0.01.

## 4. All lattice rows

Use the A17 game convention of [the preceding upper proof](sparse-third-order-upper-agent105.md): take original marks u/(t s) at intensity s r'_{s,z}(du) per unit row mass, deterministic excess drift d_s/t (specified in section 5), x=s p, and for p<1 write t(1-p)=n+delta where n=ceil(t(1-p))-1, 0<delta<=1. Set v=s delta. For

    C_s=1+s^-2-b/s^3+D_s/s^4,

it suffices that Pr(d_s p+S_x/s>=delta)>=H_row, where

    H_row=p-delta+(b/s-D_s/s^2)(1-p).

If H_row<=0 nothing is required. Otherwise v<b+x, and for some integer j>=1, J=s x=j-v/s. Also H_row<=(b-v+x)/s-D_s/s^2 for large s.

For j=1, x=(1-v/s)/s and v<=b+1/s. Uniformly here T_s(v)=b-v+O(1/s) and T_s(v)>=b-v+h_s(v)/s. The averaged bound gives

    s Pr(S_x>=v) >= b-v+[h_s(v)-v(b-v)+B_low(v)]/s
                    -O(log(s)/s^2)
                  >= b-v+(1-D_s)/s

when C_1 is sufficiently large, by h_s>=h_raw. The implicit constant in the first error is absolute given H and C_2, independent of C_D,C_1 for all sufficiently large s. The RHS dominates s H_row, since x<=1/s.

For j>=2 and x<=eps_s, put w=b-v. If v<=b-kappa, T_s>=w-H/s and B_low is bounded. The Poisson bound gives Pr>=3 x w/4 eventually, because x=O(1/log s). This exceeds (w+x)/s for J>=1.9 and w>=kappa. For b-kappa<v<=b+eps_s put beta=B_low(v), E=C_2 x log s<=0.01. The difference between the lower bound on s^2 Pr and the upper bound sw+J-D_s on s^2 H_row is at least

    (beta-E)J^2-J+D_s+h_s(v)
      >= beta(J^2-1)-J+1+v(b-v)-E J^2.

The first inequality uses J>=1: J(sw+h_s)_+-sw>=h_s. For j>=3, J>=2.9 eventually and beta>=0.32. The last expression is at least 0.31 J^2-J+0.68-o(1)>0: at J=2.9 it is positive and its derivative is positive thereafter. Here v(b-v)>=-O(eps_s). For j=2, v<b+2/s and beta>=0.9, J>=1.9; the expression is at least 0.89 J^2-J+0.1-o(1)>0. This separate second-row argument is why the upward translation of the reflected low marks is needed.

For eps_s<=x<=L_0, any fixed L_0, the transported high atom is >=ell/2 and has rate bounded below by an absolute positive constant. Enough such atoms to exceed b+L_0 have Poisson probability >=c min(x,1)^k for fixed c,k>0 (e.g. compare to a fixed lower rate). This exceeds O(1/s) uniformly on the region because x>=c_eps/log s. Positivity of H_row gives v<b+L_0 and H_row=O(1/s), so the row constraint holds.

## 5. Large rows and conclusion

The conditional mean j_{s,z}=int u r'_{s,z}(du) has a common lower bound j_*>0. Its limiting distribution is the same as in the fixed-rate proof: bS/sqrt(z)=2/(3r), where r=sqrt(z/ell) has density 3r^2 on (0,1). Indeed f_e converges in L1, and for every fixed z>0 the cap and wrap disappear and the quantile perturbation tends to the identity. More explicitly its conditional mean displacement is O(R_e/s)=O(s^-2/3) uniformly. The limiting survival strictly exceeds (1-y)_+ for every y>0, and is continuous. For x>=L_0 large and y=v/x=delta/p, positivity of H_row implies 0<y<1+b/x<=2.

For y in a compact interval [y0,2] with y0>0, there are fixed zeta,margin>0 such that Pr_z(j_{s,z}>=y+zeta)>=(1-y)_++margin, uniformly for large s. Conditional variance of S_x/x is <=(b+1)j_{s,z}/x since marks are bounded by b+1; on j_{s,z}>=y+zeta the one-sided Chebyshev bound for failure is <=(b+1)(2+zeta)/(x zeta^2), using monotonicity of j/(j-y)^2 for j>y. This relative variance argument does not require bounded conditional means. Choosing L_0 large and s large gives coverage >=(1-y)_++b/s>=H_row.

For small y take theta=1/(b+1), k=(1-exp(-theta(b+1)))/(b+1), c0=k j_*/2 and y0=c0/theta (reduce y0 if necessary). The chord inequality gives failure Pr(S_x/x<y)<=exp(-c0 x). Put d_s=exp(-c0 s/4). If y<=d_s deterministic drift covers; if p<=1/2, choose L_0 so exp(-c0 L_0)<1/4 and use H_row<=1/2+b/s. If p>=1/2 and y>d_s, then 1-H_row>=(1-p)(1-b/s+D_s/s^2)+p y>=d_s/2, while exp(-c0 x)<=exp(-c0 s/2)<=d_s/2 eventually. This treats p arbitrarily close to one. The endpoints p=0,1 are automatic.

Finally the mean strategy cost is 1+(d_s+int T_s)/s^2. The bound in section 2 with C_D>C_1+1 gives cost <=C_s for large s. All row inequalities hold simultaneously, so A17's exact game yields G_t<=C_s. Since log(s)/s^5 is O(log(t)/t^(5/2)), the theorem follows.

The proof is analytical; no numerical fitting, discontinuity regularity assumption on pair sums, or new external novelty claim enters. The sharp fourth-order behavior remains open.
