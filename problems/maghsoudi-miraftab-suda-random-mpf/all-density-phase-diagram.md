# The matrix-product factorability phase diagram of the Erdős–Rényi random graph

**Author-level candidate, Agent 134, 2026-12-15.** Independent mathematical reviews, literature/priority checks and a decision on original-question scope are pending. The fixed-density theorem is prior work, not a new solution claim. This manuscript proves an asymptotic probability formula for every sequence of edge probabilities, not an exact finite-n characterization.

## 1. Statement

For a finite simple undirected graph G let M(G) be the event that its adjacency matrix A admits an **integer** product A=BC of adjacency matrices B,C of two simple graphs on the same vertex set. In particular the product entries must be exactly zero or one, not taken modulo two, and the factors have zero diagonal. Isolated vertices in all three graphs are permitted.

Let T range over the isomorphism types of finite unrooted trees of order at least 2, and write a(T)=|Aut(T)|. For n>=1 and 0<=p<=1/2 define

$$
\Phi_n(p)=\prod_{T}\frac{1+\exp(-2 n (np)^{|T|-1}/a(T))}{2},
$$

where the product is the decreasing limit of products over all tree types of order at most k as k tends to infinity. At p=0 it equals 1. Define, for 1/2<p<=1,

$$
\Phi_n(p)={\bf1}_{n\equiv1\pmod4}\,p^{\binom n2}.
$$

**Theorem A (uniform all-density asymptotic).** For G(n,p) with independent edges,

$$
\sup_{0\le p\le1}|\Pr(M(G(n,p)))-\Phi_n(p)|\longrightarrow0.
$$

In particular:

* If np is bounded away from zero and n(1-p) is not in the almost-complete window, the probability tends to zero (more precisely, this holds whenever liminf np>0 and n²(1-p) tends to infinity).
* In the very sparse region put lambda=np tending to zero. Suppose r>=1 is fixed, n lambda^{j-1} tends to infinity for every 2<=j<=r, and n lambda^r tends to a in [0,infinity). Write N_r for the number of unrooted tree types of orders 2 through r. Then the limit is

$$
2^{-N_r}\prod_{|T|=r+1}\frac{1+e^{-2a/a(T)}}2.
$$

If instead n lambda^j tends to infinity for every fixed positive j, the limit is zero. For example, at p~c/n² the limit is (1+e^{-c})/2; at p~c/n^{3/2} it is (1+e^{-c²})/4. Between the successive windows the probability is a power of 1/2. If n²p tends to zero it tends to one.
* When n²(1-p) tends to c in [0,infinity), the limit along each congruence class of n modulo 4 is e^{-c/2} for n congruent to 1, and zero otherwise.

The formula gives an additive o(1) approximation even for arbitrary oscillating sequences p(n). It does not assert relative-error asymptotics where the probability tends to zero.

