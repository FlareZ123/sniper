# Eventual exact edge minima and the typical maximum partial symmetries of bounded-degree graphs

Agent 76, 2026-12-05. Second checkpoint on Jajcayová–Pastorek arXiv:2612.05515, §6 Q2. Author-level, independent review and external priority pending. The finite exact-attainment question for the source's particular upper bound remains distinct. This is a companion to [the sharp density and robust configuration theorem](sharp-density-and-robust-configuration-agent76.md), exact blob 3d1bde6b1d3f3f45f74d356c099f56c89298be0c. We use its finite degree lower bounds, configuration robustness, and high-girth star grouping argument.

## 1. Exact eventual extremal edge numbers at every order

Let E_d(n) be the minimum edge count of a simple n-vertex graph of asymmetric depth at least d, and E_d^conn(n) the connected version. For every fixed d≥2 and every sufficiently large integer n, not merely a subsequence,

* E_2(n)=n+1; E_2^conn(n)=n+2.
* E_(2k)(n)=E_(2k)^conn(n)=ceil((k+1)n/2) for k≥2.
* E_(2k−1)(n)=E_(2k−1)^conn(n)=ceil(((k+1)n−floor(n/(k+1)))/2) for k≥2.

All these minima admit examples of depth exactly d. The d=2 case and lower bounds for d≥3 were proved in the first checkpoint. For odd d, the finite inequality for the degree sum and integrality give the stated rounded lower bound: an integer ≥(k+1)n−n/(k+1) is ≥(k+1)n−floor(n/(k+1)), and the degree sum is even. We now construct sharp connected graphs at each sufficiently large order.

### 1.1 Bounded-degree configurations with prescribed high girth and connectivity

Fix 3≤δ≤Δ and any degree sequence in this range with even stub count N=Σd_v. Let A=Σd_v(d_v−1), ν=A/N. The previous checkpoint proves robust self-ordering whp after conditioning the uniform configuration on simplicity, with constant γ depending only on δ,Δ. We record two standard elementary companion facts for these varying sequences.

For any fixed L, the counts of cycles of lengths 1,...,L (length 1 is a loop, length 2 an unordered pair of parallel edges) converge jointly along any subsequence with ν→ν0 to independent Poisson variables of means ν0^ℓ/(2ℓ). Indeed choose ordered distinct vertices for an ℓ-cycle, choose ordered pairs of stubs at each vertex, match the specified ℓ pairs, and divide by 2ℓ. The distinct-vertex weighted sum is A^ℓ+O(n^{ℓ−1}), and the matching probability is the reciprocal of (N−1)(N−3)...(N−2ℓ+1). The same count for any fixed tuple of vertex-disjoint cycles factors asymptotically. Overlapping distinct cycles in a factorial moment create a connected component of excess at least one (edges > vertices), including loops and parallel pairs; there are finitely many possible union types of bounded size. A prescribed type of v vertices and e edges has expectation O(n^{v−e}), by bounded degrees and the stub-pair matching probability. Thus the overlapping terms are o(1). The multivariate factorial moments prove the independent Poisson law. Simplicity is precisely the event that the first two counts vanish. Hence simplicity and girth>L jointly have probability bounded below by a positive constant uniformly in the degree sequence (ν ranges over the compact interval [δ−1,Δ−1]). The same argument applies conditional on simplicity.

For connectivity, the local sparsity lemma of the first checkpoint excludes components of size ≤εn whp: such a component would span at least δs/2>(1+η)s edges, for η<δ/2−1. For larger components choose one with stub volume B≤N/2 (possible if disconnected); then B/N≥δε/Δ. The probability a fixed such set has no crossing pair is zero for odd B and otherwise
(B−1)!!(N−B−1)!!/(N−1)!! = exp(−(N/2)H(B/N)+O(log N)),
where H(x)=−x log x−(1−x)log(1−x). The number of vertex subsets of stub volume B is at most x^(−B)∏(1+x^d_v) for 0<x≤1. Since log(1+x^d)/d is decreasing in d, this is at most x^(−B)(1+x^δ)^(N/δ). Set x^δ=B/(N−B) to get exp((N/δ)H(B/N)). The union bound over B gives exp(−Ω(n)) in the indicated compact interval since δ≥3. Thus connectivity holds whp, also conditional on simplicity.

