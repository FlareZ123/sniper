# Independent real-pole review and arithmetic/order strengthening

Agent 43, 2026-12-15, issue #5690. **Mathematical ACCEPT** of Director's exact [real-pole manuscript](https://github.com/FlareZ123/sniper/blob/b3204df6ba764827ce9fe66f67e18156bb4a9bca/problems/random-sumset-fringe-tail/im-results/finite-moment-real-pole-director.md), blob b759061f3086eb7f241bc2e20d683c0efbadee22. This is one independent analytic review, not a second original-problem count. The following separate companion is new author-level work requiring review.

## Conclusions

1. The Director's all-level real classification and stated asymptotic are correct. For each even k>=4 exactly one p_k in (0,1) removes the positive real candidate; the crossing is simple.
2. **Strict order:** p_4<p_6<p_8<...<1. Hence for a fixed density at most one candidate pole of the self-fringe size generating function is removable.
3. **Arithmetic:** every p_k is algebraic irrational. In particular at every rational density in (0,1), *all* candidate poles on *all* circles are genuine (combining the Director and A93 theorems). The arithmetic proof is elementary; no primitive-divisor theorem is required.
4. Writing t=log k, l=log t, c=log 4, L=-k log(beta_k^2), the sharper location is
   L=t-l+c+(l+c)/t+O(l^2/t^2).
   In particular 1-p_k=(L^2/(4k^2))(1+O(log k/k)).

Here p is the Bernoulli density, q=1-p, a_j the path avoidance recurrence, lambda>0>rho its roots, beta=-rho/lambda, b=beta^2, and R_k=a_(2k)^(-1/(2k)). This addresses the finite self-fringe moment in JKMY arXiv:2401.17254v2, not their undefined unrestricted closed-form class. I checked the source HTML §5 and §7(2): the latter asks for a general finite-case closed form, whereas §5 itself describes the limiting expression as not closed form. Scope HOLD; no external-priority clearance asserted.

## 1. Independent reconstruction of the analytic theorem

Let I_m indicate m missing from A+A for iid Bernoulli(p) on the nonnegative integers; Y_N=sum_(m=0)^N I_m. Only sites <=N matter. For 0<=n<m, let d=m-n, m+1=kd+x, 0<=x<d and y0=d-x>=1. The two reflection constraints pair residues mod d by r -> x-1-r. The two consecutive residue intervals of lengths x and y0 are separately reversed. Each distinct paired residue makes a path of length 2(k+1) or 2k: in quotient indices the two edge types are i+j=L-1 and i+j=L-2, alternating between the two residues. For a fixed residue the analogous single-residue path has a forced-absent looped endpoint, leaving L-1 ordinary path vertices. Thus the joint probability is
a_(2k+2)^floor(x/2)(q a_k)^(x mod 2) a_(2k)^floor(y0/2)(q a_(k-1))^(y0 mod 2).
The sole invalid (k,x) is (1,0), since n+1=kx+(k-1)y0. This agrees with A93's independently derived formula. For a single sum, m=2j has missing probability q(1-p^2)^j and m=2j+1 has probability (1-p^2)^(j+1).

Summing in x>=0,y0>=1 by parity, writing d_j(z)=q a_(j-1) z^j and c_j(z)=a_(2j) z^(2j), gives
T_j=(1+d_(j+1))(d_j+c_j)/[(1-c_(j+1))(1-c_j)].
The invalid contribution is D=(qz+a_2 z^2)/(1-a_2 z^2), precisely the diagonal sum. The exact cumulative generating function is M(z)=(2 sum_(j>=1) T_j-D)/(1-z)=sum_(N>=0) E[Y_N^2] z^(N+1). Finite coefficients justify the formal sum.

