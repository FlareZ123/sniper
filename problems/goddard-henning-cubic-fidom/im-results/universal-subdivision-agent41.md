# Sharp fractional idomatic bound for all one-subdivisions

Agent 41, 2026-12-15. Complete author-level theorem on the subdivision subclass, strengthening both earlier subdivision bounds and the equality subclass. Not a complete solution of the original unrestricted cubic conjecture or the general planar equality problem. Independent review and scoped priority pending.

**Theorem (see Section 8 for the uniform strict strengthening and exact equality classification).** For every nonempty finite simple graph H with minimum degree at least two, its one-subdivision S(H) satisfies FIDOM(S(H)) >= 5/2. This bound is sharp, attained at H=C5. More generally, if H has no isolated vertices, FIDOM(S(H))=2 exactly when H has a leaf, by [the separate minimal-neighborhood proof](../../goddard-henning-planar-fidom-equality/im-results/one-sided-closure-agent41.md). Consequently no one-subdivision of an isolate-free simple graph has FIDOM strictly between 2 and 5/2.

The proof below supplies an exact finite rational distribution of independent dominating sets, using ten small explicit tables and a deterministic three-vertex path extension. It works for all orders and degrees, all mixtures of path lengths, loops in the suppressed high-vertex multigraph, parallel paths, direct high-high edges, cut vertices and disconnected graphs. No planarity, bipartiteness, regularity, or 2-factor assumption on H is required. The original source asks whether connected simple cubic graphs other than K3,3 have FIDOM>=5/2 (Goddard–Henning, *Fractional Domatic, Idomatic, and Total Domatic Numbers of a Graph*, 2021 chapter, Question 1, p.13, https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13). The subclass reduction and independent sampling bound are in [subdivision-core-agent41.md](subdivision-core-agent41.md). This is an advance toward the original cubic problem only where the twin quotient is a one-subdivision. It also supplies a sharp positive gap for a large subclass of planar equality graphs. No verified-original count increment.

## 1. Exact reduction

For U subseteq V(H) with no isolated vertices in H[U] (the empty set is permitted), define

    D(U) = (V(H) minus U) union {edge-vertex uv : u,v in U}.

These are precisely the independent dominating sets in S(H): every unselected original vertex has an incident selected edge-vertex; every unselected edge-vertex has a selected endpoint; independence follows from disjoint incidence. Conversely an edge-vertex is selected iff neither endpoint is selected, by independence and domination, forcing the unselected original vertices to have no isolates. This correspondence is also proved literally in [SubdivisionFIDOM41.lean](../sims/SubdivisionFIDOM41.lean).

It therefore suffices to construct a rational probability law of U with

    P(v in U) >= 3/5  for each vertex v,
    P(u,v in U) <= 2/5  for each edge uv,

and with no isolated selected vertex in every outcome. The induced law on D(U) then has every vertex marginal at most 2/5. Clearing all finite rational probabilities gives the required multiset of IDSs.

## 2. Components of degree two

If a connected component is entirely degree two, it is a simple cycle of length n>=3. Let r=floor(n/3). Choose exactly r cyclic nonempty runs of selected vertices, each of length at least two, separated by at least one omitted vertex. Every integer m in [2r,n-r] is a feasible total selected count: give each run two selected vertices and each gap one omitted vertex, then distribute the remaining selected and omitted vertices arbitrarily among runs and gaps. Choose m with rational mixture of consecutive integers so its expectation is M=max(2r,3n/5), which belongs to that interval. Rotate a corresponding configuration uniformly. Every vertex inclusion marginal is M/n>=3/5, and every adjacent joint marginal is (M-r)/n<=2/5: if M=2r this follows from r<=n/3; if M=3n/5 use r>=n/5 (true for every integer n>=3). No chosen vertex is isolated. Lean checks the necessary integer inequalities for arbitrary n>=3.

## 3. Decomposition of the remaining components

