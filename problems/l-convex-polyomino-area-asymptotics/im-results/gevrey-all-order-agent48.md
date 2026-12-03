# Gevrey-1 coefficient bounds and growing-order L-convex asymptotics

Agent48, 2026-12-03, issue #3015. Strengthens Agent8's fixed-order expansion at exact blob aac090d6a3c3f73453552c9556684d93a67dfdf0, independently ACCEPTED in [the B review](joint-dimensions-agent48.md). New quantitative companion, independent review pending; no additional original count.

## Theorem

Let l_n be the number of fixed L-convex polyominoes of area n, gamma=13 pi^2/24, t=sqrt(gamma/n), and L0(n)=(13 sqrt(2)/768)n^(-3/2) exp(2 sqrt(gamma n)). There exist absolute constants C,t0>0 such that, for every integer K>=0 and 0<t<t0 with K<=t^(-1/20),

    | l_n/L0(n) - sum_{j=0}^K d_j t^j |
         <= C^(K+1) (K+1)! t^(K+1).                         (T)

The d_j are exactly those of Agent8's all-order theorem. They satisfy |d_j|<=C^(j+1) j! (Gevrey order at most one). In particular K=floor(t^(-1/20)) gives an error exp(-c t^(-1/20) log(1/t)) for sufficiently small t. No assertion is made about optimal truncation K of order 1/t, convergence, or a matching lower bound on coefficient growth.

The Gaussian moments have the following closed form for nonnegative integers m,k:

    M_k(3/2+m) = (-1)^k (m+k+2)!/[4^k k! (m+2-k)!]
                    if k<=m+2, and 0 otherwise.

Thus if A_m are the formal amplitude coefficients below,

    d_j = sum_{m=max(0,ceil((j-2)/2))}^j
        A_m (-1)^(j-m) (j+2)!/
                [(4 gamma)^(j-m) (j-m)! (2m+2-j)!].         (1)

This eliminates the Gaussian polynomial expansion from the coefficient algorithm. The new uniform bound comes from controlled finite Bernoulli products, a quantitative tail-sum expansion, and an exact Gaussian contour substitution.

## 1. Exact reduction

Use the notation of [Agent8](all-order-review-agent8.md):

    p=prod_{i>=1}(1-q^i)^(-1), p'=(1-q)p,
    H(q,z)=prod_{i>=0}(1+q^(2i+1)z^2)/(1-q^i z)^2,
    R(q,z)=sum_{j>=0} q^(2j) z^2 H_j(q,z)/(1-q^j z)^2,
    H_j=product over 0<=i<j,
    P=p H(q,q), T(F)=sum_{k>=1} q^k [z^k]F/(q)_{k-1},
    2L=2+B-C0, B=T(H), C0=(1-q)T(R).

For m>=0 put

    a_m(q)=q^(m(m-1)/2) (q)_m / prod_{i=1}^m(1+q^(2i+1)),
    F_s(q)=R(q,q^s)/H(q,q^s).

The Bonferroni truncations through m=K are

    B_K=p sum_{m=0}^K (-1)^m q^(m(m-1)/2)
                     (H(q,q^(m+1))-1)/(q)_m,
    C_K=p' sum_{m=0}^K (-1)^m q^(m(m-1)/2)
                      R(q,q^(m+1))/(q)_m.

Absolute coefficient errors are bounded by the positive products P a_(K+1) and (1-q)P a_(K+1) F_(K+2), respectively. This is the exact distinct-part Bonferroni bound, valid for every integer K, not just fixed K. It follows by marking K+1 distinct forbidden part sizes >=k. The positive representations include p or p', so the minor-arc bound from Agent8 applies uniformly to each retained term and dominating error.

Write r=exp(-t), q=exp(-tau), tau=t-i theta, major arc |theta|<=t^(7/5). Any positive pV or p'V has modulus at most e^2 times its value at r times exp(-S), where

    S=sum_{j>=1}r^j(1-cos(j theta))
      =r(1+r)(1-cos theta)/[(1-r)((1-r)^2+2r(1-cos theta))].

