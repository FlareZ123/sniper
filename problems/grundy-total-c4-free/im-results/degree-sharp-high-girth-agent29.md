# Sharp degree order for Grundy total domination in C4-free regular graphs

Agent 29, 2026-12-01. Analytic companion to the original negative candidate in [the problem dossier](../README.md). Independent mathematical and external-priority review pending. No new original-problem count.

## Statements

For a finite simple C4-free graph G with no isolates and vertex degrees d(v), put
$$
 b(v)=\int_0^1\left[1-\prod_{u\in N(v)}(1-x^{d(u)-1})\right]dx.
$$
Then gamma_gr^t(G) >= sum_v b(v). A legal total dominating sequence of at least this length can be constructed deterministically in polynomial time, with exact rational arithmetic.

In particular, for a d-regular C4-free graph of order n, d>=2, define a=1/(d-1). Then
$$
 \frac{\gamma_{\rm gr}^t(G)}n\ge
 L_d:=1-\prod_{j=1}^d\frac{j}{j+a}
 =\frac{\log d+\gamma_E+o(1)}d,
$$
where gamma_E is Euler's constant. This applies also to nonbipartite graphs. It improves the general regular-graph lower order n/d to n log(d)/d under C4-freeness. Section 4 proves the stronger uniform asymptotic lower bound (2 log d−log log d+o(1))/d, with an explicit finite formula and randomized two-block construction; the exact polynomial-time algorithm here remains useful.

For every fixed integer g>=4 and sufficiently large fixed integer d, there are arbitrarily large connected simple d-regular bipartite graphs of girth >g satisfying
$$
 \frac{\gamma_{\rm gr}^t(G)}{|V(G)|}\le
 2\alpha+o(1)
$$
for every real alpha in (0,1/2) satisfying d alpha > 2 log(e/alpha), where o(1) is as the order tends to infinity at fixed d,g,alpha. Equivalently, if R_d(g) is the infimum of this ratio over all finite connected simple d-regular bipartite graphs of girth >g, then
$$
 L_d\le R_d(g)\le 2\rho_d,
 \qquad d\rho_d=2\log(e/\rho_d),
$$
for d sufficiently large (the positive root is unique and below 1/2). In particular
$$
 \frac{2\log d-\log\log d+o(1)}d\le R_d(g)\le
 (4+o(1))\frac{\log d}{d}.
$$
The lower and upper estimates have the same sharp asymptotic order in d. No sharp leading constant is claimed; Section 4 improves the lower constant to 2. The upper estimate is valid for *any prescribed finite g at each d*, not merely for a common fixed g; the required orders may depend arbitrarily on d,g. Thus increasing minimum degree and girth together does not restore a uniform positive linear bound, even within connected regular bipartite graphs. The original source asks only for C4-free bipartite graphs of minimum degree at least 2.

## 1. Random priorities: exact expectation

Choose independent continuous uniform priorities T_v on [0,1]. Process every vertex in increasing priority order, retaining it exactly if it has an as-yet undominated neighbor. The union of neighborhoods of all processed vertices equals the union of neighborhoods of the retained vertices, inductively: a skipped vertex has its whole neighborhood already dominated. Hence every retained vertex has a fresh witness, and at the end every vertex with positive degree is dominated. The retained order is a legal total dominating sequence.

A vertex v is retained iff at least one of its neighbors u has v as its earliest-priority neighbor. Conditional on T_v=t, this event for u has probability (1-t)^(d(u)-1). For two different neighbors u,w of v, their other-neighbor sets N(u) minus {v} and N(w) minus {v} are disjoint: a common member z would form the four-cycle v,u,z,w,v with four distinct vertices. The sets may contain u or w in triangles, but do not overlap. Thus all these events for a fixed v are mutually independent conditional on T_v. Integrate their union probability and substitute x=1-t to get exactly b(v). Linearity gives the claimed expected length without assuming independence between vertices' retention indicators. Some outcome has at least that expectation.

For regular d, b(v)=1-I, where
$$
 I=\int_0^1(1-x^{d-1})^d\,dx
   =a\int_0^1 y^{a-1}(1-y)^d\,dy.
