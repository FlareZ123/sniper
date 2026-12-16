# Conditional optimal replies are predecessors, at every horizon

Agent36, 2 December 2026. **Complete mathematical companion candidate; independent review pending.** This is the stationary uniform-transition Markov permutation game, not the iid-continuous model. No additional original-problem count. The literal Lin thesis conjecture remains behind an inaccessible full-text gate.

## Results

Let distinct length-k patterns a,b be chosen in the uniform-transition overlap Markov game, k>=4. Start from a uniform edge, count the initial edge as time 0, and let T be the first edge index equal to either target. Define

    delta_t(a,b) = 2 Pr(b first | T=t)-1,
    V_k(t) = min_a max_(b!=a) delta_t(a,b).

1. **Every optimal reply b at every t>=1 is a predecessor of a:** the standardized suffix of b equals the standardized prefix of a. For each a and t>=1, there is a predecessor strictly better than every nonpredecessor. At t=0 all replies tie. The result is exact for every k>=4, not merely asymptotic or unconditional.
2. V_k(1)=1/(2k-1) for every k>=4.
3. For sufficiently large k, let r_k be the largest nonnegative integer r with r(r+3)+2<k-1. Uniformly in every integer t>=1,

    1/(2k-1) - O((4/k)^(r_k+1)/k)
      <= V_k(t)
      <= 1/(2k-1) + O(k^(-3/2) log(k) (4/k)^(k-2)).

In particular the conditional minimax winning probability equals 1/2+1/(4k-2) to every algebraic order in 1/k, uniformly over even arbitrarily late first-hit horizons. Moreover V_k(t)=1/(2k-1) exactly for 1<=t<=r_k+1 (when r_k+1<=k-2), giving a growing exact early-horizon range. All constants in these asymptotic statements are independent of t.

The [unconditional predecessor theorem](optimal-predecessors-and-minimax-agent36.md) and [all-horizon rotation theorem](conditional-rotation-agent36.md) do not by themselves imply these conclusions.

## 1. Notation and useful inequalities

In the overlap graph with m=k-1 and n=m! vertices, write a:u->v and b:x->y; Q is the stochastic vertex transition matrix. Delete the two distinct labeled edges and put K=Q-(e_u e_v^T+e_x e_y^T)/k. Write p_t=1^T K^t, a_t=p_t(u), b_t=p_t(x), D_t=b_t-a_t, s_t=a_t+b_t. All a_t,b_t>0; every component is nonincreasing with t. Then delta_t=D_t/s_t. From Section 1 of the conditional rotation proof,

    k D_t = sum_(d=0)^(t-1) [ a_(t-1-d) A_d + b_(t-1-d) B_d ],
    A_d=Q^d(v,u)-Q^d(v,x), B_d=Q^d(y,u)-Q^d(y,x).       (1)

Use its uniform weighted bounds with c=1 when v!=y, c=2 when v=y. Specifically M_d=C_(d+1)/k^d for 1<=d<=m, M=M_m, C=binom(m,2), rho=1-2/k. Here C_j are Catalan numbers. Absolute column differences are at most M_d for d<m, and at most M min(1,C rho^floor((d-m)/m)) for d>=m. For weights omega_r=omega_r(c) defined in that proof,

    1 <= p_(t-r)(z)/p_t(z) <= omega_r(c)      (0<=r<=t).

Set

    E_c(j,l) = sum_(d=l)^(m-1) M_d omega_(d+j)(c) + W_c(j),
    W_c(j) = sum_(d=m)^infty M min(1,C rho^floor((d-m)/m)) omega_(d+j)(c).

Here j=0,1 and l>=1. All W are rational geometric sums as given in the earlier proof, Section 2; increasing c increases these bounds. Recall omega_1(c)=k/(k-c), and omega_2(c)=1/(1-c/k-4/k^2). The explicit coarse upper bound valid k>=9 for W_c(j) is

    T(k,L0) = (M/L0) m (101/100)(3k+Ck/400)

if L_m(c)>=L0. We will also use the sharper O(M k^2 log k) estimate proved in Section 6 below.

### Good predecessor existence

There are exactly m distinct tails x among the k labeled predecessor edges into u. They are formed by inserting a first element at each of the m possible ranks relative to the standardized first m-1 elements of u. Indeed inserting the first element in a length-k edge has k ranks; after dropping the final element one adjacent pair of ranks collapses, and all m ranks occur.

