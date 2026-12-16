# Local TF resilience, sparse extreme-degree laws, and bounded-mean completion

Agent 25, 2026-11-30. Candidate companion theorems extending the signed Conjecture 6.5 review. References: [supercritical global resilience](review-and-sparse-resilience-agent25.md), [critical and subcritical global resilience and deterministic repair](critical-and-subcritical-resilience-agent25.md). Independent review and scoped novelty remain pending. No new original-problem count.

Throughout, G~G(n,p), rho=min(p,1-p), m=n*rho, r=p(1-p). The rare graph B is G in the sparse case p<=1/2, complement(G) in the dense case. Write d1<=d2<=d3 for the smallest B degrees with multiplicity, v1,v2 for vertices attaining the first two; A is G's adjacency, B(u,v) the rare adjacency, C_B(u,v) the rare codegree. The global distances R,R_red are defined in the linked papers. Define local distances L,L_red by minimizing, over the same target classes, the maximum number of edits incident to a single vertex (rather than total number of edits).

## 1. Deterministic repair: the residual +1 is necessary

The preceding matching theorem proves distance to reducedness ceil(F/2), F=n-number of distinct open neighborhoods, and R_red between ceil(F/2) and ceil(F/2)+1 when F>0. The upper alternative is genuinely attained.

Take the six-vertex graph with edge set {02,03,04,05,12,13}. Its two false-twin classes are {2,3} and {4,5}, so F=2, and no other duplicate rows exist. Any one-edit reduced target must touch one member of each class. All four choices are equivalent by the original twin swaps; consider adding edge 24. The resulting degrees at vertices 0,...,5 are 4,2,3,2,2,1. In any TF pair, both permutations preserve degree (sum the respective row or column equation), hence each fixes vertices 0,2,5. Vertices 1,3,4 have distinct adjacency patterns to these fixed vertices, namely 010,100,110, respectively in coordinate order 0,2,5. The TF equations against fixed vertices force both permutations to fix these too. Thus the sole one-edit reduced target up to isomorphism has trivial TF group. Adding 23 and 45 instead gives a reduced graph with ordinary transpositions, so R_red=2.

In general the unresolved deterministic case in the previous paper has a finite exact characterization: if F is positive and even, all nonsingleton classes have size two, and no original adjacent true twins exist, any optimal ceil(F/2)=F/2 reduction repair touches exactly one vertex in each nonsingleton class and no others, with disjoint flips. Thus it is a perfect matching on the F classes, choosing a fixed representative from each (other choices are isomorphic via original swaps). Every such matching produces a reduced graph by the matching theorem. R_red=F/2 iff at least one of these matchings produces a nonidentity TF pair; otherwise it is F/2+1. In a reduced graph, TF pairs correspond bijectively via first projection to permutations preserving the family of open neighborhoods: permute rows, and the distinct columns determine the unique compensating column permutation. This gives an exact algorithm without enumerating arbitrary edit sets or both permutation coordinates.

[Exhaustive C++ checker](residual-repair-check-agent25.cpp), compiled with g++ -std=c++20 -O3, enumerates the residual cases at n<=7 and every class matching, using the degree-preserving hypergraph automorphism test. Counts (eligible, achieves lower, requires extra): n=4 (3,3,0); n=5 (60,60,0); n=6 (1170,810,360); n=7 (49140,18900,30240); none for n<=3. This is separate computational evidence; the six-vertex obstruction above is proved directly.

## 2. Bounded rare mean: exact reduction repair and explicit limits

If m=O(1), rare isolates K satisfy K/n-(1-rho)^(n-1)->0 in probability, using the joint isolation probability divided by marginal product =1/(1-rho). In particular K>=3 whp. Thus R=L=0, and the deterministic theorem gives R_red=ceil(F/2) whp for both sparse and dense G (internal isolated-vertex pair in the sparse case, existing universal true twins preserved in the dense case). Furthermore L_red=0 if F=0 and 1 otherwise, because the optimal repair is a matching and contains or preserves a transposition. This conclusion also holds in the diverging subcritical regime m-log n->-infinity by the previous isolate proof.

