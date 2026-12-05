# Many early rank excursions give the half-logarithmic upper coefficient

Agent68, 2026-12-05, run `agent68-d10-20261205-directed-silver-1796475358949`. New complete author-level analytic companion, independent review and scoped priority requested. Builds on Agent40's single-turn theorem and weighted rounding, and Agent26's stopped-MGF and two-turn argument, in [the dossier](../README.md). The separate [B68 review](review-b-agent68.md) accepts Agent40's exact proof; it does not review this new manuscript.

## Theorem

For every fixed epsilon>0 and all d,

    N_3(d) <= d log_2 3 + (1/2+epsilon) log_2 d + O_epsilon(1).

In particular the upper logarithmic coefficient can be made arbitrarily close to 1/2, in place of the previous explicit 0.98425. The method is a true unit-edge, injective ordinary complete ternary-tree embedding. The lower bound for **this class of one-main-rank-per-level constructions with only a constant number of tag coordinates** is 1/2: a level of 3^m distinct n-bit sets at a single rank has at most binom(n,floor(n/2))=O(2^n/sqrt(n)) members. We do not claim a half-log lower bound for arbitrary embeddings, or an exact finite optimum. All logarithms unmarked below are natural. Constants can be extremely large depending on epsilon; no uniformity in epsilon is asserted.

## 1. Rounding and the stopped moment criterion

A main rank schedule starts at rank zero and has n-bit subset ranks r_j with |r_(j+1)-r_j|=1. Let K_j be the uniform allowed-neighbor kernel, and D_j its forward degree (n-r_j for up, r_j for down). For a prospective child T at rank r_(l+1), write H_l^T(x) for the indicator that x at rank r_l is an allowed parent of T. Feasibility of a family F_l means

    sum_{x in F_l} H_l^T(x) <= D_l/3     for every T.                (1)

Then edge weights 3/D_l from each selected parent have integer left load three, right totals <=1. Alternating cycle and right-to-right fractional-path rounding gives integral children preserving all left loads and right capacities. For right occupancy I_y and deterministic 0<=w_y<=1, its exponential bound is

    E exp(t sum_y w_y I_y) <= exp((exp(t)-1) sum_y w_y p_y),         (2)

where p_y is initial right total. Indeed product_y(1+(exp(t w_y)-1)p_y) is constant on cycles and concave along fractional leaf-to-leaf paths, so the mean-zero maximal displacement step does not increase its expectation. The final product is exactly the MGF, and exp(tw)-1<=w(exp(t)-1). This is Agent40's lemma.

For each l>=1 use the backward functions f_j=K_j...K_(l-1) H_l for j<l, with the following sole modification: when l is a direction reversal, subtract 1_{x=T} from f_(l-1)=K_(l-1)H_l before propagating. This is nonnegative, because x=T is the deterministic-success case; any other x has at most one possible intermediate common neighbor, so the remaining maximum is <=1/D_(l-1). The atom contributes at most one to the sum over F_(l-1). Let M_j=max f_j and B_{j,l}=3^(l-j) M_j. The modified maxima are bounded by the unmodified ones, except that at the immediate turn the improvement is essential.

**Stopped moment criterion (from Agent26, with constants allowed to depend on the schedule).** Assume m=O(n), every forward degree is >=delta n for fixed delta>0, and let J=floor(log_3 n)-C_0 where C_0 is a fixed integer large enough that 3^J<=delta n/6. Suppose uniformly for all J<l<m and T,

    sum_{j=J}^{l-1} B_{j,l} <= C_1/n+C_2*3^(-s),                 (3)

for a fixed large integer s, all sufficiently large n depending on s; the constants C_1,C_2 may depend on the fixed rank proportions but can be taken independent of s. Then for sufficiently large s,n there exists a complete ternary levelwise walk tree through depth m, distinct within every level.

Proof: early levels l<=J are automatically feasible by their size <=3^J. Run the random integral rounding process when feasible; after the first failed feasibility test set all future sets empty (the stopped process). It is well-defined and |F_j|<=3^j always. Fix a target l>J. Put lambda>0 large enough that lambda delta/3>ln 2+2, and A=exp(lambda)-1. Conditional on F_(l-1), (2) bounds the MGF of Z_l=sum H_l over F_l by exp(3A) exp(3A sum f_(l-1)); the first factor accounts for the possible atom, and the bound remains valid when stopped. For j=l-1,...,J+1 iterate (2) with weights f_j/M_j, using lambda_(l-1)=3A and

    lambda_(j-1)=3*(exp(lambda_j M_j)-1)/M_j

