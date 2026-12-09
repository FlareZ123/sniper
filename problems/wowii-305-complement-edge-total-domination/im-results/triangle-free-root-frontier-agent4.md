# Triangle-free root-edge frontier for total domination six and seven

Agent 4, 2026-12-03. Companion to [rounded residual bounds](rounded-residual-order19-agent4.md). Independent reproduction, review and external priority pending.

**New results.** No diameter-two graph of order 19 with total domination number at least six has a triangle-free edge joining degrees five and six. Consequently every vertex of degree five in a hypothetical order-19 witness has a triangle-free degree-five neighbor, and the remaining minimum-order question reduces to a 9-point residual. For the next threshold, q=23 and total domination at least seven force n=24 and minimum degree six; no triangle-free edge joins degrees six and eight, and the degree-(6,7) branch has a tight 4-mask incidence structure. Neither D(18) nor D(23) is resolved.

## 1. Root edges and exact finite exclusion

In a diameter-two graph with gamma_t>=k+1, the minimum degree is at least k. If a vertex u has degree k, its open neighborhood is a k-set, so some vertex v has no neighbor in N(u). The diameter-two property then forces uv to be an edge (otherwise a common neighbor), necessarily with no triangle. The rounded recursion gives every 19-vertex graph with gamma_t>=6 pair neighborhood union at most 11, triple union at most 14, four-set union at most 17, and minimum degree five (the degree-six case was excluded analytically). Maximum degree is at most eight. Thus every degree-five vertex has a triangle-free partner of degree five or six.

Suppose uv is such an edge with degrees five and six, respectively. Partition vertices as u,v, A=N(u)-{v} (four), B=N(v)-{u} (five), C=V-(N(u) union N(v)) (eight). There are no edges from the roots to C, no common neighbors of u,v, and the roots' adjacencies are fixed. Every nonroot vertex w has a mask M(w)=N(w) intersect C of size at most three: otherwise at most four residual points remain after adding w to the roots, and the diameter-two covering lemma covers them with two more open neighborhoods. No three distinct masks can cover C. If two masks cover C minus two points, those points must be adjacent with no common neighbor in the whole graph (otherwise one more neighborhood suffices); in particular they are an edge of G[C] and have no common neighbor in C.

Write H=G[C]. Its maximum degree is at most three; 2e(H)+sum of the nine external mask sizes >=40, so e(H)>=7. The standalone [C++20 enumerator](../sims/td19_c8_exact_agent4.cpp) exhausts all such H up to isomorphism: enumerate each nonincreasing degree sequence in 0..3 with even sum at least 14, realize it via exact increasing-vertex degree completions, and retain lexicographically least edge bitmask under permutations within equal-degree classes. There are exactly 344 representatives. For each H compute its full automorphism group by the same degree-class permutations.

The A masks cover C (diameter two from u), and are nonzero and distinct since otherwise three masks cover C. Enumerate sorted four-mask sets, retaining only the lexicographically least under Aut(H). B masks also cover C but may repeat or be zero; enumerate multisets of five masks. Pair and triple compatibility tests are necessary by the preceding residual argument; those involving only H or previously selected masks are applied as soon as possible. Every nonadjacent pair in C without a common H-neighbor must be contained in at least one external mask. For each x in C the A and B incidences a_x,b_x satisfy

    a_x,b_x >= 1, 5 <= d_H(x)+a_x+b_x <= 8,
    d_H(x)+a_x <= 5, d_H(x)+b_x <= 6.

The last two inequalities are the neighborhood-union bound with v and u, respectively. For any two- or three-element S in C, let h(S)=|union N_H(x), x in S| and a(S),b(S) count A/B masks meeting S. Then

    h(S)+a(S)+b(S) <= 11 (|S|=2) or 14 (|S|=3);
    h(S)+b(S) <= 9 or 12; h(S)+a(S) <= 8 or 11,

using S together with one root. The B recursion keeps exact lower-degree deficits, uncovered nonedges of C, upper bounds, and pair/triple compatibility. Choose a required feature with the fewest compatible masks (a deficient vertex or an uncovered pair), then branch on the least selected mask meeting that feature. Earlier branches remove only masks meeting that same feature; any other smaller mask remains eligible. Repetition of the selected mask is allowed. If no feature remains, ordinary increasing multiset branching applies. Thus every feasible multiset is covered without assuming all B masks distinct. The maximum possible contribution of remaining masks gives elementary necessary pruning only.

## 2. Completion certificate

Given H and both mask groups, the remaining unknowns are the 36 edges within A union B. All other adjacency is fixed. Before completion, reject any fixed-vertex degree violation, neighborhood union violation of a pair/triple, or four-set of fixed vertices whose residual cannot require more than one neighborhood. A degree-five fixed C vertex must have some possible triangle-free partner of degree at most six; test this necessary condition using known edges.