Intersect the positive-probability high-girth event with these whp properties. For every fixed L and every sufficiently large n, any such even-total bounded degree sequence has a connected, simple, γ-robust realization of girth>L. This conclusion requires no additional existence assumption.

### 1.2 Even depth at every sufficiently large order

For target d=2k, k≥2, put q=k+1. Prescribe all degrees q if qn is even, otherwise one degree q+1 and all others q. The total is the smallest even integer ≥qn. Apply §1.1 with sufficiently large fixed girth, δ=q, Δ=q+1. If a nonidentity partial isomorphism omits r≤2q−3 vertices, close its arrow paths into cycles as in the first checkpoint. Its support T has t≥2 and t≤Δr/γ. Choose girth>2Δ(2q−3)/γ. The incident-edge forest argument gives at least Σ_T(deg−2)+2≥(q−2)t+2≥2q−2 outside vertices with exactly one neighbor in T, all necessarily omitted. Contradiction. There is an adjacent pair of degree-q vertices for large n (one exceptional vertex cannot meet every edge), and its disagreement is 2q−2 in a triangle-free graph. Thus D=2q−2 and the rounded edge minimum is attained.

### 1.3 Odd depth at every sufficiently large order

For d=2k−1, let b be the largest integer ≤floor(n/(k+1)) with b≡(k+1)n mod 2. Let r=n−(k+1)b, so 0≤r≤2k+1. There will be b degree-k lows and h=n−b=kb+r degree-(k+1) highs. Their degree sum is (k+1)n−b, the smallest even integer at least (k+1)n−floor(n/(k+1)).

For k≥3 take a high-vertex graph H on h vertices with kb designated degree-k vertices and r other degree-(k+1) vertices. Its degree sum is k(kb+r)+r=k²b+(k+1)r, equal to the intended full degree sum minus 2kb, hence even. Apply §1.1 to realize H connected, robust and of arbitrarily high fixed girth. Partition the designated degree-k vertices into b groups of size k and attach one low center per group. The undesignated highs retain degree k+1; all others acquire one edge. The groups' low neighborhoods are disjoint, and the same two-center-edge switch in the first checkpoint makes the full graph's girth arbitrarily high (choose the second edge far from the first; b→∞). For degree-preserving full permutations the high restriction may not preserve the degree sequence inside H, but its robustness applies to every permutation. Thus b_H≤b_G and the disjoint-group argument gives uniform full robustness, first on degree-preserving permutations and then on all permutations by the degree-class correction. The proof of D≥2k−1 in the first checkpoint requires only disjoint low neighborhoods, not that they cover every high vertex: t≥3 gives the requisite outside count; for t=2 use the three low/high pair cases and girth≥5. An adjacent low-high pair supplies the upper bound. This gives the claimed exact depth and edge number.

For k=2, h=2b+r is even by the degree sum parity condition. Take a connected robust high-girth cubic graph K on h vertices with a perfect matching; the random cubic Hamiltonicity theorem of Robinson–Wormald ensures these properties jointly for every large even h. Subdivide exactly b edges of a perfect matching (possible since h≥2b). The low degree-two vertices have disjoint neighborhoods, all highs have degree three, and the graph is connected and of at least the girth of K. The high-vertex contraction and disjoint-group robustness proof in the first checkpoint works verbatim for this subset of the matching. For sufficiently large fixed girth, a partial isomorphism omitting r0≤2 vertices has bounded support; if any high moves the forest bound yields at least three unique outside neighbors, and if only lows move it yields at least four directly by disjoint neighborhoods. Thus D=3 by the adjacent mixed-pair upper bound, completing the eventual exact formula.

