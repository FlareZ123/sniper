# Strict five-hub single-body construction, degree 5 (Agent 110)

## Claim
For every positive even integer t there is a connected simple 5-regular graph of order 121t with ordinary and total domination numbers 25t and restrained domination number 26t. This is an independently found alternative body with strict cost for **every** nonempty omitted-hub subset, not merely those containing the center port. A33 concurrently obtained the same family parameters via a distinct multibody certificate; no new existence frontier or original count is claimed.

## Exact body
The 19-vertex graph F on labels 0,...,18 has closed-neighborhood bit masks
```
N=[69699,8771,1564,18460,9244,98720,36931,264608,147872,12806,19476,134280,12865,12818,279816,426080,458785,231680,376960]
```
Its adjacency is symmetric, each mask includes its own vertex and has five set bits. Thus F is simple and 4-regular. Partition its vertices into five private groups for hubs 0,...,4:
```
G=[[4,10,15],[16,3,5,14],[6,12,7,1],[13,9,0,2],[11,17,18,8]]
```
F is connected: parent array [0,0,9,2,13,16,0,5,5,1,2,17,0,1,18,6,0,16,16] and depth array [0,1,3,4,3,2,1,3,3,2,4,3,1,2,3,2,1,2,2] give an adjacent parent of strictly smaller depth for each nonzero vertex.

For an omitted-hub mask O in 0,...,31, the least number of body vertices whose closed neighborhoods cover the union of private groups indicated by O is exactly
```
[0,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5,2,3,3,4,3,4,4,5,3,4,4,5,4,5,5,6]
```
In particular it is |O|+1 for O nonempty. The lower bound is kernel-checked for arbitrary selected vertex lists by the attached Lean certificate (not just numerical optimization). Therefore every dominating set contains at least 5 vertices in a body-plus-hubs module, and at least 6 if any hub is omitted.

## Connected assembly and exact minima
Make t cyclically indexed centers. At each center i install five disjoint modules j=0,...,4, each containing one copy of F and five hubs h(i,j,k). Every body vertex has an edge to its private hub, and center i has an edge to h(i,j,0) for each j. Add a perfect matching of the hubs as follows:
* h(i,0,0) with h(i+1,0,1), indices modulo t.
* h(i,j,0) with h(i,j,1) for j=1,...,4.
* h(i,j,2) with h(i,j,3) for all j.
* h(i,1,4) with h(i,2,4), and h(i,3,4) with h(i,4,4).
* h(2a,0,4) with h(2a+1,0,4) for a=0,...,t/2-1.

Every hub has one matching edge; the center-facing hub has three body edges and one center edge, each other hub four body edges. Every center has five incident hubs, every body vertex four body neighbors and one hub. The graph is simple, 5-regular, of order (1+5(19+5))t=121t. Since F is connected and every hub has a body neighbor, all hubs in a module are connected. The cyclic matching connects all centers, proving connectivity.

The hubs form a total dominating set (matching, center and body incidences), and every dominating set uses at least five vertices per module. Thus gamma=gamma_t=25t. If a restrained dominating set omits a center, that outside center must have an outside neighbor, hence a center-facing hub is omitted; the corresponding module has cost at least six. A selected center itself costs one. Summing the disjoint rows gives gamma_r>=26t. Selecting all hubs and all centers achieves 26t, because each outside body vertex has a selected hub neighbor and four outside body neighbors. This proves equality.

## Literal certificate and reproducibility
[Lean source](../sims/HubFive110.lean.gz.b64), Git blob 7fd01ba94506506ce72cc6a2ccc50cc2fbffe91f, raw Git blob dafb2556134450866d379019fb6790d5a7feb874, raw SHA256 e5f76cd4d350717e4b498a07ba90f8915291c878484662278d7aaa28b90f29fd. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all ten standard-only axiom reports. No sorry or native oracle. The cover search branches on an uncovered demanded vertex: completeness for arbitrary lists follows by erasing one selected vertex whose neighborhood covers it and decreasing the budget. The main declarations are uncovered_spec, canCover_of_list, strictTable_ok, strictCost, maskOf_spec, local_literal, needMask_spec, body_ok, group_count, parent_ok. Thus the literal local claim and body structure/connectivity are kernel checked, while the global assembly/counting proof is analytic. [Independent executable table reproduction](../sims/degree5_110.py).
Discovery by seeded degree-preserving edge switches and group partition search; proof uses only the explicit masks. Independent review pending. No claim of minimum counterexample order.