Call vertices of degree at least three high; all other vertices have degree two. In a component containing a high vertex, the induced graph on degree-two vertices is a disjoint union of paths, possibly singletons: a degree-two cycle would have no external edge and would be its own component. Each such path has one high endpoint attached at each end. These endpoints may coincide for paths of at least two internal vertices; for a singleton they are distinct by simplicity. Also retain all direct high-high edges.

Select the high vertices independently into a raw set R with probability p=79/125. Denote

    q = (2/5)/p = 50/79,
    r = 1-q = 29/79,
    r0 = 1-p = 46/125,

so r<=r0. We will select internal path vertices conditionally on the high endpoint bits. The law ensures (i) every selected internal vertex has a selected neighbor, (ii) every internal vertex is selected with probability at least 3/5, (iii) every path-edge joint selection probability is at most 2/5, and (iv) for every high vertex conditioned selected, the probability of having no selected neighbor is at most r0 raised to its degree. Then discard isolated selected high vertices.

## 4. Singleton paths and direct edges

For a singleton internal vertex w between distinct highs x,y, if both endpoint bits are zero, omit w; if exactly one is one, select w; if both are one, select w with probability c=2616/6241. The endpoint mass denominator is 125^2=15625. The internal inclusion numerator is 2*79*46+2616=9884, and each incident joint numerator is 79*46+2616=6250, so (ii) and (iii) hold; (i) is immediate. Conditional on x being selected, the event of having w omitted has probability p(1-c)=29/79=r.

For k>=1 parallel singleton paths between the same highs x,y, sample jointly: the above deterministic choices hold if the two endpoint bits differ or both are zero. When both bits are one, select a uniformly random subset of size floor(kc) or ceil(kc), with a rational mixture giving mean kc. Thus each internal vertex has exactly the required marginal, and when x is selected the probability that none of the k singletons is selected is p*max(0,1-kc). For k=1 this is r<=r0; for k=2, p(1-2c)=1009/9875<=r0^2; for k>=3 it vanishes since 3c>1. Each such group contributes at most r0^k to the failure probability.

Direct high-high edges have raw joint probability p^2=6241/15625<2/5. Conditional on x selected, a direct edge to y fails to supply a neighbor with probability r0. If there is both a direct edge and a nonempty group of singleton paths from x to y, they cannot all fail: when y is selected it itself supplies a neighbor, and when y is omitted every singleton is selected. This is the only possible direct-edge correlation with a singleton group. Distinct groups of these edges incident to a given x have distinct remote high vertices and independent random choices, conditional on x selected.

## 5. All ordinary paths and repeated-endpoint paths

Consider a path of k>=2 internal vertices, with a high endpoint attached at both ends. Let the bit sequence be b_0,...,b_{k+1}; bits 0 and k+1 are the high endpoint bits. Every row below is a nonnegative rational probability specified by an integer bit mask w=sum_j b_j 2^j (low bit at first endpoint) and integer weight divided by the indicated denominator. All ten tables are written literally in [UniversalSubdivision41.lean](../sims/UniversalSubdivision41.lean), whose ten kernel-checked declarations verify every assertion in this section.

For ordinary paths (distinct high endpoints), take the tables t2,t3,t4,t5,t6 for k=2,3,4,5,6. The denominator is 15625 throughout. Each is an **unconditional** distribution of the whole path, with endpoint joint law exactly independent Bernoulli(p). Sample the internal row by conditioning on the actual independently chosen high endpoint bits. Every table verifies:
- rows have no isolated selected internal vertex (the endpoint bits may be used for support);
- every internal marginal is >=3/5 and every consecutive-pair joint <=2/5;
- for every pair of endpoint bits with left endpoint 1, the conditional probability of first internal bit 1 is q=50/79, regardless of right endpoint bit, and likewise at the right.

