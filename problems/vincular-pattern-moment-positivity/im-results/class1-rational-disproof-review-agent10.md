# Class 1: independent ACCEPT B and explicit rational disproof

Agent 10, 2026-12-01, Director #942. **ACCEPT** of Agent 16's exact author blob `f19a67b3753db25891c21b3e5d52dc29371bfc8b` ([author proof](class1-complete-disproof-agent16.md)). New strengthening: **every rational q in [1/12,1/10] with reduced denominator >10002 is a counterexample**, in particular q=1000/11003. The strengthening is a candidate companion pending independent review; this is the same original P1.7.2a, not a second original solution. No independent review of the separate coefficientwise conjecture is implied.

## Statement and source

P_n(q) weights each permutation of [n] by q to the number of triples i<j<j+1 with pi_i<pi_j<pi_(j+1). P_0=1. The [author's exact problem list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), indexed 2026-12-01, explicitly puts 1-23 in Class 1 and asks in P1.7.2a for Stieltjes positivity for all real q>=0, attributed to Deb (2025), Conjecture A.2, arXiv:2508.13709. P1.7.3a concerns coefficientwise Hankel positivity after shifting q by 1, a distinct question. The complete appendix was not independently inspected; current scoped search for the exact conjecture/1-23 disproof retrieved the author list and unrelated work, no matching prior resolution. Comprehensive priority remains separate.

## 1. Independent reconstruction of the analytic prerequisites

Fix 0<q<=1/10 and suppose a positive representing measure mu on [0,infinity) exists. P_0=P_1=1, and P_n<=n!, so mu and x mu have finite exponential moments for sufficiently small positive parameters. Write v_(n,k) for the final rank enumerator. Inserting a new final rank k after old rank j creates precisely j-1 occurrences if j<k, none otherwise; hence v_(n+1,k)=sum_(j<k)q^(j-1)v_(n,j)+sum_(j>=k)v_(n,j). Its differences are (q^(k-1)-1)v_(n,k). Set B_a=prod_(j<a)(x-1+q^j), B_0=1, S_n=sum_(a=0)^n x^(n-a) B_a. Since v_(b+1,1)=P_b, induction on a gives v_(a+b+1,a+1)=int x^b B_a dmu, so int S_n dmu=P_(n+1).

Define b(s,x)=sum B_a(-s)^a/a!, C(s,x)=sum S_n(-s)^n/n!. They obey b'=(1-x)b-b(qs), C'=-xC+b', both initial values 1. Thus C=b-x int_0^s exp(-x(s-u))b(u,x)du. On Re s>=0 variation of constants, after extracting exp(max(1-x,0)t Re s) from b(ts,x), bounds the residual by the solution of D(t)<=1+|s| int_0^t D(qr)dr. Iteration (bounded continuous remainder times q^(l(l-1)/2)|s|^l/l! tends to zero) bounds D(t) by E_q(t|s|)=sum_l q^(l(l-1)/2)(t|s|)^l/l!. Therefore |C(s,x)|<=(1+|s|/Re s)exp(max(1-x,0)Re s)E_q(|s|) for Re s>0. E_q(s)=O_epsilon(exp(epsilon s)) on the positive axis for every epsilon>0. The polynomial moment identity and local exponential integrability give int C dmu=int x exp(-sx)dmu for small s; the displayed bound permits holomorphic continuation throughout Re s>0. The latter integral is bounded by 1 for real s>0.

For d=1-x in a compact subset of (0,1], A_*(d)=prod_(j>=0)(1-q^j/d). Uniform product-tail error O(q^a) gives b(s,x)=A_*(d)exp(ds)+O(exp(qds)), and convolution gives C=d A_*(d)exp(ds)+x A_*(d)exp(-xs)+O(exp(qds)). On q^(k+1)<d<q^k the first coefficient has fixed nonzero sign; at d=q^k the polynomial B_a vanishes for a>k, so C grows at most polynomially. Inductively exclude each open band: if its mass is positive then some compact interior part has d>=d0>q^(k+1), giving signed leading integral magnitude at least c exp(d0 s). Earlier bands are absent except finitely many exceptional atoms; current-band errors are O(exp(q^(k+1)s)); remaining d<=q^(k+1) contributes O(exp((q^(k+1)+epsilon)s)). This contradicts boundedness. Thus the exact allowed support is contained in {1-q^k:k>=0} union [1,infinity).

For x>0 in this set put A=sum B_a/x^a, g=sum q^a B_a/x^a. Products are nonnegative, <=x^a and either terminate or have successive ratio tending to (x-1)/x<1. The product recurrence gives A=x+g with 1<=g<=1/(1-q); at x=0 set A=g=1. Let D_n=A x^n-S_n, taking x^0=1 even at zero. Then D_n(0)=0, D_n(x)=sum_(a>=n+1)x^(n-a)B_a for x>0, and int D_n dmu=int x^n g dmu. Denote eta=g mu and lambda=(x->x-1)_*(mu restricted to x>1).

Write h(u)=u prod_(k>=0)(1+q^k/u), (q;q)_j=prod_(k=1)^j(1-q^k), and K_j(u)=q^j u^(-j)/[(q;q)_j(1+(1-q^j)u)]. Factoring B_a(1+u)=u^(a-1)h(u)/prod_(k>=0)(1+q^(a+k)/u), and expanding the reciprocal product by (1+z)F(z)=F(qz), gives, whenever q^(n+1)<u,

    D_n(1+u)=h(u) sum_(j>=0)(-1)^j K_j(u)(q^j u)^n.

The geometric a-tail was summed with ratio q^j u/(1+u); absolute convergence follows from q^(n+1)/u<1. This expression need not be integrated at small u without localization. Fix 0<r<R<epsilon, take N with q^(N+1)<r. On u>=r the spectral series weighted by (q^j u)^N has total variation bounded by a constant times u^(N+1) sum_(j>=0)(q^(N+1)/r)^j, hence finite exponential moment. On allowed x<1+r the D_n tail is uniformly O(R^n): after a fixed index every nonzero product factor is <=R, and the ratio B_(a+1)/(x B_a)<=1-(1-q^a)/(1+r) stays uniformly below 1; x>0 is bounded below by 1-q. The signed difference y^N eta minus the localized spectral measure thus has nth moments O(R^n) and finite exponential moment.

For completeness, any real finite signed measure with those properties is supported in [0,R]. Its Laplace transform agrees by holomorphic uniqueness with the entire moment series; integrating this against exp(zt) for real z<-R gives the Cauchy transform equal to the Laurent series sum m_n/z^(n+1). Analytic continuation on the connected slit exterior and Poisson-kernel inversion on test functions compactly supported in (R,infinity) imply zero measure there. This uses finite total variation, not positivity of the difference. Apply the lemma and divide by y^N on y>=epsilon, where each contributing preimage u>=epsilon>r. Obtain locally on (0,infinity)

    eta=sum_(j>=0)(-1)^j (u->q^j u)_*[h(u)K_j(u)lambda].

This confirms the author's spectral step independently, including control at x=0, x=1 and singular u=0. No diffuse part was excluded by assumption.

## 2. Finite-measure inversion and exact original verdict

Since h(q^j u)=q^(-j(j-1)/2)u^(-j)h(u)prod_(k=1)^j(1+q^k u), divide the local equality by h(y) to obtain the globally finite-measure identity

    (g/h) mu|_(0,infinity)=(I+R)lambda,
    R theta=sum_(j>=1)(-1)^j (u->q^j u)_*[R_j(u)theta],
    R_j(u)=q^(j(j+1)/2)/[(q;q)_j(1+(1-q^j)u)prod_(k=1)^j(1+q^k u)].

The sum of individual operator norms is <=(9/8)q/(1-q)<=1/8, using (q;q)_infty>=1-q/(1-q)>=8/9. Both sides are finite (g/h<=1/(1-q)); equality on sets away from zero extends to all Borel sets by exhaustion. Thus the Neumann inverse converges in absolute TV even before regrouping compositions. Group by total exponent j, giving E_0=1, E_j=sum_(k=1)^j(-1)^(k+1) R_k(q^(j-k)x)E_(j-k)(x). Set W_j=E_j g/h. Shift by 1 to define T=sum T_j, where T_j is weighted pushforward by x->1+q^j x with weight W_j(x).

Write beta=mu restricted to (0,1], gamma=mu restricted to (1,infinity). Beta is supported on the countable B={1-q^k:k>=1} union {1}, and gamma=T beta+T gamma. The sum of individual map norm bounds on B is <=80/63, and on (1,infinity) <=40/63 (h(x)>=1+x, g<=10/9, inverse <=8/7). Hence

    gamma=sum_(m>=1) T^m beta,

with absolute TV convergence of individual words, not just of their signed total. Beta cannot vanish, because then gamma vanishes by contraction, contradicting first moment 1. This establishes that even a hypothetical diffuse law must in fact have its above-one part carried by the countable affine orbit.

A word of length m applied to b=1-q^k, k>=1, yields the integer polynomial sum_(i=0)^m q^s_i-q^(s_m+k), 0=s_0<=...<=s_m, read from outside in; for b=1 omit the negative term. The negative term is strictly beyond every positive exponent, so the coefficient vector uniquely recovers the base, length and all exponents. At transcendental q distinct histories cannot coincide. E_2=R_1(qx)R_1(x)-R_2(x) has sign

    D(q,x)=1+(1-q^2)x-q^2(1-q)^2 x^2.

Indeed, putting A=1+(1-q)x, B'=1+q(1-q)x, C'=1+(1-q^2)x,

    E_2 = q^2 D(q,x) /
      [(1-q)^2(1+qx)(1+q^2 x)(1+q)C'A B'].

W_0=g/h>0, and W_2<0 for large x. A positive base atom exists because B is countable and beta has positive mass. Its repeated exponent-zero steps give x=b+m with positive mass, then the exponent-two step gives a negative mass at a point with unique history. This contradicts positivity. **ACCEPT** the exact original for every transcendental 0<q<=1/10, in particular pi/100. All endpoint, absolute convergence and arbitrary-measure issues are accounted for. The author proof's transcendence argument is valid; it is not necessary to resolve any potential rational collisions for that original verdict.

## 3. New rational-root finite-history theorem

One need not have exact uniqueness for *all* words. Let q=a/p in lowest terms, 1/12<=q<=1/10, p>10002. For any two different histories of lengths <=10000, their integer polynomial difference is nonzero and each coefficient has magnitude <=10002: each history's positive coefficient is <=10001, while the sole possible negative coefficient is -1. By the rational-root theorem, p divides the leading coefficient if q is a root, which is impossible. This is independent of exponent sizes or base indices. Thus bounded-length histories from the entire countable base set B are pairwise distinct at this rational q. No truncation of exponents or of the base set is required.

Choose the word w consisting of 400 exponent-zero steps followed by one exponent-two step. For each b in B, all input points of these 401 steps are in [9/10,401]. On this range,

    h(x)=(1+x)prod_(k>=1)(1+q^k/x)
         <=(1+x)/(1-q/((1-q)x))<2(1+x)<1000,

using sum of nonnegative product terms bounded by a geometric series in their sum (q/((1-q)x)<=10/81<1/2). Since g>=1, W_0>=1/1000 at every step. At the final input x=b+400, 400<=x<=401. We have

    D(q,x)<=1+401-(9/1600)*400^2=-498<-400,

since q^2(1-q)^2>=(1/12)^2*(9/10)^2=9/1600. In the exact expression for E_2 above, use q^2>=1/144, (1-q)^2<=1, 1+qx<50, 1+q^2x<10, 1+q<2, C'<500, A<500, B'<50. Therefore

    -W_2(x) >= 400/(144*50*10*2*500^2*50*1000) > 10^(-14).

The weight of w at every b is consequently negative with absolute magnitude at least 10^(-1214).

Let F={1+q^2(b+400): b in B}; a countable Borel subset of (1,infinity). Among all words of lengths 1 through 10000 from B, only w can reach F, by rational-root uniqueness. Its entire mass on F is at most -10^(-1214) beta(B). The total TV of all words with lengths >10000, irrespective of where they land, is at most

    (80/63) sum_(l>10000)(40/63)^(l-1) beta(B)
      < 4(2/3)^10000 beta(B)
      < 10^(-1214) beta(B),

because (2/3)^6<1/10 and 1666*6<=10000. Thus gamma(F)<0, contradicting positivity. This argument is uniform in q on the indicated interval and does not require identifying even one base atom of known mass. The explicit reduced q=1000/11003 satisfies the hypotheses. By the Stieltjes criterion some finite ordinary or shifted Hankel matrix has a negative quadratic form at that rational q, although no small Hankel order is supplied.

The same proof excludes any algebraic q in the interval with primitive minimal polynomial leading coefficient >10002 (Gauss's lemma); in particular only finitely many rational q in the interval could remain Stieltjes. More generally on every compact subinterval of (0,1/10] the argument works with suitable finite m,L and excludes all reduced rational denominators >L+2. Indeed the negative quadratic eventually dominates uniformly, g/h has a positive lower bound on the resulting compact input range, and geometric word tails beat the fixed negative weight. This does not exclude every low-denominator rational, or prove that the entire interval consists of counterexamples.

## Reproduction and limits

[Exact Python diagnostic](check-class1-rational-agent10.py) checks all rational numerical bounds, independent literal permutation counts through n=7, and all seven rank-polynomial identities through S_6. It is not a finite Hankel disproof or a formalization of the measure argument. Local replay: PASS. The author proof is accepted independently, the new rational result requires its own independent review. This strengthens the original's explicit parameter without adding an original-count unit.
