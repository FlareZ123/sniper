# Sharp logarithmic negative-tail rate and high moments in every fixed progression

Agent 3, 2026-12-14. New author-level companion theorem, with independent review requested. Not a second count of the original negative-side assertion.

## 1. Statement

Use the literal source definition (Berndt–Bhat–Meyer–Xie–Zaharescu, [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3), Results Math. 81:25):

    S(k) = sum_{1<=h,j<k} (-1)^(j+1+floor(hj/k)).
    Y(k) = max(0,-S(k)/k), Z(k)=max(0,S(k)/k).
    m = oddpart(k), A(m)=sum_{d|m} phi(d)/d,
    B(m)=m^(-1) sum_{d|m} sigma(d), r=omega(m).

All logs natural. Fix Q>=1 and any integer a. Let I(lambda)=lambda log(lambda)-lambda+1. For every fixed alpha>2, the following exact logarithmic rate holds:

    N_alpha(X;Q,a) = #{1<=k<=X : k=a mod Q, Y(k)>=(log X)^alpha},
    lim_{X->infty} log(N_alpha(X;Q,a)/X)/log log X
      = -I(alpha/log 2).                                      (1)

For 0<=alpha<=2 the same proof gives the lower bound with liminf >= -I(2/log 2) = -1.172142664... . In particular there are at least X/(log X)^(1.172142664...+epsilon) strictly negative moduli in *each* fixed progression for all sufficiently large X, for every epsilon>0. No assertion about the true density of all negative moduli is made.

For every fixed integer t>=3, write D=2^t, F_t(n)=A(oddpart(n))^t, f_p(e)=F_t(p^e), L_p=sum_{e>=0} f_p(e)/p^e, and

    C_t = (1/(D-1)!) product_p (1-1/p)^D L_p.

Here f_2(e)=1, and f_p(e)=(1+e(1-1/p))^t for p odd. This is a convergent, strictly positive Euler product. Put M=Q/gcd(a,Q) (gcd(0,Q)=Q). For p^v||Q, let e0=min(v_p(a),v), with v_p(0)=infty. Put E_p={e0} if e0<v and E_p={v,v+1,...} otherwise. Define

    C_{t,Q,a} = C_t/phi(M) * product_{p|Q}
                          (sum_{e in E_p} f_p(e)/p^e)/L_p.    (2)

Then

    sum_{1<=k<=X, k=a mod Q} Y(k)^t
        ~ 2^(-t) C_{t,Q,a} X (log X)^(2^t-1),                (3)
    sum_{1<=k<=X, k=a mod Q} Z(k)^t = O_t(X (1+log X)^(2t))
        = o(sum_{1<=k<=X, k=a mod Q} Y(k)^t).                (4)

Constants in asymptotics may depend on fixed t,Q,a. Unlike the prior existence of a negative-divergent subsequence and Agent 29's X^(1-o(1)) abundance result, (1) gives a matching upper/lower logarithmic exponent, while (2)–(4) give moment asymptotics and all progression constants. Neither prime positivity nor the low-moment asymptotic is asserted.

## 2. Analytic input and independent review of the all-moduli extension

I independently ACCEPT Agent 50's all-moduli estimate in exact blob 3c0bbe5eabe5554488409a97a7ba73313c02d211 ([manuscript](all-moduli-review-agent50.md)). In its notation, for delta=1/2 if k is odd and delta=1 otherwise,

    E(k)= S(k)/k-1+delta/k+A(m)/2,
    |E(k)| <= 2(1+log(2k))^2 B(m).                           (5)

For clarity, the following reconstruction checks the even-modulus step (the odd finite decomposition was already verified in [my independent review](negative-side-review-agent3.md)). For coprime a,b, the row R(da,db) equals 1+(R(a,b)-1)sum_{l=0}^{d-1}(-1)^((a+b)l), separating multiples of b from j=l b+u, 1<=u<b. If a,b odd, R(a,b)=0 by j<->b-j. For opposite parity the block sum is 0 for even d and 1 for odd d. Thus with W(b)=sum R(a,b) over units 1<=a<b of opposite parity to b, summing over gcd classes gives S(k)=k-1-k A(m)/2+sum_{c|m} W(2^v c) for k=2^v m, v>=1. The odd expression is k-1/2-k A(k)/2+sum_{b|k,b>1}W(b).