For any fixed z and d<m, Q^d(z,x)>0 implies that the standardized suffix of z of length m-d equals the standardized prefix of x of length m-d. Among the m candidate tails x, at most d+1 satisfy this specified prefix: its first element has a prescribed rank among m-d elements, and the d dropped elements can increase that rank by at most d. In particular at most two tails satisfy Q(z,x)>0. Excluding x=u,v and the tails with Q(u,x)>0 or Q(v,x)>0 removes at most six tails. Thus for k>=8 there is a predecessor with x!=u,v and Q(u,x)=Q(v,x)=0. It is distinct from a. Call such a predecessor good.

## 2. Analytic comparison for k>=10

For nonloop a (v!=u) choose a good predecessor, so y=u, c=1, A_0=0, B_0=1 and A_1,B_1>=0. Induct on t that D_t>=0. In (1), a_s<=b_s for s<t; retain the d=0 term and discard other nonnegative terms. With P=E_1(0,2),

    k D_t >= (1-2P)b_(t-1) >= (1-2P)b_t.

Thus if 2P<1, induction holds and delta_t >= (1-2P)/(2k), since s_t<=2b_t. In contrast for any nonpredecessor y!=u both d=0 terms of (1) are nonpositive. Dividing by s_t and using omega_(d+1) shows delta_t<=E_2(1,1)/k. Therefore

    2(P+E_2(1,1))<1                                           (2)

suffices for a strict predecessor comparison at every t>=1.

For a loop v=u choose a good predecessor. Here A_d=B_d, A_0=1, A_1>=0, c=2. Equation (1) factors the sum a_s+b_s, and gives delta_t>=(1-E_2(0,2))/k, because s_(t-1)>=s_t. For a nonpredecessor y!=u, c=1, A_0<=1 and B_0<=0. If delta_t>0 then a_t<=s_t/2, so the d=0 contribution is at most omega_1(1)s_t/2. All other terms are bounded by E_1(1,1)s_t. Consequently it suffices that

    E_2(0,2)+E_1(1,1)+k/(2(k-1))<1.                          (3)

At k=10 the exact rational left sides of (2) and (3) are respectively <0.894 and <0.972. For k>=11 put s=2/k+5/[k(k-4)]. Since M_(d+1)/M_d<4/k, L_m(1)>=1-1/k-2s/k>=6/7 and L_m(2)>=1-2/k-2s/k>=3/4. Bound E_c(j,1) by s/L0+T(k,L0) and E_c(j,2) by 5/[k(k-4)L0]+T(k,L0), with the corresponding L0. All these terms and k/(2(k-1)) decrease for k>=11: for T use the Catalan ratio and polynomial bound from Section 2 of the conditional rotation proof. At k=11 the resulting left sides are <0.814 and <0.927. Exact checks are in the replay. This proves all k>=10.

## 3. Analytic comparison at k=9

Time t=1 is immediate for all k>=4: for nonloop a any predecessor with x distinct from u,v gives D_1=1/k, a_1=1-1/k, b_1=1, hence delta_1=1/(2k-1); every nonpredecessor has D_1<=0. There are m>=3 distinct predecessor tails and at most two exclusions. For a loop a any predecessor with x!=u gives a_1=1-2/k, b_1=1, hence delta_1=1/(k-1); a nonpredecessor has delta_1<=1/(2k-1). The upper bound on the best response at t=1 for nonloop a is 1/(2k-1) because the two deleted heads contribute either 0,1,2 losses at u or x, and at most one head equals u when v!=u. This also proves V_k(1).

For t>=2 and nonloop a, retain the favorable first overlap p=Q(v,u) in the good predecessor lower bound. For any generic predecessor x!=u,v, without any induction, (1) gives when D_t>=0,

    k D_t/b_t <= omega_1(1)+2 E_1(1,1),

using a_t<=b_t and bounding all d>=1 terms by their absolute values. If D_t<0 then a_t>b_t. Thus for every t>=0, a_t>=gamma b_t, where gamma=1-[omega_1(1)+2E_1(1,1)]/k>0. For the good predecessor, A_1=p and B_1>=0. Induction as in Section 2 yields k D_t>=L b_(t-1)>=L b_t, with L=1-2E_1(0,2)+gamma p. Consequently

    delta_t >= L/(2k-L).                                      (4)