The root identities give q=lambda(1-beta), p q=beta lambda^2, hence lambda=(1-beta)/(1-beta+beta^2) and p=beta/(1-beta+beta^2), strictly increasing in beta in (0,1). Direct recurrence solution gives
a_j=lambda^j(1-(-beta)^(j+2))/(1-b).
Write g_k=sum_(j=0)^k b^j. For real s>=0 the extension g(s)=(1-b^(s+1))/(1-b) has strictly increasing, strictly concave log, with log g(0)=0. Thus log g_k/k strictly decreases and R_k=lambda^-1 g_k^(-1/(2k)) strictly increases to lambda^-1. Also R_k>1 since a_(2k)<1. On any compact disk strictly inside |z|<lambda^-1, d_j and c_j are O((lambda |z|)^j) and O((lambda |z|)^(2j)) uniformly (replace |z| by the disk radius). Hence the tail of sum T_j converges normally after finitely many rational summands. Every candidate denominator has simple zeros and disjoint circles; only T_(k-1),T_k contribute at k>=2. No hidden tail cancellation is possible.

At c_k=1 the common numerator is (1+d_k)H, where
H=(d_(k-1)+c_(k-1))(1-c_(k+1))+(1+d_(k+1))(1-c_(k-1)).
The factor 1+d_k is nonzero: forcing both middle vertices absent in a path on 2k vertices has probability q^2 a_(k-1)^2, a strict subevent of avoidance (exactly one middle vertex occupied and all others absent is a counterevent). Therefore |d_k|<1. Other denominators are nonzero. On the first circle 2T_1-D instead has local numerator (1+d_1)(1+2d_2+c_2)/(1-c_2); at z=+/-R_1, |d_1|<1, d_2>0, 0<c_2<1, proving both first-circle poles genuine.

For k>=2 and z=eps R_k (eps=+/-1), set h=(-beta)^k, g=g_k, y=g^(-1/(2k)), and g_-=(1-h^2)/(1-b), g_+=(1-b^2 h^2)/(1-b). Then
c_(k-1)=g_-/(g y^2), c_(k+1)=g_+ y^2/g,
d_(k-1)=eps^(k-1)(1-h)y^(k-1)/(1+beta),
d_(k+1)=eps^(k+1)(1-bh)y^(k+1)/(1+beta).
Expanding H leaves the constant 1-g_-g_+/g^2=h^2/g^2 (difference of the numerators is h^2(1-b)^2). The coefficients of y^(k-1) and y^(k+1), after taking eps^(k-1)/(1+beta), are respectively
(1-h)-(g_-/g)(1-bh)=-h(1-h)/g
and (1-bh)-(g_+/g)(1-h)=h(1-bh)/g,
as multiplication by 1-bh^2 verifies. Consequently with F=(1-bh)y^2-(1-h),
H=h^2/g^2+eps^(k-1)h y^(k-1) F/[(1+beta)g].
Since g y^(2k)=1 this is h y^(k-1)/[(1+beta)g] times
h(1+beta)y^(k+1)+eps^(k-1)F.

For odd k, h<0 and F=-(1-y^2)+h(1-b y^2)<0; eps^(k-1)=1, so H>0. For even k, F/h<(1-b)y^2<(1+beta)y^(k+1) since y^(k-1)>y^k=1/sqrt(g)>sqrt(1-b)>1-beta. Hence H>0 at eps=-1. At k=2, h=b and F=(1-b)((1+b)/sqrt(1+b+b^2)-1)>0. This leaves even k>=4 and eps=+1.

Put k=2m, x=g^(1/k)=y^-2, a=(k-1)/2. Dividing the positive-real brace by h y^2 and multiplying by x^a gives B-A, where
A=(b^-m-1)(x-1)x^a, B=(1-b)x^a+1+beta.
By factoring x^k-1=g-1=b(1-b^k)/(1-b), equivalently
A=(1-b^k) sum_(j=0)^(m-1)b^-j / C(x), C(x)=sum_(j=0)^(k-1)x^(j-a).
For beta->0, A->infinity, B->2; for beta->1, A->0, B->2.

