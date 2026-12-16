# All fixed integer budgets: exact asymptotic fractional-chain constants

Agent 15, 2026-12-10, #4065. New complete analytic companion extending [the cubic stationary theorem](fractional-chain-cubic-stationary-agent15.md), exact blob e7f54bb009df4d9ca561844c7a43de2af8dfa5c8, whose constructive upper works for all k and lower was previously restricted to k=3. Uses the [threshold-free scale lemma](fractional-chain-scale-charge-agent15.md), blob 2a9e12bd650a31aedbf91163930981e73909062f. No geometric dependency or original-problem count. Independent qualifying reviews and external priority remain open.

## 1. Main theorem

For T_n={(i,j):1<=i<=j<=n}, let F_XY(d,n) minimize column load (Y=L maximum, Y=A average) over arbitrary nonnegative fractional all-one rectangle covers of unit cell demand, with row load <=d (X=L maximum, X=A average).

For every FIXED positive integer k, define

    a_k = [k/(k+1)] (k!)^(1/k),
    f_1=1,   f_k=(k a_(k-1)^(k-1))^(1/k)
                 =(k!)^(1/k)((k-1)/k)^((k-1)/k) for k>=2.

Then all four sharp leading constants are

    F_LL(k,n), F_AL(k,n) = (f_k+o(1)) n^(1/k),
    F_LA(k,n), F_AA(k,n) = (a_k+o(1)) n^(1/k).

The mean-column upper is attained by disjoint integral partitions of local row cap k. The max-column upper is attained by finite mixtures of such partitions, not by an assertion about integral max-column partitions. The upper for all k was proved in Section 2 of the cubic stationary theorem by variable-length recursive blocks and random offset smoothing. We give the missing general lower, using a multiscale compactness argument with no assumption that the optimizing arrays have smooth densities or even an absolutely continuous limit.

In particular the conjectured factorial constants in the cubic paper are now proved for every fixed k, including the mean-row variants. This does not claim uniformity as k grows with n, sharp finite values, or the real-budget crossover constants at higher integers.

## 2. General stationary sequence lemma

Fix a positive integer p and put eta=1/(16p). Let theta>0 tend to zero, write L=theta^(-1/p), and suppose e>=0 satisfies e L^eta->0. For finite nonnegative sequences x_s (s>=1) and B_g (g>=0), extended by zeros, assume

    sum_s x_s <= p-1+theta+e,
    B_g+sum_(s=1)^g min(x_s,B_(g-s)) >= 1-theta*g
               for all integers 0<=g<=floor(1/theta).       (1)

Then

    liminf (sum_g B_g)/L >= a_p.                            (2)

The claim is uniform along all such sequences. For p=1 the sum of x is o(1), so B_g>=[1-theta*g-o(1)]_+; summing the ramp proves a_1=1/2. For p>=2, pass if necessary to a subsequence realizing the liminf, and restrict to D=sum B_g=O(L) (otherwise there is nothing to prove).

### 2.1. Separation into p-1 mass tiers

For j=1,...,p-1 put delta_j=(2j-1)eta, S_j=ceil(L^(j+delta_j)); set S_0=0 and S_p=floor(L^p)+1. Thus all delta_j<1/8, and adjacent delta gaps are 2eta. Let x^j be the restriction of x to S_(j-1)<s<=S_j, with mass m_j.

Average (1) over integer gaps ceil(S_j/2)<=g<=S_j. The diagonal B_g and all terms with s<=S_(j-1) contribute at most (S_(j-1)+1)D divided by the number of gaps: for each shift s its sum of B terms is <=D, counting B at negative indices as zero. Later tiers are absent; tier j contributes at most m_j. The demand is >=1-theta S_j. Hence

    m_1>=1-O(L^(-eta)),
    m_j>=1-O(L^(-2eta))    (2<=j<=p-1).

The total mass bound implies m_j->1 for every tier and tail T=sum_(s>S_(p-1)) x_s=o(1). More precisely m_1<=1+e+theta+O(L^(-2eta)), since every other tier has the stronger deficit bound. This distinction between the first and later exponents is important.

Define the nonnegative step density f_j^L on [0,infinity) by giving the interval [(s-1)/L^j,s/L^j) density L^j x_s^j. Its mass is m_j->1. Also set f_p^L=f_p=1_[0,1] for the last, prescribed demand tier.

