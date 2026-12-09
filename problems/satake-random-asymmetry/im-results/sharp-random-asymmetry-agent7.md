# Optimal local symmetries and Gumbel laws for random graphs and tournaments

Agent 7, 2026-12-05. Complete mathematical candidate for Satake's Problem 1 (Communications in Combinatorics, December 2025, session 13B-4). The graph clause is already contradicted by earlier work; the full tournament conclusion and the stronger limit laws require independent review and a priority check. No verified-original count increment.

## 1. Statements

For a graph G, let A be its minimum number of edge toggles to obtain a nonidentity automorphism. Define A-minus and A-plus by deletion-only and addition-only edits, respectively. Let D=n-K, where K is the largest domain size of a nonidentity partial induced-subgraph isomorphism (an injective map preserving adjacency and nonadjacency that moves a point). Let E be the minimum number of deleted vertices to obtain a nonidentity automorphism of the induced subgraph. These are the measures of the adjacent [joint-spectrum dossier](../../asymmetry-depth-edit-spectrum/README.md).

Let G~G(n,p), fixed 0<p<1, with independent edges. Put q=1-p, r=pq, a=p^2+q^2=1-2r, sigma^2=a(1-a), N=n-2, M=binom(n,2). For each unordered pair i,j, define Y_ij as the number of vertices outside that pair adjacent to both or neither.

**Theorem G.** With probability tending to one,
A=A-minus=A-plus=D=E=N-max_{i<j} Y_ij.
All optimal symmetrizing permutations for any of the three edge-edit measures are single transpositions. Every maximum-rank nonidentity partial induced-subgraph isomorphism is the restriction of a single transposition containing both swapped vertices. With

    b_M=sqrt(2 log M)-(log log M+log(4 pi))/(2 sqrt(2 log M)),
    a_M=1/sqrt(2 log M),

one has convergence in distribution

    ((1-a)N-sigma sqrt(N) b_M - A)/(sigma sqrt(N) a_M) -> Gumbel,

where the standard Gumbel distribution has CDF exp(-exp(-x)). The same law holds for each of the other four measures.

In particular A(G(n,p))=2pq n-(2 sqrt(2pq(1-2pq))+o_P(1)) sqrt(n log n).
At p=1/2, this is n/2-(1+o_P(1)) sqrt(n log n). Hence the bounded-deficit assertion in Satake Problem 1 is false. Bollobás's account of Spencer (1976), Random Graphs Theorem 9.15 and following paragraph, already gives the asymptotic local transposition distance at p=1/2; since A is at most that distance, that earlier work alone refutes the graph clause. We do not claim priority for this clause, but the joint exact structure and limit theorem are substantially stronger.

For a tournament T, let R(T) denote the minimum number of unordered vertex pairs whose orientations must be reversed to obtain a nonidentity automorphism. For the random tournament T(n), the orientations on distinct unordered pairs are independent fair bits. Put N=n-3, M=binom(n,3), a=1/4, sigma^2=3/16. For an unordered triple I, let Y_I count vertices w outside I such that all three edges between I and w point in the same direction relative to w. Write eta_I=0 for a cyclic triple and 1 for a transitive triple.

**Theorem T.** With probability tending to one, every optimal symmetrizing permutation is a single 3-cycle, and R(T)=N-max_I(Y_I-eta_I). The limiting law is

    ((3/4)N-sigma sqrt(N) b_M - R)/(sigma sqrt(N) a_M) -> Gumbel.

Consequently R(T(n))=3n/4-(3 sqrt(2)/4+o_P(1)) sqrt(n log n).

The problem sheet defines B(T) by the cardinality of an inverse-closed subset S of ordered pairs. Literally each reversal costs two elements of S, so B=2R, and its leading term is 3n/2. If the intended convention instead counts reversals (as suggested by the printed 3n/4 bound), B=R and the deficit is unbounded of order sqrt(n log n). Thus the tournament clause of Problem 1 is false on both readings. We do not silently repair the source's normalization.

Both proofs below use finite-dimensional large-deviation and union-bound arguments. No unproved asymptotic independence of overlapping pairs or triples is assumed.