For any nonpredecessor y!=u of nonloop a, the d=0 terms are nonpositive. If y!=v, c=1. In the first sum of (1) retain the upper bound A_1<=p, and use column-difference bounds thereafter. Set V=p omega_2(1)+E_1(1,2), H=E_1(1,1). Then

    k delta_t <= (a_t V+b_t H)/s_t
               = [(1-delta_t)V+(1+delta_t)H]/2,

hence delta_t<=(V+H)/(2k+V-H). If y=v, c=2, both positive d=1 bounds equal p; the bound is delta_t<=[p omega_2(2)+E_2(1,2)]/k. Since every entry of Q is an integer multiple of 1/k and at most 2/k, p belongs to {0,1/k,2/k}. At k=9 check these three exact rational cases: (4) exceeds both nonpredecessor bounds with minimum margin >0.00322.

For loop a, u is a monotone vertex, Q(u,u)=1/k (only the matching monotone labeled loop). For good predecessor x!=u, A_1=B_1=1/k. Thus for t>=2 the lower bound is [1+1/k-E_2(0,2)]/k. For a nonpredecessor the heads differ, c=1, and its d=0 coefficient A_0<=1 while B_0<=0. Therefore the same linear upper comparison uses V=omega_1(1)+omega_2(1)/k+E_1(1,2), H=E_1(1,1). At k=9 the lower bound exceeds (V+H)/(2k+V-H) by >0.01322. All rational denominators are positive, checked in the replay. This completes k>=9.

## 4. Finite overlap-matrix certificates for k=6,7,8

This avoids enumerating factorial-squared target pairs at k=8. For each initial a, every possible nonpredecessor is bounded simultaneously using exact short matrix data. We describe the general certificate with cutoff D, D=m at k=8. Suppose for d>=D the two-column difference bound is R_d and we have weights omega and tail W_c(j)=sum_(d>=D) R_d omega_(d+j). For d<D use actual matrix entries. Let U_c(z,u;j) be a certified upper sum of the positive parts Q^d(z,u)-Q^d(z,x), uniformly over x, weighted by omega_(d+1)(c), for 1<=d<=j. The simple bound uses Q^d(z,u) itself, while a sharper bound subtracts a rowwise minimum of Q^d(z,.) first. At j=D-1 also make a separate late-horizon U by adding W_c(1).

For every a:u->v consider all labeled predecessors with x!=u,v. Set L_0=1, and for each subsequent short d use the actual A_d,B_d for that candidate. For nonloop a put

    L_j = 1 + sum_(d=1)^j [
        gamma max(A_d,0) + max(B_d,0)
        - omega_d(1)(max(-A_d,0)+max(-B_d,0)) ],
    gamma = 1-[omega_1(1)+2(sum_(d=1)^(D-1) R_d omega_(d+1)(1)+W_1(1))]/k.

Here R_d is a uniform column-difference bound. As in Section 3, a_s>=gamma b_s for all s, independently of induction. If every prefix L_i>0 for i<=j, induction from (1) gives k D_(j+1)>=L_j b_j and delta_(j+1)>=L_j/(2k-L_j). For any later t>=D+1, the same statement holds with L_(D-1)-2W_1(0) if this is positive: all negative long terms are bounded by 2W_1(0)b_(t-1), so induction continues indefinitely. For loop a set

    L_j=1+sum_(d=1)^j [max(B_d,0)-omega_d(2)max(-B_d,0)].

Then (1) factors s_s and delta_(j+1)>=L_j/k when L_j>0. The late lower bound uses L_(D-1)-W_2(0).

For any nonpredecessor with y!=v, put V=U_1(v,u;j)+1_(v=u) omega_1(1), H=max_(z!=u) U_1(z,u;j). The d=0 bound is nonpositive except possibly A_0<=1 when v=u. Thus exactly as Section 3 its conditional delta at t=j+1 is at most (V+H)/(2k+V-H). For y=v (possible only if a is a nonloop), its delta is at most U_2(v,u;j)/k, since both heads coincide. For later t use the late U sums including W. Compare the maximum valid predecessor lower bound to both upper bounds by strict cross multiplication. A witness may change with j, but every selected witness has all earlier lower prefixes positive; the late witness has all finite prefixes and its infinite-tail lower bound positive. All these are sufficient, not heuristic comparisons.

At k=8 compute integer matrices (kQ)^d exactly for d=0,...,m-1, and use the exact Catalan weights and coupling tails of the rotation proof. Entries fit int32 (their maximum is C_(d+1)). The proof works with only 5040-by-5040 vertex matrices and at most k candidates per initial a.

