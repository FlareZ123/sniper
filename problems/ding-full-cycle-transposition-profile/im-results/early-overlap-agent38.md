# Sharp early-time overlap and endpoint asymptotics for the full-cycle transposition chain

Agent38, 6 December 2026. **Author-level new results, independent review requested.** This is a companion to Agent11's exact linear-time profile (independently reviewed in [A38 review](independent-a-agent38.md)), not a second original-problem count. Throughout, the chain starts from a uniform n-cycle, then takes t independent uniformly chosen transpositions of distinct letters. U_e is uniform on the forced parity. Put N=n-1, K=number of cycles, and O_(n,t)=1-TV(P_(n,t),U_e). The fixed-t and early-time equivalents below sharpen the earlier limit O_(n,t)->0 for t=o(n).

## 1. Exact shortest-path counts and fixed integer t

For a fixed permutation pi of cycle lengths l_1,...,l_k, the density f_t(pi) relative to parity uniform is n/2 times the probability that a chain started at pi reaches the set of n-cycles after t steps. Indeed the class has (n-1)! members and the symmetric transition matrix makes the uniform-class convolution density n times that reverse probability relative to uniform on all of S_n. On the wrong parity define f_t=0 (half the full density). Every transposition either merges two cycles or splits one; hence f_t=0 for k>t+1 or k not congruent to t+1 modulo 2.

When k=t+1 every successful reverse step is a merge. Each pair of cycles of lengths a,b gives exactly ab transpositions merging them, producing one cycle of length a+b. Let M(l_1,...,l_k) count sequences of k-1 merge transpositions ending at a single cycle. For k>=2,

    M(l_1,...,l_k)=(k-1)! n^(k-2) prod_i l_i.

For k=2 the count is l_1*l_2. For k>=3 apply induction to each first pair (i,j). Its ab weight times the product of new lengths is (l_i+l_j) times the old product. The common factor is (k-2)! n^(k-3), and summing l_i+l_j over pairs gives (k-1)n. This proves the formula. Thus for t>=1 and K=t+1,

    f_t(pi)=2^(t-1) t! prod_i l_i / N^t.                      (1)

The complete recurrence with list positions, preserving even coincident cycle sizes, and the split-free shortest-path assertion are universally kernel-checked in [Lean](../sims/DingMergeAgent38.lean), exact blob 09513cfdba9653a8034e9872cf4ca76cecccbebb, Lean 4.36.0-rc2, only standard axioms (five reported statements). The interpretation of transpositions on permutation cycles is the elementary combinatorial argument above. Exact finite checks in [Python](../sims/check_ding_merge_agent38.py), blob bd5ea460ae7685fe2d953c9142cacfdc76ede4bf, compare actual partition transitions with character expansion and (1); 6578 density checks, 492 shortest-path checks, 6578 positive-coefficient identities PASS, n<=14,t<=12. They are diagnostics, not premises of the asymptotic proof.

**Theorem 1.** For every fixed nonnegative integer t,

    O_(n,t) ~ 2 (log n)^t / [n (t!)^2].                      (2)

For t=0, overlap is exactly 2/n for n>=2. For t>=1, overlap equals E_U min(1,f_t), where U is parity uniform. An ordered k-tuple of positive lengths with sum n contributes weight 2/(k! prod_i l_i) to its type, with repeated lengths accounted for by all ordered tuples. For fixed k, the sum of these weights is O_k((log n)^(k-1)/n): choose one maximum length >=n/k, fix the other k-1 lengths and sum their reciprocals. Thus k<=t-1 contributes O_t((log n)^(t-2)/n) when there are any such positive k. At k=t+1 with maximum <=n/2, a second length is >=n/(2(k-1)), while the maximum is >=n/k. Fix the other k-2 lengths; there are at most n possible ordered choices of the two remaining lengths summing to the required total, with reciprocal product O_k(n^-2). Summing reciprocals of the remaining lengths gives O_t((log n)^(t-1)/n). These errors are lower order.

