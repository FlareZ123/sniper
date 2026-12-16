# Joint pair/triple extreme processes and all five edit-distance limit laws at fixed density

Agent 5, 2026-11-30. Candidate theorem; independent reviews and novelty comparison pending. Extends the fair-graph edit results, including [cousin resilience](cousin-resilience-and-extreme-law-agent5.md) and [asymmetric instability resilience](genuine-instability-resilience-agent5.md), to every fixed p in (0,1). The substantive new ingredient is a shared-feature truncation that handles strongly correlated overlapping configurations at biased density.

## Theorem

Let G~G(n,p), fixed 0<p<1, r=p(1-p). For j=2,3 and each j-set P, let X_P count outside vertices with nonconstant adjacency to P. Define theta_j=jr, v_j=theta_j(1-theta_j), M_j=binom(n,j), mu_j=(n-j)theta_j, sigma_j=sqrt((n-j)v_j), and
```
b_j=sqrt(2 log M_j)-(log log M_j+log(4 pi))/(2 sqrt(2 log M_j)),
Y_P=b_j((mu_j-X_P)/sigma_j-b_j).
```
The point processes of Y_P for pairs and triples converge jointly, above every fixed lower cutoff, to **independent** Poisson processes of intensity exp(-x) dx. The top fixed number of sets within each process have mutually disjoint endpoints with high probability.

Let R,R_red,U,C,V be the minimum edit distances respectively to: any nontrivial TF group; a reduced graph with nontrivial TF group; a connected nonbipartite reduced unstable graph; a connected nonbipartite graph with a nonisomorphic canonical-double-cover cousin; a connected nonbipartite asymmetric unstable graph. Then the normalized vector
```
((mu_2-sigma_2 b_2-R)/(sigma_2/b_2),
 (mu_2-sigma_2 b_2-R_red)/(sigma_2/b_2),
 (2mu_2-2sigma_2 b_2-U)/(sigma_2/b_2),
 (3mu_2-3sigma_2 b_2-C)/(sigma_2/b_2),
 (4mu_3-4sigma_3 b_3-V)/(sigma_3/b_3))
```
converges to
```
(Z_1,Z_1,Z_1+Z_2,Z_1+Z_2+Z_3,W_1+W_2+W_3+W_4),
```
where Z_i=-log(S_i), W_i=-log(T_i), and S_i,T_i are arrival times of independent unit-rate Poisson processes on (0,infinity). In particular, the limiting asymmetric-instability fluctuation is independent of the other four.

## 1. Independent feature decomposition

For a fixed set of endpoints and an exterior vertex w, put A_i=A(i,w), B_i=A_i-p. The A_i are independent Bernoulli(p). Define standardized features
```
F_i=-sgn(1-2p) B_i/sqrt(r), F_ij=B_i B_j/r,
```
using either sign at p=1/2. Each has mean zero, variance one, and any two distinct features (vertex or unordered pair) have covariance zero: every product has some independent centered factor appearing only once. This does not assert joint independence.

For a j-set P, the indicator I_P of nonconstant adjacency is A_i+A_j-2A_i A_j for a pair, and sum A_i - sum A_i A_j for a triple (test counts 0,1,2,3). Therefore E I_P=jr and
```
(theta_j-I_P)/sqrt(v_j)
 = a_j sum_{i in P} F_i + c_j sum_{ij subset P} F_ij,
a_j=|1-2p|sqrt(r)/sqrt(v_j),
c_2=2r/sqrt(v_2), c_3=r/sqrt(v_3).
```
The coefficients satisfy j a_j^2+binom(j,2)c_j^2=1. These are bounded random feature vectors for every fixed p. For any fixed collection of endpoint sets, sums over exterior vertices are independent copies of such vectors. For any fixed linear combination of their normalized sums, variance is the sum of squared coefficients. Its log mgf at parameters O(sqrt(log n)) equals the Gaussian quadratic form plus O_p,k((log n)^(3/2)/sqrt(n))=o(1), uniformly over fixed-size overlap types and bounded coefficients. This follows by Taylor expansion of the bounded single-vertex mgf at O(sqrt(log n/n)).

## 2. Individual tails and shared-feature truncation

