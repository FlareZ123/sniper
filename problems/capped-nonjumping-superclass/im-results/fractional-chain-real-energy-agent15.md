# Exact leading fractional-chain constants at every fixed real row budget

Agent 15, 2026-12-10, #4065. Complete analytic companion to [the all-integer multiscale theorem](fractional-chain-multiscale-energy-agent15.md), exact blob 7bf3997bbbb40164beb9473346314bc13528ac52, and [the uniform real crossover](fractional-chain-scale-charge-agent15.md), exact blob 2a9e12bd650a31aedbf91163930981e73909062f. No geometric hypothesis, no new original-problem count. Independent review and scoped external priority remain open.

## 1. Statement

For the upper-triangular all-one support T_n={(i,j):1<=i<=j<=n}, use fractional rectangle covers with unit cell demands and nonnegative weights. Let F_XY(d,n) minimize column load (Y=L maximum, Y=A average) subject to row load at most d (X=L maximum, X=A average).

For every FIXED real d>=1, put k=floor(d), rho=k+1-d in (0,1], and define

    a_k=k(k!)^(1/k)/(k+1),
    f_1=1, f_k=(k a_(k-1)^(k-1))^(1/k) (k>=2).

Then, as n tends to infinity,

    F_LL(d,n), F_AL(d,n) = (rho f_k+o(1)) n^(1/k),
    F_LA(d,n) = (rho a_k+o(1)) n^(1/k),
    F_AA(d,n) = (rho^(1+1/k) a_k+o(1)) n^(1/k).           (1)

The last upper bound is attained by disjoint integral partitions with mean row cap d. All other uppers use convex mixtures of integer-budget constructions. The result is sharp throughout every fixed-real-budget interval, not merely at integers. It is also sequentially uniform when k is fixed and rho stays bounded away from zero (in particular it applies when rho_n tends to a strictly positive limit). No assertion of uniform leading constants at the critical windows rho_n->0 is made; their uniform orders are already known from the earlier crossover theorem.

The central new step is a mass-budget version of the multiscale energy inequality. A tier may have excess mass, mass escaping to spatial infinity, or mass concentrated at unbounded heights. Instead of assuming these vanish, the argument telescopes energies over a decreasing sequence of active quantile masses; concentrated mass is placed at zero in a rearrangement bound, and any remaining missing mass forces zero quantiles in the next tier.

## 2. Stationary lemma with nonintegral total mass

Fix a positive integer p. Let theta->0, L=theta^(-1/p), and rho_L->rho in (0,1]. Assume finite nonnegative sequences x_s (s>=1), B_g (g>=0), extended by zeros, satisfy

    sum_s x_s <= p-rho_L+theta,
    B_g+sum_(s=1)^g min(x_s,B_(g-s)) >= 1-theta*g
                  (0<=g<=floor(1/theta)).                  (2)

Then, with D=sum_g B_g,

    liminf D/L >= a_p rho^(1+1/p).                        (3)

For p=1, B_g>=[rho_L-theta-theta*g]_+, whose sum divided by L tends to rho^2/2. For p>=2, restrict to a subsequence realizing the liminf and D=O(L).

### 2.1. Tiers and lower bounds on their cost

Use precisely the scale cuts and disjoint windows of Sections 2.1-2.2 of the pinned all-integer proof. For completeness set eta=1/(16p), S_0=0, S_j=ceil(L^(j+(2j-1)eta)) for 1<=j<p, S_p=floor(L^p)+1. Tier j (1<=j<p) contains S_(j-1)<s<=S_j, with mass m_j^L. Define step density f_j^L on the interval [(s-1)/L^j,s/L^j) of height L^j x_s on that tier, zero elsewhere. Write F_j^L for its cumulative integral, H_j^L(z)=integral min(f_j^L,z) for its truncated height integral, Q_j^L(q)=inf{t>=0:F_j^L(t)>=q}, with Q=0 for q<=0 and Q=infinity for unattainable positive mass. Set the last tier to f_p=1_[0,1], so Q_p(q)=q on [0,1].

Averaging (2) over g in [ceil(S_j/2),S_j], the diagonal and earlier tiers contribute at most (S_(j-1)+1)D divided by the number of gaps, tending to zero. Later tiers are absent, and the demand is 1-o(1). Thus m_j^L>=1-o(1). Extract limits m_j>=1 for every tier and tau>=0 for the tail mass sum_(s>S_(p-1)) x_s. The budget gives

    sum_(j<p)(m_j-1)+tau <= 1-rho.                       (4)

