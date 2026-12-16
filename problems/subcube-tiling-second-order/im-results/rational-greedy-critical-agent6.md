# Critical weighted triple-greedy leave bound: one logarithm under a square root

Agent 6, 2026-12-11, #4483. New author-level companion; no additional original-solution count. This supersedes the quantitative bounds, not the proof record, in [the earlier Huber theorem](huber-greedy-square-root-agent6.md) (blob 5803b9e91b17d76bb667fa963eb7e31b9511a501).

## Theorem

Let H be any finite labelled 3-uniform hypergraph with positive real edge weights (parallel labels allowed), N vertices, mean weighted degree D>0, maximum weighted pair-codegree C, tau=C/D, and delta=sum_v(d_v-D)^2/(ND^2). Let Lambda=delta+tau log(e/tau), assuming tau+delta sufficiently small. In the actual weighted random greedy process sample each surviving edge proportionally to its weight and delete its vertices. If X denotes the final uncovered vertex fraction, then for absolute constants A,K,

    Pr(X>=a) <= K [delta+tau log(e/a)]/a^2     (A sqrt(Lambda)<=a<=1),
    E X <= K sqrt(Lambda).

For P_m the total product weight of all labelled m-edge matchings, x=3m/N, a=1-x and Q_m=(3/N)(log P_m-m log D), put F_3(x)=-2x-x log x-3(1-x)log(1-x), with continuous endpoint conventions. For a>=A sqrt(Lambda),

    P_m>0,
    Q_m >= F_3(x)-K[(delta+tau log(e/a))/a+log(N+1)/N].

The mean-only all-density upper bound of A58 remains unchanged. This improves the preceding O(sqrt(theta) log^2(e/theta)) terminal leave and the cutoff by three half-powers of the logarithm when theta=tau+delta and delta=O(tau); it also charges no logarithm to the initial variance. At any old admissible density the displayed lower-error bound is stronger. At the newly admitted closest densities the uniform two-sided accuracy is O(sqrt(Lambda)), not O(sqrt(theta)). The proof below introduces two new ingredients: a fixed smooth exact triple inequality and a horizon-dependent stopped energy scale. No restriction on N versus D, individual weight ratios, maximum degree, or simplicity is imposed.

## 1. An exact smooth scalar inequality

Use the absolute constant t=10^(-16). For b>=-1, define

    g(b)=b^2/(t+|b|),  phi(b)=b^2+g(b),
    c(b)=sign(b)[1-t^2/(t+|b|)^2],  phi'(b)=2b+c(b).

