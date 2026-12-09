# Liouville endpoint resonance: conditional classification and dense cancellation families

Agent 76, 2026-12-09. Author-level theorem for MO 518544; independent review and external priority pending. No new verified original-problem count. This advances the real-endpoint obstruction of sharp-exponent-and-generic-obstruction-agent76.md.

## Results

Write A(N;a,b) for the primitive product-height band count and E(N;a,b)=A(N;a,b)-(3/pi^2)N log(b/a), with 0<a<b<=1, p<q and the slope interval (a,b]. Say an endpoint has finite type if it is rational or irrational with finite irrationality exponent.

1. Assume the Mertens estimate M(y)=O_epsilon(y^(1/2+epsilon)) for every epsilon>0 (equivalent to RH). For fixed finite-type a, there exists theta<1/2 with E(N;a,b)=O(N^theta) if and only if b has finite type. More quantitatively, if the unprimitive curved and straight boundary exponent is d<1/2 as specified below, the elementary conditional bound is O(N^((2-d)/(5-4d)+epsilon)). For rational endpoints or irrational endpoints of irrationality exponent 2, one may take d=1/3 and obtain 5/11+epsilon. (Nowak's more refined general starlike-set theorem gives 11/25+epsilon for d=1/3; our elementary bound is not presented as the best known.)
2. The preceding classification genuinely needs a finite-type anchor: for every coprime integers u>v>=1 there are Liouville pairs a,b=(u/v)^2 a in (0,1) for which the all-lattice count has error O(N^(1/3)) with no sqrt(N) term, the primitive error is O_K(sqrt(N)/log^K(2+N)) for each K>0 unconditionally, and it is O(N^(5/11+epsilon)) under the Mertens estimate above.
3. Stronger: there exists a Liouville a in (1/6,1/5), and a countable dense set L in (a,4a) of Liouville numbers, such that EVERY fixed band with endpoints in {a} union L has the good estimates in assertion 2. At the same time, for the fixed rational anchor c=1/7, EVERY endpoint x in {a} union L has E(N;c,x) not O(N^theta) for any theta<1/2, unconditionally. Indeed there is a common sequence N_j and growing denominators s_j=N_j^o(1) along which each such anchored error has the SAME leading signed error of order sqrt(N_j)/s_j.

Thus two badly irregular boundaries can cancel each other to the ordinary curved-boundary scale. The effect comes from exact matching of primitive rational-ray products, not merely from simultaneous good approximations.

## 1. Standard counting reduction and a conditional transfer

Use t=sqrt(N), psi(x)={x}-1/2 with the value -1/2 at integers, and
\[
F_\alpha(X,\vartheta)=\sum_{1\le n\le X}\psi(\alpha n+\vartheta).
\]
The exact floor-slice formula and the curved-boundary estimate from the first manuscript give, for the all-lattice count B(N;a,b) (include the diagonal when b=1),
\[
B(N;a,b)=\tfrac12 N\log(b/a)+F_a(t/\sqrt a,0)-F_b(t/\sqrt b,0)+O_{a_0}(N^{1/3}) \tag{1}
\]
uniformly when a>=a0>0. To recall the curved estimate, split q at t/sqrt(b), use the trapezoidal rule for min(bq,N/q)-aq, and apply Erdos–Turan with H=t^(1/3) and van der Corput second derivative to sum psi(N/q) on t<=q<=t/sqrt(a0). The exponential sums at frequency h are O(sqrt(ht)+sqrt(t/h)), so the sawtooth sum is O(t^(2/3)). Thus no Diophantine assumption is hidden in the curved term.

The following elementary transfer will be useful, including its uniform dependence on a rational denominator. Suppose
\[
B(N)=c_0 N+c_1\sqrt N+O(N^d+Q),\qquad 0\le d<1/2,\ Q\ge0,
\]
with |c_0|+|c_1| bounded and the count B nonnegative, nondecreasing and O(N) for N>=1. These bounds are uniform on compact positive slope ranges in (1). For primitive counts apply Mobius inversion
\[
A(N)=\sum_{h\le\sqrt N}\mu(h)B(N/h^2)+O(1).
\]
Under M(y)=O_epsilon(y^(1/2+epsilon)), split at D<=sqrt(N). The initial residual is O(N^d D^(1-2d)+QD). Partial summation gives the tail of sum mu(h)/h^2 as O(D^(-3/2+epsilon)), and of sum mu(h)/h as O(D^(-1/2+epsilon)); the full sums are 1/zeta(2) and 0. For the tail of the entire B convolution, split h>D into dyadic ranges (Y,2Y]; partial summation using monotonicity of B(N/h^2) and M(u)=O(u^(1/2+epsilon)) gives O(N Y^(-3/2+epsilon)) per range, totaling O(N D^(-3/2+epsilon)). The sqrt(N) main-term tail is dominated by that quantity because D<=sqrt(N). Choose
\[
D=\lfloor N^\lambda\rfloor,\quad
\lambda=\frac{2(1-d)}{5-4d},\quad
\theta=\frac{2-d}{5-4d}<\frac12.
\]
The result, with arbitrarily small epsilon, is
\[
A(N)-\frac{c_0}{\zeta(2)}N
=O_\epsilon(N^{\theta+\epsilon}+Q N^\lambda).             \tag{2}
\]
All constants are uniform in Q if the preceding B bounds and main coefficients are.

There is an unconditional variant: if B=c0 N+c1 sqrt(N)+O(N^(1/3)+Q), the classical Mertens estimate M(y)=O_L(y/log^L(2+y)) for each L>0 gives
\[
A(N)-c_0N/\zeta(2)=O_K((1+Q)\sqrt N/\log^K(2+N)) .        \tag{3}
\]
Use D=floor(sqrt(N)/log^(3K+3)(2+N)). For large N, log D is comparable to log N. The initial residual N^(1/3)D^(1/3)+QD has the required bound. The dyadic tail and the N-main truncation are O(N/[D log^L(2+D)]). The sqrt(N)-main tail is O(sqrt(N)/log^(L-1)(2+D)); choose L>4K+5. Small N is absorbed. The classical full sum mu(h)/h=0 follows by Abel summation and the pole of zeta at 1. Again all constants are uniform in Q if the B bounds are.

## 2. An exact resonant block lemma

For reduced rational r/s and any real w, multiplication of the residues modulo s gives
\[
\sum_{j=1}^s\psi(rj/s+w)=\psi(sw).                       \tag{4}
\]
Indeed the s fractional parts are the evenly spaced grid shifted by {sw}/s. Including the integer values of psi makes this identity exact even at discontinuities. Subtracting (4) at two phases also proves
\[
\sum_{j=1}^s[\lfloor rj/s+w+z\rfloor-\lfloor rj/s+w\rfloor]
=\lfloor s(w+z)\rfloor-\lfloor sw\rfloor.                \tag{5}
\]

Let alpha=r/s+delta, let ell=c s be any integer multiple of s, and let L>=0 be an integer. In the block n=l ell+j, 0<=l<L, 1<=j<=ell, freeze the perturbation delta j at zero, leaving phase w_l=theta+delta l ell. The frozen block sum is c psi(s w_l). The linear change in the sum of psi is delta L ell(ell+1)/2, of magnitude at most |delta|ell^2 L. The sum of floor changes also has one sign, that of delta. By monotonicity, replace every delta j by delta ell for an upper bound on its absolute value. Formula (5), repeated c times, telescopes across consecutive blocks:
\[
|\text{total floor change}|
\le c|\lfloor s\vartheta+s\delta L\ell\rfloor-\lfloor s\vartheta\rfloor|
\le|\delta|\ell^2L+c.
\]
Consequently the uniform-in-phase bound is
\[
\left|F_\alpha(L\ell,\vartheta)
-c\sum_{l=0}^{L-1}\psi(s\vartheta+s\delta l\ell)\right|
\le 2|\delta|\ell^2L+c.                                 \tag{6}
\]
It holds for either sign of delta and even if delta is not small. No probabilistic cancellation or continuity assumption at the jumps is used.

Now fix coprime u>v>=1, lambda=u/v, beta=lambda^2 alpha. Define
\[
D_{\alpha,\lambda}(X,\vartheta)
=F_\alpha(X,\vartheta)-F_\beta(X/\lambda,\lambda\vartheta).
\]
Call a reduced approximant r/s *resonant* for lambda if
\[
g=\gcd(u^2r,v^2s)=uv.                                   \tag{7}
\]
Then the denominator of lambda^2 r/s in lowest terms is h=vs/u=s/lambda, an integer; gcd ensures u|s and v|r by prime valuations. Both matched blocks s and h have a single period. The frozen phases in (6) agree exactly since h lambda=s and h^2 lambda^2 delta=s^2 delta. Thus
\[
|D_{\alpha,\lambda}(Ls,\vartheta)|\le 4|\delta|s^2L+2.     \tag{8}
\]

There is also a bounded-cost nonresonant block. For any reduced r/s, take ell=uvs, ell'=ell/lambda=v^2s. The denominators of the two rational approximants divide ell and ell', respectively. The number of periods is c_a=uv and c_b=g, where g divides u^2v^2 because gcd(r,s)=gcd(u,v)=1. In (6) the frozen sums now differ by at most (c_a+c_b)L/2, and the two perturbation parameters obey |lambda^2 delta|ell'^2=|delta|ell^2. Therefore
\[
|D_{\alpha,\lambda}(L\ell,\vartheta)|
\le (uv+g)L/2+4|\delta|\ell^2L+uv+g.                     \tag{9}
\]
For either matched block length ell, the remainder has the exact recursive phase identity
\[
D_{\alpha,\lambda}(X,\vartheta)
=D_{\alpha,\lambda}(L\ell,\vartheta)
+D_{\alpha,\lambda}(X-L\ell,\vartheta+\alpha L\ell),
\quad L=\lfloor X/\ell\rfloor.                          \tag{10}
\]
In fact the second sum's phase after its L blocks changes by beta L ell'=lambda alpha L ell. The upper endpoint floors also match because both block lengths are integers.

## 3. Continued-fraction criterion for good cancellation

Let r_n/s_n be the convergents of irrational alpha (ignore any initial repeated denominator 1), with next partial quotient a_(n+1), next denominator s'=s_(n+1), and |alpha-r_n/s_n|<1/(s_n s'). Suppose that for this fixed lambda all nonresonant convergents have next partial quotient <=K, for some finite K. Finitely many exceptional convergents are permitted by increasing K. Then
\[
D_{\alpha,\lambda}(X,\vartheta)=O_{u,v,K,\alpha}(\log(2+X))
\quad\text{uniformly in }\vartheta.                    \tag{11}
\]