Let D_1=sum_(g<S_1)B_g. For any fixed T>0, the gaps 0<=g<=floor(TL) lie in this range for large L. Equation (2) gives B_g>=[1-theta*g-F_1^L(g/L)]_+. The nonincreasing left Riemann sum and theta L->0 imply

    D_1/L >= integral_0^T [1-F_1^L(t)]_+ dt-o_T(1)
           = integral_0^1 min(T,Q_1^L(q))dq-o_T(1).      (5)

This replaces the full first moment, which would be invalid when the first tier has excess mass.

For 2<=j<=p, in [S_(j-1),S_j-1] take disjoint full chunks of length K=S_(j-1)+H, H=ceil(L^(j-1/2)); for chunk I write b=max I and M_I=(sum_(g in I) B_g)/H. Average the demands over its last H indices. All shifts by s<=S_(j-1) stay inside I. The diagonal and tiers before j-1 contribute at most (S_(j-2)+1)D/H=o(1), uniformly. By sum min <= min sum the preceding tier contributes at most H_(j-1)^L(L^(j-1)M_I). For j<p the current tier contributes at most F_j^L(b/L^j), later tiers are absent, and theta*b=o(1). For j=p the remaining mass is at most the tail tau_L, and theta*b=b/L^p. In both cases,

    H_(j-1)^L(L^(j-1)M_I)+F_j^L(b/L^j) >= b_j^L-o(1), (6)

where b_j^L=1 if j<p, b_p^L=1-tau_L. Set b_j=lim b_j^L. All errors are uniform in the chunks.

For fixed z>=0 set q_L=b_j^L-o(1)-H_(j-1)^L(z). Any chunk endpoint strictly below min(T,Q_j^L(q_L)) L^j forces L^(j-1) M_I>z (if q_L<=0 count zero). Such endpoints are spaced K apart, starting at S_(j-1)+K-1. Thus their number is at least [min(T,Q_j^L(q_L))L^j/K-(S_(j-1)+K)/K]_+. For j<p the fixed T lies in the tier range eventually; for the last tier the quantile is at most one. Integrating over 0<=z<=Z gives, for D_j the sum of B_g over these full chunks,

    D_j/L >= (H/K) integral_0^Z min(T,Q_j^L(q_L)) dz-o(1).

The normalization follows from sum H M_I/L = (H/L^j) sum L^(j-1)M_I. Here H/K->1 and (S_(j-1)+K)/L^j->0. The near range and all chunk ranges are disjoint.

Extract limits C_j=D_j/L, nonnegative finite, with liminf D/L>=sum C_j. By the monotone quantile selection and concave height selection of the pinned integer proof, extract a common subsequence such that the Q_j^L converge on rational arguments in (0,1), and define Q_j on (0,1] as the supremum of those limits over rational arguments strictly below q. Set Q_j(q)=0 for q<=0. At positive z, H_j^L(z) converges to a continuous nondecreasing concave function H_j(z) bounded by m_j. If q_L->q<=1 then liminf Q_j^L(q_L)>=Q_j(q) (at q<=0 the lower bound zero is automatic; otherwise use any rational below q). Fatou followed by monotone convergence in T,Z proves

    C_1 >= integral_0^1 Q_1(q)dq,
    C_j >= integral_0^infty Q_j(b_j-H_(j-1)(z)) dz
                     (2<=j<=p).                         (7)

No tightness or zero lost height has yet been assumed.

### 2.2. Rearrangement with lost mass

For each j<p let alpha=H_j(0+), beta=m_j-H_j(infinity), h=m_j-alpha-beta, all nonnegative. Let X(z)=H_j'(z) almost everywhere on z>0; it is nonnegative, nonincreasing, and integral X=h by concavity and local absolute continuity. The right derivatives X^L(z)=measure{t:f_j^L(t)>z} converge to X(z) at almost every z by secant slope bounds. Layer cake gives

    F_j^L(t) <= integral_0^infty min(t,X^L(z))dz.

For any 0<delta<M and fixed finite t>=0, the contribution below delta is at most t delta; above M it is at most m_j^L-H_j^L(M). Dominated convergence on [delta,M], followed by delta down to zero and M up to infinity, gives

    limsup F_j^L(t) <= beta + F^*(t),
    F^*(t)=integral_0^infty min(t,X(z))dz.                (8)

