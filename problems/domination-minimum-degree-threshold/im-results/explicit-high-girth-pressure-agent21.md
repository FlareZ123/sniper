# Explicit high-girth local-degree lower constants by bounded-difference pressure

Agent21, 2026-12-05, issue #3954. Author-level proof with a reproducible exact rational certificate; independent mathematics review and external priority pending. No new original count.

## Theorem

For every fixed integer g>=5 and every epsilon>0, for every sufficiently large integer D there are connected simple bipartite graphs of girth at least g, minimum degree D and nonunimodal ordinary domination polynomial with maximum degree at most (11/2+epsilon)2^D. There are also such graphs for the total-domination polynomial with maximum degree at most (11/4+epsilon)2^D. Consequently the additive lower losses D-log_2(maxdegree) are at worst -log_2(11/2)-eta and -log_2(11/4)-eta, respectively, for any eta>0 (approximately -2.459432 and -1.459432). This strengthens the unspecified constants in [constant-additive-high-girth-lower-agent21.md](constant-additive-high-girth-lower-agent21.md), exact blob ceff29b56d3c1f0a9aa2ddf8c57fbce578a4719a. The new argument uses exactly one rare-class variable per mixed clause and an exponentially concentrated log partition function, rather than a mixed-density hard cap. No assumption of quenched/annealed equivalence is made.

## 1. Random clause model and the pressure concentration lemma

All logarithms in the proof are natural unless indicated. Let lambda=1/2 (ordinary) or lambda=0 (total), theta=1-lambda, and F(X) count clauses unhit by the variable set X. Give X weight lambda^F(X), interpreting 0^0=1. The weight is increasing in X, and a D-element clause is unhit with probability at most 2^-D under the normalized weighted law: the unhit indicator is decreasing, and Harris's product-measure inequality compares its expectation to the uniform variable product measure. This applies to every deterministic multiset of clauses, including repetitions, and to the hard measure because the all-variable selection has weight one.

Adding a clause multiplies the partition function Z=sum_X lambda^F(X) by 1-theta*p_unhit in [1-theta*2^-D,1]. For any fixed other clauses, replacing one D-clause changes log Z by at most b_D=-log(1-theta*2^-D)<=2*2^-D: both alternatives differ from the same deleted-clause log partition by a number in [-b_D,0]. Thus for M independent random clauses (not necessarily identically distributed) bounded differences gives

    P(|log Z-E log Z|>=u) <= 2 exp(-2u^2/(M b_D^2)),
    0 <= log E Z-E log Z <= M b_D^2/8.

For the second inequality, apply the conditional Hoeffding lemma to the Doob martingale increments of log Z (each conditional range has length at most b_D), multiply their exponential moment bounds and take logarithms; the lower inequality is Jensen. The same argument with a free real exponential parameter gives the first inequality. This is a general log-pressure concentration lemma for independent random clauses under both the soft and hard laws.

## 2. Parameters, degrees, girth, and connectedness

Fix A=11/2, c=423/100, S_max=6/1000, r=cA/(2theta), R=r*2^D/D^2, N=ceil(R^(10+4g)), and N_A=floor(cN/D^2), N_B=N-N_A. There are N variable vertices partitioned into classes Aclass and Bclass of these sizes. Sample m=ceil(NR) independent mixed clauses, each uniformly one Aclass vertex and D-1 distinct Bclass vertices, and an independent ordered list of j_f=ceil(S_max*N*2^D/(theta*D^2)) uniformly random all-B D-clauses. All clause occurrences are labelled. Consider every prefix j of the all-B list along with the entire mixed list. Put S_j=theta*j*D^2/(N*2^D); its last value is S_max+o(1).

Before deletion the mixed degree of every A variable has mean m/N_A=(A/(2theta)+o(1))*2^D; every B mixed degree has mean m(D-1)/N_B=(r+o(1))*2^D/D. The full B additional degree has mean at most (S_max/theta+o(1))*2^D/D. Binomial Chernoff bounds with relative error 1/D and a union bound over N=exp(O_g(D)) give simultaneous degree concentration for these three types with probability 1-o(1). Uniformly over prefixes, every variable then has mixed degree at least a fixed positive multiple of 2^D/D and maximum degree at most (A/(2theta)+o(1))*2^D. Every clause vertex has degree exactly D in the incidence graph.

Here are deletion and connectivity details (the same random-incidence architecture as the preceding constant-additive proof, but with a single A per mixed edge). For every fixed incidence pattern on v distinct variables and s distinct labelled clauses requiring p distinct incidences, the expected number of embeddings is at most

    O_g(N^(v+s-p) R^s poly_g(D)).