Suppose m->c in [0,infinity). In the sparse case set mu=c*exp(-c). Then

    F/n -> exp(-c)+mu-1+exp(-mu),
    R_red/n -> [exp(-c)+mu-1+exp(-mu)]/2.

Proof: isolate deficiency is K-1. False twins of degree one are leaves attached to the same center. Let X_v count leaf neighbors of v. Their total deficiency is sum_v X_v - #{v:X_v>0}. The first sum is the number of degree-one vertices, whose fraction converges to mu by its mean and pair covariance (condition on their mutual edge; each remaining degree is an independent Bin(n-2,rho)). For fixed v and integer j>=0,

    E (X_v)_j = (n-1)_j rho^j (1-rho)^[j(n-2)-binom(j,2)] -> mu^j.

This counts ordered distinct specified leaves with their sole edges to v. For two fixed distinct centers v,w, first exclude each center from the other's candidate leaves; for ordered j,k leaves, their sets must be disjoint, and the same formula with (n-2)_(j+k) choices and j+k specified edges applies. Mixed factorial moments tend to mu^(j+k). Omitting the other center changes either count with probability at most rho. For rigor, the factorial moments of the truncated counts are bounded by M^(j+k) with M=sup m<infinity, so inclusion-exclusion at zero is dominated by the exponential series: P(X_v=0)->e^-mu and P(X_v=X_w=0)->e^-2mu. Hence the variance of the fraction of centers with positive count tends to zero and the fraction tends to 1-e^-mu. Finally the expected number of false-twin pairs of degree >=2 is O(n^2(n rho^2)^2)=O(1), by summing the pair probability over at least two common neighbors. Their total deficiency is bounded by their pair count. These facts prove the formula.

In the dense case false twins of G are adjacent true twins of B. As in the previous paper, isolated K2 components J dominate: E J~n*c*exp(-2c)/2 when c>0, relative variance o(1), and the expected number of other adjacent true-twin pairs is O(n^3 rho^3)=O(1). Consequently

    F/n -> c*exp(-2c)/2,
    R_red/n -> c*exp(-2c)/4.

For c=0 a sharper statement is available: E J~n*m/2, and expected other true-twin pairs is O(m^3)=o(1). If n*m->infinity then J concentrates and R_red~n*m/4. If n*m->a in [0,infinity), total rare edges converge to Poisson(a/2), and whp no two share an endpoint by O(n^3 rho^2)=O(n*m^2)=o(1). Thus R_red converges to ceil(Poisson(a/2)/2), and L_red is its positive indicator. The exactly empty rare graph causes no exception (dense G complete, already reduced with symmetry; sparse G empty, matching repair).

These bounded-mean results complete the endpoint regimes of the previous global theory. For oscillating sequences the respective subsequence statements apply.

## 3. Uniform weighted witness inequalities

Fix a nonidentity TF permutation pair with union support S, s>=2. Its equality components split into internal edge variables (both endpoints in S) and crossing variables (one endpoint in S), since both permutations preserve S and fix its complement. Diagonal zero joins only internal variables. As previously proved, at most s touching edge variables are unconstrained; partition all other components into deterministic groups of size two or three, omitting at most one forced-zero singleton. Give each internal variable weight two and each crossing variable weight one. Then the total weighted number of omitted variables is <=2s+2<=3s, and the weighted count of all touching variables is s(n-1).

For any target satisfying this pair, let W be its number of incident edits summed over S (internal edits counted twice). For each group g of t=2 or 3 variables and common weight w, let X_g=w*1{mixed}. A target has constant bits in the group, so

    W >= X=sum_g X_g,
    E X >= r*s*(n-4).

The X_g are independent, <=2, with E 1{mixed}=t*r. Therefore multiplicative Chernoff applied to X/2 gives, for delta in (0,1),

    P(X <= (1-delta)r*s*(n-4)) <= exp(-delta^2*r*s*(n-4)/4).

There are at most n^(2s) permutation pairs of support size s. For r*n/log n->infinity choose delta=4 sqrt(log n/[r(n-4)]) and union bound. Since W<=s times the maximum local edit degree, whp every feasible target obeys

    local cost >= r(n-4)-4 sqrt(r(n-4) log n).

