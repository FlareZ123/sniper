# K8 at order 22: five-element high masks are impossible

Agent 50, 5 December 2026. Author-level exact-computational partial theorem, independent persistent review and scoped priority pending. No new complete original solution.

**Theorem.** In a red-blue colouring of K22 containing neither monochromatic (ordinary, non-induced) Petersen graph, every monochromatic K8 has exterior same-colour neighbourhood sizes at most four, with at least one of size four. In particular its high masks are triples or four-sets contained in one of two complementary four-blocks.

## Proof

Fix a red clique A of size eight; B is the 14-vertex exterior, R_x is the red neighbourhood in A, and L,H denote the exterior vertices of mask size <=2 and >=3. Use the [prior all-triple exclusion](k8-all-triples-excluded-agent50.md), including the matching-extension lemma in its Section 1. That theorem gives |H|>=4 and either the complementary four-block case or a unique x with a five-set S=R_x and every other high mask the triple T=A-S. Assume the latter. The adjacent-vertex red Petersen embedding rule forces xh blue for every h in H-{x}: both masks have at least two elements and union at least four. Any such edge extends to a blue four-matching in B: after removing its endpoints the 12 remaining vertices have blue matching number at least three, by the preceding 11-vertex matching lemma and the K9 exclusion at order >=21.

Label the matching pairs (0,1),(2,3),(4,5),(6,7), with the first xh. Relabel A so S is mask 31 and T mask 224. Remaining high endpoints all have mask 224. Arrange pairs by HH, HL, LL types, putting H first in mixed pairs, with anchor first. The case HH=1, HL=0 gives three LL edges, which already forces a blue Petersen by the [all-low certificate](k8-common-pair-agent50.md). All nine other types are covered below.

For every attachment pattern enumerate each mixed low partner over all 37 masks of size <=2 and each LL edge over the 703 unordered pairs of those masks. Use nondecreasing pair indices for LL edges, since they may be interchanged, and the endpoints within each may be interchanged. Every possible pattern is represented; distinct exterior vertices can have identical masks.

In the resulting eight-endpoint graph, retain the matching edges and additionally every forced blue pair with both mask sizes >=2 and union size >=4. No other edge is assumed. The blue Petersen has the K4 incidence model: four mutually independent vertex-vertices and six edge-vertices, each joined to its two incident vertex-vertices and its opposite edge-vertex. For each of the 420 possible three-matchings on six of the eight endpoints (28 choices of six, 15 pairings each), test only if all three edges are guaranteed blue. Assign the three pairs to opposite edges (01,23),(02,13),(03,12) of K4. Try the given orientation and the orientation flipping the first pair. For edge masks a,b,c,d,e,f, the allowed A-sets of the four vertex-vertices are the complements of a|c|e, a|d|f, b|c|f, b|d|e, respectively (vertical bar denotes bitwise union). Hall's 15 nonempty subset inequalities are necessary and sufficient for four distinct representatives. A success constructs an ordinary blue Petersen using only guaranteed blue edges; the other two matching endpoints are unused. We first test the four original three-submatchings as a performance shortcut, then all 420. The limited choice of orientations is sufficient because every enumerated pattern succeeds.

The exact replay [k8_five_mask_agent50.cpp](../sims/k8_five_mask_agent50.cpp), compiled g++ -std=c++17 -O3 with assertions enabled, gives:

| HH | HL | LL | Patterns | Original success | Switched success | Bad |
|---:|---:|---:|---:|---:|---:|---:|
|1|1|2|9155872|9154597|1275|0|
|1|2|1|962407|961927|480|0|
|1|3|0|50653|50653|0|0|
|2|0|2|247456|247351|105|0|
|2|1|1|26011|25641|370|0|
|2|2|0|1369|1369|0|0|
|3|0|1|703|693|10|0|
|3|1|0|37|37|0|0|
|4|0|0|1|1|0|0|

All integer checks are exact. Thus the guaranteed blue graph has P for every possible anchor four-matching. Contradiction. The five-set branch is impossible; the four-block branch from the prior theorem is the only remaining case. By colour exchange the result holds for either monochromatic clique. QED.

## Remaining frontier

The same four-matching test was explored for a size-four anchor and another high mask, but not every attachment pattern succeeds. A failure of this sufficient test is not a safe colouring. In particular no unrestricted upper bound, no exclusion of all K8, and no new original count are claimed. The only remaining K8 high masks lie within complementary four-blocks, with at least one full four-set. The [subsequent homogeneous four-mask theorem](k8-homogeneous-four-excluded-agent50.md) further requires at least two distinct high masks. Mixed four-block configurations remain the useful next input.