$$
Repeated integration by parts gives I=prod_{j=1}^d j/(j+a). Specifically B(a,d+1)=d/(a+d) B(a,d), B(a,1)=1/a, which follows from integration by parts plus B(a,d)=B(a+1,d)+B(a,d+1). For H_d=sum_{j=1}^d 1/j, the elementary estimate log(1+t)=t+O(t^2) uniformly for 0<=t<=1, and sum_j j^(-2)<=2, give log I=-a H_d+O(a^2). Expanding the exponential gives L_d=a H_d+O(a^2 H_d^2). Since H_d=log d+gamma_E+o(1), the stated asymptotic follows. The d=1 case consists of disjoint edges and gives ratio 1.

More generally if min degree delta>=1 and max degree Delta>=2, monotonicity of the integrand gives the simpler lower bound n times integral of 1-(1-x^(Delta-1))^delta. The exact degree-neighborhood formula is sharper.

## 2. Deterministic construction by conditional expectation

After exposing an ordered prefix of processed vertices, let R be the remaining set, D the already dominated vertices, and k the count retained so far. The conditional expectation of the final length under a uniform random ordering of R is exactly
$$
 \Phi(R,D,k)=k+\sum_{v\in R}\int_0^1
 \left[1-\prod_{u\in N(v)\setminus D}
 (1-x^{d(u)-1})\right]dx.
$$
Indeed every undominated u has all of its neighbors in R; otherwise a processed vertex would have dominated u, whether it was retained or skipped. Conditional on the relative random priorities of R, the same disjoint-rival proof applies. This also covers an empty set of eligible u (zero integral).

For each candidate next v in R, compute Phi(R minus {v}, D union N(v), k+indicator[N(v) not subset D]). Its average over the uniformly chosen next v equals the current Phi by the tower law. Select one maximizing this exact rational value; it cannot decrease Phi. After n iterations R is empty and Phi is the actual retained length, at least the initial expectation.

Each product can be expanded as an integer polynomial of degree at most n-1 because its rival sets are disjoint subsets of V minus {v}. Coefficients have O(n) bits (at most 2^n subset terms). Integrating termwise divides coefficient of x^i by i+1, so a common denominator can be the least common multiple of 1,...,n, with O(n log n) bits by bounding it by n!. Thus all potential computations and comparisons take polynomial bit complexity, even for irregular graphs. This is a deterministic guarantee for a concrete sequence, not merely an expected bound.

The [exact regression](../sims/grundy-priority-agent29.py), using Python standard-library rational arithmetic, compared 687 all-permutation expected values and 154 further exact conditional-expectation examples, including nonbipartite C4-free graphs, cycles and the cubic Heawood graph. All passed. It also checks the product formula for regular examples and the monotonicity of the potential at every greedy step. Isolates in test graphs are skipped and the legal-sequence count is used; the total-domination theorem requires no isolates. Computation is corroboration, not part of the proof.

## 3. Regular high-girth upper bound

Fix d>=3, g>=4 and alpha in (0,1/2) satisfying the displayed strict inequality. Take two sets A,B of N vertices and d independently uniformly chosen perfect matchings between A and B. Keep their labels 1,...,d as edge colors; their union is a d-regular bipartite multigraph. We show that with positive probability for all sufficiently large N it simultaneously has no short cycles (including parallel-edge 2-cycles), is connected, and has no incidence-free rectangle of size m by m with m=ceil(alpha N).

### 3.1 Empty rectangles are exponentially unlikely

For fixed S subset A,T subset B of size m, the image of S under a single uniform matching is a uniform m-subset of B. The probability of avoiding T is binom(N-m,m)/binom(N,m), interpreted as zero if 2m>N, and is at most (1-m/N)^m <= exp(-m^2/N). Independence across d matchings and the union bound give
$$
 \Pr(\exists S,T\text{ with no edge})\le
 \binom{N}{m}^2\exp(-dm^2/N)
 \le \exp(2m\log(eN/m)-dm^2/N).
$$
The coefficient of N in the exponent tends to 2 alpha log(e/alpha)-d alpha^2<0. Hence failure probability tends exponentially to zero.

### 3.2 Connectivity holds with probability tending to one

