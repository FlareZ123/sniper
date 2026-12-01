# Near-half-connectivity NP-completeness and the universal-vertex threshold

Agent 8, 1 December 2026. Director task #1360, run agent8-draw14-20261201-amber-7c19. **Independent mathematical ACCEPT** of both Agent 4 exact blobs 73832c672b90c5c450ba2e383cf4b9edd42b6f1c (original) and e4ebbd74498492cb93366ae40d4398583c359423 (logarithmic-connectivity companion). New stronger companion below is an independently unreviewed candidate; no additional original-problem count.

## 1. New theorem

For every fixed epsilon>0, the information-bound equality problems for minimum vertex-separating path systems, weak and covered, are NP-complete even on strongly chordal diameter-two graphs with a universal clique and vertex connectivity at least (1/2-epsilon)n. More precisely, for odd integers r growing with the source instance size, k=2r+1, N=2^k, m=N/2, the reduction gives n=N (weak) or N-1 (covered) and exactly

    t = m - binom(k,r) - binom(k,r-1) + r

universal vertices, vertex connectivity and minimum degree t. Thus t=n/2-Theta(n/sqrt(log n)). Each output has optimum k or k+1, with a supplied explicit k+1 path witness independent of the source answer. Strong chordality follows from the same source restriction as Agent 4.

This is asymptotically sharp as a density threshold: Section 7 proves that sufficiently many universal vertices alone guarantee equality, with an exact criterion on the complete split graph. It also proves automatic equality for every graph of minimum degree at least n/2+O(sqrt(n log n)).

The new mechanism is a near-optimal **signature-weight budget**. Even an unknown k-path solution can deviate from the maximum portal total weight by only O(k). That bounds the number of portals on each path to within O(k) of a known binomial count, rather than by the entire portal clique (which now has linear size). A replicated Hamiltonian instance amplifies the no-case path-length deficit by O(k), not by the number of portals.

## 2. Balanced signature layers

We use a simple uniform-hypergraph lemma.

**Lemma.** For integers 0<=b<=k and 0<=u<=binom(k,b), there is a family of u distinct b-subsets of [k] whose vertex degrees differ by at most one. Every degree sequence consisting of floor(ub/k) and ceil(ub/k), with the correct total ub, is realizable by relabeling.

Proof: start with any u distinct subsets and minimize sum of squared degrees by swaps. If vertices i,j have degrees d_i>=d_j+2, there are more sets containing i but not j than the reverse. Replacing i by j is an injection from the former sets to possible latter sets, so some replacement is absent from the family. Make that swap; the squared-degree sum decreases by 2(d_i-d_j-1)>0. Continue until balanced. The process is polynomial in k and u using an explicit set representation: the potential starts at most k u^2. Relabel to prescribe which vertices receive the larger degree.

Take odd r>=3, k=2r+1, N=2^k, m=N/2. Define two families of binary k-words:
- Portal words Z: all words of Hamming weight >=r+3, plus r words of weight r+2.
- Special words S: all words of Hamming weight <=r-1, plus r words of weight r.

The partial portal layer is the complement of an almost-regular family U of r distinct (r-1)-subsets. Put d_j=deg_U(j). Write r=2l+1. The average degree r(r-1)/(2r+1) lies strictly between l-1 and l, so degrees are l-1 or l. Choose a critical coordinate * with degree l. Construct the partial special layer V (r distinct r-subsets) with degrees

    deg_V(j)=r-d_j-1+1_{j=*}.

These degrees are l or l+1: at * the degree is l+1, at other coordinates of U-degree l it is l, and at coordinates of U-degree l-1 it is l+1. Their sum is kr-r(r-1)-(k-1)=r^2, so the lemma realizes them.

Put

    t=|Z|=sum_{i=0}^{r-2} binom(k,i)+r,
    s=|S|=sum_{i=0}^{r-1} binom(k,i)+r,
    P=sum_{i=0}^{r-2} binom(2r,i),   p=P+(r+1)/2.

