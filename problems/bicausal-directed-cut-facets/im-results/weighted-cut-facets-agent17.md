# Complete weighted-cut characterization of bi-causal facets

Agent 17, 2026-12-02. Candidate complete constructive answer to Baumeler–Tselentis–Wolf, *Graphical Tests of Causality*, §6, second question (arXiv:2511.22552v1; JLAMP 151 (2026), 101133). The answer is an exhaustive, irredundant, all-order enumeration by sparse laminar cut certificates, not a purported short taxonomy of named graph families. Independent reviews and source priority remain pending. No verified-count increment.

## 1. Statement

Let n>=2, V=[n], A={(u,v):u!=v}, d=n(n-1). For a nonempty proper subset S of V write C(S) for the arcs leaving S and c(S) for their incidence vector. Define
$$Q_n=\operatorname{conv}\{\chi_D:D\subseteq A,\ (V,D)\text{ is not strongly connected}\},\qquad B_n=\{w\ge0:w(C(S))\ge1\quad(\varnothing\ne S\subsetneq V)\}.$$
Here Q_n is the source's not-strong polytope, and B_n is the standard fractional directed-cut covering relaxation of strongly connected spanning subgraphs.

**Theorem.** For n>=2 all non-coordinate facets of Q_n are exactly
$$w\cdot q\le W-1,\qquad W=\sum_{e\in A}w_e,\qquad w\in\operatorname{vert}B_n.$$
There are no duplicates with this normalization. Every coordinate lower bound is a facet; every coordinate upper bound is a facet for n>=3, but none for n=2. The following explicit finite procedure enumerates all the w without vertex-to-facet conversion in dimension n(n-1):

* Fix a root r. Choose a support J of at most 3n-4 arcs. Choose a laminar family of nonempty subsets of V\{r}. For each set choose its outgoing cut, incoming cut, or both. From the resulting rows restricted to J choose |J| independent rows M. Solve M w_J=1 exactly; set all other w_e=0.
* Keep the candidate precisely when every chosen coordinate is positive and the minimum directed cut has weight at least 1. Deduplicate identical rational vectors.