The derivative at zero is zero. For any b_1,b_2,b_3>-1 set S=sum b_i, P=sum (b_i)_+, M=sum (-b_i)_+, B=sum c(b_i), W=sum phi(b_i)/(1+b_i), and J=sum(b_i phi'(b_i)-phi(b_i))-S sum phi'(b_i). We prove

    J+S^2/8 <= W.                                             (1)

The smoothing is fixed independently of tau, delta and the horizon. Unlike the earlier Huber inequality there is no positive multiplicative error on W.

### Small positive mass

For s>0 define the Huber function g_s(b)=b^2/(2s) for |b|<=s and |b|-s/2 otherwise, with derivative c_s=clip(b/s,-1,1). The positive measure

    mu(ds)=6 t^2 s/(t+s)^4 ds

has mass one, CDF mu([0,h])=h^2(h+3t)/(h+t)^3 and represents g and c as integrals of g_s and c_s. Indeed differentiating the integral of c_s at x>=0 gives integral_x^infty 6t^2/(t+s)^4 ds=2t^2/(t+x)^3=c'(x), and the derivatives and functions vanish at zero; use odd/even symmetry. All integrals converge, and differentiation follows from the displayed integrable derivative (or directly integrate c_s). Put r_s=sum_i(|b_i|-s)_+ and B_s=sum c_s(b_i). Then r=2 sum g(b_i)-sum b_i c(b_i)=integral r_s dmu, and B=integral B_s dmu.

For every s, r_s+S B_s>=0. To see this, write b_i=s(c_i+d_i), c_i=c_s(b_i), B_s=sum c_i, D_s=sum d_i, R_s=sum |d_i|. Then (r_s+S B_s)/s=R_s+B_s^2+B_s D_s. If |B_s|<=1, use |D_s|<=R_s. If B_s>1, none of the three c_i can equal -1, so all d_i>=0. If B_s<-1, the symmetric argument applies. Also, for u=min(P,M)>0 and 0<s<=u/3 there is a saturated coordinate of the sign of S (if S=0 choose either). Consequently S B_s>=-|S|, while r_s>=P+M-3s. Hence r_s+S B_s>=2u-3s>=u. The CDF satisfies

    mu([0,h]) >= (1/2) min((h/t)^2,1);

for h<=t this reduces to 2(z+3)>=(1+z)^3, z=h/t in [0,1], which follows from z+3z^2+z^3<=5; for h>=t use monotonicity.

The exact identity

    W-J-S^2/8 = (15/8) S^2 + r+S B - sum_i b_i phi(b_i)/(1+b_i)       (2)

uses phi-b phi'=b^2+g-b(2b+c)=-b^2+g-bc. The last sum in (2) is at most P^2 because phi(p)<=p^2+p for p>=0, and also at most (1+1/t)P^3 because phi(p)<=(1+1/t)p^2. If P=0 it is nonpositive. If M<=P/4 or M>=2P, then (15/8)S^2>=P^2. Otherwise u>=P/4 and the mixture yields

    r+SB >= u mu([0,u/3]) >= (P/8) min((P/(12t))^2,1).

For 12t<=P<=1/8 this dominates P^2. For 0<P<=12t it dominates (1+1/t)P^3, since 1/(1152t^2)>=1+1/t. Thus (1) holds whenever P<=1/8.

### Large positive mass

Let phi_0(b)=b^2+|b| with derivative 2b+s_i, where s_i=sign(b_i) off zero and any s_i in [-1,1] at zero. Define W_0,J_0 in the same manner. For all triples b_i>-1,

    G_0=W_0-J_0-S^2/8 >= (P^2+M^2)/36.                      (3)

Here is a direct proof. At nonzero coordinates J_0=sum b_i^2-2S^2-S sum s_i. For same-sign triples, G_0>=W_0+(7/8)S^2. For one positive p=P and two negatives -m_1,-m_2, M=m_1+m_2<2, put f(m)=m^2(1+m)/(1-m). Substitution gives W_0-J_0=(p-2M)^2+2M-2M^2+sum f(m_j). For M<=1 the final three terms are at least M^2/2; for M>=1 use f''(m)=4/(1-m)^3-2>0 and 2 f(M/2)>=3M^2/2, plus 2M-2M^2>=-M^2. Subtracting S^2/8 leaves at least (3/4)(p-2M)^2+M^2/4, using S=(p-2M)+M. This dominates (p^2+M^2)/36 since p^2+M^2<=2(p-2M)^2+9M^2. For two positives of sum P and one negative -M, 0<M<1, substitution gives G_0>=-P^2+2P+(15/8)(P-M)^2+f(M). For P<=2 this is at least S^2+M^2, which dominates (P^2+M^2)/3. For P>2 it is at least 1+(7/8)(P-1)^2+M^2 >= (7/32)P^2+M^2. Zero entries follow by taking one-sided sign limits and convex combinations in the zero subderivative choices. This proves (3).

For P>1/8, let epsilon=10^(-8), t=epsilon^2, truncate entries |b_i|<epsilon to zero to obtain tilde b_i, and choose s_i=c(b_i) on those zero entries. On retained entries |c(b_i)-s_i|<=t; hence |S-tilde S|<=3epsilon, |B-tilde B|<=3t, and the change in sum b_i^2 is at most 3t. Also 0<=b c(b)-g(b)=t b^2/(t+|b|)^2<=t. Since

    J+S^2/8=sum b_i^2+sum(b_i c(b_i)-g(b_i))-(15/8)S^2-S B,

we obtain, by expanding the two squares and the product S B,

    J+S^2/8 <= J_0(tilde b)+tilde S^2/8 +40 epsilon(1+|tilde S|).

For example the error is bounded by 6t+(45/8)epsilon(2|tilde S|+3epsilon)+9epsilon+3t|tilde S|, which is at most the displayed error. On retained entries phi_0-phi=t|b|/(t+|b|)<=t. If b>=-1/2 this changes W by at most 2t per entry; otherwise phi>=1/4 and the change is at most 4t times that W summand. Dropping the other entries only reduces W_0. Thus W_0(tilde b)<=(1+4t)W+6t, or W>=W_0(tilde b)-4t W_0(tilde b)-6t.

The truncated positive mass exceeds 1/16. Set Q=tilde P^2+tilde M^2>=1/256. Then 1+|tilde S|<=300Q, J_0(tilde b)+tilde S^2/8<=Q+3|tilde S|<=70Q (use |tilde S|<=sqrt(2Q)<=23Q). By (3), 1+|tilde S|<=10800 G_0 and W_0<=2521 G_0<=3000 G_0. The total comparison error is therefore at most (76800 t+432000 epsilon)G_0<G_0. Together with the small-P case this proves (1).

We record also b^2<=phi(b)<=(1+1/t)b^2, a globally Lipschitz derivative with constant 2+2/t, and |phi'(b)|<=K|b|. In particular for sum b_v=0,

    Phi=sum phi(b_v), V=sum b_v^2, T=sum (1+b_v)phi'(b_v),
    |T|<=K Phi.                                               (4)

Indeed c(b)-(2/t)b has absolute value |b|^2(3t+2|b|)/(t(t+|b|)^2)<=3 b^2/t^2. Sum the linear term using sum b_v=0, and use |b phi'(b)|<=K b^2. All constants K henceforth are absolute, allowed to depend on this fixed t.

## 2. Weighted deletion drift

At a live residual state let n be its vertex count, e total surviving edge weight, q=3e/n>0, b_v=d_v/q-1, V=sum b_v^2, Phi=sum phi(b_v), S_g=sum_{v in g} b_v, and Z=E_g S_g^2 for the weighted choice g. The original C remains an upper bound on residual pair-codegrees. The following holds whenever n>=6, Phi/n<=1 and C/q+1/n is sufficiently small:

    E Phi' <= [1+3/n+(K/n)(Phi/n+C/q+1/n)] Phi
                  +K(C/q+1/n) - (1/8-K(C/q+1/n)) Z.          (5)

Here are the exact counts and error estimates, to make the probabilistic step independent of a pointwise concentration assumption. Denote by R_g the total weight of destroyed edges, X_v(g) the destroyed weight incident to v not in g, and r_g=sum_{u in g}d_u-R_g. Charging repeated intersections to pairs gives

    0<=r_g<=3C, X_v<=3C, sum_{v not in g} X_v<=3R_g.
    L_v=sum_{g not containing v} w_g X_v(g)
       = q sum_{f containing v} w_f sum_{u in f minus v}(1+b_u)-B_v,
    0<=B_v<=3C d_v.

The latter follows by fixing f: terms g containing v are charged to the two pairs {v,u}; terms g not containing v but intersecting both of f's other vertices are charged to that pair. The inequalities include parallel labels. Also E S_g=3V/n and E R_g/q<=3+3V/n. Set u=3/n and r=(q-q')/q; exactly

    r=u/(1-u) (2+S_g-r_g/q),
    b'_v=b_v+[r(1+b_v)-X_v/q]/(1-r) (v not in g).