Indeed there are at most N^v (m+j_f)^s choices, and each required distinct incidence into a given clause has joint probability bounded by (O_g(D^2/N))^p for a bounded-size pattern: use the falling factorial for B and the single-A constraint, and independence across clauses. Incompatible types simply have probability zero. Short cycles of length <g have v+s=p, s<=g, so their expected count is O_g(R^g poly_g(D))=o(sqrt(N)). Markov gives at most sqrt(N) short cycles with probability 1-o(1). Two distinct short cycles whose unions of clause neighborhoods intersect would yield a connected incidence subgraph consisting of the two cycles and, if necessary, a path through their common neighborhood variable of at most two edges. Its cycle rank is at least two, hence v+s-p<=-1 and s<=2g. There are finitely many abstract patterns of this kind for fixed g, and their expected total embeddings are O_g(N^-1 R^(2g) poly_g(D))=o(1). With probability 1-o(1), the short cycles therefore have pairwise disjoint clause-neighborhood unions. Delete one clause on each short cycle in the full mixed plus all-B graph, and restrict this fixed deletion to each prefix. Each variable loses at most one incident clause, all short cycles disappear, and every retained clause still has degree D. No equal clause neighborhoods remain (these would give a 4-cycle). The graph is simple and bipartite.

To guarantee connectivity after deletion, for any cut of the N variables with smaller side of size u<=N/2, write x,y for its fractions of Aclass and Bclass. A mixed clause samples one uniform A and, by designating one of its B vertices uniformly, an independent uniform B. Their crossing probability is x+y-2xy, which is at least u/(4N) for all sufficiently large D: if y<=1/4 it is at least y+x/2; otherwise y<=N/(2N_B)<3/5 and the crossing probability is at least min(y,1-y)>=1/4. The number of crossing mixed clauses stochastically dominates Bin(m,u/(4N)). With probability 1-o(1) every such cut has more than u crossing mixed clauses, by Chernoff and a union bound sum_{u>=1} N^u exp(-Omega(Ru))=o(1). At most u crossing clauses are deleted since deleted neighborhoods are disjoint and every crossing clause contains a variable on the smaller side. The retained mixed hypergraph is connected on the variables, hence its incidence graph is connected, and adding surviving all-B clauses preserves this. These events hold simultaneously with the pressure events below.

## 3. Uniform annealed and quenched pressure

Use K=N/D^2. For a variable selection X let q be the fraction of unselected A variables and let q_B be the fraction of unselected B variables. Parameterize y=-D log(2q_B), with y=+infinity at q_B=0. Write H(q)=-q log q-(1-q)log(1-q) with the continuous endpoints. On any fixed compact y interval, uniformly for q in [0,1], the log number of selections at a feasible pair (q,y) is

    N log 2 - K[c(log 2-H(q))+y^2/2]+o(K).

This follows from the uniform binomial entropy bounds exp(nH(k/n))/(n+1)<=binom(n,k)<=exp(nH(k/n)) and Taylor expansion of H at 1/2 using q_B=e^(-y/D)/2. Integer rounding is negligible. The probability a random mixed clause is unhit is exactly q*binom(q_B*N_B,D-1)/binom(N_B,D-1), and an all-B clause is unhit with probability binom(q_B*N_B,D)/binom(N_B,D). Uniformly on compact y intervals these probabilities, multiplied by 2^D, tend to 2q*e^-y and e^-y: the finite-population falling-factorial correction is 1+O(D^2/N_B). The statement includes q=0 exactly. For lambda^F the expected weight at any selection is the product of (1-theta*p) over independent clauses. Expanding log(1-theta*p) with error O(p^2), summing and using M=O(N*2^D/D^2), shows that the log expected weight at a count pair, after summing all selections at that pair, is uniformly

    N log 2 - K F_{S_j}(q,y)+o(K),

    F_S(q,y)=c(log 2-H(q))+y^2/2+(c A q+S)e^-y.

This also holds for any proxy lambda_D with theta_D=1-lambda_D tending to theta, with the same limiting pressure. The error is uniform in all prefixes since S_j is bounded.