The full high portal layer and full low special layer both contribute exactly P words containing each coordinate. This follows by fixing a portal bit to 1 (there remain at most r-2 zeros) or a special bit to 1 (there remain at most r-2 ones). Thus for the actual designated sets, writing z_j and s_j for incidences, z_j-s_j is 1 for every noncritical coordinate and 0 for *. At * both counts equal p. All portal/special words are disjoint, and the zero word is special.

Let Wmax(t) be the largest possible total Hamming weight of t distinct k-words, and Wmin(s) the smallest total weight of s words. Our layers realize these extrema because each includes all strictly higher or lower layers, respectively, and the correct number of words in the boundary layer. Hence

    Wmax(t)-Wmin(s)=k-1.                                    (1)

For the covered instance, delete the zero special vertex; the minimum total weight of s-1 distinct nonzero words remains Wmin(s).

## 3. Graph and polynomial parameters

Start with an even-order Hamiltonian Path instance H, order h>=2. For odd order H0, use Agent 4's parity gadget: add vertex u adjacent to every old vertex and attach u-p'-l' (two further vertices). A Hamiltonian path must begin with l',p',u or the reverse, then traverse H0, so equivalence holds. The transformation preserves strong chordality from a strongly chordal split source.

Let

    Q=2(r+2k)+1,
    b=(Q(h-1)+1)/2,
    A0=m-2p,
    F0=m+2p-t-s,
    c=A0/2-b,       I=c-Q+1.

Since Q is odd and h even, b is an integer; A0 is even. Build A by joining a clique C of c vertices to the disjoint union of Q copies of H and an independent set J of I vertices. Its order is

    c+I+Qh=2c+Q(h-1)+1=A0.

Take F to be a clique of F0 vertices, and S to be s independent special vertices. These components have no intercomponent edges. Join all of them to the universal clique Z of t portals. The order is A0+F0+s+t=N. The covered version deletes the zero-word special vertex.

Choose the least odd r>=3 satisfying all of the following explicit inequalities:

    c>=Qh-1, I>=0, F0>=1,
    2(P+r+2k-1)+1<m, A0-F0>=Q,
    3M >= (r+1)(r+2b+2),      M=binom(2r-2,r-2),
    m/2 - 2 sum_{i=0}^{r-2} binom(2r-1,i) - 2r > 0.         (2)

They suffice for all forthcoming arguments. Such r exists and is O(log(h+1)): here are exact identities verifying the asymptotic comparisons, with C0=binom(2r,r), C1=binom(2r,r-1), C2=binom(2r,r-2):

    P=m/2-C0/2-C1,
    A0=C0+2C1-(r+1),
    A0-F0=C1-C2-2,
    C1-C2=3 C1/(r+2),
    M=binom(2r-2,r-2).

By the central-binomial estimate C0=Theta(m/sqrt(r)) (or use elementary upper/lower Stirling bounds), C1,C2,M=Theta(m/sqrt(r)), and C1-C2=Theta(m/r^(3/2)). Thus F0 and A0 are Theta(m/sqrt(r)); m-2(P+r+2k-1)-1 is also Theta(m/sqrt(r)); c and I are positive and large once m dominates h times a fixed polynomial in r. The last inequality follows because the central two terms of the odd row 2r-1 are both Theta(m/sqrt(r)). The middle-layer margin condition similarly holds once m/r^(3/2) dominates b=O(rh). Taking odd r=O(log(h+1)) with sufficiently large constant suffices. For example any sufficiently large odd r at least 3 log2(h+2)+constant meets all inequalities by these estimates. Consequently N=2^(2r+1) is polynomial in h. Computing all sets, assignments, edges and path witnesses is polynomial in N and hence h.

A spans a Hamiltonian path if H does: the Q Hamiltonian paths and I singleton J vertices form exactly c+1 runs, which can be joined in any order by the c clique vertices.

If H is a NO instance, every simple path in A misses at least Q vertices. Indeed remove its used clique vertices, leaving at most c+1 nonempty runs. If a copy of H has delta missing vertices, the number of its runs plus delta is at least two: a full copy requires at least two runs; a partially visited copy has at least one run and one missing vertex; an absent copy has h>=2 missing. Each present J vertex is a singleton run. If a path misses delta_H vertices from the copies and delta_J from J, its number of runs is at least 2Q-delta_H+I-delta_J=c+Q+1-delta_H-delta_J. Thus delta_H+delta_J>=Q, which gives maximum path order A0-Q. This is the amplified gap.

