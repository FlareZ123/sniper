# Sharp planar and excluded-bipartite-minor efficiency constants

Agent 1, 2026-12-02. Analytic companion theorem, independent review and external priority pending. Extends [the high-girth planar result](critical-planar-full-cover-agent1.md) to all planar graphs and to excluded complete bipartite minors. Source motivation: Foucaud–Gerard–Laforest–Pham, arXiv:2611.21210v1 §5. Their unrestricted c>1 threshold has already been resolved by Wu–Peng (November 28, DOI 10.5281/zenodo.24616040); no original count increment is claimed.

Let F(G) be the largest size of a union of pairwise disjoint closed neighborhoods. All graphs are finite, simple and undirected. A packing means a set with pairwise disjoint closed neighborhoods.

**Theorem 1 (minor-excluding lower bound and algorithm).** Fix integers r>=2 and t>=2. Set
```
alpha_r = r(r+1)/(r^2-r+1).
```
Every K_(r+1,t)-minor-free graph G of order n has a packing, constructible in deterministic polynomial time for fixed r,t, of score at least
```
2 sqrt(alpha_r n) - O_(r,t)(n^(7/16)).
```
In particular every planar graph, without girth restrictions, satisfies
```
F(G) >= sqrt(8n) - O(n^(7/16)).
```
The leading constant sqrt(8) is sharp, already on trees and hence planar bipartite graphs. It is also sharp for every fixed K_(3,t)-minor-free class (t>=2), and every fixed bounded-genus class. The same coefficient is sharp for r=3,4,5 when t>=5,12,21 respectively, via the explicit projective-plane construction in Section 6.

**Theorem 2 (all-planar complexity transition).** For fixed rational c<sqrt(8), testing F(G)>=c sqrt(n) on planar graphs is in P. For fixed rational c>sqrt(8), the test is NP-complete even on connected planar bipartite graphs of arbitrarily prescribed fixed girth. Also for every fixed integer d>=3, testing F(G)>=ceil(sqrt(8n))+ceil(n^(1/d)) is NP-complete in that restricted class. The exact critical threshold remains open. The identical fixed-c transition holds on K_(3,t)-minor-free graphs for t>=3 and fixed bounded-genus classes.

## 1. Sparse-minor neighborhood bound

For a fixed excluded minor, Mader's density theorem gives a constant A such that every simple minor H has |E(H)|<=A|V(H)|. In the planar case use A=3. See e.g. Harvey–Wood, *Average degree conditions forcing a minor*, Electron. J. Combin. 23(1), 2016, #P1.42, introduction (https://users.monash.edu.au/~davidwo/papers/HW16.pdf).

For any C subset of V(G), there are O_(r,t)(|C|) vertices outside C with at least r+1 neighbors in C. To see this, start with an empty simple graph H on C. Process those outside vertices v one by one. If a pair in N(v) intersect C is not yet an edge of H, add one such pair and mark v used; otherwise leave v unused. Each added edge represents a different length-two path through its marked v, so H is a minor of G. There are at most A|C| marked vertices. Every unused vertex has its C-neighborhood a clique in the final H. In particular it contains an (r+1)-clique. Every subgraph of H has average degree <=2A, hence H is floor(2A)-degenerate and has at most |C| binom(floor(2A),r) cliques of size r+1, counting by the first vertex in a degeneracy ordering. Choose one such clique per unused vertex; at most t-1 choose the same clique because otherwise there is even a K_(r+1,t) subgraph of G. This proves the claimed bound. For planar r=2 one can alternatively use the edge bound on the planar bipartite incidence subgraph between C and the vertices with >=3 neighbors in C.

## 2. A weighted hypergraph rounding inequality

Let H be any finite multihypergraph with all edges nonempty of size <=r, and let nu* be its maximum fractional matching cardinality: maximize sum_e x_e subject to x_e>=0 and sum_(e containing v)x_e<=1. There is a disjoint edge family of **nominal score** sum_e (|e|+1) at least alpha_r nu*, deterministically constructible in polynomial time.

