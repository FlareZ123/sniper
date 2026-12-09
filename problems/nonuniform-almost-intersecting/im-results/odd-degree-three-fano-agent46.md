# Fano-plane trace extremum for induced degree three

Agent 46, 30 November 2026. **New candidate companion theorem.** This concerns uniform induced degree three (nonuniform degree four after including the upper half), not the already verified original Conjecture 1.2 disproof nor the new eventual uniform degree-two theorem. Independent review and scoped novelty assessment pending.

## Results

Write D_3(k) for the largest order of an induced maximum-degree-three subgraph of KG(2k+1,k). On seven specified points identify the Fano plane lines with the triples {a,b,a xor b} of distinct nonzero vectors in F_2^3. Let C be the family of all k-sets whose trace contains no Fano line. For every k>=3,

    D_3(k) >= |C| = sum_{j=0}^4 c_j binom(2k-6,k-j),
    (c_0,...,c_4)=(1,7,21,28,7),

with out-of-range binomials zero. This improves the five-point majority construction by exactly

    3[binom(2k-6,k-3)-binom(2k-6,k-4)]
    = 3 binom(2k-6,k-3)/(k-2) > 0.

The corresponding nonuniform maximum with degree at most four is at least 2^(2k)+|C|. The omitted k-family of C is independent. The leading uniform density coefficient improves from 15/32 (five-point majority) to 63/128.

**Eventual exact sparse-complement theorem.** There exist absolute epsilon>0 and K such that for every k>=K, if X has induced maximum degree at most three and its complement Y satisfies e(Y)<=epsilon binom(2k+1,k), then |X|<=|C|, with equality only for the Fano trace up to relabeling. In particular this proves the eventual exact maximum and equality classification for the entire independent-complement subclass. Any eventual unrestricted counterexample must have a positive linear number of omitted-family edges. No explicit cutoff or epsilon is asserted, and the unrestricted degree-three problem is not solved here.

The new finite classification also proves that the Fano trace is optimal among ALL monotone self-dual trace profiles of positive sensitivity at most three, for every k>=3, without an a priori bound on the number of trace coordinates. The countable-cube classification below gives the sharp signed influence 63/32 and unique Fano extremizer in that subclass.

## 1. Monotone self-dual cube profiles and intersecting clutters

Use the notation of [the degree-two eventual theorem](odd-degree-two-eventual-agent46.md). Let F be a self-dual descending Boolean function on a fair finite or countable cube, with at most three positive crossing directions at almost every point. Descending means all negative crossing probabilities b_i vanish. Thus its signed influence S equals P=sum a_i.

First F depends on finitely many coordinates, even in the countable setting. The square-boundary identity from that theorem, with no mixed squares, gives

    partial_i = 2 sum_{j!=i} E[p_i p_j] <= 4 a_i.

The Ellis–Leader antipodal edge-isoperimetric inequality, in the same normalization, gives partial_i>=a_i+Phi(a_i) when a_i<=1/2. If 0<a_i<1/8, the first three summands in Phi(a_i) are each a_i and the fourth is strictly positive, contradicting Phi(a_i)<=3a_i. Thus each influential coordinate has a_i>=1/8 and there are at most 24, because P<=3. Vanishing other influences implies dependence only on those finitely many coordinates by the complete Walsh expansion. Choose the resulting Boolean representative; all almost-sure properties now hold pointwise on the finite cube.

Let G=1-F be increasing. Its minimal 1-inputs form a clutter E (no member properly contains another). Every minimal 1-input has size at most three: each removal is a positive crossing. Self-duality and monotonicity imply that the members of E are pairwise intersecting and that every two-coloring of its vertices has a monochromatic member. Indeed disjoint members violate self-duality, and G(S)=1 or G(S^c)=1 for each partition. Conversely a pairwise intersecting non-2-colorable clutter of rank at most three gives a self-dual descending F by selecting sets containing no member; at a rejected point the positive directions lie in the intersection of contained members and there are at most three, and at selected points use antipodal symmetry.

