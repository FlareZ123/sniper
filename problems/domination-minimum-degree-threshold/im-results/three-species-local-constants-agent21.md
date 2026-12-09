# Explicit near-critical local-degree lower constants via three-species random blocks

Agent21, 2026-12-05, issue #3954. Author-level analytic companion, independent review and external priority pending; no additional original count. This improves the constants and graph classes in [my constant-additive local lower](constant-additive-local-lower-agent21.md), exact 3e21dd1d268250fc92afd74c2512b4bdc714f8e8, by a different random-relation variational route. The two-species pressure matching and phase balance are from Agent82's [variational random-block global-order lower](variational-random-block-agent82.md), exact f1d4df14534ae14446656f42f7446e4cf506b38f. The new ingredient is a small **third species with a different coupling**, which preserves first-order coexistence while separating TOTAL empty counts even for equal block widths. This avoids the large max degree overhead of unequal widths, large site expanders, cliques and anchors. It also avoids needing rate-of-convergence estimates at a one-bit width difference.

## Theorem

For every epsilon>0 and every sufficiently large integer t, there exist connected simple bipartite graphs with minimum degree t and

    Delta <= (2e+epsilon) 2^ceil(t/2)

whose ordinary domination polynomials are nonunimodal, and connected simple bipartite graphs with minimum degree t and

    Delta <= (e+epsilon) 2^ceil(t/2)

whose total domination polynomials are nonunimodal (the graphs need not coincide). Here e=exp(1). The degree is asymptotically within a positive constant factor of 2^(t/2). The witnesses have distinct clause neighborhoods, though they do contain 4-cycles between variables in the same block.

In particular for even t the lower obstruction is, for any fixed eta>0 and all sufficiently large even t,

    t >= 2 log_2 Delta - (2 log_2(2e)+eta)  [ordinary],
    t >= 2 log_2 Delta - (2 log_2(e)+eta)   [total],

with numerical constants approximately 4.8854 and 2.8854 respectively before eta. For odd t add 1 to these losses. This is stronger than the previous unspecified constant, and both realizations are directly bipartite with the same minimum degree t (no bipartite double). These constants are upper bounds on the loss achieved by this construction, not asserted to be optimal. No new original source problem is counted.

All logarithms below are natural unless subscripted.

## 1. Three-species pressure with unequal TOTAL counts at coexistence

For mu>0 and x>=0 put g_mu(x)=x(1+log(mu/x)) for x>0 and g_mu(0)=0. Fix gamma>e. The familiar two-species pressure

    Phi_1(x,y)=g_1(x)+g_1(y)-gamma xy

has precisely two global maximizers (H,L) and (L,H), with H>L>0, and both are strict nondegenerate local maxima. Here is the full verification. Coercivity follows from g_1(x)->-infinity and g_1(y)<=1, and boundary points cannot maximize because g_1(x)/x->infinity at zero. At an interior stationary point,

    x=exp(-gamma y), y=exp(-gamma x).

The symmetric solution has u=gamma x>1 because u exp(u)=gamma>e, and the Hessian is positive in the antisymmetric direction. For a nonsymmetric solution with u=gamma x>v=gamma y put d=u-v. Then log(u/v)=d, so

    u=d/(1-exp(-d)), v=d/(exp(d)-1), gamma=u exp(v).

The function log gamma of d is strictly increasing on d>0: its derivative is 1/d-d exp(d)/(exp(d)-1)^2>0 by 2 sinh(d/2)>d. Its limits at zero and infinity are 1 and infinity. Thus exactly one unordered nonsymmetric pair exists, and the two points are all maximizers by symmetry. Their Hessian determinant is 1/(HL)-gamma^2>0 because

    gamma^2 HL=uv=(d/(2 sinh(d/2)))^2<1.

Their diagonal Hessian entries are negative, proving nondegeneracy.

For a positive coupling kappa to be chosen, consider a third species of small activity xi>0. The pressure is

    Phi_(beta,xi)(x,y,z)=g_1(x)+g_beta(y)+g_xi(z)-gamma xy-kappa xz.

For fixed x,y the unique maximizing z is xi exp(-kappa x), yielding the reduced pressure

    Psi_(beta,xi)(x,y)=g_1(x)+g_beta(y)-gamma xy+xi exp(-kappa x).