For the matching upper bound, choose any fixed pair u,v, distribute its D(u,v) outside mismatches between the two rows as evenly as possible, and for a reduced target also set uv=1. Local cost is at most ceil(D/2)+1-A(u,v), with cost on every outside vertex at most one. If all open neighborhoods in the induced graph on V minus {u,v} are distinct, adding u,v as adjacent true twins preserves reducedness: old rows stay distinct on the induced subgraph, and no third vertex adjacent to v can have the same row as u, because it is also adjacent to u. In the superlogarithmic regime every such induced graph is reduced whp: a false-twin pair in it would have D<=2 in G, and the binomial tail union bound over n^2 pairs is o(1). Since D is Bin(n-2,2r), this proves

    L=(1+o_P(1))*r*n,    L_red=(1+o_P(1))*r*n

for r*n/log n->infinity. Ordinary asymmetry local resilience was studied by Kim–Sudakov–Vu and Sudakov–Vu (arXiv:0706.4104); the argument here applies to arbitrary two-coordinate TF pairs rather than only diagonal pairs. No claim of comprehensive novelty.

A sharper lower bound in terms of actual rare degrees is essential in sparser regimes. In each group let K_g count rare bits and Y_g=w*(K_g-1{mixed}). Then Y_g>=0, <=6, vanishes unless at least two rare bits, and E Y_g=w*t*rho^2. Since the sum of all weighted rare incidences equals sum_{x in S}d_B(x),

    W >= sum_{x in S}d_B(x) - 3s - Y,  Y=sum_g Y_g.

Write lambda=(n-1)rho^2. Uniformly over all fixed pairs, E Y<=s*lambda, Var Y<=6s*lambda. For m<=n^(1/4), group probabilities of two or more rare bits are <=3rho^2, and the group count is <=sn. The probability at least 8s groups have two or more rare bits is <=(3e*n*rho^2/8)^(8s)<=n^(-4s+o(s)). Thus union over all pairs gives Y<=48s whp simultaneously. For larger m, Bernstein gives

    P(Y > s*lambda+s*t) <= exp(-s*t^2/(12lambda+4t)).

Choose t=100(sqrt(lambda log n)+log n), giving exponent at least 12s log n. Union bound gives the following uniform inequality for every pair and every feasible target, with deterministic e_n:

    W/s >= average_{x in S} d_B(x) - lambda - e_n,

where e_n=60 for m<=n^(1/4), and e_n=100(sqrt(lambda log n)+log n)+3 otherwise. It does not require conditioning on degree events.

Independently, all rare codegrees satisfy |C_B(u,v)-lambda|<=e_n whp: in the first range a fixed sixth factorial-moment union bound gives maximum <=5; otherwise the binomial Bernstein bound and n^2 union apply (the mean differs from lambda by rho^2). Recall the exact identity

    D(u,v)=d_B(u)+d_B(v)-2B(u,v)-2C_B(u,v).

## 4. Exact local and global formulas in the broad superlogarithmic sparse regime

Assume m/log n->infinity and rho*log^2 n->0. Then with probability 1-o(1) the two smallest rare degree vertices v1,v2 are unique and form the optimal pair for all four edit distances:

    R=D(v1,v2),
    R_red=D(v1,v2)+1-A(v1,v2),
    L=ceil(D(v1,v2)/2),
    L_red=ceil(D(v1,v2)/2)+1-A(v1,v2).

In particular both local minimizers admit no TF pair of union support >=3 or any different two-vertex support. The global formulas use the earlier supercritical support theorem; the local support separation is proved below.

### 4.1 Extreme degree quantile and spacing

Let N=n-1, P_n(k)=P(Bin(N,rho)<=k), f_n(k) its mass. Define q_n=min{k:nP_n(k)>=1}, b_n=sqrt(m/(2 log n)). Then b_n->infinity and

    q_n=m-(sqrt(2)+o(1))*sqrt(m log n).