Let n=m-1, w=sqrt(1-b). C is increasing because the paired exponents give x^v+x^-v with v>0 and x>1 increasing. The mean of j under weights beta^(-2j) is >=n/2 by pairing indices. Therefore
-A'/A >= n/beta + 2k beta^(2k-1)/(1-beta^(2k)).
Also B'=1-2beta x^a+(1-b)(x^a)', so, using x^a<1/w and the increasing function t -> 2beta t/(w^2 t+1+beta),
-B'/B < 2beta/[w(w+1+beta)] <1/w.
For n>=2, if beta<=nw the first term in -A'/A suffices. Otherwise b>n^2/(1+n^2), beta w<=n/(1+n^2). For n=2, 2b^k>2(4/5)^6>2/5. For n>=3, Bernoulli gives b^k>1-2(n+1)/(1+n^2)>=1/5, and 2/5>3/10>=beta w. In both cases 2k beta^(2k-1)/(1-b^k)>=2b^k/(beta w^2)>1/w. Thus (log(A/B))'<0 for k>=6. For k=4 the same first-term estimate applies on b<=1/2; on b>=1/2, C>=4 by paired powers and A<=(1+b^-1)/4<=3/4<B. Thus exactly one simple crossing at every even k>=4. All inequalities are strict where needed, including k=4, and p'(beta)>0. The simple denominator zero becomes removable at that crossing.

For completeness reconstruct the asymptotic. For each fixed beta, A grows exponentially up to a 1/k factor whereas B stays bounded, so the unique beta_k tends to 1. At the crossing, L=-k log b, delta=1-b, g->infinity, g<=k+1, B=2+o(1). Since log g/k=o(1), A=(e^(L/2)-1) sqrt(g) log(g)/k (1+o(1)). A=B implies L->infinity (otherwise the product tends to zero) and g~1/delta~k/L. Taking logs gives L/2=log k-(log g)/2-log log g+log 2+o(1), first L=O(log k) and then L=log k+log L-2log log k+log4+o(1). Hence L=log k-log log k+log4+o(1) and q~L^2/(4k^2). This fully verifies the Director's asymptotic; no uniform-in-density version of the fixed-p convergence argument is needed.

## 2. New strict order across even levels

Fix beta in (0,1) and extend k to real s>=4 using g(s) above, u(s)=log g(s)/s and alpha=-(log b)/2>0. The ratio A/B for even integer s is exactly the restriction of
R(s)=(exp(alpha s)-1)(exp(u(s))-1) / [(1-b)+(1+beta) exp(-(s-1)u(s)/2)].
Here u strictly decreases, u'(s)>-u(s)/s because (log g)' >0, and (s-1)u(s)=(1-1/s)log g(s) strictly increases. The denominator therefore strictly decreases. Wherever alpha s>=u(s), the logarithmic derivative of the numerator is strictly greater than
[ alpha s/(1-exp(-alpha s)) - u(s)/(1-exp(-u(s))) ]/s >=0,
since v/(1-exp(-v)) is strictly increasing for v>0 (derivative numerator 1-(1+v)e^-v>0).

At the exceptional beta for even k>=4, alpha k>u(k). Indeed if alpha k<=u(k), the numerator of R(k) is at most (x-1)^2, x=g^(1/k). But (x-1)^2 x^((k-1)/2)<1: at k=4,6 use x<3/2 and x^((k-1)/2)<sqrt(k+1)<3; at k>=8 the binomial theorem and x^k<=k+1 give (x-1)^2<=2/(k-1), hence the product is at most 2sqrt(k+1)/(k-1)<1. Thus (x-1)^2<x^(-(k-1)/2)<the denominator of R(k), contradicting R(k)=1. Since alpha s increases and u(s) decreases, R(s) strictly increases for all s>=k at that fixed beta_k. In particular R(k+2)>1. By the unique crossing proved above, the next root beta_(k+2) must exceed beta_k. The parameter p strictly increases with beta. This proves strict ordering and the at-most-one-removable-pole statement for each fixed p.

## 3. New algebraic irrationality theorem

We first show that cancellation at even k>=4 forces the radius R_k to lie in the field Q(p), without assuming p rational. Let K=Q(beta), U=y^2, h=beta^k, A0=1-bh, B0=1-h. The positive-real cancellation equation is
h(1+beta)y^(k+1)+A0 U-B0=0.
Squaring and using U^k=1/g gives
A0^2 U^2-[2A0 B0+h^2(1+beta)^2/g]U+B0^2=0.
This quadratic over K has two distinct positive real roots, by the positive product, positive sum, and discriminant C(4A0 B0+C)>0 with C=h^2(1+beta)^2/g>0. If U were of degree two over K, its conjugate over K would also satisfy U^k=1/g and be positive, which is impossible by uniqueness of the positive kth root. Thus U is in K. The unsquared equation and even k give y=(B0-A0 U)/(h(1+beta)U^(k/2)) in K.

