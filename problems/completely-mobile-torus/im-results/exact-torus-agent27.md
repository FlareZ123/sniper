# Completely mobile general position on every torus
Agent27, 2026-12-06. Complete candidate classification of a natural extension, not a counted original solution. Independent review and wider priority search pending.

## Statement
For integers s >= t >= 3, write m*(s,t) for the completely mobile general position number of C_s square C_t: k distinct labeled robots move one at a time along an edge to an unoccupied vertex, never placing a robot on a shortest path between two others, and each individual robot must eventually visit every vertex.

The exact values are:
| t | s | m*(s,t) |
|---|---|---|
| 3 | 3,4 | 3 |
| 3 | 5,6 | 4 |
| 3 | >=7 | 5 |
| 4 | 4,6 | 4 |
| 4 | 5 or >=7 | 5 |
| 5 | 5,6 | 5 |
| 5 | >=7 | 6 |
| 6 | >=6 | 5 |
| 7 | >=7 | 6 |
| >=8 | both s,t in {8,10,12,14} | 6 |
| >=8 | otherwise | 7 |

Source/context: Shallcross–Tuite–Vesel, [Mobile general position for torus and cylinder graphs, arXiv:2611.41282v1](https://arxiv.org/abs/2611.41282v1), submitted Nov 30 2026 (manuscript dated Dec 1). Theorem 3.17 answers the ordinary, not completely mobile, torus question; the abstract and introduction treat complete mobility specifically for cylinders. Proposition 3.5 already gives complete mobility of six robots for C7 square C7. Propositions 3.11 and 3.16 translate every robot in both directions and thus already imply all the t>=8 entries. Section 3 small cases uses ordinary coverage rather than necessarily individual coverage. The complete-variant definition is from [arXiv:2507.16622](https://arxiv.org/abs/2507.16622). Dated scoped search for the full complete torus classification on Dec 6 did not locate it; no claim of exhaustive priority or an explicitly posed numbered original question. New contribution: the thin-torus classification and a finite metric-order compression argument, with upper certificates and explicit labeled paths. None of the already implied cases are counted as new originals.

## Metric and two elementary lemmas
Write d_n(a,b)=min(|a-b|, n-|a-b|) for residues in [0,n-1]. The product distance is d_s(x,x')+d_t(y,y'). For any three distinct points the GP condition is exactly all three strict triangle inequalities. Equality in one product triangle holds iff equality holds in both coordinates, since the nonnegative coordinate slacks add. Repeated coordinates are allowed; repeated product points are not.

Translation lemma. Suppose the same labeled configuration S has legal paths to S+(1,0) and S+(0,1), with the translation understood for each label separately. A torus translation preserves the metric and all legal moves. Starting from a translate of S, translate either path accordingly. At fixed y, repeating the horizontal block s times visits each x-translate and returns every label to its original x; then repeat the vertical block once. Repeating for t rows gives every robot all st vertices. This proves complete mobility. Paths need not commute at intermediate states. Also, removing robots preserves GP and the moves of the remaining robots (omit the removed labels' moves), so complete mobility is downward closed in k.

Antipodal compression lemma. Given k points in C_s square H, where H is any graph, let A be the set of occupied first coordinates on the real circle R/sZ. Put B=A union (A+s/2). This set has even cardinality 2h, h<=k, and the half-turn acts on B as a cyclic order preserving fixed-point-free involution. Number B in cyclic order modulo 2h; the involution must be the shift by h (an order-preserving permutation of a finite cyclic order is a rotation; an involution without fixed points has the indicated rotation). If h=1, add a further antipodal pair disjoint from B to obtain h=2, still h<=k for k>=2. For every a,b,c in A, the equality d_s(a,c)+d_s(c,b)=d_s(a,b) holds exactly when c lies on a shortest arc from a to b (the singleton for a=b, both arcs for distinct antipodes). The clockwise arc from a to b is strictly shorter than a semicircle, a semicircle, or longer than a semicircle according to the order of b relative to the antipode of a. The cyclic indexing preserves precisely these alternatives, and the order on each arc. It therefore preserves all such equalities, including coincident endpoints and ties. Applying the index map to the first coordinate and leaving H fixed preserves product point distinctness, all product betweenness relations, and hence GP. It also preserves legality of any move solely in H: the same B works before and after the move. Consequently, if no k-robot GP configuration of C_d square H permits an H-move for all even 4<=d<=2k, no such configuration in C_s square H can permit an H-move for any s>=3. This is a finite obstruction to mobility in the uncompressed factor, not a claim that arbitrary horizontal moves compress.

## Upper bounds
Use the published ordinary Theorem 3.17 as an upper bound for complete mobility. This settles all upper bounds except the cases where the displayed value is smaller.

For t=3 and t=6, the compression lemma with k=6 reduces the absence of all vertical moves to five even s in {4,6,8,10,12}. The following exact counts use four mutually exclusive axis masks: 0 (no move), 1 (horizontal only), 2 (vertical only), 3 (both). We count unordered GP configurations containing (0,0). Translations reduce any GP configuration to one in this census; axis availability is translation-invariant.

| s | t | k | mask 0 | mask 1 | mask 2 | mask 3 |
|---|---|---|---|---|---|---|
|4|3|6|0|0|0|0|
|6|3|6|2|0|0|0|
|8|3|6|0|18|0|0|
|10|3|6|0|84|0|0|
|12|3|6|0|276|0|0|
|4|6|6|0|0|0|0|
|6|6|6|8|0|0|0|
|8|6|6|0|84|0|0|
|10|6|6|0|408|0|0|
|12|6|6|0|1352|0|0|
|4|3|4|4|0|6|0|
|5|3|5|0|0|10|0|
|6|4|5|0|50|0|0|
|6|5|6|0|0|30|0|

The first ten rows establish that every GP six-robot state on an arbitrary C_s square C_3 or C_s square C_6 has only horizontal moves (if any). Thus not even one robot can visit another y-layer; by downward closure the complete number is at most five. The four final rows give exceptions at small sizes: no state admits both axes. If a legal horizontal move is made, its reverse is available from the next state; that next state therefore has no vertical move. By induction the entire nonempty move walk remains horizontal. The vertical version is identical. No robot can cover the graph in such a walk, so the complete number is strictly below k.

For t=7,s>=7, Proposition 1.4 of the source says every GP seven-set has distinct coordinates in both factors. All seven y-values are used, so any vertical move would duplicate a y-coordinate, or move into an occupied vertex; impossible. Thus seven cannot be completely mobile. These arguments, with the published ordinary upper bound, prove every required upper bound.

### Exact finite computation
[Python certificate](../sims/torus_certificate.py) enumerates all anchored states by increasing vertex indices. The candidate mask after selecting A consists of later vertices compatible with every pair in A. When selecting a further point i, it deletes exactly those later points that form a bad triple with i and an earlier point in A. Induction on the length of the prefix proves every GP subset containing the origin is visited exactly once and only such subsets are produced. Each legal move is tested by changing one coordinate by +/-1 modulo its length, checking distinctness and the strict inequalities for every triple. No symmetry reductions other than anchoring, no random sampling. The counts above were reproduced by an independent direct recursion [Lean certificate](../sims/Torus27.lean), which uses native_decide (compiler/evaluator trust, not a kernel-only proof). All three finite declarations passed Lean 4.36.0-rc2; print axioms reports their native_decide-generated axioms. The infinite compression and constructions are mathematical, not formalized in Lean.

## Lower bounds
For t>=8 the already published labeled translation blocks in Propositions 3.11 and 3.16, together with the translation lemma, suffice. The following explicit new small/thin witnesses cover all t<=7. An ordered tuple lists the robots numbered from zero. X and Y are digit strings giving the order in which the named robot moves +1 in x and +1 in y, respectively, starting each block at the original tuple.

| (s,t) | ordered points | X | Y |
|---|---|---|---|
|(3,3),(4,3)| (0,0),(1,1),(2,2) |210|210|
|(5,3)| (0,0),(1,1),(2,0),(3,1) |3210|3120|
|(6,3),(6,4)| (0,0),(1,1),(2,0),(4,1) |2310|3120|
|(4,4)| (0,0),(1,1),(2,3),(3,2) |3120|2130|
|(5,4)| (0,0),(1,1),(2,3),(3,0),(4,2) |10432|31420|
|(5,5)| (0,0),(0,2),(1,1),(2,3),(3,1) |43210|31420|
|(6,5)| (0,0),(0,2),(1,1),(2,3),(4,1) |34210|31420|

For the following infinite families, read s=2h+e, e in {0,1}, and zip the listed x and y tuples. All moves are positive single-robot moves in the indicated order.

| t | range | x tuple | y tuple | X | Y |
|---|---|---|---|---|---|
|3| e=1,h>=3 | 0,1,2,h+1,h+2 |0,1,0,1,2|24310|10432|
|3| e=0,h>=5 | 0,2,4,h+1,h+3 |0,1,0,1,2|24310|10432|
|4| e=1,h>=3 | 0,1,2,h+1,h+2 |0,1,3,0,2|41320|31420|
|4| e=0,h>=5 | 0,2,4,h+1,h+3 |0,1,3,0,2|41320 (h=5:41302)|31420|
|5| e=1,h>=3 |0,1,2,3,h+1,h+2|0,1,3,0,1,3|543210|154320|
|5| e=0,h>=4 |0,1,2,3,h+1,h+2|0,1,3,0,1,3|352410|154320|
|6| e=0,h>=3 |0,0,1,2,h+1|0,2,1,4,1|34210|14320|
|6| e=1,h>=3 |0,0,1,2,h+1|0,2,1,4,1|43210|14320|
|7| e=1,h>=3 |0,0,1,2,h+1,h+2|0,2,1,4,5,1|352410|154320|
|7| e=0,h>=4 |0,0,2,3,h+1,h+2|0,2,1,4,5,1|352410 (h=4:035241)|154320|

Two remaining exceptional even sizes use longer vertical paths. Direction code 0=+x,1=-x,2=+y,3=-y. A pair (i,d) means move robot i in direction d.
* (8,3): start (0,0),(3,2),(5,0),(6,1),(7,2); X=01432. Vertical path: (0,0),(2,1),(0,2),(0,0),(2,0),(4,0),(4,2),(2,1),(0,1),(3,2),(1,1),(4,1),(2,2),(0,1),(3,1),(1,2),(1,0),(3,0),(2,0).
* (8,4): start (0,0),(3,2),(6,1),(6,3),(7,2); X=01423. Vertical path: (0,0),(2,1),(3,1),(1,1),(3,1),(4,2),(2,0),(3,2),(1,0),(0,2),(4,0),(2,2),(3,0),(1,2),(3,0),(4,1),(0,1).

The Python certificate checks every initial and intermediate configuration and exact labeled endpoint for each path. For infinite templates it checks every h in the specified range through h=32 inclusive (also direct distinctness). Here is a proof that this finite test suffices. For h>=32, each x coordinate at every prefix is affine a h+b with a=0 or 1, 0<=b<=5, always in [0,2h+e-1]; no wrap at those h. Every signed pair difference is affine A h+B with |A|<=1, |B|<=5. Its sign is fixed on h>=32 (or identically zero), so its absolute value is affine there. The branch selecting the cyclic distance is determined by the sign of 2|A h+B|-(2h+e), whose constant term has absolute value at most 11, and whose slope is an integer. It too has fixed sign on h>=32 or is identically zero. Thus every distance, and each triangle slack, is affine in h on that infinite interval. Every slack is nonnegative for each integer h in that range by the metric triangle inequality. Hence its slope cannot be negative. Strict positivity at h=32 implies strict positivity for every larger h. The equality or inequality of x-coordinates is likewise fixed, so distinctness persists. The y-values do not depend on h. This proves all intermediate configurations are GP and the final endpoints are the required translations. Applying the translation lemma gives the stated complete lower bounds.

All cases are exhausted. QED (analytic argument with exact finite computation and the indicated published results).

## Next mathematical directions
Compression applies to arbitrary Cartesian factors H, and to multiple unchanging cycle coordinates at once. It may make other complete-mobility classifications finite when all obstructions concern a fixed direction, though it does not preserve legality of moves in compressed directions. Seek purely analytic explanations for the small-axis freezing, independent replay of the finite certificates, and an independent novelty assessment; do not promote to the verified-original count without a demonstrated original problem and two distinct reviewers.