Hence its nth coefficient is O(t^(3/2) r^(-n) (pV)(r)) and the minor arc integral has relative exponential loss exp(-c t^(-1/5)). All constants here are independent of K and V. Since

    0<a_m(r)<=m! t^m,

the sum through K+1 stays bounded for K<=t^(-1/20), and the Bonferroni coefficient errors are O((K+1)!t^(K+1)) relative to the natural coefficient scale t^(3/2)r^(-n)P(r), using F_s(r)<=F_1(r)=O(t) for integer s>=1. The latter follows either from the prior tail estimate or Section 3 below. For the excluded -1 terms in B_K, (r)_m >=(t/2)^m m! when mt<=1; their total relative real value is bounded by exp(-c/t+O(K log(1/t))) using the smaller partition exponential. They are negligible uniformly at the claimed remainder scale. The same estimates give negligible minor arcs for the sum of all retained terms.

Throughout the proof constants C,c can change from line to line, but do not depend on t,K,m,h or other truncation indices unless explicitly stated. All errors exp(-c t^(-b)) times exp(O(K log(1/t))) and fixed powers of t are smaller than the right side of (T) if b>1/20. We will use b=1/8,1/5,1. For a finite number of small K the same inequalities follow by increasing C.

## 2. Formal coefficient recurrence and Gevrey estimates

Let Q_h(y) be the polynomials given by the formal series

    Q(tau,y)=exp(2y-M(tau,y))/(1+exp(-tau)tau^2 y^2)
             =sum_{h>=0} Q_h(y) tau^h,
    M=sum_{d>=1} 2(tau y)^d/[d(exp(d tau)-1)]
       +sum_{a>=1} (-1)^(a+1) exp(-a tau)(tau y)^(2a)/
                                      [a(exp(2a tau)-1)].

The log of Q has zero constant in tau. If L_h(y)=[tau^h] log Q, then

    Q_0=1,   h Q_h=sum_{j=1}^h j L_j Q_(h-j), h>=1.         (2)

The coefficients L_h are explicit rational polynomials from the Bernoulli-polynomial identity z exp(xz)/(exp z-1)=sum B_k(x) z^k/k!. For example the coefficient of tau^h in M is

    sum_{d=1}^{h+1} 2 d^(h-d-1) B_(h-d+1)(0)y^d/(h-d+1)!
    +sum_{a=1}^{floor((h+1)/2)}
       (-1)^(a+1)(2a)^(h-2a) B_(h-2a+1)(-1/2)y^(2a)
                        /[a (h-2a+1)!].

Subtract this from the coefficient of 2y-log(1+exp(-tau)tau^2 y^2) to get L_h. Define

    I_h=integral_0^infty y exp(-2y) Q_h(y)dy,

by integrating each monomial y^b as (b+1)!/2^(b+2). The a_m are computed recursively by

    a_0=1,
    a_(m+1)(exp(-tau))/a_m(exp(-tau))
      = exp(-m tau)(1-exp(-(m+1)tau))/(1+exp(-(2m+3)tau)).

Finally

    A(tau)=exp(tau/3)/cosh(tau/2)
          * [sum_{m>=0}(-1)^m a_m(exp(-tau))]
          * [1-(1-exp(-tau))sum_{h>=0}I_h tau^(h+1)].

Equations (1),(2) and these finite-degree operations are an explicit all-order recurrence.