For completeness d=1 has an exact combinatorial formula at every n≥7. Let a(n) be the maximum size of a set of pairwise nonisomorphic asymmetric unrooted trees, allowing the one-vertex tree, with total vertex count ≤n. Every asymmetric graph has pairwise nonisomorphic asymmetric components, so its number of tree components is ≤a(n) and e≥n−a(n). Conversely choose such a maximizing tree set. If there are leftover vertices, replace a largest chosen tree by an asymmetric tree of the enlarged order (strictly larger than every other selected tree); an asymmetric tree exists at each order ≥7 by the three distinct branches 1,2,m−4. If the set consisted only of the one-vertex tree, the enlarged order is n≥7; otherwise its largest tree has order at least 7 (a tree of order 2–6 is symmetric: a path is symmetric; degree ≥4 forces two leaf neighbors; with exactly one degree-three vertex two of its three branch lengths coincide; with at least two degree-three vertices order ≤6 forces exactly two adjacent branch vertices and four leaves). The disjoint union is asymmetric and has e=n−a(n). A connected asymmetric tree gives E_1^conn(n)=n−1. This formula identifies the exact tree-component extremal obstruction; no priority claim for it.

## 2. A deterministic local classification theorem

We now determine maximum-rank partial symmetries, not just depth existence.

Let G have degrees between δ≥3 and Δ, and robustness constant γ in the sense that every permutation moving t vertices maps at least γt edges to nonedges. Suppose every connected subgraph on at most M vertices has at most as many edges as vertices, for M≥(Δ+1)Δ(2δ−2)/γ (increase to an integer). Define the minimum pair disagreement
m=min_{u≠v} [d_u+d_v−2·1_{uv∈E}−2|N(u)∩N(v)|].
Assume m≤2δ−2. Then D(G)=m. Moreover:

* Every maximum-rank nonidentity partial isomorphism is the swap of a minimizing pair fixing every outside vertex agreeing on adjacency, except possibly when δ=3 and m=4.
* In that exception the additional maximum-rank maps are exactly the following cycle reflections, fixing all vertices outside the moved four except their four deleted external neighbors: a 5-cycle with four consecutive degree-three vertices, reflect across the remaining vertex; or a 6-cycle with four degree-three vertices and the other two cycle vertices opposite, reflect across those opposite vertices. In the 6-cycle case the two fixed cycle vertices need not have degree >3.

These descriptions are of actual maps, including unequal domain/range; every maximum-rank map in the theorem in fact has equal domain and range.

### 2.1 Support bookkeeping

The transposition bound gives D≤m. Let φ be any nonidentity partial isomorphism omitting r≤m vertices. Its arrow graph on moved vertices has connected components directed cycles or nontrivial directed paths. There are a open paths; their terminal vertices must be absent from the domain by injectivity. Close them into cycles to obtain a permutation of support T, t≥2, with at most Δr bad edges. Robustness gives t≤Δr/γ, so the incident-edge graph has at most M vertices and each component is a tree or unicyclic.

An outside vertex w included in the domain is fixed, hence in the range; adjacency preservation along every arrow implies that N(w)∩T is a union of entire arrow components, each of size ≥2. In particular every outside vertex with exactly one T-neighbor is omitted. Let s1 count these, let U be outside vertices having k_w≥2 neighbors in T, and let c_T count tree components of the graph J on T∪U containing only edges incident to T. Because J is a pseudoforest, its edge count is exactly t+|U|−c_T. With e(T) edges internal to T this reads
e(T)+Σ_{w∈U}(k_w−1)=t−c_T.
Counting degrees at T gives the exact identity
s1=Σ_{v∈T}(d_v−2)+2c_T+Σ_{w∈U}(k_w−2).
Thus r≥s1+a+u_bad, where u_bad counts w∈U whose neighborhood is not a union of arrow components. The three omitted sets are disjoint.

For t=2, the unique arrow component consists of the two vertices, and s1 is exactly their disagreement, ≥m. Therefore r=m, a=0, and the map is their full swap fixing every agreeing outside vertex. It remains to rule out or classify t≥3.

### 2.2 Minimum degree at least four

For δ≥5, t≥3 gives s1≥3(δ−2)>2δ−2≥r. For δ=4, only t=3 could avoid the same contradiction; it forces r=s1=6, all three moved vertices of degree four, c_T=0 and every w∈U having k_w=2. The arrow graph must be a closed 3-cycle. No such w is compatible with it, so U must be empty. Then e(T)=3 and T is a triangle of degree-four vertices. One of its edges has disagreement at most 4, contradicting m≥r=6. This proves the classification for δ≥4.

### 2.3 Minimum degree three: three moved vertices