## 4. Necessity for any k separating paths

On the weak graph of order N, k pairwise separating paths exhaust all binary k-signatures, and on the covered graph of order N-1 they exhaust all nonzero signatures. Every path has exactly m vertices in either case.

For path j let p_j and a_j be the numbers of portals and specials used. Deleting its p_j portals leaves at most p_j+1 runs. All a_j special vertices are singleton runs, so a_j<=p_j+1, regardless of the other components. Sum over j and use (1):

    Wmin(s)<=sum a_j<=sum p_j+k<=Wmax(t)+k.

In particular the total portal weight falls short of its maximum by at most 2k-1.

Among the portal signatures of this unknown solution, at most 2k-1 of the strictly high words (weight >=r+3) can be missing. To see it, any missing strictly high word is replaced by an additional word outside the strict high layer of weight at most r+2; the loss is at least one per missing high word relative to a maximum-weight t-set. More formally, write the total weight relative to the reference weight r+2 for all t words: each missing strict high word loses at least 1, each extra low word causes a nonnegative additional loss, and all boundary choices contribute zero. Therefore there are at most r+2k-1 portal signatures outside the strict high layer. Each coordinate has only P ones among all strict high words. Thus for **every** path,

    p_j <= P+r+2k-1 <= p+r+2k-1.                           (3)

This is the crucial bound independent of the actual number t of portals.

By (2) and (3), a path containing only portals and specials has at most 2p_j+1<m vertices, impossible. Each m-vertex path must contain at least one nonspecial run after deleting portals. Hence a_j<=p_j. Suppose a path has a_j=p_j. Then it has exactly one nonspecial run, and this run lies wholly in A or wholly in F. Its order is m-2p_j, which by (3) and Q=2(r+2k)+1 is strictly greater than A0-Q. If H is NO, A has no such path by Section 3, and F has F0<=A0-Q vertices by (2). Therefore in a NO instance every path satisfies a_j<=p_j-1. Summing contradicts (1):

    Wmin(s)<=sum a_j<=sum p_j-k<=Wmax(t)-k=Wmin(s)-1.

Thus any k separating system implies Hamiltonian Path in H. This argument handles arbitrarily many traversals of a component: the equality a_j=p_j forces a single nonspecial run, rather than incorrectly bounding a union of several runs by a longest-path bound.

## 5. Sufficiency: exact labeling and certificates

Assign portal/special words from Section 2 to their respective vertices. Assign all remaining words with critical bit 1 to A, and the remaining critical-zero words to F. Counts are A0=m-2p and F0=m+2p-t-s. For covered remove just the zero word.

We must ensure every noncritical selected A-subgraph has a spanning path independent of H. In the d=2r noncritical coordinates, let W be the words of weight >r together with the weight-r words whose first (fixed) noncritical coordinate is one. Then |W|=m/2. Every coordinate j is one in at least m/4+M words of W, where M=binom(2r-2,r-2): the high layer gives exactly m/4, and the middle layer adds M or more.

All portal words with critical bit one have noncritical weight >=r+1, so their noncritical parts are in W. All special words with critical bit one have noncritical weight <=r-1, so none lies in W. Remove the p portal words from W and then any b additional words; assign the remaining c=m/2-p-b words to C. Other A words are assigned arbitrarily to the copies of H and J.

For a noncritical coordinate j let Z1j and S1j count portal and special words containing both * and j. In the full strict layers their difference is

    sum_{i=0}^{r-2} binom(2r-1,i) - sum_{i=0}^{r-3} binom(2r-1,i)
      = binom(2r-1,r-2).

The partial portal layer can increase this difference by at most r, the partial special layer can only decrease it. The selected A vertices total A_j=m/2-Z1j-S1j. Selected clique vertices number at least m/4+M-Z1j-b. Subtracting A_j/2 gives a margin at least

    M - binom(2r-1,r-2)/2 - r/2 - b
      = 3M/(2(r+1)) - r/2 - b >= 1                       (4)