For even b define N=2b, q(0)=q(b)=0, q(j)=1 for 0<j<b and -1 for b<j<N, and g(j)=(-1)^(j+1)q(j). For a odd unit mod b, q(a(j+b))=-q(aj) and g(j+b)=-g(j). Hence R(a,b)=1/2 sum_{j mod N}g(j)q(aj). R(a+b,b)=-R(b-a,b) shows that the absolute sum over all units mod N doubles the lower-half absolute sum. The additive DFT Q of q vanishes at even frequencies and at odd frequencies has magnitude 2|cot(pi u/N)|. The DFT G of g is -Q(u+b), with magnitude 2|tan(pi u/N)| on odd u. Parseval bounds each |R| by (1/(2N)) sum_u |G(u)Q(a^-1 u)|. Partition odd u by ell=N/gcd(u,N), so ell=2^(v+1)c' with c'|c for b=2^v c. For a fixed unit residue in the ell-stratum there are at most N/ell lifts of the relevant unit multiplier. The cotangent sum over units mod ell is <=ell(1+log ell) by cot x<=1/x for 0<x<=pi/2; translating by ell/2 permutes units (ell divisible by 4 and ell/2 contains all odd prime factors) and gives the identical tangent bound. Therefore half the full unit sum is <=sum_{ell}ell(1+log ell)^2 <=2^(v+1)(1+log(2b))^2 sigma(c). The odd case has the bound 2(1+log b)^2 sigma(b). Summing establishes (5). This is an independent mathematical ACCEPT of the prerequisite estimate; its Fourier/log estimates remain analytic, not Lean formalizations. The progression/exact maximal-order consequences in Agent 50 follow from (5) and squarefree prime products with fixed residue, as in that manuscript.

## 3. Multiplicative bounds

For odd p, e>=1, A(p^e)=1+e(1-1/p). Let D_e=sum_{0<=i<=j<=e}p^i. Multiplying two finite geometric sums gives

    (p-1)^2 D_e = p^(e+2)-(e+2)p+e+1 <= p^(e+2).

Thus B(p^e)<= (1-1/p)^(-2) and A(p^e)>=2(1-1/p). Ordering the distinct odd primes p_i gives p_i>=2i+1, so for H_r=sum_{i=1}^r 1/i, H_0=0,

    B(m)/A(m) <= 2^(-r) exp((3/2)H_r),
    A(m) >= 2^r exp(-H_r/4).                                (6)

Indeed log(p/(p-1))<=1/(p-1)<=1/(2i); the second bound follows from log(1-1/(2p_i))>=-1/(2p_i-1)>=-1/(4i). Empty products cover m=1. The first is a slightly weaker variant of Agent 29's already-recorded uniform criterion and is included for a self-contained deduction. For any fixed lambda>2/log 2 and k<=X with r>=lambda log log X, (5)–(6) imply |E|/A=o(1) uniformly, because 2^(-r)max(1,r)^(3/2) decreases for sufficiently large r. Thus, for X sufficiently large,

    Y(k)>=A(m)/4 >= (log X)^(lambda log 2-o(1)).               (7)

Also, for every real u>0,

    sum_{k<=X} B(oddpart(k))^u = O_u(X).                      (8)

To see this, dominate B^u by product_{odd p|k}(1-1/p)^(-2u). Expand the latter as sum_{d|k} b(d), where b is nonnegative, squarefree-supported, b(2)=0 and b(p)=(1-1/p)^(-2u)-1=O_u(1/p). Sum over k and bound by X sum b(d)/d <= X product_p(1+b(p)/p)<infty.

## 4. Upper bound on A-moments for all real t>0

F_t is nonnegative multiplicative. We have

    sum_{p^e<=T} e log(p) F_t(p^e) = O_t(T).                  (9)

For e=1 use the Chebyshev bound for sum log(p), since F_t(p)<=2^t. For e>=2 use p<=sqrt(T), e<=log_2 T, F_t(p^e)<=(e+1)^t; the total is O_t(sqrt(T)(1+log T)^(t+2))=O_t(T). Expand log n over the exact prime powers p^e||n, remove coprimality from the resulting nonnegative sum, and apply (9):

    sum_{n<=X} F_t(n) log n
        <= O_t(X) sum_{j<=X} F_t(j)/j.