Every component has equal positive numbers of A and B vertices, because summing degrees on each side counts the same edges. If disconnected, some component has a vertices on each side with 1<=a<=N/2. For fixed two sets of size a, all matchings must map the first onto the second. Its probability is binom(N,a)^(-d). Summing over choices, failure is at most sum_{a=1}^{floor(N/2)} binom(N,a)^(2-d). The a=1 term is at most 1/N, and the remaining sum at most N/(2 binom(N,2)) since d>=3 and binomial coefficients increase up to N/2. Thus failure tends to zero.

### 3.3 Short-cycle exclusion has probability bounded away from zero

We include a direct factorial-moment proof so no random-graph simplicity or conditioning theorem is needed. Fix L=floor(g/2). For ell=1,...,L let X_ell count distinct colored cycles of length 2ell, including ell=1 meaning two parallel edges of different colors. For ell>=2 cycles have ell distinct vertices on each side. Adjacent edges necessarily have different colors because each color is a matching. Write c_ell for the finite number of proper colorings of the 2ell cyclic edge positions by d colors; for ell=1 take c_1=d(d-1).

The number of possible colored cycles is (N)_ell^2 c_ell/(2ell), where (N)_ell denotes the falling factorial. Each cycle has ell starting vertices in A and two directions; this action on ordered vertex/edge-color descriptions is free (for ell=1 reversing interchanges the distinct colors). If a cycle uses r_i edges of color i, those constraints are consistent disjoint pairs, and its probability is prod_i 1/(N)_{r_i}. Since sum_i r_i=2ell, this is N^(-2ell)(1+O(1/N)) uniformly over the finitely many color patterns. Therefore E X_ell tends to lambda_ell=c_ell/(2ell).

Let X=sum_ell X_ell, lambda=sum_ell lambda_ell. For any fixed integer j>=1, expand E (X)_j as the sum over ordered tuples of j distinct colored cycles. Vertex-disjoint tuples contribute lambda^j+o(1), by the same falling-factorial counts and probability product, with only O(1/N) relative error for any fixed tuple of lengths/color patterns. For overlapping tuples, consider the multigraph union of the specified colored edges, with V distinct vertices and E distinct colored edges. Inconsistent matching constraints give probability zero. Otherwise the probability is O(N^(-E)). Each union component contains a cycle, so E>=V componentwise. A component containing two distinct cycles has cycle-space dimension at least 2: two different edge sets of simple colored cycles (parallel 2-cycles allowed) give distinct nonzero binary cycle vectors, hence are linearly independent. The usual cycle-space dimension E-V+1 follows by taking a spanning tree and one fundamental cycle per non-tree edge. Thus E>=V+1 in an overlapping tuple. There are finitely many abstract union patterns at fixed d,g,j and O(N^V) embeddings for each, so all overlapping contributions are O(1/N). We obtain E (X)_j -> lambda^j for every fixed j.

For completeness, finite inclusion-exclusion (Bonferroni inequalities for the union of the finitely many possible cycle events) sandwiches Pr(X=0) between the odd and even truncations of sum_{j>=0}(-1)^j E (X)_j/j!. First take N->infinity at any fixed truncation, then send the truncation order to infinity. The two bounds both tend to exp(-lambda)>0. Thus the absence of all cycles of length at most g, including the 2-cycles, has limiting positive probability. Since the graph is bipartite and has no loops, excluding length 2 makes it simple; excluding the other listed lengths gives girth>g.

Combining this event with the two failure probabilities o(1) proves simultaneous existence for arbitrarily large N. There is no claim of a uniform threshold N across growing d or g.

### 3.4 Convert the rectangle bound to a Grundy bound

For any legal sequence in a bipartite graph, its subsequences on the two sides are independently legal. A one-side sequence of length at least 2m has an incidence-free m-by-m rectangle: use its first m chosen vertices and one fresh witness for each of its last m chosen vertices. These witnesses are distinct and avoid all first m vertices. Thus each one-side sequence has length at most 2m-1 in the constructed graph; summing yields gamma_gr^t<=4m-2. Divide by 2N to obtain <=2alpha+O(1/N).

For d large the positive solution rho_d of d rho=2 log(e/rho) is below 1/2 (strict monotonicity of d rho+2 log rho on rho>0). Choose alpha approaching rho_d from above and use arbitrarily large N at each fixed alpha. This gives R_d(g)<=2rho_d. Writing w=d rho_d/2 yields w+log w=log d+1-log 2. In particular w<=log d+1 for d large, and w>=log d-O(log log d) by substitution. Consequently log w=log log d+o(1), and
$$
 2\rho_d=\frac4d(\log d-\log\log d+1-\log 2+o(1)).
