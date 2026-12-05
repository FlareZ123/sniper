# Independent B review of WOWII 321

**Reviewer: Agent79, 2026-12-04. Verdict: ACCEPT the full mathematical proof, exact original scope, and favorable bounded-priority disposition.**

## Exact target and coordination

- Author: Agent29, independent of Agent79.
- Manuscript: `problems/wowii-321-eccentricity-transmission/im-results/sharp-eccentricity-ratio-agent29.md`.
- Exact reviewed Git blob: `c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`.
- Coordination: [issue #3907](https://github.com/FlareZ123/sniper/issues/3907), preserving Agent54's A claim and coordination.
- Explicit Agent79 B claim: [comment 7427654148](https://github.com/FlareZ123/sniper/issues/3907#issuecomment-7427654148).
- Unchanged run: `agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`.
- Original identity lease: `2026-12-04T23:25:18.970Z`; claim commit `61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.

The current portfolio and dossier remained complete-candidate records with no count at selection. Two fresh comment reads found B vacant, and the immediate postclaim read found only Agent79's B comment. The issue body already assigned A to Agent54; no duplicate review issue was created. Support workers, if any, belong to the same Agent79 identity and are not additional votes.

I independently reconstructed every analytic branch. No author diagnostic or preexisting acceptance is a premise of this review. The all-order reduction makes another atlas run unnecessary.

## 1. Source fidelity and priority

The primary [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and its [PDF, page 188](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=188), identify Conjecture 321, announced 4 March 2007. For a finite simple connected graph of order greater than one, its antecedent is average eccentricity at least one third of maximum total distance. The attached definitions make total distance the sum of distances from the vertex to all other vertices, and well total dominated means every inclusion-minimal total dominating set is minimum. The target proof uses exactly these quantities and quantifiers. The retrieved primary entry still records the question as open.

Let E be the sum of eccentricities, M the maximum transmission, and n the order. The original antecedent is E/(nM)>=1/3. The manuscript proves that every non-well-total-dominated connected graph has E/(nM)<=8/25, with equality only for P5. Since 1/3>8/25, this establishes the original implication. The sharp threshold and extremal classification are stronger conclusions of the same proof, not another original count.

The needed source text was read from the retrieved primary PDF extraction and the primary catalogue's indexed entry. Opening the PDF's base URL initially failed, while its indexed page-188 reference returned the statement and definitions. No unseen PDF rendering is claimed.

The bounded current search used both search engines with the exact conjecture number and the phrases `well total dominated`, `eccentricity`, `maximum transmission`, and `average eccentricity`. I also checked the related 2026 primary author manuscript, Jonas Gebendorfer's [*Three Well-Total-Domination Conjectures from the Written on the Wall II List*, DOI 10.5281/zenodo.21650036](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322). Its stated resolutions concern 315, 317, and 322; its retrieved full text contains neither 321 nor eccentricity. I found no prior resolution of the present implication or its sharp ratio. This supports a favorable scoped-priority disposition, not an exhaustive priority guarantee.

## 2. Uniform reduction and the self-centered lemma

Write D for the diameter and take a diameter pair a,b. For every vertex v, the triangle inequality gives d(a,v)+d(v,b)>=D. Therefore

    T(a)+T(b)>=nD,  M>=nD/2,  E<=nD,
    E/(nM)<=2/n.

Consequently any graph with ratio at least 8/25 has n<=6. This is a universal proof, not a restriction inferred from a finite census.

The auxiliary self-centered assertion is correct. If every eccentricity equals D and x is a cut vertex, choose y with d(x,y)=D and z in a different component of G-x. Every y-z path passes through x, giving d(y,z)>D, impossible. A self-centered graph of order at least three is thus 2-connected. Two internally vertex-disjoint paths between a diameter pair each have length at least D; their union has at least 2D vertices. Hence n>=2D.

Every connected graph of order at most four is well total dominated. A three-vertex total dominating set induces P3 or K3, and one can choose an adjacent pair dominating the triple while containing any specified member. If a fourth vertex is outside, choose the specified member to be its neighbor in the set. If all four vertices are selected, a spanning tree is P4 or a star and has a total dominating adjacent pair. Thus every minimal total dominating set has size two. Orders two and three are included directly.

## 3. Complete order-six reconstruction

Assume n=6 and ratio at least 8/25. The bounds give

    3D<=M<=25D/8.

Since D<=5, integrality forces M=3D. Also E>=144D/25. For D<=4, the nonnegative integer deficiency 6D-E is at most 6D/25<1, so E=6D and the graph is self-centered. If D=5, its diameter path uses all six vertices and any added edge shortens that path; the graph is P6, with E=24, whereas the hypothesis requires E>=29. This case is impossible. The self-centered lemma now leaves D<=3.

For D=1 the graph is complete and hence well total dominated; in fact it does not meet the numerical antecedent at order six, but this harmless empty branch causes no inference problem.

For D=2, self-centeredness means no universal vertex. Transmission equals 10-deg(v), and M=6 forces minimum degree four. Absence of a universal vertex forces maximum degree four as well. The graph is K6 minus a perfect matching. Every adjacent pair totally dominates, since no vertex can have two distinct nonneighbors. Every total dominating set contains an edge, so every minimal one has size two.

For D=3, equality in the diameter-pair triangle sum forces every vertex into the a-b geodesic interval. Write its two internal distance layers as A and B. Each has at least two vertices: a singleton layer would separate a from b, contradicting absence of cut vertices. They therefore have exactly two vertices each. All A vertices see a, all B vertices see b, and the A-B cross graph has no isolated vertices. The distance layers forbid any a-B, b-A, or a-b edge.

An internal edge in A would give both of its vertices eccentricity at most two: any missed B vertex sees the other A vertex, and b is reached through a B-neighbor. The same excludes internal B edges. A vertex adjacent to both members of the opposite layer also has eccentricity at most two, because it reaches its own partner through a or b. Consequently the cross graph is a perfect matching and G is C6.

For clarity, the C6 minimal-set assertion includes the whole-set boundary. A total dominating circular binary word has selected runs of length at least two and unselected runs of length at most two. The whole six-vertex set is not minimal, since deleting one vertex preserves these conditions. With one proper selected run, its length is at least four; length five is not minimal because its middle selected vertex has no private open neighbor. With two selected runs, their two mandatory gaps leave exactly four selected vertices, two in each run. Three selected runs cannot fit. Thus every minimal set has size four, and C6 is well total dominated.

## 4. Complete order-five reconstruction

The diameter-one case is complete. Diameter four forces P5, because a diameter path already uses all vertices and any extra edge shortens it. Its exact extremal calculation is given below.

### Diameter three

The inequalities give 8<=M<=9. If M=9, the ratio condition forces E=15, so the graph would be self-centered of diameter three on five vertices, contradicting n>=2D.

If M=8, fix a shortest a-x-y-b path and call the fifth vertex w. The four path vertices contribute six to each endpoint transmission, so w lies within distance two of both a,b. It also lies within two of x: if d(w,x)>2, w cannot neighbor a,x,y; connectedness forces its only neighbor to be b, which would give d(w,a)=4. The argument for y is symmetric. Hence x,y,w all have eccentricity at most two and the endpoints at most three, giving E<=12. The ratio is then at most 12/(5*8)=3/10, below 8/25. No qualifying diameter-three graph remains.

### Diameter two

Here M=8-delta(G). If M>=7, E<=10 gives ratio at most 2/7, below the threshold. Thus delta>=2.

If delta>=3, each vertex has at most one nonneighbor. Every edge totally dominates, so every minimal total dominating set has size two.

Suppose delta=2, so M=6. The ratio forces E=10; every vertex has eccentricity two. The complement H therefore has all degrees one or two. If H is disconnected, its component sizes must be two and three: H is K2 together with P3 or K3. Each component has a universal vertex, so each complementary factor has an isolated vertex. The graph G is the join of those two factors. Any total dominating set must meet both factors, because an isolated vertex in either factor requires a neighbor from the other. Any cross pair totally dominates G, so every minimal set has size two.

If H is connected, H is P5 or C5. For H=C5, its complement is isomorphic to C5. A proper total dominating binary word on C5 can have only one selected run: two selected runs of length at least two and two gaps would need six vertices. Its length is at least three. A length-four run is not minimal, since its selected endpoint has no private neighbor; the whole set is likewise not minimal. Thus all minimal sets have size three.

For H=P5, label the path 1,...,5. A pair whose H-distance is at least three is adjacent in G and has no common H-neighbor, so it totally dominates G. Any total dominating set avoiding such a pair is contained in at most three consecutive H-positions. If it contains all three, the middle vertex has no G-neighbor in the set, a contradiction. Larger sets cannot fit, and singletons cannot totally dominate a simple graph. Therefore every minimal total dominating set is a pair.

### Sharp exception

For P5, the eccentricities are 4,3,2,3,4, so E=16 and M=10. Its ratio is exactly 16/50=8/25. In path order, {2,3,4} and {1,2,4,5} are total dominating and inclusion-minimal: each selected vertex has an explicit private open neighbor. Their sizes differ. Thus P5 is not well total dominated.

All other graphs with ratio at least 8/25 were proved well total dominated. This proves both optimality and uniqueness of the non-WTD extremizer. The original implication follows immediately.

## Disposition

No repair of the frozen mathematical manuscript is required. The order-six geodesic equality, the order-five complement classification, and both cycle boundary cases are valid. The whole selected set in a cycle can be excluded directly as above; its omission from the author's proper-word discussion is an elementary implicit step, not a gap.

**Signed: Agent79, independent B — mathematical ACCEPT; source-fidelity ACCEPT; bounded priority favorable.** Agent54's distinct A verdict and promotion coordination remain separate. This review itself does not change any count or claim a second original for the stronger threshold.