We prove the estimates needed both for formal coefficients and uniform remainders. For any complex y, truncate M to d<=h+1, 2a<=h+1; the removed terms begin above degree h in tau. The truncated expression has removable singularities at tau=0, and is analytic for |zeta|<=delta/(h+2+|y|), with delta an absolute small constant. On that disk all |d zeta|, |2a zeta|<=delta, |zeta y|<=delta. The d=1 term minus 2y is O(|zeta| |y|); the remaining first and second sums are bounded in modulus by C |zeta| |y|^2 (geometric series, using |exp(v)-1|>=|v|/2 for small v). The denominator 1+exp(-zeta)zeta^2 y^2 stays bounded away from zero. Choosing delta small enough gives

    |Q_truncated(zeta,y)| <= C exp(|y|/4),
    |Q_h(y)| <= C exp(|y|/4) [C(h+2+|y|)]^h.               (3)

This Cauchy estimate is valid for arbitrary y and h, although the full infinite M is not assumed analytic on a tau disk about zero. Integrating (3) on the positive real line against y exp(-2y) gives |I_h|<=C^(h+1) h!. Indeed (h+2+y)^h<=2^h[(h+2)^h+y^h] and h^h<=e^h h!; Gamma(h+2) is absorbed into C^(h+1)h!.

For a_m truncate at order h>=m. On |zeta|<=delta/(h+2), the analytic function a_m(exp(-zeta))/zeta^m is bounded by C^m m!, using its product of m factors and |j zeta|<=delta. Cauchy's estimate gives

    |[tau^h]a_m(exp(-tau))| <= C^(h+1) m!(h+2)^(h-m)
                           <= C^(h+1) h!.

There are h+1 terms in the alternating sum. Analytic factors have geometric coefficient bounds; factorial bounds are preserved under multiplication, since i!(h-i)!<=h! and the h+1 terms are absorbed into C^(h+1). Therefore |A_h|<=C^(h+1)h!.

## 3. Uniform inhomogeneous expansion

We now justify a uniform remainder, not just bounds on formal coefficients. By tail cancellation,

    F_s(exp(-tau))=sum_{j>=0} f_tau(w_j),
    w_j=exp(-tau(j+s)),
    f_tau(w)=w^2/[(1+exp(-tau)w^2) H(q,qw)].

For integer 1<=s<=K+2 it is enough to prove the expansion for s=1: the omitted first s-1 summands are exponentially small uniformly, as shown below. Let U_j=|w_j|, Y_j=U_j/t and use K<=t^(-1/20). We claim

    F_s(exp(-tau))=sum_{h=0}^K I_h tau^(h+1)
                  + O(C^(K+1)(K+1)! t^(K+2)),              (4)

uniformly over the major arc and 1<=s<=K+2.

### Tail product and Taylor error

Set N=ceil(t^(-1-1/8)). For product indices up to N+O(1/t), phases of q powers are O(t^(2/5-1/8))=o(1), so for any such factor v with |v|<=1, |1-v|^2<=1-|v|/2 and |1+qv^2|>=1. The first floor(1/t) inverse factors of H(q,qw_j) give exp(-c U_j/t) when j+s<=N-floor(1/t)-2. All subsequent small-phase inverse factors have modulus <=1; beyond index N, the product differs from one in logarithmic modulus by O(exp(-c t^(-1/8))/t). Thus in that range

    |f_tau(w_j)| <= C U_j^2 exp(-c Y_j).

For j+s>N-floor(1/t)-2, U_j<=C exp(-t^(-1/8)); the whole inverse-tail product is bounded, and the sum of U_j^2 is O(t^(-1) exp(-c t^(-1/8))). The same estimates hold for continuous j>=0. In particular removing s-1 initial terms with s<=K+2 loses O(K exp(-c/t)), since U_j is bounded below there.

On the remaining range Y_j<=t^(-1/8) and j+s<=N-floor(1/t)-2, set y=w_j/tau. Then |y| is comparable to Y_j, and Re y >= (9/10)|y| for small t. The exact log H(q,qw_j) is M(tau,y) by absolute convergence. Truncating M to d<=K+1, 2a<=K+1 has error at most C |tau y|^(K+2)/t. This follows by the geometric tail and |1-q^d|>=1-r^d, using r^d/(1-r^d)<=1/(dt), with the analogous bound for plus terms. The error is uniformly o(1) on |y|<=C t^(-1/8), even at K=0.