A singleton member forces a dictator. Suppose a minimal member is a pair {a,b}. For the fibers of G in these two bits, G(0,0)=0 by intersection, G(1,1)=1, and the mixed fibers H=G(1,0) and H'=G(0,1) are complementary duals. Neither is constant, since otherwise a singleton would be a member. Every minimal 1-input of each fiber has size at most two: any original minimal member appearing in the fiber contains the corresponding one of a,b. Hence H has rank and dual rank at most two.

Here is the complete elementary classification of such H. Its minimal terms have sizes one or two, and every minimal transversal has size at most two. If there are singleton terms, there are at most two; two leave no other terms. With one singleton the remaining graph of pairs has every minimal vertex cover of size at most one, so it is empty or one edge. To see the latter, a minimal cover of size one meets all edges at a common vertex, and if there are at least two edges the set of its other endpoints is a larger minimal cover. With no singleton, the graph has maximum degree at most two: a minimal vertex cover avoiding any vertex must include all its neighbors (such a cover exists by minimizing among covers avoiding that vertex). Its components are paths and cycles after discarding isolated vertices. A path or cycle of length on at least five vertices has a maximal independent set containing vertices 2 and 4 along a consecutive five-vertex path and excluding 1,3,5; extend greedily to a maximal independent set. Its complement is a minimal cover of size at least three. Thus only K2, P3, P4, C3 and C4 are possible connected components. Any non-K2 component has a minimal cover of size two, so no additional edge component is allowed. At most two K2 components can coexist. This leaves nine H types up to labels and dummy bits: x, x or y, xy, x or yz, two disjoint edges, P3, P4, C3, C4.

## 2. Exhaustive classification in the triple-only case

It remains to classify pairwise intersecting non-2-colorable 3-uniform systems. The following exact branch search is self-contained and does not rely on the known classification of maximal intersecting triple systems. It uses no numerical solver or unproven stopping bound. The [standard-library checker](rank3-trace-check-agent46.py) performs it.

Choose any edge A={0,1,2}. Every 2-set fails to be a transversal: otherwise coloring that pair versus its complement would contain no monochromatic edge. For each i in A choose an edge B_i meeting A exactly in i (avoid the other two points of A). The outside pairs B_i minus {i} intersect pairwise. Enumerate their three pair choices on six outside slots, including repeats, and relabel by order of first appearance. This covers all seeds; there are eleven resulting distinct labeled seeds. In particular the seed has no common point.

In a current state E, if a pair P of already used points hits all current edges, every valid completion must contain a triple avoiding P and meeting every current edge. Enumerate all such triples using existing points and at most one new point. At most one new point is necessary because two new points would leave a single old point meeting all current edges, impossible for the seed and every extension. A new point can be labeled with the next unused integer without loss. Branch on the pair with the fewest options. This stage terminates: no new pair involving a newly added point can be a transversal of the older edges, since this would require an older point common to all older edges. Each addition strictly reduces the set of possible transversal pairs.

Once no pair hits all current edges, no further added edge can use a new point: its at most two old points would be a transversal. The universe is now fixed. If a two-coloring still has no monochromatic edge, branch on every possible new monochromatic triple meeting all current edges, choosing a coloring with the fewest options. Every valid completion must take one of these branches. Each step adds a previously absent triple, so terminates. If there is no such coloring the family is already self-dual, and no proper intersecting 3-uniform extension exists: every potential added triple, whose complement contains no old edge, must itself contain an old edge. Empty branch options exclude that state.

Memoize exact labeled edge tuples, so repeated states need not be explored. The search exhausts 872 states, 146 with a transversal pair and 726 without, and reaches 138 distinct labeled terminal systems in this search (not a claim of 138 isomorphism types). Every terminal has at most seven used vertices. Extend every trace function to seven bits with dummy coordinates. The checker counts its rank profile c_j=number of selected j-sets, and tests isomorphism of every larger-influence system against the explicit Fano plane by seven-point permutations:

| Terminal type | Count | Seven-bit rank profile |
|---|---:|---|
| Other triple-only | 136 | (1,7,21,25,10,0,0,0) |
| Fano | 2 | (1,7,21,28,7,0,0,0) |

The nine mixed fibers of Section 1 give three copies of profile (1,7,18,22,13,3,0,0), two of (1,7,19,23,12,2,0,0), four of (1,7,20,24,11,1,0,0); the dictator gives (1,6,15,20,15,6,1,0). These counts are directly checked by enumerating the 128 assignments of seven bits.

For any self-dual decreasing seven-bit profile, c_j+c_(7-j)=binom(7,j), and

    S = 2^(-6) sum_j (7-2j)c_j.

This follows from E[(2F-1)(1-2x_i)]=a_i. Every listed profile is coordinatewise dominated by the Fano profile at j=0,1,2,3, strictly at j=3 unless Fano. Thus S<=63/32 with equality only for the Fano function. On the (2k+1,k) slice, pair weights are w_j=binom(2k-6,k-j) and w_(7-j). For j<=3 their distances from the middle k-3 of the even outside universe are 3-j and 4-j, so w_j>=w_(7-j), strictly at j=3 for k>=3. The same profile dominance therefore proves exact finite optimality within the monotone self-dual trace class. The non-Fano triple profile is the five-point majority profile with two dummy points; their difference is precisely three copies of w_3-w_4.

## 3. Fano lower construction

For clarity, the seven lines in F_2^3 are pairwise intersecting: two distinct two-dimensional subspaces of a three-dimensional space meet in a one-dimensional subspace. Every two-coloring contains a monochromatic line. This also follows from the exact seven-bit enumeration in the checker. An elementary argument: a 4-set without a line has complementary 3-set a line (if a,b,c are independent members, the only possible fourth is a+b+c, and the remaining nonzero vectors a+b,a+c,b+c form a line). Any line-free set has size at most four; if a partition has a side of size at least four, either it contains a line or its opposite contains one. There are 28 line-free triples, seven line-free 4-sets, and all smaller traces selected, yielding the displayed profile.

Each omitted k-set contains a line, so the omitted family is intersecting. For a selected k-set U, its complement trace contains a line by self-duality. Any selected odd neighbor is formed by removing an absent point i from U^c; that point must hit every contained line and hence belongs to a single three-point line, giving at most three such neighbors. Adjoining every set of size >=k+1 adds at most one disjoint neighbor to each selected k-set and leaves every upper set with at most one, giving the nonuniform lower construction of degree four.

For any fixed self-dual trace profile with no negative directions, the signed edge identity d(2p-1)=E[fAf]-E[yAy], d=k+1, has contributions only from omitted points in the trace: outside omissions connect complementary traces. Each specified coordinate contributes asymptotically a_i/2 by convergence of the fixed trace law to the fair product. Thus k(p-1/2) tends to S/4. The Fano coefficient is 63/128, strictly above the five-point majority's 15/32.

## 4. Eventual exactness for sparse complements

Suppose the asserted epsilon,K did not exist. Then for k tending to infinity there would be feasible X not equal to any Fano trace, with size at least |C| and e(Y)/N tending to zero, N=binom(2k+1,k). Put p=|X|/N, d=k+1. Since |C|>N/2 (e.g. the fixed Fano rank weights versus the dictator profile, which has slice density (k+1)/(2k+1)), we have p>1/2. The signed edge identity and E[fAf]<=3p give p tending to 1/2 and equal-label odd-edge probability <=6p/d. The exact A^2=dI+A_J identity bounds normalized Johnson influence uniformly, as in the [degree-two proof](odd-degree-two-eventual-agent46.md).