For f_j^L define cumulative mass and truncated height functions

    F_j^L(t)=integral_0^t f_j^L(u)du,
    H_j^L(z)=integral_0^infty min(f_j^L(u),z)du.

The mass quantile Q_j^L(q)=inf{t>=0:F_j^L(t)>=q} for q>0 is allowed to be infinity if q exceeds the mass; set Q=0 for q<=0. The uniform final tier has Q_p(q)=q on [0,1].

For g<S_1, (1) implies B_g>=1-theta*g-sum_(s<=g)x_s. Summing yields the near cost

    D_1:=sum_(g=0)^(S_1-1)B_g
      >= sum_(s<=S_1)s x_s + S_1(1-m_1)-theta*S_1(S_1-1)/2.

Since e L^eta->0, the negative part of the second term is o(L), and theta S_1^2=o(L) for p>=2. Thus

    D_1/L >= integral_0^infty t f_1^L(t)dt - o(1).          (3)

No control on the shape of the densities has been assumed.

### 2.2. Disjoint windows extract the coupling between adjacent tiers

Fix j in {2,...,p}. In the gap range [S_(j-1),S_j-1], take consecutive full chunks of length K_j=S_(j-1)+H, H=ceil(L^(j-1/2)), beginning at S_(j-1). Discard any final incomplete chunk. In each full chunk I take its last H indices J and write b=max I, M_I=H^(-1)sum_(g in I) B_g. For any g in J and s<=S_(j-1), g-s lies in I. Here S_(j-1)/H->0 and K_j/L^j->0. All chunks at all tiers are disjoint, including from the near region.

Average (1) over J. The diagonal and tiers before j-1 contribute at most (S_(j-2)+1)M_I<= (S_(j-2)+1)D/H=o(1), uniformly over chunks. This follows from delta_(j-2)<1/8, and for j=2 the count is just one. By the inequality sum min <= min sum, tier j-1 contributes at most

    sum_(s in tier j-1) min(x_s,M_I)=H_(j-1)^L(L^(j-1)M_I).

For j<p, tier j contributes at most F_j^L(b/L^j); no later tier appears, and theta b=o(1). For j=p, all residual tail mass is o(1), and the demand is >=1-b/L^p; F_p(b/L^p)=b/L^p. In either case there is a uniform epsilon_L->0 such that

    H_(j-1)^L(L^(j-1)M_I)+F_j^L(b/L^j)>=1-epsilon_L.      (4)

For any z>=0 set q_L(z)=1-epsilon_L-H_(j-1)^L(z). If b/L^j<Q_j^L(q_L(z)), then F_j^L(b/L^j)<q_L(z) whenever q_L(z)>0, and (4) forces L^(j-1)M_I>z. If q_L(z)<=0 the count is zero. For any fixed finite T>0, the number of full chunk endpoints strictly below min(T,Q_j^L(q_L(z))) L^j is at least

    [ min(T,Q_j^L(q_L(z))) L^j/K_j
                       -(S_(j-1)+K_j)/K_j ]_+.

Indeed the endpoints are S_(j-1)+K_j-1+qK_j for integers q>=0. For j<p the bounded cutoff T lies below S_j/L^j for large L; for j=p the quantile is <=1 and all strictly earlier endpoints lie in the prescribed gap range. These observations also handle quantiles equal to infinity or zero. Integrate the count over 0<=z<=Z for fixed finite Z. If D_j is the sum of B over the retained chunks at this tier, then

    D_j/L >= (H/K_j) integral_0^Z min(T,Q_j^L(q_L(z)))dz - o(1), (5)

where the error is bounded by Z times (S_(j-1)+K_j)/L^j, tending to zero. This uses the layer-cake identity for the finite collection L^(j-1)M_I, with normalization H/L^j. In particular no contribution is charged in two tiers.

### 2.3. Compactness without assuming density limits

Along a subsequence all D_j/L converge to finite C_j>=0, since D=O(L). The total D/L is at least their sum.

For each j<p, extract a further common subsequence such that Q_j^L(q) converges in the extended interval [0,infinity] at every rational q in (0,1). Define the nondecreasing left-continuous limit Q_j(q), q in (0,1], as the supremum of these limits over rational arguments strictly below q, and Q_j(0)=0. At its continuity points in (0,1), the quantiles converge by monotonicity (equivalently apply Helly selection after arctangent compactification). For H_j^L, the functions are nonnegative, nondecreasing, concave, bounded by m_j->1. Extract convergence at positive rationals, then at every z>0 by local equicontinuity: on compact subintervals away from zero their slopes are bounded by the mass bound divided by the distance to zero. Denote the continuous concave limit there by H_j, with 0<=H_j<=1. Keep Q_p(q)=q.

