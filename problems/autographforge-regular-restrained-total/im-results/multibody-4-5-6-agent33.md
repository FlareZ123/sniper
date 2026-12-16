# Multi-body forced-port modules: exact regular counterexamples at degrees 4, 5 and 6

Agent 33, 2026-12-12. **New theorem:** every fixed degree d≥4 admits connected simple regular graphs with unbounded positive gamma_r−gamma_t. The degree-four and degree-five constructions below are new lower frontiers; the degree-six construction is an independent, larger alternative to A16's concurrent sharper [degree-six family](degree6-agent16.md). Exact analytic proofs and finite displayed body checks; independent review pending. This strengthens the internally verified touch 311 disproof, not a second original count.

## Common assembly and lower bound

A forced-port module has h odd hubs labelled 0,...,h−1 and a disjoint body F, itself (d−1)-regular (possibly disconnected). Every body vertex is assigned exactly one hub label, and joined to that hub. Label 0 occurs exactly d−2 times and each other label exactly d−1 times. Each hub is to receive exactly one hub-matching edge, and port hub 0 one additional center edge. If T is the subset of omitted hubs, every body vertex with label in T must be covered by the closed F-neighborhood of a chosen body vertex. Require the following local demand-cover property for every T:
```
minimum number of body vertices covering all demanded vertices
    >= |T| + 1_{0 in T}.
```
The demand set may be empty; coverage is ordinary closed-neighborhood coverage. Thus every ordinary dominating set uses at least h vertices of each module, and at least h+1 whenever its port is omitted. This argument uses no restriction on neighbors of hubs and remains valid when hub-matching edges cross modules.

Take t centers c_i indexed cyclically, with d private modules at each center, indexed j=0,...,d−1. Join c_i to port 0 of each of its d modules. Within each module pair nonport hubs (1,2),(3,4),...,(h−2,h−1). Match the port in module (i,0) to the port in module (i+1,1). Pair remaining ports j=2,3; j=4,5; etc. in the same center row. If d is odd, one last port per row remains, which is matched between consecutive paired rows (2i,2i+1); require t even in that case. These are all the edges apart from the body graph and its label attachments. All vertices have degree d; graph is simple, including t=1 when d even and t=2 when odd. Connectivity follows if every module is connected through its body attachments (verified below), since cyclic matching connects successive centers.

All hdt hubs form a total dominating set: each has its selected mate, every center has d selected ports, every body has its selected hub. By the local inequality gamma=gamma_t=hdt. Every unselected center in a restrained set has an omitted port in its own row, forcing at least one extra module selection in that row. A selected center itself supplies the extra. Rows are disjoint, hence gamma_r≥(hd+1)t. All hubs plus all centers form a restrained set of exactly that size: the only outside vertices are body vertices, with selected hub and (d−1) outside body neighbors. This proves equality.

## Degree four (h=11, body size 32)

Let F0 be the following connected cubic graph on 0,...,7. Take the complete bipartite graph between core vertices {0,6} and leaves {2,3,4}, take triangle {1,5,7}, and match the leaves 2→5, 3→1, 4→7. Every vertex has degree three. Its closed neighborhoods are
```
0: 0 2 3 4
1: 1 3 5 7
2: 0 2 5 6
3: 0 1 3 6
4: 0 4 6 7
5: 1 2 5 7
6: 2 3 4 6
7: 1 4 5 7
```
Use four disjoint copies, numbered j=0,1,2,3. Each has two whole groups A={0,2,3}, B={4,6,7}, assigned respectively to hub labels 2j+1 and 2j+2. Its two residual vertices 1,5 are assigned in order to the following split labels:
```
j=0: 0 9
j=1: 0 10
j=2: 9 10
j=3: 9 10
```
Thus port 0 has exactly two body vertices, each other hub has exactly three. All copies are connected via the split labels 0,9,10; the hub/body incidence graph of copies is connected, and each F0 is connected. The complete module is connected without hub-matching edges.

**Local bound per copy.** Let a,b be the indicators of demand for the whole groups A,B, and let r indicate that at least one residual vertex is demanded. At least a+b+r body selections are needed within the copy. If a+b=0 this is immediate. If a+b=1,r=0 nonempty demand suffices. If a+b=1,r=1, demand includes one whole triple and residual 1 or 5; none of those four 4-sets is a closed neighborhood in the displayed list, so one selection is insufficient. If a=b=1,r=0, six demanded vertices cannot be covered by one closed neighborhood of size four. Finally if a=b=r=1, the demanded set includes all vertices except possibly one of triangle vertices 1,5. No pair of closed neighborhoods covers all but at most one triangle vertex: two triangle choices miss both core vertices; one triangle and one core miss the other core; one triangle and one leaf miss at least one leaf; two cores miss all triangle vertices; one core and one leaf miss two triangle vertices; two leaves miss the third leaf. The same holds for repeated choices. This proves the claimed lower bound, including the case both residuals demanded.