Proof: choose the largest convergent denominator s<=X/(uv); for small X without such a denominator the trivial bound is a constant. Then s'>X/(uv), hence |delta|s X<uv. If the convergent is resonant use ell=s in (8) and (10); its complete contribution is O(uv). Otherwise use ell=uvs in (9) and (10). Since s'<= (K+1)s, L<=K+1, and |delta|ell X<= (uv)^2. Thus its complete contribution is O_{u,v,K}(1). In both cases the remaining X is <uvs, so at the next step its selected convergent denominator is strictly smaller. Since denominators grow at least at Fibonacci rate (s_(n+2)>=s_(n+1)+s_n), there are O(log(2+X)) steps. Uniformity in phase allows this recursion without any loss.

For assertion 2 an explicit simple construction for integer lambda=m is
\[
\alpha=[0;m(m+1),A_1,m^2,A_2,m^2,A_3,m^2,\ldots],
\]
where each A_j>=s_j^j and s_j denotes the denominator immediately BEFORE A_j. Those denominators are all congruent to m modulo m^2. Hence gcd(m^2,s_j)=m and (7) holds. The other next partial quotient is bounded by m^2. This is Liouville since the huge convergents satisfy |delta_j|<1/(s_j^2 A_j)<=s_j^(-j-2), and 0<m^2 alpha<1. The countable construction below implies the same for any fixed rational lambda=u/v, or one can use just one modular condition there and start with a sufficiently small initial prefix.