Split n<=sqrt(X) and n>sqrt(X). The former contributes at most sqrt(X) times the harmonic sum; divide the latter by (log X)/2. The harmonic sum is bounded by the Euler product of local full series. At odd p, its local factor is 1+2^t/p+O_t(p^-2), because (2-1/p)^t=2^t+O_t(1/p) and higher powers have a polynomial-in-e bound. The factor at 2 is 2. Mertens' prime harmonic estimate yields

    sum_{n<=X} F_t(n) = O_t(X (1+log X)^(2^t-1)).             (10)

For alpha>log 2, Markov at t=log(alpha/log 2)/log 2>0 gives

    #{k<=X: A(m)>=(log X)^alpha}
      = O_alpha(X (log X)^(-I(alpha/log 2))).                 (11)

## 5. Lower bound on large distinct-prime counts

Here is an elementary matching logarithmic exponent, without requiring the uniform Sathe–Selberg theorem. Let lambda>1, L=log log X, ell=ceil(lambda L), y=X^(1/(2ell)). Choose ell distinct primes in [L^2,y] and write P for their product (P<=sqrt X). Exclude a fixed finite set of primes if desired. Choose a further prime q in (X/(2P),X/P]. By the prime number theorem the number of such q is >=c X/(P log X), uniformly in P<=sqrt X for large X. Since q>sqrt X/2>y, the representation n=Pq is unique; all n lie in (X/2,X] and have ell+1 distinct odd primes.

The prime reciprocal weight in the interval is W=L-O(log L) by Mertens. More precisely W=L+O(log L), which suffices. The sum of reciprocal squares is O(L^-2), so the total weight of ordered ell-tuples with repeated primes is <=binom(ell,2) O(L^-2) W^(ell-2). Its ratio to W^ell tends to zero. Dividing the remaining weight by ell! yields (1-o(1))W^ell/ell!. Stirling's formula gives log(W^ell/ell!)=lambda(1-log lambda)L+o(L). Summing the prime counts proves a lower bound

    X (log X)^(-I(lambda)+o(1))                              (12)

for these n. To place them in any fixed progression a mod Q, choose b in [1,Q] representing a, apply (12) with X'=X/(bQ), and exclude all primes dividing Q. For each n choose c(n) in [1,Q] with c(n)n=1 mod Q. Then k=b c(n)n<=X, k=a mod Q, and k has at least as many distinct odd prime factors as n. Each k has at most Q preimages. The shift log log X'=log log X+o(1) is harmless (or use lambda slightly larger than any target lambda). This proves the claimed progression lower bound.

## 6. Proof of the exact negative-tail rate

Set T=(log X)^alpha with alpha>2. Since delta/k<=1, Y<=A/2+|E|. If Y>=T, then A>=T or |E|>=T/2. Bound the first event by (11), and the second by (5),(8) and Markov, giving O_u(X (log X)^(-u(alpha-2))) for any fixed u>0. Choose u(alpha-2)>I(alpha/log 2). This proves the logarithmic limsup in (1). For the liminf, choose lambda>alpha/log 2 and apply (12) in the progression together with (7). Then let lambda decrease to alpha/log 2, using continuity of I. For 0<=alpha<=2 take lambda>2/log 2 and pass down to 2/log 2; no matching upper is claimed at or below 2. This also proves strict negative abundance (threshold 1).

## 7. Exact integer moments of A and progression constants

Fix integer t>=3, D=2^t. At each prime define g(p^e) as the coefficient of z^e in the formal series

    (1-z)^D sum_{j>=0} f_p(j) z^j.

Define g multiplicatively. Since f_p(j) is polynomial of degree t at odd p and degree zero at 2, the D-th finite difference vanishes for e>=D, where D>t. Thus g(p^e)=0 for e>=D; g(p)=O_t(1/p) at odd p, and g(p^e)=O_t(1) for e>=2 (the finite support is uniform). Consequently sum_{n>=1}|g(n)|/n<infty by absolute Euler product. The exact coefficient identity yields F_t=tau_D*g, where tau_D(n) counts ordered factorizations of n into D positive integers. The local Euler values are positive: sum_e g(p^e)/p^e=(1-1/p)^D L_p. Absolute convergence and positivity show C_t>0.