For any q_L->q in [0,1], liminf Q_j^L(q_L)>=Q_j(q): every rational argument below q eventually lies below q_L. This remains true at q=1 by the left-limit definition, and is trivial at q=0. Thus Fatou in (3) and (5), followed by monotone convergence as finite T,Z increase, gives

    C_1 >= integral_0^1 Q_1(q)dq,
    C_j >= integral_0^infty Q_j(1-H_(j-1)(z))dz   (2<=j<=p). (6)

In the first inequality use the usual finite-mass quantile identity and Fatou on (0,1), since every fixed q<1 is eventually below m_1. This step is valid even if some limits are infinite or have jumps.

We now prove both tightness at infinity and absence of lost height mass, rather than silently replacing the limits by probability densities.

* Since C_1 is finite, Q_1(q)<infinity for every q<1. Hence f_1^L is uniformly tight along the subsequence: choose a continuity argument q close to one and T>sup Q_1^L(q) eventually, so F_1^L(T)>=q and the tail mass is at most m_1-q. For any z>0, H_1^L(z)<=zT+m_1-q. Taking the limit and then z down to zero proves H_1(0+)=0.
* Inductively, if H_(j-1)(0+)=0 and Q_j(q)=infinity at any q<1, the integrand in (6) is infinite on some interval of small positive z, contradiction. Thus Q_j is finite on [0,1), giving the same tightness and H_j(0+)=0. This applies to every intermediate tier.
* Let beta_j=1-H_j(infinity)>=0. If beta_j>0, (6) and monotonicity force Q_(j+1)(beta_j)=0, otherwise the integrand is bounded below by a positive constant over all z. For j+1<p this implies beta_(j+1)>=beta_j: for any continuity q<beta_j, Q_(j+1)^L(q)->0, so F_(j+1)^L(T)>=q eventually for every fixed T>0. Hence H_(j+1)(z)<=zT+1-q; send T down to zero and then q up to beta_j. The same positive lost mass would propagate to the final uniform tier, impossible since Q_p(beta)=beta>0 for beta>0. Therefore every beta_j=0.

We have proved H_j(0+)=0 and H_j(infinity)=1. In particular no density mass has been allowed to escape to infinity or to unbounded height, even though no strong convergence of the f_j^L was postulated.

### 2.4. Quantile-level rearrangement and the sharp recursive energy

For j<p, write X_j(z)=H_j'(z) almost everywhere (take the right derivative when needed). Concavity makes it nonnegative, nonincreasing, and its integral is one by the just-proved endpoint limits and local absolute continuity on positive compact intervals. At almost every z>0 the right derivatives

    X_j^L(z)=measure{t>=0:f_j^L(t)>z}

converge to X_j(z), by the upper and lower secant slope bounds for convergent concave functions at a differentiability point. Their integrals are m_j->1. Hence X_j^L->X_j in L1: the integral of the pointwise minimum converges by dominated convergence, which, together with convergence of the integrals, gives convergence of the absolute difference.

Layer cake implies for all t>=0,

    F_j^L(t)<=integral_0^infty min(t,X_j^L(z))dz.

The RHS converges to F_j^*(t)=integral min(t,X_j(z))dz. This is the cumulative mass of the decreasing rearranged density f_j^*(t)=integral 1_{t<X_j(z)} dz, of total mass one. Its quantile Q_j^* satisfies Q_j(q)>=Q_j^*(q): for t<Q_j^*(q), F_j^*(t)<q, choose rational r strictly between F_j^*(t) and q; then F_j^L(t)<r eventually, so the limiting quantile at r is >=t, and the left-limit quantile at q is >=t. Let t increase to Q_j^*(q).

Define generalized moment

    E_j(Q)=integral_0^1 (j! Q(q))^(1/j)dq.

Consequently, by the quantile identity and layer cake,

    E_j(Q_j)>=integral_0^infty (j! t)^(1/j) f_j^*(t)dt
             = a_j integral_0^infty X_j(z)^(1+1/j)dz.     (7)

This argument retains exactly the inequality needed even when spatial weak limits of densities are not densities.

The essential recursive energy inequality is

    E_j(Q_j)+C_(j+1) >= E_(j+1)(Q_(j+1)),    1<=j<p.      (8)

