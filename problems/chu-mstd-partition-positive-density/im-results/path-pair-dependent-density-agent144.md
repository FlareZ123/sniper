# Path-pair matching, hole-transition refinement, and finite-energy MSTD partitions

Agent 144, 2026-12-15. **Independent mathematical ACCEPT of the Critic dependent-color theorem**, exact blob 04ee0a5eb28244976127f6dc0a337aa2c85ede2a at revision 3b9b74a0bfe85e6e5fb236d9fa991382a7978fa2 (statements A, B and C; external priority not adjudicated). We prove a stronger companion: much smaller universal dilation constant, improved conditional entropy distortion, a weighted bound with no conditional upper hypothesis, and positive limits for general mixing stationary finite-energy processes. These are author-level quantitative extensions awaiting independent review. The verified original Chu conjecture is counted once.

## 1. Statements

Let k>=2, let P be any law of C_0,...,C_N on k colors, and suppose every conditional row given a finite past satisfies r_i(x,h)>=p_i>0. Put

    tau=min_i p_i, sigma=sum_i p_i <=1, S=sum_i 1/p_i,
    K=640, K'=641, m(p)=ceil(K/p^2).

Let E be the event all color classes are MSTD. For every integer N>=120m(tau):

1. **No upper hypothesis:** the following weighted lower bound holds:

       P(E) >= exp(-(4/3)(1200 K' S/sigma
                             +80 m(tau) log(1/sigma)+log 2)).

   Also P(E)>=(3/4) b^(80m(tau)) for any partition of the color labels into two nonempty groups whose minimum lower-bound mass is b. One may maximize b; in particular b>=floor(k/2)tau and b>=min(sigma/3,sigma-max_i p_i). The latter follows by taking a single weight in [sigma/3,2sigma/3] if present, or accumulating smaller weights until crossing sigma/3; if one weight exceeds 2sigma/3, use its complement.

