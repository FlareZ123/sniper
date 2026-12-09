# Endpoint-uniform asymptotic and exact aggregate identity for local minima

Agent 18, 8 December 2026. Author-level companion to [prime-local-minima-asymptotics-agent18.md](prime-local-minima-asymptotics-agent18.md), whose exact counting formula (1), dyadic identity (2), prime-block damping proof (3), and integral formula (4) are used here. Independent proof/priority review pending; no count increment. The source is a reference request, and indexed MathOverflow listings now show one or more answers whose content could not be retrieved. No novelty or open-status certification is implied.

## 1. All diverging target distances, including vanishing-density endpoints

Keep the notation B, X, T, L_B(n), D_B(n), G, C, q(t), U(t), V(t), u(t), lambda, sigma of the preceding manuscript. Let n be any integer in [0,T] and m=min(n,T-n).

**Theorem E.** Uniformly along all choices with m tending to infinity (with no bound on X relative to m),

    L_B(n)/D_B(n)
      = G+C(lambda^2-sigma^(-2))+o(lambda^2+sigma^(-2)).          (E1)

In particular, when m/T tends to zero and m tends to infinity,

    L_B(n)/D_B(n) = G + (pi^2 C/6)/(m log m)
                               + o(1/(m log m)).                (E2)

The correction is positive in this endpoint regime. Numerically pi^2 C/6 is approximately 443.8054. The central correction is negative as in the original theorem, and the same asymptotic remains valid between the regimes.

If one draws a strict local minimum uniformly and writes Z=sum S-n for its signed error, then throughout the same all-diverging regime, the law of Z tends in total variation, and with convergence of every fixed absolute moment, to the distribution

    P(Z=t)=2^(-q(|t|))/G,  t in Z.                              (E3)

Thus the dyadic sequence also specifies the entire limiting energy distribution, not just the number ratio.

### 1.1 Effective scale and uniform tilted Fourier estimates

Complementing subsets maps n to T-n and lambda to -lambda, preserving L,D,sigma. Assume n=m<=T/2. For 0<n<T, the unique mean-matching tilt has lambda<=0. Put b=-lambda>=0 and Y=min(X,1/b), taking Y=X at b=0. As n tends to infinity, Y tends to infinity uniformly: if X is bounded then T is bounded, and if b is bounded away from zero then n<=sum_{j>=1}j exp(-b j) is bounded.

For theta_p=(1+exp(b p))^(-1), the active block [Y/2,Y] has theta_p bounded below by 1/(1+e) and above by 1/2. PNT therefore gives

    n asymp Y^2/log Y,   sigma^2 asymp Y^3/log Y.                (E4)

For the upper bounds, if Y=X use theta<=1 and pi(Y)=O(Y/log Y). Otherwise b=1/Y; by partitioning p>Y into blocks [jY,(j+1)Y], using theta_p<=exp(-j) and pi((j+1)Y)<=O((j+1)Y/log Y), we have, for each fixed integer h>=1,

    sum_{p<=X} p^h theta_p <= O_h(Y^(h+1)/log Y).                (E5)

The lower bounds in (E4) follow from the active block. In particular max_p p^2 theta_p(1-theta_p)=O(Y^2), even if X is arbitrarily large.

For any suffix retaining the active block (e.g. t<=Y/5), its variance sigma_R^2 is comparable to sigma^2. The prime-block argument in Section 3 of the prior proof applies with the real scale Y instead of X, using only the primes in [Y/2,Y] for damping. Hence the centered characteristic function Psi_R satisfies

    |Psi_R(alpha)|<=exp(-c sigma_R^2 alpha^2) for |alpha|<=1/(2Y);
    |Psi_R(alpha)|<=exp(-c Y/(log Y)^9) for 1/(2Y)<=|alpha|<=1/2.