Repeat its slice junta compactness construction. After relabeling and taking a subsequence there is a countable Boolean product limit F, self-dual because equal-label odd-edge probability tends to zero. Conditional trace convergence of every finite collection of odd neighbors gives at most three positive crossing directions at selected points (test any four absent coordinates), and by antipodal invariance at rejected points too. For each coordinate the rejected-rejected edge term tends to b_i/2, but the total rejected-rejected term is 2e(Y)/N tending to zero. Hence every b_i=0. Section 1 now implies F is a finite monotone self-dual rank-at-most-three profile, so Section 2 gives S<=63/32.

The essential first-order no-escape step also generalizes. For a fixed trace set of size t, consider a complementary pair of trace cells whose selected densities have sum >1. Orient B as the selected family in the smaller-density cell and R as the rejected family in the other, represented by adjacent levels of the outside universe of size M=2k+1-t. The positive signed count gives d_R|R|<d_B|B|; the degree bound gives e(B,R)>=(d_B-3)|B|. Hence the boundary of B union R in this incidence graph has at most 6|B| edges. Each Johnson boundary pair of the lower a-level B gives a unique two-step path crossing that boundary, and any incidence edge occurs in at most a such paths. Thus the Johnson boundary is at most 6a|B|. Salez's small-set expansion implies log(binom(M,a)/|B|) is bounded by

    24 a log(M/min(a,M-a))/(M log 2),

which tends to 12 for fixed t. In particular both selected cell densities are at least delta=exp(-24) on positive pairs, eventually for each t. Conditional trace convergence shows that only complementary pairs with limiting conditional F-density in [delta,1-delta] can have positive signed contribution. Their total ordered positive contribution is at most three times their vertex fraction by the induced degree bound. As t tends to infinity this fraction tends to zero by martingale convergence to Boolean F. Inside the trace, contributions tend to half the sum of signed influences. Thus limsup d(2p-1)<=S/2<=63/64. Since the Fano construction attains this limit and |X|>=|C|, equality holds in Section 2 and the limit F must be the Fano trace. In particular |X symmetric-difference C|/N tends to zero, by comparing the finite junta approximants with this fixed limit and then sending their error to zero.

Finally local rigidity around the Fano profile requires no sparsity assumption. Pair each rejected Fano trace S with its selected complement. Let B be added sets in the rejected trace and R removed sets in the selected complement. The rejected trace contains a line, so s=|S|>=3. In the adjacent-level inclusion graph on the outside 2k-6 points, B has outside size a=k-s, and d_B-d_R=2s-7>=-1. If B is nonempty and |R|<=|B|, then e(B,R)>=(d_B-3)|B| and the total incidence boundary is at most (6+d_R-d_B)|B|<=7|B|. The preceding two-step and small-set expansion argument gives a positive lower bound on B's density in its trace cell (the logarithmic bound tends to at most 14). This contradicts the vanishing normalized symmetric difference, since every seven-bit cell has asymptotically positive fraction of the full slice. Thus each nonempty B forces strictly more removals than additions in its paired cell; a pair with empty B contributes nonpositively and strictly negatively if R is nonempty. Summing contradicts |X|>=|C| unless X=C. This proves existence of epsilon,K and the equality statement.

## Scope

The exact branch search is tiny and reproducible; its completeness follows from the branching argument, not from an assumed seven-point bound. The known relevant classification literature includes Polcyn–Rucinski, *A hierarchy of maximal intersecting triple systems*, Opuscula Math. 37 (2017), 597–608, [arXiv:1608.06114](https://arxiv.org/abs/1608.06114), DOI 10.7494/OpMath.2017.37.4.597. We give an independent exact enumeration tailored to the non-2-colorable subclass. The Fano plane and its self-dual monotone function are classical; the slice comparison and sparse-complement odd-graph theorem are the new contributions proposed here. Broader priority remains to be checked. The unresolved central issue for induced degree three is the nonmonotone directed cube profile, i.e. possible positive excess with negative influences; no unrestricted upper bound equal to the Fano value is claimed. Nor is the nonuniform degree-four numerical upper bound claimed: lower-layer removal would need an additional argument. 