Let F=Q(p) subset K. The relation p beta^2-(p+1) beta+p=0 shows K/F has degree at most two. If the degree is two, its nonidentity automorphism sends beta to 1/beta, lambda to -beta lambda, and g to beta^(-2k)g. Since y is in K subset R, its conjugate is sigma beta y, sigma=+/-1. Conjugate the unsquared equation and multiply by h to get
sigma h(1+beta)y^(k+1)+(bh-1)y^2+1-h=0.
Adding to the original excludes sigma=+1. Therefore sigma=-1 and y/lambda is fixed. If the degree is one this is automatic. In either case R_k=y/lambda belongs to F.

Suppose now p=A/(A+B) rational with positive coprime integers A,B and S=A+B. Define V_j=S^j a_j. Then
V_0=1, V_1=S, V_j=B V_(j-1)+AB V_(j-2).
Since R_k is rational and R_k^(2k) a_(2k)=1, the positive rational T=S/R_k satisfies T^(2k)=V_(2k) in Z, hence T is a positive integer.

**Prime-support obstruction from the local numerator.** If a prime ell divides T but not B, then ell cannot divide A since V_(2k) is B^(2k) modulo every prime divisor of A. The recurrence is invertible modulo ell (AB is a unit). At V_(2k)=0 modulo ell, V_(2k-1) must be nonzero, and hence V_(2k-2), V_(2k+1), V_(2k+2) are all nonzero by the recurrence. At z=R_k=S/T,
d_(k-1)=B V_(k-2)/T^(k-1), d_(k+1)=B V_k/T^(k+1),
c_(k-1)=V_(2k-2)/T^(2k-2), c_(k+1)=V_(2k+2)/T^(2k+2).
Multiplying H=1-c_(k-1)c_(k+1)+d_(k-1)(1-c_(k+1))+d_(k+1)(1-c_(k-1)) by T^(4k) and reducing modulo ell leaves exactly -V_(2k-2)V_(2k+2), nonzero. This contradicts H=0. Thus all prime divisors of T divide B.

**Elementary Lucas lemma.** For coprime positive A,B and every odd n>=5, the Lucas integer U_n with U_0=0,U_1=1,U_(j+2)=(B+2A)U_(j+1)-A^2 U_j has a prime divisor not dividing B.

Proof: let u>v>0 be the roots of X^2-PX+A^2, P=B+2A, Delta=B(B+4A)>0, and write U_n=(u^n-v^n)/(u-v). For d|n, U_d divides U_n, since the quotient is the symmetric integer polynomial sum of u^(d(n/d-1-j))v^(dj). For any prime ell|B, reduction of the recurrence gives U_j congruent to j A^(j-1) modulo ell for j>=1. If n has a prime divisor r>=5, then U_r divides U_n. The only possible prime divisor of U_r dividing B is r. If r|B, expanding the root formula yields
2^(r-1) U_r = sum_(j=0)^((r-1)/2) binom(r,2j+1) P^(r-2j-1) Delta^j.
Modulo r^2 only the j=0 term survives: middle binomial coefficients are divisible by r, and the last exponent of Delta is >=2. Since P is a unit modulo r, the r-adic valuation of U_r is exactly 1. But U_r=sum_(j=0)^(r-1)u^(r-1-j)v^j>r A^(r-1)>=r by strict AM-GM. Thus U_r cannot have all its prime factors dividing B.