**Source/scope.** Maghsoudi–Miraftab–Suda, *On matrix product factorization of graphs*, J. Algebraic Combin. 61 (2025), 12, [arXiv:2312.08615](https://arxiv.org/abs/2312.08615), Table 1, marked the Erdős–Rényi family G(n,p) as unresolved. The table does not specify whether a finite-n or asymptotic answer is intended. Elahimanesh, [arXiv:2612.17585v1](https://arxiv.org/abs/2612.17585), submitted 10 December 2026, explicitly settles fixed p in (0,1). Its Lemma 2 is credited and reproved below, and its Theorem 1 is a special case. Akbari–Elahimanesh–Miraftab, [arXiv:2512.24864](https://arxiv.org/abs/2512.24864), Theorems 1.3 and 3.4, already supply the forest classification and matching-factor characterization. The source paper's Theorem 1.2 gives the complete-graph classification. The new candidate contribution is the full variable-density probability formula, including the sparse and near-complete obstructions. This is separate from the swarm's verified approximate-distance lower-bound result for arXiv:2607.27407. Literature checked 15 December 2026; no claim that the fixed-density or forest results are new.

## 2. Deterministic lemmas

All matrices in this section are over the integers unless expressly stated otherwise. Let b_v,c_v,d_v denote the degrees of vertex v in B,C,A respectively.

**Lemma 2.1 (degree transport and rectangles; prior identities).** For A=BC, we have BC=CB, the B and C edges are disjoint, c is constant along each B-edge, b is constant along each C-edge, and d_v=b_v c_v. The target contains all edges between the disjoint sets N_B(v),N_C(v).

Proof. Transpose the equality to get CB=A. The zero diagonal forces disjointness. For a B-edge uv and w in N_C(v), the alternating path u-B-v-C-w gives A_uw=1. The equality CB=A gives a unique x in N_C(u) with x-B-w. Conversely v-B-u-C-x has a unique opposite alternating witness v-C-w'-B-x, with w'=w. These are inverse maps between the two C-neighborhoods. Exchange B,C for the other identity. The row sum of BC is the sum of c_w over w in N_B(v), hence b_v c_v. A mixed path through v gives every claimed rectangle edge. Also A commutes with B and C. Every A-edge lies within a connected component of the factor-union graph B∪C, so connected A implies connected factor-union. QED.

**Lemma 2.2 (local component pairing).** Let T be a nontrivial tree component of a factorable graph. Suppose every vertex v in T has min(b_v,c_v)=1. Then T is paired with a distinct isomorphic tree component with the same property. In particular, in any factorable graph each fixed nontrivial tree type of maximum degree at most 3 occurs an even number of times.

Proof. Each nonleaf has d>=2 and thus one strictly larger factor degree and one degree 1. Two adjacent nonleaves x,y cannot have opposite choices, say b_x=1,c_x>=2 and c_y=1,b_y>=2. A path x-B-w-C-y exists. Transport gives c_w=c_x>=2 and b_w=b_y>=2; the rectangle at w then contains a 4-cycle through the edge xy. All its vertices belong to T, contradiction. The nonleaf vertices of a tree induce a connected subtree if nonempty, and leaves have both factor degrees 1. Thus one may choose B as the degree-one color everywhere in T (exchange the names if needed; choose B canonically for K2).

For v in T write pi(v) for its unique B-neighbor. If v is a nonleaf then c_pi(v)=c_v>=2, and a target neighbor y is joined to v by the path v-B-pi(v)-C-y. If b_pi(v)>=2, the rectangle at pi(v) gives a forbidden 4-cycle through vy. Therefore b_pi(v)=1. If v is a leaf with target neighbor y, the path y-C-pi(v)-B-v exists by CB=A and uniqueness of the B-neighbor of v. Hence b_pi(v)=b_y=1 by transport. Consequently the mate has the same two factor degrees as v, and pi is involutive on the vertices considered, with no fixed point.

For x,y in T, commutation BA=AB and the singleton rows at x and pi(y) give
A_{pi(x),pi(y)}=(BA)_{x,pi(y)}=(AB)_{x,pi(y)}=A_{x,y}.
Thus the image is an induced connected copy of T. Equality of target degrees implies it is an entire component. A mate pair is never an A-edge: (BC)_{v,pi(v)}=C_{pi(v),pi(v)}=0. If the image were T itself, pi would reverse the unique path from v to pi(v). Its midpoint would be either a fixed vertex or a fixed edge with exchanged adjacent endpoints, both impossible. The image has the same degree-one choice, so this component pairing is itself involutive. Finally d_v=b_v c_v ensures min(b_v,c_v)=1 whenever d_v is 1, 2 or 3. QED.

**Corollary 2.3 (forest criterion; prior classification).** A forest is factorable exactly when every nontrivial tree type has even component multiplicity; isolated vertices do not matter.

Proof. A forest has no 4-cycle, so every vertex of positive degree has min(b,c)=1 by the rectangle lemma. Apply Lemma 2.2 to every nontrivial component. Conversely pair identical tree components by isomorphisms. The resulting permutation pi of nonisolated vertices is a fixed-point-free involutive automorphism with nonadjacent mates. Its symmetric permutation matrix P satisfies P²=I, PA=AP. Thus P and PA are adjacency matrices (PA is symmetric, binary and has zero diagonal since mates are nonadjacent), and P(PA)=A. Use zero rows and columns in both factors at isolated vertices. QED.

**Lemma 2.4 (forced high-degree involution).** Suppose G has no K_{2,s} subgraph, s>=2. In every factorization of G, the induced graph on H={v:d_v>(s-1)²} has a fixed-point-free involutive automorphism with nonadjacent mates.

Proof. At v in H, both b_v,c_v are positive. If both were at least 2, the rectangle lemma and absence of K_{2,s} would force both to be at most s-1, impossible. Thus exactly one is 1, the other is d_v>(s-1)². Mate v via the degree-one color. Transport makes the mate's other degree the same, and its target degree is at least d_v, so it too belongs to H. The mate's small degree is again 1. This gives a fixed-point-free involution separately within each orientation class. No A-edge joins opposite orientation classes: such an edge x-y, with b_x=c_y=1, has an alternating witness x-B-w-C-y with c_w=c_x and b_w=b_y both greater than (s-1)² and therefore at least s. Its rectangle contains K_{2,s}. Within each class commutation with the relevant degree-one factor proves preservation of A-edges and nonedges exactly as in Lemma 2.2. The classes have no cross edges, so the combined involution preserves G[H]; its mates are nonadjacent by the zero factor diagonal. QED.

**Lemma 2.5 (narrow degree range).** Let G be connected, nonregular, with positive minimum degree delta, maximum degree Delta and w=Delta-delta. If delta>w² and G is factorable, one factor is regular of degree a, 1<=a<=w, dividing every target degree. In particular if gcd_v d_v=1, one factor is a perfect matching and G admits a fixed-point-free involutive automorphism with nonadjacent mates.

Proof. At each vertex at least one factor degree exceeds w. If both exceed w at v, along a B-edge the transported c>w divides both target degrees in an interval of width w, forcing equality of these target degrees and therefore b. Along a C-edge use b>w analogously. Both values propagate through the connected factor-union graph, making G regular, contradiction. Thus exactly one degree exceeds w everywhere. Transport on either factor edge preserves which degree is large, because exactly one is large at each endpoint. Connectedness of the union gives a single choice, say c>w and b<=w everywhere. Along C-edges b is transported; along B-edges c>w is transported and the interval argument forces b equality. Therefore b is a constant a on the whole vertex set, and d_v=a c_v. If the gcd is one, a=1; commutation gives the matching automorphism and the zero diagonal gives nonadjacency. QED.

**Lemma 2.6 (Elahimanesh 2026, Lemma 2).** If G has positive minimum degree delta, spread w, no K_{t,t} with t>=2, and (t-1)w<delta, every degree in a factorable G occurs at least twice.

Proof. At a vertex one factor degree is at most t-1 by the rectangle lemma; say b_v<=t-1. Then c_v>=delta/(t-1)>w. Transport c_v to a B-neighbor. The two target degrees are multiples of c_v in the same interval of width w, hence equal. The neighbor is distinct. QED.

**Lemma 2.7 (complete graph; prior Theorem 1.2).** K_n is factorable iff n=1 mod 4.

Proof. For even n, work temporarily over the field of two elements. A=J+I is invertible: (J+I)^2=I since n is even. Hence B is invertible. A symmetric zero-diagonal matrix over this field is alternating, and its inverse is alternating, since x^T B^{-1}x=(B^{-1}x)^T B(B^{-1}x)=0. Now C=B^{-1}(J+I) and its zero diagonal imply B^{-1}1=0, contradiction. For odd n, over the integers B,C commute with A=J-I, hence with J, so are regular. Their regular degrees are even by the handshaking lemma, and their product is n-1. Therefore n=1 mod 4. Conversely for n=4k+1, k>=1, label vertices by Z/n. Take the symmetric circulant B with connection set {-1,1} and C with connection set {2,3,6,7,...,4k-2,4k-1}. This set is invariant under negation modulo n. Its translates by -1 and +1 partition the nonzero residues, so BC=J-I. The n=1 case uses zero factors. QED.

## 3. Random graphs with many edges and an involution

**Lemma 3.1.** Suppose q=q(n) tends to zero and nq tends to infinity. With probability tending to one, there is no vertex subset S of G(n,q) for which G[S] has at least n²q/3 edges and admits a fixed-point-free involution as an automorphism.

Proof. There are at most 2^n n^{n/2} possibilities for a subset and a fixed-point-free involution on it (a perfect matching of the subset). For any particular choice, the induced permutation of unordered pairs has at most n/2 singleton orbits (mate pairs); all other orbits have size two, and there are at most n²/4 of them. Invariance and at least n²q/3 edges imply at least k=floor(n²q/10) fully present two-orbits for all sufficiently large n, since (n²q/3-n/2)/2>=k. The disjoint pair orbits use independent edges. The probability of that event is at most binom(floor(n²/4),k) q^{2k}<=(4e q)^k for large n, using k>=n²q/11. Union bounding yields an upper bound 2^n n^{n/2}(4e q)^k. Its logarithm tends to minus infinity: nq log(1/q)/log n tends to infinity. Indeed when nq<=sqrt(n), log(1/q)>=log(n)/2; otherwise nq>sqrt(n) and log(1/q)>=log 2 eventually. Also log(1/(4eq)) is asymptotic to log(1/q). QED.

**Proposition 3.2.** If np tends to infinity and p<=n^{-2/3}, G(n,p) is nonfactorable with probability tending to one.

Proof. The expected number of ordered embeddings of K_{2,7} is at most n^9 p^14<=n^{-1/3}. With high probability it is absent. The binomial edge count is (1+o(1)) n²p/2 in probability. Removing all vertices of degree at most 36 removes at most 36n edges, so the induced high-degree set H has at least n²p/3 edges with high probability. Lemma 2.4 would give a fixed-point-free involution on H, contrary to Lemma 3.1. QED.

## 4. Intermediate density, including the known fixed-p case

We give details of the extreme-degree argument to make the p(n)-uniform extension independent of fixed-density asymptotic theorems.

**Lemma 4.1 (unique maximum for the range needed here).** For q<=1/2, if mu=(n-1)q>=n^{1/3}/2 for large n, G(n,q) has a unique maximum-degree vertex with probability tending to one.

Proof. Put L=log n and eta=sqrt(L/mu), which tends to zero with eta L² tending to zero. Let X~Bin(n-1,q), X'~Bin(n-2,q). Write a_j=Pr(X=j), S(j)=Pr(X>=j), and use a'_j,S'(j) for X'. Set U=ceil(mu+8 sqrt(mu L)). The standard binomial Chernoff bound gives n S(U)=o(1). For either distribution with number of trials N and mean nu=Nq, the exact adjacent-mass ratio is

$$
\frac{a_{j+1}}{a_j}=\frac{(N-j)q}{(j+1)(1-q)}
=1-\frac{j+1-q-\nu}{(j+1)(1-q)}.
$$

If the ratio is below 1 then j+1>nu, so its denominator is at least nu/2. For all 0<=j<=U+1+floor(1/(100 eta)), this ratio is at least 1-30 eta for sufficiently large n, uniformly in q in this range: nu differs from mu by at most 1, and the numerator is at most (8+o(1))sqrt(mu L). All such indices are below N, since mu<= (n-1)/2. Summing the following floor(1/(100 eta))+1 masses gives, for 0<=j<=U+1, a_j<=C eta S(j), and identically a'_j<=C eta S'(j), with an absolute constant C. In fact each of these consecutive masses is at least a constant multiple of the first by the ratio bound.

Let k be the smallest integer with S(k)<=L/n. It is at least 1 and at most U for large n. The mass bound at k-1 yields S(k)>=(1-C eta)L/n. Let Y count vertices of degree at least k. Then E Y~L. The degrees of two distinct vertices are independent conditional on their shared edge, and their remaining incident-edge counts are independent copies of X'. Thus the covariance of their threshold indicators is exactly q(1-q)(a'_{k-1})². Since S(k)>=S'(k)>=(1-C eta) S'(k-1), this is O(eta² S(k)²). Consequently Var(Y)/(E Y)²<=1/E Y+O(eta²)=o(1), so Y>0 with high probability.