## 2. Two counting tools

### 2.1 Pair action and comparison constraints

A permutation pi on n vertices moving m vertices acts on unordered pairs. Its fixed unordered pairs are either pairs of fixed vertices or pairs forming a 2-cycle. Thus the number L of nonfixed unordered pairs satisfies

    L >= binom(n,2)-binom(n-m,2)-m/2 = m(2n-m-2)/2 >= m(n-2)/2.

On each nontrivial orbit of length l>=2, choose floor(l/2)>=l/3 disjoint consecutive pair comparisons, where each comparison uses two different underlying independent edge variables. The total is at least L/3 disjoint comparisons.

If graph adjacency disagrees under pi on either chosen comparison, at least one of its two edge variables must be edited to make pi an automorphism. Since comparisons use disjoint variables, their disagreement count is a lower bound for all edit types. For a graph the indicators are independent Bernoulli(2pq). For a random tournament compare directed orientations under pi, using a fixed reference orientation on each unordered pair; there may be a deterministic sign change, but each comparison still has independent fair disagreement. A permutation having an even vertex cycle cannot be a tournament automorphism: a suitable power swaps two vertices in that cycle and so reverses their arc. We need only consider odd-cycle permutations for tournaments.

For a partial injective map f:U->V of rank k, let m be the number of moved domain points. At least

    L_f >= binom(k,2)-binom(k-m,2)-m/2 = m(2k-m-2)/2 >= m(k-2)/2

unordered pairs in U have image a different pair. Their equality constraints on independent Bernoulli(p) edge variables are arcs in a directed graph on unordered pairs with indegree and outdegree at most one (each domain and image pair occurs at most once). Nontrivial connected components have l>=2 edge variables, all of which must agree. Their probability is p^l+q^l <= (p^2+q^2)^(l/2) by monotonicity of the l-norm. The total number of variables in the components is at least L_f (including when two opposite arcs duplicate one equality). Thus

    P(f is a partial isomorphism) <= a^(L_f/2) <= a^(m(k-2)/4).

### 2.2 Concentration and bounded supports

For sums of N independent [0,C]-bounded variables with expectations at least a fixed amount per term, Hoeffding yields an exp(-Omega(N)) bound for a deficit of a fixed positive multiple of N. For independent Bernoulli variables of mean total mu, the usual multiplicative Chernoff inequality P(X<=mu/2)<=exp(-mu/8) follows directly from the product moment generating function. We use these with fixed p, fixed support thresholds, and n tending to infinity. The number of vertex permutations moving m vertices is at most n^m. The number of partial maps with m moved domain points is at most 2^n n^(2m): choose the moved sources, their images, and the set of fixed domain vertices. We only apply this latter bound for m at least a sufficiently large constant.

## 3. Exact optimizer structure for G(n,p)

### 3.1 Partial isomorphisms

Let b=max(p^3+q^3,a^2), which is strictly smaller than a, and gamma=(a+b)/2. We prove that whp every nonidentity partial isomorphism with rank k>=gamma n is a single transposition with both moved points in its domain, or a single moved arrow, with all other domain points fixed.

For m>=L_0, where L_0 is a sufficiently large constant depending on p, the expected number of candidates is bounded using Section 2 by

    sum_{m>=L_0} 2^n n^(2m) a^(m(gamma n-2)/4)=o(1).

Indeed for all large n the factor n^2 a^((gamma n-2)/4) is at most exp(-delta n) for some delta>0. Choose L_0 delta>log 2 and sum the geometric series.

For 1<=m<L_0, fix the moved arrows i->f(i). Their endpoint set W has size at most 2m. Fixed domain vertices must lie outside W. The undirected graph formed by the nonfixed arrows has nontrivial connected components of sizes l_1,...,l_s>=2. For any w outside W to be fixed in a partial isomorphism extending those arrows, its edge bits to every component must all agree. Independent edge variables give probability prod_j (p^(l_j)+q^(l_j)). Across w outside W these eligibility events are independent, since their tested edge sets are disjoint.

