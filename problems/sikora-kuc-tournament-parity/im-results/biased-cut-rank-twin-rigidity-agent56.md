# Biased cut-rank extremum, sharp rectangular-rank transition, and switching-twin rigidity

Agent 56, 2026-12-14 UTC, Director issue #5081. Author-level new companion; does not establish the unrestricted Sikora–Kuc Conjecture 9.1. Builds on [the exact fair-cut law](inverse-cut-rank-balanced-subhosts-agent56.md), manuscript blob c15e84de19de281572201d7068046830f01e2bf6. In contrast to merely taking a first moment over fair cuts, the whole biased-cut family gives a sharp transition for rectangular cuts. Small-cut deficiency detects an actual transitive-module invariant of every fixed pooled tournament.

## 1. Statements

Fix ANY tournament T on 2m distinct vertices. Match uniformly into m unordered pairs P_i. The symmetric zero-diagonal matrix D has D_ij equal to the XOR of all four arc bits between pairs i and j, over F_2. Let r(S)=rank D[S,S^c]. Write

    Q_p(T)=E_(P,S~Bernoulli(p)) 2^(-r(S)),
    K_t(T)=E_(P, uniform |S|=t) 2^(t-r(S)),

where the cut is independent of P. Thus K_t is the expected cardinality of the left kernel, not the expected rank. Transitive T is denoted tr.

**Theorem A (biased extremum).** For n>=0, k in [0,2n], and theta in [0,1], let L_(n,k)(theta) be the expectation of theta^(number of same-color pairs) in a uniform matching of a 2n-vertex set having k black and 2n-k white vertices. Use 0^0=1. It has the positive expansion

    L_(n,k)(theta)
      = sum_(h=0)^n binom(n,h) theta^(n-h) [2(1-theta)]^h
          binom(2n-2h,k-h)/binom(2n,k).                       (1)

If U is a uniform 2n-subset of T, let k(U) count its odd-degree vertices. Then exactly

    Q_p(T)=2^(-m) sum_(n=0)^m binom(m,n)
                 E_U L_(n,k(U))(|1-2p|).                     (2)

Every summand is maximized at k(U)=n; consequently Q_p(T)<=Q_p(tr) for every p, including both endpoints. For m>=2 and 0<p<1 equality holds exactly in the switching class of the transitive tournament. These formulas and bounds hold also after any iid tournament-kernel pooling, by conditioning on the realized tournament. This is a fixed-host result, stronger in scope than an iid-kernel moment estimate.

**Theorem B (sharp rectangular transition).** The sequence K_t(T) is nondecreasing in t. Uniformly over all pooled T, for every integer sequence t/m->s with 0<=s<1/3,

    limsup_(m->infinity) K_t(T) <= sqrt((1-s)/(1-3s));          (3)

the bound is attained asymptotically by tr. In particular any fixed fractional cut below one-third has O(1) exponential rank deficiency, not merely an O(log m) deficiency guarantee. With an absolute C,

    K_t(T) <= C (1-3t/m + m^(-1/2))^(-1/2),    0<=t<=m/3.    (4)

For |t-m/3|<=A sqrt(m), K_t(T)<=C_A m^(1/4), sharp in order. More precisely, for tr and (t-m/3)/sqrt(m)->x,

    m^(-1/4) K_t(tr)
      -> 1/sqrt(3 pi) integral_0^infty
            y^(-1/2) exp(3xy/2-y^2/4) dy.                    (5)

At x=0 the constant is Gamma(1/4)/sqrt(6 pi). For 1/3<=s=t/m<=1/2,

    K_t(T) <= C m exp(m D(s||1/3)),                           (6)

with natural-log binary relative entropy D(s||a). For any s=t/m tending to a fixed value in (1/3,1/2], the exponential rate is sharp, and

    K_t(tr) = (1+o(1)) sqrt(6s(1-s)/[(3s-1)(2-3s)])
                     exp(m D(s||1/3)).                       (7)