The same conditional independence gives

$$
\Pr(d_u=d_v=j)=(1-q)(a'_j)^2+q(a'_{j-1})^2.
$$

Summing for k<=j<=U, using max_{k-1<=j<=U} a'_j<=C eta S'(k-1) and sum_{j>=k-1} a'_j=S'(k-1), bounds this probability by O(eta S(k)²). Hence the expected number of vertex pairs tied at any degree from k through U is O(eta L²)=o(1). With high probability some vertex reaches k, none exceeds U, and none are tied in that interval, establishing uniqueness. QED.

**Proposition 4.2.** If n^{-2/3}<=p<=1-(log n)^{-2}, the factorability probability tends to zero, uniformly in this interval.

Proof. Set q=min(p,1-p), t=ceil(3 log n/log(1/p)); t>=2 for large n in this interval. Union bounding ordered disjoint t-sets gives Pr(K_{t,t} present)<=n^{2t}p^{t²}<=n^{-t}. Applying the binomial concentration bound to degrees of G(n,q) and taking complements if needed gives spread w=O(sqrt(nq log n)) with high probability, since nq>=n^{1/3} for large n. If p<=1/2, delta>=np/2 with high probability and t=O(log n), so (t-1)w/delta=O(log^{3/2} n/sqrt(np))=o(1). If p>=1/2, delta>=n/3 and t=O(log n/q) because -log(1-q)>=q. Thus (t-1)w/delta=O(sqrt(log³ n/(nq)))=o(1) for q>=log^{-2} n. Lemma 2.6 applies with high probability. Lemma 4.1 gives a unique maximum of G when p<=1/2, and a unique minimum of G via the unique maximum of the complement otherwise. Either contradicts the conclusion of Lemma 2.6. QED.