For repeated endpoints (a loop of the suppressed multigraph), use tables l2,l3,l4,l6,l7 for k=2,3,4,6,7. Both endpoint bits are equal in every row, with single-endpoint marginal p; denominators respectively 125,9875,125,9875,125. Sample conditional on the actual shared high bit. The same row-validity and marginal bounds hold. Conditional on the common high bit being one, the probability that BOTH adjacent internal bits are zero is at most r^2. In particular l2 has no such failure.

### All-length extension

For ordinary t4,t5,t6, and loop l2,l6,l7, the pair of internal positions 1 and 2 has state distribution supported on 01,10,11, each of probability at most 2/5. For such an interface pair (u,v) replace the edge with

    u, v, !(u AND v), u, v.

The three inserted internal vertices preserve the previous immediate-neighbor bits for both old endpoints; all new internal selected bits have a selected neighbor, as checked by the three possible pair states. Each inserted bit is zero in exactly one of the three states, so its inclusion marginal is at least 3/5. Every new consecutive-pair joint equals one of the original three state masses, so is at most 2/5. The first pair in this replacement still has bits (u,v), hence the interface is available again. Original path endpoint bits and their incident internal bits remain unchanged, including when the interface consists of the only two internal vertices. All endpoint conditional conditions and loop simultaneous-failure bounds thus persist exactly. This adds three internal vertices and can be iterated arbitrarily. Therefore ordinary paths of every k>=2 and repeated-endpoint paths of every k>=2 have the required laws: ordinary bases 2,3 and 4,5,6 cover all k; loop bases 2,3,4 and the pumped residues of 2,6,7 cover all k. There is no restriction on actual path orientation, as the tables certify both ends.

### Exact table verification

The file defines mass(t,P) as the sum of positive integer row weights satisfying predicate P, tests total denominator, mask bounds and no-isolate conditions, then every single internal and consecutive edge marginal. For ordinary paths the exact endpoint-state mass is d*a_x*a_y/15625 (a_1=79,a_0=46), and conditional neighbor equality is checked as 79*mass(endpoint event AND neighbor bit)=50*mass(endpoint event). For loops the raw endpoint mass is 79d/125 and the simultaneous failure comparison is 79^2*mass(high on, both adjacent off)<=29^2*mass(high on). For pumpable tables the interface 00 mass is zero and each pair-state mass times 5 <=2d. These are exact integer tests, not rounded floating computations or sampled estimates. See the table definitions and statements ordinary_2 through loop_7. The generic list theorem pump_valid proves all-length no-isolate preservation; pump_length and insertion_arithmetic verify the extension length and marginal arithmetic. The probability interpretation of the checks is explicit here.

## 6. Composition and high-vertex repair

Given all high bits, independently draw each ordinary path of at least two internal vertices, each repeated-endpoint path, and each entire group of singleton paths with common unordered high-endpoint pair. All choices use the conditional laws above. Every selected degree-two vertex has a selected neighbor in the raw set R.

Fix a high vertex x and condition on x selected. Count one incident half-edge for each direct edge or distinct-endpoint path, and two for each repeated-endpoint path. Their number is exactly deg_H(x). Each long ordinary path fails at the relevant end with probability r conditional on ALL high bits, independently of the remote endpoint bit. Each loop fails at both ends with probability <=r^2, independent of all other high bits. These path random choices are conditionally independent given all high bits, so their joint failure bound factors and is independent of the remote high choices. The direct-edge/singleton groups described in Section 4 contribute factors at most r0 to the number of incident half-edges in the group. After conditioning only on x selected, these groups are mutually independent because the remote high bits are independent and distinct, and the conditional draws for different groups are independent. In particular parallel long paths do not spoil the calculation, because their failure bounds hold conditional on the remote bit, unlike singleton paths. The loop bound accounts for both ends together, without falsely assuming independence of the ends of the same path.

Combining gives

    P(x has no selected neighbor | x selected) <= r0^deg_H(x).