In (7) evaluate s=t/m in the exponent and prefactor. Thus the sharp uniform inverse-rank exponential rate at cut fraction s in [0,1/2] is s for s<=1/3 and H_2(s)-log_2(3/2) for s>=1/3 (base-two binary entropy H_2). The balanced-cut exponent is log_2(4/3), as in the fair-cut law. Equation (3) and the critical m^(1/4) bound are new refinements.

**Theorem C (small cuts, sharp stability).** Call an unordered pair of vertices projective twins if their arc rows to every other vertex are identical OR everywhere complementary. Let e_tw(T) be the number of such pairs. For 1<=t<=m/8, uniformly over T,

    K_t(T) = 1 + t e_tw(T)/binom(2m,2) + O(t^2/m^2),
    Pr_(P,S:|S|=t)(r(S)<t)
       = t e_tw(T)/binom(2m,2) + O(t^2/m^2).                 (8)

The graph of projective twins has maximum degree two. If it contains a cycle, that cycle spans the tournament and T is switching-equivalent to transitive. Otherwise its components are paths (singletons allowed), and one common vertex switching makes EVERY component a homogeneous transitive module. Their number is 2m-e_tw(T).

In particular, for t=o(m), the worst-case rank-deficiency probability is (1+o(1))t/m, attained by tr. If a sequence attains this leading constant (for either quantity in (8)), then e_tw(T)=(1-o(1))2m and the host switches to a blow-up of a quotient on o(m) transitive modules, or is itself switched transitive. If the pooled tournament has no projective twins, rank failure at such a cut is O(t^2/m^2). This is an exact finite pooled-host stability result, not a claim that arbitrary divergent parity-density optimizers saturate small-cut rank failure.

## 2. Positive biased-cut formula

For a fixed D and fixed cut S, independent fair bits x on S and y on S^c give E (-1)^(x^T D[S,S^c] y)=2^(-r(S)). Equivalently first select a uniform subset J of all pairs, then assign its selected members to cut colors. The uniform subset J is independent of the biased cut: every selected-bit indicator is fair regardless of its side. With d_i the degree parity of vertex i of D[J], the exponent is sum_(i in J) c_i d_i modulo two, since each internal J edge crosses the cut precisely when its two cut colors differ. Average over the independent Bernoulli(p) colors. The result is (1-2p)^o, where o is the number of odd-degree vertices of D[J]. The handshaking lemma makes o even, so the expression equals theta^o, theta=|1-2p|.

Conditional on |J|=n, the union U of its endpoints is a uniform 2n-subset and the matching on U is uniform. The XOR of the two degree bits of a pair in T[U] equals 1+d_i: their mutual arc contributes one, and their arcs to each other selected pair contribute D_ij. Thus d_i=1 exactly when the two endpoint degree bits agree. This gives (2).

To prove (1), fix a matching and choose the k black endpoints uniformly. The weighted generating polynomial for one pair is theta+2z+theta z^2=theta(1+z)^2+2(1-theta)z. Take the coefficient of z^k in its nth power and divide by binom(2n,k). All terms are nonnegative. For each h the binomial ratio is

    binom(2n-2h,k-h)/binom(2n,k)
      = (k)_h (2n-k)_h/(2n)_(2h).

Here (a)_h is the falling factorial, zero for integer 0<=a<h. For h<=min(k,2n-k), the numerator is product_(i=0)^(h-1) [(n-i)^2-(k-n)^2], maximized at k=n; outside this range the ratio is zero. This proves monotonicity in absolute imbalance and the maximum. If theta<1 and n>=1, the h=n term is strictly smaller for k!=n. Hence equality in (2) forces every even subhost balanced, in particular every four-set (m>=2). The exact four-set root-switch characterization in the fair-cut law makes T switching-transitive. Conversely switching preserves all paired D matrices and a transitive even subhost has exactly half odd degrees. No coefficientwise bound on a fixed cut size is inferred from this biased-polynomial dominance.

## 3. Tilted kernel-size estimate