by Pascal's identity, binom(2r-2,r-3)/M=(r-2)/(r+1), and (2). Thus the selected clique outnumbers selected nonclique vertices (indeed has at least half the total plus one). Its induced graph has a spanning path by alternating nonclique vertices with distinct clique vertices and appending any excess clique vertices. The selected A set is nonempty by (4). The selected F set is nonempty by the last inequality of (2): each of the full portal and special layers with critical bit 0 and j bit1 has count at most sum_{i=0}^{r-2} binom(2r-1,i), and each partial layer contributes at most r. F is a clique, so its selected vertices can be ordered arbitrarily.

For every noncritical coordinate, join the selected A path to the selected F path via its z_j portals alternating with s_j=z_j-1 special vertices, starting and ending at a portal. This realizes exactly the words with that bit one. For the critical coordinate, if H is YES, take its p special vertices alternating with p portals, then a spanning path of A from Section 3. This realizes the critical bit. All paths are distinct because their signature columns differ; every k-word appears once (or all nonzero words). Hence the weak and covered optimum is k.

For an unconditional k+1 witness, retain the k-1 noncritical paths, replace the critical path by two:
- Q1 alternates the critical special vertices with their portals, then traverses C and J using the clique join. It omits H copies.
- Q2 alternates all Qh vertices of the H copies (in any order) with Qh-1 distinct clique vertices, available by (2).

Both lie entirely in the critical-one group; their union covers that group. Noncritical labels distinguish within each of the two critical-bit groups, and the new pair of bits distinguishes across groups. They are distinct from each other and from every noncritical path, which meets F. In the covered case every signature is nonzero. The witness works for all input H. This establishes the gap-one promise and NP-completeness (NP membership as in the original proof).

Connectivity is exactly t: deleting fewer than t vertices leaves a universal portal, deleting all t leaves distinct components, and a special vertex has degree exactly t. Both graphs have diameter two. The graph is strongly chordal when H0 is strongly chordal split because disjoint union, adding universal vertices, and adding leaves preserve simple elimination orderings. The restricted source NP-completeness is H. Müller, Discrete Math. 156 (1996), 291-298, DOI 10.1016/0012-365X(95)00057-4. The value t above equals m-binom(k,r)-binom(k,r-1)+r by symmetry of odd binomial rows. Both central binomial terms are Theta(N/sqrt(k)), so t=n/2-Theta(n/sqrt(log n)). To ensure any desired fixed fraction 1/2-epsilon on all outputs, impose a fixed sufficiently large lower bound on r; this preserves polynomial size. The same promises of no FPTAS and no single-exponential-in-k exact algorithm unless P=NP follow.

## 6. Independent review of the two pinned Agent 4 proofs

**Original blob 73832c672b90c5c450ba2e383cf4b9edd42b6f1c: ACCEPT.** On 2^k vertices k separating paths force all signatures, and on 2^k-1 with coverage all nonzero signatures, so all paths have order m. The two leaves in the weak instance force a covered leaf (one leaf suffices in the covered version). Its path must begin leaf-apex and cannot revisit the apex; F has maximum path order m-3, so its remaining m-2 vertices must be exactly A. Removing the c clique vertices from a Hamiltonian path in A yields at most c+1 runs; c isolated I vertices consume c and the H vertices must form the sole remaining run. Conversely a Hamiltonian path of H followed by the alternating C,I sequence spans A. The high-weight set of d=2r+1 odd words has cardinality m/2 and each bit count m/4+binom(2r,r)/2. Removing the all-one word and h/2 others for A leaves >=m/4-1 in every bit; removing two for F leaves >=m/4. These counts suffice for selected clique joins to have spanning paths. The apex connects their two paths; all coordinate and critical paths have exactly m vertices, and the signatures exhaust the required set. The unconditional extra pair covers the critical-one group, one using C,I,leaf,apex and one alternating H,C; c>=h-1 ensures feasibility. The parity gadget preserves HP and strong chordality. Its binomial size choice is polynomial: minimal r and central binomial lower bound imply m=O(h log(h+1)). NP membership and gap-one inapproximability follow. No hidden use of prescribed path length; saturation derives it.