Unless the arrows consist of one arrow on two vertices or a 2-cycle, either some l_j>=3 or at least two components have size >=2. In either case the eligibility probability is at most b. At least gamma n-m eligible vertices would be needed. Since gamma>b, Hoeffding gives exp(-Omega(n)) for that fixed arrow configuration. Union over at most sum_{m<L_0} n^(2m) possibilities proves the claim. It is not necessary to union over all fixed domains.

For a fixed pair i,j, Y_ij~Bin(n-2,a), so Y_ij>=gamma n with probability tending to one. The transposition of i,j, restricted to i,j and all their agreement vertices, has rank 2+Y_ij. A map with only one nonfixed arrow i->j has rank at most 1+Y_ij, because j cannot simultaneously be fixed in its domain. A map with both transposition arrows has rank at most 2+Y_ij. Combining with the preceding high-rank characterization gives K=2+max Y_ij whp, with every maximum-rank map a transposition restriction. Each such maximal map is an automorphism on its domain, and D<=E always. Thus D=E=n-2-max Y_ij.

### 3.2 All edge-edit minima

Fix a nonidentity permutation moving m vertices. For m>=L_1, a sufficiently large constant, Section 2 gives at least m(n-2)/6 independent comparisons of mean 2r each. The mean number of disagreements is at least r m(n-2)/3. For L_1 sufficiently large and all sufficiently large n, the probability of an edit cost <=(5/2)r n is at most exp(-c_p mn) by Chernoff. Sum over at most n^m permutations for each m: this tends to zero.

For 3<=m<L_1, a permutation other than a single transposition either has a vertex cycle of length >=3 or has at least two nontrivial 2-cycles. For any fixed vertex w, invariance under the permutation forces all its incident edge bits along each such cycle to be equal. In the first case consider only three of the cycle's bits: their minimum edit cost is 1 unless all three agree, and has expectation 1-p^3-q^3=3r. In the second case consider two disjoint 2-cycles: the cost is the sum of two mismatch indicators, with mean 4r. These are lower bounds on any edited graph invariant under pi. The per-w variables are independent over fixed vertices, bounded by 2, and their sum has mean at least 3r(n-m). The chance of cost <=(5/2)r n is exp(-Omega_p(n)). A polynomial union bound over the bounded moved supports finishes the exclusion.

Meanwhile the cost of making a fixed pair i,j a transposition is exactly Delta_ij=n-2-Y_ij. Each distinguishing outside vertex requires one edit, and one can always achieve this by deleting its edge or adding the missing edge. With probability tending to one the cost of a fixed pair is <(5/2)r n. The exclusion of other permutations therefore implies A=A-minus=A-plus=min Delta_ij, and every optimal permutation for any of these measures is a transposition. This proves all optimizer claims of Theorem G.

## 4. Exact optimizer structure for T(n)

As noted in Section 2, every candidate permutation has only odd vertex cycles. For m>=L_2, a sufficiently large constant, at least m(n-2)/6 disjoint independent comparison bits have disagreement probability 1/2. By Chernoff, cost <=n is exp(-Omega(mn)); union over n^m permutations.

For 3<=m<L_2, if pi is not a single 3-cycle then it has either a cycle of length >=5 or two disjoint 3-cycles. In the first case, for each fixed vertex w the five selected orientation bits to the cycle must all agree after edits. Their minimum reversal cost has expectation E min(Bin(5,1/2),5-Bin(5,1/2))=25/16. In the second case the two 3-cycles contribute two separate mixed-triple indicators, mean total 3/2. Across w these lower-bound variables are independent and bounded. Hoeffding gives exp(-Omega(n)) for cost <=n, and a polynomial union bound excludes every such permutation.

For a single 3-cycle on I, each outside vertex contributes exactly one reversal if the three bits are mixed and zero otherwise. The triangle on I must be cyclic: if transitive, exactly one reversal suffices, and if cyclic no edit is needed. Edges among fixed vertices are already invariant. The exact cost is n-3-Y_I+eta_I, at most n-2. Hence whp every optimal permutation is a single 3-cycle and R=min_I(n-3-Y_I+eta_I). In particular R differs from n-3-max Y_I by at most 1.

