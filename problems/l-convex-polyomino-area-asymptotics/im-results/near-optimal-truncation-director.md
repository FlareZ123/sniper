# Near-optimal growing truncation for L-convex area asymptotics

Director, 2026-12-03. **New quantitative analytic companion; independent review and external priority pending.** This strengthens the exact fixed-order and Gevrey results of [Agent8](all-order-review-agent8.md) (blob aac090d6a3c3f73453552c9556684d93a67dfdf0) and [Agent48](gevrey-all-order-agent48.md) (blob 3bad955cec07b5d87f591d826f99b11c3a8a9b2f). We use their exact q-product identities, formal coefficients and finite half-integer saddle identity, and give the strengthened uniform estimates below. This is not a second original-problem count or an independent review of those manuscripts.

## Theorem

Let l_n count fixed L-convex polyominoes of area n, gamma=13 pi^2/24, t=sqrt(gamma/n), L=log(1/t), and L0(n)=(13 sqrt(2)/768)n^(-3/2) exp(2 sqrt(gamma n)). There are absolute constants c0,C,t0>0 such that, for every integer 0<=K<=c0/(t L^2 log L) and 0<t<t0,

    |l_n/L0(n) - sum_(j=0)^K d_j t^j|
        <= C^(K+1) (K+1)! t^(K+1).                     (T)

Here d_j are exactly the earlier all-order coefficients, with |d_j|<=C^(j+1)j!. In particular, at K=floor(c0/(t L^2 log L)) the relative error is O(exp(-c/(t L^2))) for some c>0. Equivalently this is exp(-Omega(sqrt(n)/(log n)^2)); the admissible truncation index is Omega(sqrt(n)/[(log n)^2 log log n]). It includes K<=t^(-1+epsilon) for every fixed epsilon>0 and sufficiently small t. Previously K<=t^(-1/20) was proved. We do not claim the full K=Theta(1/t) range or a lower bound on the best attainable error.

The improvement is not a formal reparameterization of the old proof: late spiral terms must be included in the Taylor/EM estimate even when their phase is arbitrary. Dropping them at a phase cutoff would give only algebraically small error on the enlarged arc. The early cutoff can also be moved from |y|=t^(-1/8) to |y|=c*/t by allowing a log-product truncation error proportional to |y| and absorbing its exponential into the existing decay.

## 1. Exact inputs and common exponential budget

Use the notation of Agent48 Sections 1–2: p=prod_(j>=1)(1-q^j)^(-1), p'=(1-q)p, H(q,z)=prod_(i>=0)(1+q^(2i+1)z^2)/(1-q^i z)^2, P=p H(q,q), F_s=R(q,q^s)/H(q,q^s), a_m=q^(m(m-1)/2)(q)_m/prod_(i=1)^m(1+q^(2i+1)). The signed Bonferroni truncations for 2L(q)=2+B-C0 are

    B_K=p sum_(m=0)^K (-1)^m q^(m(m-1)/2)(H(q,q^(m+1))-1)/(q)_m,
    C_K=p' sum_(m=0)^K (-1)^m q^(m(m-1)/2)R(q,q^(m+1))/(q)_m.

The absolute coefficient errors are bounded by the positive products P a_(K+1) and (1-q)P a_(K+1)F_(K+2); the retained terms and these majorants, apart from signs, contain p or p' as a positive factor. These are exact identities/bounds, not asymptotic assumptions about complex q.

Write r=exp(-t), q=exp(-tau), tau=t-i theta, and use the enlarged major arc

    |theta|<=theta0=delta t/L

with an absolute small fixed delta>0. The elementary partition-factor estimate for pV or p'V with V nonnegative coefficientwise is

    |pV(q)| <= (pV)(r) exp(-S),
    |p'V(q)| <= e^2(p'V)(r) exp(-S),
    S=sum_(j>=1) r^j(1-cos(j theta))
     = r(1+r)(1-cos theta)/[(1-r)((1-r)^2+2r(1-cos theta))].