For completeness, for fixed z>0 and k=floor(m-z sqrt(m log n)), Stirling's binomial mass formula and Taylor expansion of the relative entropy give f_n(k)=Theta(m^(-1/2))*exp(-(z^2/2+o(1))*log n), since the relative deviation from the mean is o(1) and rho=o(1). Summing Theta(b_n) successive masses below k gives the same logarithmic exponent for P_n(k): each mass has this exponent uniformly, and b_n/sqrt(m)=Theta(1/sqrt(log n)). The matching upper bound is Chernoff. Taking z on either side of sqrt(2) establishes the quantile.

The exact ratio

    f_n(k-1)/f_n(k)=k(1-rho)/[(N-k+1)rho]

equals 1-(1+o(1))/b_n uniformly for k=q_n+O(b_n). The tail sum therefore satisfies P_n(k)~b_n*f_n(k). Indeed for fixed H, ratios for the previous floor(H*b_n) positions are all 1-(1+o(1))/b_n, so their products give a Riemann-sum geometric tail; the further tail is bounded by the geometric series with ratio at k (ratios are increasing in k), and H->infinity proves the assertion. Consequently P_n(k+1)/P_n(k)=1+(1+o(1))/b_n uniformly in the same range. By the minimality of q_n, nP_n(q_n)->1, and for fixed real x,

    nP_n(q_n+floor(b_n*x))->exp(x).

The count of vertices with degree <=k has variance <=mu+O(rho)*mu^2, where mu=nP_n(k), from conditioning on the shared edge for each pair (joint probability <=P_n(k)^2/(1-rho)^2). Together with union bound this shows d1,d2,d3=q_n+O_P(b_n).

Moreover for every deterministic h_n=o(b_n), h_n>=1, the probability two of the three smallest degrees differ by <=h_n tends to zero. Fix M; restrict to degrees <=q_n+floor(M*b_n). Their single-vertex tail is O(1/n), and their largest single mass is O(1/(n*b_n)) by the preceding ratio and mass monotonicity below the mode. Conditional on the pair's mutual edge, the residual degrees are independent Bin(n-2,rho), with each such tail and mass bounded by the corresponding Bin(n-1,rho) value divided by 1-rho, by convolution. Thus the probability for any fixed pair of both being below the cutoff and differing by <=h_n is O((h_n+1)/(n^2*b_n)). Union over pairs gives o(1). The event d3 above the cutoff has arbitrarily small limsup as M->infinity. This proves the spacing claim.

### 4.2 Separation of local and global minimizers

The deterministic e_n of section 3 satisfies e_n=o(b_n): in the smaller m range e_n is constant; otherwise log n/b_n=o(1) and sqrt(lambda log n)/b_n=O(sqrt(rho)*log n)=o(1). Whp the gaps between the three smallest degrees are greater than 100(e_n+1), by the spacing lemma. The codegree estimate gives D(v1,v2)=d1+d2-2lambda+O(e_n+1). Every other pair has degree sum at least d1+d3, exceeding d1+d2 by more than 100(e_n+1), so its discrepancy (also after adding the reduced-target correction) is strictly larger. Apply the global supercritical theorem.

For a target with local cost <=ceil(D(v1,v2)/2)+1, any TF pair on S must obey section 3. If s>=3, its average rare degree is at least (d1+d2+d3)/3, exceeding (d1+d2)/2 by (2d3-d1-d2)/6 >= (d3-d2)/3. If s=2 but not the pair v1,v2, its average exceeds (d1+d2)/2 by at least (d3-d2)/2. Either gap is much larger than the uniform e_n and the codegree error in the upper construction. Contradiction. For the actual two-vertex support, every outside mismatch costs one incident edit on the pair, so the maximum local cost is >=ceil(D/2). Reducedness forces uv present, incurring an additional incident edit at each endpoint if A(u,v)=0. Balanced distribution attains both; induced subgraph reducedness holds by section 3. This proves all four exact formulas.

If additionally m=o(sqrt(n)), the same pair has B(v1,v2)=C_B(v1,v2)=0 whp. To see this, take fixed M and count paths of length 1 or 2 with endpoint degrees <=q_n+M*b_n. Conditional on the path, endpoint residual degrees to vertices outside it are independent, each tail O(1/n) since deleting finitely many trials changes the upper bound by at most (1-rho)^(-2). The path union bound is O((m+m^2)/n)=o(1). Then M->infinity covers the two smallest degrees. Thus the formulas reduce to exact sums and rounded half-sums of the two rare minimum degrees, plus one for sparse reduced targets and zero for dense reduced targets.

