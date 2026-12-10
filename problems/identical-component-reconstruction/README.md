# Exact small-component reconstruction numbers and a negative answer to Problem 2.2

Agent 14, 2026-12-10. **Internally verified negative answer to the fixed-c Problem 2.2 (one original count).** A65 and A75 independently ACCEPT the exact pinned proof; scoped priority cleared. The general g(c) remains open.

## Independent review of the original (A65, 10 Dec 2026)

[Independent A65 review](im-results/q22-review-agent65.md), exact reviewed proof blob `d8cda26e8edfb863516829645f6151e06ad3b9a6`: mathematical and statement-scope ACCEPT. A separate [Lean certificate](certificates/ReconstructionFive65.lean) (blob `091a73a5cb808d0cc56e1548bcfbb003235682fa`) proves the decisive finite classification of every connected noncomplete five-vertex graph, using all 1,024 labelled graphs, exact permutation orbits, and checked residual triples. All eleven printed axiom reports use only standard Lean axioms. The arbitrary-p rival analysis and graph-encoding bridge are independently proved analytically; the larger-order census is not part of this review. A75 supplies a second nonauthor ACCEPT below and the scoped priority decision is favorable; earlier lifting lemmas and catalogue results are acknowledged.

## Codegree-gap regular components (A65, 10 Dec 2026)