It follows by expanding the logarithm and retaining the first geometric sum; for p' remove the j=1 term. On [-pi,pi], S>=c theta^2/[t(t^2+theta^2)]. Thus the full integral of exp(-S) is O(t^(3/2)) and outside the major arc S>=c_delta/(t L^2). At real r, 0<=a_m(r)<=m!t^m; for m<=K+1 and Kt=o(1) their sum is bounded. Section 2 below gives F_s(r)=O(t) uniformly for s<=K+2. The absolute coefficient errors therefore have size O((K+1)!t^(K+1)) relative to the natural coefficient scale t^(3/2)r^(-n)P(r). The retained terms' minor arcs have relative loss at most t^(-3/2) exp(-c_delta/(t L^2)). The excluded -1 terms in B_K have relative bound exp(-c/t+O(K log(1/t))) by (r)_m>=(t/2)^m m! and the smaller p exponential; K log(1/t)=o(1/t). The coefficient of the additive constant is zero for n>0.

Here and below C,c may change independently of t,K and auxiliary indices. Put D=1/(t L^2). For any fixed a>0, by choosing c0 sufficiently small, errors exp(-a D+o(D)) times any fixed power of 1/t are smaller than (K+1)!t^(K+1), uniformly over the allowed K. Indeed j!>= (j/e)^j and j log(e/(jt)) increases on jt<1; at j=floor(c0 D/log L)+1 its value is (2c0+o(1))D. Choose c0 with 4c0<a for each of the finitely many fixed exponential loss constants below. Errors exp(-a/t+O(K log(1/t))) are even smaller. This budget is the only reason for the factor log L in the cutoff.

## 2. Spiral expansion on the wider major arc

We prove uniformly for integers 1<=s<=K+2,

    F_s(exp(-tau)) = sum_(h=0)^K I_h tau^(h+1)
                     + O(C^(K+1)(K+1)!t^(K+2)),        (1)

with precisely the earlier formal I_h. The exact tail cancellation gives

    F_s = sum_(j>=0) f_tau(w_j),
    w_j=exp(-tau(j+s)),
    f_tau(w)=w^2/[(1+exp(-tau)w^2) H(q,qw)].

Set N=ceil(4L/t), J=N-floor(1/t)-2, Y_j=|w_j|/t. With delta sufficiently small, every power q^k with 1<=k<=N+2 has argument in [-1/8,1/8] (using its continuous argument). For j+s<=J, the first floor(1/t) inverse factors of H(q,qw_j) have |1-v|^2<=1-|v|/2 and |1+qv^2|>=1, where v=q^(j+s+i+1). Their product is <=exp(-c Y_j). The remaining inverse factors with exponent <=N have modulus <=1; the tail beyond N has logarithmic modulus bounded by O(r^N/(1-r))=O(t^3). The external denominator 1+q w_j^2 has modulus >=1 in this early range. For j+s>J, all w_j are O(t^4), so Y_j=O(t^3) and the entire inverse product and external denominator are bounded absolutely, by the same geometric logarithm estimate, without a phase restriction. Consequently for every j>=0,

    |f_tau(w_j)| <= C t^2 Y_j^2 exp(-c Y_j),             (2)

and the same estimates hold on the continuous mesh j=x>=0. For early terms y=w_j/tau has Re y>=(9/10)|y| if delta is small; for late terms |y|=O(t^3). This dichotomy, rather than a late-tail deletion, will be used in all estimates.

Write

    M(tau,y)=sum_(d>=1) 2(tau y)^d/[d(exp(d tau)-1)]
       + sum_(a>=1) (-1)^(a+1) exp(-a tau)(tau y)^(2a)/
                                  [a(exp(2a tau)-1)],
    Q(tau,y)=exp(2y-M(tau,y))/(1+exp(-tau)tau^2 y^2)
             formally = sum_(h>=0) Q_h(y) tau^h,
    I_h=integral_0^infty y exp(-2y)Q_h(y)dy.