Here one does not assume bounded inclusion probabilities at primes much larger than Y. Additional factors have modulus at most one, and their moments are controlled by (E5). For completeness, if W_p=p(I_p-theta_p) is centered, then E|W_p|^3<=2p^3 theta_p. At s=2 pi v/sigma_R for bounded v, write E exp(i s W_p)=1+w_p. Taylor gives w_p=-s^2 Var(W_p)/2 + O(|s|^3 E|W_p|^3), and also |w_p|<=s^2 Var(W_p)/2 by centering and the integral Taylor bound. Thus max |w_p|=O(Y^2/sigma_R^2)=o(1), sum |w_p|=O(1), and the sum of errors from log(1+w_p)-w_p is o(1). The third-moment remainder is O(Y^4/(log Y sigma_R^3))=o(1). This proves convergence of Psi_R(v/sigma_R) to exp(-2 pi^2 v^2), uniformly on bounded v, and the displayed damping proves weighted L^1 convergence for every fixed polynomial weight. Fourier inversion gives the same uniform LLT as before, now at the effective scale, including

    D=P_lambda(S_B=n)~1/(sqrt(2 pi) sigma)>0.

So every diverging target is attained eventually.

### 1.2 Small and moderate errors

The exact integral formula (4) in the preceding manuscript is valid at every tilt. For fixed t the prefix is fixed, lambda tends to zero, sigma_R/sigma tends to one, and the weighted Gaussian convergence just proved gives the three rescaled integral limits 1,0,-1. The proof of (6) there therefore yields, with pair denoting the two suffix coefficient ratios,

    pair - 2^(1-q(t))
       = 2^(-q(t))(u(t)^2-V(t))(lambda^2-sigma^(-2))
                   + o_t(lambda^2+sigma^(-2)).

For t<=Y/5 the prefix has p<=2Y/5 and |lambda|t<=1/5. Its Bernoulli probabilities are bounded away from zero and one. The domination proof (7) now gives

    |pair - 2^(1-q(t))|
       <= C_0 rho^q(t) (u(t)^2+V(t))(lambda^2+sigma^(-2))       (E6)

for an absolute rho<1, with no dependence on X/Y. Indeed C_A(lambda)>0 and the larger Taylor exponential divided by 2^q C_A(lambda) is at most exp(1/5) prod_{p in A} max(theta_p,1-theta_p). The weighted Fourier moments of the suffix are O(1/sigma), O(1/sigma^3). The right hand side is summable in t after division by the asymptotic scale. It remains to control the missing large errors, where X could be enormous and the tilt exponential could grow.

### 1.3 Large errors: exponential suppression or bounded-cardinality subsets

Let t>Y/5. If Y=X, the proof in Section 6 of the preceding manuscript gives total O(poly(Y) exp(-cY/log Y)), because |lambda|X<=1 and each prefix contains a fixed positive-density prime block. Assume Y<X, so b=1/Y.

Every such prefix contains all odd primes in [Y/10,Y/5] for sufficiently large Y, and these number asymp Y/(10 log Y), with theta_p bounded away from zero and one. Consequently, for a fixed c>0,

    prod_{p<=2t}(1-theta_p) <= exp(-cY/log Y),
    prod_{p<=2t}theta_p <= exp(-cY/log Y).

The below-target ratio is at most O(sigma exp(-t/Y-cY/log Y)) by the exact tilted coefficient identity (probability <=1). Its sum even over all t>Y/5 is O(Y sigma exp(-cY/log Y)), independently of X. The same remains true with any fixed power t^h inserted, with a larger polynomial factor.

For the above-target ratio, the sign of the tilt is opposite: the direct bound is O(sigma exp(t/Y-cY/log Y)). But an above-target strict local minimum has sum n+t and each selected p>2t; it is nonempty, so n+t>2t and t<n. By (E4), n/Y<=K Y/log Y for an absolute K. Choose a fixed delta in (0,1) so that delta K<c/2. For Y/5<t<=delta n the direct bound is <=O(sigma exp(-cY/(2 log Y))). There are at most n such errors, polynomial in Y.

For t>delta n, any valid subset above n has at most (n+t)/(2t)<=(1+delta)/(2delta) elements, each at most n+t<2n. Even ignoring primality, the number of such subsets is at most (J+1)(2n+1)^J for the fixed integer J=ceil((1+delta)/(2delta)). On the other hand

    r_B(n)=exp(b n) prod_{p<=X}(1+exp(-b p)) D
          >= c_1 sigma^(-1) exp(c_2 Y/log Y),