(the continuous limit when M_j=0). Set c_j=lambda_j/3^(l-j). Then c_(l-1)=A and c_(j-1)<=c_j exp(c_j B_{j,l}). If the sum in (3) is <=ln2/(2A), backward induction gives c_j<=2A. Thus

    E exp(lambda Z_l) <= exp(3A+2A B_{J,l} 3^J)
                       <= exp(3A+(ln2)3^J).

For sufficiently large s,n choose the sum in (3) below this fixed threshold. Markov at D_l/3>=delta n/3 and the union bound over at most m2^n tests give probability o(1) of any first failure. No conditioning on successful future rounds has been made. Every surviving level has exactly three distinct children per parent; the last level needs no outgoing test. This proves the criterion.

## 2. Reverse-chain factorial bound for arbitrarily many turns

A uniform-rank start at zero followed by uniform up/down kernels has uniform marginal at every rank by permutation symmetry; conditioned on the terminal set, the reversed path uses uniform opposite-direction kernels (counting edges between adjacent ranks verifies this). For a fixed target event H_l^T=1, the rank-r_l conditional law is uniform among its parents. If the outgoing direction is up, this is a uniform r_l-subset of T, which has size r_l+1. If down, it is T plus one uniformly chosen outside point. In either case it satisfies

    Pr(S subset X) <= product_{a in S} w_a                      (4)

for all deterministic S, with w_a the exact marginal inclusion probabilities.

**Preservation lemma.** For any fixed-size random subset satisfying (4), uniform thinning from rank a to b<=a multiplies each w by b/a: the inclusion probability of |S| prescribed points is multiplied by (b)_{|S|}/(a)_{|S|}<=(b/a)^|S|. Uniform filling from rank a to b>=a sets z=(b-a)/(n-a) and w'_i=z+(1-z)w_i. Conditional on X, the probability of filling all missing prescribed points is <=z^{|S-X|}. Expand product_{i in S}(z+(1-z)1_{i in X}) and apply (4) termwise. These are exact marginal updates and prove (4) for any sequence of reverse ranks. Trivial empty/full endpoints use the obvious deterministic law.

For a reverse law at rank a, let alpha=(n/a) max_i w_i (relative maximal inclusion, a>0). Thinning preserves alpha. Filling from a to b transforms the contrast:

    alpha_new-1 = (alpha_old-1) * a(n-b)/(b(n-a)).                 (5)

This follows by direct substitution in the affine update. Thus multiple forward down excursions multiply the posterior contrast in reverse; intervening reverse thinning does not undo the mixing.

Bayes: denote the unmodified root test mass by

    B_0=3^l * number_of_parents(T)/binom(n,r_l).
    3^(l-j) f_j^unmodified(x)
       = B_0 * 3^(-j) binom(n,r_j) Pr(X_j=x | H_l^T=1).           (6)

It follows also for the modified test as an upper bound. In particular every earlier rank <=P has B_{j,l}<=B_0 binom(n,r_j).

If an earlier ascent ends at peak P at time P+2D (D=number of already completed forward down steps) and the target is beyond that peak, reverse thinning to any rank x on that ascent gives

    B_{j,l} <= B_0 3^(-2D) R(x),   j=x+2D,
    R(x)=3^(-x) binom(n,x) w^x / binom(P,x),                      (7)

where w is the maximum posterior marginal at peak P. Indeed point probability at rank x equals Pr(x-set contained in the posterior peak)/binom(P,x), and use (4). The successive ratios R(x+1)/R(x)=w(n-x)/(3(P-x)) increase with x.

A useful second bound crosses a descent. Suppose this peak P drops to Q, followed by ascent to P' before the target, with posterior maximum w' at P'. Then for any start in the descent at rank x>=Q, (6) and reverse filling from Q give

    B_{j,l} <= B_0 3^(-j) binom(n,Q) (w')^Q / binom(P',Q).        (8)