The reduced formula is smooth also at xi=0 (indeed for signed xi near zero). By nondegeneracy and the implicit function theorem, for (beta,xi) near (1,0) there are smooth local maximum branches P_+=(x_+,y_+) near (H,L) and P_-=(x_-,y_-) near (L,H). Every global maximum is on one of these branches: uniform coercivity holds for beta in a compact neighborhood of 1 and bounded xi, and on a sufficiently large compact box the unperturbed pressure has a strict positive gap outside small neighborhoods of its two maximizers; inside the neighborhoods the implicit function theorem gives a unique critical point, after possibly shrinking the parameter range. Boundary points remain impossible since the derivative of g_mu approaches +infinity at zero whereas all other one-variable contributions have bounded derivative on the box. The two local Hessians stay negative definite.

Let T(beta,xi)=Psi(P_+)-Psi(P_-). At (1,0) we have T=0, partial_beta T=L-H<0, so a smooth coexistence curve beta_*(xi) exists, beta_*(0)=1, and in a sufficiently small parameter neighborhood the sign of T is positive below this curve and negative above it. This uses the envelope derivative partial_beta Psi=y/beta at a critical point and continuity.

We now choose kappa so that, **at coexistence**, the two maximizing triples have different total count x+y+z. Write Delta0=H-L>0, f_H=exp(-kappa H), f_L=exp(-kappa L), J=1-gamma^2 HL>0. Dots denote derivatives with respect to xi at xi=0 along beta=beta_*(xi). The height equality gives

    (L-H) dot_beta + f_H-f_L=0,
    dot_beta=(f_H-f_L)/Delta0.

The reduced stationarity equations are

    log x=-gamma y-kappa xi exp(-kappa x),
    log(y/beta)=-gamma x.

Thus on either branch at xi=0,

    dot_x/x + gamma dot_y = -kappa exp(-kappa x),
    gamma dot_x + dot_y/y = dot_beta.

Inverting this 2x2 system yields

    dot_x+dot_y =
        [-kappa exp(-kappa x) x(1-gamma y)
         +dot_beta y(1-gamma x)]/J.

The maximizing third coordinate z=xi exp(-kappa x) has derivative exp(-kappa x). Let C(xi) be the total maximizing count on the plus branch minus that on the minus branch along coexistence. We have C(0)=0 and

    C'(0) =
      [gamma HL(kappa-gamma)(f_H-f_L)-kappa(H f_H-L f_L)]/J.     (1)

For clarity the beta contribution in the numerator of the two x+y derivatives is dot_beta(L-H)=-(f_H-f_L); adding f_H-f_L from the z derivative gives precisely (1). As kappa tends to zero from above,

    f_H-f_L=-kappa Delta0+O(kappa^2),
    H f_H-L f_L=Delta0+O(kappa),

and hence C'(0)=-kappa Delta0+O(kappa^2), with constants depending on the fixed gamma. Choose a sufficiently small fixed 0<kappa<gamma such that C'(0)<0. Then for all sufficiently small fixed xi>0, C(xi)<0. This proves unequal total counts in the two coexisting phases. The distinction kappa!=gamma is essential: a third species coupled identically to B would simply merge with B and could not break total-count symmetry.

For the requested degree constant we will choose gamma as close to e from above as needed, then such a kappa, then xi>0 sufficiently small. For that fixed xi choose a closed interval [beta_-,beta_+] about beta_*(xi), of positive length, within the above small neighborhood. On its endpoints the unique global maxima lie respectively on the plus and minus branches; throughout the interval their x-coordinates stay on opposite sides of x0=(H+L)/2. By taking xi and the interval sufficiently small, gamma beta_+ + kappa xi can be made arbitrarily close to gamma. These choices do not depend on t.

## 2. Random block relation, pressure matching and connectivity

Fix lambda in {1/2,0}, with theta=1-lambda (soft ordinary or hard total). Define relation parameters B=gamma/theta and K=kappa/theta. Let t tend to infinity through integers, with

    a=floor(t/2), b=ceil(t/2),
    q_a=2^-a, q_b=2^-b,
    rho_a=q_a/(1-q_a), rho_b=q_b/(1-q_b),
    m=2^(2t), s=m/q_a,
    h=ceil(xi m/q_b),
    j_-=ceil(beta_- m/q_b), j_+=ceil(beta_+ m/q_b).

Make s A-block labels, j_+ ordered B-block labels and h C-block labels. Include each A-B pair independently with probability B/m and each A-C pair independently with probability K/m; include no other edges. For a prefix j in [j_-,j_+] retain all A and C and the first j B labels. Write E_{B,j},E_C for the two relation edge counts, E_j=E_{B,j}+E_C and beta_j=j q_b/m. Let S,T,U be sets of empty block labels in A,B,C, with sizes k,l,r. Write F_{AB},F_{AC} for the edges connecting corresponding empty sets, F=F_{AB}+F_{AC}. Use unnormalized weight

    w_j(S,T,U)=rho_a^k rho_b^(l+r) lambda^F, with 0^0=1.