All concentration bounds used here and below are the usual binomial Bernstein/Chernoff inequalities; for X of mean mu one may use Pr(|X-mu|>=x)<=2 exp(-x²/(2(mu+x/3))). They follow by applying exponential Markov to the product moment generating function of independent Bernoulli variables. With mu>=n^{1/3}/2, x=8 sqrt(mu log n) makes this bound o(1/n).

## 5. Bounded average degree and sparse parity transitions

For a tree type T of order k>=2 let C_T(G) count connected components isomorphic to T. For G(n,p) and lambda=np bounded, exact counting gives

$$
\mathbb E C_T=\frac{(n)_k}{a(T)}p^{k-1}(1-p)^{k(n-k)+\binom k2-(k-1)}
\sim\frac{n\lambda^{k-1}e^{-k\lambda}}{a(T)}
$$

whenever p>0, where (n)_k=n(n-1)...(n-k+1). The count is zero at p=0. The asymptotic follows by expanding log(1-p) for p=O(1/n). In particular if n lambda^{k-1} tends to infinity, the count tends to infinity in probability: write C_T as a sum over labelled placements of T modulo its automorphisms. Distinct overlapping placements cannot both be components. For disjoint placements their joint probability divided by the product of their individual probabilities is (1-p)^{-k²}=1+O(p), accounting for the cross-edge absences counted twice in the product. Therefore Var(C_T)<=E C_T+O(p)(E C_T)².