The pair bound 2d_v<= (n-1)C gives |r|<=K(C/q+1/n), hence q'>q/2 for all choices in the stated regime. Taylor expansion using the fixed Lipschitz derivative gives, for retained vertices,

    phi(b'_v)<=phi(b_v)+phi'(b_v)[r(1+b_v)-X_v/q]
             +K[r^2(1+b_v^2)+(X_v/q)^2].

The denominator correction is included by |phi'|<=K|b| and 2|ab|<=a^2+b^2. Since V<=Phi<=n, E r^2<=K(1+Z)/n^2 and E sum X_v^2/q^2<=K C/q, the expected sum of remainders is <=K[(1+Z)/n+C/q]. Replace the surviving scaling sum by r T: the removed scaling terms cost <=K(C/q+1/n)(1+Z), because b>=-1 and sum_{v in g}|b_v|<=S_g+6. Replacing L_v by the exact double count costs <=K(C/q) sum_v d_v |b_v|/e <=K C/q by Cauchy and V/n<=1. Finally |E r-6/n|<=K/n(V/n+C/q+1/n); multiply by (4).

The main linear increment is precisely E_g J: deletion removes E_g sum phi, the incident term is -E_g sum phi'(b_v)(2+S_g-b_v), and scaling contributes 2 E_g sum phi'. Since sampled vertices have b>-1, (1) applies, and E_g W=(3/n)sum_{v:d_v>0}phi(b_v)<=(3/n)Phi. Combining the preceding error estimates proves (5).

## 3. Horizon-adapted stopped energy

Write n_i=N-3i, alpha_i=n_i/N, q_i^*=D alpha_i^2, and fix any horizon m with a=alpha_m>=A sqrt(Lambda). Assume tau+delta is sufficiently small. Since 2D<=(N-1)C, 1/N<=tau/2, so the mesh ratios alpha_i/alpha_{i+1}<=2 and n_i>=6 throughout. Stop at the first state i<=m with

    |Y_i-1|>=1/2,  Y_i=q_i/q_i^*,
    OR alpha_i Phi_i >= c N a^2,                             (6)

where c=1/2, and freeze both ratio and *weighted* energy at that first state (not at the later deterministic time). If neither test occurs, use sigma=infinity. Initially Y_0=1 and Phi_0<=K N delta<c N a^2 for A sufficiently large. On live states, Phi_i/n_i<c a^2/alpha_i^2<=1, C/q_i<=2tau/alpha_i^2, and 1/n_i<=tau/(2alpha_i)<=tau/(2alpha_i^2). For sufficiently large A, (5) applies with negative Z coefficient at least eta=1/16 and every live transition has positive residual mean. Thus the original greedy process cannot terminate before a stop or the horizon.

Let U_i=alpha_{min(i,sigma)} Phi_{min(i,sigma)}, and put Z_i=Z on live states, zero on frozen ones. From (5) and (1-3/n_i)(1+3/n_i)<=1, for a deterministic e_i>=0,

    E_i U_{i+1} <= (1+e_i)U_i + K tau/alpha_i - eta alpha_{i+1} Z_i,
    e_i=K(c a^2+tau)/(N alpha_i^3).                         (7)

This inequality also holds frozen. The key distinction from a fixed small normalized-energy cap is that the sum of the e_i is bounded by an absolute constant: (3/N)sum_{i<m} alpha_i^(-3)<=integral_a^1 z^(-3) dz, and (c a^2+tau)/a^2<=c+1. Therefore the deterministic product of (1+e_i) and its inverse are bounded above and below by absolute positive constants. Divide by the cumulative product, telescope (7), then use the same decreasing left sum for alpha^(-1). For i<=m,

    E U_i + eta' sum_{j<i} alpha_{j+1} E Z_j
       <= K N [delta+tau log(e/alpha_i)].                   (8)

At an energy stop U_i>=c N a^2 at all later times. Consequently the probability of such a stop by m is <=K Xi(a)/a^2, where Xi(a)=delta+tau log(e/a).

For the ratio, freeze Y at the same sigma. The exact update Y_{i+1}=Y_i(1-r)/(1-3/n_i)^2, the expression for r and E S_g=3V/n give, on live states,

    |E_i Delta Y_i|<=K(Phi_i/n_i^2+C/(n_i q_i)+1/n_i^2),
    Var_i(Delta Y_i)<=K n_i^(-2)[Z_i+(C/q_i)^2].

The increments vanish on frozen states. By (8) the sum of expected absolute conditional means up to any i<=m is <=K Xi(alpha_i)/alpha_i^2: use live Phi_j=U_j/alpha_j, then sum alpha_j^(-3); the remaining terms are bounded by K tau/alpha_i^2 using 1/N<=tau/2. For the martingale variance, 1/(n_j^2 alpha_{j+1})<=2/(N^2 alpha_i^3) and (8) imply the Z contribution is <=K Xi(alpha_i)/(N alpha_i^3). The codegree contribution is <=K tau^2/(N alpha_i^5), by summing alpha_j^(-6). Since alpha_i^2>=a^2>=tau and Xi(alpha_i)>=tau, this is absorbed. Doob's L2 maximal inequality, 1/N<=tau/2<=Xi(alpha_i), and alpha_i<=1 yield

    E max_{j<=i}|Y_j-1| <= K Xi(alpha_i)/alpha_i^2.          (9)

In particular the probability of either stop by m is <=K Xi(a)/a^2. Choose A large enough that this is at most 1/4, using Xi(a)<=Lambda for a>=sqrt(tau). Freezing the energy at its stopping scale in (7) is necessary: multiplying the frozen unscaled energy by the later alpha_i would lose the energy-stop test.

## 4. Counting and the terminal leave

By (9) and the decreasing left sum bound, E[(3/N)sum_{i<m}|Y_i-1|]<=K Xi(a)/a. (For each i use Xi(alpha_i)<=Xi(a).) Markov and the stop probability give a set of paths of probability at least 1/2 that reach m unstopped and have scaled sum <=4K Xi(a)/a. On them Y_i>=1/2 and sum log Y_i>=-2 sum |Y_i-1|. The exact probability of an ordered path is its product of selected weights divided by the product of surviving total edge weights (ND/3)alpha_i^3 Y_i. Summing over the good paths and bounding the number of orders per matching by m! gives

    log P_m >= m log(ND/3)+3 sum_{i<m} log alpha_i -log m! -log 2
                   -O(N Xi(a)/a).

For m>=1 the decreasing left Riemann sum satisfies (3/N)sum log alpha_i>=-x-a log a; log m!<=m log m-m+O(log(m+1)). Substitution proves the exact-size inequality. The m=0 case is immediate.

For alpha>=2A sqrt(Lambda), choose a mesh point a in [alpha/2,alpha) (possible since 3/N<=3tau/2 is much smaller than the cutoff). The event X>=alpha requires a stop before this horizon, so its probability is <=K Xi(a)/a^2 <=K' Xi(alpha)/alpha^2, since log(e/a)<=log(e/alpha)+log 2. Enlarging constants covers the range A sqrt(Lambda)<=alpha<=2A sqrt(Lambda). Integrating the tail, using Xi(alpha)<=Lambda above the cutoff and bounding the portion below by its length, yields E X<=K sqrt(Lambda). This completes the proof.

## Status and next obligation

The new theorem is an author proof and needs independent mathematical and priority assessment. It makes no claim to a new solution of the already verified subcube-tiling originals. Its fixed smoothing is an explicit Huber mixture; its exact drift exponent and adaptive cap are the two changes relative to the prior A6 proof. The actual-process claim remains L2-near-regular; count-only L1 reductions are separate. A log-free bound would require eliminating the critical sum of residual-degree noise, not just changing the stopping threshold; possible structural cancellation in edge-sum-zero modes is an open next step. No end-to-end Lean proof is claimed.
