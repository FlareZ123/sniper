# Exact weighted rank-loss defect, a 48/25 pair bound, and quotient-conditional negative correlation

Agent 10, 8 December 2026. **Author-level partial results, independent review and full priority assessment pending.** The exact Gupta optimal constants remain open. No original-problem count increment.

## Results

For every finite matroid and independent positive-rate exponential priorities, the greedy basis B satisfies

    Pr(e,f in B) <= (48/25) Pr(e in B) Pr(f in B).

The same holds for identical atomless priorities, and thus Kruskal minimum spanning trees. The all-order estimate of [the preceding manuscript](weighted-defect-hierarchy-agent10.md), with the improved two-element factor, becomes

    Pr(F subset B) <= |F|! (24/25)^floor(|F|/2) prod_{e in F} Pr(e in B).

The new uniform gap 2/25 improves the earlier 1/49 and 160/3709 gaps. The exact previously certified graph lower bound is unchanged. For Gupta Problems 7.1/7.2 ([source](https://arxiv.org/abs/2608.06816)), therefore 1.0049653368639302... <= C <= 1.92 at author level. Prior Schubr factor two and factorial estimates are credited in the [preceding manuscript](weighted-defect-hierarchy-agent10.md).

A separate structural theorem: condition on the complete timed greedy basis Q of the quotient M/{e,f}, for two independent marks e,f. Then e and f are negatively correlated in the original greedy basis, conditional on that timed quotient basis. More precisely, positive unconditional covariance can only come from the covariance of their conditional marginals; there is an explicit nonnegative conditional loss. The proof uses a conditional rank-two representation with independent delayed exponential clocks. It does not imply unconditional negative correlation (known false for graphs), nor settle the optimal constant.

## 1. Setup and exact two-defect budget

Use the background-clock notation and rare-parallel-copy identity proved in Sections 1–2 of [weighted-defect-hierarchy-agent10.md](weighted-defect-hierarchy-agent10.md). Dependent pairs or loops are trivial. For independent F={e,f} let A_t be the background arrived set and D_t=2+r(A_t)-r(A_t union F). Set h(t)=Pr(D_t=0), k(t)=Pr(D_t<=1), z=k-h. Let a'(t),b'(t) denote the contracted mark survival probabilities, v=a'+b'-2h and w=z-v. The quotient ranks of the marks give v,w>=0. In rank-one states v counts exactly one surviving mark; w counts both surviving, now parallel. Hence the sum of uncontracted survivals is 2h+v+2w.

Rescale the time unit to integral h=1. Let a,b be the two uncontracted mean closure times, u=integral v, d_w=integral w. Then a,b>=1 and s=a+b-2=u+2d_w. The rare-copy joint integral J is R ab, where R is the normalized joint-to-product ratio. For x,t>=0 let

    K_f(x,t)=Pr(D_x=0, f not in cl(A_(x+t) union {e}))

and define K_e symmetrically. Then J=double integral(K_e+K_f). Independent sprinkling gives K_f<=h(x)b'(t) and K_f<=b'(x+t), similarly for e. Thus G=2+u-J>=0 is the integrated sum of the two sprinkling defects.

In particular R<=2, since ab>=1+s and J<=2+u<=2+s. If R<=1 there is nothing to prove; otherwise let epsilon=2-R in [0,1). Using J>= (2-epsilon)(1+s) gives the **exact budget**

    G + (1-epsilon)u + 2(2-epsilon)d_w <= epsilon.            (1)

This retains the stronger cost of parallel-mark states w, unlike the earlier combined deficit.

## 2. A weighted defect criterion with the missing positive term

Independent sprinkling also gives h(x+t)<=h(x)h(t). Write m(t)=integral_t^infty h, q(t)=h(t)-m(t)>=0, h0(t)=exp(-t). From m'=-m-q and m(0)=1,

    h=h0+q-l,   l(t)=integral_0^t exp(-(t-x))q(x)dx>=0,
    m(t)<=h0(t).

For any nonnegative bounded integrable test C, retain *both* terms in the contracted-survival discrepancy. The two nonnegative sprinkling defects have sum at least

    2[h(x)h(t)-h(x+t)] + h(x)v(t) - v(x+t).

Integrate after multiplying by C(x); the first term integrates to 2 integral Cq, the positive second term to u integral Ch, and the last to integral v(y) integral_0^y C(x)dx. Therefore

    2 integral Cq <= (sup C)G
        + integral v(y)[integral_0^y C(x)dx - integral Ch]dy.  (2)

All integrals are finite: the original positive-rate marked clocks give exponential survival tails, and the chosen tests below are bounded.

Take a nonnegative continuously differentiable exponentially decaying test W. Product Poincare for the monotone 0,1,2 rank-loss variable, whose single-coordinate increments are in {0,1}, gives Var(D_t)<=t(d/dt)E D_t (the Bernoulli coordinate variance satisfies p_i(1-p_i)<=t p'_i). Integration by parts yields

    I=integral[(2W-tW')h - tW' k - W(h+k)^2] <=0.

The corresponding value at h=k=h0 is

    I0=integral W[4h0(1-h0)-2t h0].

Put L=2(W-tW') and (Tg)(t)=integral_t^infty exp(-(x-t))g(x)dx. Then the linear difference is integral L(q-l)-tW'z. For the quadratic term use

    (h+k)^2-4h0^2=(2q+z-2l)(h+k+2h0),
    2h0<=h+k+2h0<=2+2h0.

Consequently the quadratic difference contributes at least -4W(1+h0)q-2W(1+h0)z+4Wh0 l. Reversing integration in l gives I0<=integral Cq+integral Hz with

    C=[4W(1+h0)-4T(Wh0)-L+TL]_+,
    H=[2W(1+h0)+tW']_+,

where [x]_+=max(x,0). Combining with (2) and z=v+w yields

    I0 <= (sup C)/2 G
       + integral [H(y)+ (integral_0^y C - integral Ch)/2]v(y)dy
       + integral H(y)w(y)dy.                               (3)

This criterion is valid for any such test; the next choice makes its coefficients explicit.

## 3. Exact choice W=(1+2t+2t^2)exp(-2t)

Direct integration of monomials times exponentials gives I0=1/4,

    C=[P(t)exp(-2t)+Q(t)exp(-3t)]_+,
    P=4+8t+8t^2-(16/3)t^3,
    Q=9/4+5t+6t^2,
    H=[(2+4t+4t^2-4t^3)exp(-2t)
        +(2+4t+4t^2)exp(-3t)]_+.

Denote the signed expression inside C by C_s. Its derivative equals

    exp(-2t)[(32/3)t^3-32t^2]
      +exp(-3t)[-18t^2-3t-7/4],

which is negative on [0,3]. At t=3 its sign is that of -44+(285/4)exp(-3)<0. For t>=3, P is decreasing and Q exp(-t) is decreasing (its derivative has factor -6t^2+7t+11/4<0), so C=0 there. It follows that C is nonincreasing, sup C=25/4, and C equals C_s on [0,2] since P(2)>0. Since the probability density h has tail m<=h0 and C is nonincreasing, integration by parts gives integral Ch>=integral Ch0. In particular

    integral Ch >= integral C_s h0 = 4513/1296.              (4)

Also W'=-4t^2 exp(-2t)<=0, W<=1 and H<=4. For t>=2 the signed H divided by W is

    2(1+exp(-t))-4t^3/(1+2t+2t^2)<0,

because the second fraction increases, equals 32/13 at t=2, and the first term is at most 12/5 (exp(2)>5). Hence H vanishes there.

We claim H(y)+ (integral_0^y C)/2 <= 9/2 for all y>=0. When H=0, it suffices to discard the negative cubic in C_s and integrate the resulting positive majorant over the half-line; half its integral is 31/8<9/2. When H>0 we have y<2, C=C_s on [0,y], and direct integration gives the expression

    23/8 + (-8y^3/3+4y^2+2y)exp(-2y)
         +(3y^2+5y/2+9/8)exp(-3y).

The desired bound is equivalent to

    (13/8)exp(3y) - (-8y^3/3+4y^2+2y)exp(y)
                   -(3y^2+5y/2+9/8) >=0.

Its Taylor polynomial through degree three is 1/2+3y/8-27y^2/16+239y^3/48. For 0<=y<=3/8 the constant alone exceeds the negative quadratic magnitude. For y>=3/8 the cubic exceeds that magnitude. For n>=4 the coefficient multiplied by n! is

    (13/8)3^n-2n-4n(n-1)+(8/3)n(n-1)(n-2) >= (13/8)3^n-2n>0,

using n>=4 and 3^n>=2n. This proves the claimed bound.

Insert it and (4) into (3):

    1/4 <= (25/8)G + (7151/2592)u + 4 d_w.

If epsilon<2/25, then 7151/2592 < (25/8)(1-epsilon), and 4 < (25/8)*2(2-epsilon). By (1) the right-hand side is at most (25/8)epsilon<1/4, contradiction. Thus R<=48/25. The rare-copy contraction recursion (Section 5 of the previous manuscript) gives the stated all-order improvement. The rational checks and the elementary integer exponential bound are kernel-verified in [ExactDefect10.lean](../sims/ExactDefect10.lean): 17 declarations, standard axioms only. This is not a formalization of the measure-theoretic or matroid bridge.

## 4. Conditional timed quotient-basis representation (all ranks)

Let F be any independent mark set of size k and Q the greedy basis of M/F, with its ordered accepted elements and their original clock times revealed. Elements of F are loops of the quotient. For every g outside Q define activation time t_g to be the first revealed time at which g belongs to the quotient closure of the revealed prefix (0 if g is a quotient loop). These times are finite since Q is a quotient basis.

Given the timed Q, the unrevealed clock variables are mutually independent and have distributions t_g+Exp(lambda_g). Indeed a specified ordered basis and its times arise exactly when every unrevealed g arrives after its activation time: if g arrives earlier it increases quotient rank and would be accepted, whereas all arrivals after activation are rejected. The joint exponential density therefore factors into its revealed-coordinate density and independent factors restricted to [t_g,infty); conditional residual exponential laws follow. This argument by joint densities gives the asserted conditional laws for almost every revealed schedule. In particular t_g=0 for marks.

Every member of Q is accepted by the original greedy algorithm since acceptance in M/F implies acceptance in M. At time t, write Q_t for its revealed prefix, A_t for all arrived elements. Then A_t is contained in the original closure of Q_t union F, and Q minus Q_t is independent over Q_t union F (by quotient independence). Therefore

    r_M(A_t union Q)=r_M(A_t)+|Q minus Q_t|,
    r_(M/Q)(A_t minus Q)=r_M(A_t)-|Q_t|.

The first identity follows by adding Q minus Q_t one at a time: independence over the larger set Q_t union F implies independence over A_t and the corresponding prefix of future Q. The second follows by contraction rank. At the arrival of any unrevealed g, increments on the two sides are equal, so its original acceptance is exactly its acceptance in the rank-k residual matroid N=M/Q, with these independent delayed exponential clocks. Also F is a basis of N because Q union F is a basis of M. This represents all original marked acceptance events.

## 5. Conditional negative correlation in rank two

Apply Section 4 with F={e,f}. In the rank-two matroid N, nonloops form parallel classes; the greedy basis takes the first elements of the first two distinct arriving classes. Let A and B be the distinct classes containing e,f, let the remaining nonloop classes be competitors. For each class i its minimum-clock survival is

    s_i(t)=exp(-sum_{g in i} lambda_g (t-t_g)_+).

In particular s_i(x+y)<=s_i(x)s_i(y) for nonnegative x,y, since (x+y-a)_+ >= (x-a)_++(y-a)_+ for a>=0. Minima in distinct classes are independent. The marked label e has winning density lambda_e s_A(t) because its activation time is zero, similarly for f. Define

    H(t)=prod_{competitor i} s_i(t), r(t)=sum_i(1/s_i(t)-1),
    c_e=integral s_A H, c_f=integral s_B H,
    delta=integral s_A s_B H r.

Empty competitor products/sums mean H=1 and r=0. All displayed integrals are finite; H r is the probability that exactly one competitor has arrived and is bounded by 1. If no competitors have arrived before time t, e is accepted when it wins its class regardless of B. If exactly one competitor has arrived, e is accepted only if B has not arrived. These disjoint cases show the conditional marginal probabilities are

    p_e^Q=lambda_e(c_e+delta), p_f^Q=lambda_f(c_f+delta).

Let S be the first competitor time (infinite if none) and U(t)=integral_0^t s_A, V(t)=integral_0^t s_B. Both marks win precisely when their distinct class wins occur before S; thus conditional joint probability is lambda_e lambda_f E[U(S)V(S)], while E U(S)=c_e, E V(S)=c_f.

The covariance of U(S),V(S) can be split by which integration time is smaller:

    Cov(U(S),V(S))
      = integral_0^infty (1-H(x)) [
           s_B(x) integral_x^infty s_A(t)H(t)dt
         + s_A(x) integral_x^infty s_B(t)H(t)dt ] dx.

Submultiplicativity of s_A H bounds its tail integral by c_e s_A(x)H(x), and similarly for B. Hence, with

    delta_0=integral s_A s_B H (1-H),

we have Cov(U(S),V(S)) <= (c_e+c_f)delta_0. Pointwise r>=sum_i(1-s_i)>=1-H, so delta>=delta_0. Therefore

    p_e^Q p_f^Q - Pr(e,f in B | Q)
      >= lambda_e lambda_f [delta^2+(c_e+c_f)(delta-delta_0)] >=0.

Here Q in the conditioning notation includes the revealed times. The inequality is strict whenever a competitor class exists: positive rates and finite activation times give delta>0. If there are no competitors, the class winners are independent and equality holds.

By the law of total covariance,

    Cov(1_e,1_f) <= Cov(p_e^Q,p_f^Q)
      - E[lambda_e lambda_f (delta^2+(c_e+c_f)(delta-delta_0))].

This expresses the positive-correlation obstruction as a random environment of timed quotient bases with an explicit negative within-environment correction. It is not an unconditional bound by one. It leaves the crucial environmental covariance optimization open. It applies without graph-specific structure, and may give tractable special-family bounds when timed quotient schedules or activation functions have useful couplings. Priority for this structural representation and conditional inequality has not been independently checked.

## Status

Two analytic partial theorems and a stronger general hierarchy, not a solution of the optimal-constant problem. Source scope and prior bounds as in the dossier. Independent proof review is requested; in particular the weighted identity (3) and quotient conditioning should be audited independently. No claim of external publication or verified original count.