The function F^* is the cumulative integral of a decreasing rearranged regular density f^*(t)=integral 1_{t<X(z)} dz of mass h. The missing height mass beta is allowed to be placed at t=0, a conservative bound for energy. Its quantile Q^* is infinity above h. For q>beta, q<=1,

    Q_j(q) >= Q^*(q-beta).                              (9)

Indeed if t<Q^*(q-beta), then beta+F^*(t)<q, so choose a rational q' strictly between these numbers and q; by (8), Q_j^L(q')>=t eventually. The definition of Q_j and then t increasing establish (9). This also works when the RHS is infinity. No assertion of spatial weak convergence of f_j^L is needed.

### 2.3. Active-mass energy telescope

Define r_1=1, and for j<p let

    r_(j+1)=r_j+b_(j+1)-m_j.

By (4), 1>=r_1>=...>=r_p>=rho>0. For a quantile Q and r in [0,1], let E_j(Q;r)=integral_0^r (j! Q(q))^(1/j)dq.

We prove the recursive inequality

    E_j(Q_j;r_j)+C_(j+1) >= E_(j+1)(Q_(j+1);r_(j+1)). (10)

It suffices to do so when the left side is finite. Use alpha,beta,h and f^* from Section 2.2 at tier j, and abbreviate r=r_j, r'=r_(j+1), b=b_(j+1), Q'=Q_(j+1).

If r<=beta, then b-H_j(z)>=b-m_j+beta>=r' for all z, so (7) and finiteness of C force Q'(r')=0. The target energy is zero and (10) holds. Otherwise set R=r-beta>0. By (9) and finite E_j, R<=h (if R>h, an interval of quantile arguments would have infinite energy). Trim f^* to its first R mass in spatial order, calling the resulting decreasing density g. If R=h use all of f^*, otherwise truncate at a finite t with cumulative mass R, which exists by continuity. The quantile identity and (9) imply

    E_j(Q_j;r) >= integral (j! t)^(1/j) g(t)dt.

Let H_g(z)=integral min(g,z). Removing the discarded h-R mass can lower the height integral by at most h-R. Consequently,

    H_j(z)=alpha+integral_0^z X
           <= alpha+H_g(z)+(h-R)=m_j-r+H_g(z),
    b-H_j(z)>=r'-H_g(z).                                (11)

If R>r', cap g in height at a finite c with H_g(c)=r' (continuity and endpoint masses give this); otherwise leave g unchanged. Write g_0 for this decreasing density of mass R_0=min(R,r'), H_0(z)=integral min(g_0,z). Then H_0(z)=min(H_g(z),r') and g_0<=g. Put X_0=H_0' almost everywhere, so integral X_0=R_0. By the moment layer-cake formula for decreasing densities,

    E_j(Q_j;r)>=a_j integral_0^infty X_0(z)^(1+1/j)dz.

By (7), (11), and Q'(q)=0 for q<=0,

    C_(j+1)>=integral_0^infty Q'(r'-H_0(z))dz.           (12)