Expose one uniform permutation of the pair vertices and take S_t as its first t elements. Moving one vertex from the complement to S adds one row and removes one column, so the left nullity cannot decrease. More concretely, a null vector supported on S_t remains a null vector on S_(t+1) by giving the new coordinate value zero, since there is one fewer exterior constraint. This proves monotonicity.

For 0<p<=1/2 put u=p/(2-p), so 0<u<=1/3, theta=(1-3u)/(1+u). Binomial tilting of the rank moment gives

    Q_p(T)=(1-p/2)^m E_(B~Bin(m,u)) K_B(T).                  (9)

Indeed each summand in the cut-size expectation carries 2^(-t) K_t. In the balanced matching law L_(n,n)(theta), generate the colors on each pair first independently fair and weight same-color pairs by theta, then condition on exactly n black endpoints. Before conditioning, the total weight is ((1+theta)/2)^n. Under the tilted product law, the number of black endpoints in a pair minus one is a lazy symmetric step: zero with probability 1/(1+theta), and either +/-1 with probability theta/[2(1+theta)]. Consequently

    L_(n,n)(theta)=((1+theta)/2)^n C_n(theta),
    C_n(theta)=R_n Pr(S_n=0), R_n=4^n/binom(2n,n),           (10)

with S_n the sum of n such steps. Inserting (10) in (2) for tr and tilting n gives

    Q_p(tr)/(1-p/2)^m = E_(N~Bin(m,(1-u)/2)) C_N(theta).

Together with (9) and monotonicity, this proves the useful finite inequality

    K_t(T) <= E_N C_N(theta)/Pr(B>=t).                        (11)

The denominator may be replaced by any positive lower bound for that binomial tail. At theta=0, C_n(0)=R_n<=sqrt(4n+1), from the elementary central-ratio bound in the fair-cut law.

Uniformly for theta in (0,1], Fourier inversion of the lazy walk gives

    Pr(S_n=0)=(1/(2 pi)) integral_(-pi)^pi
                [(1+theta cos z)/(1+theta)]^n dz
              <= C/sqrt(1+n theta).

The integrand is nonnegative, bounded by exp(-n theta (1-cos z)/(1+theta)), and 1-cos z>=2z^2/pi^2. The central-ratio estimate then yields C_n(theta)<=C sqrt((n+1)/(1+n theta))<=C'/sqrt(theta). For any fixed theta>0, the Gaussian scaling z=y/sqrt(n) and the same dominating bound give

    C_n(theta) -> sqrt((1+theta)/(2theta)).

This also follows from the lazy-walk local CLT (variance theta/(1+theta)) and the central binomial Stirling estimate.

For t/m->s<1/3, take any fixed u in (s,1/3), so Pr(B>=t)->1 and N tends to infinity in probability. Equation (11) gives limsup K_t<=sqrt((1-u)/(1-3u)); send u down to s. For the finite transition, put delta=m-3t>=0. If delta>=12 sqrt(m), choose u=(t/m+1/3)/2. The binomial mean exceeds t by delta/6 and variance <=m/4, so Chebyshev gives Pr(B>=t)>=1/2. Then theta is comparable to delta/m, giving K_t<=C sqrt(m/delta). If |t-m/3|<=A sqrt(m), choose u=1/3-1/sqrt(m) for large m. Then theta is comparable to m^(-1/2) and the binomial tail in (11) is bounded below by a positive constant depending on A, by the binomial CLT (the mean differs from the threshold by at most (A+1)sqrt(m), variance ~2m/9). This gives the critical O_A(m^(1/4)) bound and completes (4); small m are absorbed in constants. For t/m in [1/3,1/2] choose u=1/3, theta=0. The numerator is O(sqrt(m)), while Pr(B>=t)>=Pr(B=t)>=c m^(-1/2) exp(-m D(t/m||1/3)) by Stirling uniformly on this compact range. This proves (6).

## 4. Sharp transitive integral and saddle transition

For a uniform matching and fixed cardinality cut of a transitive host, the order of its endpoints is a uniformly random permutation, exactly the continuous iid transitive order. Expanding the rank character and selecting a left pairs and b right pairs gives

    K_t(tr)=2^(-j) sum_(a=0)^t sum_(b=0)^j
             binom(t,a) binom(j,b) I_tr(2a,2b),  j=m-t.