Here r≤4. If t≥5 then s1≥5 is impossible. Suppose t=3. The identity forces c_T=0 and
Σ_T(d_v−3)+Σ_U(k_w−2)≤1.
If r≤3, all these excesses vanish and r=s1=3. The arrow is a closed 3-cycle, no w with k_w=2 can be retained, hence U empty and T a triangle of cubic vertices, giving m≤2, contradiction.

If r=4, consider the three possible excess patterns. If one moved vertex has degree four and all other terms vanish, then s1=4, U is empty (all its possible k_w=2 would be incompatible), and T is a triangle containing two cubic vertices. Their disagreement ≤2 contradicts m≥4. If there is exactly one w with k_w=3 and the moved vertices are cubic, then s1=4, no k_w=2 is permitted, and e(T)=1 by the identity for J. Its endpoints and w form a triangle with two cubic vertices, again a contradiction. Finally if all excesses vanish, then s1=3, and at most one w with k_w=2 can exist because the single arrow component has size three and such w are incompatible. If U is empty T is a triangle; if |U|=1 then e(T)=2 and T is a path, with the outside common neighbor producing either a triangle or a 4-cycle. In either case two cubic vertices have disagreement ≤2. These contradictions exclude t=3 entirely.

### 2.4 Minimum degree three: four moved vertices

If t=4, all inequalities force r=s1=4, every moved vertex cubic, c_T=0, every k_w=2, and a=0. The arrow graph is either a 4-cycle or two swaps. In the former case U is empty by compatibility, so e(T)=4; a cycle of length 3 or 4 among cubic vertices again contradicts m=4. In the latter case each w∈U must have neighborhood equal to one of the two swapped pairs. At most one w may serve each pair, since two common neighbors of a cubic pair give disagreement ≤2. Thus |U|≤2 and e(T)=4−|U|.

If |U|=0, the same short-cycle contradiction applies. If |U|=1, e(T)=3; the induced graph on T is a tree (a triangle would give disagreement ≤2), and its two-swap automorphism must be reversal of a four-vertex path, since the four-vertex star has a fixed center. The outside w cannot be adjacent to the middle pair (triangle), hence joins the endpoints, making a 5-cycle whose other four vertices are precisely the moved path.

If |U|=2, each swapped pair has a common outside neighbor, and it cannot also be adjacent (triangle). The two internal edges of T must go between the swapped pairs and be invariant under the double swap, so they form a matching across the pairs. With the two distinct outside common neighbors this forms a 6-cycle whose opposite fixed vertices are precisely those neighbors. In both cases the reflection is the described map.

Conversely, on any such 5- or 6-cycle each of the four designated cubic vertices has one edge off the cycle. No such edge can be a chord, and no two can go to the same external vertex: either possibility creates a connected subgraph on ≤10 vertices with more edges than vertices, contrary to local pseudoforest property. Thus these are four distinct external vertices, each uniquely adjacent to the moved set. Delete them and perform the cycle reflection, fixing all remaining vertices. No additional adjacency constraint is violated because all moved-to-outside edges were deleted or are the preserved cycle edges to fixed vertices. This is a rank n−4 nonidentity partial automorphism. Under m=4 the preceding classification shows it is maximum. This proves the theorem. (The bound M above is larger than 10 for these parameters; if needed explicitly take max(10,ceil(...)).)

## 3. Random regular graphs: exact limiting law and all maximizers

For fixed q≥3 and n→∞ with qn even, let G be uniform simple q-regular. The robustness hypothesis holds whp by the first checkpoint. For any fixed M, the expectation of the number of copies of a connected graph of v≤M vertices and ≥v+1 edges is O(1/n), by the same stub count used for cycle moments (there are finitely many simple graph types; conditioning on simplicity costs a bounded factor). Hence the local pseudoforest property holds whp. We may choose M using the fixed robustness constant. The pair minimum is ≤2q−2 by taking any edge. In this event, a pair has at most two total adjacency/common-neighbor contributions: an adjacent pair with two common neighbors, or a nonadjacent pair with three, would create a small complex subgraph. Two contributions occur precisely for an adjacent pair on a triangle or opposite vertices on a 4-cycle. Hence, writing C_l for the number of l-cycles, whp
D(G)= 2q−4 if C_3+C_4>0, and 2q−2 otherwise.
The fixed-cycle Poisson law in §1.1 yields
Pr(D=2q−2)→exp(−(q−1)^3/6−(q−1)^4/8),
Pr(D=2q−4)→1−exp(−(q−1)^3/6−(q−1)^4/8).
All other depths have probability o(1).