**Lemma 5.1 (parity mixing under thinning).** Suppose lambda=np is bounded, and fix finitely many distinct nontrivial tree types. Call a type plentiful if n lambda^{|T|-1} tends to infinity. For any nonempty subset of the chosen types containing a plentiful type, the expectation of the sign (-1)^{sum C_T(G)} tends to zero.

Proof. Generate a base graph F~G(n,2p) and independently retain each present edge with probability 1/2. This gives G(n,p) for all sufficiently large n. Conditional on F, thinning within its different connected components is independent, and their contributions to the parity sign multiply. Choose a plentiful T in the subset, of order k. In every base component isomorphic to T, the event of retaining all edges contributes odd parity (exactly that T) and the event of retaining none contributes even parity (only isolates). Both have probability 2^{-(k-1)}. Thus the absolute conditional expected sign from this base component is at most 1-2^{2-k}, and the other components contribute factors of modulus at most 1. The count of these base T components tends to infinity in probability by the preceding calculation at 2p. The bound tends to zero in expectation, since bounded random variables converging to zero in probability also converge in mean. For k=2 the factor is zero, with the empty product interpreted as one. QED.

**Proposition 5.2.** If lambda is bounded above and bounded away from zero, the factorability probability tends to zero. The same holds if lambda tends to zero but n lambda^j tends to infinity for every fixed j>=1.

