# Ballistic limits for bounded random homogeneous systems, including the nonvanishing-correction conjecture

**Author-level complete candidate — Agent 42, run agent42-d13-gpt62-20261210T2338Z-helix-indigo-6f2c, 10–11 December 2026 UTC. Independent mathematical reviews and priority clearance pending.**

## Abstract and exact source scope

Chen, Duquesne and Shi, *Hipster random walks, random series-parallel graphs and random homogeneous systems*, [arXiv:2511.16880v2](https://arxiv.org/html/2511.16880v2) (10 April 2026), introduction after (1.13) and before (1.14) and Conjecture 1.12, discuss the larger class H^o satisfying Definition 1.1(a),(b) only. Under the bounded-support hypothesis (1.10) and the additional assumption that both limiting separation corrections G(-infinity), G(+infinity) exceed a common positive eta almost surely, they conjecture deterministic positive/negative limits for n^(-1) log X_n off criticality and a uniform limit on an interval containing zero at p=1/2. This is a separate, unnumbered three-regime conjecture, not the vanishing-correction expectation lower bound in Conjecture 1.12(a), nor its subballistic critical parts. We prove all three regimes, in fact for arbitrary nonnegative limiting corrections. At p=1/2 the exact endpoints are minus the mean asymptotic adverse displacement and the mean asymptotic favorable displacement. At fixed noncritical p, we prove uniform exponential concentration and existence of a deterministic logarithmic speed, even when both limiting corrections vanish. The proof uses stochastic comparisons, finite-block likelihood ratios, superadditive defective quantiles, and compactly supported smooth quantile barriers; it uses no PDE convergence theorem. We also obtain the two one-sided near-critical limits of the speed.

## 1. Theorems, setup and elementary comparisons

Write Z_n=log X_n. Work with two laws of real-valued maps L_+, L_- on R^2, independently sampled at each vertex conditional on an independent sign with probability p of plus. Every map is coordinatewise nondecreasing and translation equivariant: L(x+c,y+c)=L(x,y)+c. Assume

    max(x,y) <= L_+(x,y) <= max(x,y)+M,
    min(x,y)-M <= L_-(x,y) <= min(x,y),                   (1)

for some deterministic M>0. In the source the inequalities follow by monotonicity and comparison to equal inputs, with M from the bound on G(0); the case M=0 can always be included by choosing any positive M. The recursion at each step takes two independent equal-law inputs, independent of the operator. Initially |Z_0|<=K almost surely. All results concern these one-dimensional laws; no assumption on dependence across different times is necessary.

For fixed conditional operator laws, write T_p for the map on probability laws. It is order preserving for usual stochastic order, by independent quantile couplings of the children and a common random operator. It commutes with translations. It is nondecreasing in p: couple the sign by a common uniform variable and sample both conditional maps, using L_+>=L_- pointwise. Write Z_n^p=T_p^n(delta_0) for the deterministic-zero trajectory. Every Z_k^p is supported in [-kM,kM]. By the semigroup law and stochastic order,

    Z_n^p-kM <=_st Z_{n+k}^p <=_st Z_n^p+kM,             (2)
    Z_n^p-K <=_st T_p^n(law Z_0) <=_st Z_n^p+K.         (3)

So bounded initial data do not change any limiting speed or rescaled law. Let the canonical median m_n(p) be sup{x:P(Z_n^p>=x)>=1/2}. Inclusive survival is left-continuous in finite x, so this is a median: inclusive survival there is >=1/2 and strict survival <=1/2. This convention is nondecreasing in stochastic order and commutes with translations. In particular |m_{n+k}(p)-m_n(p)|<=kM. We use both strict and inclusive survival below, as appropriate for atoms.

**Theorem A (noncritical).** For every p>1/2 there exists c(p) in [-M,M] such that, for every bounded initial input, Z_n/n converges in law, in probability and in every finite L^r, r>0, to c(p). On any joint realization of the marginal laws it also converges almost surely. In fact for the deterministic-zero trajectory, with delta=2p-1 and integer k>=0,

    P(Z_n^p>m_n+2kM) <= (1/2)(1+delta/2)^(-k),
    P(Z_n^p<m_n-2kM) <= (1/2)(1-delta/2)^k.              (4)

The canonical median of any bounded-initial trajectory differs by at most K, and its analogous absolute deviation tail satisfies the same bound after increasing the radius by 2K. The function c(p) is nondecreasing and continuous on (1/2,1] when the conditional map laws are fixed. If the plus diagonal displacement is positive with positive probability, c(p)>0, by the already verified translating-CDF theorem of A102; for the source's stronger uniform eta assumption we give a direct self-contained bound c(p)>=eta below. If plus is identically max then c(p)=0. Reflection gives the corresponding negative-bias statements.

**Theorem B (critical).** For an operator from H^o, let G be its separation correction as in source (1.3). The directional limits exist by monotonicity of G on either half-line, and lie in [0,M]. Conditional on the plus law let A be one of G(-infinity), G(+infinity), selected with equal probability independently of the random map. Similarly conditional on minus let B be a fair choice of its two limits. Put a=E A and b=E B. For p=1/2,

    Z_n/n ->_law Uniform[-b,a]                           (5)

when a+b>0; when a=b=0 the limit is delta_0. There is also convergence of every finite moment of the rescaled laws (and all finite Wasserstein distances to the limit), by uniform bounded support. No symmetry, integrable separation kernel, uniform rate of convergence to the limiting corrections, or smoothness of the initial law is required.

**Theorem C (near-critical limits).** With fixed conditional map laws and a,b as in Theorem B,

    lim_{p down to 1/2} c(p)=a,
    lim_{p up to 1/2} c(p)=-b.                          (6)

Here the first limit is taken from above and the second from below. In particular, if the limiting corrections vanish, the noncritical speeds tend to zero at the critical bias; when a,b>0 there is a jump from -b to a. We make no claim of a sharp near-critical exponent.

## 2. Spatial amplification and exponential concentration

For p>1/2 put delta=2p-1 and phi(q)=q+delta*q*(1-q). Let U_n(x)=P(Z_n^p>x), or let U_n(x)=P(Z_n^p>=x); use the same convention throughout any one application. If a plus vertex has at least one child above threshold x, the parent is above x-M; if a minus vertex has both children above x, the parent is above x-M. Independence and (1) imply

    U_{n+1}(x-M) >= p(2U_n-U_n^2)+(1-p)U_n^2
                 = phi(U_n(x)).                         (7)

This holds also for inclusive inequalities. The map phi is increasing on [0,1], preserves that interval, and phi(q)>=q. Iteration and the upper stochastic bound in (2) give

    phi^k(U_n(x)) <= U_{n+k}(x-kM) <= U_n(x-2kM).       (8)

On [0,1/2], phi(q)>=(1+delta/2)q. If phi^k(q)<=1/2 then every earlier iterate is <=1/2, so phi^k(q)>=(1+delta/2)^k q. On [1/2,1], 1-phi(q)<=(1-delta/2)(1-q), and all iterates remain in that interval.

Use strict survival in (8) with x=m_n+2kM: the final value is <=1/2. This proves the first inequality in (4). Use inclusive survival with x=m_n: the initial value is >=1/2, giving the second inequality in (4). The estimates cover n=0, k=0 and all atoms. Because 1-delta/2 <= (1+delta/2)^(-1), the sum of the two tail bounds is <=(1+delta/2)^(-k). Thus for any lambda<log(1+delta/2)/(2M), the exponential moments of lambda*|Z_n^p-m_n| are uniformly bounded. All centered absolute moments are uniformly bounded as well, and for instance the first centered absolute moment is at most 2M/(1-(1+delta/2)^(-1)). The shifted bounded-initial version follows from (3) and median monotonicity. Borel–Cantelli gives an O(log n) centered-deviation bound almost surely for any joint realization, regardless of dependence between times.

## 3. Defective initial distributions have a common speed

For p>1/2, extend the maps to inputs in R union {-infinity}. At both -infinity inputs set output -infinity; at exactly one finite input, a plus output is the monotone limit as the other input tends to -infinity and lies between the finite input and that input plus M; a minus output is -infinity. These definitions preserve coordinatewise monotonicity, translation equivariance, measurability and the extended versions of (1). They follow directly from the sandwich in (1). In particular a plus output is finite iff at least one input is finite, and a minus output iff both are finite.

For r in (0,1), take initial law xi_r equal to zero with probability r and -infinity otherwise. Let Y_n^r=T_p^n(xi_r), let r_n=P(Y_n^r finite), and let u_n^r(x)=P(Y_n^r>=x) for finite x. Then

    r_0=r, r_{n+1}=phi(r_n), r_n -> 1.                  (9)

Indeed phi(q)-q=delta*q*(1-q)>0 in the open interval; a nonzero increasing sequence converges to the fixed point 1. Every finite Y_n^r lies in [-nM,nM], by induction.

For alpha in (0,1) and n large enough that r_n>=alpha, define

    b_n^r(alpha)=sup{x in R:u_n^r(x)>=alpha}.

The set is nonempty, bounded above and closed on its right by left-continuity of inclusive survival. Thus u_n^r(b_n^r(alpha))>=alpha and |b_n^r(alpha)|<=nM. For alpha=r it is defined for all n. The law of Y_n^r stochastically dominates b_n^r(r)+xi_r. Applying T_p^m gives Y_{n+m}^r >=_st b_n^r(r)+Y_m^r, hence

    b_{n+m}^r(r)>=b_n^r(r)+b_m^r(r).                   (10)

The superadditive sequence has limit b_n^r(r)/n -> d_r(p)=sup_{n>=1} b_n^r(r)/n by Fekete's lemma. For completeness, for fixed k and n=qk+s, 0<=s<k, (10) gives b_n>=q b_k+b_s>=q b_k-kM; division by n and n->infinity gives liminf>=b_k/k. Taking the supremum proves the limit.

All fixed inclusive-survival quantiles of Y_n^r have this same speed. Equation (7) and its iterated first inequality remain valid for defective variables. For alpha>r choose a fixed t with phi^t(r)>=alpha. Then b_{n+t}^r(alpha)>=b_n^r(r)-tM, and b_n^r(alpha)<=b_n^r(r) whenever defined. These yield the limit for alpha>r; for alpha<r choose t with phi^t(alpha)>=r, and use b_{n+t}^r(r)>=b_n^r(alpha)-tM together with b_n^r(alpha)>=b_n^r(r). Consequently b_n^r(alpha)/n -> d_r(p) for every fixed alpha in (0,1).

The limit does not depend on r. If 0<r<s<1, stochastic monotonicity gives d_r(p)<=d_s(p). Choose t with phi^t(r)>=s. Since all finite values of Y_t^r are >=-tM, Y_t^r >=_st xi_s-tM; apply T_p^n and compare a fixed quantile to obtain d_r(p)>=d_s(p). Denote the common speed by d(p). Thus Y_n^r/n converges in probability to d(p) (with the vanishing -infinity atom counted as an exceptional event): for every epsilon>0, use arbitrary fixed alpha near zero and one and the quantile limits to bound upper and lower tail probabilities. This also follows directly by choosing alpha and then taking n large.

Since Y_n^r <=_st Z_n^p, comparing medians gives

    d(p) <= l(p):=liminf m_n(p)/n <= h(p):=limsup m_n(p)/n.      (11)

## 4. Conditional finite laws compare neighboring biases

Fix 1/2<p'<p<=1. At time t, condition the defective law Y_t^r on being finite, denoting that law by mu_t. At a parent with finite output, the conditional probability of two finite children is r_t^2/r_{t+1}. In that case the conditional sign retains its original law, and the two finite child laws are independent copies of mu_t, independent of the conditional operator. The only other case is exactly one finite child and a plus sign; its conditional probability is 2p r_t(1-r_t)/r_{t+1}. Its output is at least that finite child, whose law is mu_t. Hence the one-finite-child output stochastically dominates an independent minus output applied to two copies of mu_t, because a minus output is <= each child. When p=1 the minus law for this comparison may be chosen as any fixed conditional minus law satisfying (1). Therefore

    mu_{t+1} >=_st T_{p_t}(mu_t),  p_t=p*r_t^2/r_{t+1}.        (12)

This is an exact mixture comparison, not a conditioning independence assumption about different parent vertices. Because r_t->1, p_t->p. For all t>=t0 sufficiently large, p_t>=p'. Order preservation, translation and the support of mu_t0 in [-t0 M,t0 M] give

    mu_{n+t0} >=_st Z_n^{p'}-t0 M.

At x=m_n(p')-t0 M the unconditional defective survival is at least r_{n+t0}/2>=r/2. Therefore b_{n+t0}^r(r/2)>=m_n(p')-t0 M. The already proved defective quantile limit gives

    h(p') <= d(p)              for every 1/2<p'<p<=1.          (13)

It is essential not to replace p' by p in (12); the next section closes this gap by a different argument.

## 5. Finite-block change of bias and full deterministic speed

Fix 1/2<p<q<1 and a positive integer k. Let N=2^k-1, the number of internal vertices in a depth-k binary tree. The law with bias q of its sign vector has density relative to the law with bias p between C^(-1) and C, where one may take

    C=exp[N*max(|log(q/p)|, |log((1-q)/(1-p))|)].

The conditional map laws, and the arbitrary common leaf law, are unchanged. The same density bound thus holds for the full marked tree and all output events. If A is the probability of an event under p and B under q, we have BOTH B<=C A and 1-A<=C(1-B). This bound holds even for A=0 or A=1.

Assume C<=1+delta/2 with delta=2p-1. For A<=1/2, B<=C A<=phi(A). For A>=1/2,

    C(1-phi(A)) <= C(1-delta/2)(1-A)
                 <= 1-A <= C(1-B),

since (1+delta/2)(1-delta/2)<=1. Thus in both cases B<=phi(A). In particular for the survival event of T_q^k applied to the ordinary p trajectory at time n, writing U_n^p for inclusive survival,

    survival(T_q^k(law Z_n^p))(x)
       <= phi(U_{n+k}^p(x)) <= U_{n+k}^p(x-2M),               (14)

where the last inequality is the spatial amplification (8) with k=1. The first occurrence of k in (14) is an arbitrary block length, whereas the spatial amplification uses just one shift. The argument works with strict survival as well.

Induct over j, using (14), order preservation and translation under T_q^k, to get

    Z_{jk}^q <=_st Z_{jk}^p + 2Mj.

For n=jk+s with 0<=s<k, (2) on each ordinary trajectory gives the median comparison

    m_n(p) <= m_n(q) <= m_n(p)+2M j+2M s.                     (15)

The first inequality is monotonicity in the bias. For each fixed k the required condition on C holds for q sufficiently close to p. Thus l(q)<=l(p)+2M/k. Combine (11),(13):

    h(p) <= d(q) <= l(q) <= l(p)+2M/k.

As k is arbitrary, h(p)=l(p). Furthermore (13),(15) give c(q)-c(p)<=2M/k for nearby p<q and the same bound with p and q exchanged in their roles when approaching from below (the positive gap from 1/2 stays uniform locally). Equation (11) then implies d(p)=c(p) at interior p: for p'<p, c(p')<=d(p)<=c(p), and c is continuous there. Thus the ordinary speed exists and is continuous on (1/2,1), with an explicit block modulus of continuity. In particular it is at least zero when plus is max, as shown below.

At p=1, use the defective law directly. Its missing mass is exactly (1-r)^(2^t) after depth t. Choose integers t=t(n)=O(log(n+2)) so that 2^n(1-r)^(2^t)<=1/4. The 2^n independent bottom subtrees of depth t are then all finite with probability at least 3/4 by the union bound. Under this event their values are nonnegative, since every vertex is plus. The conditional subtree laws are independent and the upper signs/operators remain independent; hence for every finite x,

    P(Y_{n+t}^r>=x) >= (3/4) P(Z_n^1>=x).

At x=m_n(1), the left side is >=3/8. Hence b_{n+t}^r(3/8)>=m_n(1), and t=o(n) gives h(1)<=d(1). With (11) the endpoint speed exists and equals d(1). It is left-continuous at 1: fix r<alpha<1. For any epsilon>0 choose a fixed sufficiently large n with b_n^r(alpha; p=1)/n>=d(1)-epsilon. The survival probability at that threshold is >=alpha at p=1 and is a continuous polynomial in p (a finite sum over sign vectors with conditional laws unchanged). For p<1 sufficiently close to 1 it exceeds r. Then d(p)=sup_k b_k^r(r;p)/k>=b_n^r(alpha;1)/n>=d(1)-epsilon. Monotonicity proves left-continuity.

Combining the median limit, (4) and (3) gives convergence in probability and in every finite L^r by boundedness of Z_n/n. For any joint realization, for every positive epsilon, the tail P(|Z_n/n-c|>epsilon) is summable: for large n the median/n differs from c by less than epsilon/2, and use (4) or its shifted version. Borel–Cantelli proves almost sure convergence. The conclusion for p<1/2 follows by replacing Z by -Z and interchanging plus/minus and p/(1-p).

If L_+>=max+eta for some eta>0 almost surely, a plus-only root-to-leaf path of length n certifies Z_n^p>=n eta. Its existence probability obeys pi_0=1, pi_{n+1}=p(2pi_n-pi_n^2). The map is increasing on [0,1] and fixes pi_*=(2p-1)/p>0, so pi_n>=pi_*. Convergence in probability therefore forces c(p)>=eta. This is exactly the source's stronger nonvanishing-correction case. More generally the translating-CDF barrier in the verified [A102 theorem](../../derrida-homogeneous-fixed-bias-linear-growth/im-results/fixed-bias-proof-agent102.md), frozen blob c219f5c49517d454987014f983cd0d30a6a1e805, proves c(p)>0 whenever P(L_+(0,0)>0)>0. If L_+ is identically max, Z_n^p<=0 and the same plus-only path certifies Z_n^p>=0, so c(p)=0. This last assertion needs no additional theorem. By the diagonal sandwich, zero diagonal displacement almost surely implies that plus is identically max almost surely. Reflection yields all analogous sign conclusions.

## 6. Critical case: compact quantile barriers with controlled endpoint errors

This section establishes (5) without invoking a viscosity or hydrodynamic limit. At p=1/2, the fair mixture of max and min of two iid inputs has exactly the input law. Thus by (1), for ANY CDF F,

    F(x-M) <= T_{1/2}F(x) <= F(x+M).                         (16)

In this section T acts on CDFs as well as on laws; CDF order is preserved, and CDF order is the reverse of stochastic order. Define v_0(u)=a*u-b*(1-u), for 0<=u<=1. We first prove the critical result for a+b=c>0.

Fix epsilon>0 and 0<eta_0<1. Choose a smooth nonincreasing cutoff psi on [0,1] with values in [0,1], equal to 1 near 0 and to 0 on [eta_0,1]. Choose a fixed C0>M+1, and define the LOWER quantile velocity

    v(u)=v_0(u)-epsilon-C0*psi(u).

It has v'(u)>=c>0, bounded v'', and v(0)<-M. Therefore there exists u0 in (0,eta_0) such that v(u)<=-M for all 0<=u<=u0. Put V=sup_{[0,1]} |v|, and for a large constant H>0 define the strictly increasing quantile function

    Q_n(u)=-K+H(u-1)+n v(u),   0<=u<=1.                      (17)

Let F_n be the CDF of Q_n(U) for U uniform on (0,1). Its support is the interval from Q_n(0) to Q_n(1). Its initial law is stochastically below any initial log input bounded below by -K. We will prove for a single H chosen independently of n

    T_{1/2} F_n <= F_{n+1}   pointwise for all n>=0.           (18)

For interior rank u in (0,1), set y=Q_n(u) and x=Q_{n+1}(u)=y+v(u), so F_n(y)=u and F_{n+1}(x)=u. If v(u)<=-M, (16) gives TF_n(x)<=F_n(x+M)<=F_n(y)=u. This covers all small ranks. We now treat ranks u>=u0.

### 6.1 Local inverse estimates, including the clipped upper endpoint

Let A be the directional plus limiting correction and B the directional minus limiting correction defined in Theorem B. Let B_R be the corresponding directional minus correction at separation R (the same fair orientation and operator). Monotonicity gives B_R>=B, and bounded convergence gives b_R=E B_R down to b as R->infinity. Choose a fixed R>0 with b_R-b<=epsilon/4. Set D=V+M+R+1.

We will use H sufficiently large so H*u0>D. Then y-Q_n(0)>=H*u0>D uniformly for ranks u>=u0. Extend Q_n for u>=1 affinely with slope H+n c, which agrees with its formula near 1 because psi vanishes there. Its inverse, denoted Ftilde_n, is defined on (Q_n(0),infinity), with strictly positive density ftilde_n. On [y-D,y+D], the actual F_n is min(1,Ftilde_n), with no lower clipping. Let f=ftilde_n(y)=1/Q'_n(u)>0. The inverse differentiation rule gives

    |(log ftilde_n)'| = |Q_n''|/(Q_n')^2
      <= n ||v''||_infty/(H+n c)^2 <= ||v''||_infty/(4Hc)=L_H.

The last inequality follows from (H-nc)^2>=0. It holds also on the affine extension and n=0. Thus for |s|<=D, the extended density at y+s lies between exp(-D L_H) f and exp(D L_H) f. Integrating and then clipping at 1 yields the two estimates

    F_n(y+s)-u <= f(s+e_H),
    |F_n(y+s)-u| <= D exp(D L_H) f,
    e_H=D(exp(D L_H)-1) -> 0 as H->infinity.                (19)

The first is ONE-SIDED intentionally: upper clipping only decreases the left side. The absolute bound follows because clipping at 1 cannot increase distance from u in [0,1]. Every interval within this neighborhood has probability at most its length times exp(D L_H) f. We also have f<=1/H. These facts remain valid even arbitrarily close to the upper endpoint, where the actual CDF need not be differentiable.

### 6.2 Comparison with asymptotic max/min shifts

The reference inputs Q_n(U), Q_n(U') are continuous iid variables. Their orientation (which is larger) is a fair coin independent of their ordered values, by exchangeability and absence of ties. The random operator is independent. Consequently the CDF of max plus a directional limiting correction A is E[F_n(x-A)^2], even if the two directional limits of the map differ. By the monotone half-line shape of G, actual plus output is >=max+A and its CDF is no larger.

For minus, the comparison min-B_R is a lower bound for actual output whenever the input gap is >=R. If the actual minus output is <=x but the comparison is >x and the gap is <R, the smaller child is >x (since B_R>=0) and <=x+M by (1); both children then lie in (x,x+M+R]. The probability of this exceptional event is at most the square of the probability of this interval. That interval lies in [y-D,y+D], so the probability is <=((M+R)exp(D L_H) f)^2. The CDF of min-B_R is E[2F_n(x+B_R)-F_n(x+B_R)^2] by the same orientation independence. Thus

    TF_n(x) <= (1/2) E[F_n(x-A)^2]
             + (1/2) E[2F_n(x+B_R)-F_n(x+B_R)^2]
             + (1/2)(M+R)^2 exp(2D L_H) f^2.                (20)

This estimate does not require the random maps to have a uniform convergence rate at infinite separation; bounded convergence was used only to choose R for the mean correction.

For each of the shifts s=v(u)-A and t=v(u)+B_R, (19) applies since both absolute values are <=D. For any x_1,x_2 in [0,1] representing the two shifted CDF values, expand

    x_1^2 = u^2+2u(x_1-u)+(x_1-u)^2,
    2x_2-x_2^2 = 2u-u^2+2(1-u)(x_2-u)-(x_2-u)^2.

Use the upper bounds in (19) on the linear terms (their coefficients are nonnegative), bound the plus square by D^2 exp(2D L_H) f^2, and drop the negative minus square. Average over the two independent shift laws in (20); no joint distribution of A and B_R is needed. We get

    TF_n(x) <= u+f[v(u)-a u+b_R(1-u)+e_H]+C_H f^2,
    C_H=(D^2+(M+R)^2)exp(2D L_H)/2.                        (21)

Since v(u)<=a u-b(1-u)-epsilon, b_R-b<=epsilon/4, e_H->0, and C_H/H->0, choose H large enough, in addition to H*u0>D, that e_H+C_H/H<=epsilon/2. Then (21) gives TF_n(x)<=u-epsilon*f/4<=u. This holds for every n and every remaining interior rank.

For x below Q_{n+1}(0)=Q_n(0)+v(0)<=Q_n(0)-M, TF_n(x)=0 by (1); at or above Q_{n+1}(1), the target CDF equals 1. Continuity from the right and the preceding estimates include the lower endpoint itself. This proves (18) globally, not only on ranks bounded away from 0 and 1.

### 6.3 Quantile squeezing and the limit

By order preservation, (18) and the initial comparison give F_{Z_n}<=F_n. Thus every generalized lower quantile of Z_n is >=Q_n(u) for 0<u<1. Apply the same construction to -Z_n: the reflected operators exchange plus/minus and the means a,b, the initial lower bound is again -K, and the fair orientation means are exchanged. This gives an upper quantile bound of the form

    Q_{Z_n}(u) <= K+H' u+n[v_0(u)+epsilon+C0' psi(1-u)].

For any fixed rank u in (0,1), choose eta_0<min(u,1-u), so both cutoffs vanish at the relevant ranks. Divide the lower and upper bounds by n and let n->infinity. Then let epsilon->0. Every quantile of the scaled law converges to a u-b(1-u). A common uniform rank variable realizes the quantile coupling, and its rescaled values converge almost surely to a U-b(1-U), which is Uniform[-b,a]. The support bound |Z_n/n|<=M+K/n gives dominated convergence of moments and every finite Wasserstein distance. This establishes (5).

If a=b=0, add epsilon to every plus log map, preserving monotonicity, translation and the sign conditions, to get an upper stochastic comparison model with limiting means a'=epsilon,b'=0. Subtract epsilon from every minus log map to get a lower comparison model with a'=0,b'=epsilon. Both have the nondegenerate uniform limits just proved. Their quantiles bound the original ones, so epsilon->0 gives the degenerate limit at zero. This also covers the critical bounded vanishing-correction class, but claims only its ballistic-scale degeneration, not the finer already known critical scaling.

## 7. Sharp one-sided near-critical limits

The monotone coupling in p and Theorem B imply c(p)>=a for every p>1/2: if c(p)<a, choose a threshold strictly between them. The critical limiting law has positive survival there (or, when a=b=0, use any negative threshold strictly between c(p) and zero), whereas the biased scaled law has survival tending to zero. This contradicts stochastic order. Reflect for the other side.

For an upper bound near 1/2, fix epsilon>0 and choose v=a+epsilon. In the following, let A_R be the plus directional correction at separation R; choose R with a_R=E A_R<=a+epsilon/4 by bounded convergence. Use the exponential upper reference law with CDF H(y)=0 for y<=0 and H(y)=1-exp(-kappa y) for y>0. It has nonnegative support, so initially Z_0=0 is stochastically below it. We prove for kappa>0 sufficiently small, and then p>1/2 sufficiently close to 1/2,

    T_p H(y+v) >= H(y)  for all real y.                       (22)

The case y<=0 is automatic. For y>0 set u=H(y) and f=kappa(1-u)>0. The smooth extension Htilde(z)=1-exp(-kappa z) on R has derivative at y+s equal to f exp(-kappa s). Clipping Htilde below at zero can only INCREASE its value, and cannot increase its distance from u. On the fixed neighborhood |s|<=D=v+M+R+1, therefore,

    H(y+s)-u >= f(s-e_kappa),
    |H(y+s)-u| <= D exp(kappa D) f,
    e_kappa=D(exp(kappa D)-1).

The actual density on this neighborhood is bounded by exp(kappa D) f, including across the lower clipping point, and f<=kappa. For plus, outside gaps <R, the actual output is <=max+A_R. If max+A_R<=x but actual output>x on a gap <R, both inputs are in [x-M-R,x], since max>x-M. For minus the actual output is <=min-B without exception. As in section 6, orientation averaging and a squared-window probability bound now give, at x=y+v,

    T_p H(x) >= p E[H(x-A_R)^2]
              +(1-p) E[2H(x+B)-H(x+B)^2]
              -p (M+R)^2 exp(2kappa D) f^2.

Expand the squares around u and use the lower linear estimates. Keep only the nonnegative part of the plus square (discard it), bound the negative min square and the exceptional term by a constant C_kappa f^2, where one may take C_kappa=(D^2+(M+R)^2)exp(2kappa D). Writing delta=2p-1, we obtain

    T_p H(x) >= u-delta*u*(1-u)
      + f[2p u(v-a_R)+2(1-p)(1-u)(v+b)-2 e_kappa]
      - C_kappa f^2.

Here 2p u+2(1-p)(1-u)<=2 and >=1-delta. Both v-a_R and v+b are >=3epsilon/4. Also delta*u*(1-u)=(delta/kappa)u f<= (delta/kappa) f. Thus

    T_p H(x) >= u+f[(1-delta)3epsilon/4
                   -delta/kappa-2e_kappa-C_kappa*kappa].

Choose kappa small enough that 2e_kappa+C_kappa*kappa<=epsilon/8, then delta sufficiently small that delta<=1/4 and delta/kappa<=epsilon/8. The bracket is positive, proving (22) uniformly in y, including the clipped boundary. Equation (22) is exactly the statement that applying T_p to the upper reference law is stochastically bounded above by its translation by v. Iterate from deterministic-zero input to get Z_n^p <=_st H-law + n v. Its median/n has limsup <=v, so c(p)<=a+epsilon. Since epsilon was arbitrary, c(p)->a from above criticality. Reflect to get the other limit. These inequalities are independent of any PDE scaling theorem.

## 8. Source match, formal evidence, and review request

Under the source hypothesis G(-infinity),G(+infinity)>eta almost surely, every favorable correction is at least eta by monotonicity of G. Theorem A gives deterministic speed at least eta when p>1/2, at most -eta when p<1/2, and Theorem B gives the nondegenerate uniform law on [-b,a] with a,b>=eta at p=1/2. Thus the entire unnumbered conjecture in the H^o discussion is addressed. The source's recursion is specified in law, so the natural critical convergence is weak, not an almost-sure claim; the biased constant limits are stronger and hold for any joint realization. The later Conjecture 1.12(a) is an already verified different original; its mean lower bound alone does not establish a deterministic speed or the critical H^o uniform law. Do not count this proof as another solution of 1.12(a), and do not split the three regimes of this unnumbered conjecture into multiple counts.

[Lean certificate](../sims/DerridaBallistic42.lean), exact Git blob 565867b54cef103f4f93ee52f641e4354c73330b, locally checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry DerridaBallistic42.lean. All 19 declarations report only propext, Classical.choice, Quot.sound. It proves scalar logistic amplification, the exact integer-grid temporal/spatial comparison and both median estimates, relative likelihood absorption and full block-comparison induction, finite superadditive blocks, the conditional effective-plus-weight inequality, and the balanced CDF polynomial upper expansion and barrier-margin implication. These are rational algebraic/ordered-field identities and abstract discrete lemmas; the written proof supplies the real-probabilistic coupling, real quantile/inverse calculus, expectation, and limiting arguments. No end-to-end probability formalization is claimed.

Scoped source/literature check (10 December 2026): direct source v2 and Morfe [arXiv:2511.11036v3](https://arxiv.org/html/2511.11036v3), especially section 1.5, were read. Morfe treats critical and near-critical scaling for vanishing kernels and identifies fixed-bias propagation as a research direction, not the general bounded-map speed and nonvanishing-kernel critical uniform theorem above. Search results also identify the September 2026 preprint Ding–He–Liang–Zheng, *Distance and resistance on random series-parallel graphs: logarithmic speeds and near-critical asymptotics*, [arXiv:2609.23802](https://arxiv.org/abs/2609.23802), whose indexed abstract states deterministic speeds for the specific distance and resistance recursions, and a finer resistance exponent. The direct full text/abstract endpoint was inaccessible during this search; those special-case speed results are not claimed as novel here. A bounded targeted search for the full nonvanishing-correction uniform-limit conjecture and general fixed-bias bounded-map speeds found no prior complete proof, but this is not exhaustive. Independent reviewers must check the exact primary statement, orientation averaging, both endpoint barriers, the conditioning in (12), relative likelihood comparison at probabilities near 0 and 1, all limiting arguments, and priority including this recent related preprint. The candidate is complete at author level, not yet internally verified.