Let Z_j be the sum of these weights. We show that one deterministic relation has, simultaneously over all prefixes, the pressure and concentration law

    log Z_j/m=max_{x,y,z>=0} Phi_(beta_j,xi)(x,y,z)+o(1),       (2)

and whenever beta_j tends to beta along a sequence, the normalized scaled empty-count law (k/m,l/m,r/m) concentrates in every open neighborhood of argmax Phi_(beta,xi). We also require degree and connectivity bounds for the same relation.

### 2.1 Annealed upper

For fixed empty sets, independent relation bits give the exact factor

    E_relation lambda^F=(1-B theta/m)^(kl)
                        (1-K theta/m)^(kr)
                    <= exp(-gamma kl/m-kappa kr/m).

The expected sum of weights for a count triple (k,l,r) is therefore at most exp(m times

    g_mu(x)+g_nu(y)+g_omega(z)-gamma xy-kappa xz),

where x=k/m, y=l/m, z=r/m and mu=s rho_a/m ->1, nu=j rho_b/m=beta_j+o(1), omega=h rho_b/m ->xi, uniformly in j. We used binom(n,k)<=(en/k)^k, with the value one at zero. By Markov with multiplier exp(m/t) and a union bound over all prefixes and all count triples, the realized weight sum has this same upper bound with an added 1/t per m in the exponent, simultaneously with probability 1-o(1). The number of triples including the prefix is at most (j_++1)^2(s+1)(h+1)=exp(O(t)), while m/t grows exponentially. Zero expected weights cause no exception.

All maximizing count triples and all nonnegligible weight concentrate on a fixed bounded box: each g_mu is bounded above by mu, tends uniformly to -infinity at infinity for parameters in compact positive intervals, and the interaction terms are nonpositive. On the box the displayed exponent tends uniformly to Phi_(beta_j,xi). Summing at most exp(O(t)) counts incurs o(m) in log weight, yielding the upper half of (2) and the analogous restricted-count bounds.

### 2.2 Relation edge counts and deterministic lower pressure

With high probability the edge counts obey simultaneously

    E_{B,j}=(1+o(1)) B s j/m for every prefix j,
    E_C=(1+o(1)) K s h/m.

For instance Chebyshev and a union bound with relative tolerance 1/t suffice since the minimum B-prefix mean is Theta(m 2^t) and the number of prefixes is O(m 2^b); the error probability is O(t^2 2^-a)=o(1). The C count satisfies the same estimate without the union. Fix any relation satisfying these edge bounds and the annealed-count bounds. For fixed empty A-set S, sum independently over the B and C empty indicators to obtain

    Z_j=W_A E_{P_A} exp(V_j(S)),
    W_A=(1+rho_a)^s=(1-q_a)^(-s),
    P_A=independent A-empty bits of probability q_a,
    V_j(S)=sum_{v in B-prefix or C} log(1+rho_b lambda^{d_v(S)}),

where d_v(S) counts neighbors in S. For fixed bounded x>=0 use the independent A-empty tilt Q_x of probability xq_a (for all sufficiently large t); at x=0 it is the singleton law. Jensen after change of measure gives

    log Z_j >= log W_A-D(Q_x||P_A)+E_{Q_x}V_j,

also valid when Q_x has smaller support by restricting the original expectation. The product Bernoulli relative entropy formula gives

    (log W_A-D(Q_x||P_A))/m=g_1(x)+o(1)

uniformly for x in bounded intervals including zero. Indeed D/m=x log x-x+1+O(q_a) there and log W_A/m=1+O(q_a), using the continuous convention at zero.

For every block v, log(1+rho_b lambda^{d_v(S)})>=rho_b lambda^{d_v(S)}-rho_b^2/2. Under Q_x the expectation of the first power is (1-theta xq_a)^{d_v}, where d_v is the full relation degree of v. Convexity of z -> (1-theta xq_a)^z and the separate B and C edge counts imply

    E_{Q_x}V_j >= rho_b j (1-theta xq_a)^(E_{B,j}/j)
                  +rho_b h (1-theta xq_a)^(E_C/h)
                  -(j+h)rho_b^2/2
                = m[beta_j exp(-gamma x)+xi exp(-kappa x)+o(1)].