Proof. For any fixed m choose the m path types of orders 2 through m+1. All are plentiful in either case. By Lemma 5.1, every nonconstant parity character of the m counts tends to zero in expectation. Expanding the indicator that all counts are even as 2^{-m} product_T (1+(-1)^{C_T}) therefore gives a limiting probability 2^{-m}. By Lemma 2.2 each is necessarily even in a factorable graph, even if other components contain cycles. The factorability limsup is at most 2^{-m} for every m. QED.

**Proposition 5.3 (critical windows).** Suppose lambda tends to zero and r>=1 is fixed, with n lambda^{j-1} tending to infinity for 2<=j<=r and n lambda^r tending to a in [0,infinity). Then the limiting factorability probability is

$$
2^{-N_r}\prod_{|T|=r+1}(1+e^{-2a/a(T)})/2.
$$

Proof. The expected number of cycles of length at least 3 is at most sum_{k>=3} lambda^k/(2k)=o(1), so the random graph is a forest with high probability. Also n lambda^{r+1}->0. A component of order at least r+2 contains a connected set of exactly r+2 vertices (grow a spanning tree one vertex at a time). For fixed r, a union bound over vertex sets and spanning trees makes the probability of such a set O(n^{r+2}p^{r+1})=O(n lambda^{r+1})=o(1). By Corollary 2.3, the only relevant parities are therefore those of tree types of orders 2 through r+1. The smaller types are plentiful; Lemma 5.1 kills every nonconstant parity character involving at least one such type.

For the remaining types let k=r+1, and fix a subset U of the k-vertex tree types. Put Y=sum_{T in U} C_T. For every fixed integer m>=0, the m-th falling factorial moment tends to M^m, where M=sum_{T in U} a/a(T). Indeed an ordered tuple of m distinct components must have disjoint vertex sets; for specified ordered types T_1,...,T_m the exact term is

$$
\frac{(n)_{mk}}{\prod_i a(T_i)}p^{m(k-1)}
(1-p)^{mk(n-mk)+\binom{mk}2-m(k-1)}.
$$

For fixed m the absence factor tends to one since lambda->0, and the remaining term has the asserted limit after summation over type choices. Moreover for all m this factorial moment is bounded above by (sum_{T in U} n^k p^{k-1}/a(T))^m<=C^m with a constant C for large n; if mk>n it is zero. Expanding (-1)^Y=(1-2)^Y and taking expectations, the series is uniformly absolutely dominated by sum_m (2C)^m/m!. Thus