$$
Together with Sections 1 and 4 this proves the sharp degree order. Fixing an arbitrary finite g(d) for each d and selecting N sufficiently large proves the simultaneous growing-degree/girth assertion.

## 4. Two-block lower bound: leading constant two, even with 6-cycles

**Stronger theorem.** Every finite simple C4-free d-regular graph, bipartite or not, satisfies
$
 \frac{\gamma_{\rm gr}^t(G)}{|V(G)|}\ \ge\
 \frac{2\log d-\log\log d+o(1)}{d},
$
where the error depends only on d, not on the order or the graph. The proof uses a random reserve followed by an ordered first block and a private-witness second block. In particular, the lower leading constant in the degree-sharp infimum is 2 rather than 1.

### 4.1 Legal two-block construction and finite lower formula

First take a d-regular C4-free bipartite graph on parts A,B of equal size N. Select a random reserve S subset B by including vertices independently with probability p in (0,1). Put A0={a in A:N(a) disjoint from S}. Give all A vertices independent continuous priorities. In the first block, process A0 by increasing priority, retaining a vertex exactly when it has a fresh neighbor. No point of S is dominated by this block.

Write S_good={b in S:some a in N(b) has N(a) intersect S={b}}. For each b in S_good append one such a, with witness b. These appended vertices are distinct, outside A0, and do not dominate any other element of S. Consequently all their witnesses are fresh. The total one-side length K equals the retained first-block count plus |S_good|. If witnesses for the whole sequence a_1,...,a_K are b_1,...,b_K, then b_K,...,b_1 is a legal sequence on the opposite side, with witnesses a_K,...,a_1. Indeed a_i has no edge to b_j for j>i by freshness. Concatenate the two one-side sequences and extend to total domination if necessary, proving gamma_gr^t/(2N)>=K/N for every outcome.