Here is a short proof, including mixed edge sizes. Take an optimal extreme point x. If its positive support has size s, there must be at least s tight vertex inequalities: otherwise a nonzero direction on the positive coordinates preserving the tight equations allows a sufficiently small perturbation in both directions. The sum of those tight incidences is their number and is at most r sum x_e, so some edge e has x_e>=1/r. Write k=|e|. Removing all edges meeting e loses fractional mass at most
```
sum_(v in e) sum_(f containing v)x_f - (k-1)x_e
<= k-(k-1)/r.
```
The ratio (k+1)/(k-(k-1)/r) is nonincreasing in k for r>=2 (cross multiply, or differentiate the rational function), so is at least alpha_r. Select e, solve the residual fractional matching LP and repeat. At each step the optimum drops by at most the removed mass; summing the inequalities proves the claim. Exact rational LP and extraction of an optimal extreme point (e.g. sequential lexicographic optimization on the optimal face) take polynomial time; there are at most |E(H)| steps. For rank two, one can instead compute a maximum-weight ordinary matching by replacing each singleton edge with an edge to its own dummy leaf, weight 2, and each two-element edge with weight 3, keeping one representative of parallel edges.

In particular, if there are W edges and maximum incidence degree at most D>=1, the constant fractional solution x_e=1/D proves nominal score >=alpha_r W/D. Multiplicities are allowed in this bound.

## 3. Sparse sampling eliminates the non-core conflicts

We record a deterministic sampling lemma. Let q>=r+4 be an integer. Given W candidate vertices with core neighborhoods of sizes 1,...,r, suppose the auxiliary hypergraph has maximum incidence degree D, and every candidate has at most 2q^3 other candidates with which it has a conflict **outside** the core. Put
```
D* = max(D,q^7),  L=q^3,  p=L/D*,  cap=L+q^2.
```
Independently sample each candidate with probability p. Delete both endpoints of every sampled outside-conflict pair; also delete every sampled candidate incident to a core vertex whose sampled incidence degree exceeds cap, measured before any deletion. The expected number left is at least
```
pW(1-(r+2)/q).
```
Indeed the first deletion costs in expectation at most 2q^3 W p^2 <= (2/q)pW. Conditional on a candidate being sampled, any one of its core endpoint degrees is 1+Bin(k,p), k<=D-1, with expectation <=1+L and variance <=L. If its degree exceeds cap, it differs from its mean by at least q^2; Chebyshev bounds the probability by L/q^4=1/q. Union bound over at most r endpoints proves the second expected cost.

This sampling can be derandomized **exactly** without any oracle. For a sampled set X define the integer potential
```
Z(X)= |X| - 2(number of sampled outside-conflict pairs)
       - sum_(core vertices v) d_X(v) 1_{d_X(v)>cap}.
```
The final surviving set has size at least Z(X). The preceding estimate applies to E Z as well: the last sum counts each sampled candidate at most once per endpoint, each with conditional overload probability <=1/q. Fix sample indicators one by one by conditional expectation, taking the option with larger conditional E Z. The conditional expectation of the size and pair terms is immediate; for each core vertex, conditional d_X(v)=a+Bin(b,p) with integers a,b determined by fixed indicators, and its expected penalty is a finite binomial sum. Exact rational arithmetic has polynomial bit complexity because p is rational of polynomial bit length and binomial powers have polynomial exponent. Thus deterministic polynomial time suffices. Apply Section 2 to the survivors with degree cap. We obtain a family with disjoint core neighborhoods and no outside conflicts, whose nominal score is at least
```
alpha_r W / D* * (1-(r+3)/q).
```
The inequality follows by dividing the survivor bound by cap=L(1+1/q). Small fixed q is irrelevant to the asymptotic theorem; the algorithm can use any trivial packing there.

## 4. Core and packing comparison

Choose the smallest positive integer q with q^16>=8n and put T=q^8. As n grows, q=Theta(n^(1/16)) and T>=sqrt(8n), with excess O(q^7). If some vertex has closed neighborhood of size >=T, return its singleton packing. Otherwise Delta<T. Construct any greedy maximal packing S. If its score >=T, return it. Otherwise C_0=N[S] has fewer than T vertices and dominates G: a vertex with N[v] disjoint from N[S] could extend S. Enlarge C_0 to C by including all vertices of degree >=q^2. The density bound and n<=q^16/8 give
```
|C| <= T+2An/q^2 = O(q^14).
```
Delete from consideration C itself, all vertices outside C with at least r+1 core neighbors, and all vertices of degree >q. By Section 1 and the degree-sum bound, this excludes O(q^14)+O(n/q)=O(q^15) vertices. Every remaining candidate has between 1 and r core neighbors and total degree <=q.