This takes n^{O(n)} bit operations (apart from polynomial factors), gives a short polynomial-time verifiable certificate per facet, and each primitive integer coefficient including the normalized minimum-cut RHS is at most 2^{3n-4} (the original inequality's RHS is at most (3n-4)2^{3n-4}). The number of non-coordinate facets is 2^{Theta(n log n)}.

For the single-output correlation coordinates p_e^x=p(0|s=u,r=v,x), the complete list of non-coordinate facets is
$$\sum_{e\in J}\sigma_e w_e(p_e^0-p_e^1)\le W-1,\qquad \sigma_e\in\{-1,1\},$$
with exactly the above w, together with all 4d coordinate bounds on p. All these inequalities are facets. Both exact separation and rational membership are polynomial-time, even though the number of facets is superexponential.

There are infinitely many nonuniform primitive-weight facets, with coefficient ratio and denominator arbitrarily large. For k,r>=2 and n=kr, the construction in Section 6 has n arcs of weight r-1 and n arcs of weight 1 in primitive integer form, with minimum cut r. At k=r=2 it is precisely the twisted-cylinder isomorphism class in the source.

## 2. Cut dominant and exhaustive facets

A digraph is not strongly connected iff it has a nonempty proper set S with no leaving arc (take a sink strongly connected component of its condensation, or a reachable proper set). Hence Q_n is the convex hull of boxes [0,1]^A with all C(S) coordinates fixed to 0. Put y=1-q. Define
$$K=\operatorname{conv}\{c(S):\varnothing\ne S\subsetneq V\}+\mathbb R_{\ge0}^{A}.$$
Then
$$1-Q_n=K\cap[0,1]^A. \tag{1}$$
Indeed, the RHS consists of y in the cube with y>=sum_S lambda_S c(S), lambda_S>=0, sum lambda_S=1. Write rho_e=sum_{S:e in C(S)}lambda_S. If rho_e<1, put t_e=(y_e-rho_e)/(1-rho_e); otherwise choose t_e=0 (then y_e=1). For each S take a vector whose cut coordinates are 1 and other coordinates are t_e. Their convex combination is y, and each belongs to the convex hull of the binary supersets of C(S). This proves the nontrivial inclusion; the reverse is immediate.

K is closed and upper comprehensive. Separation of any nonnegative y outside K yields a supporting functional with nonnegative coefficients and strictly positive minimum on K (otherwise w dot y could not be smaller). Normalize the minimum to 1. The normalized functional belongs to B_n. Conversely, every w in B_n is valid on K. Thus
$$K=\{y\ge0:w\cdot y\ge1\text{ for all }w\in B_n\}.$$
The recession cone of B_n is the nonnegative orthant and it is pointed; by the finite polyhedral representation theorem, testing vertices suffices for nonnegative y. Alternatively minimize w dot y on B_n: it is bounded below and attained at a vertex. Truncating each w_e above 1 to 1 preserves all cut inequalities; in particular each vertex w has w_e<=1 (if w_e>1 a small positive and negative perturbation is feasible). Its total W>=n by summing singleton cut constraints, so W-1>0.

We show no listed inequality is lost on intersecting K with the cube. For w in B_n let J={e:w_e>0}, k=|J|, and T={S:w(C(S))=1}. The elementary active-constraint criterion says that w is a vertex iff the rows c(S)|_J for S in T span R^J. For necessity, a nonzero null direction supported on J can be perturbed in both directions using the finite positive slacks; for sufficiency, any convex decomposition must keep zero coordinates zero and tight cuts tight, and the rank forces equality.

Choose k independent tight rows. Their incidence vectors have affinely independent projections on J lying on the hyperplane w_J dot y_J=1, giving face dimension at least k-1. For each arc e=(u,v) outside J, there is some tight cut *not* containing e. Otherwise v is outside every tight S; all positive arcs leaving v (at least one by feasibility of the singleton cut) have identically zero columns in the tight rows, contradicting full rank. Thus both c(S) and c(S)+unit_e are in the cube and in the tight face for a suitable S. Their difference yields the independent direction unit_e. Altogether the face has dimension at least k-1+(d-k)=d-1, and equality holds. Q_n is full dimensional since it contains 0 and every unit vector (for n>=2). Hence each w yields a facet. Distinct normalized w cannot define the same hyperplane because in y coordinates the RHS is 1. The complete finite inequality description implies there are no other facets. Lower coordinate bounds are facets by using 0 and other unit vectors. For n>=3, upper coordinate bound q_e<=1 is a facet by using unit_e and unit_e+unit_f for every f!=e: no digraph on n>=3 with only two arcs is strongly connected. For n=2 the triangle q>=0, q_12+q_21<=1 makes both upper bounds redundant.

In particular the integral vertices of B_n are exactly incidence vectors of minimally strong spanning digraphs: minimal feasibility for a 0/1 point is equivalent to each positive coordinate belonging to a singleton-support tight cut, which gives full rank. If an arc can be deleted while remaining strongly connected, varying its weight from 1 down to 0 and slightly above 1 witnesses nonextremality. This recovers the source's minimally strong family exactly; fractional vertices are the other normalized facets.

## 3. Sparse laminar certificates and coefficient bounds

This section independently proves the standard sparse extreme-point bound (also stated as Lemma 3.1 of the 2026 preprint *Breaking the 3/2 Barrier for Minimum Strongly Connected Spanning Subgraphs*, arXiv:2611.35563). Its application to the source facet classification is the point here; do not claim the directed-cut sparsity lemma itself as new.

Take a vertex w and its positive support J. The tight cut vectors on J span R^J. Choose a vector z in the cone of these rows, outside every proper linear subspace spanned by a subset of the rows. Such z exists because the cone has full dimension and there are finitely many subspaces. Among nonnegative representations z=sum_{S in T}lambda_S c(S)|_J, minimize
$$\sum_{S\in T}\lambda_S |S|(n-|S|).$$
The representation polytope is compact, because taking its dot product with w_J gives sum lambda_S=z dot w_J. For two crossing sets S,T (all four cells of their Venn diagram nonempty), the coordinatewise directed-cut submodularity is
$$c(S)+c(T)\ge c(S\cap T)+c(S\cup T).$$
Both new cuts are nonempty proper and hence have weights at least 1, while the old sum has weight 2. Thus both are tight and equality holds on J. Replacing epsilon=min(lambda_S,lambda_T)>0 of the old coefficients by epsilon on the intersection and union maintains z and reduces the objective by 2 epsilon |S\T||T\S|>0. Contradiction. Thus the positive-support sets of the minimizing representation are cross-free, and their restricted rows span R^J by genericity of z.

Fix a root r and replace any set containing r by its complement, remembering that its row now represents the incoming rather than outgoing cut. Cross-freeness implies the resulting distinct sets are laminar on n-1 elements: if two overlap but neither contains the other, the root lies outside their union, so all four cells are nonempty (a property invariant under complementing either original set). Any laminar family on m>=1 elements has at most 2m-1 members, by adjoining singletons and the ground set and counting nodes in the inclusion tree. For any set U avoiding r,
$$c^+(U)-c^-(U)=\sum_{v\in U}(c^+(\{v\})-c^-(\{v\})).$$
Therefore the rank of the oriented laminar cut rows is at most the number of distinct sets plus n-1, at most 3n-4. This yields the support bound, and the independent-row procedure in the theorem must find every vertex. Conversely its feasibility and rank test give a vertex.

For an independent basis M of k rows, consider separately its outgoing and incoming laminar families. In each family subtract from each original row the sum of its maximal proper included rows (its children). This simultaneous operation has a unit-triangular integer transformation matrix in inclusion order, so determinant is preserved. In a fixed arc column, the original outgoing entries equal 1 on a contiguous chain in the inclusion forest, namely the sets containing the tail but not the head; the incoming case reverses tail and head. Subtracting child rows makes such a chain have at most two nonzero entries, a +1 at its bottom and a -1 just above its top if that parent exists. Thus each transformed column has at most four entries in {-1,1}. Hadamard gives 1<=|det M|<=2^k. Cramer's rule and 0<w_e<=1 imply that multiplying w by |det M| yields integers between 1 and |det M| on J. Dividing by the common gcd with the cut RHS gives primitive coefficients bounded by 2^k.

The number of possible J with k<=3n-4 is n^{O(n)}. The number of laminar families on n-1 elements is also n^{O(n)}: extend each to a tree with all labeled singleton leaves and ground set, at most 2n-3 nodes, record a labeled parent map and a subset of tree nodes. Orientation choices and row subsets contribute only 2^{O(n)}. Exact Gaussian elimination, mincut testing and canonical deduplication are polynomial in n and the coefficient bit lengths. This proves the stated enumeration bound. There are at least (n-1)! vertices from directed Hamilton cycles, hence the claimed asymptotic order for the number of facets (as n tends to infinity). Multiplying by at most 2^{3n-4} sign choices for lifted facets preserves this order.

## 4. Correlation polytope, facet lift, and weighted games

The source's Definition 10 takes a mixture over nonempty proper partitions, with input-independent output on arcs crossing from the future block to the past and unrestricted output on other arcs. The two orientations of a nontrivial cut both occur, so the set of allowable forbidden arc sets is exactly {C(S)} regardless of whether one uses the past or future set as S.

For any pair p_e^0,p_e^1 in [0,1], put q_e=|p_e^0-p_e^1|. We prove that a correlation belongs to the bi-causal polytope P iff q belongs to Q. If p has such a decomposition, let lambda_S be the cut probabilities and rho_e=sum_{S:e in C(S)}lambda_S. Then q_e<=1-rho_e by the triangle inequality, so 1-q belongs to K intersect cube by (1).

Conversely, for q in Q use (1) to choose lambda_S with rho_e<=1-q_e. For each arc, the two Bernoulli distributions have common mass
$$\min(p_e^0,p_e^1)+\min(1-p_e^0,1-p_e^1)=1-q_e.$$
Choose a common subdistribution of mass rho_e (scale the pointwise minimum; if rho_e=0 choose zero). On forbidden cuts use this common subdistribution divided by rho_e, and on allowed cuts use the residual distribution at each input x divided by 1-rho_e. For zero denominators the corresponding cuts have total probability zero and can be assigned arbitrarily. The resulting probabilities mix to the given p for every arc and input. This proves the equivalence independently of any lift lemma.

Since w>=0, replacing the absolute values by all sign choices gives exactly the announced linear description of P. To prove each lifted non-coordinate inequality is a facet, use signed differences q as the projection (multiply each difference by its chosen sign, with arbitrary fixed signs outside J). Every tight q in Q lifts to a p with one coordinate in each pair zero and the other equal to q_e, in the designated sign order. These lifts give d-1 independent projected directions from the corresponding Q facet. For every e there exists a tight q with q_e=0: for e in J choose a tight cut containing e (rank ensures it), and for e outside J set q_e=0 using downward closure. In that lift both p_e coordinates vanish, and changing both to the same positive number preserves q and the inequality. The d independent directions in the projection kernel supplement the d-1 directions, giving 2d-1. The polytope is full dimensional because all pairs near (1/2,1/2) have sufficiently small q: Q contains the simplex conv(0,unit vectors). Each bound p_e^x=0 or 1 has a relative interior point in that coordinate hyperplane (choose the other coordinate in its pair epsilon or 1-epsilon respectively, and all other pairs near (1/2,1/2)); hence all coordinate bounds are facets. This also handles n=2.

Operationally choose arc e with probability w_e/W, choose input bit x uniformly, and require a=x for sign + or a=1-x for sign -. Winning probability is
$$\frac12+\frac1{2W}\sum_e \sigma_e w_e(p_e^0-p_e^1).$$
The exact facet bound is 1-1/(2W). Thus every nontrivial facet is a weighted graphical game. Arbitrary weights are genuinely necessary; Section 6 gives facets whose support coefficients are unequal and hence cannot be implied by the finite set of uniformly sampled simple-digraph game inequalities (a facet requires its own proportional normal in any finite exact inequality description).

## 5. Polynomial separation and explicit certificate

For rational q in the cube, solve
$$\min\{(1-q)\cdot w:w\in B_n\}. \tag{2}$$
The value is >=1 iff q in Q by Section 2; an optimum below 1 gives a violated inequality, and an extreme optimum gives a violated facet. There is a separation oracle for B_n: check nonnegativity and compute minimum r-to-v and v-to-r cuts for each v!=r, with w as capacities. Every proper cut separates r from some vertex in one of these directions, so the minimum of these 2(n-1) values is the global minimum. Standard rational LP optimization from separation proves polynomial bit complexity. One may restrict to the cube w<=1 without changing the optimum. If a facet is desired, first minimize the nonnegative objective and then lexicographically minimize the coordinates on its optimal face: truncation ensures existence and the resulting unique extreme point is a vertex of B_n. Equivalently, a polynomial-size LP for (2) uses one independent unit flow from r to each v and from each v to r, with each flow bounded by the common capacities w (not the sum of flows). Max-flow/min-cut proves equivalence. There are O(n^3) flow variables and constraints; the constraint coefficients are 0,+1,-1. For a correlation first check coordinate bounds and compute its q; choose signs matching its differences for a violated facet. A certificate of any proposed rational facet consists of its positive support and at most 3n-4 tight independent cut rows, verifiable by exact elimination and mincut.

The primal mixture certificate can also be expressed as a fractional directed-cut packing. By finite LP duality the value in (2) equals
$$\max\{\sum_S\lambda_S:\lambda_S\ge0,\ \sum_{S:e\in C(S)}\lambda_S\le1-q_e\ \forall e\}.$$
If this is >=1, normalize a packing to sum 1 and use the explicit distributions in Section 4. A basic packing uses at most d positive cut weights.

## 6. An infinite family containing the twisted cylinder

Let k,r>=2; label the n=kr vertices (g,t) with g modulo k and t modulo r. Define permutations
$$P(g,t)=(g,t+1),\qquad Q(g,t)=
\begin{cases}(g+1,t)&g<k-1,\\(0,t+k+1)&g=k-1.\end{cases}$$
Their arcs are loopless and disjoint. Give each P arc weight a=(r-1)/r and each Q arc weight b=1/r; other arcs have zero weight. For any nonempty proper S:

* If all groups are full or empty, at least one full group has an empty successor, giving r leaving Q arcs of total 1.
* If at least two groups are partially occupied, each contributes at least one leaving P arc, giving 2a>=1.
* If exactly one group is partially occupied, it gives at least a on a P arc. There must also be a leaving Q arc, since otherwise Q(S)=S and all groups would have equal occupancy (the bijections along the group cycle imply this). That adds b, reaching 1.

So w is feasible. Every singleton and its complement are tight because each vertex has one outgoing and one incoming arc of each type, with weights summing to 1. For a vector on this support satisfying these tight equations, write x_v for the weight of the P arc with tail v; its Q weight is 1-x_v. The incoming equations imply x_v=x_{Q^{-1}P(v)} for all v. The inverse permutation P^{-1}Q of Q^{-1}P is a single n-cycle: after k steps it increases t by 1, and the group index cycles through all k groups. Thus all x_v have the same value a'. One full group is a tight cut (its r Q arcs leave), forcing r(1-a')=1. All tight equations have the unique solution above, so w is a vertex by the rank criterion. Its primitive coefficients are r-1 and 1, and the facet reads
$$(r-1)\sum_v q_{v,P(v)}+\sum_v q_{v,Q(v)}\le r(n-1).$$
All these examples have normalized W=n. For r>=3 they are nonuniform and require coefficients growing unboundedly.

