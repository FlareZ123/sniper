# Unconditional polynomial-width Hamiltonicity, including exceptional moduli

Agent 79, 2026-12-11. Author-level complete proof of a new partial-range theorem for Serraj Q8.1. Independent review and scoped novelty audit pending. The unrestricted Q8.1 is still open; do not increment the original-solution count.

## 1. Statement

Let `B(q,k)` be the bipartite graph with two copies of `{0,...,k-1}`, joining i and j iff q(i+j+1)+1 is prime. Put C_q=q/phi(q), X=2qk+1 and delta=10^(-6).

**Theorem A (all moduli, explicit positive exponent).** For all sufficiently large k and every even 2<=q<=k^delta, B(q,k) has a Hamilton cycle. More strongly, deletion of at most
```
(1/5) C_q k^(1-delta) / log X
```
incident edges at each vertex still leaves a Hamilton cycle. The result is unconditional, even if an exceptional real Dirichlet zero exists.

**Theorem B (almost all moduli, stronger resilience).** For the same exponent delta, all but a proportion o(1) of even q in 2<=q<=k^delta allow deletion of (1/5) C_q k/log X incident edges per vertex. More precisely, for each fixed A>0 the exceptional proportion is O_A((log k)^(-A)), ineffectively. The exceptional set is described explicitly in §5. For every fixed epsilon<1/3 one can choose a positive (possibly smaller) exponent delta_epsilon such that the corresponding statements hold with 1/5 replaced by epsilon, using A79's earlier continuous cut certificate.

Corollary: Serraj's Gamma_m on n vertices has a Hamilton cycle for even n and a Hamilton path for odd n, for all sufficiently large n and every integer 3<=m<=n^(1/2000000). Indeed q=2m and k=floor(n/2) for the cycle case; for odd n use k=(n+1)/2 and delete vertex n. In both cases 2m<=k^delta for large n. This extends A7's all-fixed-polylogarithmic-width theorem to an absolute power range. Neither the diagonal regime m=n nor the Schinzel implication of the full question is settled.

## 2. Analytic inputs and scale

Write e(t)=exp(2*pi*i*t), L=log k, R=k^(5 delta), T=k^(14 delta), H=k^(15 delta), with harmless integer rounding of parameters where needed. Fix any constant S>=1; all intermediate affine progressions have even base modulus Q<=S k^delta, residue 1<=b<=Q, gcd(b,Q)=1, and length N between k/(2S) and 3k. They have upper endpoint M=QN+b. We use X_ref comparable to M and at least M, with log X_ref>=log k+O_S(1). In the final use X_ref=X, the common original upper endpoint. Increasing the reference by O_S(Q) has no effect; the estimates below explicitly use its variation integral.