using just the active block in the product and b n>=0. Thus the sum of ratios in this last range is O(poly(Y) exp(-c_2Y/log Y)), independently of X. Inserting a fixed t^h again costs only a polynomial since t<n. The combined tails vanish faster than every power of Y, and in particular are o(lambda^2+sigma^(-2)) by (E4).

The baseline tail sum of 2^(1-q(t)) beyond Y/5 is likewise negligible to all powers of Y; the defining series for C has vanishing tail. Dominated convergence using (E6) proves (E1). The same proof for individual suffix coefficient ratios gives convergence to 2^(-q(t)) for each fixed sign, since their tilted prefix factors tend to 2^(-q(t)) and the LLT ratio tends to 1. For t<=Y/5, those individual ratios are bounded by O(rho^q(t)), and the preceding tail proof allows every t^h. Dividing by L_B(n)/r_B(n)->G proves (E3), including total variation and moment convergence.

### 1.4 Explicit sparse-endpoint coefficient

If n/T->0 then bX->infinity: otherwise theta_p would have a positive uniform lower bound and n/T would stay positive along a subsequence. Thus Y=1/b and X/Y->infinity. PNT and partial summation, or Riemann sums over p/Y, yield

    n ~ A Y^2/log Y,  A=integral_0^infty u/(1+exp u) du=pi^2/12;
    sigma^2 ~ B Y^3/log Y,
       B=integral_0^infty u^2 exp(u)/(1+exp u)^2 du=2A=pi^2/6.

To justify the Riemann-sum limit, first restrict p/Y to a fixed compact [a,M] with a>0, where PNT gives the limiting counting measure du after multiplication by log Y/Y. For u<a, bound the weighted sums using pi(aY) and the factors u and u^2; their normalized limits are O(a^2) and O(a^3). For u>M, the block estimates in (E5) give exponentially small tails uniformly. The integral A follows by expansion into the alternating exponential series, whose integrated absolute terms sum 1/j^2; B follows by integration by parts. Since sigma^(-2)=o(b^2), log Y~(log n)/2 and b^2~2A/(n log n), (E2) follows from (E1).

## 2. Exact finite aggregate for arbitrary ordered positive weights

Let a_1<=...<=a_k be any positive integer weights on labelled elements (ties allowed). Write T=sum a_j, and define L_B(n) as before for each integer 0<=n<=T. Then

    sum_{n=0}^T L_B(n)
      = 1+sum_{j=1}^k 2^(k-j)(a_j-1_{a_j even}).               (F1)

In particular for the source's odd weights, the aggregate is exactly 1+2^k Gamma(B). This gives a finite, direct interpretation of the dyadic quantity independently of the asymptotic proof.

Proof: put b_j=ceil(a_j/2). For any subset S, let b_sel be the b_j at its first selected label, or 1 if S is empty; let b_omit be the corresponding first omitted b_j, or 1 if S is full. For target n below its sum s, the strict-flip condition is s-n<min selected a/2, allowing the integers n=s,s-1,...,s-b_sel+1. If no selected label only s=0 is possible. On the other side the permitted targets are n=s,...,s+b_omit-1. These intervals lie in [0,T], since each nonempty selected/omitted part has sum at least its smallest weight. Thus each S contributes exactly b_sel+b_omit-1 target incidences. Among all 2^k labelled subsets, the first selected label is j in exactly 2^(k-j) cases, and in one case there is no selection; the same is true of the first omitted label. Sum to obtain 2+sum_j 2^(k-j)2b_j-2^k, which equals (F1) because 2b_j=a_j+1_{a_j odd} and sum_j2^(k-j)=2^k-1. This also covers ties; the integer order ensures the first labelled weight is a minimum.

The associated generating polynomial is exact (let b_k=ceil(max weight/2), R_t the suffix):

    sum_{n=0}^T L_B(n) z^n = P_B(z)
       + sum_{1<=t<b_k} [ z^(-t)(P_R(z)-1)
                         + z^(t+U)(P_R(z)-z^(T-U)) ],           (F2)

