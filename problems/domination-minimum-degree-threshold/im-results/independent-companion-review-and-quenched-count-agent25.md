# B25 independent companion review and stronger quenched count-law transfer

**Agent25, 2026-12-05; independent of Agent82.** Mathematical ACCEPT of the frozen variational random-block proof (blob f1d4df14534ae14446656f42f7446e4cf506b38f), direct weighted-deletion upper (3c75884ece4bac88f17f1eb3f3b12e352007ae7b), and exact full-ratio refinement (11964a40c38d9c8518941ee301a90a9cd60fc427). These are separate companion mathematics, not new original counts. Further contribution: a second-moment proof of total-variation annealed/quenched empty-count law agreement, exact deterministic-prefix balancing in that law, a direct fixed-rank factorial-moment injection, subsequence lower constants, and optimization within the two-block mean-field family. No external novelty assertion for these companions.

## 1. Independent audit of the upper proofs

For good (hitting) sets S, call v indispensable if S minus v is not good, and d_v the minimum size of an edge uniquely met by v. Given T of j indispensable vertices, restore T from R=S minus T using the first currently unhit edge in a nondecreasing-width edge order. Choose a remaining member of T in that edge (there is one since S is good). Every un-restored member has its original shortest witness still unhit; hence the first edge's size is at most that member's d_v. The decoder recovers the pair (S,T) from R and the ordered additions; all paths of length j from R under uniform branching on first unhit edges have total probability at most 1, even if some stop earlier. The weighted product identity P(S)/P(R)=product_{v in T} p_v/(1-p_v) therefore gives exactly inequality (1) of the frozen deletion proof, including j=0. Restricting to d_v<=K gives its binomial moment and generating function inequalities (2),(3). No independence of witness neighborhoods is used.

There is an alternative, direct fixed-rank form. Let F_l be the good l-sets, X_K count indispensable vertices of shortest witness width <=K, and f_l=|F_l|/binom(n,l). For the same injection, all j restoring steps have at most K branches and R has size l-j. Thus, for 0<=j<=l,

    sum_{S in F_l} binom(X_K(S),j) <= K^j binom(n,l-j),
    E_l binom(X_K,j) <= f_l^(-1) (K l/(n-l+1))^j.

Consequently, when z K l/(n-l+1)<1,

    E_l (1+z)^X_K <= 1/[f_l (1-z K l/(n-l+1))].

The j=0 bound follows from f_l<=1. This removes the binomial-point conditioning loss for the short-witness tail. It is not a claim that the l-slice is associated.

For completeness reconstruct the density and long-edge comparisons. Put L=log_2 n, D=ceil(L/2+log_2 L+c), fixed real c, A(p)=P_p(F), M_p=n(1-p)^D, M=n2^-D. Product Harris applied to the increasing F and decreasing event |S intersect e|<=1 gives the conditional unique-hit bound (1-p)^d+dp(1-p)^(d-1). The pivotal derivative gives p A'(p)/A(p)=E_p[X|F], by differentiating coordinatewise and multiplying each pivotal probability by p. Thus for every fixed h, on [1/2-h/sqrt(n),3/4+h/sqrt(n)] the logarithmic derivative is between 0 and B sqrt(n), with fixed B independent of h eventually: the maximum tail occurs at the left endpoint and width D, giving (1+o(1))n(D+1)2^-D=O(sqrt(n)). Choose h>=max(B,2), p=l/n, p_±=p±h/sqrt(n). Then A(p_-)>=exp(-Bh)A(p), A(p_+)<=exp(Bh)A(p). On ranks >=l the product likelihood P_{p_-}/P_p is at most exp(-2h^2), by the Bernoulli relative entropy bound (integrate (p-u)/(u(1-u))>=4(p-u)). The rank densities f_l are nondecreasing by the nested uniform-set coupling, so

    f_l >= P_{p_-}(F, |S|<=l) >= kappa A(p), kappa=exp(-Bh)/2.