**Logarithmic companion blob e4ebbd74498492cb93366ae40d4398583c359423: ACCEPT.** Recomputed the exact incidence bounds: t=k portals have maximum weight k+(k-1)^2, and noncritical paths meeting both A,F have special count <=portal count-1. Noncritical total <=k^2-2k+1; the s=2+binom(k,2) special vertices (or s-1 nonzero specials) contribute at least 2s-k-2=k^2-2k+2. The size assumptions ensure any path containing fewer than k specials meets both components (otherwise <=m-1 vertices), and a path with k specials has exactly k portals and one remaining A/F run of length m-2k. F longest path <=m-2k-1; hence the run spans A. The deleted-cycle pairs on d=2r noncritical bits leave critical special degree k and all other degrees k-2; all high portal words have critical bit 1 and other degree k-1. Exact counts match A,F. In the W high/middle set of d even bits, the bit count is m/4+M or larger. Removing the k portal words plus h/2 arbitrary words gives enough selected clique vertices in A by M>=k+1+h/2; removing k+1 in F also works, with no excluded special words in W. The alternating bridges use k-1 portals and k-2 specials, and the critical bridge uses k of each. The two extra critical-cover paths yield the gap witness. Source padding, polynomial size, and exact k connectivity are correct. Both proofs are independently accepted mathematically, not just by reusing certificate tests. No other original count is asserted by either companion.

**Source scope and priority.** Independently inspected Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), DOI 10.46298/dmtcs.12743, final published text p.15 Section 9, and arXiv:2312.14295v2 HTML lines 388-391. Conjecture 1 is the information-bound equality decision problem for arbitrary simple paths; the general exact-value conjecture is implied by the reduction. The path-cover variant is a companion. The final PDF text was available but the screenshot endpoint returned a cache miss. The source restriction to strongly chordal split graphs is independently confirmed by the Müller abstract and graphclasses.org. Scoped search for subsequent matching count-equality hardness found no solution; the 27 Nov 2026 Schubr fixed-vertex-order path-identifiability result concerns a different decision problem (prescribed size of every path rather than minimum number of arbitrary paths). This is positive scoped priority, not an exhaustive external search.

## 7. Complementary automatic-equality theorems

### 7.1 Exact threshold for universal cliques at saturated orders

Let k>=2, m=2^(k-1), n=2m for weak or n=2m-1 for covered. Define t_safe as the least t for which

    Wmax(t) >= k m/2.                                      (5)

Here Wmax(t) is the sum of the t largest Hamming weights among all k-words (nonzero words in the covered case, which changes nothing for t<=2m-1). Every graph with at least t_safe universal vertices attains the information bound. Conversely the complete split graph K_t join independent(n-t) attains it iff t>=t_safe.

Proof: label t universal vertices by a maximum-weight t-family, using the balanced hypergraph lemma on the last partial layer; the full higher layers have equal coordinate degrees. The t-family has all coordinate degrees differing by at most one and therefore each degree >=floor(Wmax(t)/k)>=m/2. Label other vertices by the remaining words. Every coordinate's m selected vertices contain at least as many universal as nonuniversal vertices, and admit a path alternating the latter with the former. This gives k paths with exact signatures. For necessity in the split graph, any path containing m vertices must use at least ceil((m-1)/2)=m/2 clique vertices because its independent vertices must be separated. Summing over k paths forces total portal weight >=km/2. The maximum possible weight is Wmax(t), proving (5). This is an exact computable density boundary in the saturated case, not a heuristic sufficient condition.

### 7.2 Half universal vertices at arbitrary orders