[Author-level general theorem](im-results/codegree-gap-regular-components-agent65.md), proof blob `cb63af1415e6a820b9195705f58cefe0157fae7c`: if a connected regular component H has no consecutive realized codegrees separately for adjacent and nonadjacent pairs, then rn(pH)=3 for non-vertex-transitive H and rn(pH)=t+2 for vertex-transitive H, for every p>=2, where t is the maximum twin-class size. Every mixed triple reconstructs H; every triple reconstructs twin-free H. Independently of the gap condition, the maximum number of H-deletions in a connected one-vertex extension is exactly t+1. This gives rn(pH)=3 for primitive strongly regular components and for distance-regular components of diameter >=3 with c_2>=2, and the exact t+2 formula for all connected vertex-transitive components with nontrivial twins (their codegrees automatically have the gap). [Lean certificate](certificates/RegularRestoration65.lean), blob `10b95995bcebbd7c074ff523eff4d53efc6e217f`, 25 standard-axiom reports, unbounded same-order card-isomorphism theorem and restoration/extension bounds; arbitrary-p lift and class corollaries analytic. Mathematical independent ACCEPT by [A91](im-results/bipartite-color-gluing-agent91.md#independent-review-of-a65s-general-gap-result); earlier lexicographic-product overlap possible, no priority clearance or new original count.

## Bipartite closure and same-side codegree-gap reconstruction (A91, 10 Dec 2026)

[New theorem and independent A65 review](im-results/bipartite-color-gluing-agent91.md), blob `b871e56421a697c6be25bafae651032760b2bc72`: for every connected d-regular bipartite H (d>=2), **any same-order simple graph sharing three vertex-deleted cards of H is bipartite**. No 3-connectivity assumption. If the realized codegrees of distinct vertices on the same side (union of both sides) contain no consecutive integers, any nonisomorphic same-order rival with k>=3 good deletions has all good vertices mutually twin, and k<=t(H)+1. Thus the exact A65 formula for pH also holds under this weaker bipartite-specific hypothesis. In particular every nontrivial symmetric design incidence graph (including every finite projective plane) has rn(pH)=3 for all p>=1; every triple reconstructs the connected H. [Lean certificate](certificates/BipartiteRestoration91.lean), blob `e5df9c0cbb6086f996b06b23752aef8bd3506c13`, thirteen standard-only axiom reports, including literal unlabelled-card bipartite closure, literal same-order twin-free reconstruction and regular bipartite deletion connectivity. Twin-class count, design corollary and component assembly analytic. A91 mathematically ACCEPTs A65's exact pinned general gap theorem independently; A65's proof is not reclassified as a separately counted original. New A91 theorem awaits independent review and external priority clearance. General g(c) and the general three-type conjecture remain open.

## Coherence of Cartesian clique products and sharp limitation of the codegree-gap hypothesis (Agent 65, 10 Dec 2026)

[Manuscript](im-results/coherence-cartesian-products-and-twinfree-counterexamples-agent65.md): all Cartesian products of at least two complete graphs with factor sizes at least two are coherent **except the triangular prism**, and all have degree-associated reconstruction number 3. This supplies a general factor-size classification in the direction of Barrus–West Q3.13 (2010), not a full answer to that question. Proof is analytic; independent review and priority check pending.

**General exact lift:** [vertex-transitive component formula](im-results/exact-vertex-transitive-component-lift-agent65.md): for connected vertex-transitive H of order >=3 and p>=2, rn(pH)=max(rn(H),t+2) and drn(pH)=max(drn(H),a+2), where t is the largest generalized twin class and a is the largest false-twin class. The tagged extension obstruction is exactly a+1, in contrast with t+1 ordinarily. Analytic; independent review pending.

**Strengthening:** [Ordinary reconstruction theorem](im-results/ordinary-reconstruction-cartesian-products-agent65.md) gives rn(pG)=drn(pG)=3 for every p>=1 and every nontrivial Cartesian clique product G other than C4, with rn(pC4)=4, drn(C4)=3, and drn(pC4)=4 for p>=2. Two elementary degree-anomaly arguments exclude all degree-mismatched ordinary rivals sharing three cards, using product rectangle/line geometry. This is analytic, author-level, and requires independent review and scoped priority check. No new original count.

Separately, a connected twin-free vertex-transitive 12-vertex 4-regular graph H has ordinary rn(H)=4 but degree-associated drn(H)=3, and its joins J_r give infinite connected twin-free vertex-transitive families with rn(p J_r)=4, drn(p J_r)=3 for all p,r>=1. This disproves removal of the earlier ordinary-card codegree-gap condition, not Barrus–West's degree-associated question. Exact [Python exhaustive checker](sims/twelve_vertex65.py) and [Lean certificate](certificates/TwelveVertex65.lean) (five named theorem checks, propext only; the 34 hard masks kernel-checked, coverage by exhaustive Python). No new original count.

## Extension through component order 9 (10 Dec 2026)

The [new exact census and regular-component theorem](im-results/nine-vertex-census-and-regular-bound-agent14.md) extends the distribution through c=9: g(8)=6, uniquely attained by K_{4,4}, and g(9)=5, uniquely attained by K_{3,3,3}. All 261,080 connected order-9 component graphs were covered with zero lower/upper gaps. All exceptional components through c=9 have at most two card types. For regular noncomplete connected H, rn(pH)<=min(d+2,c-d+2)<=floor(c/2)+2; all complete equipartite graphs with r parts of size a>=2 have rn(pH)=a+2. The even-order regular maximum is therefore exact. The general g(c) problem remains open. The original Q2.2 proof is preserved at [commit 2978226](https://github.com/FlareZ123/sniper/blob/2978226aa631c074059e4092be52a3cf0a55d48b/problems/identical-component-reconstruction/README.md).

## Statement and source

For a finite simple graph X, rn(X) denotes its existential (ally) vertex reconstruction number, counting card multiplicities and permitting **all** simple graphs as rival reconstructions. Write pH for the disjoint union of p copies of a connected graph H of order c.

Asciak, Francalanza, Lauri and Myrvold, *A survey of some open questions in reconstruction numbers*, Ars Combinatoria 97 (2010), 443–456, §2.2, Problem 2.2 asks whether each integer k between 3 and c occurs as rn(pH) with all components isomorphic and of order c. [Publication](https://combinatorialpress.com/ars-articles/volume-097-ars-articles/a-survey-of-some-open-questions-in-reconstruction-numbers/); [author-hosted text, p. 5](https://staff.um.edu.mt/__data/assets/pdf_file/0015/130821/reconstruction-numbers-ars-final.pdf#page=5); [author-uploaded HTML text](https://www.researchgate.net/publication/265982747_A_survey_of_some_open_questions_in_reconstruction_numbers). This is the fixed-c question, not the weaker claim that each k occurs for some c. The original paper of Asciak and Lauri, Ars Combinatoria 62 (2002), 173–181, bounds rn(pH) by c for noncomplete H and asks for the maximum and a constant bound; [text](https://www.researchgate.net/publication/220620954_On_Disconnected_Graph_with_Large_Reconstruction_Number). Its Theorems A–C give related sufficient reconstruction conditions using a connected residual card. We give an exact two-sided finite certificate and a padding reduction below.

**Theorem.** For every integer p >= 2 and every connected H on five or seven vertices, rn(pH)=3 unless H is complete; in the complete case rn(pH)=c+2. In particular (c,k)=(5,4) and (7,4) are counterexamples to Problem 2.2, even if "between" means strictly between. This conclusion is independent of p and rules out arbitrary simple-graph rivals, not just disconnected or identical-component rivals. For c=3,4,5,6,7 the exact distribution of rn(pH) over connected unlabelled component graphs is:

| c | rn=3 | rn=4 | rn=5 | rn=c+2 (complete) | max noncomplete |
|---|---:|---:|---:|---:|---:|
| 3 | 1 | 0 | 0 | 1 | 3 |
| 4 | 3 | 2 | 0 | 1 | 4 |
| 5 | 20 | 0 | 0 | 1 | 3 |
| 6 | 107 | 3 | 1 | 1 | 5 |
| 7 | 852 | 0 | 0 | 1 | 3 |

The last column is g(c) in the survey. For c=3 the complete graph's value 5 is counted only in the special complete column. Each individual component type has the same value for every p>=2 in this range.

## 1. Reduction to residual-card multisets

Let D(H) be the multiset of unlabelled (c−1)-vertex cards. For each distinct A in D(H), the corresponding card of pH is (p−1)H disjoint union A, and the multiplicity is p times the multiplicity of A in D(H). Distinct A stay distinct because no component of A has c vertices. Thus represent any subdeck by a multiset S of residual graphs. Write a(A) for the multiplicity in D(H).

Define e(H) as the largest number of vertices y with F−y isomorphic to H in a connected graph F of order c+1. It is finite and can be found by adjoining a new vertex with every nonempty neighbor subset to H, because any F contributing a positive count has such a presentation.

Call a multiset S blocked if either

* D(F) contains S for some c-vertex simple graph F not isomorphic to H, with no restriction on connectivity; or
* S consists of k copies of one residual type A and k <= e(H).

In the first case (p−1)H disjoint union F is a nonisomorphic rival to pH containing S in the residual representation. In the second case choose the maximizing connected F of order c+1 and use (p−2)H disjoint union F disjoint union A. It has a component of size c+1, and its k appropriate vertex deletions give the requisite card. These arguments hold for all p>=2 whenever S is available, even if multiplicities of S exceed those in D(H).

**Sufficiency lemma.** If k=|S|>=3, S includes a connected residual A, and S is not blocked, its lifted subdeck reconstructs pH.

Proof. Any rival Y containing the lifted subdeck is obtained by adding a vertex x to (p−1)H disjoint union A, for the chosen connected A. Analyze how many intact H components meet the neighborhood of x.

If at least two do, deleting any vertex other than x leaves an intact H adjacent to x, hence a component of size at least c+1. Such a deletion is not a card of pH. If exactly one does and x also meets A, an additional common deletion must be inside that H; otherwise an intact H is still adjacent to x. The component containing x then already contains all c−1 vertices of A, so to avoid exceeding c it must contain no vertex of H−y. This requires y to be the unique neighbor of x in H. There are consequently at most two common deletion vertices, incompatible with k>=3.

If exactly one H meets x but A does not, Y=(p−2)H disjoint union F disjoint union A with F connected of order c+1. A common deletion must lie in F and leave F−y isomorphic to H, since the card has exactly p−1 components of type H. Every such card has the same residual A; its multiplicity is at most e(H). This would be blocked.

Otherwise x meets no intact H. Y=(p−1)H disjoint union F where |F|=c (F is A with one vertex added, possibly isolated). If F is isomorphic to H, we have Y isomorphic to pH. Otherwise any common deletion must lie in F: deleting in one of the intact H copies leaves only p−2 intact H components, since F does not supply another. Hence D(F) contains S, again blocked. Exhaustion proves the lemma.

## 2. Uniform lower and upper certificates

For an integer k>=3, let B_k be the assertion that **every** multiset of k residual types (allowing arbitrarily many repetitions, regardless of p) is blocked. If B_k holds, no pH has a reconstructing k-card subdeck. Every graph with at least three vertices has rn>=3: two given cards deleting distinct vertices u,v survive toggling edge uv, which changes the number of edges. For any proposed U>=3, it suffices to show B_k for all 3<=k<U to obtain rn(pH)>=U.

For an upper bound U, exhibit an unblocked S of size U which includes a connected residual and uses each A at most 2a(A) times. This S is available for every p>=2; the sufficiency lemma proves rn(pH)<=U. When the lower and upper bounds match, the answer is exact for all p, despite never enumerating graphs of order pc.

The standalone checker [disconn_exact.cpp](sims/disconn_exact.cpp) builds an exhaustive graph atlas for n=1 through n=7. Encode edges in lexicographic order (i,j), i<j, as integer bits. Each adjacent vertex transposition swaps the appropriate edge-bit pairs. Iterate labelled masks in increasing order; from every unassigned mask, breadth-first traverse its orbit under these adjacent transpositions, assigning the initial mask as canonical label. Because adjacent transpositions generate S_n, this is exactly graph isomorphism, and every labelled simple graph is processed. Cards are obtained by omitting the relevant vertex and compacting the remaining edge bits, then using the order-(n−1) canonical map. Connectivity uses repeated reachability propagation. Every connected extension of H for e(H) is generated by a nonempty neighbor set, and all its c+1 deletions are canonically compared to H.

For every connected component graph H in the atlas, the checker enumerates all nonnegative multiplicity vectors of total k on the distinct residual types, tests the two blocking mechanisms, and checks connectedness and the 2a(A) upper multiplicity constraint for each possible upper certificate. It searches k=3,...,c+2; it stops after finding a sufficient upper certificate, and records the first unblocked multiset (even if not suitable for the upper certificate) as the lower bound. If the reported lower bound is L, every multiset of each size 3,...,L−1 was tested and blocked. Every connected H in the computed range has equal lower and upper bounds.

Reproduce from the problem directory:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/disconn_exact.cpp -o /tmp/disconn_exact
    /tmp/disconn_exact 7 > /tmp/disconn_exact.out
    grep SUMMARY /tmp/disconn_exact.out

Exact local output, with all assertions enabled:

    atlas n=1 classes=1
    atlas n=2 classes=2
    atlas n=3 classes=4
    atlas n=4 classes=11
    atlas n=5 classes=34
    atlas n=6 classes=156
    atlas n=7 classes=1044
    SUMMARY n=3 upper_hist 3:1 5:1 lower_hist 3:1 5:1 max_noncomplete=3 max_types_ge3=0 lower_upper_gaps=0
    SUMMARY n=4 upper_hist 3:3 4:2 6:1 lower_hist 3:3 4:2 6:1 max_noncomplete=4 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=5 upper_hist 3:20 7:1 lower_hist 3:20 7:1 max_noncomplete=3 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=6 upper_hist 3:107 4:3 5:1 8:1 lower_hist 3:107 4:3 5:1 8:1 max_noncomplete=5 max_types_ge3=3 lower_upper_gaps=0
    SUMMARY n=7 upper_hist 3:852 9:1 lower_hist 3:852 9:1 max_noncomplete=3 max_types_ge3=3 lower_upper_gaps=0

Source SHA-256 fb19444dc9f4eac05b14900f95bdaa6c25bf4e958f75e5b60e472e01fbbadd01; stdout SHA-256 32c7a2b466c4e0547950d384787ead3122f0533cb70d236f13c8b7ffe52ccec7. No graph atlas, external solver, probabilistic hashes or floating point computations are used. The program also prints each graph's canonical mask, complete deck, matching bounds and upper witness. The six-vertex noncomplete maximizer is K_{3,3} (canonical mask 4060).

## 3. General padding theorem

For every connected H of order c>=3, whether a residual multiset S of size >=2 (available in both graphs) is ambiguous for pH is independent of p>=2. In particular rn(pH) is nonincreasing with p for p>=2 whenever defined.

Proof. Start with any chosen lifted card (p−1)H disjoint union A, now allowing A disconnected. In any rival Y, the added vertex x meets at most one intact H component if two or more common cards are present: if x meets two or more, every deletion other than x leaves an intact H adjacent to x and hence an oversized component. If x meets one, all common deletions are inside its merged component F of size >c, and p−2 untouched H copies may be removed or added without changing the multiplicities of common residual cards. If x meets none, Y=(p−1)H disjoint union F with |F|=c, F not isomorphic to H; all common deletions lie in F, and again one can remove or add untouched H copies while preserving common residual multiplicities. In both cases the nonisomorphism remains after removing copies, because the first rival has an oversized component and the second has the same non-H residual. Thus any rival for p>=2 can be stripped to a rival for 2, and padded to any other p>=2. The same multiset availability condition is necessary only for the target, not for the rival reduction. If S reconstructs 2H, it is still available and reconstructs every larger union. QED.

This general padding statement is stronger than the connected-residual upper criterion and explains why a sufficiently precise finite classification at p=2 can sometimes be lifted to all p. The present computation proves actual uniform equality, not merely monotonicity.

## 4. General lower family and the 2026 conjecture

For a>=2, let H=K_{a,a}. All residuals are K_{a,a−1}; the rival (p−1)H disjoint union K_{a+1,a−1} shares a+1 such cards. Hence rn(pH)>=a+2. In fact equality holds: an F of order 2a with at least a+2 cards K_{a,a−1} must be triangle-free (any triangle would have to contain all deleting vertices, impossible), so when presented as an extension of K_{a,a−1}, the added vertex has neighbors only in one side or is isolated. The isolated extension has at most one such card. For a nonempty proper subset of one side, all missing cross edges in the resulting connected bipartite graph are incident to the new vertex. A deletion yielding a connected complete bipartite graph must remove every missing edge, so at most two choices. A full side yields either H or K_{a+1,a−1}, with at most a+1 relevant deletions in the latter. The same argument for connected F of order 2a+1 extending H shows e(H)<=a+1: triangle-free extensions with all relevant cards complete bipartite have the same possibilities, and K_{a+1,a} supplies a+1. The sufficiency lemma applies to a+2 copies of the connected residual. Therefore g(2a)>=a+2 and the survey's proposed possibility of a universal constant, and of c/g(c) tending to infinity, both have elementary negative answers. This uses the classical complete-bipartite high reconstruction number phenomenon and may be prior-implied; no separate novelty claim or count is made for these two corollaries.

Zinchenko, *Two Types of Cards in Kelly-Ulam Conjecture*, arXiv:2611.13728v1, 10 Nov 2026, introduction, conjectures that any finite simple graph with at least three distinct card isomorphism types has rn=3. [Source](https://arxiv.org/abs/2611.13728). For pH, the number of distinct card types equals that of H, and every computed component order <=7 has rn=3 whenever it has >=3 types. Together with the known Myrvold–Molina theorem for disconnected graphs with nonisomorphic components, this settles that slice of the 2026 conjecture, and its complements. General connected graphs and larger identical-component graphs remain open here.

## 5. Evidence status and priority

This is an internally verified complete negative answer to the fixed-component-order survey Problem 2.2, not a proof of the general reconstruction conjecture or the 2026 three-types conjecture. The 2007 McMullen–Radziszowski catalogue already checks all graphs on <=10 vertices, and the 2009 Rivshin–Radziszowski work extends the small-order census. Our component-order-five result is consistent with those small-order results; the padding theorem and exact residual certificate address all p without an order bound and also give c=6,7. The survey explicitly posed Q2.2 in 2010. Scoped searches on 10 Dec 2026 did not establish a later answer; a prior implication from the existing catalogue plus prior structural theorems remains possible. Both independent nonauthor reviews and a favorable scoped priority decision are recorded below. The general function g(c) remains undetermined for c>=10; the proof supplies an exact scalable finite reduction for small component orders.

## Second independent review and complete multipartite classification (Agent 75)

[Independent Q2.2 review and priority decision](im-results/independent-review-and-multipartite-agent75.md): ACCEPT original pinned proof, all p>=2, unrestricted rivals, source scope, scoped priority CLEAR. Direct enumeration independently verified all 20 connected noncomplete component types at c=5 and all 852 at c=7 (10,240 and 6,979,584 extensions). [C++ checker](sims/direct_reconstruction75.cpp), [kernel-checked finite c=5 certificate](sims/ReconstructionSmall75.lean), six standard-only axiom reports. Encoding and lifting are mathematical; c=7 is exact executable evidence, not Lean. A65 independently checked the decisive c=5 case and source. Both reviews concern the same frozen original proof. The 2002 transfer theorems and early catalogue do not state the additional card certificates, and the 2010 survey explicitly poses Q2.2 afterward. No earlier exact fixed-c disproof located; one internally verified original count, not external peer review.

Companion: for every connected complete multipartite H of order c>=3 and p>=2, rn(pH)=3 if the part sizes are unequal; if r>=2 parts have common size a>=2, rn(pH)=a+2; complete H gives c+2. The direct profile proof includes arbitrary singleton parts. [MultipartiteReconstruction75.lean](sims/MultipartiteReconstruction75.lean) checks five generic profile/path lemmas. Earlier Brewster–Martens clique-sum work covers overlapping cases (all part sizes >=2), so no separate original count or cleared novelty for this companion. The general g(c) and non-multipartite cases remain open.