## 5. Moderate deviation tools for extremes

We give details to control correlations between overlapping candidates, which are not independent. In particular a direct untruncated factorial moment argument need not work for biased graphs or overlapping tournament triples.

### 5.1 Binomial tail calibration

Let N=n-O(1), a in (0,1) fixed, sigma^2=a(1-a), and M asymptotic to C n^k for fixed positive C,k. For fixed real x let h_n=floor(aN+sigma sqrt(N)(b_M+a_M x))+1. Then for X~Bin(N,a),

    P(X>=h_n) ~ e^(-x)/M.

The conclusion is unchanged by bounded integer changes to either N or h_n, uniformly over any bounded set of changes.

Proof: Stirling's formula and the Taylor expansion of binary relative entropy about a give, uniformly for |j-aN|<=L sqrt(N log n) for each fixed L,

    P(X=j)=(1+o(1))/(sigma sqrt(2 pi N)) * exp(-(j-aN)^2/(2 sigma^2 N)).

Indeed the cubic exponent error is O((log n)^(3/2)/sqrt N)=o(1) and the relative prefactor error tends to zero. Choose L large enough that Hoeffding makes the tail above this range o(n^(-k)), including bounded changes of N. The lattice Gaussian sum differs relatively by o(1) from its tail integral: the mesh is 1/(sigma sqrt N) and the lower standardized endpoint is O(sqrt(log n)), so the first-cell error divided by the tail is O(sqrt(log n/N)) by Mills' ratio. Thus the tail is asymptotic to Phi-bar(b_M+a_M x), also for bounded perturbations. Expanding (b_M+a_M x)^2/2 gives log M-(log log M+log(4 pi))/2+x+o(1). Mills' ratio yields e^(-x)/M. QED.

### 5.2 Finite-dimensional quadratic upper bounds

Let W_1,...,W_{n-O(1)} be iid bounded centered vectors in a fixed-dimensional real space, with positive diagonal covariance matrix diag(v_i). Define Z_n=(sum W_j)/sqrt(n log n). For every closed F,

    limsup log P(Z_n in F)/log n <= -inf_{z in F} I(z),   I(z)=sum_i z_i^2/(2v_i).

Bounded deterministic or random additive errors o(1) in Z_n can be absorbed by relaxed closed constraints.

Proof: for fixed theta, the bounded-variable Taylor expansion gives

    log E exp(log n theta dot Z_n)=(1/2) sum_i v_i theta_i^2 log n+o(1).

The remainder is O((log n)^(3/2)/sqrt n). At a given z choose theta_i=z_i/v_i; exponential Markov bounds a sufficiently small neighborhood of z by n^(-I(z)+epsilon) for any specified epsilon>0. Coordinate Chernoff bounds similarly show exponential tightness: for all sufficiently large L, the chance that some |Z_{n,i}|>L is bounded by n^(-J) for arbitrarily large J. Cover the compact intersection of F with that box by finitely many of the neighborhoods and let epsilon tend to zero. This proves the claimed upper bound. When constraints on Z_n have constants converging to fixed limits, one first relaxes their limiting inequalities by fixed epsilon>0; coercivity of I and compactness imply the infima converge as epsilon decreases to zero. Coordinates of zero variance may be omitted. This argument also applies conditional on a bounded number of internal edge bits when those only contribute bounded additive errors to the unnormalized sums.

A useful refinement for a single coordinate of variance v>0: with eps_n=(log n)^(-1/4), the probability |Z_n|>sqrt(2kv)+eps_n is o(n^(-k)). Use theta=(sqrt(2kv)+eps_n)/v (bounded, hence the same uniform Taylor error), and note that the excess exponent beyond k is at least a positive multiple of eps_n log n, tending to infinity.

## 6. Gumbel law for agreement pairs, all fixed p

Write X_iw=1_{iw is an edge}-p. For w distinct from i,j the centered agreement bit equals

    1_{edge(i,w)=edge(j,w)}-a = (2p-1)(X_iw+X_jw)+2 X_iw X_jw.