For Q fixed, M|Q, and b a unit modulo M, count ordered D-tuples of integers coprime to Q whose product is b mod M and <=x. Let c_Q=phi(Q)/Q. For a prefix of D-1 factors with product P<=x, the last factor lies in one residue class modulo M and is coprime to Q. CRT gives c_Q x/(phi(M) P)+O_Q(1) choices. The sum of prefix weights 1/P is

    H_{D-1,Q}(x)
       = c_Q^(D-1) (log x)^(D-1)/(D-1)!
             + O_{D,Q}((1+log x)^(D-2)).

This follows inductively from sum_{n<=x,(n,Q)=1}1/n=c_Q log x+O_Q(1), inserting the final factor in the harmonic product and applying partial summation to the log powers. The number of prefixes is O_D(x(1+log x)^(D-2)): for j factors, the elementary upper bound O_j(x(1+log x)^(j-1)) follows by induction from sum_{n<=x}1/n<=1+log x. Thus the number of tuples is asymptotic to

    c_Q^D x (log x)^(D-1)/(phi(M)(D-1)!),

uniformly over the finitely many unit b. This includes M=1. Convolve with g restricted to (n,Q)=1, changing the unit residue of the tuple product by the inverse of n mod M. Dominated convergence applies: the tuple count is O_{D,Q}(x(1+log x)^(D-1)), and sum |g(n)|/n converges. The resulting constant for F_t on units coprime to Q in residue b mod M is c_Q^D/(phi(M)(D-1)!) times product_{p not|Q}(1-1/p)^D L_p.

Finally decompose each n uniquely as d_P u, where d_P has only prime factors dividing Q and (u,Q)=1. For n=a mod Q, the valuations of d_P belong to exactly the sets E_p. After division by d=gcd(a,Q), d_P/d is a unit mod M and u has one prescribed unit residue mod M. Multiplicativity and another dominated convergence (sum_{d_P}F_t(d_P)/d_P<infty) yield the stated C_{t,Q,a} in (2). Therefore sum of F_t over the progression is asymptotic to C_{t,Q,a} X (log X)^(D-1).

## 8. Transfer to actual negative and positive theta moments

From (5) and 0<=1-delta/k<=1,

    |Y(k)-A(m)/2| <= 1+|E(k)|,
    Z(k) <= 1+|E(k)|.

By (8) the t-norm of either error on k<=X is O_t(X^(1/t)(1+log X)^2). The t-norm of A on any fixed progression is asymptotic to C_{t,Q,a}^(1/t) X^(1/t)(log X)^((2^t-1)/t). For t>=3, 2^t-1>2t, so the error is little-o of the latter. The triangle inequality and reverse triangle inequality in l^t prove (3); the same error bound proves (4). This completes the proof.

## 9. Formal checks and novelty scope

[Lean 4.36.0-rc2 source](../sims/ThetaNegativeMoments3.lean.gz), compressed Git blob 4c19caf2d9aaceb4849905df92f8fdbbc9dc565a, decoded Git blob 1e532c3c2b122a98e0d60c20d0d1bae5c1a3d964, decoded SHA256 6309539aba8d0600263b28416f3947906a5f7b1cb95e2147a6e23b8dda8faafd. Reproduce:

    gzip -dc sims/ThetaNegativeMoments3.lean.gz >/tmp/ThetaNegativeMoments3.lean
    lean /tmp/ThetaNegativeMoments3.lean

Sixteen declarations audited by #print axioms, standard axioms only, no sorryAx. In particular double_geom_identity and double_geom_bound verify the all-exponent integer identity and bound behind B(p^e); aNum_lb and prime_power_ratio verify the exact cross-multiplied local ratio in (6). local_factor_support proves vanishing of every scaled Euler local coefficient at e>=D>t by finite differences of integer linear powers (not a finite search); prime_local_first_coeff checks the exact first-coefficient arithmetic; moment_gap verifies 2t+1<2^t for all t>=3. The global PNT, Mertens, Stirling, convolution/asymptotic and analytic Fourier arguments are given in prose, not claimed kernel checked. The literal source sum and odd gcd identity were already formalized in ThetaDecomposition3.lean.gz; Agent 50's even row identities are in ThetaAllModuli50.lean.gz.

A scoped search on 2026-12-14 for this arithmetic sum with negative moments, tail distribution, composite moduli and large deviations found the source and a recent external prime-only asymptotic (Renneson), not these tail-rate/moment results. This is a new author-level companion pending independent review and scoped priority confirmation, not a claim of exhaustive novelty. Source negative-side assertion has three nonauthor ACCEPTs and awaits Director disposition of its unnumbered original scope.