Take X=t/sqrt(alpha), theta=0 in (11). The radial contribution in (1) for beta=lambda^2 alpha is O(log N); the unprimitive error is O(N^(1/3)) and there is no sqrt(N) term. Apply (2) with d=1/3,Q=0 and (3). This proves the claimed good estimates.

## 4. Dense countable Liouville cancellation family

Choose a sequence lambda_i=u_i/v_i in (1,2), dense in that interval, with u_i,v_i>=1 and all the integers u_i,v_i>1 pairwise coprime across the list. This is possible: enumerate rational open subintervals of (1,2); for each choose a new prime v_i sufficiently large, and an integer u_i in the required multiple of that interval congruent to 1 modulo the product of all previous u_j v_j. The interval length grows with v_i, so such u_i exists; v_i<u_i<2v_i ensures gcd(u_i,v_i)=1.

We construct alpha by its continued fraction, beginning with [0;5,...], ensuring 1/6<alpha<1/5. For stage j set M_j=product_{i<=j}u_i^2 v_i^2. Append a finite word of partial quotients chosen only from {1,2} so that the resulting convergent r_j/s_j satisfies
\[
r_j\equiv v_i\pmod{v_i^2},\quad r_j\equiv1\pmod{u_i^2},
\qquad
s_j\equiv u_i\pmod{u_i^2},\quad s_j\equiv1\pmod{v_i^2}
\quad (i\le j).                                         \tag{12}
\]
Then append one huge next partial quotient A_j>=exp(s_j^(j+2)). Repeat. Here and below any larger positive integer is allowed.