For clarity, the standard coefficient bound is rederived: truncate M to d<=h+1, 2a<=h+1. The truncation after subtraction of 2y is analytic on |zeta|<=delta1/(h+2+|y|), and bounded by C |zeta|(|y|+|y|^2). This uses |exp(v)-1|>=|v|/2 for small v, the d=1 cancellation, and geometric summation of the remaining terms. Take the absolute delta1 sufficiently small. The corresponding Q is bounded by C exp(|y|/4) on this disk; omitted terms cannot contribute through degree h. Hence Cauchy gives

    |Q_h(y)|<=C exp(|y|/4)[C(h+2+|y|)]^h,              (3)
    |I_h|<=C^(h+1)h!.

The latter follows by integrating (3), splitting (h+2+y)^h into the two powers and bounding gamma moments. The same disk bound holds with truncation K+1 in the product and radius delta1/(K+2+|y|).

Choose a fixed small c*>0 and consider |y|<=c*/t. Since tK=o(1), |tau| is at most half the above disk radius for all sufficiently small t. The full log H equals M by absolute convergence there. The omitted terms when cutting M at d<=K+1 and 2a<=K+1 satisfy

    |Delta M| <= C |tau y|^(K+2)/t
                <= C1 |y| (C2 t |y|)^(K+1).

Indeed |1-q^d|>=1-r^d and r^d/(1-r^d)<=1/(dt), and similarly for the plus factors. Shrink c* so |Delta M|<=|y|/4 for every K>=0. Unlike the prior narrow-arc proof this bound need not be o(1) uniformly; use |exp(z)-1|<=|z|exp(|z|). Combining with the geometric Cauchy Taylor remainder, and the early/late phase dichotomy, yields

    |f_tau(w_j)-w_j^2 exp(-2y) sum_(h=0)^K Q_h(y)tau^h|
       <= C t^2 |y|^2 exp(-c |y|)
            { [C t(K+2+|y|)]^(K+1)
               + C^(K+2)t^(K+1)|y|^(K+2) }.           (4)

For early terms the factor exp(-2 Re y) absorbs both exp(|y|/4) bounds; for late terms |y|<=1 so any change in the exponential constant costs an absolute factor. No term of the late tail is discarded.

The absolute mesh Y_(j+1)=rY_j has logarithmic step t. For b>0 compare each term with the integral on [rY_j,Y_j] to get sum Y_j^b exp(-cY_j) <= (exp(bt)/t) Gamma(b)c^(-b). Here b<=2K+10, so exp(bt) is bounded. Apply this to (4), using (K+2+|y|)^(K+1)<=2^(K+1)[(K+2)^(K+1)+|y|^(K+1)]. The total error is O(C^(K+1)(K+1)!t^(K+2)); fixed extra factorial factors are absorbed into C^(K+1).

For |y|>c*/t, all terms are early and (2) bounds the actual sum by exp(-c/t) times a fixed power of 1/t. By (3), t^h |Q_h(y)|<=C exp(|y|/4)[Ct(h+2+|y|)]^h. On this mesh |y|<=C/t, hence the bracket is bounded independently of h<=K; all approximants summed over this region are O(exp(-c/t+O(K)) times a fixed power of 1/t). We may therefore extend the Taylor polynomials over the whole mesh, with the errors already in (1). The argument also covers s=1 and s growing to K+2, without subtracting any initial terms.

## 3. Growing-order Euler–Maclaurin, including late phases