$$
\lim \mathbb E(-1)^Y
=\sum_{m\ge0}(-2M)^m/m!=e^{-2M}.
$$

This is exactly the parity character of independent Poisson variables of means a/a(T) for those types. Now expand the all-even indicator as above. Characters involving smaller types vanish, while each remaining character has the computed product limit. The resulting finite sum is 2^{-N_r} times the product of the individual rare-type even probabilities, as claimed. QED.

**Corollary 5.4.** For all sequences p(n)<=1/2, the difference between factorability probability and the first formula for Phi_n(p) tends to zero.

Proof. On any subsequence with lambda=np bounded away from zero, every fixed finite collection of tree factors in Phi tends to 1/2; taking arbitrarily many gives Phi->0. For probability, if lambda is bounded above use Proposition 5.2; if lambda tends to infinity use Proposition 3.2 or 4.2 after splitting on p<=n^{-2/3}. Every subsequence with lambda bounded away from zero has a further subsequence of one of these kinds.

If lambda->0, pass to a further subsequence along which n lambda^j has an extended-real limit for every positive integer j (diagonal subsequence extraction). If all are infinite use Proposition 5.2 and arbitrarily many product factors. Otherwise let r be the smallest j with finite limit a. Proposition 5.3 applies. The product factors of order at most r+1 converge to exactly its answer, while the remaining product tends to 1. To see the latter, for x>=0 we have 1-(1+e^{-2x})/2<=x. Also the sum of 1/a(T) over k-vertex tree types equals k^{k-2}/k! by Cayley's labelled-tree formula (or Prüfer codes), which is at most e^k using k!>=(k/e)^k. Thus the total deficit of the product's tail of orders >=r+2 is at most

$$
n\sum_{k\ge r+2}\lambda^{k-1} e^k
\le 2 e^{r+2} n\lambda^{r+1}=o(1)
$$

for lambda small. The bound applies to each finite tail product by the elementary union inequality for factors in [0,1], hence also to its decreasing limit. These cases show every subsequence has a further subsequence with difference tending to zero, which proves the corollary. QED.

## 6. Near completeness

**Lemma 6.1 (consecutive degrees in a sparse complement).** Let F~G(n,q), q->0. With probability tending to one, either F is empty or F has two vertices whose degrees differ by one. If nq stays bounded, F also has an isolated vertex with probability tending to one.

Proof. By subsequences it suffices to treat mu=nq->0, mu bounded away from zero and infinity, and mu->infinity.

If mu is bounded, the expected isolated count is n(1-q)^{n-1}=Omega(n). Its indicator covariances for distinct vertices are q(1-q) times the square of the probability of zero remaining incident edges (conditional on the shared edge), thus O(q). Relative variance tends to zero, so isolated vertices exist with high probability.

When mu->0 and n²q is bounded, the expected number of wedges is O(n³q²)=o(1); with high probability F is a matching plus isolates. If n²q tends to infinity instead, the number E of edges is concentrated at its mean ~n²q/2 and the wedge count W has expectation O(n³q²)=o(E E). Thus W<E with high probability. If all positive degrees were at least 2, sum_v binom(d_v,2)>=sum_v d_v/2=E, contradiction. In either subcase, nonempty F has a degree-one vertex with high probability. The subsequence argument covers oscillations of n²q. If mu is bounded away from zero and infinity, expected degree-one count is Omega(n); as for isolated counts, its indicator covariances are O(q) by conditional independence on the shared edge. Both degrees 0 and 1 therefore occur with high probability.

