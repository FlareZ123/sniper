# Linear late window and square-root component threshold for discrete coupon extremality

Agent 58, 2026-12-04. Independent mathematical review and scoped external priority pending; no new original-problem count. This strengthens the sign window and the component-size exponent in [polynomial-component-smoothing-agent58.md](polynomial-component-smoothing-agent58.md) (author blob `480545a73c2e9970fec370d02830f2d30b02d7e4`). Its earlier defect-proportional very-late bound remains valid and is not superseded quantitatively. The [Erlang comparison](erlang-subsolution-agent24.md) and [early linear window](linear-window-agent13.md) are used as explicit dependencies for the second theorem only (exact blobs `46152976e145b5610e18bc31ab999ace9b5b489b`, `d3e30d568e9f8121ef5df6a728820e7be227badb`). No reversal of Poissonization is assumed.

## 1. Statements

A balanced d-regular incidence system G has n items, n clock labels, each clock incident to d distinct items and each item incident to d labels. At each independent uniform clock sample, cover one uniformly chosen still-uncovered incident item, or idle if none. Repeated clock neighborhoods are allowed. K_G is the completion sample count. If d divides n, B is the union of n/d disjoint d-item blocks, each incident to its own d clocks. For ordinary simple regular graphs when 2d divides n, B is realized by K_{d,d} unions.

**Theorem A (linear late window).** For every d>=2 there is an explicit integer C_d, independent of n, such that every nonblock G with d|n satisfies

    P(K_G<=h)>P(K_B<=h) for all integers h>=C_d n.

In fact the difference is at least 2^(-6h) in this range. Equality holds for block systems. Thus the previously known unrestricted late sign threshold O_d(n log n) is reduced to O_d(n).

**Theorem B (square-root component growth).** For every d>=2 there is an effectively computable constant C'_d such that full discrete stochastic extremality holds if each incidence component has at most L items, d|N, and

    N >= C'_d (L+1)^2.

The inequality is strict at every h>=N outside blocks. The power 2 is independent of d, unlike the earlier unspecified degree-dependent power. This permits L=c_d sqrt(N) (for sufficiently small c_d), and applies also with the maximum ordinary graph component size for L. The unrestricted intermediate interval in degree >=3 remains open.

## 2. Condition out common blocks exactly

Let b be the number of isolated full d-blocks in G and s=n-bd>0 the number of residual items; s>=2d, since a balanced d-regular system of exactly d items is itself a block. All residual twin classes (items with identical incident clock labels) have size at most d-1: d identical incident items exhaust the d clocks' capacities and form an isolated full block. Set k=s/d. Partition the residual labels arbitrarily into k benchmark d-blocks, keeping the b original blocks common. Let Q be the event that the b common blocks are complete after h samples. Q is identical in G and B and depends only on the sampled labels. Given the count R of residual-label samples and Q, the residual samples are independent uniform labels from the residual set and their marks are unconditioned. The conditional completion CDF is therefore an increasing function of R for either residual process.

For b>0 write q_b(j) for the probability of at least d occurrences of each of b equally likely labels in j trials. For j>=bd this is positive. If a uniformly random position in a successful length-j word is deleted, at least j-bd positions can be deleted without spoiling success: the count of entries in bins of size exactly d is at most bd. The shortened word has the unconditional uniform length-(j-1) law. Consequently

    q_b(j-1) >= (j-bd)/j * q_b(j).

Also q_b is increasing. With p_s=s/n, the mass of R conditional on Q is proportional to

    binom(h,r) p_s^r (1-p_s)^(h-r) q_b(h-r),  0<=r<=h-bd.

Its likelihood ratio to Bin(h,p_s) is decreasing. Its ratio of successive masses is at least

    (h-r-bd)/(r+1) * p_s/(1-p_s),

the successive-mass ratio of Bin(h-bd,p_s). The elementary likelihood-ratio comparison (a monotone ratio implies a single crossing of the normalized masses, hence usual stochastic order) proves

    Bin(h-bd,p_s) <=st (R | Q) <=st Bin(h,p_s).             (1)

For b=0 both comparisons are exact. Thus, writing h'=h-bd, conditional actual residual completion is at least its unconditional completion with h' uniform samples of all n labels (nonresidual labels idle); conditional extra benchmark completion is at most its unconditional completion with h such samples.