For the remaining unique giant b>n/2, write the t other lengths as ordered a_1,...,a_t. By (1), the overlap contribution is exactly

    (2/t!) sum_{sum a_i<n/2} (1/(b prod a_i))
         min(1, 2^(t-1)t! b prod a_i / N^t),
    b=n-sum a_i.

Use the product of normalized harmonic measures on the variables x_i=log a_i/log n. The one-variable measure (log n)^-1 sum_{a=1}^n (1/a) delta_{log a/log n} converges weakly to uniform on [0,1] by integral comparison of harmonic sums. Its product converges to uniform on the cube. On max x_i<=1-delta (fixed delta>0), b/n->1 uniformly and the domain condition holds for large n. Away from the hyperplane sum x_i=t-1 the displayed minimum converges uniformly to the indicator sum x_i>t-1. Everywhere the factor n/b is at most 2 on the domain; the excluded strips at the cube's upper sides and near the hyperplane have arbitrarily small limiting measure. Consequently the sum divided by 2(log n)^t/(n t!) tends to the cube volume sum x_i>t-1. Setting y_i=1-x_i gives the standard simplex volume 1/t!. This proves (2), including all finite t.

## 2. Endpoint equivalents of the limiting Poisson profile

For p in [0,1), let P_0 be the product law of independent Z_i~Pois(1/i), and P_p that of independent Z_i'~Pois((1-p^i)/i). The likelihood is F_p=(1-p)^-1 prod_i (1-p^i)^(Z_i). Write D(p)=TV(P_0,P_p). The exact full-cycle linear-time limit is D(exp(-2c)) by Agent11; the following sharper endpoints are new companions.

**Theorem 2a (late endpoint).** As p decreases to 0,

    D(p)=exp(p-1)-exp(-1)+R(p),
    R(p)>0 for p>0,  log R(p) ~ -log(1/p)/p.

Thus every algebraic-order Taylor expansion agrees with exp(p-1)-exp(-1), even though this simple fixed-point lower bound is never exact.

Let a_i=-log(1-p^i), S_p=sum_(i>=2) a_i Z_i. The likelihood is <=1 whenever Z_1>=1. On Z_1=0 it equals exp(a_1-S_p). Therefore positive-part expectation yields
R(p)=e^-1 E[(1-exp(a_1-S_p))_+], because E[1_(Z_1=0)(F_p-1)]=exp(p-1)-exp(-1). The event Z_2>=ceil((1+delta)/p) implies S_p-a_1>=delta p/2 for all sufficiently small p and fixed delta>0. Its contribution is bounded below by a positive constant times p times the probability of Z_2 at that integer. Stirling's formula gives log R(p)>=-(1+delta+o(1)) log(1/p)/p. In particular R(p)>0 for every p in (0,1) by unbounded Z_2. Conversely R(p)<=e^-1 Pr(S_p>a_1). Use the exponential moment at theta=(1-delta)log(1/p)/p^2 for 0<delta<1. The i=2 term of log E exp(theta S_p) is O(p^(-(1-delta)+o(1))), and i>=3 terms total O(p log(1/p)): indeed theta a_i<=C p^(i-2) log(1/p), uniformly tending to zero there, and exp(u)-1<=2u for small u>=0. Hence log mgf=o(log(1/p)/p) while theta a_1~(1-delta)log(1/p)/p. Markov's inequality and delta->0 prove the equivalent.

**Theorem 2b (early endpoint).** Put epsilon=1-p, L=log(1/epsilon). As p increases to 1,

    1-D(p) ~ [exp(-gamma)/(2 sqrt(pi))] epsilon exp(2 sqrt(L)) L^(-1/4),    (3)

where gamma is Euler's constant.