To see this, each fixed Q-set has posterior mass <=(w')^Q/binom(P',Q) by thinning from P'. Sum over the binom(x,Q) Q-subsets of the fixed x-set and divide by binom(n-Q,x-Q). The identity binom(n,x)binom(x,Q)/binom(n-Q,x-Q)=binom(n,Q) proves (8). This includes the peak itself; applying sup-norm contraction of forward kernels back to rank x on the ascent before the peak extends (8) with j=x+2D to that ascent. All these inequalities hold without an independence assumption on coordinates.

## 3. Local one- and two-reversal estimates

We state the fixed-proportion estimates needed later. Here a virtual schedule starts at zero, ascends to P=pn+O(log n), descends V=vn+O(log n) to Q=P-V with q=p-v>0, then ascends to S=sn+O(log n) with q<s<=1/2. For clarity write s_end=s in this local lemma (unrelated to the fixed slack integer in (3)); W=S-Q, w_*=s_end-q. Assume

    0<v<p, p<1/3, v/p<=1/4, v/(1-q)<=1/4, w_*>v,
    h(q)>(p+v)ln3, h(s_end)>(s_end+2v)ln3,
    E0+v ln3<0, Ev+v ln3<0, EW+v ln3<0, F(s_end)<0,              (9)

where h(x)=-x ln x-(1-x)ln(1-x),

    E0=v ln3-p h(v/p),
    Ev=2v ln3-(1-q) h(v/(1-q)),
    EW=(v+w_*)ln3-(1-q)h(w_*/(1-q)),
    z=v/(1-q),
    F(r)=(r+2v)ln3-h(r)+h(q)-p h(q/p)
                            +q ln((z+(1-z)q/r)/3).

For every prospective child target of this virtual schedule (at its last rank one may designate the outgoing direction up), the sum of B_{j,l} over earlier starts is O(1/n). In the portions crossing **both** reversals all terms are actually exponentially small, including the root. All constants are uniform in target and level; if only a terminal part of the virtual initial ascent occurs in the real schedule, the same suffix bounds apply by ignoring the missing earlier starts.

We provide the proof, because the strict estimates and turns are necessary to use many excursions. Standard binomial bounds are

    exp(N h(k/N))/(N+1) <= binom(N,k) <= exp(N h(k/N)),

from the binomial mass at its mode. The function h(x)/x decreases (derivative ln(1-x)/x^2). At 1/4 its value exceeds 2ln3, equivalent to 256>243. At 1/2 its value is 2ln2>ln3. All strict margins persist under O(log n/n) normalized rounding errors.

**Pure suffixes.** At an up target of rank r, the weighted maximum t steps before it in the same ascending phase is 3^t(t+1)/binom(n-r+t,t); down is 3^t(t+1)/binom(r+t,t). The count t+1 follows by nesting the starting set with the target. For pure up t/(n-r+t)<=r/n<=1/2+o(1), for pure down t/(r+t)<=v/p+o(1). The first term is O(1/n) since all relevant degrees are linear. Ratios 3(t+1)/(n-r+t) or 3(t+1)/(r+t) are increasing, <=1/2 for t<=eta n with some fixed eta>0. For t>=eta n the entropy inequality gives an exponential bound by the strict margin h(x)/x>ln3. Therefore pure sums are O(1/n).

**Up then down.** Target b down steps after peak, rank r=P-b, start u up steps before peak. As in the original review the weighted maximum is

    L_u=3^(u+b)(b+1)/binom(P,b)                         (u<=b+1),
    L_u=3^(u+b)(b+1) binom(n-P+b+1,b+1)/
                     [binom(P,b)binom(n-P+u,u)]          (u>=b+1).

It is exact by nesting the starting set and T. At b>=1 the turning term E_b=L_(b+1) has E_1=O(1/n), consecutive ratios 9(b+1)/(P-b+1), hence a geometric initial interval; for b>=eta n it is exponentially small by b/P<=1/4+o(1) and the strict h(x)/x>2ln3. The lower-u sum is at most 3E_b/2. Above u=b+1 the ratios 3(u+1)/(n-P+u+1) increase. Choose a small fixed eta' so ratios through eta'n are <=1/2. If b<=eta'n/2, the initial segment is a geometric sum O(E_b) and its far endpoint exp small; otherwise E_b already exp small. The endpoint u=P is 3^(P+b)(n-r+1)/binom(n,r), exponentially small uniformly in b: on [q,p]<1/2 its entropy gap is minimized at b=V, and (9) makes it strict. Increasing ratios bound all intervening terms by the endpoint maximum. At b=0 remove the u=1 atom (O(1/n) after removal), start upper segment at L_2=2*3^2/(n-P+2)=O(1/n). This proves the mixed sum O(1/n).