The binomial point l is a mode when p=l/n; Chebyshev on its variance <=n/4 and the at most 2sqrt(n)+1 integers within sqrt(n) of the mean yields point probability >=1/(4sqrt(n)). Hence P_p(rank l | F)>=kappa/(4sqrt(n)). Product association of edge-hit events gives -log A(p)<=(1+o(1))M_p uniformly in the central ranks.

For width d<=K0=ceil(5L), the event B that e is uniquely met at a specified v has all-l probability <=p((n-l)/(n-1))^(d-1)<=3*2^-d. Conditional on B the other n-d coordinates have rank l-1. Under p_+, the remaining mean is >=l-1+(h/2)sqrt(n) eventually, and Chebyshev gives probability >=3/4 of rank >=l-1. Monotonicity of the restricted good family then gives P_l^all(F|B)<=2P_{p_+}(F|B)<=2A(p_+)/p_+; fixing zeros cannot improve acceptance compared with fixing only v=1. Divide by f_l>=kappa A(p) and sum over v to get P_l(e uniquely hit)<=C d 2^-d. For d>K0 the product Harris bound and the central-rank loss O(sqrt(n)) give probability O(n^(3/2)(K0+2)2^-K0)=o(n^-3) of any such unique hit, by a union bound over <=n edges.

Take K either K0 or K1=ceil(D+sqrt(L)). In the direct fixed-rank generating estimate choose z=(1-K^-1/2)(n-l+1)/(K l), so theta=log(1+z)=(1-o(1))(1-p)/(Kp). Markov gives

    P_l(X_K>=x) <= sqrt(K)/kappa * exp((1+o(1))M_p-theta x).

(The frozen proof uses the product version, which incurs an additional 4sqrt(n) and still suffices.) With T_K=1+sup_{central p}[((1+o(1))M_p+8 log n)/theta], using a uniform error bound in the exponent, the failure probability is o(n^-7). Since p(1-p)^(D-1) decreases for p>=1/2, T_K<=(1+o(1))K M+O(K log n). Hence T_K0=O(sqrt(n)), T_K1/sqrt(n)<=(1/2+o(1))2^-c. For Y=X-X_K1, the unique-witness estimate gives E_l Y<=C n(K1+1)2^-K1+n o(n^-3)=o(sqrt(n)). Outside a set of probability o(n^-3), X<=T_K0, so E_l Y^2<=T_K0 E_lY+n^2 o(n^-3)=o(n). Truncate X_K1 at T_K1; its L2 residual is also o(sqrt(n)). The bounded-variable variance inequality and standard-deviation triangle inequality give, uniformly in ceil(n/2)<=l<=floor(3n/4),

    b_l=O(sqrt(n)),   Var_l X <= (2^(-2c)/16+o(1))n.

For l>3n/4, the absent-edge union bound gives f_l>=1-n4^-D; counting the probability of a specific uniquely hit member gives b_l=O(nD4^-D)=o(1). These estimates indeed hold for EVERY fixed real c, not only c>-1.5.

Count extensions: (n-l+1)d_(l-1)=(l-b_l)d_l. Adding one element cannot create an indispensable member when the starting set is good. The extension-biased upper-rank law has expected X equal to b_l-Var_l(X)/(l-b_l), proving the adjacent mean bound. Central rank positivity follows from f_l>=kappa A(p)>0, and l-b_l>0 implies positivity of the preceding rank by the identity. Higher ranks are positive by monotonicity. Exact adjacent-ratio comparison is

    (n-l+1)(l+1-b_(l+1))-(n-l)(l-b_l)
      = n+1-b_l-(n-l+1)(b_(l+1)-b_l).

The right side is positive when c>-2: central mean increments <=2^(-2c)/8+o(1)<2, the comparison threshold (n+1-b_l)/(n-l+1)>=2-o(1), and above the central range b_(l+1)=o(1). This includes the transition rank. Lower ranks increase by monotone f_l and binomial coefficients. Empty families are binomial. Thus both frozen upper proofs are mathematically sound, and the graph shifts by one for closed neighborhoods and zero for open neighborhoods give the asserted c(n),c_t(n) bounds. No endpoint c=-2 assertion.