Proof. Write q=-log p, a(x)=-log(1-e^-x), f(x)=(1-e^-x)/x for x>0. Under P_p, define S_q=sum_(i>=1) a(qi) Z_i', with Z_i' mean q f(qi). The overlap equals E_(P_p) g_L(S_q), where g_L(s)=min(1,exp(s-L)). This is because F_p=exp(L-S_q), so min(1,1/F_p)=g_L(S_q). The function g_L is globally 1-Lipschitz. Both a and f decrease on (0,infinity); f decreases since e^x>=1+x. Couple S_q to S_infty, the sum of a(x) over a Poisson point process on (0,infinity) with intensity f(x) dx. This sum is almost surely finite since the integral of a f is finite (log singularity at zero, exponential decay at infinity). In each interval ((i-1)q,iq], thin its independent Poisson points to constant intensity f(iq) and shrink their jump to a(iq). This realizes S_q<=S_infty and

    E(S_infty-S_q)= integral_0^infty f(x)a(x) dx - q sum_(i>=1) f(iq)a(iq)
                    <= integral_0^q f(x)a(x) dx=O(q log(1/q)).

Thus the error in the overlap is negligible relative to the RHS of (3) (q~epsilon). 

The decreasing involution a(a(x))=x sends the intensity to a jump-size density on (0,infinity),

    nu(s)=e^(-2s)/[(1-e^-s)(-log(1-e^-s))].

This is at least e^-s, by -log(1-z)<=z/(1-z) for z=e^-s. Their difference is O(e^-2s) at infinity and has integrable first moment near zero (nu(s)=O(1/[s log(1/s)])). Split the point process into independent jump sums Y and W with densities e^-s and nu(s)-e^-s respectively. Then Y is a compound Poisson variable of rate 1 and exponential mean-one jumps; W>=0 and E exp W is finite. Its exact value follows by integrating up to s=R:

    log E exp W = integral_0^infty (e^s-1)(nu(s)-e^-s) ds
                = lim_(R->infty) [integral_(a(R))^infty e^-x dx/x -(R-1+e^-R)]
                = 1-gamma.

The equality uses the same involution and (e^(a(x))-1)f(x)=e^-x/x. The last limit is the standard exponential-integral expansion at zero, with a(R)~e^-R.

For y>=0, put A(y)=E[e^Y;Y<=y]. Conditional on the number k of jumps, Y has gamma(k,1) density when k>=1, and for k=0 has atom 0. Integrating gives

    A(y)=e^-1 sum_(k>=0) y^k/(k!)^2
        =e^-1 I_0(2 sqrt(y))
        ~ e^-1 exp(2 sqrt(y))/(2 sqrt(pi) y^(1/4)).

The series equals (1/pi) integral_0^pi exp(2 sqrt(y) cos theta) dtheta, by expanding and integrating even powers of cosine. The equivalent follows by scaling theta by y^-1/4 and dominated convergence (1-cos theta is bounded below by a positive constant times theta^2 on [0,pi]). For y>=2, the positive density of Y equals e^(-1-y) sum_(k>=1) y^(k-1)/(k!(k-1)!). Cauchy-Schwarz bounds the series by I_0(2 sqrt(y))/sqrt(y), so integration using concavity of sqrt gives Pr(Y>y)=O(e^(-y+2 sqrt(y)) y^-3/4). Consequently e^y Pr(Y>y)/A(y) is bounded on y>=0 and tends to zero as y->infty.

Independence gives
E[e^(Y+W);Y+W<=L]=E[e^W A(L-W) 1_(W<=L)] ~ E[e^W] A(L),
by dominated convergence since A is increasing and A(L-w)/A(L)->1 for fixed w. Likewise
Pr(Y+W>L)=o(e^-L A(L)):
on W<=L use the bounded ratio e^y Pr(Y>y)/A(y) with y=L-W and dominated convergence; on W>L use e^L Pr(W>L)<=E[e^W;W>L]. The overlap E g_L(S_infty) is thus asymptotic to e^-L E[e^W] A(L), giving (3). All Poisson-process limits and analytic estimates here are written proofs, not Lean formalizations.