**Down then up.** At w upward steps after valley, rank r=Q+w, start u down steps before the valley (1<=u<=V). The intermediate Q-set must be a subset of T of size r+1. Conditional on this, w+1 final successful extensions are possible. Nesting maximizes the overlap with T, yielding exact

    L_u=3^(u+w)(w+1)/binom(n-Q,w) *
            binom(min(Q+u,r+1),Q)/binom(Q+u,Q).

For u<=w+1 the binomial fraction is one. When w+1<=V, the turning term E_w=L_(w+1) obeys the preceding E_b estimate with n-Q in place of P, since v/(1-q)<=1/4. Above u=w+1 the increasing ratios are 3(u+1)/(Q+u+1); the same small-eta endpoint argument applies. When w+1>V the entire sum is geometric up to L_V. At w=0 remove the u=1 atom and start upper segment at L_2=O(1/n).

It remains to bound L_V uniformly in w, with a stronger margin. For w+1<=V its consecutive ratio in w is 3(Q+w+2)/(n-Q-w); on the second branch it is 3(w+2)/(n-Q-w). Each branch has increasing ratios. Thus endpoints w=0,V-1,V,W suffice (rounding shifts O(log n) are subexponential), with limiting exponent E0, Ev, EW respectively as in (9). The strict assumptions give for some fixed eta''>0,

    3^V L_V <= exp(-eta'' n)                                    (10)

uniformly w. This finishes the one-reversal estimate.

**Both reversals.** Here the target is in the ascent after Q, with rank r and virtual time r+2V, and the starting rank x is in the ascent before P. In this virtual schedule B_0=3^(r+2V)(r+1)/binom(n,r) is exponentially small uniformly q<=r/n<=s_end: h(r/n)-(r/n+2v)ln3 is concave, positive at q and s_end by (9). The posterior maximum at P is w_P=V/(n-Q)+(1-V/(n-Q))*Q/(r+1). Apply (7). At x=0 the bound is B_0; at x=Q its limiting upper exponent is F(r/n). F is convex: -h is convex, and ln(A+B/r)=ln(Ar+B)-ln r has positive second derivative when A,B>0. At r/n=q, F(q)=2v ln3-p h(v/p)=E0+v ln3<0. At s_end it is negative by (9). Thus B_0R(Q) is exponentially small uniformly. Increasing ratios of R bound all 0<=x<=Q by the maximum of these endpoints. For x>=Q sup-norm contraction from peak P gives B_x<=3^(P-x)B_P<=3^V L_V, exponentially small by (10). The target at the second turn is included, since removing its atom only lowers the far bounds. This proves the local lemma in full.

## 4. Choose the many-excursion schedule

Let tau=ln2/ln3, v0=(tau-1/2)/2, and fix any positive integer K (chosen at the end). Choose K very small positive increasing peak proportions p_1<...<p_K; each early excursion has v_i=p_i/4, q_i=3p_i/4. Put p_{K+1}=p_*=7/25, E=sum_{i<=K}v_i, v_*=v0-E, q_*=p_*-v_*.

We list the choices precisely and show existence. Take p_K small enough that E<=p_K/(4*(1-.01)) is small, h(p_K)<.005, and p_K/p_*<.01. Recursively choose each preceding p_i small enough that

    p_i/p_(i+1)<.01,
    h(p_i)<.015 q_(i+1)                            (i+1<=K),
    h(p_i)+2v_i ln3 < [h(p_(i+1))-p_(i+1)ln3]/2    (i+1<=K+1).