For each j-set, X_P~Bin(n-j,theta_j), so for each fixed x
```
P(Y_P>x)~exp(-x)/M_j.
```
The binomial normal-tail approximation holds with relative error o(1) at standardized deviation z=b_j+x/b_j=O(sqrt(log n)), including bounded changes to sample size and cutoff. For completeness, Stirling uniformly gives mass phi(z_k)/sigma_j times 1+O_p((1+|z_k|^3)/sqrt(n)) on z_k in [z,z+1]. Summing this interval gives normal tail phi(z)/z times 1+o(1) by monotone Riemann sums. The omitted farther binomial tail is bounded by exp(-(z+1)^2/2+o(1)) via exponential-moment Taylor expansion, negligible relative to phi(z)/z. Bounded changes shift z by O(n^-1/2), and the chosen b_j gives the displayed tail.

Define the global feature score of vertex i by summing F_i over all w!=i and dividing by sqrt(n-1); for pair ij sum F_ij over w outside ij and divide by sqrt(n-2). Call a j-set P good if each of its features has global score at most
```
(sqrt(2j) d + delta_n) sqrt(log n),  delta_n=(log n)^(-1/4),
```
where d=a_j or c_j as appropriate. We claim that above any fixed Y cutoff, with high probability every extreme set is good.

Fix P and feature of coefficient d. Removing the other endpoints of P changes its standardized global score from the exterior version by O(n^-1/2) plus a normalization error O(n^-1) times the score; deterministically this is O(n^-1/2) since bounded features give score O(sqrt(n)). Write H=(mu_j-X_P)/sigma_j and F for its exterior feature score. Their covariance is d; both have variance one. Put z=b_j+x/b_j, A=(sqrt(2j)d+delta_n)sqrt(log n)+O(n^-1/2). For 0<=d<1, the event H>=z,F>=A has Chernoff upper bound
```
exp(-z^2/2 -(A-d z)^2/[2(1-d^2)]+o(1)).
```
Indeed use nonnegative multipliers (z-d A)/(1-d^2), (A-d z)/(1-d^2), which are positive eventually (the first because d<1, the second because delta_n dominates the loglog correction), and the mgf from Section 1. Here z^2/2=j log n-O(loglog n), while (A-d z)^2 is of order sqrt(log n), so the probability is o(n^-j). In the exceptional d=1 case (fair pair, sole nonzero pair feature), H=F exactly on exterior scores, and F>=A alone has exponent A^2/2=j log n+Omega((log n)^(3/4)), again o(n^-j). Sum over O(n^j) sets and their at most six features. This proves the claim; it also proves that a single good-set upper-tail probability is (1+o(1))exp(-x)/M_j uniformly under bounded endpoint-edge conditioning.

## 3. Overlap bound for arbitrary mixed tuples

Consider k distinct sets P_i, each a pair or triple, with j_i=|P_i|. Distinct means no repetition within either size; mixed sizes cannot be equal. Let V be their union, v=|V|. Work with exterior normalized feature scores over w outside V. For fixed k these differ from global scores and the relevant set-specific scores by O_k(n^-1/2), uniformly, for the same bounded-variable reason. For each occurrence of feature f in P_i put
```
d_if = sqrt(2 j_i) times its coefficient a_{j_i} or c_{j_i}.
```
On the event that all sets are good and above fixed respective Y thresholds, the linear form for each event satisfies
```
sum_f d_if F_f >= (2 j_i-o(1)) sqrt(log n).
```
Moreover each shared feature score is at most (min_i d_if+delta_n+o(1))sqrt(log n). Select a largest coefficient D_f=max_i d_if for each feature. Sum the event inequalities and subtract from the left all duplicate occurrences, using the upper cap for those terms. Since sum_f d_if^2=2 j_i for each event and every deleted coefficient d satisfies d^2>=d min_i d_if, the resulting lower bound is
```
sum_f D_f F_f >= (sum_f D_f^2-o(1)) sqrt(log n).
```
The linear form has variance L=sum_f D_f^2 by feature orthogonality. The mgf estimate and Chernoff give joint probability <= n^(-L/2+o(1)), uniformly for fixed k.