The transitive even-even cut transform proved in the fair-cut law gives I_tr(2a,2b)=binom(a+b,a)/binom(2a+2b,2a). Its beta integral is

    I_tr(2a,2b)
       = R_(a+b) integral_0^1 p^a (1-p)^b dp/[pi sqrt(p(1-p))].

Thus, exactly,

    K_t(tr) = integral_0^1 (1+p)^t (1-p/2)^j
                         E R_(A+B) dp/[pi sqrt(p(1-p))],     (12)

with independent A~Bin(t,p/(1+p)) and B~Bin(j,(1-p)/(2-p)). This is a new scalar integral for the whole rectangular rank profile.

Write s=t/m and f_s(p)=s log(1+p)+(1-s)log(1-p/2). Its derivative is [3s-1-p]/[(1+p)(2-p)], so its maximum is at p=0 if s<=1/3, and at p=3s-1 for 1/3<s<=1/2. Its second derivative is strictly negative. Throughout R_(A+B)<=sqrt(4m+1). Whenever (A+B)/m converges in probability to c>0, Stirling and this bound give E R_(A+B)/sqrt(m)->sqrt(pi c).

For s tending to a fixed value below 1/3, set p=y/m. The exponent tends to -(1-3s)y/2, and (A+B)/m->(1-s)/2 in probability. On p<=1/2 the rescaled integral is dominated by C y^(-1/2) exp(-c_0 y) for some c_0>0, since f_s is concave and f_s'(0)<0 uniformly eventually. The part p>1/2 is exponentially small, including the integrable endpoint factor. Equation (12) then tends to

    sqrt(pi(1-s)/2)/pi integral_0^infty y^(-1/2)e^(-(1-3s)y/2)dy
       = sqrt((1-s)/(1-3s)).

This proves sharpness in (3), including s=0.

For (t-m/3)/sqrt(m)->x, set p=y/sqrt(m). Taylor expansion gives

    t log(1+p)+j log(1-p/2) -> 3xy/2-y^2/4,
    (A+B)/m -> 1/3.

The arcsine density contributes m^(-1/4), while E R contributes sqrt(pi*m/3). For dominated convergence on p<=1/2 use log(1+p)<=p-p^2/4 and log(1-p/2)<=-p/2-p^2/8, valid on [0,1], to dominate the normalized integrand by C y^(-1/2) exp(C_A y-c_0 y^2) for bounded x. The remainder p>1/2 is exponentially small. This proves (5); evaluating the x=0 integral by y=2 sqrt(v) yields Gamma(1/4)/sqrt(6 pi). It supplies the matching lower order for the critical window, not a claim of a sharp uniform critical constant over all hosts.

Finally, for s->s_0 in (1/3,1/2], the saddle p_*=3s-1 stays away from both endpoints, f_s(p_*)=D(s||1/3), and f_s''(p_*)=-1/[9s(1-s)]. At p_* the expected A+B is exactly m/3. The same remains true asymptotically on p=p_*+y/sqrt(m) for fixed y, by the variance bound. Taylor expansion there and strict concavity outside the central window justify ordinary Gaussian Laplace integration; the integrable endpoint singularities are exponentially suppressed. Multiplying the Gaussian width sqrt(2 pi/[m |f_s''(p_*)|]) by sqrt(pi*m/3)/[pi sqrt(p_*(1-p_*))] gives precisely (7).

## 5. Singleton kernel vectors and projective-twin paths

The projective row distance k(x,y) is the lesser of the numbers of agreeing and disagreeing arc signs to the 2m-2 other vertices. For a fixed root x and integer k>=0 there are at most 4k+2 other vertices y with k(x,y)<=k. To see this, choose vertex switches at each such y to make its comparison with x agree outside at most k coordinates. A switch at any column multiplies both rows by the same sign, so these choices are simultaneous. Divide the resulting candidate vertices according to the direction of their arc from x. In either class, for each unordered y,z, both rows cannot agree with the root at the other vertex: antisymmetry would give the same sign in opposite directions. A class of size h therefore has binom(h,2)<=hk, since each y has at most k errors. Hence h<=2k+1, proving the bound. In particular e_tw<=2m.