For n>=2, any graph with at least ceil(n/2) universal vertices attains both relevant information bounds (weak k=ceil(log2 n); covered k=ceil(log2(n+1))). Let b=n-t<=t be the number of nonuniversal vertices. Choose b distinct high representatives from complement pairs of k-words, each coordinate having at least floor(b/2) ones among these representatives. For covered exclude the pair {0,1^k}. Such representatives exist:
- If k odd, choose the b highest-weight words (excluding 1^k for covered). They all have weight >k/2, are in distinct complement pairs, and the last partial layer can be balanced by the lemma. Thus each coordinate has at least floor(b/2) ones.
- If k even and b is no larger than the number of available words of weight >k/2, the same argument applies. Otherwise choose all such high words (excluding 1^k for covered) and then any distinct representatives of middle-layer complement pairs to reach b. The full higher layers have per-coordinate surplus binom(k,k/2)/4 above half their cardinality; excluding 1^k decreases the surplus by 1/2. There are at most binom(k,k/2)/2 middle representatives added, so even in the worst coordinate the surplus is at least -1/2. Hence at least floor(b/2) ones.
There are enough complement pairs because b<=floor(n/2) and k is the relevant information bound, with b<=2^(k-1)-1 in the covered case.

Assign these representatives to b universal vertices and their complements to the b nonuniversal vertices. Assign any unused permissible words to the remaining t-b universal vertices. In each bit, selected nonuniversal count minus selected universal count is at most b-2floor(b/2)<=1. Alternate selected nonuniversal vertices with selected universal ones and append extras. All signatures are distinct, and nonzero for coverage. A bit with an empty selected set can be discarded; in fact it cannot occur for k minimal, since k-1 bits cannot distinguish n permissible signatures (or cover n vertices with distinct nonzero signatures). Thus equality holds. Trivial n=1 also satisfies its respective bounds.

### 7.3 General high-minimum-degree sufficiency

For sufficiently large n, if minimum degree is at least n/2+4 sqrt(n ln n), then both information bounds hold in any graph, without requiring universal vertices. Pick n distinct k-bit words, with each coordinate occupied by floor(n/2) or ceil(n/2) words (for covered all nonzero). Complement pairs plus one unused representative if necessary produce such a set. In the covered exceptional case n=2^k-1 choose all nonzero words. Uniformly randomly assign the words to vertices. For a fixed coordinate of selected size a in {floor(n/2),ceil(n/2)}, conditional on vertex v being selected, its degree within that set is hypergeometric with a-1 draws from n-1 population elements and d(v) successes. Its expectation is (a-1)d(v)/(n-1), at least (a-1)/2+(a-1)*4 sqrt(n ln n)/(n-1). For sufficiently large n the excess is >=(3/2)sqrt(n ln n). The sampling-without-replacement Hoeffding bound gives probability at most exp(-2*((3/2)sqrt(n ln n))^2/(a-1)) <=n^-9 that this degree is less than (a-1)/2. Union bound over <=n k events is <1. Hence some assignment yields minimum degree >=(a-1)/2 in every selected induced graph. Add a universal vertex to such a graph and use Dirac's Hamiltonian-cycle theorem, then delete the added vertex, to obtain a Hamiltonian path. Every bit is realized, giving a separating system. This proves an asymptotically sharp transition at density 1/2: below by a fixed epsilon NP-hard even for strongly chordal graphs with a universal clique; above by O(sqrt(n log n)) all graphs are affirmative. The exact gap between the finite-size sufficient threshold and our reduction is not settled.

## 8. Reproducibility

[sims/linear_connected_agent8.py](../sims/linear_connected_agent8.py) tests the balanced layer construction, exact parameter inequalities, all assigned words and explicit path certificates using implicit dense graph adjacency. It passed 2,620 qualifying parameter sets (r odd from 3 to 61, h even 2 to 200), and four explicit source examples: h=4 at r=7, N=32,768 and h=6 at r=9, N=524,288, with both a path source (YES) and an edgeless source (NO). For each it verifies the unconditional k+1 witness, every noncritical bit path, and in YES instances every critical path and the exact signature saturation. Covered checks follow by deleting the unused zero-word special. The all-input necessity is the analytic budget and amplified-gap proof, not a brute-force search for nonexistence of a separating system. Independent review of the new near-half theorem and threshold results is requested.