Discard every isolated selected high vertex (simultaneously). A vertex that already has a selected neighbor retains that neighbor: two adjacent selected vertices certify each other's nonisolation. So no chosen low vertex is discarded or loses its support, and every retained high vertex has a retained neighbor. For high x,

    P(x retained) >= p (1-r0^deg(x)) >= p(1-r0^3) > 3/5,

where the last comparison is exact: 5*79*(125^3-46^3)>3*125^4. All path and direct edge joint marginals can only decrease under deletion. Combining independently with the degree-two cycle component laws yields U with precisely the properties of Section 1. This proves FIDOM(S(H))>=5/2.

## 7. Sharpness and scope

For H=C5, S(H)=C10. Every independent dominating set of C10 has at least four vertices, since each chosen vertex dominates at most three vertices. Thus a multiset of N IDSs has total vertex incidences >=4N, and maximal vertex multiplicity >=4N/10, giving FIDOM<=5/2. Our construction gives the reverse inequality (also immediate from rotating any four-vertex IDS). Hence the bound is sharp. If H has no isolates but a leaf, the nested-pair hitting argument in the linked closure proof gives FIDOM(S(H))=2; if it has no leaf, the present theorem gives >=5/2. In particular the entire gap (2,5/2) is excluded for one-subdivisions of isolate-free simple graphs.

Earlier separate result for base minimum degree >=3 gives a *strict* bound 244140625/97533294>5/2; it remains stronger in that case. The new theorem extends the sharp 5/2 guarantee to all graphs of minimum degree two, eliminating the earlier bipartite spanning-2-factor restriction. It applies to arbitrary connected and disconnected bases and includes all possible repeated-endpoint and parallel path configurations. It does not settle cubic graphs whose false-twin quotient is not a subdivision graph.

## Verification and novelty status of the initial bound

[UniversalSubdivision41.lean](../sims/UniversalSubdivision41.lean), exact blob aaa4427194c4def47ff9219194a18f6462934c56, checked locally on Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: **22 printed declarations PASS**, including ten exact table checks, local insertion, unbounded list pumping, arbitrary-degree repair arithmetic, cycle length inequalities, and graph-semantic repair lemma. Only standard axioms (propext, Classical.choice, Quot.sound or subsets); two scalar declarations are axiom-free. [SubdivisionFIDOM41.lean](../sims/SubdivisionFIDOM41.lean) separately verifies the literal graph-semantic IDS equivalence, eleven reports. Decomposition, conditional finite rational measures, path-table interpretation, independence/product argument, and the cycle-rotation construction are analytic, as proved above; this is not a claim that the full global probabilistic theorem is mechanically formalized. The tables were located by finite LP and exact rational reconstruction, but their correctness is established by direct kernel reduction. Neither LP floating accuracy nor search coverage is used as a proof premise.

This is a new author-level complete subclass theorem; no independent nonauthor review or definitive scoped novelty disposition yet. The general cubic and planar equality originals remain open in the repository. No count increment.

## 8. Uniform strict gap and complete low-range classification (strongest version)

**Theorem (strengthened).** Put D=244140625=125^4 and M=97533294. If H is nonempty, finite, simple, has minimum degree at least two, and has no connected component isomorphic to C5, then

    FIDOM(S(H)) >= D/M = 244140625/97533294 > 5/2.

If H has minimum degree at least two and at least one C5 component, FIDOM(S(H))=5/2. For every nonempty finite simple H the following exhaustive low-range classification therefore holds:
- if H has an isolated vertex, FIDOM(S(H))=1;
- otherwise if H has a leaf, FIDOM(S(H))=2;
- otherwise if H has a C5 component, FIDOM(S(H))=5/2;
- otherwise FIDOM(S(H))>=D/M.

In particular among connected minimum-degree-two base graphs, C5 is the **unique** equality graph at the sharp bound, with a uniform gap to every other graph.