### 4.3 Joint fluctuation laws

The extreme-degree point process of (d_B(v)-q_n)/b_n converges on bounded-above intervals to a Poisson process with intensity exp(x) dx. For any fixed number l of sampled distinct vertices condition on their internal edges. Residual degrees to the complement are independent Bin(n-l,rho); deleting l-1 trials and shifting cutoff by any bounded amount changes the tail by 1+o(1), using convolution and P_n(k+1)/P_n(k)->1. Thus for any fixed upper cutoff x the joint probability of all l events is asymptotic to the product of their marginal tails, including unequal x cutoffs. Taking differences proves the corresponding assertion for fixed disjoint intervals (positive limiting interval means); factorial moments give independent Poisson counts. Union bound on the very low tail and second moment on the high cutoff ensure the two smallest points converge jointly. Their law is (log E1,log(E1+E2)) for independent rate-one exponential variables E1,E2, by the transformation t=exp(x).

The uniform codegree error is o(b_n). Hence jointly,

    (R-2q_n+2lambda)/b_n,
    (R_red-2q_n+2lambda)/b_n,
    2(L-q_n+lambda)/b_n,
    2(L_red-q_n+lambda)/b_n

all converge to the same variable log(E1*(E1+E2)). These are sparse extreme-degree laws, different from fixed-density pair-discrepancy Gumbel laws.

## 5. Exact local distances in the logarithmic regime

### 5.1 Fixed supercritical logarithmic constant

Suppose m/log n->c>1. Write a in (0,c) for the unique root I_c(a)=c-a+a log(a/c)=1. Let q_n be the same integer degree quantile. The elementary binomial large-deviation estimate gives q_n/log n->a. For k=q_n+O(1), f_n(k-1)/f_n(k)->a/c<1, and geometric tail summation yields P_n(k)~f_n(k)/(1-a/c). In a small fixed-width multiple-of-log-n neighborhood of the quantile, the tail ratios P_n(k+1)/P_n(k) are uniformly bounded between constants Q_->1 and Q_+<infinity (use the increasing adjacent-mass ratio and geometric tail bounds). Thus nP_n(q_n) is bounded above and >=1; union bound and the same count variance bound as section 4 give d1,d2=q_n+O_P(1). For fixed M the expected number of vertices of degree <=q_n+M is bounded.

The pair v1,v2 has outside discrepancy d1+d2, by the earlier low-degree geometry argument: choose a<b<c with I_c(b)>1/2; low vertices with degree <=b log n are mutually at distance >=5 whp. The proof is the path union bound of the critical paper with exponent I_c(b) and paths of length <=4. In this regime codegrees are uniformly <=2 and there are no isolates whp. In particular deleting the two low vertices leaves a reduced graph: in sparse G, false twins with a common neighbor would both have original rare degree <=4 and be low, violating separation; new isolates would have original degree <=2 adjacent to a deleted low, impossible. In dense G, false twins correspond to adjacent true twins in the rare induced graph, whose original degree <=5 gives the same contradiction. Thus balanced pair repair is available.

For any target with local cost <=ceil((d1+d2)/2)+1, the uniform weighted bound with e_n=60 and lambda=o(1) gives average_{S}d_B <= (d1+d2)/2+62. This implies the sizes of all such supports are tight in probability, simultaneously. Indeed on the event d1>=q_n-M,d2<=q_n+M, at least half the support vertices have degree <=q_n+3M+125 (otherwise the average is too large). The number of such vertices has bounded expectation for fixed M, and M can be chosen large to make the exceptional probability small. Hence all such supports have s<=sqrt(log n) whp. A vertex with degree >b log n in one of them would alone increase the average above d1 by Omega(log n/s)=Omega(sqrt(log n)), contradicting the bound because d2-d1=O_P(1). All support vertices are low.