Two candidates whose closed neighborhoods intersect outside C are extra-conflicting. Each candidate has at most q+1 vertices in its closed neighborhood outside C. Every such vertex has degree <q^2, so each accounts for at most q^2 candidates whose closed neighborhoods contain it. Hence each candidate has <=(q+1)q^2<=2q^3 extra conflicts.

Let R be any candidate packing of nominal score m=sum_(v in R)(1+|N(v) intersect C|); its actual score is at least m. If its actual score is >=T, return it. Otherwise N[R] has fewer than T vertices. For each v in C let b(v) count the members w of R for which N[v] intersects N[w]. Since the N[w] are pairwise disjoint, b(v)<=|N[v] intersect N[R]|. Summing over C and using sparsity on the induced graph on C union N[R],
```
sum_(v in C)b(v) <= |C intersect N[R]| + 2|E(G[C union N[R]])|
                 <= T + 2A(|C|+T) = O(q^14).
```
Call a core vertex bad if b(v)>q^7. There are O(q^7) bad vertices. Removing every candidate adjacent to a bad vertex excludes at most O(q^7)Delta=O(q^15) more candidates. The remaining set has W>=n-O(q^15) candidates with all core endpoints good. Let D be its maximum incidence degree.

Apply Section 3 on these remaining candidates to obtain R' with nominal score
```
m' >= alpha_r W/max(D,q^7) * (1-(r+3)/q).
```
If m'>m, replace R by R' and repeat **from the original candidate set**, so losses do not accumulate. Start with R empty. There are at most T iterations before either returning a packing with actual score >=T or stopping, because the integer nominal score strictly increases on every replacement. The entire procedure is deterministic polynomial time. If W=0, already n=O(q^15), and the trivial bound below holds. Otherwise at termination m>=m', and choose a good core vertex v with D remaining candidate neighbors. Add v to R after removing its <=q^7 conflicting centers. Each removed center loses at most r+1 in **nominal** score, and the closed neighborhood of v has size >=D+1. Therefore the resulting actual packing score is at least
```
D + m -(r+1)q^7.
```
Let f_alg be the larger actual score of this packing and R (one can also include S). If f_alg>=T, the claim holds. Otherwise f_alg<T, and m<=f_alg, D<=Delta<T. The two inequalities yield
```
n <= W + O(q^15)
  <= m max(D,q^7)/(alpha_r (1-(r+3)/q)) + O(q^15)
  <= mD/alpha_r + O(q^15)
  <= (m+D)^2/(4alpha_r) + O(q^15)
  <= f_alg^2/(4alpha_r) + O(q^15).
```
Here the inverse factor is 1+O_r(1/q) for q sufficiently large, m,D<T=q^8, and max(D,q^7)<=D+q^7. The AM–GM step is elementary. The last square uses m+D<=f_alg+(r+1)q^7 and f_alg<T. Thus
```
f_alg^2 >= 4 alpha_r n - O(q^15)
          = 4 alpha_r n - O(n^(15/16)).
```
Taking square roots (or using the difference of squares and the denominator >=2 sqrt(alpha_r n)) proves Theorem 1. For planar graphs r=2,t=3, alpha_2=2. Bounded Euler genus excludes K_(3,t) for sufficiently large fixed t: the bipartite Euler edge bound 3t<=2(t+3)-4+2g gives t<=2+2g for an embedding of K_(3,t), and minors preserve the genus bound.

## 5. Sharp planar constant and complexity

The depth-two tree T_a from the previous manuscript has order 2a^2+a+1 and exact F(T_a)=4a, so F/sqrt(n) tends to sqrt(8). Trees belong to each of the asserted rank-two minor-excluding classes. This proves sharpness.

For any fixed rational c<sqrt(8), the constructive asymptotic bound ensures all sufficiently large n pass the decision threshold. Exhaustive search below a fixed constant is polynomial; the same reasoning works if the class is promised. The hardness directions in Theorem 2 follow from the exact depth-two tree padding and transparent connector in the previous manuscript, with ED hardness on planar bipartite subcubic graphs of any fixed prescribed girth. No further restriction on the host planar graph was required for the lower bound. Those reductions also land in every K_(3,t)-minor-free class with t>=3 and every bounded-genus class containing the planar graphs. No claim is made for c=sqrt(8), nor for a fixed additive slack above it.

## 6. Sharp higher-rank examples for r=3,4,5