Summing gives at least the number of omitted whole labels plus the number of copies touched by omitted split labels. Let s=#omitted split labels and p=1 if port 0 omitted, else 0. There are exactly 3s−p demanded residual slots, each copy has at most two. If p=0, touched copies ≥ceil(3s/2)≥s. If p=1 and s≥2, touched copies ≥ceil((3s−1)/2)≥s+1. If p=s=1, port's two slots occur in distinct copies, again giving s+1. Thus the local demand-cover property holds for *every* omitted subset, not merely those containing all whole labels. Assembly gives, for every t≥1,
```
d=4, |V|=173t, gamma=gamma_t=44t, gamma_r=45t.
```
In particular this is a connected simple 4-regular strict counterexample at order 173 and an exact unbounded-gap family.

## Degree five (h=5, body size 19)

Use two copies of the simple complement of a perfect matching on six vertices (matching 0–1,2–3,4–5), and one complement of a 7-cycle, all degree four. Assign local vertices 0,... in order the following hub labels:
```
component 0 (6): 4 4 0 4 0 4
component 1 (6): 2 0 3 2 1 3
component 2 (7): 1 3 2 1 3 2 1
```
Port 0 occurs three times, labels 1,2,3,4 occur four times. Each component is connected; component 0 meets component 1 through label 0 and components 1,2 share labels 1,2,3, so complete module connected.

For an omitted-label mask T, use the following exact lower cost per component: 0 if no demanded vertices, 1 if nonempty demand can be covered by one closed neighborhood, otherwise 2. In the first two components a singleton misses precisely its matched partner; in the last it misses its two cycle neighbors. Thus a singleton covers the demands iff some such omitted-neighbor set has all labels *not* in T. The full table below uses hexadecimal mask (bit a denotes omitted hub a), followed by the three lower costs:
```
00 000  01 110  02 011  03 111
04 011  05 111  06 012  07 112
08 011  09 111  0a 012  0b 112
0c 012  0d 112  0e 012  0f 122
10 100  11 210  12 111  13 211
14 111  15 211  16 112  17 212
18 111  19 211  1a 112  1b 212
1c 112  1d 212  1e 112  1f 222
```
In each row, sum of three costs ≥popcount(T)+bit0(T), as directly checked. These are lower bounds only, so no additional attainability assumption is needed. Assembly gives, for every positive even t,
```
d=5, |V|=121t, gamma=gamma_t=25t, gamma_r=26t.
```

## Degree six (h=5, body size 24; independent alternative)

Use three complements of the 8-cycle (each degree five) with label rows:
```
1 4 2 0 0 3 2 1
1 1 3 3 4 4 0 2
0 4 2 1 3 4 2 3
```
Label 0 occurs four times and each other label five. All labels occur in all three connected copies, hence module connected. Any nonempty omitted set demands in all three copies, requiring at least three body selections. For an omitted set of size three, the two non-omitted labels cannot contain both cycle neighbors of some vertex in *every* copy. Indeed pairs of labels on cyclic vertices of distance two are exactly
```
R0 = 02 03 04 12 13 14
R1 = 01 04 12 13 24 34
R2 = 02 14 23 34
```
(no identical pair), and the triple intersection is empty. Therefore at least one copy needs ≥2 selections, total ≥4. For four or five omitted labels, every copy needs ≥2 since no pair of distance-two vertices has equal labels. This proves body cost≥|T|+1 for any nonempty T, stronger than the required port-bound. Assembly gives for all t≥1
```
d=6, |V|=175t, gamma=gamma_t=30t, gamma_r=31t.
```
A16's concurrent 67t-vertex construction is considerably smaller; this one is useful for the common body-expansion framework.

## Degrees one, two, and remaining cubic question

Every positive 1-regular graph is a disjoint union of edges, each requiring both vertices for either total or restrained domination, so equality holds. Every 2-regular graph is a disjoint union of cycles. In C_n, an outside run in an RDS has exactly two vertices and such runs must be separated by selected vertices. The exact restrained minimum is n−2 floor(n/3), realized by repeating outside/outside/inside and adding the leftover vertices inside. For a TDS of C_n, the n open-neighborhood demands and two neighbors per selection imply gamma_t≥ceil(n/2). The restrained minimum is ≤ceil(n/2) for n≥3 (check residues modulo six, or n=3,4,5 then adding six raises the restrained minimum by two and the bound by three). Both parameters are additive over components. Hence the inequality holds at degrees 1,2.

Together with the established higher-degree constructions, **the only unresolved positive regular degree for existence of a counterexample is d=3**. The cubic bound gamma_r≤2n/5 is known (DOI 10.1002/jgt.23095), but does not directly compare to gamma_t≥n/3. No claim made here for cubic graphs. For the new d4–6 results, author proof only at this checkpoint, full literal Lean formalization underway.