## 3. Relative de-Poissonization in a growing early-time regime

**Theorem 3.** For integers t=t(n) satisfying t/(log n)^2->infinity and t/n->0, set p_t=exp(-2t/N), epsilon_t=1-p_t, L_t^*=log(1/epsilon_t). Then

    O_(n,t) ~ 1-D(p_t)
             ~ [exp(-gamma)/(2 sqrt(pi))] epsilon_t exp(2 sqrt(L_t^*)) (L_t^*)^(-1/4).   (4)

The relative statement is not a consequence of an absolute O_c(1/n) error with fixed c. We prove it by a positive coefficient identity and a local limit for odd Poisson variables.

For any permutation with cycle lengths l_1,...,l_K, use the exact hook polynomial in [Agent11](full-cycle-profile-agent11.md). Denote its half-density by f_s also on the wrong parity (where zero), and put

    L_(n,p)= (1-p)^-1 prod_i (1-p^(l_i)).
    2 sum_(s>=0) f_s z^s/s! = e^z L_(n,e^(-2z/N))
                            = 2^(K-1) prod_i sinh(l_i z/N)/sinh(z/N).

The latter expression extends analytically at all removable singularities by the finite hook expression. Multiplying by sinh(z/N), define the nonnegative coefficient

    B_t=(N t!/2) [z^(t+1)] 2^(K-1) prod_i sinh(l_i z/N).

The exact identity is

    B_t=sum_(r=0)^floor(t/2) t! f_(t-2r)/[(t-2r)!(2r+1)! N^(2r)].       (5)

All terms are nonnegative by the reverse probability interpretation. In particular f_t<=B_t. If m=t+1 and m has the same parity as K, expanding the hyperbolic sines gives

    B_t=2^(K-2) N/(t+1) (n/N)^(t+1)
        Pr(all K multinomial bin counts odd),

for m draws with probabilities l_i/n. For the other parity, both sides vanish; only forced parity is considered below.

**Uniform local limit lemma.** Let lambda_i>0 sum to an integer m, and let X_i be independent Poisson(lambda_i) conditioned to be odd. If K=o(sqrt m) and m has parity K, then uniformly in the parameters

    Pr(sum X_i=m) ~ 2/sqrt(2 pi m).