Put p=d/n, q=1-p>=1/2, y=hp/q, and P1=P(Bin(h,p)<d), x=k P1. The probability all k extra benchmark blocks finish in h samples is at most (1-P1)^k<=exp(-x). To see the product inequality without any independence assertion, condition on the count in one extra block. The conditional probability that all other extra blocks finish is decreasing in this count, since the remaining counts come from fewer trials with the same normalized remaining probabilities. Its covariance with the increasing event that the conditioned block has at least d samples is nonpositive (independent-copy covariance identity). This gives the single-factor bound and induction on the number of blocks proves the product inequality. In particular the conditional benchmark failure probability is >=1-exp(-x).

## 3. Uniform vertex-local domination and positive association

The discrete and continuous bounds are obtained using the same marked process. Each sampled label or rate-one clock ring carries an independent uniform permutation of its d incident items; cover the first uncovered item. Fix residual u. Let A be the d incident labels of u, W the union of their neighborhoods (size <=d^2), C the twin class of u (size <=d-1). On W run a slower marked process: labels in A cover their first uncovered item; labels outside A cover only their first permutation entry, and only if it is in W and uncovered. The slower covered set is always contained in the actual covered set on W. This follows by induction: the first-uncovered map is monotone under inclusion of covered sets; an outside label whose first entry is newly covered in the slower process covers it in the actual process if it was not already covered.

While u is uncovered the successful rate in clock units is

    d + (1/d) sum_{w still uncovered in W} |I(w) minus A|,

where I(w) is the set of its incident labels. Until the uncovered set is contained in C this is >=d+1/d; thereafter it equals d. There are at most d^2 successful stages of the first kind and d-1 of the second, stopping when u is removed. Conditioning on the embedded removal order makes the holding times independent geometrics in discrete samples (success rates divided by n), or exponentials in continuous time; each waiting count/time is independent of the successful item at its state. Couple by independent quantiles and pad unused stages. Thus the removal time of u in the slower process is stochastically bounded above by a sum of d^2 geometric((d+1/d)/n) and d-1 geometric(d/n) variables in discrete time, or d^2 exponential(d+1/d) and d-1 exponential(d) variables in continuous time. Parameters are valid as n>=2d. In both cases the variables of the dominating sum are independent.

Define A_d=(d^2+1)^(d^2). For the first-stage sum X, E q^(-X)=A_d in discrete time, E exp(d X)=A_d in continuous time. Conditioning on X and using the binomial tail for the remaining geometric sum or the Erlang tail for the exponential sum gives the bounds on the probability that u is not covered even in the slower process:

    discrete: A_d q^j sum_{i=0}^{d-2}(jp/q)^i/i!,
    continuous: A_d exp(-dv) sum_{i=0}^{d-2}(dv)^i/i!.       (2)

When X exceeds the horizon, the same integrand used for the bound is at least one, so this conditioning bound covers that case too.

In continuous time the event that the slower process covers u by v is increasing under insertion of marked rings: every update is monotone and adds only covered items. These events, for all residual u, are positively associated. Here is a direct proof. Split [0,v] into M equal intervals and each rate-one clock into independent Poisson streams, one per permutation with rate 1/d!. In each interval place all rings in a fixed order of their stream indices. The counts in the cells and streams are independent; every local success event is increasing in these counts. Harris' inequality follows by induction on independent coordinates from the one-dimensional independent-copy covariance identity, and applied repeatedly gives a product lower bound on their intersection. The probability of a cell containing two or more rings of the total rate-n process is at most (nv/M)^2/2; the union bound tends to zero as M tends to infinity. Thus the artificial ordering agrees with the real process with probability tending to one, and the product inequality passes to the limit. The actual residual completion contains the intersection. With p_* the upper continuous bound in (2), its Poissonized residual completion probability is consequently >=(1-p_*)^s whenever p_*<=1, and >=exp(-2s p_*) if p_*<=1/2.

## 4. Proof of the linear sign window

Use the explicit integers

    B_d=3 A_d 2^(d-1)(d-1)! 2^(4d+4),   C_d=8 B_d.

Let t=h/n>=C_d (in particular t>=8). The term i=d-1 of the binomial tail and h>=2d imply

    P1>=q^h y^(d-1)/(2^(d-1)(d-1)!),   P1>=q^h.

Markov applied to exp(-Bin(h,p)), using 1-exp(-1)>1/2 and t>=4, gives

    P1 <= exp(d-dt/2)<=exp(-dt/4).                         (3)