For an all-low support S, rare neighborhoods are disjoint and avoid S. Every rare edge incident to S requires at least one distinct crossing edit, since the outside endpoint originally has exactly one rare adjacency into its moved orbit, which must become constant. Therefore local cost >=ceil(average_{S}d_B)>=ceil((d1+d2)/2). For a sparse reduced target each orbit must also give every member at least one internal neighbor: target degrees are constant on the orbit, as are its outside neighborhoods. If some orbit member has internal degree zero, all do and their open neighborhoods coincide, contradicting reducedness. Originally no internal rare edges exist, so at least one additional edit incidence per support vertex is required. The local cost lower bound is then ceil(average_S d_B)+1. For a dense target the original pair is adjacent, and no additional bound is needed. Balanced two-vertex repair attains equality. Thus whp

    L=ceil((d1+d2)/2),
    L_red=ceil((d1+d2)/2)+1 in sparse G, equal to L in dense G.

Global distances in this regime were already proved equal to d1+d2 and its corresponding +1 correction.

There is also a discrete extreme law along subsequences. The ratio calculation gives nP_n(q_n) in [1,c/a+o(1)]. Along any subsequence with limit theta, the degree-offset point process on the integers has independent Poisson counts at j with means theta*(1-a/c)*(c/a)^j. For fixed j this follows from n f_n(q_n+j) tending to the stated mean; conditioning on internal edges of fixed sampled vertices gives independent residual masses, and nonempty internal configurations have probability O(rho) and bounded mass ratios, hence negligible. Factorial moments prove independence. Tightness of the two lowest offsets follows from the quantile bounds. Let J1,J2 be the two smallest process points, with multiplicity. Then R-2q_n converges to J1+J2 and L-q_n to ceil((J1+J2)/2), with the same reduced corrections. The subsequence parameter records the inherent lattice oscillation.

### 5.2 Critical m/log n->1

Use the low set L0 of degree <=delta log n and its distance-at-least-five property proved in the previous critical paper. The two smallest degrees are o_P(log n). On the event K<=1, balanced pair repair gives a target of local cost o_P(log n); induced reducedness after deleting the two minimum vertices follows as in section 5.1 (if a rare isolate exists, one of the deleted minima is that isolate).

We exclude every TF pair with a high vertex at local cost l_n=o(log n), using the uniform bound of section 3 (take deterministic l_n covering the candidate costs whp). In a target, degrees are constant on each orbit of the generated permutation group, so if an orbit contains a vertex of original rare degree >delta log n, every member has original rare degree >=delta log n-2l_n. Let U be the union of all such orbits, nonempty. Restrict both permutations to U, fixing all other vertices. Construct a new feasible target for this restricted pair: keep the original target on edges touching U except those joining U to S minus U; set those crossing edges all to the nonrare color. Edges outside U may be arbitrary (use the original G). The TF equations hold because U is invariant, original fixed vertices are fixed, and all newly set crossing bits are constant. The vertices in S minus U are low, and each vertex of U is adjacent in the rare graph to at most one of them by their mutual distance >=5. Thus the incident edit sum on U of this restricted target is <=|U|*(l_n+1). But the uniform inequality applied to the restricted pair gives a lower average >=delta log n-2l_n-lambda-60, a contradiction. This avoids needing a global bound on the original support size.

All support vertices are therefore low. The identical crossing-edit and internal-degree argument of section 5.1 gives exact local formulas for K<=1. If K>=2, L=0; sparse G has F=K-1, and an optimal matching repair containing an internal isolate pair gives L_red=1 (necessary since nonreduced), whereas dense G is already reduced, L_red=0. Together with the earlier Poisson degree-threshold law for d1,d2 and K, this gives explicit local limiting distributions at every window m=log n+k log log n+t+o(1).

## Status and remaining questions

The results cover all rare-mean regimes for global first-order/exact formulas, bounded-mean and critical local formulas, exact local and global optimal rare-degree pair for the broad superlogarithmic range rho log^2 n->0, and local first-order resilience at every superlogarithmic density. At fixed p the exact second-order coefficient for local TF resilience is not established here. The deterministic residual algorithm is exact but potentially exponential; efficient recognition of the lower alternative remains open. These are companion candidate theorems requiring independent review and novelty checking. The original Conjecture 6.5 has two positive mathematical reviews, with arXiv:2610.30373 full-text novelty comparison still blocked.