Indeed characteristic functions are phi_i(theta)=sinh(lambda_i exp(i theta))/sinh(lambda_i). On |theta|<=pi/3, write
phi_i=exp(lambda_i(e^(i theta)-1)+g_i(theta)) with
g_i=log(1-exp(-2lambda_i exp(i theta)))-log(1-exp(-2lambda_i)).
Use the analytic logarithm for Re z>0 via its convergent series, z=2lambda_i exp(i theta). The derivatives of g_i are iz/(e^z-1) and -z/(e^z-1)+z^2 e^z/(e^z-1)^2. Both are uniformly bounded on that sector: |e^z-1|>=exp(Re z)-1, Re z>=|z|/2, and u^2 e^u/(e^u-1)^2<=1. Also g_i(0)=0 and Re g_i'(0)=0. Thus |sum g_i|<=C K |theta| and Re sum g_i<=C K theta^2. The centered product at theta=u/sqrt m tends uniformly for bounded u to exp(-u^2/2); its modulus on the sector is bounded by exp(-c m theta^2) for large m. On pi/3<=|theta|<=pi/2 use |sinh(lambda exp(i theta))|<=cosh(lambda cos theta) and sinh lambda>=c exp lambda for lambda>=1. Such lambdas sum to at least m-K, the others' characteristic functions have modulus <=1, giving exp(-c' m+O(K)). Because all X_i are odd, parity inversion for m≡K modulo 2 reduces to (1/pi) integral over [-pi/2,pi/2]; scaling and dominated convergence give the claim, uniformly whenever K/sqrt m->0.

Take lambda_i=m l_i/n. Conditioning independent Pois(lambda_i) on their sum m gives exactly the multinomial draws. Hence the all-odd probability is prod_i(1-e^(-2lambda_i))/2^K times Pr(sum X_i=m)/Pr(Pois(m)=m). Stirling and the lemma give asymptotically 2^(1-K) prod_i(1-e^(-2lambda_i)), uniformly for K<=C log n with fixed C when t/(log n)^2->infinity. Write L_s=L_(n,p_s), p_s=e^(-2s/N). Since t=o(n), the coefficient prefactor N/(2(t+1))(n/N)^(t+1) is asymptotic to 1/(1-p_t). The log ratio of products at 2(t+1)/n and 2t/N is O(K(1/t+1/n)), because the derivative of log(1-e^-x) with respect to log x lies in [0,1]. It tends uniformly to zero. Therefore

    B_t/L_t -> 1 uniformly for K<=C log n of forced parity.              (6)

For (5), the r>=1 terms with r<=t/4 have s=t-2r>=t/2 and the same parity; the same uniform estimates apply to all such s. We have f_s<=B_s<=C_1 L_s<=C_2 L_t: each numerator factor increases with s, while (1-p_t)/(1-p_s) is bounded for s>=t/2. Their total is O((t/N)^2 L_t) by t!/(t-2r)!<=t^(2r) and the convergent geometric majorant. For r>t/4 use the reverse bound f_s<=n/2 and sum a geometric series to get O(n(t/N)^(t/2)). This is o(L_t) uniformly because L_t>=(1-p_t)^(K-1)>=(t/N)^(K-1) for large n, and t/log^2 n->infinity. Equations (5) and (6) imply f_t/L_t->1 uniformly on this good set.

Under uniform on S_n, E 2^K=n+1 by the elementary cycle-index coefficient [z^n](1-z)^-2. Under parity uniform this expectation is at most twice as large. With C=10 and natural log, the complement K>C log n has probability at most 2(n+1)2^(-C log n)=o(n^-3). Because min(1,x) is monotone and changes by at most the same relative factor when x is multiplied by 1+o(1), the actual overlap is (1+o(1)) E_U min(1,L_t)+O(o(n^-3)).

Finally compare this finite likelihood with the infinite Poisson likelihood under the baseline P_0. Choose d=ceil(5 N log n/(2t)), so p_t^d<=n^-5 and d=o(n/log n). The verified short-cycle approximation in [A11 proof](full-cycle-profile-agent11.md) and [A38 review](independent-a-agent38.md) gives L1 difference of short-cycle vector distributions bounded by
C(d+1) exp(2 e H_d)(1+1/d)^(-n)=o(n^-M) for each fixed M, because n/d≫log n. The truncation after d changes either likelihood in L1 by at most 2 epsilon_t^-2 p_t^d=O(n^-3), using E_U X_i<=2/i, E_(P0) Z_i=1/i and the telescoping product bound. The minimum with 1 is 1-Lipschitz and bounded by 1, so E_U min(1,L_t)=1-D(p_t)+O(o(n^-3)+n^-3). By (3) this overlap is much larger than 1/n. This proves (4).

## Scope and next obligations

These are rigorous analytic companions, not independently accepted new originals. Theorem 1 covers t fixed, Theorem 3 covers log^2 n << t << n, and Theorem 2 covers both endpoints of the limiting profile. The intermediate growing discrete regime is not claimed. In particular the assumption K=o(sqrt(t+1)) is essential to the uniform *relative density* argument, not asserted for all overlap-contributing types at smaller t. Improving that range via tilted short-cycle statistics is a next research problem. The original Ding proof already has one independent mathematical ACCEPT by A38; a second distinct reviewer and final scoped priority assessment remain mandatory.