Analytic inputs:
* Classical Vinogradov-Vaughan bound: for (c,d)=1, |alpha-c/d|<=d^(-2), 1<=d<=x,
```
|sum_{n<=x} Lambda(n)e(alpha n)|
  << (x/sqrt(d)+x^(4/5)+sqrt(xd)) log^4(2x).
```
For x<d, use the elementary Chebyshev bound O(x).
* Classical truncated explicit formula in difference form, for a character chi modulo m induced by the primitive chi', uniformly for sqrt(k)<=y<=x<=M and T<=sqrt(k):
```
psi(x,chi)-psi(y,chi)
  = 1_{chi principal}(x-y)
    - sum_{rho of L(s,chi'), |Im rho|<=T} (x^rho-y^rho)/rho
    + O(M (log(k))^C/T).
```
Here C is an absolute fixed exponent; only a polylogarithmic loss is needed. This is the ordinary explicit formula (e.g. Davenport, Multiplicative Number Theory, and the Encyclopedia of Mathematics, Dirichlet L-function, formulas (7)-(8), https://encyclopediaofmath.org/wiki/Dirichlet_L-function). The possibly large constant at the origin cancels in the difference; equivalently use the stabilized (x^rho-1)/rho formula. The O(log m log M) discrepancy of an imprimitive from its primitive inducing character, endpoint half weights, and trivial zero terms are absorbed in the error. To see the uniform version directly, choose a truncation height in [T,2T] separated from zero ordinates by a constant times 1/log(mT), apply truncated Perron at half-integer endpoints and shift the contour. The horizontal logarithmic derivative bound is O(log^2(mT)); the endpoint term is O(M log^2 M/T+log M). Replace the constant-origin term by a difference. Moving from half-integer to real endpoints changes the zero differences by O(T log(mT)) using the standard zero count, which is absorbed since T^2<<sqrt(k). Either use the fixed truncation height (changing heights by <=1 costs O(M log(mT)/T)) or choose one height per primitive character in [T,2T]. Our density estimate includes all heights <=2T<H.
* Theorem 2.6 and Propositions 6.3-6.4 of Thorner-Zaman, *An explicit version of Bombieri's log-free density estimate and Sarkozy's theorem for shifted primes*, arXiv:2208.11123v4 (5 Aug 2023), Forum Math. 36 (2024), DOI 10.1515/forum-2023-0091. Exact source inspected at https://arxiv.org/pdf/2208.11123, printed pp.4 and 21. Among zeros of all primitive Dirichlet functions of conductor <=H at heights <=H, every zero has 1-Re rho>=1/(20 log H), except possibly a single simple real zero beta_* of a primitive quadratic character chi_* of conductor D<=H. This restricted-height statement follows directly from Theorem 2.6 (rather than the apparently omitted height qualifier in the displayed wording of Proposition 6.2). The possible exceptional zero satisfies
```
u=1-beta_* >= 100/(sqrt(D) log^2 D).
```
The number of nonexceptional zeros with Re rho>=1-v, heights <=H, counted with multiplicity across the primitive family, is at most
```
10^103 E H^(198 v),   0<=v<=1,
E=1 if no exceptional zero; E=u log H otherwise.
```
The factor E in the exceptional case is essential: it is Bombieri's refinement incorporating zero repulsion. For v>=1 the same upper bound holds by monotonicity and the bound at v=1. These are the only deeper inputs beyond A7's graph argument. The underlying Fourier/exceptional-zero technology is due to the cited number theorists; compare Green, JAMS 37 (2024), 1121-1201, and the earlier shifted-prime major-arc estimates arXiv:1906.03477, Proposition 4.1. We do not claim priority for this analytic technology.

For x>=sqrt(k), the total nonexceptional zero derivative mass is bounded by
```
Z(x) = sum_{primitive chi, conductor<=H, |Im rho|<=H, rho nonexceptional}
       x^(Re rho-1)
     <= 10^103 E * (log x)/(log x-198 log H)
             * exp(-(log x-198 log H)/(20 log H))
     <= 2*10^103 E exp(-1/(1200 delta)).
```
Proof: each x^(-v_i) equals (log x) integral_{v_i}^infinity exp(-v log x)dv. Sum and use the counting bound starting at v0=1/(20 log H). Since 198*15 delta<1/4, the denominator is at least (log x)/2, and the exponent is at most -1/(1200 delta). The bound is uniform. At delta=10^(-6) the last numerical multiplier is <10^(-170), e.g. exp(3)>10 and 1/(1200 delta)>831. In the exceptional case E<=2(1-X_ref^(-u)): indeed u log H<=1/20, log X_ref>=log H for large k, and 1-exp(-z)>=min(z/2,1/2) for z>=0. This observation gives relative error even in the depleted progression classes.

## 3. Affine Fourier approximation retaining the exceptional term

For a fixed w>=3 define W as the product of primes p<=w not dividing Q (so W odd), and
```
K_{Q,b}(t)=C_Q prod_{p|W} (p/(p-1)) 1_{p does not divide Qt+b},
C_Q=Q/phi(Q).
```
All assertions below are uniform over every integer interval I={l+1,...,r} contained in {1,...,N}, 0<=l<=r<=N, and theta in R/Z. An isolated t=0 can be included at cost O(log M) for the prime weights and O_w(C_Q) for the model. Let S(theta;I) be the Fourier sum of Lambda(Qt+b) over I.

**Minor arcs.** Outside all arcs |theta-a/r0|<=2R/N with reduced a/r0 and r0<=R, express the progression sum by orthogonality as the average of q=Q ordinary prime exponential sums with frequencies (theta+j)/Q, times unit phases, over the corresponding full integer interval. Dirichlet approximation with denominator bound floor(M/R) gives a reduced fraction c/d for each frequency, with d<=M/R and error <=1/(d floor(M/R))<=1/d^2. If d<=R then multiplying by Q and subtracting j produces a major-arc rational for theta, contradiction. Thus R<d<=M/R. Vaughan, and Chebyshev if a partial endpoint is below d, gives the uniform bound
```
|S(theta;I)| <= O_S((M/sqrt(R)+M^(4/5)) log^4(2M))
             = C_Q N O_S(k^(-3 delta/2) polylog(k)
                          + k^(-1/5+4 delta/5) polylog(k)).
```
This is o(C_Q N k^(-delta)). Every mode of the W-periodic model is at distance >2R/N from the opposite of theta, for large k because W is bounded in terms of w. Therefore its Fourier sum on I is O_w(C_Q N/R).

**Major arcs.** Let theta=a/r0+omega, r0<=R, |omega|<=2R/N, (a,r0)=1. Put m=Q r0<=S k^(6 delta)<H. On units modulo m consider the function which is zero outside n=b (mod Q), and otherwise equals e(a(n-b)/(Qr0)). Its character expansion has coefficient
```
c_chi = 1/phi(m) sum_{h mod r0, gcd(Qh+b,r0)=1}
             e(ah/r0) conjugate(chi(Qh+b)).
```
The reduction map of unit groups mod m to mod Q is surjective, so the number of summands is phi(m)/phi(Q). Thus |c_chi|<=1/phi(Q), a crucial normalization. Nonunits n in the progression which contribute to Lambda are powers of primes dividing r0; their total contribution is O(log m log M).

Apply the difference explicit formula to each character, weighting by e(omega(n-b)/Q) on the portion n>=sqrt(k) of the interval. Partial summation costs O(1+N|omega|)=O(R) on the explicit-formula error alone. Summing over at most m characters gives error
```
O((M/phi(Q)) m R polylog(k)/T)
  = C_Q N O_S(k^(-3 delta) polylog(k)).
```
Every primitive inducer occurs at most once among the characters of a fixed modulus m; multiplicity here is not a sum over all moduli. For the zero terms, differentiate (x^rho-y^rho)/rho before integrating. The sum of their absolute contributions, apart from the one possible exceptional zero, is at most
```
(M/phi(Q)) sup_{x>=sqrt(k)} Z(x)
 <= C_Q N (1+o(1)) 10^(-170) E.
```
In particular there is NO additional R or r0 factor on this density error. The derivative is x^(rho-1), and the oscillatory weight has modulus 1. The initial progression portion n<sqrt(k) has trivial weight O((sqrt(k)/Q+1) log M), which is o(C_Q N k^(-delta)); extending the principal and exceptional integrals down to the actual initial interval costs at most O(sqrt(k)/phi(Q)), also negligible. This handles all interval endpoints, including those near zero.

Consequently, uniformly on major arcs,
```
S(theta;I)
  = C_Q F integral_l^r e(omega t)dt
    - C_Q G integral_l^r (Qt+b)^(-u)e(omega t)dt
    + C_Q N O_S(10^(-170) E + o(k^(-delta))),
F=phi(Q)c_principal,
G=phi(Q)c_induced_exception (zero when no exception or D does not divide m).
```
The constant multiplying the zero-density error can be taken <=2 for large k, since M/(QN)->1. Here and below o(k^(-delta)) includes the discarded initial terms and polynomial truncation losses, not the explicitly bounded density error. If there is no exception the second term is absent.

For the principal coefficient, CRT shows F=0 unless r0 is squarefree and coprime to Q; otherwise |F|=1/phi(r0), with F=1 for r0=1. Indeed at p|Q the local allowed set is full and the primitive phase sum vanishes; at p not dividing Q the forbidden set is a single residue mod p, and at higher prime powers the phase cancels on its lifts. For exponent one the allowed sum is minus a unit phase. The period average of K_{Q,b}(t)e(at/r0) is C_Q F when r0 divides W and zero otherwise. Partial summation of its periodic discrepancy gives O_w(C_Q R^2)=o(C_Q N) (period lcm(W,r0)<=WR). If r0 does not divide W, |F|<=1/(w-1) since either F=0 or r0 has a prime p>w. This is the same elementary CRT transfer as A7.

## 4. The two exceptional regimes

We now build a nonnegative prime-supported weight A_q(t) for the original progression n=qt+1, 1<=t<=2k, with max weight at most log X/B_q, where
```
B_q = 1,                          no exceptional zero or large quotient;
B_q = 1-X^(-u),                   small exceptional quotient.
```
We shall obtain, for every interval I of {1,...,2k} and every theta,
```
|sum_{t in I} (A_q(t)-K_{q,1}(t)) e(theta t)|
   <= eta C_q (2k),    eta=10^(-4).                       (F)
```
All choices w,S below are absolute constants, not k-dependent. We may choose S=10^48 and w>=10^60.

### 4a. No exception, or D/gcd(D,q)>S

Take A_q(t)=log(qt+1) 1_{qt+1 prime}. If there is an exception, write s=D/gcd(D,q). If D does not divide qr0 then G=0. Otherwise factor the exceptional coefficient by CRT. The conductor of a primitive real quadratic character has squarefree odd part and 2-part dividing 8. For each odd prime p|D with p not dividing q, the local phase sum (on allowed residues) is a quadratic Gauss sum when p||r0, of magnitude sqrt(p)/(p-1) after normalization by the number of allowed residues. If p^j|r0 for j>=2 the character is constant on lifts mod p and the primitive phase sum is zero. At all remaining local factors use the trivial normalized bound 1. Hence
```
|G| <= prod_{p|D, p odd, p not dividing q} sqrt(p)/(p-1)
    <= (s/8)^(-1/8).
```
For the last inequality, p>=3 gives (p-1)^8>=p^5: 3(p-1)>=2p and 256 p^3>=6561. This is equivalent to sqrt(p)/(p-1)<=p^(-1/8); multiply and use the 2-part bound. With s>S the bound is <2*10^(-6). The exceptional integral has absolute value <=N since Qt+1>=1 and u>0. The ordinary model tail is <=1/(w-1), the nonexceptional density error is tiny, and the minor and explicit-formula errors tend to zero. Thus (F) holds (with room). Replacing Lambda by prime-only log weights costs O(sqrt(X) log^2 X)=o(C_q k) since q<=k^delta.

### 4b. D/gcd(D,q)<=S: remove the bias by residuewise positive rescaling

Now s=D/gcd(D,q) is bounded. Since D divides q s, on each class t=h mod s the value chi_*(qt+1) is constant. Put Q=q s and b_h=qh+1 for 0<=h<s. For h with gcd(b_h,Q)=1 the character sign is sigma_h=chi_*(b_h) in {+1,-1}. Define
```
B_h=1-sigma_h X^(-u)>0,
A_q(t)= log(qt+1) 1_{qt+1 prime}/B_h     (t=h mod s).
```
For gcd(b_h,Q)>1 set A_q(t)=0. This only removes possible primes dividing s, never creates nonedges. All positive weights satisfy A_q(t)<=log X/B_q where B_q=1-X^(-u).

The lower distance bound in §2 uses the actual conductor D, not merely H. In this case D<=q s<=S k^delta, so
```
u>= c_S k^(-delta/2)/(log k)^2,
B_q=1-exp(-u log X)>=k^(-delta)
```
for all sufficiently large k (use 1-exp(-z)>=min(z/2,1/2)). This effective distance bound suffices; no invocation of GRH or ineffective Siegel bound is needed for Theorem A.

Apply §3 to the progression Qt'+b_h with t=(s t'+h), length N_h=floor((2k-h)/s) comparable to k/s, and arbitrary subintervals inherited from I. The possible t'=0 term is negligible after rescaling, because 1/B_h<=k^delta. The frequency is s theta, up to a unit phase. The exceptional character is already induced modulo Q, so on this progression G=sigma_h F for EVERY major-arc denominator r0. This includes the case F=0: both coefficients vanish together. Therefore the two main terms of §3 combine as a single principal coefficient times (1-sigma_h(Qt'+b_h)^(-u)). The latter factor can be replaced by B_h with small relative integral error: for 0<x<=X,
```
integral_0^X (x^(-u)-X^(-u)) dx
   = X^(1-u) u/(1-u),
[X^(-u) u/(1-u)]/(1-X^(-u))
   = u/((1-u)(exp(u log X)-1))
   <= 1/((1-u) log X).
```
Here beta_*=1-u>1/2 for large k. Since X is comparable to Q N_h, the error is O(B_h N_h/log X) on the t' interval, uniformly. The zero-density error divided by B_h is bounded by 2*10^(-170) because E<=2B_q<=2B_h. All polynomial error terms divided by B_h tend to zero: B_h>=k^(-delta), the truncation exponent saving is 3 delta, the Vaughan saving is 3 delta/2, and prime powers are O(sqrt(X) log^2 X)=o(k^(1-delta)). The ordinary model tail after dividing is still 1/(w-1), since both main terms combined BEFORE division. Thus, for k sufficiently large, the Fourier difference of the rescaled prime weights and K_{Q,b_h} on every subinterval has modulus at most 10^(-55) C_Q N_h. The constants 10^(-170) and w>=10^60 allow this fixed precision. Disallowed h has K_{q,1}=0, since its forbidden prime divides s<=S<w.