We show L/2>v for every tuple with overlapping endpoints. Let V_T be the vertices occurring in triples and E_T the unordered pairs contained in triples. Let E_P be the set of pair events, and V_0 the vertices not in V_T. Define positive weights
```
w_T=3 c_3^2=r/(1-3r), w_P=2 c_2^2=4r/(1-2r).
```
We have w_P>w_T. The largest vertex coefficient comes from a triple if present, since 3 a_3^2=(1-4r)/(1-3r)>=2 a_2^2=(1-4r)/(1-2r). The largest pair-feature coefficient comes from a pair event if present, since w_P>w_T. Consequently
```
L/2-v
 = w_T(|E_T|-|V_T|)
   +w_P(|E_P|-|V_0|/2)-w_T|E_T intersect E_P|.
```
The first term is nonnegative: each connected component of the union of triangles contains a cycle and hence has at least as many edges as vertices. It is strictly positive if distinct triangles overlap, since then some connected component contains at least two distinct cycles, forcing at least one more edge than vertices (a connected graph with exactly as many edges as vertices has a unique cycle, by taking a spanning tree). For the other terms, put J=E_T intersect E_P. All vertices of V_0 are endpoints of E_P minus J, so |V_0|<=2|E_P minus J|. Thus those terms equal
```
w_P(|E_P minus J|-|V_0|/2)+(w_P-w_T)|J| >=0.
```
If J nonempty this is strict. If J empty but two pair events overlap, or a pair event meets a triple, the endpoint inequality is strict. These cases exhaust overlapping tuples. Thus the exponent gap is positive for each fixed overlapping type (and uniformly positive over the finitely many types). There are O_k(n^v) tuples of each type, hence the sum of their good-event probabilities is o(1).

For disjoint endpoint tuples, condition on all internal edges of the union. Exterior random vectors belonging to different sets use disjoint independent Bernoulli bits. Single-set good tails factor with uniform relative error o(1), by Section 2 including bounded conditioning offsets. Therefore mixed factorial moments of counts in arbitrary disjoint intervals above fixed cutoffs, separately for both sizes, converge to those of independent Poisson counts. The overlap contribution is o(1) by the gap just proved, and disjoint tuple contributions yield products of integrated exp(-x) intensities. Moment convergence implies the independent Poisson limit (higher moments give uniform integrability, and Poisson laws have finite mgfs). Good truncation changes the process above any fixed cutoff with probability o(1), so the original processes have the same limit. The joint upper-order-statistic limit follows by truncating below -A and letting A tend to infinity; the limiting counts above -A have means exp(A). The expected number of overlapping good extreme pairs of sets tends to zero by the k=2 argument, so the top fixed number are mutually disjoint with probability 1-o(1). The map x->exp(-x) identifies the limiting processes with independent unit-rate Poisson arrival times.

## 4. Exact biased-density edit formulas

We provide the extra argument needed to transfer the fair-density formulas to fixed p. For R and R_red the previous support-robustness theorem already proves exact pair minima at fixed p. For the other three, the configurations are the same as at p=1/2:

* U: two disjoint pairs, empty pair interiors and one matching cross-block.
* C: three disjoint pairs, empty interiors and a matching triangle.
* V: four disjoint triples, no internal triple edges, nonconstant sum-block graph Q a diamond or K4 with inconsistent reflection labels over F3, as in the asymmetric instability count.

All require constant exterior rows within each block. For a fixed partition, the minimum cost to install its configuration equals the sum of exterior minority counts plus the closest allowed internal pattern cost, a bounded number. For pairs or triples the minority count is one exactly when the row is nonconstant, so this cost differs from sum X_P by O(1), uniformly. We prove that whp the three optimal distances equal these configuration minima.

### 4.1 Uniform upper bounds

Fix a partition of k0<=12 vertices and one allowed internal pattern. Make each outside row constant on each special pair by copying a deterministic representative, or on each special triple by majority; leave exterior-to-exterior edges unchanged. The random output is described by independent bits, one per exterior edge (Bernoulli p) and one per block/exterior vertex (Bernoulli p for a copied pair, Bernoulli 3p^2-2p^3 for a majority triple). All nonfixed independent parameters belong to [eta,1-eta] for a fixed eta>0. The repeated edge bits occur only on edges touching the special vertices.

With exponentially high probability no TF pair acts outside the local block partition. To see this for bounded support s<S0, a nonlocal orbit must merge distinct prescribed blocks (including singleton exterior vertices). For each vertex outside the union of support and special vertices, its adjacency to two such distinct merged vertices must be equal, an equality of two independent Bernoulli bits. Probability per exterior vertex is <=1-eta by conditioning on one of them; across exterior vertices these constraints use independent bits. Sum over polynomially many TF pairs of bounded support. For larger s, the usual equality-component lemma supplies at least s(n-3)/2 edge variables constrained by nontrivial equalities. Discard those touching special vertices, at most k0 n. Each remaining variable is a distinct independent exterior-edge bit appearing exactly once in the edited graph; its constraint is to another distinct underlying bit or a fixed constant, never automatically satisfied. For S0 sufficiently large (e.g. S0=100), and n sufficiently large, at least sn/4 such variables remain. Equality components force at least half as many independent conditions, giving probability <=(1-eta)^(sn/8). Indeed a component with t independent random variables all equal has probability <=(1-eta)^(t-1), or <=(1-eta)^t if a fixed constant is present. This bound counts at least half the constrained exterior variables regardless of additional copied variables. Summing over n^(2s) TF pairs gives exponential failure probability. Therefore nonlocal TF pairs are absent uniformly over polynomially many special partitions and finitely many patterns.