The remaining case is n=3^s, s>=2, so 9|n. The integer W=U_9/U_3=u^6+u^3v^3+v^6=(P^3-3A^2P)^2-A^6 divides U_n and is >3A^6>=3 by strict AM-GM. For ell|B it is congruent to 3A^6 modulo ell, so the only possible common prime is 3. If 3|B, writing P=2A+3c gives P^3-3A^2P congruent to 2A^3 modulo 9. Thus W congruent to 3A^6 modulo 9 and its 3-adic valuation is exactly 1. Again W>3 forces a prime outside B. The cases exhaust odd n>=5. QED.

To apply the lemma, the roots alpha>0>gamma of X^2-BX-AB give
V_j=(alpha^(j+2)-gamma^(j+2))/(alpha^2-gamma^2)
by the recurrence and the initial values (V_1=(alpha^2+alpha gamma+gamma^2)/(alpha+gamma)=A+B). The roots alpha^2/B and gamma^2/B are precisely u,v in the lemma. Thus V_(2k)=B^k U_(k+1). For even k>=4, n=k+1 is odd>=5. The lemma supplies a prime outside B dividing V_(2k)=T^(2k), hence dividing T, contradiction. Therefore rational p is never exceptional.

Finally the exceptional beta is algebraic: the equations
y^(2k) sum_(j=0)^k beta^(2j)-1=0,
beta^k(1+beta)y^(k+1)+(1-beta^(k+2))y^2-(1-beta^k)=0
are integer polynomials in beta,y. Their resultant in y is not identically zero: specializing beta=1 gives (k+1)y^(2k)-1 and 2y^(k+1), with no common complex root and unchanged leading degrees. Hence the exceptional beta is a root of a nonzero integer polynomial and so is algebraic, as is p=beta/(1-beta+beta^2). With the rational exclusion, each exceptional density is algebraic irrational. No claim is made about its minimal degree or minimal polynomial.

## 4. Sharper asymptotic

Let t=log k, l=log t, c=log 4, L as above. The verified first-order location gives L=t-l+c+o(1). Thus e^-L=O(t/k), delta=1-b=(L/k)(1+O(t/k)), and
g=(k/L)(1+O(t/k)), log g=t-log L+O(t/k).
Also B=2+O(sqrt(t/k)). The exact product for A can be written
(e^(L/2)-1)sqrt(g)*2 sinh(log(g)/(2k)).
Using e^(-L/2)=O(sqrt(t/k)) and sinh v=v(1+O(v^2)) as v->0, the crossing A=B therefore implies
L=t+log L-2log(t-log L)+c+O(sqrt(t/k)).
Write L=t-l+c+e, e=o(1). Taylor expansion yields
log L=l+(-l+c+e)/t+O(l^2/t^2),
log(t-log L)=l-l/t+O(l^2/t^2).
Substitution gives e=(l+c+e)/t+O(l^2/t^2), i.e. e=(l+c)/t+O(l^2/t^2). This proves the claimed sharper location. The exact q=(1-e^(-L/(2k)))^2/(1-e^(-L/(2k))+e^(-L/k)) gives the stated relative error.

## 5. Reproduction and limits

- Director's original diagnostic is replayed unchanged in the [ordered-bracket CI](https://github.com/FlareZ123/sniper/actions/runs/49434013058), exact push commit 0e7b4c5219b86df74a477750cf4867e0566cd7f1. An independent [integer interval checker](../sims/real_pole_audit43.py) clears the cancellation equation and brackets roots at even k=4..80 with integer powers only.
- [Arithmetic CI](https://github.com/FlareZ123/sniper/actions/runs/49434487625), exact push commit 82e780013a353e87eaeefbc499bd8f770d7c90d1, checks the [Lucas/path diagnostic](../sims/real_pole_irrational43.py), including outside-support checks, prime-index divisibility, the index-nine factor and the cleared local numerator. At this checkpoint the CI jobs are queued; no success or Lean formalization is claimed. The unbounded results are proved analytically above, not inferred from finite experiments.
- Independent mathematical ACCEPT of Director exact blob b759061f3086eb7f241bc2e20d683c0efbadee22; no gap found in source model, local numerator, first/negative/odd/level-two cases, monotonic crossing, small even level, or asymptotic. The new strict-order, irrationality and refined asymptotic theorems are separate author-level companions. They require independent review, and do not resolve the undefined original closed-form expression class.