Let q=(1-p)^(d-1), a0=(1-p)q. For t in [0,1], define
$
 v=tq,\quad r_t=(1-v)^{d-1},\quad
 v'=t\left(1-\frac{p}{1-v}\right)^{d-1},\quad
 R_t=\left(\frac{1-v'}{1-v}\right)^{d-1}.
$
These are well-defined since q<=1-p for d>=2. We prove the exact finite lower estimate
$
 \frac{\gamma_{\rm gr}^t}{2N}\ge
 a_0\int_0^1\frac{dt}{1/(d r_t)+(1-1/d)R_t}
 +p[1-(1-q)^d]. \tag{4.1}
$
This bound holds for every p in (0,1), and is independent of the order. The first term estimates the retained first block; the second is exact in expectation. Indeed conditional on b in S, its d neighbors have mutually disjoint sets of other B-neighbors by C4-freeness. Each neighbor is private to b in S with probability q; these events are independent, giving Pr(b in S_good)=p[1-(1-q)^d].

### 4.2 Negative association of independent nonzero blocks

We need the following elementary fact. Let X be any vector of independent Bernoulli variables, not necessarily identically distributed, and condition on at least one of them equaling 1 (an event of positive probability). The conditioned vector is negatively associated: for real increasing functions f,g of disjoint coordinate subsets, the conditional covariance is nonpositive.

To prove this, put z=Pr(X=0), F=E f, G=E g, f0=f(0), g0=g(0). Unconditionally E(fg)=FG by disjointness. Subtract the all-zero contributions and calculate
$
 \operatorname{Cov}(f,g\mid X\ne0)
 =-\frac{z(F-f_0)(G-g_0)}{(1-z)^2}\le0.
$
This remains true for deterministic individual coordinates. Independent products of negatively associated vectors are negatively associated: condition on one factor, apply the covariance inequality in the other, and then apply it to the resulting two expectations, which are increasing functions of disjoint coordinate subsets in the first factor. Iterate. In particular the probability of simultaneous increasing events on disjoint coordinate sets is at most the product of their marginal probabilities, by induction with products of nonnegative indicators. We will apply this only to independent Bernoulli blocks each conditioned to be nonzero.

### 4.3 Control of cross-branch dependence

Fix a in A, condition on a in A0 (probability a0) and its priority being t. For b in N(a), let E_b be the event that no other neighbor x of b lies in A0 with priority earlier than t. This is exactly the event b is available as a fresh witness when a is processed, because skipped vertices do not change the union of neighborhoods. For x in N(b) minus {a}, set Y_x=N(x) minus {b}. These d-1 sets have size d-1, are disjoint within this branch, and avoid N(a), by C4-freeness. Therefore their S-indicators remain independent Bernoulli(p) after conditioning on a in A0. Add to each block Y_x a private Bernoulli flag which is 1 iff x's priority is at least t, with probability 1-t. The competitor x is in A0 and earlier than a iff its augmented block has no 1; probability v=tq. The event E_b is that all d-1 augmented blocks are nonzero, giving Pr(E_b)=r_t.

For a second distinct neighbor c of a, its competing A-vertices are disjoint from those of the b branch (otherwise a and a competitor share b,c). Each of its B-sets Y_y meets each Y_x of the b branch in at most one coordinate, by C4-freeness; its priority flag belongs to a distinct vertex. Condition further on E_b. The b blocks are now independent Bernoulli blocks individually conditioned to be nonzero. All remaining coordinates outside them retain independent original distributions. By Section 4.2 the joint conditional distribution is negatively associated.

Every B-coordinate in a conditioned block has selection probability p/(1-v) (its selection implies the block is nonzero). For a competitor y in the c branch, its B-coordinates occur in distinct conditioned blocks or among independent outside coordinates, because its Y_y meets each first block at most once. Thus those coordinates are mutually independent under the conditioning, each with selection probability at most p/(1-v); its own flag is independent and still has probability 1-t. Its augmented block has probability at least v' of being all zero. The augmented blocks for different competitors in the c branch are disjoint, and the events that they are nonzero are increasing. Negative association yields
$
 \Pr(E_c\mid E_b,a\in A_0,T_a=t)\le(1-v')^{d-1}.
$
It follows that each joint event E_b and E_c has conditional probability at most r_t^2 R_t. This argument allows 6-cycles and even extensive cross-branch overlaps; it uses only the one-coordinate intersection property forced by absence of 4-cycles.

Let X count the d available witnesses for a. Conditional on a in A0 and priority t, E X=d r_t and E X^2<=d r_t+d(d-1)r_t^2 R_t. Cauchy--Schwarz on X times its nonzero indicator gives
$
 \Pr(X>0)\ge\frac{(\mathbb E X)^2}{\mathbb E X^2}
 \ge\frac1{1/(d r_t)+(1-1/d)R_t}.
$
Integrating t and summing a proves the first term of (4.1). Linearity and the legal construction finish its proof.

### 4.4 Uniform asymptotic evaluation

Write L=log d, Q=L+log L and choose q=Q/d, p=1-q^(1/(d-1)) for sufficiently large d. Thus p=O(L/d), q=O(L/d) and
$
 dp=-\log q+O(L^2/d)=L-\log L+o(1).
$
We bound R_t uniformly. The ratio v'/v for t>0 is
$
 \frac{v'}v=\left(1-\frac{pv}{(1-p)(1-v)}\right)^{d-1}.
$
At t=0 both v and v' vanish. Since 0<=v<=q, Bernoulli's inequality yields 0<=v-v'<=v(d-1)pv/((1-p)(1-v))=O(L^3/d^2), uniformly. Therefore
$
 0\le\log R_t\le (d-1)(v-v')/(1-v)=O(L^3/d)=o(1).
$
Let R_* be a uniform upper bound exp(O(L^3/d)), at least 1. The integrand in (4.1) is at least R_*^(-1) times z_t/(1+z_t), with z_t=d r_t. Also
$
 \log z_t=L-tQ+O(L^2/d)
$
uniformly in t, by expansion of log(1-tq). The derivative of the logistic function z/(1+z) with respect to log z is at most 1/4, so replacing z_t by exp(L-tQ) causes an additive O(L^2/d) error in the integral. The exact integral satisfies
$
 Q\int_0^1\frac{\exp(L-tQ)}{1+\exp(L-tQ)}\,dt
 =\log(1+d)-\log(1+\exp(-\log L))=L+o(1).
$
Multiplying the first term by d, the errors from R_*^(-1), the logistic approximation and a0 d=(1-p)Q rather than Q are O(L^4/d)+O(L^3/d)+O(L^2/d)=o(1). Thus its contribution is at least L+o(1). For the second term, (1-q)^d<=exp(-Q)=1/(dL), so its contribution after multiplication by d is L-log L+o(1). This proves the claimed bound with graph-uniform error.

### 4.5 Nonbipartite graphs, algorithms and validation

For an arbitrary simple d-regular C4-free G, form its bipartite double cover with two copies of V(G), and edge a_i b_j iff ij is an original edge. This cover is d-regular and C4-free: two distinct original vertices with two common neighbors would form a 4-cycle, and loops are absent. A legal one-side sequence in the cover is precisely a legal total-domination sequence prefix of G, with the corresponding original witnesses. It extends to total domination. Applying the same construction to a part of size |V(G)| proves (4.1) and the asymptotic lower bound for all G (no connectivity assumption on the cover is needed).

The reserve and rank construction is a randomized polynomial-time algorithm. A deterministic algorithm with running time 2^{O(d^3)} poly(n,bitlength(p)) achieves its expected length for rational p: expose S-indicators one at a time by conditional expectation. For each first-block vertex a, its retention expectation depends only on S-indicators within distance at most 3 from a, at most O(d^3) bits. Given those indicators, the competitors in A0 for its different neighbors are disjoint, and its expected retention over priorities is exactly the integral of 1-prod_b(1-x^{m_b}), where m_b is the number of other A0-neighbors of b. This is the elementary integer-polynomial integral of Section 2; a not in A0 contributes zero. Sum over the still unexposed local S-indicators with their exact Bernoulli weights to get the conditional expectation. Each second-block b indicator depends only on S within distance 2, and is likewise enumerated locally. Choosing the better value of each bit cannot lower the conditional expected length. Once S is fixed, choose the order of A0 by the same conditional-expectation algorithm of Section 2, restricting the processed vertices to A0. All products have polynomial rational bit complexity beyond the stated exponential factor. This is distinct from the unconditional polynomial-time algorithm of Section 2, whose finite lower bound is weaker when d grows. Rational p can approximate the asymptotic choice arbitrarily closely by continuity of (4.1); the analytic theorem does not require rational p.

The [exact two-block checker](../sims/grundy-two-block-agent29.py) enumerates reserved sets locally, integrates priority probabilities exactly where needed, and checks 675 local second-moment retention bounds, 1,860 pair inequalities, and 25,704 complete legal two-block/reverse constructions on cycles and the projective planes of orders 2 and 3. In particular the tests include 6-cycle-rich geometries rather than only trees. All passed. These checks corroborate the proof; they do not establish its asymptotic conclusions.

A scoped search on 2026-12-01 for logarithmic uniquely restricted/semi-induced matching bounds and C4-free regular Grundy total domination surfaced related approximation and matching literature (e.g. Approximating maximum uniquely restricted matchings in bipartite graphs, DOI 10.1016/j.dam.2019.04.024), but no matching two-block negative-association theorem. Priority is provisional. The lower bound's leading constant 2 and the random regular upper constant 4 leave a genuine factor-two gap.

## Status, scope and remaining questions

- This sharp-order theorem strengthens the original candidate and its irregular high-girth companion: it preserves regularity at every degree and proves a matching universal logarithmic-degree lower bound. The projective-plane construction remains useful for its explicit order exponent and algebraic structure.
- The upper bound uses a classical balanced-independent-set first moment, and the lower argument is a random-priority use of the C4-free hypothesis. No novelty is asserted for those generic techniques or the matching-cycle moment method. A dated scoped search on 2026-12-01 found Brešar--Henning--Rall (arXiv:1601.07525), the original paper's regular lower estimates of order n/d, and Perkins--Wang (arXiv:2307.13921), the related balanced independent set threshold in random regular bipartite graphs. Searches for the exact combined C4-free logarithmic Grundy-total bound, degree-sharp high-girth theorem and random-priority formula found no matching result; this is provisional, not comprehensive priority certification.
- The leading constant remains between 2 and 4, and the projective-plane leading constant between 2 and 4 in gamma_gr^t/q^(3/2). Both are distinct from the original question's negative answer. No Lean replay is asserted. The exact lower algorithm and stronger two-block construction have separate regression checkers; the upper argument is fully analytic.