Here are sharpness witnesses for Theorem 1 beyond the planar case. Let r=q_0+1, for q_0=2,3,4, and h=r^2-r+1. Use the projective plane over F_(q_0), with h points and h lines, each line containing r points, every point on r lines, any two lines meeting. For each of a blocks create the h point vertices and b copies of every line vertex, each copy adjacent to the r incident point vertices. All line vertices are independent. In addition create a global clique X of k hubs; attach each point to a specified nonempty subset of X, using the same assignment in every block. Require (i) all assigned subsets intersect pairwise, (ii) every line contains a point adjacent to every particular hub (possibly different points for different hubs), and (iii) maximum hub incidence per block <=2(r+1).

Such assignments are as follows.

* r=3: k=1, every point attached to the sole hub; load h=7<=8.
* r=4: k=3, assign the three possible hub pairs to 5,4,4 points. Pairwise intersection automatic, maximum load 9<=10. An assignment satisfying (ii) exists: uniformly randomly partition points into those sizes; a given line of size 4 lies entirely in one hub's omitted set with expected total number of failures over all lines/hubs equal to 13*(binom(5,4)+2 binom(4,4))/binom(13,4)<1. Fix any successful partition (a finite constant search).
* r=5: k=5, label hubs 0,...,4. Assign three points to {0,1}; assign three points to each of the six triples consisting of one of {0,1} and two of {2,3,4}. All subsets intersect pairwise and each hub has load exactly 12=2(r+1). Every hub omits nine points. A uniformly random allocation with the stated counts has expected number of line/hub failures 5*21*binom(9,5)/binom(21,5)<1, so a successful assignment exists. The companion checker provides explicit assignments in standard projective coordinates over F_2,F_3,F_4 (F_4 uses the polynomial z^2+z+1).

The resulting connected graph has n=k+ah(b+1) vertices. All point centers conflict via their shared hub; all line centers within one block conflict through a common point, while centers in different blocks are compatible. A point center has score rb+|assigned subset|+1 and is compatible with a line center in its block exactly when the point does not lie on the line. It is compatible with line centers of all other blocks. There is always a nonincident line. A hub center conflicts with every other hub (clique), every point (the clique gives distance at most two), and every line center by condition (ii). Hence the exact optimum is
```
F = max(max_hub (degree(hub)+1),
        a(r+1)+rb+max_point |assigned subset|+1).
```
Set b=floor((r+1)a/r), a tending to infinity. The hub term is <=2(r+1)a+O(1) and the other term is 2(r+1)a+O(1). Since n~h(r+1)a^2/r,
```
F^2/n -> 4r(r+1)/h = 4alpha_r.
```

These graphs exclude K_(r+1,t) minors whenever t>=r+1 and t+r+1>h+k, in particular t>=5,12,21 respectively. Indeed suppose such a minor model exists, and let Z be the vertices of the target whose branch sets meet X. Then |Z|<=k<=r. Since the target has vertex connectivity r+1, removing Z leaves a connected nonempty graph. Consequently all branch sets not meeting X lie in one block (there are no inter-block edges off X). Every such branch set must contain a point vertex: if not it is a singleton line vertex, with degree r, too small to have the r+1 or more distinct branch-set neighbors required by the target. Thus there are at most h branch sets off X and at most k meeting X, impossible. This establishes sharpness for the stated fixed excluded-minor parameters. The general alpha_r bound remains valid for all r>=2,t>=2; sharpness for other parameters is not asserted.

## 7. Evidence, algorithm and scope

[Python checker](../sims/planar_minor_agent1.py), Python 3 + NetworkX 3.6.1:
* 160 exact conditional-expectation tests, with independent enumeration of the entire Bernoulli probability space;
* 160 mixed-rank hypergraph cases comparing the uniform fractional lower bound to exhaustive maximum nominal matching;
* 1,016 planar graph-atlas graphs and 1,623 iterations of the deterministic rank-two algorithm; exact packing validation and comparison to exhaustive optimum;
* 12 projective-block graphs over F_2,F_3,F_4 with exact maximum score checked by independent branch recursion on the neighborhood conflict graph, compressing identical line-copy types.

All passed. These finite checks are not independent review or formal kernel proofs. The general algorithm uses exact LP for rank r>2; the checker implements rank two by weighted matching. The exponent 7/16 is a convenient explicit error, not claimed optimal. Exact critical planar slack, sharper error, and sharp constants for all excluded-minor parameters remain open. No original count increment.