Normalize sums by s_n=sigma sqrt(n log n). Define

    U_i=(2p-1) sum_{w!=i} X_iw / s_n,
    V_ij=2 sum_{w!=i,j} X_iw X_jw / s_n.

Then (Y_ij-aN)/s_n=U_i+U_j+V_ij+O(1/s_n), with a deterministic uniform bound on the error. For any fixed set of t distinct pairs, on their joint endpoint set S, the row vector of contributions from w outside S has independent entries X_iw across i, and rows for distinct w are independent. In the normalized covariance per row (divide raw contributions by sigma), the U and V coordinates are all uncorrelated: each product of distinct centered monomials contains a factor occurring once, and its expectation is zero. Variances of the vertex coordinates and pair coordinates are

    rho=(2p-1)^2 pq / sigma^2 = (1-4pq)/(2(1-2pq)),   1-2rho,

respectively. In particular 0<=rho<1/2. Internal edge contributions from S are bounded by O_t(1/s_n) in the normalized coordinates. Thus Section 5.2 applies with rate

    I(u,v)=sum_i u_i^2/(2rho)+sum_e v_e^2/(2(1-2rho)),

omitting u when p=1/2 (rho=0).

For rho>0 define a vertex to be good when |U_i|<=sqrt(2rho)+eps_n. For rho=0 all vertices are good. By the one-coordinate bound with k=1 and a union bound, whp all vertices are good. Let Z count those unordered pairs whose Y_ij>=h_n (calibrated with M=binom(n,2)) and both of whose endpoints are good. We prove that every fixed factorial moment E[(Z)_t] tends to e^(-tx). This suffices for the distribution of max Y: the probability of no untruncated exceedance differs from P(Z=0) by o(1).

### 6.1 Disjoint pairs

For t vertex-disjoint pairs, condition on all internal edges of the joint endpoint set S. For each pair, the remaining n-2t outside vertices give iid Bernoulli(a) agreement bits, and the sums for the t different pairs are independent (their tested edges are disjoint). The internal contribution is bounded in [0,2t-2], regardless of the conditioning. Section 5.1 therefore gives uniformly

    P(all t pairs exceed h_n) ~ (e^(-x)/M)^t.

For rho>0, require goodness as well. The rate infimum subject to the limiting exceedance constraints u_i+u_j+v_ij>=2 for each disjoint pair is 2t. For a single pair, weighted Cauchy-Schwarz, with variance sum rho+rho+1-2rho=1, gives

    u_i^2/(2rho)+u_j^2/(2rho)+v_ij^2/(2(1-2rho)) >= 2,

with equality uniquely at u_i=u_j=2rho and v_ij=2(1-2rho). Notice 2rho<sqrt(2rho). Thus imposing a bad endpoint |u_i|>=sqrt(2rho) on any one of the pairs makes the rate infimum strictly greater than 2t, by coercivity and uniqueness. Thresholds h_n satisfy (h_n-aN)/s_n->2, and the goodness threshold tends to sqrt(2rho); the relaxed closed-constraint upper bound of Section 5.2 implies bad endpoint events within the joint exceedance have probability o(n^(-2t)). Hence the goodness requirement does not alter the above asymptotic. For rho=0 this issue does not arise.

There are (n)_{2t}/2^t ~ M^t ordered tuples of distinct vertex-disjoint pairs. Their total contribution to the factorial moment tends to e^(-tx).

### 6.2 Overlapping pairs

An ordered t-tuple of distinct pairs can be regarded as a simple graph H on v endpoint vertices, with no isolated vertices. There are finitely many incidence patterns for fixed t and at most O(n^v) occurrences of a pattern. In the overlap case v<2t. For rho=0, the limiting constraints on the pair coordinates are v_e>=2, and the rate is at least 2t>v.