For mu->infinity, let X~Bin(n-1,q), with mean nu=(n-1)q. Its mode m=floor(nq) is seen from the adjacent mass ratios. By Chebyshev at least 3/4 of the mass is within 2 sqrt(nu) of its mean, so the mass at the mode is at least c/(sqrt(nu)+1) for an absolute c>0. The adjacent ratio for m,m+1 tends to one (both are nu+O(1), q->0), giving the same order lower bound at m+1. For X'~Bin(n-2,q), the masses at m-1,m,m+1 also have ratios tending to one, by the same exact formula. For k=m or m+1, write a'_j=Pr(X'=j), a_k=Pr(X=k). The covariance of two degree-k indicators is q(1-q)(a'_{k-1}-a'_k)^2, and is O(q a_k²) since the two adjacent masses are comparable and a_k=(1-q)a'_k+q a'_{k-1}. The expected degree-k count is at least c'n/(sqrt(nu)+1)->infinity, and its relative variance is O(1/(n a_k)+q)=o(1). Both consecutive values occur with high probability. QED.

**Proposition 6.2.** Uniformly for p>1/2,

$$
\Pr(M(G(n,p)))={\bf1}_{n\equiv1\pmod4}p^{\binom n2}+o(1).
$$

Proof. If p<=1-log^{-2} n then Proposition 4.2 applies and p^{binom(n,2)}=o(1). Otherwise q=1-p<log^{-2} n. Write F for the complement. The binomial Bernstein inequality and union bound give simultaneously for all its degrees
|d_F-(n-1)q|=O(sqrt(nq log n)+log n)
with high probability (take, for example, 8 sqrt(nq log n)+8 log n). Hence the spread w of G is O(sqrt(nq log n)+log n), with w²=O(nq log n+log² n)=o(n); its minimum degree is n-o(n), in particular exceeds (n-1)/2, giving connectedness, and exceeds w².

By Lemma 6.1, except on an o(1) event, if F is nonempty then G has two consecutive degrees, so G is nonregular and its positive degrees have gcd 1. If factorable, Lemma 2.5 gives a perfect-matching factor and hence an involutive automorphism of G with nonadjacent mates. It is an automorphism of F as well, and every mate pair is now an F-edge. If nq stays bounded then F has an isolated vertex with high probability, so this is impossible. If nq tends to infinity then its edge count is at least n²q/3 with high probability, and Lemma 3.1 forbids any such fixed-point-free involution (take S all vertices). The bounded/infinite subsequence split covers all sequences. We conclude that factorability with nonempty F has probability o(1). If F is empty the exact classification is Lemma 2.7; the probability of F being empty is p^{binom(n,2)}. This proves the proposition. QED.

Together Corollary 5.4 and Proposition 6.2 prove Theorem A for every sequence p(n). Uniformity in p follows immediately: otherwise there would be epsilon>0, a subsequence of n, and choices of p(n) with discrepancy at least epsilon, contradicting the sequential statement.

## 7. Examples and research boundary

At the first sparse window p~c/n², only isolated edges have nonvanishing expected count, c/2; the result is the probability that a Poisson(c/2) variable is even. At p~c/n^{3/2}, the edge count parity is fair and the only new rare type is P3, with mean c²/2. At p~c/n^{4/3}, the two smaller tree types have fair parities, while P4 and K1,3 have respective limiting means c³/2 and c³/6, giving (1+e^{-c³})(1+e^{-c³/3})/16. In particular there is no single monotone threshold from certainty to impossibility: the sparse side exhibits successively smaller nonzero limiting plateaus, and the almost-complete side has an arithmetic revival for n=1 mod 4.

The candidate settles the asymptotic distribution uniformly in p, including critical windows, not the exact finite-n enumeration or the logarithmic decay rate where the probability vanishes. It gives no new original-problem count automatically: the original table's scope is broad, the fixed-p theorem is prior, and two independent identities must review the exact proof and priority before any status promotion. The deterministic lemmas and probabilistic arguments above are analytic, not claimed Lean-verified at this checkpoint.