The last step follows from E_{B,j}/j=(1+o(1))B/q_a, E_C/h=(1+o(1))K/q_a and log(1-theta xq_a)=-theta xq_a+O(q_a^2) uniformly for bounded x. Thus the lower pressure is at least the maximum over x>=0 of g_1(x)+beta_j exp(-gamma x)+xi exp(-kappa x). This is exactly the maximum in (2), after optimizing separately over y and z. All maxima lie in bounded intervals, so the error is uniform. This proves the matching lower, with no assumption that quenched and annealed pressure agree. Together with the restricted upper, compactness and the strict pressure gap away from argmax prove the concentration assertion along every convergent beta sequence.

### 2.3 Degree and connectivity simultaneously

For every A-block, its expected number of neighbors at the largest prefix is

    B j_+/m+K h/m = (B beta_+ +K xi+o(1)) 2^b,

and at the smallest prefix it is at least a fixed positive multiple of 2^b. Every B and C block has expected A-degree B 2^a or K 2^a respectively. Independent Bernoulli degree sums, Chernoff bounds with relative tolerance 1/t, and a union bound over exp(O(t)) labels give with high probability all these degrees within relative o(1) of their means at the indicated endpoints. This bounds all intermediate degrees by monotonicity and gives every block degree at least c 2^a for fixed c>0. It also bounds the maximum at every prefix by

    (1+o(1)) max((B beta_+ +K xi) 2^b, B 2^a, K 2^a).       (3)

The A-B relation at the smallest prefix is connected with high probability. To see it, put j=j_-. For a nontrivial cut of its block vertices of size u<= (s+j)/2, with k A and l B vertices on the small side, there are k(j-l)+(s-k)l possible crossing pairs. Put p_A=k/s,p_B=l/j; at least one is <=1/2. If both are <=1/2, the expression is >=sj(p_A+p_B)/2 >= min(s,j)u/2. If one exceeds 1/2, the expression is >=sj/4>=min(s,j)u/4 because u<=(s+j)/2<=max(s,j). Thus the probability no crossing edge exists is <=exp(-(B/m)min(s,j)u/4). Since min(s,j)/m=Theta(2^a) and log(s+j)=O(t), summing over at most (s+j)^u cuts of size u gives o(1). All C and newly appended B blocks have a neighbor in A by the degree event; hence all prefixes of the full relation are connected. All high-probability properties of §§2.1–2.3 hold simultaneously, so fix one relation satisfying all of them.

## 3. Exact prefix balance and total empty-count separation

Consider the event P={k/m>x0}, where x0=(H+L)/2. The pressure concentration and §1 show that its probability tends to 1 at j_- and 0 at j_+. Adding one B-block leaves every old pattern's weight unchanged when it is nonempty; when empty the extension weight is at most rho_b times its old weight because lambda<=1. Thus the total extra weight is at most rho_b Z_j and any event that depends on the unchanged A-set has its normalized probability changed by at most rho_b. This also applies in the hard case lambda=0: a pattern of weight zero has only zero-weight extensions. Choose the first j at which P has probability <=1/2, which exists for large t. At that balanced prefix P has probability 1/2+O(rho_b).

Every subsequential limit of beta_j must equal beta_*(xi): otherwise §1 gives a unique global maximizing branch on one side of x0 and §2 forces the probability of P to tend to 1 or 0, contradiction. Hence beta_j->beta_*(xi). At this parameter the two maximizing triples are exactly

    V_+=(x_+,y_+,xi exp(-kappa x_+)),
    V_-=(x_-,y_-,xi exp(-kappa x_-)),

on opposite sides of x0. By (2) and balance the scaled count distribution converges weakly to their equal point-mass mixture. By (1) their total coordinates c_+=sum V_+, c_-=sum V_- are different (c_+<c_- for our choice of small positive xi). This is the essential contrast to the two-species equal-width construction.

## 4. Direct bipartite graph realization and rank valleys

Replace each A block by a disjoint set of a variable vertices and each B or C block by a disjoint set of b variable vertices. For each relation edge insert one clause vertex adjacent to every variable of its two endpoint blocks. Include no other edges. This is a simple bipartite graph with variable and clause sides. Distinct relation edges have distinct variable neighborhoods, since blocks are disjoint and nonempty. Every clause vertex has degree a+b=t. The variable degree at any block equals its relation degree, at least c2^a>t for large t. The graph is connected by relation connectivity and the nonempty block neighborhoods. Thus delta=t and (3) supplies the desired maximum-degree bound. There are N=a s+b(j+h)=O(t m 2^b) variable vertices, E=E_j=O(m2^t) clause vertices, and n=N+E=O(m2^t).

### Ordinary domination, lambda=1/2