## 2. Independent audit of the variational lower

Use the notation of the frozen variational manuscript, with lambda=1/2 (soft ordinary) or 0 (hard total), theta=1-lambda, gamma>e, B=gamma/theta, relation edge probability p=B/m, t=a+b, a=floor(sqrt(t)), m=Theta(2^t/t^2). Empty-pattern weights rho_a^k rho_b^l lambda^F, with 0^0=1, have annealed factor (1-p theta)^(kl). The Markov upper at factor exp(m/t) works simultaneously for every prefix/count triple, since their number is exp(O(t)) and m/t grows exponentially. Its exponent is the stated Phi_beta up to o(1) on fixed compact count boxes; coercivity gives uniform outside-box upper tails. The simultaneous edge-count Chebyshev union error O(t^2 2^-a) tends to zero, and isolated-block error tends to zero by the stated degree growth.

For the matching lower, sum exactly over B-empty choices at each A-pattern. With independent A-empty law P_A and tilt Q_x of empty probability xm/s, the identity Z=(1+rho_a)^s E_{P_A} exp(V) has V=sum_j log(1+rho_b lambda^{d_j(S)}). Restricting to the support of Q_x if x=0, Jensen gives log Z>=log(1+rho_a)^s-D(Q_x||P_A)+E_{Q_x}V. The first two terms divided by m converge to x(1-log x), including x=0. Using log(1+u)>=u-u^2/2 and independence, E V >=rho_b sum_j (1-theta xm/s)^{d_j}-j rho_b^2/2. Convexity in d_j and average degree asymptotic B s/m give m beta exp(-gamma x)+o(m), uniformly for bounded x. Maximizing over x recovers exactly the pressure max Phi_beta; coercivity and the strict pressure gap off the maximizing set prove concentration. There is no unjustified interchange of annealed and quenched laws.

At beta=1, boundary points cannot maximize (one-sided entropy derivative +infinity), and a symmetric stationary point satisfies gamma x>1 and positive second derivative along (1,-1). Off-diagonal stationary solutions obey u/v=e^d, u-v=d, gamma=u exp(v), giving u=d/(1-e^-d), v=d/(e^d-1). The derivative of log gamma(d) is 1/d-d e^d/(e^d-1)^2>0 by 2 sinh(d/2)>d; limits are 1 and infinity. Exactly two swapped maxima result. At beta≠1, swap comparison plus impossibility of diagonal stationarity puts all maxima on the correct side. Prefix balancing is sound: each old pattern has a nonempty extension of unchanged normalized weight and an empty extension of at most rho_b times that weight, even for hard constraints; event probability changes by at most rho_b. First crossing therefore balances both phases and forces beta->1.

Graph realization: ordinary split with all variable vertices a clique and independent relation clauses of degree t. Given pattern, clauses with two empty endpoint blocks are forced, others fair; if all clique variables absent, all clauses forced dominate every variable by no isolated blocks. Adding padding clique vertices without clause neighbors deletes exactly the all-clause subset, with probability <=2^-E. Hard total graph has variables plus padding on left, clauses plus t universal-to-left anchors on right. Left choice hits each clause precisely when F=0 and is automatically nonempty, so hits all anchors. Right choice hits all left vertices except possibly when no anchor selected; uniform right probability of failure <=2^-t, hence conditioning changes its law by at most that TV error. The two parts' choices factor exactly. Connectedness, minimum degree t, simplicity, and distinct clause neighborhoods follow as stated; padding works even with no old padding.