2. **If r_i(x,h)<=Lambda p_i as well**, for Lambda>=1,

       P(E) >= exp(-(4/3)(1200 K' Lambda(1+log Lambda) S+log 2)).

   This improves the Critic's Lambda^2 dependence. The preceding no-upper bound can be stronger and both are valid.

3. **iid specialization:** if sigma=1, conditional rows necessarily equal p. In particular

       N>=76920/tau^2  implies  P(E)>=exp(-1026241 S).

   Indeed 120m(tau)<=120K'/tau^2, and (4/3)(1200K'S+log2)<=1601K'S since S>=4. This supersedes the author-level K=32768 constants in the [earlier signed A68 review](https://github.com/FlareZ123/sniper/blob/645f6b61af428e73b752db5c275eb4e3ce67e91a/problems/chu-mstd-partition-positive-density/im-results/weighted-entropy-review-agent144.md). It does not assert optimal constants. Both weighted bounds in items 1-2 hold for the event that the excess of each class i is at least m(p_i)/2-5.

4. **Stationary limit:** if the finite histories are as above and for each fixed H the joint law of the first H and reversed final H symbols converges as N tends to infinity, then P(E_N) converges to a positive limit. In particular this holds for every strongly mixing stationary finite-energy process, not merely positive-transition Markov chains. For an absolutely regular stationary process, with beta(g) defined as the TV bound for blocks separated by lag g, a quantitative estimate is

       |P(E_N)-P(E_infinity)| <= beta(N-2H+2)
         +12 sum_i p_i^(-2) (1-p_i^2)^floor(H/2)
         +sum_i (1-p_i)^(N+1),          1<=H<=N/2.

   The limiting event is the joint infinite-fringe excess event. In particular the finite lower bounds transfer. No dependent upper-tail theorem is claimed.

## 2. Deterministic seed and refined matching-series count

Use the exact A68 [shared-dilation seed](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/shared-dilation-density-agent68.md), blob deace323b9f92263af3e4b89c03094762de29258. For type 1, the left/right masks below 40 are 0x6e004325ec and 0xb2801211da; above they use residues {0,1,2,5} mod 8. Type 2 is the complement and contains 0 on both ends. Both residue sets have full modular self-sum. For the two self sumsets and the cross sumset the exact missing offsets are

    type 1: {0,1,2,3,31}; {0,1,3,17,22,30,31,33}; {0,1,2,31,32}
    type 2: {3,6,7,17}; {1,3,6,8}; {7,8}.

They are complete because for each offset >=87 one summand can be chosen in [40,47] with the requisite residue and the other >=40. Dilate each block by M: block j becomes [Mj,M(j+1)-1]. For s=Mt+r0 (0<=r0<M), an offset belongs to the dilated sumset iff t is in the original sumset or t-1 is and r0<=M-2. Treat -1 as absent. The dilated hole count for a finite hole list H is |H|+(M-1)e(H), with e(H)=1_{0 in H}+#{t>=1:t,t-1 in H}. The type-1 triple of eroded counts is (4,3,4) and type 2 (1,0,1); excess margins M-4 and M-5. Cross holes all lie below 33M.

For one color restrict its two prefixes of length B=40M according to the corresponding dilated words, leaving all other sites allowed, and assume N>=3B. Let X_L,X_R be the numbers of absent eligible self sums at offsets <=N from each end. Cross holes force absence of the corresponding positive differences N-s. The deterministic full excess is at least M-5-X_L-X_R (central sum double-counting harmless; possible absence of difference zero only helps). We need X_L,X_R<=M/4.

For an eligible target s<2B, if the original block sum t is present there are h1=r0+1 within-block offset representations, if t-1 is present there are h2=M-1-r0. One chosen block representation supplies at least floor(h/2) disjoint unequal pairs (all h are disjoint if the blocks differ). All endpoints <=s are outside the opposite forbidden prefix because N>=3B. If both block sums are present, choose the larger h, with h1+h2=M, hence matching size e_s>=floor(M/4). If exactly one is present, the possible positive h values are a subset of 1,...,M. These are precisely the transitions between filled and absent original block sums, starting with absent index -1. By the four explicit self-hole lists, the respective transition counts on block indices 0..79 are 3,11,7,9, not 80. For s>=2B, reflection inside [B,s-B] gives floor((s-2B+1)/2) disjoint unequal unrestricted pairs, one further series.

Thus for any exponent u>=p^2/2, M>=K/p^2, we have

    sum_{eligible s} exp(-u e_s)
      <= 12 (1+2/(exp(u)-1)) + 80 M exp(-u floor(M/4))
      <  12 (1+2/(exp(u)-1)) + 1/p^2.             (S)

The identity for the series is sum_{h>=1} exp(-u floor(h/2))=1+2/(exp(u)-1). For the second term, write z=p^2 M>=640. It is at most 80 exp(1/2) z exp(-z/8)/p^2. The function z exp(-z/8) decreases for z>=8, and 80*640<2^79<exp(79.5). This proves the last bound. This actual transition count, rather than a bound charging every filled block, is responsible for most of the constant improvement.

## 3. Two-sum graphs are forests of paths

For independent Bernoulli-p selection of vertices, consider matchings for two distinct sums s,t. Their union has max degree two and no cycle: every cycle would alternate edge types, and successive reflections x->s-x->t-(s-x)=x+t-s translate by the nonzero integer t-s. After any positive number of such pairs the starting vertex cannot recur. Hence each nontrivial component is a path.

Let F_e be the probability no occupied adjacent pair on a path of e edges. Then F_0=1, F_1=1-p^2 and F_e=(1-p)F_(e-1)+p(1-p)F_(e-2) for e>=2. Define rho>0 as the positive root of

    rho^2-(1-p)rho-p(1-p)=0.

For 0<p<1 it lies in (0,1). The quadratic evaluated at 1-p^2 is -p^3(1-p)<=0, so F_1<=rho and induction gives F_e<=rho^e. Multiplying over path components, joint missing probability for distinct targets is <=rho^(e_s+e_t). For three distinct targets the largest two matchings have >=2/3 of total edges, so joint missing probability <=rho^(2(e_s+e_t+e_u)/3). Both estimates factorize over targets for moment summation.

The following exact scalar inequalities make these estimates quantitative:

    p^2=(1-rho)(p+rho),   p+rho<=4/3,
    2rho+2p-p^2 <= 12/5.

The first follows from the quadratic, and its evaluation at 4/3-p is (3p-2)^2/9>=0. For the last, evaluate the quadratic at x=6/5-p+p^2/2; 100 times its value is

    25 p^2(1-p)^2 + 145 p^2 -120 p +24.

The quadratic part is nonnegative outside [1/3,1/2] on [0,1] (values 1/9 and 1/4 at the boundaries and the vertex inside), and everywhere is >=-24/29 by completing the square. Inside [1/3,1/2] the first term is >=100/81>24/29. Thus x>=rho. All comparisons use positive x and the other root is negative. In particular -log rho>=1-rho>=3p^2/4, so both two- and three-target exponents qualify in (S).

For two targets u=-log rho,

    p^2 (1+2/(exp(u)-1))=p^2+2rho(p+rho)
                              =2rho+2p-p^2<=12/5.

For three targets u=-(2/3)log rho, put q=rho^(2/3). Concavity gives 1-q>=2(1-rho)/3, so

    p^2 (1+2q/(1-q)) <= 3(p+rho)-p^2 <=3+3p-p^2.

For larger numbers r of targets, use the independent edge-overlap bound (A68, independently reconstructed in #5988). In an arbitrary simple graph of e edges and max degree <=r, order edge events. Condition on avoidance of preceding disjoint edges A, then adjacent edges B. The next edge event has conditional probability given A cap B at least p^2 minus p^3 for each preceding adjacent edge: independence gives p^2 given A, and Harris for an increasing event versus decreasing A bounds every joint pair by p^3. Multiplication and 1-x<=exp(-x) give absence probability <=exp(-p^2 e+p^3 a), where a<= (r-1)e is the number of unordered adjacent edge pairs. Null conditioning means total avoidance zero. Harris follows by induction in independent coordinates through the covariance formula. Hence (r-1)p<=1/2 gives <=exp(-p^2 e/2). Edges from distinct target sums are disjoint as edges, and their union has degree <=r.

## 4. Universal K=640 one-sided hole probability

For any sequential Q with the prescribed forbidden sites and conditional probability >=p for this color at each allowed site for every history, its indicator vector stochastically dominates independent Bernoulli-p bits on allowed sites: sample each conditional row from an independent uniform U_x, putting this color in the initial interval of length its conditional probability. The independent indicators 1_{U_x<=p} on allowed sites are pointwise <= the actual color indicators. This is a separate coupling per color, not simultaneous product domination across colors. Missing-target intersections are decreasing and inherit all independent bounds.

For X counting missing eligible targets, its ordered factorial moment E(X)_r is the sum of probabilities of r distinct targets missing. The product bounds above and (S) bound the sum by the unrestricted r-fold product. If X>M/4, every factor in (X)_r is at least M/4-(r-1). We split only into three simple ranges:

* p>3/10, r=2. By (S) and Section 3, the geometric sum is <=(149/5)/p^2. The factors are >=(K-4)/(4p^2). Thus P(X>M/4)<=(4(149/5)/(K-4))^2=22201/632025<3/80<p/8.
* 1/6<p<=3/10, r=3. The sum is <=h(p)/p^2 where h(p)=37+36p-12p^2; factors >=(K-1)/(4p^2) since 8p^2<1. The function h(p)/p^(1/3) strictly decreases: the derivative sign is that of 3p h'(p)-h(p)=72p-60p^2-37<0 (negative discriminant and leading coefficient). At p=1/6, h=128/3. Hence (4h(p)/(K-1))^3/p <=6(512/(3(K-1)))^3<1/8 by the exact gate 48(512/1917)^3<1. The probability is <p/8.
* 0<p<=1/6, r=floor(1/(2p))+1>=4. The overlap bound qualifies since (r-1)p<=1/2. Using exp(u)-1>=u+u^2/2 with u=p^2/2, (S) gives sum <=(48+12p^4/(4+p^2)+1)/p^2<50/p^2. Factors >=(K-1)/(4p^2). The probability is <=(200/(K-1))^r<3^(-r)<=1/(16r)<p/8. The penultimate inequality starts at r=4 and follows by induction, and r>1/(2p).

Thus each of both sides of each color fails with probability <=p_i/8. Since sum p_i<=1, union bound gives simultaneous success probability >=3/4, with excess at least M_i/2-5. Every bound holds for every scale M_i>=m(p_i) and every N>=120 max_i M_i.

## 5. Heterogeneous templates and baseline entropy (sharper constant)

Sort the lower bounds p_i decreasing, pair consecutive colors, and attach the last color to the last pair if k is odd. For a>=b, if m(b)<40m(a), give both scale m(b) and complementary types. Otherwise give heavier type 1 at scale m(a) and lighter type 2 at scale m(b). For offsets below 40m(a), the lighter is allowed because its initial block of length m(b) is full; outside them the heavier is unrestricted. An attached c<=b uses type 2 at scale m(c), retaining availability in its cluster. All assigned scales between m(p_i) and m(tau). The opposite prefixes are disjoint. At every site each cluster has at least one allowed member.

Write w0 and a0 for the total and allowed sums of the baseline p_i in a cluster; the baseline cost is c(a0,f0)=w0 log(w0/a0) with f0=w0-a0. It is zero when no member forbidden. The following deterministic budget improves 4000 to 1200:

    sum_{sites,clusters} w0 log(w0/a0) <=1200 K' S.

For comparable pair, m(b)<40m(a) gives (a/b)^2<40(1+a^2/K)<49, so w0<8b. Each restricted site costs <=8b log8<17b, at most 80m(b) sites, giving <=1360 K'/b <=1190 K'(1/a+1/b) (since a<7b). For separated pair, over at most 80m(a) heavy-prefix sites the lighter is allowed, and cost <=2a log(2a/b)<=4a^2/b, total <=320K'/b; elsewhere only light exclusion can cost anything, <=2b per site by log(1+x)<=x, at most 80m(b), total <=160K'/b. For triple, let w',a' be baseline masses of the original pair. Since c<=b<=w'/2 and available mass >=a',

    (w'+c)log((w'+c)/a')
        <=(3/2) w' log(w'/a')+(3/2)c.

The additive term is needed only at restricted sites in the triple, at most 80m(c), giving total <=2040K'/b+120K'/c <=1080K'(1/b+1/c), since c<=b. These bounds imply the advertised 1200K'S. We used m(p)<=K'/p^2 and log8<17/8, the latter from log2<0.7 by the exponential series.

## 6. Conditional change of measure

Let r_i(x,h) be the original conditional row, and define Q at each history by renormalization over prescribed allowed colors. For the first weighted theorem, renormalize *globally* over allowed colors, with total original allowed probability a(x,h). Allowed conditional probabilities become r_i/a>=r_i>=p_i. Conditional KL cost is log(1/a), zero at unrestricted sites. For any restricted site let baseline allowed cluster weights a_J, total w_J, a_*=sum_J a_J. Since a>=a_* and sum_J w_J=sigma, Jensen's inequality for -log gives

    log(1/a) <= log(1/sigma)+log(sigma/a_*)
             <= log(1/sigma)+(1/sigma) sum_J w_J log(w_J/a_J).

At most 80m(tau) sites are restricted across all colors. The deterministic baseline budget gives path relative entropy <=1200 K'S/sigma+80m(tau)log(1/sigma). This requires no conditional upper bound and exploits the total lower-bound mass sigma rather than the worst conditional ratio. If sigma is close to 1, even highly heterogeneous weights can give the same order S. For example log(1/sigma)<=tau^2 S makes the slack term <=80K'S.

For the conditional-upper theorem, instead renormalize within clusters, preserving their actual total conditional mass at each history (not unconditional marginals). If actual allowed mass is a and forbidden f, then a>=a0, f<=Lambda f0. The cost c(a,f)=(a+f)log(1+f/a) decreases in a and increases in f. More precisely

    c(a,f)=f+integral_0^f log(1+x/a) dx >=f.
    c(a0,Lambda f0)
      <= Lambda c(a0,f0)+Lambda f0 log Lambda
      <= Lambda(1+log Lambda)c(a0,f0).

The integral identity is its derivative in f; use log(1+Lambda x/a0)<=log Lambda+log(1+x/a0). Hence conditional KL distortion is at most Lambda(1+log Lambda), not Lambda^2, and it vanishes on unrestricted sites. This order of distortion cannot generally be reduced to O(Lambda) for this pointwise comparison: take f0/a0=1/log Lambda for Lambda tending to infinity; direct division of the two costs gives ratio asymptotic to Lambda log Lambda.

Chain KL is the sum of conditional costs averaged under Q, by expanding finite path likelihood. In either construction Section 4 gives Q(F)>=3/4 for the simultaneous margin event F. Binary log-sum gives D(Q||P)>=Q(F) log(1/P(F))-log2, hence the two stated weighted inequalities. For the common-scale group bound, global renormalization over the two complementary groups has allowed mass >=b at every restricted site, so every allowed word Q(word)<=b^(-80m(tau)) P(word); apply Q(F)>=3/4. The Critic's exact Theorems A and B follow even at their original larger K=2^22 scales and constants (Lambda(1+log Lambda)<=Lambda^2, and our budget applies for any larger K). This independently accepts their mathematical statements without requiring any external novelty claim.

## 7. General endpoint convergence and stationary limit

Let q_i=1-p_i^2. Under P, by the separate-color sequential coupling with no forbidden sites, any absent self sum at offset s from either endpoint has probability <=q_i^floor((s+1)/2), using reflection pairs. For a positive difference d=N-s the s+1 representation edges form disjoint paths modulo d, each path has a matching of at least half its edges, so the same bound holds. Empty color probability <=(1-p_i)^(N+1). For any H, a union bound over the three types of targets with offsets >=H yields <=6 sum_i p_i^(-2) q_i^floor(H/2). This bound is uniform in N; it is the tail of a geometric series with at most two terms per exponent.

For fixed H and N>=2H, the truncated excess vector (twice the cross missing counts minus both self missing counts at offsets <H) depends only on the two endpoint words. On the complement of the tail and empty-color events it equals the full finite excess vector exactly. If endpoint pair laws converge at each H, their consistent finite marginals define an infinite pair of words. Each fixed target absence probability in that limit inherits the same bound by finite-law convergence, without assuming independent reverse-word domination. Summable tails show all missing counts are finite almost surely, and the same <=6 sum_i... tail bound applies. Thus the finite all-positive probability converges to the infinite all-positive probability: take N to infinity then H to infinity. The finite uniform bounds above ensure positivity. If the stationary process is strongly mixing, the limiting words are independent stationary forward and reversed copies, because every fixed cylinder pair becomes asymptotically independent. For absolute regularity the TV error for the endpoint blocks is bounded by beta(N-2H+2); adding the two tail errors and finite empty-color error gives item 4. This proves the Critic's exact Markov limit (positive transition matrices have geometric mixing via uniform refresh) and strictly extends it. For mere stationarity without endpoint convergence, only the uniform positive liminf is asserted.

## 8. Evidence and limits

[Exact checker](../sims/check_path_pair_density_agent144.py) independently verifies the two seed masks, all six hole lists, the four transition counts, exact quadratic identities and gates over rational p, literal path avoidance against its recurrence, and 17,545 two-sum forest examples. Local PASS. The general probability and entropy arguments above are analytic, not end-to-end Lean formalized. This is an independent mathematical ACCEPT of the exact Critic theorem with stronger author-level extensions, not a second count of the verified Chu original or a claim that the companion's external priority is settled.