Why is the bounded word possible? The convergent matrix C_n with columns (r_n,s_n) and (r_(n-1),s_(n-1)) has determinant +/-1. Appending a positive partial quotient a right-multiplies by T(a)=[[a,1],[1,0]]. Modulo M_j the target first column given by (12) is primitive (at each prime divisor at least one entry is a unit modulo that prime); CRT supplies the two entries. There is a second column giving determinant 1 since these entries generate the unit ideal. The matrices T(1),T(2) generate every matrix of determinant +/-1 over Z/M_j Z: T(2)T(1)^(-1)=[[1,1],[0,1]], and T(1) is the product of that upper transvection with the coordinate swap. Thus both elementary upper and lower transvections are available. They generate SL_2(Z/M_j Z): for a primitive first column (x,y), choose t by CRT so x+ty is a unit (avoid the one forbidden residue modulo each prime where y is nonzero). An upper transvection makes this the top entry, a lower transvection clears the bottom entry, and elementary matrices generate diag(w,w^(-1)) for every unit w (for example via the standard three-transvection swap with w and then the inverse unit swap). The remaining upper entry can be cleared. The coordinate swap supplies determinant -1. Since this matrix group is finite, inverses of T(1),T(2) are positive powers of those generators. Hence a finite positive word reaches the target matrix from the current one. This proves the construction without using any unbounded intermediate partial quotient.

By (12) and coprimality, gcd(u_i^2 r_j,v_i^2 s_j)=u_i v_i for every i<=j. The huge next quotient is therefore resonant for each such lambda_i. For a fixed i all subsequent huge quotients are resonant, and the other quotients are bounded by 2 except a finite initial segment; hence (11) applies. All huge quotients also give |delta_j|=|alpha-r_j/s_j|<exp(-s_j^(j+2))/s_j^2, so alpha and each x_i=lambda_i^2 alpha are Liouville. The x_i are dense in (alpha,4alpha) and lie below 1. Put L={x_i:i>=1}. Every fixed band from alpha to x_i has the good estimates of Section 3. A band between x_i and x_h is exactly the difference of two such half-open bands, so has the same exponents. This establishes the good half of assertion 3.

For its bad-anchor half, fix c=1/7<alpha. At stage j the rational approximant to x_i, i<=j, is x_i^0=lambda_i^2 r_j/s_j in reduced form, denominator s_i=s_j/lambda_i by resonance. Include alpha as lambda_0=1. Use the same height
\[
N_j=\left\lfloor \frac{c}{64s_j^2\delta_j^2}\right\rfloor,\qquad
\delta_j=\alpha-r_j/s_j.
\]
All fractions counted above anchor c have denominator q<=sqrt(N_j/c)<=1/(8s_j|\delta_j|). Any distinct reduced fraction has distance at least 1/(s_i q) from x_i^0, greater than |x_i-x_i^0|=lambda_i^2 |delta_j| since lambda_i<2. Thus moving the upper endpoint from x_i^0 to x_i changes A by at most one (the rational endpoint itself). The main-term change is exactly the same for each i:
\[
\frac3{\pi^2}N_j\log(x_i/x_i^0)
=\frac3{\pi^2}N_j\log(\alpha/(r_j/s_j)).                   \tag{13}
\]
It has magnitude asymptotic to a positive constant times sqrt(N_j)/s_j.

For rational endpoints c and r/s in a fixed compact positive slope range, (4) and periodicity give F_{r/s}(Y,0)=-Y/(2s)+O(s+1). Hence (1) has a bounded sqrt(N) coefficient and error O_c(N^(1/3)+s). Formula (3), uniform in s, implies
\[
|E(N;c,x_i^0)|\ll_{c,K}(1+s_j)\sqrt N/\log^K(2+N).
\]
At N=N_j, log N_j grows faster than s_j^(j+2) up to a fixed factor; for any fixed K>=1 this bound is o(sqrt(N_j)/s_j), uniformly over i<=j. Also s_j=N_j^o(1). Subtracting (13), we obtain
\[
E(N_j;c,x_i)= -\frac3{\pi^2}N_j\log(\alpha/(r_j/s_j))
                +o(\sqrt{N_j}/s_j)
\]
uniformly over i=0,...,j. Thus every fixed x_i (and alpha) fails every sub-square-root error power against c, while their pairwise band errors have the good estimates proved above. No hypothesis on zeta zeros was used for this bad-anchor statement. In particular the constructed good/bad distinction is not an artifact of a conditional proof.