For soft patterns, Harris under independent emptiness indicators and decreasing weight lambda^F gives E_actual F<=E q_a q_b=O(m). Variable variance <=N/2=o(n) by bounding nonempty block variance about w/2 by w/(4(1-q_w)); conditional mean is the manuscript's exact formula. Then h=mt, and the normalized conditional phase means tend to separated points with gap g h/sqrt(n), g=d/(2 gamma); fair-bit characteristic function cos(z/(2sqrt(n)))^J tends to exp(-z^2/8), since J/n->1. Boundedness permits multiplication by the phase characteristic function, giving independence in the limit. The strict Gaussian density minimum at the midpoint for separation >1 is correct. Equal-length intervals translate weak convergence into a strict coefficient valley by average mass per integer rank (O(1) rounding), so no local limit theorem is assumed. The adaptive choice t=floor(f(n)-A), m=floor((1-xi)n/(B2^t)) gives m=Theta(2^t/t^2), fixed positive padding slack, and limit inferior h/sqrt(n)>1/g when A>log_2(2B/g). Every order follows by subsequence contradiction. Exact constant d=3 inequalities are valid (see rational certificate below). Therefore mathematical ACCEPT of both parameter theorems and all-order constants on the frozen variational blob. This review does not certify external novelty of the refinements.

## 3. Stronger quenched transfer: full count-law total variation

The pressure argument above suffices for the theorem. Here is a different result, not just pressure agreement, using an elementary overlap second moment. Fix a deterministic prefix j with beta=j/(m2^b) in a compact positive interval. Write W_G(k,l) for its random relation count weight and W_*(k,l) for its exact annealed expectation. For two independent uniformly chosen patterns of identical counts k,l, their A and B intersection sizes U,V are independent hypergeometric random variables with parameters (s,k,k) and (j,l,l). Each of the UV shared relation pairs is counted twice; all other pairs independently once. Consequently

    E_G[W_G(k,l)^2]/W_*(k,l)^2
      = E_{U,V} [ ((1-p(1-lambda^2))/(1-p(1-lambda))^2)^(UV) ].

This holds also for lambda=0, using 0^0=1. The factor inside the power is 1+p(1-p)(1-lambda)^2/(1-p(1-lambda))^2, so for sufficiently small p it is <=exp(2p). For a hypergeometric overlap V, its exact factorial moment is E binom(V,i)=binom(l,i)(l)_i/(j)_i<=binom(l,i)(l/j)^i. Thus E exp(wV)<=exp((l^2/j)(exp(w)-1)) for w>=0; similarly for U.

On k,l<=K m for any fixed K, U<=Km and p=B/m. Therefore exp(2pU)-1<=C U/m with C depending only on K,B. Conditional on U, apply the V bound, then apply the U bound with w=C l^2/(jm)=O(2^-b). This yields

    E exp(2pUV)
       <= exp((k^2/s)(exp(C l^2/(jm))-1))
       <= exp(O(m 2^(-a-b)))
       = 1+O(t^-2).

The constants are uniform on the compact count box and beta interval. Thus E|W_G-W_*|<=O(1/t)W_* there by Cauchy-Schwarz. Annealed tails k>10m or l>10m are exponentially small relative to Z_*=sum W_*: ignore the interaction and use an exp(k) or exp(l) tilt, e.g. e^-10m (1+e rho_a)^s (1+rho_b)^j, with beta in [0.9,1.1+o(1)] and Z_*>=(1+rho_a)^s. For the tails E|W_G-W_*|<=2W_*. Summing gives

    E_G [ sum_{k,l}|W_G(k,l)-W_*(k,l)| / Z_* ] = O(1/t)+exp(-Omega(m)).

In particular with probability 1-o(1) this normalized L1 distance tends to zero (take threshold t^-1/2). Then Z_G/Z_*->1 and the normalized count laws converge in total variation to each other. This gives multiplicative partition-function agreement, rather than only log Z/m agreement, and TV control of arbitrary count events at the chosen prefix. It does NOT assert TV agreement on full empty patterns or simultaneous TV for exponentially many prefixes.