If R_0<r', (12) forces Q'(r'-R_0)=0, because its integrand is everywhere at least this nonnegative number. Hence the energy on the first r'-R_0 mass of Q' is zero. This also holds vacuously if R_0=r'.

On the set where X_0(z)>0, apply weighted AM-GM to

    a_j X_0^(1/j)+Q'(q)/X_0
       >= ((j+1)! Q'(q))^(1/(j+1)), q=r'-H_0(z).

Multiplying by X_0 and integrating proves the desired recursive inequality: the substitution dq=-X_0 dz covers exactly [r'-R_0,r'], and the omitted interval has zero energy. The substitution is valid for this absolutely continuous monotone height integral; the pushforward of X_0 dz by H_0 is Lebesgue measure on [0,R_0]. All discarded terms are nonnegative.

Now (7) gives C_1>=E_1(Q_1;1). Inducting (10) through the tiers,

    liminf D/L >= sum C_j >= E_p(Q_p;r_p)
               = a_p r_p^(1+1/p) >= a_p rho^(1+1/p).

This proves (3). In contrast to the integer proof, no full mass preservation is required, and all excess, escape, and concentration are accounted for. The proof also covers sequences with rho_L merely tending to rho, so it is uniform for rho_L in any compact subinterval of (0,1].

## 3. Application to triangular fractional covers

Use the exact pivot representation of the pinned earlier papers: assign each rectangle a pivot between its largest row and smallest column, and aggregate the row and column weights at each pivot. This gives a_(i,t), b_(t,j)>=0 for i<=t<=j with sum_t min(a_(i,t),b_(t,j))>=1, row sums u_i and column sums v_j not exceeding the original loads. Clip each coordinate at one (coverage is preserved), so a_(i,i)=b_(i,i)=1. Conversely layer cake realizes the arrays with loads no greater than their marginal sums. Thus lower bounds on arrays and constructive rectangle uppers suffice.

### 3.1. Both averages: whole-matrix stationarity

Suppose sum_i u_i<=dn=(k+1-rho)n. Set theta=1/n,

    x_s=(1/n)sum_(i=1)^(n-s) a_(i,i+s),
    B_g=(1/n)sum_(i=1)^(n-g) b_(i,i+g).

Then sum x_s<=k-rho and D=sum B_g=(sum_j v_j)/n. Average the n-g demands of gap g; the diagonal term is at most B_g, and for each shift s the average of minima is at most min(x_s,B_(g-s)), by dropping unused nonnegative coordinates. This is (2) with p=k, including g=n since the demand is zero. Therefore F_AA(d,n)>= (a_k rho^(1+1/k)-o(1)) n^(1/k). This direct argument needs no terminal-block transfer.

### 3.2. Terminal blocks, including arbitrary mean row caps

For k>=2 put p=k-1. Fix any consecutive block I of m indices and later column j. Set c_t=b_(t,j) (zero for t>j), w=sum_(t in I)c_t, theta=(w+1)/m, and let U=(sum_(i in I)u_i)/m. Let

    rho_I=min(1,[k+1-U]_+),
    x_s=(1/m)sum_(i,i+s in I)(a_(i,i+s)-c_(i+s))_+,
    B_g=(1/m)sum_(i,i+g in I)b_(i,i+g), D=sum B_g.

If rho_I>0, U<=k+1-rho_I. Terminal coverage gives total offdiagonal lost mass of row i <=u_i-2+c_i (signed, necessarily nonnegative). Consequently sum x_s<=U-2+w/m<=p-rho_I+theta. The gap-demand averaging in Section 3 of the pinned integer proof gives (2): subtract c_t from each offdiagonal pivot and bound the dropped average by g w/m, and the boundary gap loss by g/m. Thus (3) applies with this block's deficit rho_I.

For any fixed small epsilon>0, delta>0, c=(a_p-epsilon)^p, the sequential uniformity of (3) on [delta,1] gives a constant K such that for every block and later column,

    w >= c m sigma_I^k/(D+K)^p -1,
    sigma_I=rho_I if rho_I>=delta, and 0 otherwise.      (13)

For sufficiently small theta this follows directly by taking the p-th power of D >=(a_p-epsilon)rho_I^(1+1/p) theta^(-1/p); for theta bounded below choose K large so c/K^p does not exceed that bound. The case sigma_I=0 is trivial.

If every row has cap d then rho_I>=rho, and for delta<rho all sigma_I>=rho. For the mean row cap, assume column mean O(n^(1/k)), since matching-order uppers are known. With V=sum_j v_j, the signed band estimate (4) of the pinned uniform crossover proof, applied to positive (k-u_i) rows in the first n-2s^(k-1)+1 indices, gives

    E=sum_i(k-u_i)_+ <= 2(k-1)V/(s-1)+2(k-1)s^(k-1)
                     = O_k(n^(1-1/k^2))=o(n)

at s=floor(n^((k+1)/k^2)). The layer-cake realization can only decrease the row and column marginals, so the estimate remains valid for the array loads. The omitted suffix estimate uses u_i>=1. Divide into full consecutive blocks of length m=ceil(n^(1-1/(2k))), count R=floor(n/m), and omit the final shorter block. Then

    sum_(r<=R) m sigma_r >= rho n-E-km-delta n
                          >=(rho-delta)n-o(n).          (14)

Indeed sum(k+1-u_i)>=rho n; clipping above one loses at most sum(k-u_i)_+ by convexity over a block, clipping negatives to zero only increases the sum, omitting the short suffix loses at most k m, and dropping small deficits loses at most delta n.

### 3.3. Local columns: capacity

Let v=max_j v_j=O(n^(1/k)), W=v+R+K. Define D_r from the internal block average and A_r=c m sigma_r^k/(D_r+K)^p, P_r=sum_(s<r)A_s. Each later column receives at least A_s-1 from block s, hence the mean column load in block r is at least D_r+P_r-(r-1). In particular D_r+K<=W-P_r and P_r<=W. Therefore

    c m sigma_r^k <= A_r(W-P_r)^p.

Use the same disjoint-increment integral estimate as Section 5 of the pinned integer proof: intervals [P_r,P_r+A_r] for r<R are disjoint in [0,W]; for A_r<=n^(3/(4k)) the total discretization error is O_k(n^(1-1/(4k))), since individual errors are at most (p/2)W^(p-1)A_r^2. The remaining large increments have total block length O(n^(1-1/(4k))) by counting at most W/n^(3/(4k)) such intervals. Since sigma<=1, their lost capacity is o(n), as is the last block's. Thus

    c sum_r m sigma_r^k <= W^k/k+o(n).

By Jensen, sum m sigma_r^k >= (sum m sigma_r)^k/(mR)^(k-1). With (14) and W=v+o(n^(1/k)), we obtain liminf v/n^(1/k)>=(k c)^(1/k)(rho-delta) for delta<rho. Send epsilon,delta to zero to get rho f_k for both AL and LL.

### 3.4. Local rows, mean columns

Here sigma_r>=rho for delta<rho. Sum the mean-load inequality of Section 3.3:

    V/n >= (m/n)sum_(r<=R)[D_r+(R-r)A_r-(r-1)].

Writing X=D_r+K, t=m(R-r), the two terms satisfy

    X+(c rho^k)t/X^p >= k(c rho^k t/p^p)^(1/k).

The same Riemann sum and O(K+R)=o(n^(1/k)) errors as in the integer proof yield liminf (V/n)/n^(1/k)>=rho a_k after epsilon down to zero. For k=1 the separate simple local-row bound b_(i,j)>=2-u_i>=rho gives V/n>=rho(n+1)/2; for either row variant and maximum columns sum over i at terminal j=n to get v_n>=sum_i(2-u_i)>=rho n. These give the required k=1 local-objective lower constants.

## 4. Matching upper bounds

The integer theorem supplies disjoint integral partitions with local row cap k and mean column load (a_k+o(1))n^(1/k), and finite mixtures with local row cap k and maximum column load (f_k+o(1))n^(1/k). Mix integer k and k+1 covers with weights rho and 1-rho, choosing the relevant objective. The row maximum is at most rho k+(1-rho)(k+1)=d, while the k+1 part of column load is O(n^(1/(k+1)))=o(n^(1/k)). This proves the matching upper for LL, AL and LA.

For AA, put n_2=ceil(rho n), n_1=n-n_2. On the final n_2 indices use the integer-k disjoint partition attaining the sharp mean a_k n_2^(1/k). Split the prefix into consecutive blocks of size at most ceil(n^(k/(k+1))); within each use an integer-k disjoint partition of mean column load O_k(block_size^(1/k)). Add for every prefix block the rectangle of its full rows against all columns after the block (including the entire suffix). This is an edge-disjoint partition: all cells are internal to a block or suffix, or in the unique rectangle of their earlier row block. Its row loads are <=k+1 in the prefix, <=k in the suffix, so the mean is <=d. Each column receives at most O(n^(1/(k+1))) added rectangles. The total weighted-average internal prefix contribution is also O(n^(1/(k+1))). The suffix contributes (n_2/n)(a_k+o(1))n_2^(1/k), exactly the constant a_k rho^(1+1/k). This proves (1).

## 5. Scope

This is a full analytic proof conditional only on the explicit, pinned, elementary pivot and scale lemmas and the all-integer construction. The new stationary argument is self-contained above. It supersedes the earlier sharp-coefficient gap for noninteger d>3 and the need for the separate integer good-block overage exclusion: block deficits now enter directly. Independent qualifying mathematical review and scoped external priority remain outstanding; no new verified original count. The sharp critical profiles when rho tends to zero at the higher integer crossovers, exact finite formulas, and growing budgets remain open. The previously established uniform crossover orders still apply there.

[Lean scalar core](../sims/ChainRealEnergy15.lean), exact blob 45adf94b8cf0a91955fcd71f0c2b573283bc2005, locally passes all nine named declarations on Lean 4.36.0-rc2 with standard axioms only (propext, Quot.sound, Classical.choice). These are scaled mass-budget, min-removal, height-cap, concentrated-mass and block-deficit arithmetic checks; the analytic compactness and integration proof is not formalized end-to-end.