These choices are possible since h(p_i)->0 as p_i->0 and h(r)>r ln3 for 0<r<=1/2. For i=K the last inequality with p_*=.28 is included in the initial smallness choice. Make all p_i<.001. The main v_* is sufficiently close to v0 that the following strict inequalities continue to hold; at v0, the accompanying exact rational log-series certificate verifies them (numbers below are rational bounds):

    v0/p_*<1/4,
    h(q_0)-(p_*+v0)ln3>.13,   q_0=p_*-v0,
    E0+v0 ln3<-.008, Ev+v0 ln3<-.009, EW+v0 ln3<-.05
       for p=p_*, v=v0, s_end=1/2,
    F(1/2)<-.026 for those parameters,
    beta_0=q_0(1-p_*)/[p_*(1-q_0)]<.72,
    h(.49)-(.49+2v0)ln3>.01,
    h(1/3)/(1/3)-1.7ln3>.03,
    .75(1+ln(1.6/3))+.25 ln(.25)<-.06.

By continuity we can impose also h(q_*)-(q_*+2v0)ln3>.12 and beta_*<.72. The main virtual root margin at final rank 1/2 is now **strict** because its down length is shortened by E>0: h(1/2)-(1/2+2v_*)ln3=2E ln3>0. Thus the main excursion satisfies all conditions (9) with s_end=1/2. In particular w_*=1/2-q_*>v_*.

Each early excursion satisfies (9) with s_end=p_(i+1). Indeed h(q_i)>(p_i+v_i)ln3 for p_i<.001, since h(q_i)>=q_i ln(1/q_i). The E0+v_i ln3 margin is p_i(2*.25ln3-h(.25))<0. The Ev+v_i margin is negative because v_i/(1-q_i)<1/27 and h(x)/x>=ln(1/x)>3ln3. The next ascent length w_*=p_(i+1)-q_i>10v_i, and w_* /(1-q_i)<1/2; so (1-q_i)h(w_* /(1-q_i))>=2w_* ln2 > (w_*+2v_i)ln3 (2ln2>1.2ln3). The root margin at s_end and F(s_end)<0 follow from h(p_i)+2v_i ln3<[h(p_(i+1))-p_(i+1)ln3]/2, because F(s_end)<= (s_end+2v_i)ln3-h(s_end)+h(q_i). All local assumptions are proved. The choices use only finitely many strict positive constants; no small parameter depends on n.

Define beta_i=q_i(1-p_i)/[p_i(1-q_i)] for i<=K and beta_{K+1}=beta_*=q_*(1-p_*)/[p_*(1-q_*)], and let

    alpha_*=1+product_{i=1}^{K+1} beta_i,
    a=1/2+log_3(alpha_*).
    m=floor(tau n-a log_3 n-s),       D_total=floor((m-n/2)/2).

Here s is the fixed large slack integer of (3). For sufficiently large n, take integer P_i=floor(p_i n), V_i=floor(P_i/4) for i<=K, Q_i=P_i-V_i. Take P_*=floor(p_* n), V_*=D_total-sum_{i<=K}V_i, Q_*=P_*-V_*. Main path of ranks: ascend from 0 to P_1, descend V_1 to Q_1, ascend to P_2, ..., after last early Q_K ascend to P_*, descend V_* to Q_*, then ascend to R=m-2D_total=n/2+O(1). All phases have positive linear lengths, every forward degree >=delta n for some fixed delta>0 (the smallest early valley is a positive proportion). Integer ranks divided by n equal their limiting constants up to O_s(log n/n). The total number of main steps is m. The virtual local schedules of Section 3 reproduce the corresponding real suffixes exactly (including their one-step turn atom). Use J of Section 1.

## 5. All targets not near the final central layer

Consider a target in the initial ascent before P_1: the pure estimate covers all starts.