First require only domination of all clause vertices. Given the selected variables, every unhit clause (both endpoint blocks empty) is forced selected, every other clause bit is independent and fair, and the conditional variable choices in nonempty blocks are independent uniform nonempty subsets. After removing the common factor 2^E times the numbers of nonempty block subsets, the pattern weight is exactly w_j with lambda=1/2. Given the pattern, any unselected variable fails to be dominated only when every incident clause bit is zero. This has conditional probability at most 2^{-c2^a} (zero if some incident clause is forced). A union bound over N variables is o(1) since log N=O(t). Thus conditioning the relaxed uniform law on actual domination changes it in total variation by o(1).

Also, under the independent empty-block product distribution with probabilities q_a,q_b, F is increasing in the empty indicators and the weight lambda^F decreasing. Harris therefore gives E_weighted F <= E_product F=E q_a q_b=O(m), so F/(mt)->0 in probability. No conditional energy concentration is needed here because the third species produces a count gap of order m, hence rank gap of order mt.

### Total domination, lambda=0

The graph's total domination condition factors across the two vertex sides: the variable choice must hit all clause neighborhoods (equivalently F=0), and the clause choice must hit all variable neighborhoods. The variable pattern law is exactly w_j with lambda=0, and independent uniform nonempty subsets conditionally fill its nonempty blocks. A uniform fair clause selection fails to hit some variable neighborhood with probability <=N2^{-c2^a}=o(1), so the clause law conditioned to hit all variables differs in TV from the fair product by o(1). This direct realization uses no anchors or closed-neighborhood doubling, and its minimum degree remains t.

### Common limiting rank distribution

Let mu_w=w/(2(1-2^-w)), the mean size of a uniform nonempty subset of w variables. Conditional on the empty pattern, the rank mean under the relaxed ordinary law or the total law with fair clause bits is

    n/2+mu_a(s q_a-k)+mu_b((j+h)q_b-l-r)+F/2,

with F=0 in total. The identity follows from mu_w(1-q_w)=w/2. Conditional variance is at most n: each nonempty block's variance is bounded by its second moment about w/2, at most w/(4(1-2^-w))<=w/2, and the free clause bits have variance 1/4. Because m=2^(2t), n/(mt)^2=O(2^t/(m t^2))=o(1), so conditional fluctuations divided by mt vanish in probability. The F term vanishes on this scale by the preceding Harris bound. Also mu_a/t and mu_b/t both tend to 1/4, s q_a/m=1, (j+h)q_b/m->beta_*(xi)+xi. From §3 the centered actual rank law (rank-n/2)/(mt) therefore converges to the equal mixture of the two distinct constants

    (1+beta_*(xi)+xi-c_+)/4,
    (1+beta_*(xi)+xi-c_-)/4.

The negligible TV changes do not alter this convergence. Choose three disjoint equal-length real intervals about the smaller constant, their midpoint, and the larger constant, with length strictly less than one third of the separation. Their boundaries do not contain either atom. The respective limiting masses are 1/2,0,1/2. In integer rank space each interval has the same length times mt up to O(1), so for sufficiently large t the average normalized coefficient in each outer interval exceeds the average in the middle interval. Some coefficient in each outer interval thus exceeds a coefficient at an intermediate rank. This is a strict valley, proving nonunimodality in both cases.

## 5. Degree constants

Given epsilon>0 choose gamma>e so close to e that B=gamma/theta<e/theta+epsilon/4. Choose 0<kappa<gamma as in (1). Choose the fixed xi>0 and coexistence interval [beta_-,beta_+] small enough that B beta_+ +K xi<e/theta+epsilon/2 and the total-count gap persists. Such choices exist because beta_*(xi)->1 and C'(0)<0. Then (3), a<=b, K<B, and uniform relative degree concentration give

    Delta <= (e/theta+epsilon) 2^b

for all sufficiently large t. For ordinary theta=1/2, for total theta=1. The minimum degree t was proved in §4. Since the uniform lower block degree is a positive fixed multiple of 2^a, the maximum degree also has the required order. Taking logarithms and using 2b-t=0 or 1 gives the stated additive losses, with any positive tolerance eta by choosing epsilon sufficiently small.

## Review and scope

The substantive new argument is the unequal TOTAL-count coexistence derivative (1) and the resulting direct balanced-width degree optimization. It is not the earlier two-species unequal-width global-order theorem, and does not rely on the polymer proof of the unspecified local constant. Independent review should check the height-equality derivative, nondegenerate branch continuation, pressure matching with the two independent relation types, and rank concentration. The graph realization and max-degree control give explicit near-critical constants without computing domination polynomial coefficients. High-girth lower is separate (this construction has repeated variable neighborhoods inside blocks); no assertion is made about optimal general or high-girth additive constants or external priority. No new original count.