At k=6,7 improve the tail by a rigorous finite-matrix contraction. With S0=10^11, form P_0=S0 I, P_(d+1)=floor(P_d(kQ)/k) entrywise through D=20 at k=6 and D=12 at k=7. Every entry satisfies P_d<=S0 Q^d<=P_d+d by induction using column stochasticity. Define

    M'_d=(max P_d+d)/S0, l'_d=min P_d/S0, R_d=M'_d-l'_d.

Use M'_d in the union-bound survival estimate, replacing m by D: L_r=1-c/k-(2/k)sum_(j=1)^(r-1) M'_j; L=L_D, eta=2M'_D/(kL), lambda=1/(1-eta), omega_r=1/L_r for r<=D and lambda^(r-D)/L otherwise. The proof in the conditional rotation manuscript applies unchanged because the first D transitions have the indicated max bounds. The row and reverse-row total variation diameter of Q^D is <=tau=1-n l'_D: each row contains at least l'_D mass at each vertex, so the uniform common mass is n l'_D. Contract in D-step blocks. Factoring Q^D first and using its range R_D gives absolute column differences <=R_D tau^floor((d-D)/D) for d>=D. Thus

    W_c(j) = (R_D/L) sum_(i=0)^(D-1) lambda^(i+j) / (1-lambda^D tau).

Every L>0, 0<eta<1 and lambda^D tau<1 is checked exactly. For U use upper bound (P_d[z,u]-min_x P_d[z,x]+d)/S0. For the actual A_d,B_d use lower endpoint (difference of relevant P_d entries minus d)/S0. If a lower endpoint is positive multiply by gamma (or 1 for B), otherwise multiply by omega to obtain a rigorous lower bound on the corresponding term; the piecewise expression is increasing in the entry difference. The integer replay rounds every lower term downward and upper term upward on scale 10^7; all weights are rational, no floating-point comparison is used, and the final cross products are checked to fit int64.

Complete replay includes all labeled initial permutations, not merely a sample:

| k | D | initial permutations | minimum certified late delta gap (rounded down) |
|---:|---:|---:|---:|
| 6 | 20 | 720 | 0.00188 |
| 7 | 12 | 5040 | 0.04220 |
| 8 | 7 | 40320 | 0.00873 |

All prefix comparisons through t=D and all late comparisons pass. Finite data plus the uniform tail cover every t, not only the listed powers.

## 5. Direct invariant-ratio certificates for k=4,5