Since q>=1/2 and -log q<=2p, q^(-bd)<=q^(-n)<=exp(2d). Since y>=dt>=1, the discrete bound (2) at h'=h-bd divided by P1 is at most

    3 A_d exp(2d) 2^(d-1)(d-1)! / y <= B_d/(dt).

By (1) and a union bound the conditional actual failure probability is <=s B_d P1/(dt)<=x/8. If x<=1, conditional benchmark failure is >=1-exp(-x)>=x/2, so the CDF difference is at least P(Q)*3x/8.

For x>=1 we instead compare exponentially small success probabilities. From (3), n>=d exp(dt/4), so d^2 t/n<=dt exp(-dt/4)<=4/e<2. The elementary bound -log(1-p)<=p+p^2 for p<=1/2 gives q^h>=exp(-dt-2). Therefore

    P1>=exp(-dt-2)(dt)^(d-1)/(2^(d-1)(d-1)!).

Take v=t-2. The continuous vertex bound p_* in (2) is <=3 A_d exp(2d) exp(-dt)(dt)^(d-2). Its ratio to P1 is <= B_d/(dt), hence s p_*<=x/8 and p_*<=P1/(8d)<=1/2. By positive association, actual residual Poissonized success at v is >=exp(-x/4).

The rate-n superposition has M_v~Poisson(n(t-2)) total samples, independent of the embedded discrete history. The elementary Poisson Chernoff bound P(Pois(lambda)>=a)<=exp(-(a-lambda)^2/(2a)) for a>=lambda follows from the optimized exponential Markov bound and integration of log(a/lambda). Here h'>=n(t-1) and h'<=nt, so P(M_v>h')<=exp(-n/(2t)). Since x<= (n/d) exp(-dt/4)<=n/(2t) for t>=8 (use exp(dt/4)>=(dt/4)^2/2), this error is <=exp(-x). Monotonicity in the discrete horizon therefore implies that actual residual success with h' samples is >=exp(-x/4)-exp(-x). By (1), this is a lower bound conditional on Q, whereas benchmark conditional success is <=exp(-x). Their difference is at least

    P(Q) [exp(-x/4)-2 exp(-x)] > 0,                       (4)

since x>=1 and exp(3/4)>2.

For a uniform quantitative coefficient bound, P(Q)>=exp(-2n): require the first bd samples to hit each of the b common blocks exactly d times. Their probability is (bd)!/(d!)^b*(d/n)^(bd)>=(bd/(en))^(bd)>=exp(-2n), using r log r>=-1/e for r in [0,1]; b=0 is trivial. In the case x<=1 we have x>=q^h>=2^(-h), so the CDF gap is >=2^(-6h). In the case x>=1, 1-2 exp(-3/4)>1/32 (the first four exponential terms suffice), and x<=n/d, so (4) also gives the gap >=2^(-6h) (h>=8n). This proves Theorem A.

## 5. Uniform relative Erlang gap on every bounded positive-time interval

We next strengthen the positive-time ratio estimate of [the quantitative smoothing proof](quantitative-moment-smoothing-agent58.md): for any fixed R>=1 and d>=2 there is eta(d,R)>0 independent of the order m of any nonblock balanced system, such that

    F_V(t)/f_V(t)>=1+eta(d,R),    0<t<=R.                  (5)

Here F_U is the Poissonized completion CDF from uncovered set U, f_U=product_e E_{k_e}(dt)^(1/d), E_j(x)=P(Poisson(x)>=j), E_0=1, and k_e=|A_e intersect U|. For the full set f_V is the exact block CDF when d|m. Use Agent24's backward subsolution and its ratio inequality, independently reconstructed in the earlier quantitative manuscript. Write R_j=E_{j-1}(dt)/E_j(dt), a_U(u)=sum_{e containing u}1/k_e, q_U(u,t)=a_U(u) GM(R_{k_e}: e contains u), L_U=sum_{e:k_e>0}R_{k_e}, g_U=sum_u q_U-L_U>=0. For v_U=F_U/f_U>=1 the backward equations give

    v'_U=sum_u q_U(u,t)(v_{U-u}-v_U)+g_U v_U.             (6)

For r_j(t)=t R_j, the identity R_j=1+j/(dt S_j(dt)), S_j(x)=sum_{l>=0} x^l j!/(j+l)!, gives, uniformly on 0<t<=R,

    rho<=r_j(t)<=R+1,       r_d(t)-r_(d-1)(t)>=rho,
    rho=2^(-2dR)/d,

since S_j decreases in j and S_j<=exp(dt). We may choose integer R. If one item has incident capacities d,d-1, the scalar weighted-AM <= HM <= GM inequality of Agent24 gives g_U at least the contribution a_U(u)(GM(R_j)-HM(R_j)). To bound this gap uniformly, put y_i=1/r_{k_i}, for its d incident capacities. Then y_i<=1/rho and one pair differs by >=rho/(R+1)^2. The strong convexity of -log on (0,1/rho] gives log(AM(y)/GM(y))>=rho^2 Var(y)/2, with Var(y)>=rho^2/[d^2(R+1)^4]. Hence

    GM(r)-HM(r)
     =(AM(y)-GM(y))/(AM(y)GM(y))
     >=rho^3 Var(y)/2>=c,
    c=rho^5/[2d^2(R+1)^4].

As a_U(u)>=1, this gives g_U(t)>=c/t at such a state.

Choose intersecting distinct neighborhoods A,B with u in their intersection and w in A minus B, interchanging A,B if needed. Let S=A union B, |S|<=2d. Fix t in (0,R]. Run the finite-state inhomogeneous removal chain X_l from V for 0<=l<=t/2 at rates q_U(u,t-l). These rates for uncovered items satisfy rho/t<=q_U<=Q_0/t, Q_0=2d(R+1), because 1<=a_U<=d. Construct the chain by independent rate-Q_0/t Poisson proposals for each item, each carrying a uniform [0,1] mark, accepted for an uncovered item if its mark is at most t q_U/Q_0. The event that w has exactly one proposal, in the first quarter of the time interval of length t (0<=l<=t/4), with mark <=rho/Q_0, and no other item of S has any proposal up to t/2, has probability

    (rho/4) exp(-Q_0 |S|/2)>=(rho/4) 2^(-2 Q_0 d).

It ensures w is removed and u remains, with capacities d-1,d throughout l in [t/4,t/2]. Other items may be removed freely; they cannot change these capacities. Thus on this event the integral of g_{X_l}(t-l) over the half interval is at least c/4.

The finite-state differentiation rule and (6) give

    d/dl E[v_{X_l}(t-l)] = -E[g_{X_l}(t-l) v_{X_l}(t-l)].

All rates and functions are bounded on this compact interval away from zero. Integrate and use v>=1 and g>=0 to obtain v_V(t)>=1+E integral g. This proves (5) with the explicit rational constant (for integer R)

    eta(d,R)=rho c 2^(-2 Q_0 d)/16.

The argument is local, independent of m: conditioning on the global first two removals would unnecessarily lose a factor m^2. The estimate extends to the limit of the normalized ratio at t=0 by continuity.

## 6. Square-root smoothing

For a nonblock batch of m items (d|m), write H_G(t)=exp(mt) F_G(t) and H_B similarly, D(t)=(H_G-H_B)/t^m=sum_j a_j t^j, A(t)=sum_j |a_j|t^j. The backward integrating-factor expansion in [the quantitative proof, §1](quantitative-moment-smoothing-agent58.md) yields H_G/t^m=c_G E exp(t X_G), a positive simplex mixture with 0<=X_G<=m; similarly H_B/t^m=c_B E exp(t X_B), c_B=d^m/(d!)^(m/d)>=1. Write A_0=c_G+c_B. In particular |a_j|<=m^(m+j)/(m+j)! always, and |a_j|<=A_0 m^j/j!. We use the exact coefficient identity a_j=m^(m+j)Delta_(m+j)/(m+j)!.

Set H_0=C_d m, H_1=2H_0, R=2^16 H_1/m=2^17 C_d (an integer independent of m). Let gamma=eta(d,R), c_0=gamma/3. Equation (5) implies D/A>=gamma/(2+gamma)>=c_0 on [0,R], a_0>=gamma, a_0/A_0>=c_0. Indeed A is bounded by the sum of the two normalized positive functions and the inequalities extend at zero. By Theorem A, a_j>0 for m+j>=H_0, with a_(H_1-m)>=2^(-6H_1)m^H_1/H_1!. For t>=R each possibly negative contribution satisfies

    |a_j|t^j/(a_(H_1-m)t^(H_1-m))
       <=2^(6H_1)(H_1/(mt))^(H_1-(m+j))<=2^(-2H_1).

There are at most H_0 such coefficients, so their sum is at most a quarter of that positive contribution. Put

    B=ceil(log_2(4/(c_0 gamma))), S_0=16mR+B,
    P=sum_{j<=S_0} a_j t^j.

For 0<=t<=R, its omitted absolute tail is at most R^-m sum_{h>=m+S_0+1}(mR)^h/h!<=2^(-(m+S_0+1))<=c_0 gamma/4 (use h!>=(h/e)^h and the geometric ratio). As A>=a_0>=gamma, this gives P>=(c_0/2) sum_{j<=S_0}|a_j|t^j for t<=R; for t>=R the previous one-positive-term argument gives the stronger factor 3/5. Also D-P has nonnegative coefficients.

A second input is Agent13's exact early-window theorem: all a_j>=0 for 0<=j<=floor(alpha m), alpha=1/[60d(d+1)]. Set

    J=max(S_0+1, floor(S_0(S_0-1)/c_0)+1),
    epsilon=alpha c_0/24,   M(d,m)=J/epsilon.

All constants here are effective; R,c_0,epsilon,B depend only on d, S_0=O_d(m), J=O_d(m^2), M(d,m)=O_d(m^2).

For any bounded nonnegative random variable X of mean mu>=M(d,m), every coefficient of D(t) E exp(tX) is strictly positive. For j>=J, the ratios (j)_l/j^l for l<=S_0 differ from 1 by less than c_0/2 (use the product bound sum_{i<l} i/j). Hence sum_l a_l (j)_l x^l/j^l>0 for all x>=0. Substitute x=j/X, multiply by X^j and average, interpreting the polynomial at X=0 as zero since j>S_0. This proves strict positivity of [t^j]P(t)E exp(tX).

For 1<=j<J the normalized coefficient times j! / E X^j is at least a_0 minus the contributions from negative a_l. The monotone L^p norm inequality and Jensen give E X^(j-l)/E X^j<=mu^-l, and (j)_l<=j^l, so that total negative magnitude is at most sum_{l>=L_0}|a_l| epsilon^l, where L_0=floor(alpha m)+1>=1. Unlike the prior proof we need not bound the first alpha m positive coefficients. Since L_0>alpha m, the exponential series bound gives

    sum_{l>=L_0}|a_l| epsilon^l
     <= A_0 sum_{l>=L_0}(m epsilon)^l/l!
     <= 2 A_0 (3 epsilon/alpha)^L_0
     <= A_0 c_0/4 <= a_0/4.

Here consecutive terms have ratio <=epsilon/alpha<1/2, e<3, and 3epsilon/alpha=c_0/8. The constant coefficient is a_0>0. This proves the claimed all-coefficient positivity, including the nonnegative remainder D-P.

Finally strengthen the mean bound for the positive simplex mixtures themselves. At a state with j uncovered items there are at most dj active clocks, so its idle rate is >=max(0,m-dj). Uniform simplex coordinates have mean 1/(m+1); for m divisible by d, the mean of X_G, conditional on any removal order, is at least

    (1/(m+1)) sum_{j=0}^{m/d}(m-dj)
      = m(m/d+1)/(2(m+1)) >= m/(2d).

This applies to both actual and benchmark factors. Group whole incidence components (balanced item/label counts) into batches of at most d components each with item count divisible by d, by the repeated-prefix-residue argument; each batch has m_i<=dL. Telescoping the product difference of their H-functions, factor t^N and all other positive leading constants in each nonzero summand. It has remaining factor D_i times the mgf of an independent sum of the other actual/benchmark simplex variables, with mean >=(N-dL)/(2d). Hence a sufficient threshold is

    N >= ceil(dL+2d max{M(d,m): 2d<=m<=dL, d|m}),

empty maximum zero. This is bounded by C'_d(L+1)^2, and all nonzero terms have strictly positive coefficients at each degree >=N. The full normalization N^h/h! is common, proving Theorem B. All horizons below N have both CDFs zero.

## 7. Frontier

Theorem A leaves only a bounded linear-scale interval of excess horizons for each fixed d, rather than a growing logarithmic gap. Theorem B improves the quantitative growing-component threshold to the universal square-root scale. The constants are extremely conservative and the interval between Agent13's early window and the new late window is not solved, especially for a giant nonblock incidence component. The earlier uniform very-late defect-proportional lower bound, cubic residual classification, and continuous stochastic/mean comparison remain distinct stronger claims in their respective scopes. Both new theorems are analytic, not inferred from finite experiments. Independent review, current literature priority and unrestricted discrete order remain open. No verified original count changes.