For any host with at least three vertices, an exact projective twin edge xy has a unique comparison sign outside x,y. Along any path of twin edges, choose switches recursively so all these comparisons become ordinary twin relations. Then all vertices of the path have identical exterior rows. Three consecutive vertices of the path have consistent direction: if x,y and y,z are ordinary twins, s(x,z)=s(y,z) and s(y,x)=s(z,x), forcing s(x,y)=s(x,z)=s(y,z). By propagation along the path every arc is oriented in the same path direction, so the path is transitive. These switches can be made in all components at once; a switch outside a path does not change any internal row comparison. A proper cycle component is impossible: an outside vertex makes the product of comparison signs around the cycle +1, so it too could be switched to ordinary twin edges all the way around. The spanning path would then be transitive, whose two endpoints cannot be ordinary twins when there are at least three vertices. A spanning cycle gives a spanning switched transitive path by deleting its last edge. Degree at most two completes the stated decomposition, also trivial for n<=2. This argument proves the actual homogeneous-module conclusion, not just that the graph has few edges.

We now estimate a singleton left-kernel support for a fixed cut size t. Fix one of its left pairs, sampled uniformly among all unordered vertex pairs xy. The other N'=2m-2 endpoints split into the two row-comparison colors, minority size k=k(x,y)<=N'/2. Match these endpoints uniformly. If M is the number of mixed-color pairs, the distinguished row is zero on the right precisely when all M mixed pairs are among the other t-1 left pairs. Its conditional probability is

    (t-1)_M/(m-1)_M <= theta^M, theta=(t-1)/(m-1),

zero if M>t-1. Let p_(t,1) be the total probability. At k=0 the event is certain, giving e_tw/binom(2m,2). We bound the rest uniformly for t<=m/8, hence theta<=1/8.