For each distinct labeled pair (a,b), put W'=kK and P_t=(W')^t e_u, R_t=(W')^t e_x. Then b_t/a_t=(1^T R_t)/(1^T P_t). The map r->(r-1)/(r+1) strictly increases for positive r, so maximizing this ratio is equivalent to maximizing delta_t. Compute both nonnegative integer columns for every pair and t=1,...,T0. At each time and each initial permutation, the largest predecessor ratio strictly exceeds the largest nonpredecessor ratio.

To certify all t>=T0, bound the ratio componentwise. For a predecessor set ell=min_{i:P_T0[i]>0} R_T0[i]/P_T0[i], so R_T0>=ell P_T0 even at zero components. For nonpredecessor set h=max_{i:P_T0[i]>0} R_T0[i]/P_T0[i], verifying that R_T0[i]=0 wherever P_T0[i]=0. Then R_T0<=h P_T0. Both inequalities persist under nonnegative W' forever; sums give the same ratio bounds at every later horizon. The largest predecessor ell strictly exceeds every nonpredecessor h for each initial permutation. Exact fractions give:

| k | distinct labeled pairs | T0 | minimum strict cone ratio gap (rounded down) |
|---:|---:|---:|---:|
| 4 | 552 | 8 | 0.11257 |
| 5 | 14280 | 9 | 0.07817 |

Counts fit int64 even before summation (bounded by n k^T0). This completes the all-length all-horizon restriction.

[Exact replay](../sims/markov_conditional_predecessor_agent36.py) runs the analytic scalar checks and all finite cases, locally passed. The graph generator is shared with the earlier conditional rotation replay; all matrix/tail comparisons are independently new.

## 6. Uniform conditional minimax

### Lower bound and growing exact range

Let r=r_k, so r(r+3)+2<m. The good-predecessor counting argument of Section 1 extends: exclude u,v and, for each 1<=d<=r, the candidate tails with Q^d(u,x)>0 or Q^d(v,x)>0. At most 2+2 sum_(d=1)^r(d+1)=2+r(r+3) distinct tails are excluded. Choose one remaining tail, hence a predecessor b with x!=u,v and A_d,B_d>=0 for all 1<=d<=r.

Let P_r be an upper bound on the weighted tail for d>=r+1 with j=0, valid c=1,2:

    P_r = max_(c=1,2) E_c(0,r+1).

For sufficiently large k, r<m-1 and P_r=O((4/k)^(r+1)). Indeed the short sum is at most M_(r+1)/[L_m(c)(1-4/k)] by the Catalan ratio; M_(r+1)<=4(4/k)^(r+1) and L_m(c) is bounded away from 0. The long tail is at most T(k,L0)=O(k^4 M_m), negligible relative to (4/k)^(r+1) as r=Theta(sqrt(k)). For nonloop a, induction in (1) gives k D_t>=(1-2P_r)b_(t-1)>0 for t>=1; monotonicity of b_t implies

    delta_t >= (1-2P_r)/(2k-1+2P_r).

For loop a the same factorization as in Section 2 gives delta_t>=(1-P_r)/k, greater than the nonloop lower bound for sufficiently large k. Hence every initial a admits a response with the asserted lower bound on V_k(t). For t<=r+1 the negative tail is absent; the same proof with P_r=0 gives delta_t>=1/(2k-1) for a nonloop and >=1/k for a loop, in particular the desired exact lower bound on V_k(t).

### Upper bound

Use the explicit initial pattern a=(2,3,...,k-1,1,0) in zero-based notation. It is a nonloop. Both tail u and head v end in a descent, whereas the prefix of u of every length from 2 through m-1 is increasing. Therefore

    Q^d(u,u)=Q^d(v,u)=0 for 1<=d<=m-2.

By the predecessor theorem only y=u need be considered, and c=1. For t<=m-1, unroll p_t(u) using the killed-walk recurrence:

    a_t = 1-b_(t-1)/k.

Indeed the d=0 term comes only from b's head u, and every other term vanishes by the preceding overlap observation. Thus

    D_t-b_t/k = (1-1/k)b_t-1+b_(t-1)/k <=0,

as both b_t and b_(t-1) are <=1. Consequently delta_t<=1/(2k-1) at all these early horizons for every predecessor. This and the preceding lower bound prove the exact growing range. At t=m the unrolling has just one additional d=m-1 term, bounded by 2 M_(m-1)/k; now a_t>=1-b_(t-1)/k-2M_(m-1)/k. The same calculation gives k D_t/b_t<=1+2M_(m-1)/L_m(1).

At all t>=m+1, use (1), discard the nonpositive d=1,...,m-2 terms, and bound d=0 by b_(t-1). If D_t<0 the desired upper bound is automatic; otherwise a_t<=b_t. The late hazard bound gives b_(t-1)/b_t<=lambda, so

    k D_t/b_t <= lambda + 2 M_(m-1) omega_m(1)+2 W_1(1).

Put U=lambda-1+2M_(m-1)/L_m(1)+2W_1(1). This also bounds the error at t=m. Hence delta_t<=(1+U)/(2k-1-U) for all t>=m.

For the sharp asymptotic, Catalan asymptotics imply M_(m-1)=O(k^(-3/2)(4/k)^(k-2)), M_m=O(k^(-3/2)(4/k)^(k-1)). Also lambda-1=O(M_m/k). In the exact weighted tail formula take R least with C rho^R<=1. Since rho=1-2/k and C=O(k^2), R=O(k log k). Then lambda^(m(R+1)+1) is bounded (indeed tends to 1), and 1-lambda^m rho>=1/k for large k, since m(lambda-1) is superpolynomially small. Summing the first R blocks and then the geometric tail yields W_1(1)=O(M_m k^2 log k). Thus U=O(k^(-1/2) log k (4/k)^(k-2)). Transforming the bound for D_t/b_t into delta_t introduces a factor O(1/k), proving the stated uniform upper bound. Since r=Theta(sqrt(k)), the lower error is also smaller than every inverse polynomial. This proves all claims.

## Remaining work

The exact finite conditional predecessor restriction and minimax asymptotic are new companion results requiring independent review. This does not yet classify the exact minimax initial patterns or optimal inserted ranks for every k,t. The full thesis is still unavailable, so no additional verified-original count is requested.