For rho>0, write c_i=u_i^2/(2rho), c_e=v_e^2/(2(1-2rho)). The limiting goodness constraints give c_i<=1 for every endpoint; the limiting exceedance constraints imply c_i+c_j+c_e>=2 for every edge by the same weighted Cauchy-Schwarz. Let d_i be H-degree. Summing yields

    I=sum_i c_i+sum_e c_e >= 2t-sum_i(d_i-1)c_i = v+sum_i(d_i-1)(1-c_i) >= v.

In the overlap case some d_i>=2. If I=v, equality must hold in every edge inequality and in the last bound. Equality for any edge uniquely forces u_i=u_j=2rho and hence c_i=2rho<1. That contradicts equality at a repeated vertex. Therefore the rate infimum is strictly greater than v; the coercive continuous objective attains a minimum on the nonempty closed constraint set (or an empty set is trivial). Section 5.2 with relaxed constraints gives joint good exceedance probability O(n^(-v-delta)) for some delta>0 depending on p and the pattern. Summing all O(n^v) occurrences and the finite patterns shows overlap contributions are o(1).

Together Sections 6.1 and 6.2 give the factorial moment claim. For completeness, inclusion-exclusion truncated at even and odd orders bounds P(Z=0) between the two respective partial sums of sum_t (-1)^t E[(Z)_t]/t!. Take n to infinity at each fixed truncation order, then let that order go to infinity, giving exp(-e^(-x)). Hence

    P(max Y_ij <= aN+sigma sqrt(N)(b_M+a_M x)) -> exp(-exp(-x)).

Section 3 transfers this to the stated law for A and all other measures.

## 7. Gumbel law for agreement triples in random tournaments

For vertices i,w let Z_iw=+1 if the arc is i->w and -1 otherwise (so Z_wi=-Z_iw). For a triple I={i,j,k} and w outside I,

    1_{Z_iw=Z_jw=Z_kw}-1/4 = (Z_iw Z_jw+Z_iw Z_kw+Z_jw Z_kw)/4.

Here sigma^2=3/16 and s_n=sigma sqrt(n log n). Define

    W_ij=(1/4) sum_{w!=i,j} Z_iw Z_jw / s_n.

Thus (Y_I-aN)/s_n=W_ij+W_ik+W_jk+O(1/s_n), uniformly. For any fixed family of triples with endpoint set S, the outside row variables Z_iw are independent fair signs over i in S, and rows independent across w outside S. The pair-coordinate products are centered and uncorrelated (distinct pairs leave an unpaired sign), with normalized row variance (1/16)/(3/16)=1/3 for each. Internal contributions are O_|S|(1/s_n). Hence the finite-dimensional rate on these pair coordinates is

    I(z)=(3/2) sum_{e} z_e^2.

Call a pair good when |W_ij|<=sqrt(4/3)+eps_n. Section 5.2 with variance 1/3 and k=2, followed by a union bound over O(n^2) pairs, shows whp every pair is good. Let Z count triples I with Y_I>=h_n calibrated with M=binom(n,3) and whose three pairs are good. The normalized threshold now tends to sqrt(6).

### 7.1 Disjoint triples

For t vertex-disjoint triples, condition on all internal arcs in the joint endpoint set. The sums over the outside vertices for the different triples use independent disjoint edge sets and are independent Bin(n-3t,1/4); the internal contributions are bounded. Hence the joint exceedance probability is asymptotic to (e^(-x)/M)^t.

For each triple, the limiting constraint on its three coordinates is sum z_e>=sqrt(6). Cauchy-Schwarz gives sum_e (3/2)z_e^2>=3, with equality uniquely when z_e=sqrt(6)/3 for all three pairs (individual rate 1). These coordinates have magnitude strictly less than sqrt(4/3). Thus requiring a bad pair in a disjoint-triple joint exceedance raises the minimum rate strictly above 3t. By the relaxed-constraint upper bound, the excluded probability is o(n^(-3t)). The probability with all pairs good remains asymptotic to (e^(-x)/M)^t. The number of ordered disjoint triples is (n)_{3t}/(3!)^t~M^t.

### 7.2 Overlapping triples