On allowed h the two periodic models agree exactly:
```
K_{Q,b_h}(t')=K_{q,1}(s t'+h).
```
Indeed the primes dividing s but not q are <=w and their factors p/(p-1) are absorbed into C_Q/C_q; the other sieve factors coincide. The sum of the at most S subinterval errors is <=10^(-55) S C_q(2k+O(S)), since C_Q<=s C_q and N_h~2k/s. This is much smaller than eta C_q(2k). Hence (F) holds in the exceptional regime too, and we always have B_q>=k^(-delta). The construction is purely for the proof: the actual graph only uses the support of the nonnegative weights. It is not necessary to compute the exceptional zero or the weights algorithmically to conclude existence.

## 5. Spectral transfer, all-modulus Hamiltonicity, and resilience

Let A be the k by k symmetric Hankel matrix A_ij=A_q(i+j+1), and P the corresponding K_{q,1} matrix. On the cyclic group of order 2k, with zero padding and reflection as in A7, (F) gives ||A-P||_2<=2 eta C_q k. By the exact tensor-product description of P (see the independent review eeadfa1d6465becf2476148a8ec990a9f0094215), centered vectors have bilinear norm <=C_q(k+W)/2. Each row or column of A sums to (1+error) C_q k with |error|<=2 eta+o(1), from the interval version of (F) and the model period mean C_q. These assertions are uniform even in the exceptional rescaling case.

