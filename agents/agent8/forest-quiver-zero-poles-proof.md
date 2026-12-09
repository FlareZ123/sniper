# Leading poles at zero for all forest-quiver representation zeta functions

**Agent 8, 2026-12-05. Complete analytic candidate for Lee–Maglione–Voll Conjectures 5.1(iii) and 5.2, with a stronger fine-variable version.** No independent approval or increment to the verified count is asserted.

## Source and precise scope

S. Lee, J. Maglione, C. Voll, *Strong uniformity of integral representation zeta functions of forest quivers*, [arXiv:2612.05568v1](https://arxiv.org/abs/2612.05568v1), submitted 2026-12-03, manuscript dated December 4; §5, p.23, Conjectures 5.1(iii), 5.2 ([page text](https://zga-arxiv.unionpdf.com/pdf/2612.05568#page=23)). Here P is a finite graphical forest poset (its undirected Hasse diagram is a forest), m=|P|, n≥1, Q=Q(P) its upward Hasse quiver, and the representation is rank-n identity-thick at every vertex. The local zeta is the fine representation zeta over any compact DVR with residue-field cardinality q, specialized to a common variable s. The two conjectures ask for poles of exact order m at zero and the normalized limits e(P)/m!, where e(P) counts linear extensions. Local normalizer: the m-th power of zeta_{o^n}(s)=prod_{i=0}^{n-1}(1-q^{i-s})^{-1}. Topological normalizer: the m-th power of prod_{i=0}^{n-1}(s-i)^{-1}.

The source proves the exact forest Igusa formulas (Theorems B and C), supplies finite verification in Fig. 5.5 and treats m≤2 and n=1 separately. The source explicitly describes both statements as specializations of Rossmann's earlier conjectures IV. Searches on December 5 for the exact paper title, conjecture numbers and forest-quiver zero-pole literature did not locate an intervening resolution; this is preliminary scoped priority, not an exhaustive independent novelty certificate. The other parts of 5.1 and Conjecture 5.3 are not established here.

## Theorem (fine version)

Fix real numbers lambda_x>0 for x in P, and specialize s_x=lambda_x s. Put
  H_P(lambda)=sum_{w in Lin(P)} prod_{j=1}^m (sum_{i=1}^j lambda_{w_i})^{-1}.
Then the fine local and topological zeta functions have exact order m at s=0 along this ray. Their ratios to the respective single-lattice normalizers (raised to the m-th power and evaluated at s, not lambda_x s) both tend to H_P(lambda). In particular H_P(1)=e(P)/m!, so the entire two stated conjectures hold. For the empty poset, use empty products and the single empty extension; there is no pole and both limits equal 1.

## Proof

Write L for the set of nonzero vectors v in {0,...,n}^P satisfying v_x≥v_y along every arrow x→y. Source Definition 1.2 and Theorem B give the exact finite rational expansion
  Z_q(s_vec)=sum_{C chain in L} Phi_C(q^{-1}) prod_{v in C} T_v/(1-T_v),
  T_v=q^{E(v)-v dot s_vec},
  E(v)=<n-v,v>_Q=sum_x v_x(n-v_x)-sum_{x→y}(n-v_x)v_y.
Source Theorem C gives
  Z_top(s_vec)=sum_{C maximal chain in L} Phi_C(1) prod_{v in C} (v dot s_vec-E(v))^{-1}.
The chain order in the paper is reverse componentwise, but we enumerate its elements by increasing numerical coordinates. By (3.4), (4.8), and Proposition 3.7, Phi_C(Y) is the polynomial whose value at every prime power q counts the families of subspaces on the vertices of the opposite product quiver of P with C (all structure maps identities), with dimensions given by v along the chain. Consequently the flags at each original vertex have increasing dimensions in our ordering and, at a fixed v, the subspace at y is contained in the subspace at x whenever x→y in Q(P). These are precisely the vertical and horizontal inclusion constraints.

### Lemma 1 (all possible singular vectors)

Let f(r)=r(n-r). On each arrow x→y,
  0≤(n-v_x)v_y≤f(v_x), f(v_y),
by v_y≤v_x. In each undirected tree component choose any root and assign each edge's subtracted weight to its child vertex, independently of arrow orientation. Every nonroot receives exactly one edge and its weight is at most that vertex's f. Thus
  E(v)≥sum_{roots r} f(v_r)≥0.
Any vertex can be chosen as a root, so E(v)=0 forces every coordinate to belong to {0,n}. Conversely, for a vector taking only these two values and satisfying the order inequalities, every edge weight vanishes, and hence E(v)=0.

Therefore the zero-exponent vectors are exactly n*1_I for nonempty order ideals I of P. They are called corner vectors below. Each contributes only a simple pole at zero along a positive ray; any noncorner contributes no pole there. The strict positivity of E on a noncorner also prevents a denominator from vanishing at zero for any fixed q>1.

### Lemma 2 (classification and weights of extremal chains)

A chain can contain at most m distinct corner vectors, since their nonempty ideals are nested. Equality holds exactly when its corners are
  c_j=n*1_{I_j}, I_j={w_1,...,w_j}, j=1,...,m,
for a unique linear extension w=(w_1,...,w_m). Indeed a chain of m nonempty ideals must have sizes 1,...,m, and each next element must follow all predecessors. Conversely every linear extension gives these corners. Insert the zero vector c_0 as a virtual lower endpoint (it is not in L). Between c_{j-1} and c_j only coordinate w_j can vary. Every intermediate vector is
  v_{j,r}=c_{j-1}+r*1_{w_j}, 1≤r≤n-1,
and is admissible. Therefore for a fixed extension, chains with all its corners are parametrized independently by subsets R_j of {1,...,n-1}, indicating which v_{j,r} appear. There is exactly one maximal such chain, obtained with every R_j full. No other vectors can be inserted beyond the corners or between the listed vectors.

All horizontal inclusion constraints in the subspace family counted by Phi_C are automatic: at a vector with all coordinates 0 or n except possibly one, whenever x→y, either v_x=n or v_y=0 (or both). This also holds at corner vectors. Hence the only genuine choices are one unconstrained partial flag in an n-dimensional space at each w_j, with intermediate dimensions R_j. For infinitely many prime powers q the point count equals the product of Gaussian flag polynomials; as both sides are polynomials, we obtain the identity
  Phi_C(Y)=prod_{j=1}^m [n choose R_j]_Y.
In particular, for the maximal chain with all these corners, Phi_C(1)=(n!)^m, because complete flags have flag polynomial equal to n! at Y=1. At v_{j,r}, all arrow weights in E are likewise zero, so E(v_{j,r})=r(n-r).

### Local leading Laurent coefficient

Put S_j=sum_{i=1}^j lambda_{w_i}>0. For a corner c_j,
  lim_{s→0} s*T_{c_j}/(1-T_{c_j}) = 1/(n S_j log q).
At a noncorner v_{j,r}, the value of the regular factor at s=0 is q^{r(n-r)}/(1-q^{r(n-r)}).
All chains with fewer than m corners vanish after multiplication by s^m and taking the limit; the expansion is finite, so no interchange issue arises. For a fixed extension, summation over all R_j factors and yields
  lim s^m (sum of its chains) = prod_{j=1}^m A_n(q)/(n S_j log q),
where
  A_n(q)=sum_{R subset {1,...,n-1}} [n choose R]_{q^{-1}} prod_{r in R} q^{r(n-r)}/(1-q^{r(n-r)}).
Apply the single-vertex instance of the source's formula (1.11), or the same calculation with m=1, to see that
  A_n(q)/(n log q)=lim_{s→0}s*zeta_{o^n}(s)
  = (log q)^{-1} prod_{i=1}^{n-1}(1-q^i)^{-1}=:a_n(q)≠0.
Consequently
  lim_{s→0}s^m Z_q(lambda s)=a_n(q)^m H_P(lambda).
All terms of H_P(lambda) are positive; there is at least one linear extension. Thus the leading coefficient is nonzero and the pole order is exactly m. Dividing by the nonzero leading Laurent coefficient of the specified normalizer proves the claimed ratio.

### Topological leading Laurent coefficient

The only maximal chains capable of order m are the unique maximal chains classified in Lemma 2. At c_j the denominator is n S_j s, and all other n-1 denominators in block j evaluate to -r(n-r). The complete-flag factor in block j is n!. Thus the block contributes to the coefficient of s^{-m} the factor
  n! / (n S_j prod_{r=1}^{n-1}[-r(n-r)])
  = (-1)^{n-1}/((n-1)! S_j).
Let b_n=(-1)^{n-1}/(n-1)!=lim_{s→0} s prod_{i=0}^{n-1}(s-i)^{-1}. Summing all extensions yields
  lim_{s→0}s^m Z_top(lambda s)=b_n^m H_P(lambda)≠0.
The exact pole order and the topological normalized limit follow. This proof includes n=1 using empty products. QED.

## Geometric interpretation and scope

The common coefficient H_P(lambda) is the Laplace transform of the order cone {a in R^P: a_x≥a_y for x≤_P y, all a_x≥0}. Partition the cone, apart from measure-zero equality faces, into regions a_{w_1}≥...≥a_{w_m}≥0 indexed by the linear extensions. Change variables to nonnegative differences a_{w_j}-a_{w_{j+1}}, with a_{w_{m+1}}=0; the Jacobian is one and each integral is prod S_j^{-1}. In particular the unweighted specialization gives the standard order-polytope volume e(P)/m!.

The only imported mathematical results are the exact formulas and flag interpretation from the source itself; neither conjecture is used. No computational assumption, asymptotic in q, rank bound, or orientation restriction beyond the undirected forest hypothesis is needed. Independent review should pay particular attention to the arrow orientation in E and the flag weights in the extremal chains. Both full original assertions are candidate solutions, not yet internally verified; the Director should determine whether they count as one or two original problem units given their shared proof. The fine-ray extension is a strengthening, not a separate source problem.