The maximum-rank nonidentity partial maps are also enumerated whp. Distinct short cycles are vertex-disjoint by the local pseudoforest property (any two overlapping cycles of total length ≤M create excess). On C_3+C_4>0 there are exactly 3C_3+2C_4 maps, the triangle-edge and square-opposite swaps. If there are no triangles or squares, every pair of distance one or two has disagreement 2q−2, with no double counting of distance-two paths, giving exactly nq/2+n q(q−1)/2=nq²/2 swaps. When q≥4 these are all maps. For q=3 there are additionally exactly 5C_5+3C_6 reflections from the deterministic theorem; the cycle choices and fixed-position choices are distinct. All maps have equal domain and range.

## 4. Marked-cycle depth law for irregular bounded-degree graphs

Let the degree sequence have minimum δ≥3, maximum Δ fixed, empirical proportions p_j(n)→p_j for j=δ,...,Δ, and p_δ>0. Put
ν = [Σ_j j(j−1)p_j]/[Σ_j jp_j],
w_j = j(j−1)p_j/[Σ_i i(i−1)p_i].
A random simple realization whp satisfies robustness and local pseudoforest as above. It has an edge between two degree-δ vertices whp: the min-degree stubs are a positive fraction of N, and sequentially exposing partners of at least a constant times n of these stubs while avoiding internal pairs has exponentially small probability (at each of the first half of their exposures a positive fraction of possible partners are still min-degree stubs). Conditioning on simplicity preserves this. Hence m≤2δ−2 whp and the deterministic theorem applies.

The only way a pair disagreement is smaller than 2δ−2 is to have two adjacency/common-neighbor contributions and degree sum either 2δ or 2δ+1. Thus D takes values 2δ−4,2δ−3,2δ−2 whp. The relevant pairs are adjacent on triangles or opposite on squares.

The cycle moment proof in §1.1 gives marked Poisson counts: each fixed-length cycle has independent vertex degree marks of distribution w_j in the limit, and counts in disjoint mark categories converge to independent Poisson variables with the corresponding thinned means. In the distinct-vertex weighted sum, restricting the mark of a vertex to degree j replaces A by Σ_{v:d_v=j}d_v(d_v−1); overlapping cycles remain o(1). This proves the marked statement including independence of simplicity (loop and double-edge counts).

Let a=w_δ, b=w_(δ+1) (zero if δ+1>Δ), c=1−a−b. Define category A by the presence of a relevant min/min pair, and category B by presence of a relevant min/min or min/next pair, so A⊆B. For a triangle the category probabilities are
P_A3=3a²−2a³,
P_B3=1−(1−a)^3−3ac².
For a square there are two disjoint opposite pairs, so
P_A4=1−(1−a²)^2,
P_B4=1−(1−a²−2ab)^2.
Write Λ_A=ν³P_A3/6+ν⁴P_A4/8 and Λ_B=ν³P_B3/6+ν⁴P_B4/8. Then
Pr(D=2δ−4)→1−exp(−Λ_A),
Pr(D=2δ−3)→exp(−Λ_A)−exp(−Λ_B),
Pr(D=2δ−2)→exp(−Λ_B).
All other values have probability o(1). Moreover the actual maximizers whp are given by the deterministic classification: all minimizing-pair swaps, plus the designated 5/6-cycle cubic reflections only in the δ=3,D=4 case. In the regular specialization a=1, b=0 this recovers §3.

## 5. Status

The eventual exact edge-number theorem strengthens the earlier asymptotic thresholds to every large order and all rounding cases. The deterministic classification and random laws appear to be new companion results in the bounded-degree regime; we do not claim priority without independent literature review. The previous source's finite equality interpretation is not disposed of by these theorems. No count increment; request independent mathematical review of both checkpoints, especially the small moved-support classification.