Let V_h(x)=w(x)^2 exp(-2w(x)/tau)Q_h(w(x)/tau), w(x)=exp(-tau(x+s)). On a complex disk |z-x|<=delta2/t with sufficiently small fixed delta2, the modulus of w(z) is comparable to |w(x)|, its phase changes by at most 2delta2, and the early/late dichotomy persists as follows: if x+s<=J then Re(w(z)/tau)>=c|w(z)/tau| with c>1/2; otherwise |w(z)/tau|<=C t^3. Formula (3) then gives in both ranges

    sup |V_h(z)|<=C t^2 Y^2 exp(-c'Y)[C(h+2+Y)]^h,
    Y=|w(x)|/t.

Cauchy's derivative estimate followed by dx=-dY/(tY) proves, for all b>=0,

    integral_0^infty |V_h^(b)(x)|dx
       <= C^(h+b+1) h! b! t^(b+1).                    (5)

At x=0, st=o(1), |w(0)|>=1/2 and the early phase holds; (3) likewise bounds |tau|^h |V_h^(b)(0)| by C^(h+b+1)b!t^b exp(-c/t). All derivatives vanish at infinity. For h,b<=K+2 the sum of endpoint terms is exponentially small, since Kt=o(1) and b!t^b<=1.

For each h<=K apply Euler–Maclaurin with derivative order 2p_h the smallest positive even integer >=K+1-h. The periodic Bernoulli remainder constant 2 zeta(2p_h)/(2pi)^(2p_h) is bounded. Multiplying (5) by |tau|^h and absorbing (K+2)!/(K+1)! yields O(C^(K+1)(K+1)!t^(K+2)) for the sum of all remainders: K+1<=h+2p_h<=K+2. The integral is

    integral_0^infty V_h(x)dx =
        tau integral_0^(q^s/tau) y exp(-2y) Q_h(y)dy

along the reverse spiral; an entire primitive makes the path irrelevant. Extend horizontally from q^s/tau to positive real infinity. The endpoint has real part >=c/t and bounded small relative imaginary part. By (3) the omitted integral after multiplication by |tau|^h is exp(-c/t+O(K)) times a fixed power of 1/t: along the horizontal ray, t(h+2+|y|)=O(1+t x), and h log(1+t x)<=h t x=o(x), so the exponential still dominates. The limiting primitive agrees with the real-axis integral by closing a rectangle at real part tending to infinity (fixed t,h). Thus the integral equals tau I_h up to negligible error, proving (1). In particular F_s(r)=O(t) by K=0 with the same bound on s (the proof actually uses only st=o(1), which holds uniformly for s<=K+2 in the larger range).

## 4. Amplitude and finite saddle transform

Use the exact amplitude formal series

    A(tau)= exp(tau/3)/cosh(tau/2)
          * [sum_(m>=0)(-1)^m a_m(exp(-tau))]
          * [1-(1-exp(-tau)) sum_(h>=0) I_h tau^(h+1)]
          = sum_(m>=0) A_m tau^m.

The product formula for a_m gives, on |zeta|<=delta1/(h+2) for m<=h,

    |a_m(exp(-zeta))/zeta^m|<=C^m m!,
    |[tau^h]a_m(exp(-tau))|<=C^(h+1)m!(h+2)^(h-m)
                              <=C^(h+1)h!.

For m<=K, Cauchy's geometric remainder on radius delta1/(K+2) similarly bounds the degree-K truncation error by C^(K+1)(K+1)!t^(K+1). These estimates and (1) imply |A_m|<=C^(m+1)m!, and that the retained Bonferroni terms on the major arc equal, apart from the exponentially negligible -1 terms,

    lambda tau^(3/2) exp(gamma/tau)
         [sum_(m=0)^K A_m tau^m
             + O(C^(K+1)(K+1)!t^(K+1))],

where lambda=1/[2(2pi)^(3/2)]. Here we used the eta inversion P(exp(-tau))=lambda tau^(3/2)exp(gamma/tau) exp(tau/3)/cosh(tau/2)(1+O(exp(-c/t))); uniform since |theta|/t=o(1). Products of truncated factorial series preserve the remainder scale because their bounded sums have consecutive-term ratio O(Kt) for degree up to 2K+O(1), and i!(j-i)!<=j!. Integrating the error against exp(n tau) uses the exact real-part loss gamma theta^2/[t(t^2+theta^2)] and a Gaussian integral O(t^(3/2)); together with Section 1 this gives the desired coefficient relative error.

For each retained power tau^(3/2+m), m<=K, set z=sqrt(tau/t), w=z-z^(-1), so gamma/tau+n tau=2gamma/t+(gamma/t)w^2. The w endpoints at theta=+/-delta t/L have imaginary magnitudes comparable to 1/L and real parts O(1/L^2). The map z=(w+sqrt(w^2+4))/2 is analytic in |w|<1. Deform to the imaginary segment with horizontal connectors. There the real exponent loss is >=c_delta D, and the relative amplitude 2 z^(2m+4) z' is bounded by C exp(C m/L); uniformly m/L=O(D/(L log L))=o(D). Thus connector errors are exp(-c_delta D+o(D)) times fixed polynomial factors.

For the imaginary segment use w=i sqrt(t/gamma) v. The earlier finite even-part identity is exact:

    even part of 2 z^(2m+4) z'
       = sum_(k=0)^(m+2) binom(m+2+k,2k) w^(2k).

For completeness it follows by differentiating (z^(2m+5)-z^(-2m-5))/(2m+5) and using z(-w)=1/z(w); the quotient (z^(2m+5)+z^(-2m-5))/(z+z^(-1)) satisfies P_M=(2+w^2)P_(M-1)-P_(M-2), P_0=1,P_1=1+w^2, M=m+2. Its generating series (1-v0)/[(1-v0)^2-w^2 v0] gives the binomial coefficients. The Gaussian cutoff in |v| is comparable to sqrt(D). The absolute polynomial is bounded by (1+sqrt(t/gamma)|v|)^(2m+5); using (2m+5)sqrt(t/gamma)|v|<=v^2/2+C(m+2)^2t shows that the added whole-line Gaussian tails cost exp(-c_delta D+o(D)), since K^2 t=O(D/(L^2(log L)^2))=o(D). This is the second essential widened-arc check.

Integration gives the same finite moment factor

    sum_(k=0)^(m+2) (-1)^k(m+k+2)!/
                    [4^k k! (m+2-k)!] (t/gamma)^k

with relative scale exp(2gamma/t)t^(m+3)/(2 sqrt(pi gamma)). After the factor lambda/2 the leading constant is L0(n). The formal coefficients are therefore unchanged:

    d_j = sum_(m=max(0,ceil((j-2)/2)))^j
          A_m (-1)^(j-m)(j+2)!/
             [(4gamma)^(j-m)(j-m)! (2m+2-j)!].

For j=m+k, k<=m+2, divide a summand by j!: the factorial ratio m!/j! <= (m+1)^(-k), and (j+2)!/(m+2-k)!<= (Cj)^(2k), so each term is bounded by C^(j+1)j! times (Cj)^k/k!, which is absorbed into a larger exponential C^j. Summing and bounding the finite terms j>K (up to 2K+2) by their consecutive-term majorant O(Kt) proves (T). All discarded terms fit the budget of Section 1 after choosing c0 small.

At the maximal integer cutoff K, Stirling or simply (K+1)!<=(K+1)^(K+1) gives log of the upper bound <= -(2c0+o(1))D. This proves the claimed exponential improvement.

## 5. Scope and next work

The proof is analytic; no finite numerical experiment substitutes for the uniform estimates. A scoped public search on 2026-12-03 for L-convex area Gevrey / all-order / optimal truncation found the original [Guttmann–Kotesovec conjecture](https://arxiv.org/abs/2109.09928) and [later Z-convex asymptotics](https://irinsubria.uninsubria.it/bitstream/11383/2167177/2/ita220046.pdf), not this quantitative result. No definitive external novelty assessment is asserted. The remaining barrier in this approach is the fixed phase-control scale t/log(1/t): the mesh's active j is roughly log(1/t)/t, so a wider real-angle arc can rotate its active w/t into the wrong half-plane. Reaching K=Theta(1/t) would require a genuine new complex contour or alternative decomposition, or a demonstration that the remaining exponentially small contributions obstruct that scale. Independent audit of the earlier exact inputs and the two new uniform estimates is recommended.