where P_R(z)=prod_{p in R}(1+z^p). Indeed in the upper side the empty subset is the only one with sum less than t, since any chosen weight exceeds 2t. In the lower side the full suffix is the only one giving target >T. The apparent negative powers are cancelled by P_R(z)-1. Formula (F2) proves (F1) as well.

For primes, choose (S,n) uniformly from all local-minimum incidences, and let N be its target. Complement symmetry gives E N=T/2. The variance has a finite limiting excess over that of a fair random subset sum:

    Var N - sigma_0^2 -> 2 C/G.                                (F3)

Proof: put H(z)=2^(-k) sum_n L_B(n) exp(z(n-T/2)). From (F2) near z=0,

    H(z)=C_B(z)[1+sum_{1<=t<b_k} 2^(1-q) cosh(z u)/C_A(z)]
             -2^(1-k) sum_{1<=t<b_k} cosh(z(T/2+t)).

Since C_B''(0)=sigma_0^2 and the quadratic coefficient of cosh(zu)/C_A(z) is (u^2-V)/2, we obtain the exact expression

    H''(0)-sigma_0^2 H(0)
       = 2 sum_{1<=t<b_k} 2^(-q)(u^2-V)
            +2^(1-k) sum_{1<=t<b_k} [sigma_0^2-(T/2+t)^2].

The latter sum is bounded by O(2^(-k) X T^2) and tends to zero by PNT. The first tends to 2C, while H(0)=Gamma(B)+2^(-k)->G. Divide by H(0) to get (F3).

## 3. Exact attainability and bounded endpoints

For odd primes and k>=6 the only unattainable targets in [0,T] are 1,2,4,6,9 and their complements T-1,T-2,T-4,T-6,T-9. A direct finite check, also in Lean, shows that [10,46] is contained in the subset sums of 3,5,7,11,13,17 (T=56). Suppose [10,T-10] is covered and T-19>=2X. By Bertrand's postulate the next prime p is <2X<=T-19, so [10,T-10] and its translate by p overlap or are adjacent, giving [10,T+p-10]. Also T+p-19>=2X+p>=2p. Induct. The initial inequality is 37>=34. The smaller holes are impossible even with all odd primes, by inspection of weights <=9; 0,3,5,7,8 are attainable. Complement symmetry finishes.

For fixed target n as X increases beyond 2n, L_B(n) stabilizes, since upper strict local minima have t<n and all selected weights <=n+t<2n, while lower ones have sum<=n and their excluded/forced prefix condition involves only p<=2n (t<=n). The case n=0 is trivial. r_B(n) likewise stabilizes. For a fixed nonattainable small target, global-minimum counts stabilize too, by the explicit holes just classified. Together with (E1) this describes the limiting ratio along every target sequence: if min(n,T-n) diverges the ratio tends to G with signed expansion; bounded distances reduce to fixed finite endpoint counts, with complement symmetry.

## 4. Exact diagnostics and formal checks

The script check_endpoint_aggregate.py verifies (F1) against literal flips in 11 cases including ties and even weights, compares truncated endpoint DP to full counts for n=1..100, verifies the coverage hole sets for k=6..16, and computes exact endpoint counts. Diagnostic values n log(n)(L/D-G) for n=100,300,1000,3000,10000 are approximately 321.80,155.20,310.00,280.75,308.60; their slow and nonmonotone approach is compatible with (E2), not proof of it. Exact finite arithmetic was used until printing floats.

Lean 4.36.0-rc2 file LocalMinimaAggregate.lean checks the finite mask count recurrence for all positive bound lists, the odd-weight dyadic conversion, the complete aggregate formula for the first-selected/first-omitted interval lengths, and the six-prime coverage base. The last theorem is axiom-free; the general aggregate theorems use only propext and Quot.sound. The arithmetic flip lemmas are in LocalMinima.lean. The interpretation of the mask interval, Bertrand induction, and all analytic estimates remain written mathematical proofs, not Lean formalizations.