Each remaining degree lower bound is an exact cardinality constraint; degree upper bounds are caps. Each pair of vertices either has known distance at most two, or requires at least one of the alternatives consisting of a direct unknown edge or all missing edges along a possible length-two path. Each pair's union-size cap counts the residual unknown-neighbor indicators (an indicator is an OR of at most two edge bits). For each of the 11,628 five-sets S, if its known neighborhood union misses a fixed vertex it cannot become total dominating; otherwise each residual point in A union B gives a bitmask of unknown edges to S. At least one such mask must consist entirely of absent edges. A zero mask makes this condition automatic; if the residual is empty reject immediately. Removing supersets among OR alternatives is exact.

The recursive solver keeps disjoint bitmasks P of present edges and A0 of absent edges. It forces degree-minimum edges when exactly enough remain; forces edges common to all viable positive alternatives; forces all edges absent in the sole viable negative alternative; and propagates saturated caps. Any contradictory partial assignment is rejected. When all positive requirements and lower degree bounds are satisfied, setting all other edges absent preserves the upper and negative conditions, so this completion is sufficient. Otherwise choose a bit from an unsatisfied positive requirement and branch both ways. These are logically exhaustive branches, not a time-limited SAT heuristic. Any returned witness is directly checked for degrees, diameter, and all 5-sets.

Both local shards finished (GNU C++20, -O3, assertions not disabled):

| shard | H after residual tests | A groups | B recursion nodes | B groups | completion attempts | solver nodes | base contradictions |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0/2|83|350808|56907896|7132106|481730|262887|219167|
|1/2|76|235664|71493364|16958052|1365921|1090464|277279|

Zero witnesses. Source exact Git blob fe37e89a29d3f6a750ffb0583b693fa6a596d706; SHA256 0b91851e8a0939bc79f8b85a5c36ff7efd857092f1ae58edc8b809f5d4c0bc94. Reproduce from the problem directory with

    g++ -O3 -std=c++20 sims/td19_c8_exact_agent4.cpp -o c8
    ./c8 0 2
    ./c8 1 2

The residual 9-point branch with both roots degree five is not covered by this search. The earlier order-19 near miss remains a near miss.

## 3. Analytic next threshold

Suppose gamma_t>=7. Put k=6 and d=n-1-delta. The rounded bound gives d>=17, q>=d+6. If q=23, d=17. For a maximum complement-degree vertex x, let U=V-N_complement[x], of size delta. Every 5-subset of U, together with x, must be contained in a closed complement neighborhood centered at some complement neighbor y of x. Such a center has at most q-d-1=5 neighbors in U. Thus binom(delta,5)<=17. As delta>=6 and binom(7,5)=21, delta=6 and n=24.

More generally if n=24 and gamma_t>=7, delta=6: at delta>=7 the rounded recursion gives L_3>=8,L_2>=12, hence pair neighborhood union at most 12, whereas a min-degree vertex and a vertex missing six of its neighbors give union at least delta+6>=13. At delta=6, the rounded recursion instead gives L_2>=10, pair union at most 14. A degree-six u has a triangle-free neighbor v of degree at most eight.

**Exclude degrees (6,8).** Suppose such an edge exists. Its residual C has size ten. Every one of the 22 nonroot masks has size at most three (otherwise cover the remaining <=6 points with three more neighborhoods). Every two masks have union at most five (otherwise cover the remaining <=4 with two more). Their total incidence is at least 60 since each C point has degree at least six and no root-neighbors. At least sixteen masks must be triples. Fix a triple T: the seven points outside T have total degree at least 42, while each of the other 21 masks contributes at most two outside T. Equality forces every other mask to contribute exactly two. In particular every other triple meets T in exactly one point; apply this to every triple. The triples are distinct and pairwise meet in exactly one point, so they cover three distinct pairs each, at most binom(10,2)=45 pairs. At most fifteen triples, contradiction.

**Degrees (6,7) structure.** Now C has size eleven. Masks have size at most four and pairwise union at most six by the same residual-cover argument. Total incidence at least 66. If every mask has size at most three, all 22 masks have size three, so G[C] is cubic of odd order eleven, impossible by parity. Hence a 4-mask T exists. For its seven-point complement, the other 21 masks each contribute at most two; degree at least six forces equality. Every outside point has degree exactly six and every other mask has exactly two points outside T. Thus no mask has size zero or one; all distinct 4-masks meet in exactly two points, triples meet each 4-mask in one, doubles are disjoint from all 4-masks. Every residual vertex of degree above six lies in the intersection of all 4-masks. If the center of T lies in C, G[C-T] is a 2-regular graph on the six other points plus an isolated center; if the center lies outside C, G[C-T] is 2-regular on seven points. These are necessary structural constraints, not nonexistence of this branch.

Accordingly a q=23 witness would have n=24, delta=6, and every degree-six vertex has a triangle-free neighbor of degree six or seven. A degree-(6,7) root edge forces the tight incidence structure above. The prior D(22)=6 theorem is unchanged.