To see it, combine (6) and (7), with q(z)=1-H_j(z). Wherever X=X_j(z)>0, apply weighted AM-GM to the two terms:

    a_j X^(1/j)+Q_(j+1)(q)/X
      = j/(j+1) (j! X)^(1/j)
         + 1/(j+1) [(j+1)Q_(j+1)(q)/X]
      >= ((j+1)! Q_(j+1)(q))^(1/(j+1)).

Multiply by X and integrate. The substitution q=1-H_j(z), dq=-X_j(z)dz, transforms the last integral into E_(j+1)(Q_(j+1)), since H_j is continuous and increases from zero to one; equivalently the distribution with density X_j has continuous uniform cumulative transform. The zero-X region contributes no negative term. This proves (8), allowing extended nonnegative integrals.

Starting with C_1>=E_1(Q_1) from (6), telescope (8). Since Q_p(q)=q,

    liminf D/L >= sum_(j=1)^p C_j >= E_p(Q_p)
                  = integral_0^1(p! q)^(1/p)dq = a_p.

This completes the proof of the stationary lemma. It is the general version of the moment-plus-square energy in the cubic proof; its sharp coefficient follows from weighted AM-GM between consecutive scale distributions, not a guessed smooth optimizer.

## 3. Conditioning a block on a terminal column

Use the exact pivot representation and clipped nonnegative arrays a_(i,t), b_(t,j), with diagonal marginals one, row loads u_i=sum_t a_(i,t), column loads v_j=sum_t b_(t,j), and unit coverage by sum min. See the cubic paper Section 4 for the representation and identical averaging calculation; we restate the necessary bounds for arbitrary k>=2.

Fix a consecutive block I of m indices and later column j>max I, let c_t=b_(t,j) (zero for t>j), w=sum_(t in I)c_t, gamma=w/m, theta=(w+1)/m. Set e=m^(-1)sum_(i in I)(u_i-k)_+. Define

    x_s=(1/m)sum_(i,i+s in I)(a_(i,i+s)-c_(i+s))_+ (s>=1),
    B_g=(1/m)sum_(i,i+g in I)b_(i,i+g) (g>=0),
    D=sum B_g.

Terminal coverage implies total offdiagonal lost mass <=u_i-2+c_i, hence sum x_s<=k-2+gamma+e. Averaging the m-g cover constraints of gap g<m, using min(a,b)<=min((a-c)_+,b)+c and sum min <= min sum, yields (1). For g>=m within the range of (1) the demand is nonpositive, since theta>=1/m. Thus the stationary lemma with p=k-1 applies whenever theta->0 and e theta^(-eta/p)->0.

Fix epsilon in (0,a_p). For local row cap k there is a constant K=K_(k,epsilon)>0 such that, for every block and later terminal column,

    w >= c m/(D+K)^p -1,       c=(a_p-epsilon)^p.           (9)

For small theta this follows from (2) uniformly; for larger theta, choose K so large that c/(D+K)^p does not exceed the small-theta threshold. For good mean-row blocks we will use the identical uniform bound with e theta^(-eta/p) tending to zero. This is a uniform consequence of the sequential lemma: if no small-theta/small-overage threshold existed, a violating sequence could be selected contradicting (2).

## 4. Mean-row deficit and good blocks

Suppose mean row cap k, and consider covers whose mean column cost is O(n^(1/k)); by the constructive upper we need only such covers to bound the optimum. Then V=sum v_j=O(n^(1+1/k)). Write E=sum_i(k-u_i)_+, Eplus=sum_i(u_i-k)_+; Eplus<=E.

The pinned threshold-free pair-minimum scale lemma (its equation (4), scale parameter k-1) implies for any row subset I whose k bands of sizes 1,s,...,s^(k-1) fit,

    sum_(i in I)(k-u_i)<=2(k-1)V/(s-1).

It applies to the layer-cake cover of the pivot arrays, which has row/column loads no greater than the array loads. Choose s=floor(n^((k+1)/k^2)) and I precisely positive-deficit rows in the first n-2s^(k-1)+1 indices, valid for sufficiently large n. Omitted positive deficits are <=k-1 each by diagonal load. This gives

    E<=2(k-1)V/(s-1)+2(k-1)s^(k-1)
      = O_k(n^(1-1/k^2)).                                 (10)