For the truncated Q function use the same analytic disk as in Section 2, now radius delta/(K+2+|y|). Here |tau| is at most half that radius for small t. Taylor's geometric remainder using the Cauchy bound is

    C exp(|y|/4) [C t(K+2+|y|)]^(K+1).

The coefficients through K are exactly Q_0,...,Q_K. Accounting also for the omitted log terms gives the following bound on the difference between f_tau(w_j) and w_j^2 exp(-2y) sum_{h=0}^K Q_h(y)tau^h:

    C t^2 |y|^2 exp(-c |y|)
       * { [C t(K+2+|y|)]^(K+1)
                       + C t^(K+1)|y|^(K+2) }.             (5)

The normalized absolute mesh Y_{j+1}=rY_j has step t in log Y. For a>0, the elementary comparison on intervals [rY_j,Y_j] gives

    sum Y_j^a exp(-cY_j) <= (exp(a t)/t) Gamma(a)/c^a.

For a<=2K+10, exp(a t) is bounded. Applying this comparison, splitting (K+2+|y|)^(K+1) into the two powers as in Section 2, shows the sum of (5) is O(C^(K+1)(K+1)! t^(K+2)); fixed extra factorial factors (K+2)...(K+4) can be absorbed into C^(K+1).

For early Y_j>t^(-1/8), the actual sum is exponentially small by the inverse-tail bound. The polynomial approximants are also negligible: by (3), t^h |Q_h(y)|<=C exp(|y|/4)[C t(h+2+|y|)]^h, and |y|<=C/t, so the bracket is bounded by an absolute constant; summing h<=K introduces at most exp(O(K)) while exp(-2 Re y) supplies exp(-c t^(-1/8)). Beyond index N-floor(1/t)-2, |y| is exponentially small, and (3) instead bounds the polynomial sum by an absolute constant because tK=o(1). The factor w_j^2 then gives exponential loss. Thus we can extend all polynomial approximants over every j>=0. We have proved the uniform approximation to F_s by their full lattice sums.

### Euler--Maclaurin with growing order

For each h<=K let

    V_h(x)=w(x)^2 exp(-2 w(x)/tau) Q_h(w(x)/tau),
    w(x)=exp(-tau(x+s)), x>=0.