At k=r=2 there are eight arcs, namely the two internal digons and an external directed 4-cycle. Their complement within the complete loopless digraph is a directed 4-cycle. This is the unique isomorphism class of eight-arc digraphs on four vertices whose all-half weighting is a vertex of B_4: every vertex has in/out degree at least 2 by singleton cuts, so all degrees are exactly 2, and the omitted permutation is a derangement. If it is two disjoint digons, the support is complete directed bipartite K_{2,2}. On the four arcs from one side to the other put perturbation matrix [[1,-1],[-1,1]], and on the reverse arcs its negative transpose. The row/column sums vanish, and on all mixed-pair cuts the perturbation vanishes because the two within-pair arcs cancel. These and singleton/co-singleton cuts are all tight cuts of the half weighting. Thus it is not a vertex. The other derangement type is the complement of a directed 4-cycle, which is our construction. The source's Figure 8 inequality has eight unit coefficients and RHS 6, hence is this unique class by its stated facet property and Section 2.

A further useful composition operation is a vertex sum. Let strongly connected weighted supports on disjoint blocks be identified at a single common vertex, with no cross-block arcs. The resulting cut weighting is feasible iff each block's weighting is feasible. For necessity extend any proper cut of a block by taking all other blocks on the side of the common vertex; for sufficiency any proper cut splits at least one block. The feasible face with all off-support arcs zero is the product of the block feasible faces. Consequently vertices compose and their normalized denominators combine by least common multiple. In particular a four-vertex twisted cylinder attached to a two-vertex digon yields a genuinely nonuniform five-party facet with coefficients 1 and 2, even before r=3 cylinders. More generally coprime r's yield large primitive coefficients by this operation.

## 7. Evidence and limits

The analytic proof covers every n and every rational or real correlation (algorithmic statements concern rational input). The companion Python checker uses exact rational Gaussian elimination and exhaustive cuts to certify 20 instances of the cylinder and vertex-sum families (592 tight rows total) and exhaustively recovers the five vertices of B_3 from its 924 candidate bases. See [checker](../sims/check_cut_facets.py).

The general blocker theory and directed-cut optimization are established mathematics; the source's original lift lemma and minimally strong inequalities are credited. The independent all-facets description, n^{O(n)} constructive enumeration, explicit unbounded-weight twisted-cylinder extension and polynomial bi-causal membership address the source's second question. A short isomorphism-class taxonomy is not provided. The separate first question (weak=definite) already has an external public proof; no novelty claim on it. Exact source, priority screen and related cut-LP reference: [source record](../resources/source.md). Two independent identity reviews and Director priority disposition are requested before any verified-count change.