## 5. Conditional finite-type-anchor classification

For irrational alpha let mu(alpha) be its irrationality exponent (supremum of tau for which |alpha-r/s|<s^-tau infinitely often for reduced rationals). Finite type means mu(alpha)<infinity. For any kappa>mu(alpha)-1, convergent denominators satisfy s_(n+1)<<s_n^kappa: otherwise the usual upper bound 1/(s_n s_(n+1)) would give infinitely many approximations of exponent kappa+1. We may choose kappa>1.

Equation (6) at one convergent period, ell=s_n,L=1, gives |F_alpha(s_n,theta)|<=7/2 uniformly in phase, because |delta|s_n^2<=1. Greedily decompose any X into complete blocks of convergent lengths, always selecting the largest s_n<=the current remaining length Y. At this level the number of blocks is at most min(X/s_n,C s_n^(kappa-1)) because Y<s_(n+1). This minimum is O(X^(1-1/kappa)): split s_n at X^(1/kappa). There are O(log X) levels, and the bound holds with every shifted phase. Hence
\[
F_\alpha(X,\vartheta)=O_\alpha(X^{1-1/\kappa}\log(2+X))
\]
uniformly in phase. For rational alpha=r/s, periodicity gives F_alpha(X,0)=-X/(2s)+O(s+1). Thus if both endpoints have finite type, (1) has the expansion c0 N+c1 sqrt(N)+O(N^d) for some d<1/2. One may take any d larger than max(1/3,(kappa_a-1)/(2kappa_a),(kappa_b-1)/(2kappa_b)), omitting rational terms; if both nonrational exponents are strictly below 1/3, d=1/3 works. In particular rational or irrationality-exponent-2 endpoints permit d=1/3. Formula (2) with Q=0 proves a conditional power saving.

Conversely, fix finite-type a and Liouville b>a. Choose reduced approximants r/s to b in a compact subinterval of (a,1] with |delta|=|b-r/s|<=s^-J along J tending to infinity. For fixed a, the preceding finite-type estimate and rational periodicity at r/s make (1) equal to c0 N+c1 sqrt(N)+O_a(N^d+s) for a fixed d<1/2, uniformly in those r/s. Formula (2) gives |E(N;a,r/s)|<<N^(theta+epsilon)+s N^lambda with theta,lambda<1/2, choosing epsilon small. Now take N=floor(a/(16s^2 delta^2)); the rational gap prevents any other primitive fraction between b and r/s at this height. Counts differ by at most one, whereas the main term changes by order N|delta|, comparable to sqrt(N)/s. Since s=N^o(1), the rational-reference error is negligible. We obtain
\[
E(N;a,b)=-\frac3{\pi^2}N\log(b/(r/s))+o(\sqrt N/s).
\]
Thus every sub-square-root power fails. This completes assertion 1. If there are arbitrarily high exponent approximants from both sides, the same proof yields both signs along subsequences; no both-sided approximation condition is needed for absolute failure.

## 6. Status and reproducibility

The key new mechanism is the exact phase matching (8), together with the bounded-word congruence construction (12). The conditional Mobius transfer is elementary/classical (compare Moroz and Nowak, *Primitive lattice points in starlike planar sets*, Pacific J. Math. 179 (1997), pp. 163–178, doi:10.2140/pjm.1997.179.163; Nowak's theorem gives the stronger exponent (4-d)/(11-8d) when its hypotheses hold). These transfer exponents are not claimed as new. The source's rational unsmoothed quarter-power problem is not solved.

Exact-rational regression in sims/check_liouville_cancellation.py verifies the signed floor-sum implementation against direct sums, complete-block bounds for integer and rational square multipliers including discontinuities, recursive phase identities at heights with up to 7085 bits, and finite modular matrix generation. These computations are checks, not substitutes for the infinite proof.

The conditional hypothesis is stated explicitly. For contemporaneous context, Clay Mathematics Institute's 2026-12-04 update reports the announcement on 2026-11-20 of a formally verified proof of RH (https://www.claymath.org/news/millennium-prize-problems-update/); it also describes ongoing mathematical evaluation. We have not independently reviewed that proof and do not rely on its current acceptance status. All statements in Sections 2–4 other than the expressly conditional primitive power bound are unconditional; the finite-type classification is conditional on the displayed Mertens estimate.

Independent mathematical review and scope/priority search requested. No verified count change.