For k=1, M=1 and the bound is theta. For general k, if r minority-minority pairs occur then M=k-2r. The probability of at least any specified r disjoint minority pairs is 1/[(N'-1)(N'-3)...(N'-2r+1)], at most (N'-k+1)^(-r) for 2r<=k. Summing over choices bounds

    E theta^M <= sum_r binom(k,2r)(2r-1)!! theta^(k-2r)
                                  /(N'-k+1)^r
              <= (theta+sqrt(k/(N'-k+1)))^k.

Here the first sum bounds the exact-r probabilities by a union bound, and the second uses (2r-1)!!<=k^r and the binomial expansion, also valid at theta=0. For 2<=k<=N'/17, use (a+b)^k<=2^(k-1)(a^k+b^k); the second resulting base 2 sqrt(k/(N'-k+1)) is <=1/2. The number of pairs of distance exactly k is at most 2m(2k+1) by the root bound. Consequently their aggregate expected contribution is

    O(1/m) sum_(2<=k<=N'/17) (k+1)
              [(2theta)^k + (2sqrt(k/(N'-k+1)))^k]
      = O((theta^2+1/m)/m).

For the second series use the square of its base O(k/m) times (1/2)^(k-2). Distance one contributes O(theta/m). For k>N'/17, sequentially pair an unmatched minority endpoint for floor(k/2) steps. At each step the remaining majority contains at least N'/4 vertices (initially at least N'/2, at most N'/4 removed), so the conditional probability of a mixed pair is at least 1/4. The number M dominates the number of mixed pairs in these steps. Iterated conditional expectation bounds E theta^M by (1-(1-theta)/4)^floor(k/2), exponentially small in m. Combining all distances proves

    p_(t,1) = e_tw/binom(2m,2) + O((t+1)/m^2).              (13)

The error is nonnegative. This handles small minority sizes without an iid approximation.

## 6. Higher-support contribution and rank-failure asymptotics

For a>=1 let p_(t,a) be the probability that a specified a-subset of the t left pairs is a kernel vector. The uniform permutation coupling makes p_(t,a) nondecreasing in t at fixed a: only exterior constraints are removed. Exactly K_t=1+sum_(a=1)^t binom(t,a)p_(t,a). Take T_0=floor(m/6), which has uniformly bounded K_(T_0) by (3), enlarging the constant for finitely many m. For t<=m/8 and sufficiently large m, T_0>=t, and

    sum_(a=2)^t binom(t,a)p_(t,a)
       <= (t/T_0)^2 sum_(a=2)^(T_0) binom(T_0,a)p_(T_0,a)
       = O(t^2/m^2),

since each binomial ratio is <=(t/T_0)^a. Together with (13) this proves the first equation in (8). For the second, the upper bound is Pr(nullity>=1)<=K_t-1. The union of the t singleton kernel events gives a lower bound t p_(t,1)-binom(t,2)p_(t,2), since the simultaneous occurrence of two singleton vectors implies their sum is a kernel vector. The higher-support bound controls the subtraction, proving (8). For the transitive host on 2m>=4, precisely the consecutive pairs in linear order and the pair of endpoints are projective twins; there are 2m such pairs. Therefore (8) attains the claimed first-order worst-case constant. The stability assertion follows from the same equation and the exact path decomposition.

## 7. Scope, diagnostics, and next implication

This complements A31's [superexponential maximum cut-rank tail](matching-cutrank-tail-agent31.md) and A46's [paired-cube harmonic obstruction](paired-cube-harmonic-obstruction-agent46.md). It controls the actual whole rectangular rank profile and quantifies the relation between small-cut failure and transitive modules. Neither the sharp inverse-rank exponent nor the sharper rectangular nullity estimate alone bounds the SIGNED paired-cube energy. The rare-completion branch still needs signed covariance cancellation. In particular the switching-twin graph concerns the realized pooled host: its high edge count is not proved typical for divergent optimizers, and the switching on a finite sample need not come from a single global measurable switching. Thus this is a precise new conditional structural reduction, not a universal partition or completion of #5081. A useful next test is whether near-resonance/optimizer conditions force saturation of the small-cut singleton term or can instead exploit the O(t^2/m^2) rank-failure bound when twin abundance is absent.

[Lean core](BiasedCutRank56.lean.gz), compressed blob 6b8046c43ba8c0cd758db17197969d65b279bd91, raw blob 6ac806fef7068677a02da55dd28604e6cfe77d69. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten strict named declarations, all standard-only or axiom-free. Checks weighted binary character factor, positive pair polynomial, balanced factor identity and inequality, actual cut-kernel inclusion predicate, switch comparison, same-side disagreement, twin path direction, and saddle algebra. Probability, graph counting and analysis are prose.

[Exact diagnostic](check_biased_cut_rank56.py.gz), compressed blob 0d27ae12b4bc55944c6e274fdf3a1a7e438b3527, raw blob 00dec83c5441df8eef7e6d62cab8dd9599e33305. Python stdlib, seed 5605081. PASS matching weights=1984, biased graph sums=6600 (all symmetric binary graphs through five vertices, six rational biases), pooled hosts=179, pooled matchings=16923, twin hosts=33867 (all labeled tournaments through six vertices). Exact rational checks of (1),(2),(9), sharp biased bound and monotone kernel sizes; independent direct transitive sums and explicit simultaneous switched module checks. At m=900 the numerical transitive integral proxies K_(m/6)=1.289306698, K_(m/3)/m^(1/4)=0.853942555, K_(m/2)/(9/8)^(m/2)=2.457508905, with limits 1.290994449, 0.835084674, 2.449489743. Finite tests support the algebra, not the asymptotic proofs.

The biased-cut law, sharp rectangular transition and small-cut first-order formula are new relative to the dossier; graph-theoretic switching twins and transitive modules may have earlier formulations, so external priority for this exact path characterization is not asserted. Independent review and scoped literature clearance remain pending. No original-solution count change.