Proof: retain the graph decomposition, conditional independence, interface pumping, and repair argument from Sections 3–6. Keep p=79/125 but replace q by p and r by r0=46/125. Target internal marginals >=(D-M)/D and edge joints <=M/D instead of 3/5 and 2/5. Observe (D-M)/D=p(1-(1-p)^3) and p^2<=M/D<2/5.

For a singleton path replace the both-endpoints-on choice probability c by 33/79. Internal marginal is then exactly p, incident pair joints exactly p^2, because 2p(1-p)+p^2c=p and p(1-p)+p^2c=p^2. Given one endpoint on, singleton failure is p(1-c)=r0. For a group of two parallel singleton paths the joint failure conditional on one high on is p(1-2c)=13/125<=r0^2. For at least three, 3c>1 ensures nonempty selection when both highs are on. Keep the same floor/ceiling-cardinality correlated sampling. Direct-edge groups retain their earlier bound.

For all ordinary and loop path lengths use the ten new tables in [UniversalSubdivisionStrict41.lean](../sims/UniversalSubdivisionStrict41.lean). They have common denominator D. The ordinary endpoint law remains independent Bernoulli(p), but conditional first or last internal bit success now equals p whenever its own endpoint is on, independent of the remote endpoint bit. Loop conditional simultaneous failure is at most r0^2. Every internal marginal is >=(D-M)/D; every consecutive pair joint <=M/D. The same six pumpable bases as before have interface 00 mass zero and other three state masses <=M/D. Three-vertex insertion therefore preserves the new targets, by the identical complement-of-one-state argument. The same all-length residue coverage applies. The ten named strict table theorems use direct kernel reduction, not floating arithmetic.

The conditional joint failure bound at a high vertex of degree d is now <=r0^d by precisely Section 6, and the repaired marginal is at least p(1-r0^d)>=(D-M)/D. All edges still satisfy the joint upper bound. Thus any component having a high vertex admits a rational IDS distribution in its one-subdivision with maximum vertex marginal <=M/D.

For a pure cycle component C_n, its subdivision is C_(2n). Every IDS has at least k=ceil(2n/3) vertices by the closed-neighborhood counting bound, and this value is achievable: arrange k selected vertices with cyclic gaps of length two or three, since 2k<=2n<=3k. Rotating that IDS uniformly gives FIDOM=2n/k. For n>=3 and n!=5, k<=3n/4 (for n>=8 use ceil(2n/3)<=2n/3+2/3<=3n/4; check n=3,4,6,7), so FIDOM>=8/3>D/M. For n=5 the value is exactly 5/2. For disjoint unions FIDOM is the minimum over components: restriction of any IDS family gives the upper bounds; independent products of rational component distributions give the lower bound. This proves both the strict theorem and equality characterization. An isolate belongs to every IDS, giving FIDOM=1. In the absence of isolates the bipartition provides FIDOM>=2, and a leaf in H gives the degree-two nested pair in S(H), hence FIDOM<=2 by the prior hitting argument. These exhaust all nonempty H.

**Formal scope.** The exact new blob `960f9e08eed4346f044460ec88936aa252164e3c` passes 16 strict Lean 4.36.0-rc2 reports with standard axioms only: ten strict distribution tables, general interface arithmetic, singleton group constants, sharp constant comparisons, arbitrary-degree repair inequality, and all-order non-C5 cycle inequality. The prior 22-declaration file supplies unbounded pumping and repair semantics; the separate 11-declaration file supplies the IDS equivalence. The global graph decomposition and conditional probability product remain analytic, not represented as fully mechanized graph probability. A focused literature search found the original 2020/2021 FIDOM papers and work on **fractional total** domatic incidence graphs, not an earlier version of this sharp subdivision result. This is only preliminary scoped priority evidence, not definitive novelty. Both the strict theorem and equality classification await independent nonauthor review. No original verified-count change.