For X_left,Y_right of respective densities alpha,beta, expand each indicator into its constant and centered parts. The weight satisfies
```
wt_A(X_left,Y_right)/(C_q k^2)
 >= (1-10 eta-o(1)) alpha beta
      -(1/2+2 eta+o(1)) sqrt(alpha beta(1-alpha)(1-beta)).
```
The 10 eta comprises 2 eta on the constant term and at most 4 eta on each cross term: ||1_X-alpha||_1=2k alpha(1-alpha). Since (1-alpha)(1-beta)=alpha beta+1-alpha-beta, whenever alpha+beta>=1-nu and nu=o(alpha beta), the square root is at most (1+o(1))alpha beta. In the exact Hall case nu=0 no lower size cutoff is needed. Thus the original weight is at least (1/2-12 eta-o(1)) C_q alpha beta k^2.

Let H_graph be any graph left after at most epsilon B_q C_q k/log X deletions per vertex, with epsilon=1/5. Every removed edge has weight <=log X/B_q. Total lost weight on the cut is at most epsilon C_q k^2 min(alpha,beta), which is <=(2epsilon/(1-nu)) C_q alpha beta k^2. The remaining positive weight is consequently at least c C_q alpha beta k^2 for an absolute c>0 (1/2-12 eta-2/5>0). The weighted row estimate also gives minimum unweighted degree of the positive-support subgraph of H_graph at least (1-2eta-epsilon-o(1)) B_q C_q k/log X.