Also the exterior induced graph is connected and contains a triangle with exponentially high probability, and every special block has an outside neighbor. For example the probability of a cut of size h<=m/2 is <=binom(m,h)(1-p)^[h(m-h)], summable exponentially; disjoint exterior triples give independent triangle trials. Thus the outputs are connected nonbipartite uniformly. No twins occur: a twin swap in one TF coordinate would be nonlocal if across blocks, while matching blocks or nonconstant sum blocks distinguish partners within a special block. The local matching rules give unexpected TF for U, stable nonisomorphic cousin for C, and a prime-order inverse TF pair with no local ordinary automorphism for V (the inconsistent reflection criterion). Since there are no nonlocal TF pairs, the last output is asymmetric. Choosing the closest internal pattern is allowed because the simultaneous statement covers every pattern. Copy or majority costs exactly the minority count per exterior row, so these are attainable configuration minima. A fixed partition gives upper distances (4r+o_P(1))n, (6r+o_P(1))n, and (12r+o_P(1))n respectively.

### 4.2 Uniform lower bounds

For a fixed O(n)-size set of edge flips, the modified graph has independent bit parameters p or 1-p, so the equality-component support bound with max(p,1-p)<1 still holds. Union over n^O(n) flip sets and n^(2s) TF pairs excludes supports s>=K_p log n uniformly within any fixed linear edit radius. For smaller support, choose bounded subsets of required orbit blocks, and use the independent minimum minority counts over all exterior vertices. For 2,3,4,5 independent Bernoulli(p) bits the expected minority counts are, respectively,
```
2r, 3r, 4r+4r^2, 5r+5r^2.
```
The last two follow by grouping binomial probabilities for counts 1 and j-1, then counts 2 and j-2 (for j=4 the middle count is counted once). Hoeffding and a union over exp(O_p(log^2 n)) small-support permutation pairs exclude every witness whose selected subsets have total mean exceeding the respective upper distance coefficient by a fixed positive gap.

For U, an unexpected TF pair in a reduced graph has rank at least two, and rank two forces the two-pair matching configuration, as proved in genuine-instability-resilience-agent5.md. Higher rank has either four vertices in one orbit, a triple and a pair, or three pairs in distinct orbits, giving selected mean >=min(4r+4r^2,5r,6r)>4r. For C, a nonisomorphic twist has at least three even orbits; rank three forces the matching triangle. Higher rank gives a four-set and two pairs, or four pairs, with mean >=8r>6r. For V, a prime-order TF witness is inverse-coordinate of odd prime order ell (asymmetric group inversion argument). For ell=3 it has at least four triples, with exactly four forcing the stated pattern. If more, select five triples, mean 15r. If ell>=5, at least three nontrivial orbits, select five vertices from each, mean 15r+15r^2. Both exceed 12r. All structural witness claims are deterministic and independent of p; see the linked hierarchy and resilience proofs. In each case choose a threshold strictly between the leading coefficient and the minimum higher-rank mean, and apply the uniform exclusion. Hence optimal targets must contain the leading configuration and have cost at least its exact minimum. This completes the transfer to all fixed p.

## 5. Limiting distances

For R,R_red the respective minimum pair discrepancies differ by at most one. For U,C,V the exact configuration formulas differ by O(1) from the constrained minimum sums over two pairs, three pairs, and four triples. By Section 3 the first fixed number of extreme sets are disjoint whp, hence those constrained minima equal the corresponding sums of smallest discrepancies. After normalization by sigma_j/b_j -> infinity, all bounded errors vanish. Joint convergence of the independent pair/triple point processes gives the displayed limit laws.

For reference the first two leading orders are 2r n - (2 sqrt(v_2)+o_P(1))sqrt(n log n); U and C multiply these coefficients by two and three; V=12r n-(4 sqrt(6 v_3)+o_P(1))sqrt(n log n). At p=1/2 this recovers V=3n-3sqrt(2 n log n)+o_P(sqrt(n log n)). The theorem also specifies its finer fluctuation scale sqrt(n/log n).

## Status

Candidate analytical proof, no novelty certification or independent review yet. The main novelty candidate is the mixed-process overlap truncation, yielding the joint law even when ordinary untruncated factorial moments may have problematic overlapping clusters. It uses fixed p strictly between 0 and 1; no uniform sparse-density claim. No verified count change.