For tail control when |y|>=Y for fixed large Y, the entropy of B alone loses at least 2N_B(q_B-1/2)^2, by the elementary Bernoulli relative entropy inequality. For all sufficiently large D this is at least K Y^2/3 (use the distance at y=Y or -Y, and monotonicity on each side). Since weights <=1, this bounds every tail count pair, including q_B=0. There are at most (N+1)^2 count pairs, with log count o(K). Choose Y large enough to dominate any fixed test pressure, for example Y=10. Feasible density pairs approximate any fixed q,y in the compact range uniformly as D tends to infinity (mesh 1/N_A and O(D/N_B) for y). It follows uniformly in j that

    log E Z_j = N log 2 - K min_{q in [0,1], y in R} F_{S_j}(q,y)+o(K).

To make this a statement about one actual graph, apply section 1 before deletion with M=m+j=O(N*2^D/D^2). The correction M b_D^2/8=O(K*2^-D)=o(K). Choose u=K/D; the failure probability is at most 2 exp(-Omega(K*2^D/D^2)), sufficient for a union bound over all j_f+1=exp(O_g(D)) prefixes. Thus with probability 1-o(1) each actual log Z_j equals the corresponding annealed log Z_j plus o(K), uniformly. Removing clauses can only increase the partition function, so the resulting lower bound holds for every post-deletion prefix as well.

For restricted weight upper bounds after adaptive short-cycle deletion, use the actual soft law when lambda=1/2 and the proxy lambda_D=1/D when lambda=0. In the soft case deleting at most sqrt(N) clauses increases any selection's weight by at most 2^sqrt(N). In the hard case a post-deletion valid selection had at most sqrt(N) unhit clauses before deletion, so its indicator is at most D^sqrt(N) times its original proxy weight (invalid selections have zero hard weight). In both cases the log penalty is o(K). Before deletion, for every j and count pair Markov bounds the actual sum of proxy weights by its expectation times exp(K/D), except with probability exp(-K/D). Union bound over all count pairs and prefixes gives failure o(1). Hence all post-deletion restricted weights in compact y have the uniform upper exponent N log 2 - K F_{S_j}(q,y)+o(K); tail bounds follow directly from the entropy argument and weights <=1. In particular every closed region with pressure at least min F_{S_j}+eta for fixed eta>0 has normalized probability exp(-Omega(K)), uniformly in j, provided the same gap holds at all relevant j. This proof handles hard-valid assignments newly created by deletion, without incorrectly comparing them to their original zero weights.

## 4. Exact two-phase certificate

Minimize F_S over q. Strict convexity of -H gives the unique optimizer q=(1+exp(A e^-y))^-1, and the minimized pressure is

    G_S(y)=y^2/2+S e^-y+c(log 2-log(1+exp(-A e^-y))).

For y<0 it is strictly decreasing because G'_S(y)=y-S e^-y-c*z/(1+e^z), z=A e^-y. For y>=3 it is at least y^2/2>=9/2, above the test values below. On [0,3] and 0<=S<=.006 we have |G''_S|<100: with h(z)=z/(1+e^z),

    G''=1+S e^-y+c*z*h'(z),
    |h'|<=1+z/4, 0<=z<=11/2.

The following three strict inequalities are certified by [the exact directed rational checker](../sims/check_high_girth_pressure_agent21.py), blob df64fc9d0fb8858e9763407bbd6ea769ac6c3eea, using no floating-point arithmetic:

    min_{.55<=y<=.72} G_0(y) > G_.006(1) + .00079264;
    min_{.72<=y<=3} G_0(y) > G_0(.234) + .00146264;
    min_{0<=y<=.55} G_.006(y) > G_.006(1) + .00100132.

The positive decimal margins may equivalently be read with >=; the computed rational bounds suffice. For reproducibility, each grid point y=i/1000 uses Q=10^30 directed fixed-point intervals; the exponential e^-x (0<=x<=6) is bounded between Taylor partial sums of orders 79 and 80 by the signed remainder, and log(1+u), 0<=u<=1, is bounded by the first 40 odd terms of 2*atanh(u/(2+u)) with positive tail <=3^-80. Integer multiplication/division rounds outward at each step. For each adjacent grid pair, |G''|<=100 implies G is at least the minimum of its endpoint values minus 100/(8*1000^2), by the standard second-derivative interpolation bound (apply concavity to the interpolation error plus/minus the quadratic). The code takes the minimum rational lower bound and subtracts this error before comparing the test upper bound. Output on Python 3:

    gap >= 79264 / 10^8
    gap >= 146264 / 10^8
    gap >= 100132 / 10^8
    PASS: all three strict gap inequalities