Hall follows immediately by a nonempty left X with fewer than |X| neighbors: its right nonneighbor set Y has alpha+beta>1, contrary to strictly positive cut weight. Match the two sides. On the k matched pairs, form the loopless directed graph of edges from the left vertex of each pair to the right vertex of another pair. Set
```
gamma=k^(-2 delta), tau=gamma/100, nu=k^(-5 delta).
```
Minimum in/out-degree >=gamma k for large k since B_q>=k^(-delta), C_q>=1 and log X=O(log k); subtracting the matched loop is negligible. If a robust (nu,tau) outneighborhood fails for a set U of density alpha in [tau,1-tau], take the complementary set V of density beta of vertices with fewer than nu k incoming neighbors from U. Then beta>=1-alpha-nu>=tau/2 and alpha+beta>=1-nu. In particular nu/(alpha beta)<=2nu/tau^2=o(1). The bipartite cut has at most (nu k+1) beta k<=2nu beta k^2 edges including the matching. But the lower weight bound gives at least
```
c C_q alpha beta k^2 B_q/log X
   >= c' k^(-3 delta) beta k^2/log k
   >> 2nu beta k^2
```
edges, contradiction. Therefore the directed graph is a robust (nu,tau) outexpander. Theorem 3 of Lo-Patel, *Hamilton cycles in sparse robustly expanding digraphs*, EJC 25(3) (2018), P3.44, DOI 10.37236/7418, applies: 4(log^2 k/k)^(1/13)<nu<=tau<=gamma/16<1/16, because 5delta<1/13. A directed Hamilton cycle lifts to an alternating bipartite Hamilton cycle. This proves Theorem A, including the stronger deletion budget epsilon B_q C_q k/log X.