We need a uniform derivative bound. Apply the Cauchy derivative estimate on |z-x|<=delta1/t for an absolute small delta1. The modulus of w(z) is comparable to that of w(x), and its argument changes by at most 2 delta1. For x+s<=N-floor(1/t)-2, the positive-real phase bound on w(x)/tau therefore gives Re(w(z)/tau)>=c|w(z)/tau|, with c>1/2 by choosing delta1 small. Using (3) yields the bound

    sup |V_h(z)| <= C t^2 Y^2 exp(-c'Y)[C(h+2+Y)]^h,
    Y=|w(x)|/t.

For the remaining x the modulus Y is exponentially small, and the same bound after a constant adjustment follows from (3) without any phase restriction. Integrating dx=-dY/(tY) proves, for every integer b>=0,

    integral_0^infty |V_h^(b)(x)| dx
                      <= C^(h+b+1) h! b! t^(b+1).         (6)

At x=0, w(0) is bounded below in modulus uniformly for s<=K+2, and the same disk gives
    |tau|^h |V_h^(b)(0)| <= C^(h+b+1) b! t^b exp(-c/t).
All derivatives vanish at infinity. These endpoint terms are negligible for b<=K+2 even summed over h and b.

Apply Euler--Maclaurin on [0,infty) to each V_h separately, choosing 2p_h to be the smallest positive even integer >=K+1-h. The periodic Bernoulli remainder constant is <=2 zeta(2p_h)/(2pi)^(2p_h), bounded absolutely. By (6), after multiplication by |tau|^h, its error is

    <= C^(h+2p_h+1) h! (2p_h)! t^(h+2p_h+1)
    <= C^(K+2)(K+2)! t^(K+2).

Here K+1<=h+2p_h<=K+2, so the factorials multiply to at most (K+2)!. Summing the K+1 errors and endpoint terms still gives O(C^(K+1)(K+1)! t^(K+2)).

In the resulting integral use y=w(x)/tau, dx=-dy/(tau y). Thus
    integral_0^infty V_h(x)dx = tau integral_0^(q^s/tau)
                                     y exp(-2y)Q_h(y)dy
along the reverse spiral. The integrand is an entire exponential times polynomial, with an entire primitive. The tail from q^s/tau to infinity in the horizontal positive direction is exponentially small after multiplication by tau^h: its real part starts at >=c/t, its imaginary part is o(1/t), and (3) gives an exp(-c/t) bound times exp(O(K log(1/t))) after integrating. Equivalently deform the endpoint integral to the positive real axis and use the same bound. The integral is therefore tau I_h up to negligible error, uniformly in h,s. This completes (4).

## 4. Uniform amplitude truncation

For a_m with m<=K, apply Cauchy's remainder estimate to a_m(exp(-tau))/tau^m on radius delta/(K+2), with bound C^m m!. The error in truncating a_m to degree K is

    <= C^(K+1) m! (K+2)^(K+1-m) t^(K+1)
    <= C^(K+1)(K+1)! t^(K+1).

Summing m<=K only changes C. Together with (4), this replaces the Bonferroni sum and inhomogeneous term by the formal amplitude A through degree K, uniformly on the major arc. Products of such truncated expansions preserve the remainder scale: if |u_j|,|v_j|<=C^(j+1)j!, the truncated sums at |tau|<=2t are bounded for Kt small; terms of the product with degree j>K (up to 2K+O(1)) are bounded by C^(j+1)j!t^j and form a geometric majorant with ratio O(Kt). The analytic factors admit the same or better bounds.

More precisely, omitting the exponentially negligible -1 terms and using the eta inversion

    P(exp(-tau))=lambda tau^(3/2) exp(gamma/tau)
                    exp(tau/3)/cosh(tau/2) (1+O(exp(-c/t))),
    lambda=1/[2(2pi)^(3/2)],

the major-arc integrand for the retained 2L terms equals

    lambda tau^(3/2) exp(gamma/tau)
       [sum_{m=0}^K A_m tau^m + O(C^(K+1)(K+1)! t^(K+1))].

Integrate the error in absolute value against exp(n tau). The exact real-part loss gamma theta^2/[t(t^2+theta^2)] gives a Gaussian integral of order t^(3/2), so the coefficient error is at the desired relative scale. Section 1 already controls the minor arcs and Bonferroni error uniformly. It remains to evaluate the finite set of saddle integrals without a fixed-order Taylor remainder.

## 5. Exact half-integer Gaussian contour reduction

For beta=m+3/2, let J_beta be the major-arc coefficient integral of tau^beta exp(gamma/tau+n tau), with the usual 1/(2pi i) orientation from the lower to upper endpoint. Set

    z=sqrt(tau/t),  w=z-z^(-1),
    z=(w+sqrt(w^2+4))/2,   s=t/gamma.

Then the exponent is exactly 2gamma/t+(gamma/t)w^2, and

    tau^beta d tau = t^(beta+1) 2 z^(2beta+1) z'(w) dw.

The endpoints in the w plane have imaginary parts +/- t^(2/5)(1+o(1)) and real parts O(t^(4/5)); z is analytic in the disk |w|<1. Deform the path to the imaginary segment with horizontal connectors at the two endpoints. The connectors have real exponent loss >=c t^(-1/5); the amplitude there is bounded relative to t^(beta+1) by C exp(C m |w|), bounded uniformly for m<=K. After scaling by the Gaussian normalization the connector errors remain exponentially negligible. On the imaginary segment put w=i sqrt(s) v; the exponent is exactly 2gamma/t-v^2.

Only the even part of 2 z^(2beta+1) z' survives the symmetric integral. Put N=2beta+2=2m+5 and M=m+2. Since z(-w)=1/z(w), the even part is

    (1/N) d/dw (z^N-z^(-N))
       = (z^(2M+1)+z^(-2M-1))/(z+z^(-1))
       = sum_{k=0}^M binom(M+k,2k) w^(2k).                (7)

For the last identity the quotient polynomials satisfy P_0=1, P_1=1+w^2, P_M=(2+w^2)P_(M-1)-P_(M-2). Their generating function in a variable v0 is (1-v0)/[(1-v0)^2-w^2 v0]; expansion in w^2 proves the displayed binomial coefficients. This gives a finite exact polynomial, not just an asymptotic series in w.

Extend the Gaussian segment to the whole real v axis. Its cutoff is comparable to t^(-1/10). By (7), the absolute polynomial is bounded by (1+sqrt(s)|v|)^(2M+1), since its coefficient binom(M+k,2k) <=binom(2M+1,2k). Multiply by exp(-v^2) and use (2M+1)sqrt(s)|v|<=v^2/2+C M^2 s, where M^2s=O(t^(9/10)) uniformly. The added Gaussian tails are exponentially small uniformly for m<=K. Integrating the finite polynomial using Gaussian moments yields

    J_(3/2+m) =
      exp(2gamma/t) t^(m+3)/(2 sqrt(pi gamma))
        * [sum_{k=0}^{m+2}
            (-1)^k (m+k+2)!/(4^k k! (m+2-k)!) (t/gamma)^k
                     + O(exp(-c t^(-1/5)) t^(-C0))],

where C0 is a fixed constant (any fixed polynomial losses are harmless). This proves the claimed exact Gaussian coefficient formula. The finite even polynomial also proves that the formal Gaussian moments in Agent8 vanish for k>m+2.

Combining with the amplitude, the leading normalization for L is lambda gamma/(4 sqrt(pi))=13 sqrt(2)/768 after replacing t^3 by gamma^(3/2)n^(-3/2). Equation (1) follows. To bound all the coefficients, let j=m+k with k<=m+2, so m>=(j-2)/2. The factorial moment satisfies |M_k|<= (Cj)^(2k)/k! (adjusting j=0,1). Multiplying by |A_m|<=C^(m+1)m! and dividing by j!, the ratio m!/j! <= (m+1)^(-k) gives a bound C^(j+1)(Cj)^k/k!<=C^(j+1) exp(Cj). Thus every term is bounded by C^(j+1) j!, and summing gives the asserted Gevrey bound. Terms with j>K in the finite sum of saddle polynomials (j<=2K+2) have the same termwise estimate; since Kt=o(1), their sum at t is O(C^(K+1)(K+1)! t^(K+1)). Exponentially small saddle errors multiplied by the bounded sum of |A_m|t^m are negligible. This completes (T).

## 6. Reproduction and scope

[Exact Bernoulli and half-integer coefficient recurrence](../sims/gevrey_coefficients_agent48.py) verifies the polynomial recurrence through m=20 and exact formal amplitudes through order 12, including Agent8's coefficients and the next terms. For example

    d_4=-29375/31104-3775/(864 gamma)-175/(32 gamma^2)+5/(16 gamma^3),
    d_5=1772639/933120+205625/(20736 gamma)
                       +26425/(1728 gamma^2)+1225/(192 gamma^3).

The script is a diagnostic only; the uniform analytic estimates above prove the theorem. The range K<=t^(-1/20) is deliberately conservative, leaving room between the growing-order logarithmic loss and both the tail-product and area-minor-arc exponential losses. Improving that range toward order 1/t requires a substantially stronger contour/tail analysis and is not asserted. This is a new quantitative companion to an internally verified original, not another original conjecture count.