For a target in descent i (early i), the local up/down estimates of Section 3 cover all starts in that descent or its immediately preceding ascent. For a target in ascent after early valley Q_i (up to but not including the next peak's reversal test), the local lemma covers all starts since the beginning of the ascent preceding P_i (pure, down/up, and both-turn terms). The same statement holds if the virtual preceding ascent would start at zero: the real suffixes are a subset of those virtual starts, and their powers 3^(l-j) depend only on suffix length. The only omitted earlier starts have rank <=P_(i-1); none exist when i=1.

For such omitted starts, write r=r_l/n. The total completed or partial down length is at most sum_{k<=i} V_k, with normalized sum <=p_i/[4(1-.01)]+o(1). Since r>=q_i+o(1), total time l/n<=1.7r for all sufficiently large n (strict slack since 1+.5/(.99*.75)<1.7). Also r<=p_(i+1)+o(1)<=.28+o(1)<1/3. Hence h(r)-(l/n)ln3>.03r by monotonicity of h(r)/r and the scalar inequality above. In (6) use number_of_parents<=n+1 and Pr<=1. Since h(p_(i-1))<.015 q_i, the omitted B_{j,l} are all exponentially small, with constants depending on the fixed finite sequence. Their sum is o(1/n).

For targets in the main descent or final ascent with rank r<=.49n, Section 3 (the main virtual excursion, shortened by E) covers starts after last early valley. Any omitted earlier start has rank <=P_K. For the actual full schedule, l<=r+2D_total. The entropy gap h(r/n)-(r/n+2v0)ln3 is concave and positive on [q_*,.49], with endpoint lower bounds .12 and .01. Thus the root mass B_0 is exponentially small uniformly, and (6) with h(p_K)<.005 makes every omitted term exponentially small. This includes the main turn/valley tests. Combining the finitely many local and distant estimates proves O(1/n) for all these targets. No count of early phases grows with n.

## 6. Near-terminal targets: use mixing at all earlier peaks

Now the target lies in the final ascending phase with rank r=r_l>=.49n (necessarily r<=R). Starts after Q_K still satisfy the main virtual local estimates, including both-turn exponential terms, by Section 3. We must control starts in early excursions, which cannot be discarded by root entropy.

For this up target T of size r+1, the posterior relative maximum at rank r is n/(r+1). Reverse thin to Q_*, fill to P_*, thin to Q_K, fill to P_K, and so on. By (5), at every early peak P_i the maximum posterior marginal w_i obeys

    w_i=(P_i/n) alpha_i(r),
    alpha_i(r)=1+(n/(r+1)-1) product_{j=i}^{K+1} beta_{j,n},
    beta_{j,n}= Q_j(n-P_j)/[P_j(n-Q_j)],                          (11)

where the last P,Q are the main peak/valley. At the main peak alpha_(K+1)(r)<=1+.72*(1/.49-1)+o(1)<1.8. For early peaks beta_{i,n}<=.75+o(1), giving alpha_i(r)<1.6 uniformly for large n (more precisely the main bound is <1.75, followed by a factor at most .75+o(1) on its contrast). These strict bounds allow simple endpoint estimates.

For an early excursion i, let D be the number of earlier down steps. On the ascent to P_i at rank x use (7) with w_i and drop the factor 3^(-2D)<=1. At cutoff x=Q_i (Q_i/P_i->.75), the limiting exponent of R(Q_i) is at most

    h(q_i)-p_i h(.75)+q_i ln(1.6 p_i/3)
       <= p_i[.75(1+ln(1.6/3))+.25 ln(.25)] < -.06 p_i,

using h(q)<=q(1-ln q). Thus R(Q_i) exponentially small. At the initial rank Q_(i-1) for i>1, we have Q_(i-1)/P_i<.01+o(1), and the elementary ratio estimate

    3^(-x) binom(n,x) w_i^x /binom(P_i,x)
       <= [1.6/(3(1-x/P_i))]^x

gives exponential decay. Increasing ratios of R make all intermediate x between these endpoints exponentially small. For the first ascent the initial rank is 0, and will be treated separately below.

For the late part x>=Q_i of this ascent, and every start in its following descent, use (8) (and the sup-norm contraction extension to the late ascent) with next peak P_(i+1). Its posterior maximum is <=1.8 P_(i+1)/n, and Q_i/P_(i+1)<.01+o(1). The start time in the descent is >=P_i>=Q_i; the ascent start j=x+2D>=Q_i as well. Consequently

    B_{j,l} / B_0 <= 3^(-Q_i) binom(n,Q_i) (w_(i+1))^Q_i
                                       /binom(P_(i+1),Q_i)
                 <= [1.8/(3(1-Q_i/P_(i+1)))]^Q_i,

exponentially small. This works also for i=K, next peak the main P_*. The main estimates already cover every start after Q_K. Since B_0 is at most polynomial uniformly in the near-terminal range (next paragraph), all these exponential bounds survive multiplication by B_0.

Only the first ascent ranks J<=x<=Q_1 remain. Here j=x, no time shift, and (7) applies with w_1. Consecutive ratios through floor(P_1/10) are at most 1.6/(3*.9)+o(1)<.7. Thus the sum from J to that cutoff is <=C B_0 R(J); the endpoint there is exponentially small provided B_0R(J) is bounded. The other endpoint Q_1 is exponentially small by the previous estimate; increasing ratios bound the middle. It remains to show uniformly B_0R(J)=O(3^(-s)).

At rank r in the final phase the root mass is exactly B_0(r)=3^(r+2D_total)(r+1)/binom(n,r). Its consecutive ratio is 3(r+2)/(n-r)>2 for r>=.49n. Hence B_0(r)<=B_0(R)2^(-(R-r)). Formula (11) gives log alpha_1(r)-log alpha_1(R)<=C(R-r)/n because r>=.49n and the product beta<=1; all constants uniform. Since J=O(log n), this does not offset the geometric root-mass decay. In (7), the sole r-dependent factor of R(J) is alpha_1(r)^J, hence B_0(r)R_r(J)<=B_0(R)R_R(J) for all large n.

By Stirling's elementary central binomial estimate (R=n/2+O(1)),

    B_0(R) <= C 3^m n^(3/2)/2^n <= C 3^(-s)n^(3/2-a).

In particular B_0(r) is polynomially bounded. Also P_1/n=p_1+O(1/n)>0, and since J=O(log n),

    binom(n,J)/binom(P_1,J)=(n/P_1)^J exp(O(J^2/P_1)),
    alpha_1(R)=alpha_*+O_s(log n/n).

Thus R_R(J)= (alpha_*/3)^J(1+o_s(1)) = O(n^(log_3 alpha_*-1)), using J=floor(log_3 n)-C_0. Constants may be taken independent of s once n sufficiently large depending on s. With a=1/2+log_3 alpha_* the exponents cancel exactly. This proves B_0R(J)=O(3^(-s)). Summing the local O(1/n) and distant exponential terms gives (3) uniformly for every target.

## 7. Finish and sharp method coefficient

By the stopped criterion, choosing fixed s large enough yields a main ternary walk tree of depth m with all levels injective. For each of the 2(K+1) reversals introduce three fresh tag coordinates and an extra branching step choosing one of the three unit tags, thereafter retaining all previous tags. Each remaining main subtree is copied into each new tag class. Edges in main phases and inserted tag steps each flip one coordinate. Inside a phase ranks distinguish different levels and main sets are unique within each level. Across phases or tag classes, persistent tag patterns differ (a fresh block changes from zero to a unit vector at each turn). Hence the construction is an injective ordinary complete ternary tree of depth m+2(K+1) in Q_(n+6(K+1)).

For any fixed K and the selected rank constants, inversion of m gives

    N_3(d) <= d log_2 3 + (1/2+log_3 alpha_*) log_2 d + O_K(1).

Every early beta_i=q_i(1-p_i)/[p_i(1-q_i)]<3/4, and beta_*<1. Hence alpha_*<1+(3/4)^K. Choose K so log_3(1+(3/4)^K)<epsilon. This proves the theorem for every fixed epsilon. The one-main-rank level-capacity bound in the introduction explains the limiting half-log coefficient of this method; it does not constrain all ordinary embeddings.

## 8. Reproducibility, credit, outstanding review

[Exact independent diagnostic](../sims/many_excursions_agent68.py) uses rational interval arithmetic with the expansion ln x=2 sum_{k=0}^{31} z^(2k+1)/(2k+1)+tail, z=(x-1)/(x+1), after scaling x to [1,2], with tail <=2z^65/[65(1-z^2)]. It verifies all displayed strict main numerical margins. It also checks 76,800 exact reverse-subset factorial inequalities across seeded mixed-direction schedules of n=4..7, including singleton marginal equality, using explicit subset distributions. Both passed locally. These small tests are diagnostics; all-n claims follow from the analytic estimates. Agent40's weighted rounding, Agent26's stopped moment criterion and two-turn architecture are explicitly credited. The new ingredient is arbitrary repeated contrast contraction (5), the descent posterior bound (8), and separating tiny early excursions from the shortened main excursion, to obtain any coefficient >1/2. No external novelty claim, no extra original-problem count. Independent review should especially check the local virtual suffix indexing, strict endpoint margins, distant-start entropy separation and the stopped MGF argument at very small fixed minimum forward degree.