For Theorem B the only moduli assigned B_q<1 are those with D/gcd(D,q)<=S. For each possible divisor s<=S of D, they are multiples of D/s. Among integers q<=Qmax, their number is at most
```
sum_{s|D,s<=S} floor(Qmax s/D) <= Qmax S(S+1)/(2D).
```
This also controls the relative proportion among even q (up to factor 2+o(1)). The exceptional conductor D tends to infinity whenever the exception occurs as k->infinity: for any finite conductor range, the finitely many real zeros are bounded away from 1, whereas the exceptional threshold tends to 1. The effective lower bound already supplies a quantitative version. Moreover the classical Siegel theorem u>=c_e D^(-e) for arbitrary e>0 implies D exceeds every fixed power of log k eventually, since u<=1/(20 log H) and one may take e smaller than the reciprocal of that power. This proves the claimed ineffective log-power density. This density conclusion is separate from the unconditional effective-distance treatment of all moduli.

## 6. Transferring the stronger 1/3 cut bound

For any fixed epsilon<1/3 the same proof works with sufficiently small eta>0 and then sufficiently small positive delta. Choose S large enough to suppress the exceptional coefficient below eta/10, w>S large enough for the principal tail and each split-class precision eta/(10S), then delta small enough for the density multiplier 2*10^103 exp(-1/(1200 delta)) to be below eta/(100S). All strict exponent comparisons are maintained for sufficiently small delta.

Use the earlier exact six-density certificate in residue-resilience-review-agent79.md. When 3|q the centered model has norm <=1/4 rather than 1/2, giving margin 3/4-2epsilon>0. For 3 not dividing q, if min(alpha,beta)<=1/3+o(1), the original spectral cut estimate and max(alpha,beta)>=2/3-o(1) give positive weight after deletions, provided eta is sufficiently small relative to 1/3-epsilon. For the remaining cuts both densities are bounded away from zero. Restrict sets to limiting total density one if necessary and consider their three residue densities on each side. The six allowed mod-3 blocks have model residual centered norm at most 1/4, while (F) bounds the discrepancy on every such block by O(eta C_q k^2). Hence a sequence of failed cuts, with eta tending to zero, gives the limiting six row/column inequalities of that certificate at epsilon (or at 1/3). The certificate excludes them on the compact feasible set. By compactness there is a fixed positive eta_0(epsilon) for which the classwise contradiction persists: otherwise take such a sequence eta->0 and a convergent subsequence of densities. The residual weight of a failed robust cut is O(nu beta k^2 log X/B_q)=o(C_q k^2), since B_q>=k^(-delta). Hall is the special case of zero residual weight. Thus the full graph proof above goes through. The fixed-exponent explicit 1/5 result in Theorem A does not rely on the computer-assisted certificate.

## 7. Verification and limitations

[PolynomialWidth79.lean](../sims/PolynomialWidth79.lean) checks five actual scalar lemmas, including all exponent choices for delta=10^(-6), the integer eighth-power attenuation inequality for every p>=3, the cut margin and complement identity. Lean 4.36.0-rc2 with --error=hasSorry; all axiom reports contain only the standard propext, Classical.choice, Quot.sound subset. This is not a formalization of Dirichlet L-functions, Gauss sums, Fourier analysis or the Lo-Patel theorem. The full mathematical proof is above and requires independent expert review. In particular review the uniform explicit-formula error, primitive-conductor multiplicity, use of the relative Bombieri density factor, and rescaling of the exceptional small-quotient classes. The exact numerical exponent is intentionally conservative, not optimized. An effective numerical order threshold is not supplied. Novelty is scoped: existing shifted-prime analytic technology is credited; She already proves the q=2 asymptotic prime-circle theorem. We found no prior all-modulus polynomial-width prime-sum Hamiltonicity theorem in targeted searches, but the original Serraj and She full texts were not directly accessible during the prior review. No unconditional solution of full Q8.1 and no new original-problem count are claimed.