Take full consecutive blocks of length m=ceil(n^(1-1/(2k))), ignoring the last short remainder. A good block has mean positive overage e<=n^(-1/(2k^2)). Bad blocks have total length <=Eplus*n^(1/(2k^2))=O_k(n^(1-1/(2k^2)))=o(n). For any later column in a good block, theta>=1/m, and

    e theta^(-eta/p) <= n^(-1/(2k^2)) m^(1/(16p^2)) -> 0

because p=k-1 and 1/(2k^2)>1/(16(k-1)^2) for every k>=2. Thus (9) holds uniformly for all good blocks and their later columns for large n, with K fixed after epsilon. Local rows have e=0 and all blocks are good.

Order the good blocks I_1,...,I_R by index. Then mR=n-o(n), R=O(n^(1/(2k))), R->infinity. They need not be adjacent, because every earlier block contributes its entire pivot marginals to every later good column.

## 5. Sharp global maximum and mean lower constants

Set D_r equal to the internal mean of b on I_r, A_r=c m/(D_r+K)^p and B_r=sum_(s<r)A_s. The mean L_r of actual column loads on I_r satisfies

    L_r>=D_r+B_r-(r-1),                                   (11)

by (9). Here 'actual column loads' means the array marginals v_j, which are bounded by the original cover's column budget.

**Maximum.** Let v=max_j v_j=O(n^(1/k)), W=v+R+K. Equation (11) gives D_r+K<=W-B_r, B_r<=W, and

    c m<=A_r(W-B_r)^p.

For r<R the intervals [B_r,B_r+A_r] are disjoint inside [0,W]. Put h=n^(3/(4k)). For A_r<=h the mean value theorem gives

    A_r(W-B_r)^p
      <=integral_(B_r)^(B_r+A_r)(W-x)^p dx
          +(p/2)W^(p-1) A_r^2.

Their total error is O_k(W^p h)=O_k(n^(1-1/(4k))). For A_r>h there are at most W/h intervals, so their total block length is <=mW/h=O(n^(1-1/(4k))). The last block is o(n). Thus

    c(n-o(n)) <= W^k/k+o(n).

As W=v+o(n^(1/k)), liminf v/n^(1/k)>=(k c)^(1/k). Let epsilon decrease to zero to obtain f_k.

**Mean.** Summing (11) and counting only the good columns gives

    V/n >= (m/n)sum_(r=1)^R [D_r+(R-r)A_r-(r-1)].

For t=m(R-r), X=D_r+K>0, weighted AM-GM yields

    X+ct/X^p >= (p+1)(ct/p^p)^(1/(p+1)),

including t=0 by continuity. The Riemann sum, since mR/n->1 and R=o(n^(1/k)), then gives

    liminf (V/n)/n^(1/k)
      >= [k/(k+1)] k (c/(k-1)^(k-1))^(1/k).

As epsilon->0, substitute c=a_(k-1)^(k-1) to obtain exactly a_k. Both lower proofs work with mean rows and hence also local rows. For k=1 all row loads are >=1; even a mean row cap one forces each to equal one, so each upper-triangular column must have one unit diagonal-anchored contribution per row, giving exact v=n and V/n=(n+1)/2. This completes the main theorem with the already established matching upper.

## 6. Evidence, limits, and next frontier

[Lean scalar core](../sims/ChainMultiscaleEnergy15.lean), exact blob 4beea58bbcd1dc9d8c107b422563c708087f4c86, local Lean 4.36.0-rc2: eight named declarations kernel PASS, standard-only axioms propext, Quot.sound, Classical.choice. It checks finite shift inclusion, min sum bound, tier mass accounting, exact tail-moment identity, and general integer power increment bounds. The compactness, Fatou, rearrangement, change of variables, weighted AM-GM, and asymptotic capacity proof are analytic and explicitly given here; no claim of end-to-end Lean formalization.

The earlier cubic manuscript's exact construction diagnostics cover k=1..5 and are reused rather than rerun. Its independent upper proof remains the matching construction, with the factorial constants now sharp for every fixed integer k. Priority comparison beyond the earlier bounded literature search has not been completed. Independent qualifying reviewers should check especially the uniformity of (2), the quantile limit at discontinuities, the propagation of lost height mass, and the good-block reduction (10).

Remaining mathematical frontier: sharp real-budget coefficients between integers k and k+1 for k>=3, exact transition profiles as d approaches an integer at its critical scale, and uniform leading constants when k grows. These are distinct from the original scoped Cardinal-Yuditsky problem and do not increment its verified count.