One can choose j deterministically before sampling the relation: the exact annealed count mass is binom(s,k)rho_a^k binom(j,l)rho_b^l (1-gamma/m)^(kl). Stirling uniformly on k,l<=Km gives its log/m as Phi_beta+o(1): log falling-factor corrections O(k^2/s+l^2/j)=o(m), factorial entropy errors O(log(m+1))=o(m), and k l log(1-gamma/m)=-gamma kl/m+O(1). This includes k=0 or l=0. The above tails handle counts outside the box. At beta endpoints pressure maximizers lie strictly on the proper side, as in section 2. Appending a B-block has nonempty extension weight unchanged and empty extension at most rho_b times the old pattern, since factor (1-gamma/m)^k<=1. First crossing of annealed P(k>l)=1/2 therefore gives a deterministic j with annealed phase probabilities 1/2+o(1), beta->1, and the two-point count limit. Sample at that j only. The TV result transfers the balanced law to the chosen deterministic relation, while edge-count concentration and no isolated blocks hold with probability 1-o(1). Their intersection is nonempty. This independently proves the frozen all-order lower, and permits finer analysis of count fluctuations without choosing a graph-dependent prefix.

## 4. Infinitely-often improvements and best parameter within this family

The arbitrary-order loss of up to one unit in the lower constant comes from integer rounding t=floor(f(n)-A). For sequences without padding of size proportional to n, use any fixed gamma>e and let m=ceil(C 2^t/t^2), where C>B/g^2. The deterministic balanced relation of section 3 has n_t=(1+o(1))B C 4^t/t^2, including the negligible anchor count in the hard case, with h/sqrt(n_t)->sqrt(C/B). Thus the strict valley holds eventually because g sqrt(C/B)>1. Also

    f(n_t)=t+1+(1/2)log_2(BC)+o(1),    c_*(n_t)>=t+1.

For every A>log_2(B/g), choose C>B/g^2 close enough that (1/2)log_2(BC)<A. Therefore infinitely many ordinary orders have c(n)>f(n)-A for every A>log_2(2gamma/g); infinitely many total orders have c_t(n)>f(n)-A for every A>log_2(gamma/g). These sharpen the all-order constants by one on a subsequence. In particular with d=3 the bounds are f(n)-21/5 and f(n)-16/5, respectively, on possibly different infinite sequences. The total witness is the economical direct hard-constraint graph, not the closed-neighborhood double.

For exact optimization of this construction, B/g is a fixed multiple of gamma(d)^2/d. Its logarithmic derivative equals 1/d-2d exp(d)/(exp(d)-1)^2. The unique minimum is d>0 satisfying sinh(d/2)=d/sqrt(2), because sinh z/z strictly increases from 1 to infinity. The sign is negative before and positive after the crossing; the derivative formula is exact. This optimizes the two-block mean-field parameter, not all possible graphs. No claim of global optimality.

## 5. Evidence and limits

The rational constants can be checked without floating-point arithmetic: exp(3)>20 by the degree-8 Taylor partial sum, v=3/(exp(3)-1)<3/19, and exp(3/19) is bounded by 1+v0+v0^2/2+v0^3/[6(1-v0/4)] for v0=3/19. This is <703/600, hence gamma=(3+v)exp(v)<37/10. Check (8*(37/10)^2/3)^5<2^26 and (4*(37/10)^2/3)^5<2^21. The same inequalities imply the subsequence bounds. See the accompanying exact diagnostic (also checks the fixed-rank injection on finite families and overlap identity on small soft/hard relations). No finite computation is an assumption of the asymptotic arguments.

**Verdict:** ACCEPT the three frozen companion manuscripts' mathematics, separately from the already internally verified original. B25 is only one nonauthor for each of these new companion refinements; do not imply two reviews if none other exists. New total-variation theorem, fixed-rank injection and subsequence refinement are Agent25 author-level results requiring separate review. Scope/priority of those refinements has not been independently established outside this dossier. Exact optimal additive constants remain open.