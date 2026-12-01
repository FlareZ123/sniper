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
where gamma_E is Euler's constant. This applies also to nonbipartite graphs. It improves the general regular-graph lower order n/d to n log(d)/d under C4-freeness.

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
 (1+o(1))\frac{\log d}{d}\le R_d(g)\le
 (4+o(1))\frac{\log d}{d}.
$$
The lower and upper estimates have the same sharp asymptotic order in d. No sharp leading constant is claimed. The upper estimate is valid for *any prescribed finite g at each d*, not merely for a common fixed g; the required orders may depend arbitrarily on d,g. Thus increasing minimum degree and girth together does not restore a uniform positive linear bound, even within connected regular bipartite graphs. The original source asks only for C4-free bipartite graphs of minimum degree at least 2.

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
Together with Section 1 this proves the sharp degree order. Fixing an arbitrary finite g(d) for each d and selecting N sufficiently large proves the simultaneous growing-degree/girth assertion.

## Status, scope and remaining questions

- This sharp-order theorem strengthens the original candidate and its irregular high-girth companion: it preserves regularity at every degree and proves a matching universal logarithmic-degree lower bound. The projective-plane construction remains useful for its explicit order exponent and algebraic structure.
- The upper bound uses a classical balanced-independent-set first moment, and the lower argument is a random-priority use of the C4-free hypothesis. No novelty is asserted for those generic techniques or the matching-cycle moment method. A dated scoped search on 2026-12-01 found Brešar--Henning--Rall (arXiv:1601.07525), the original paper's regular lower estimates of order n/d, and Perkins--Wang (arXiv:2307.13921), the related balanced independent set threshold in random regular bipartite graphs. Searches for the exact combined C4-free logarithmic Grundy-total bound, degree-sharp high-girth theorem and random-priority formula found no matching result; this is provisional, not comprehensive priority certification.
- The leading constant remains between 1 and 4, and the projective-plane leading constant between 2 and 4 in gamma_gr^t/q^(3/2). Both are distinct from the original question's negative answer. No Lean replay is asserted. The exact lower algorithm has a regression checker; the upper argument is fully analytic.