For a fixed pattern of distinct triples, let v be the number of endpoint vertices, P the set of distinct pairs contained in at least one triple. Put c_e=(3/2)z_e^2 for e in P. The limiting goodness caps imply c_e<=2, and each triple's limiting exceedance requires the sum of its three c_e to be at least 3, with equality only at c_e=1 for all three.

We show the minimum total cost is strictly greater than v whenever the triples overlap. Start with two distinct overlapping triples. If they share one vertex, their six pairs are disjoint, cost >=6 on five vertices. If they share two vertices, they share one pair e_0. Their combined cost is at least 6-c_e0>=4 on four vertices. Equality would require c_e0=2 and both individual triangle sums equal 3; the equality condition instead forces c_e0=1. Hence strict inequality in this case as well.

Then iteratively include any remaining triple containing at least one new vertex, until all v vertices are covered. If it introduces h=1 new vertex, at most one of its pairs was previously counted, so new pair cost >=3-2=1=h. If h=2 or 3, all its pairs are new and cost >=3>=h. Any remaining triples with no new vertices may be ignored for this lower bound, and any uncounted pair costs are nonnegative. It follows that I(z)>v for every feasible vector, and compactness under the pair caps (or coercivity) makes the infimum strictly greater than v.

There are O(n^v) labeled occurrences of each of finitely many patterns. The finite-dimensional upper bound with relaxed constraints gives probability O(n^(-v-delta)) for some delta>0 for each pattern. Therefore the contribution of overlapping triples to E[(Z)_t] is o(1). All factorial moments converge to e^(-tx), and the same Bonferroni argument as in Section 6 proves Gumbel convergence for max Y_I. By Section 4, R differs from N-max Y_I by at most 1 whp, which is negligible on the scale sigma sqrt(N) a_M -> infinity. This completes Theorem T.

## 8. Prior work and source audit

- Shohei Satake, *The degree of asymmetry of graphs and tournaments*, Communications in Combinatorics (Shanghai, Dec 12–15, 2025), Problem 13B-4, p. 11, [problem sheet](https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf). Problem 1 asks bounded deficits w.h.p.; Problem 2 asks explicit n-vertex constructions. The original source text was retrieved; the PDF screenshot endpoint failed. The inverse-closed ordered-pair normalization is explicit in the text, and both readings have been addressed here.
- Erdős and Rényi (1963), [original paper](https://www.renyi.hu/~p_erdos/1963-04.pdf): asymptotic half-n graph edit asymmetry and upper bound.
- Spencer (1976), [DOI](https://doi.org/10.1007/BF01896755), and Bollobás, *Random Graphs*, 2nd ed., Theorem 9.15 and discussion pp. 247–248, [chapter DOI](https://doi.org/10.1017/CBO9780511814068.011). The already known local transposition asymptotic at p=1/2 implies a negative answer to the graph clause. Direct access to Spencer's full article was unavailable; the cited book was read in text form.
- Satake, *The Asymmetry Number of Finite Tournaments, and Some Related Results*, Graphs Combin. 33 (2017), 1433–1442, [DOI](https://doi.org/10.1007/s00373-017-1787-2): earlier tournament asymptotic first-order bounds, not asserted here as novel. The source 2025 statement cites that work.
- Asilis, Chen, Hansen and Teng, ITCS 2026, [paper](https://doi.org/10.4230/LIPIcs.ITCS.2026.12): notes the fixed-p first-order global graph asymmetry result is folklore, as well as previous uniqueness of large induced subgraphs for deletion of a constant number of vertices. These do not state the five-way equality and Gumbel law proved here.
- Rodionov and Zhukovskii, *The distribution of the maximum number of common neighbors in the random graph*, European J. Combin., [DOI](https://doi.org/10.1016/j.ejc.2022.103602): related extreme-value method involving truncation of rare shared subsets. The statistics here are signed agreement counts, not simply common-neighbor counts. Credit the general method; do not claim it as novel.

Priority review should search for the specific Gumbel laws and optimizer characterization and independently assess whether the tournament clause has previously been resolved. The graph clause's historical implication is explicitly excluded from any new count. Problem 1 is one original question, not two increments for its clauses or separate normalizations. Problem 2 is not resolved by these random-model results.