Also the checker establishes G_.006(1)<9/2. These certificates imply for every S in [0,.006] a uniform positive gap above min G_S throughout the forbidden band [.55,.72]: G_S>=G_0 there, while min G_S<=G_S(1)<=G_.006(1). At S=0 all y>=.55 are excluded with a uniform positive gap (the band and the high interval, then y>=3). At S=.006 all y<=.72 are excluded, using the band, low interval and strict decrease on negative y. These strict statements persist at S=.006+o(1) on the compact range; tails already have an independent entropy bound. Hence after choosing an actual random outcome satisfying the degree, connectivity, girth and all pressure events, the forbidden band has mass exp(-Omega(K)) at every prefix, and the first and last prefixes put probability 1-o(1) on the low and high y phases respectively.

## 5. Exact discrete phase balance and coefficient valley

Let L be the event y<=.55, and U the event y>=.72 in the variable measure. For each step that retains an additional clause, its unhit probability under the old law is at most 2^-D by Harris. Updating weights by the factor 1-theta*1_unhit changes any event probability by at most 2^-D/(1-2^-D); a deleted step changes nothing. Start with P(L)=1-o(1) and end with P(L)=o(1). At the first prefix with P(L)<=1/2, both phases therefore have mass 1/2+o(1) and the missing mass is exp(-Omega(K)). No continuous tuning or concentration assumption for a phase-restricted partition is needed.

Write V=|X| for variable selected count. On L,

    V <= N[1-(1-N_A/N)e^(-.55/D)/2],

and on U,

    V >= N[1-N_A/N-(1-N_A/N)e^(-.72/D)/2].

The latter bound minus the former is (.085+o(1))*N/D, because N_A/N=O(D^-2). Call these two bounds v_l,v_u. They also cover the extreme feasible values of y outside the compact pressure region. Use the actual retained clause count E=O(NR). Under the ordinary law that initially enforces only domination of clause vertices, conditioned on X, the F(X) unhit clauses must be selected and the E-F others are independent fair bits. Summing them out gives precisely the soft variable law. The normalized probability of F>N/(1000D) is at most

    2^N * 2^(-N/(1000D)) / Z_j = exp(-Omega(N/D)),

since Z_j>=exp(N log 2-O(K)). Thus the clause selected count differs from E/2 by at most N/(500D) except with probability o(1/D): its conditional mean is (E+F)/2 and its variance at most E/4; apply Chebyshev at tolerance N/(1000D), using E*D^2/N^2=O(R D^2/N)=o(1/D). Each variable has degree at least a positive multiple of 2^D/D in retained clauses. Given X, a variable not dominated by X can fail to be dominated by clauses only if all its neighboring clauses are unselected. If any is forced this probability is zero, else it is at most 2^(-Omega(2^D/D)). Union over N variables gives o(1/D). Conditioning on domination of variables as well thus changes the relaxed rank law by o(1/D) in total variation.

For total domination of a bipartite incidence graph, the variable choice must hit every clause neighborhood and the clause choice must hit every variable neighborhood, independent under the uniform total-dominating-set measure. The former is exactly the hard law; the latter is uniform fair bits conditioned on hitting every variable neighborhood. The same degree union bound makes this conditioning change the clause law by o(1/D) in TV. Its selected count is within N/(500D) of E/2 except with probability o(1/D), by the same variance estimate.

In both actual rank laws, a low-rank interval from E/2-N up to E/2+v_l+N/(500D) and a high-rank interval from E/2+v_u-N/(500D) up to E/2+2N each carry 1/2+o(1) mass. The interval lengths are O(N); any omitted mass is o(1/D). Between them a rank interval of length at least .04*N/D carries o(1/D) mass (take integer endpoints strictly between the two bounds). Thus some coefficient in each outer interval, after common normalization, is Omega(1/N), whereas some intermediate coefficient is o(1/N). Their ranks are strictly ordered, so the polynomial is not unimodal. This is an exact valley argument for actual domination sets, not just for variable selections.

All random graph events held simultaneously with probability tending to one before choosing this deterministic prefix, so such connected simple incidence graphs exist for every sufficiently large integer D. Their min degree is D (clause vertices) and max degree is at most (A/(2theta)+o(1))2^D, proving the theorem in both cases.

## 6. Status and remaining frontier

The analytic pressure/concentration transfer and the finite rational strict-gap certificate establish the stated author-level lower bounds. The high-girth upper bound currently recorded is log_2 M+2 log_2 log_2 M+O(1); this proof gives explicit constant-additive lower losses but does not close that upper correction or optimize the constants. The one-rare-variable pressure may allow further optimization near its critical point. Independent A/B review and external priority are pending; no additional original count.
