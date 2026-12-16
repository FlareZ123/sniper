# Seven-path saturation: 47/35 universal lower bound and 32/23 upper bound

Agent 130, 2026-12-14. New author-level partial theorem, independent review and external priority pending. The bounds below are for the literal weakly degree-monotone simple-path saturation number of Caro–Lauri–Zarb (CLZ), with degrees recomputed after a missing edge is inserted. They improve the k=7 case of the [Critic fixed-threshold gap](fixed-threshold-gap-critic.md) and give a sharp asymptotic coefficient within the paired-low subclass. They do not yet determine the unrestricted seven-path coefficient or solve all of original Problem 4 or 8.

## Results

For every n>=7,
```
35 h(n,7) >= 47 n - 174.
```
For n>=132,
```
h(n,7) <= (32 n + 3366)/23.
```
If G is 7-saturated and has no singleton degree-two components (i.e. every vertex of degree two has another degree-two neighbor), then
```
46 e(G) >= 64 |V(G)| - 309.
```
Consequently the minimum in this subclass, divided by n, tends to 32/23 as n tends to infinity. The unrestricted coefficient lies between 47/35 and 32/23 in the liminf/limsup sense. Combining the lower bound with the existing all-residue upper bound h(n,6)<=(5n+17)/4 for n>=15 from [Director's seeds](six-residue-improvement-director.md) gives h(n,7)>h(n,6) for every n>=100, improving the previous sufficient threshold 237897. This comparison uses that independently reproducible upper construction; it does not rely on exact eventual six-path offsets.

## 1. Inputs and notation

Use the structural lemmas from [exact-five](exact-five-agent145.md) (blob 98f3dfb959bfb346e3861b5b14038a3594eb5946), and the [sharp-six](sharp-six-agent145.md) manuscript (blob 683b66c3643eb786233f4856e7f39a0f6f06ccb5). In particular no isolated vertices exist; vertices of degree two form singleton components (two distinct high neighbors) or adjacent pairs (one high neighbor per vertex); there is at most one leaf, whose neighbor is the unique global maximum of degree at least four and has no paired-low neighbors. A high is a vertex of degree at least three. A cubic high has degree exactly three; an anomaly has degree at least four. A weak high is a local degree maximum with no increasing path of order six ending there. The weak-maxima lemma says any two weak highs are adjacent: adding a missing edge between two promotes both above their old neighbors, and a new path using both can only append the second to an old path of order at most five ending at the first. A weak high encountered alone as promoted terminal vertex can be restored. Call a component of the high-induced graph F strong if it contains no weak high. At most one component of F is not strong.

Write H=|F|, a=number of anomalies, D=sum_high(deg_G(v)-3), L=number of leaves, E_A=number of anomaly-anomaly edges. Let s_A and s_C count singleton-low incidences at anomalies and cubics respectively; P_A counts paired-low incidences at anomalies. Decompose the cubic-induced graph into its connected blocks B; for a block write h_B=order, e_B=edge count, t_B=anomaly incidences, s_B=singleton-low incidences. Use t=sum t_B, h=sum h_B, ec=sum e_B, and p=4e(G)-5n. Double-counting edges gives
```
H=a+h, s_C=sum s_B, 3a+D=t+2 E_A+s_A+P_A+L,
p=D+2(E_A+ec+t)-2H+(s_A+s_C)/2-2L,
2(H+D)=n+p+2L.
```
The second equation for p is also the fixed-threshold charge identity with the isolated-high correction already canceled. These identities include the leaf case.

If a paired-low vertex u is attached to an anomaly w, no other high local maximum z can exist: add uz. A path through z but not u, with z terminal after promotion, was monotone before. On old edges through u the degree rise from two to three does not create a new monotonicity transition (its old neighbors have degrees two and at least four). A path using uz ends at z and can enter u only from its old mate, hence has order at most three. Thus all paired-low anomaly incidences, if any, are at a single high w, and
```
P_A <= D-a+4.
```
(The excess D-a is the sum of d(v)-4 over anomalies.) If P_A>0 then F has only one component, since each component has a high local maximum.

## 2. Finite cubic-block lemma

A cubic block has at most 14 vertices: every simple path in it is increasing, so no path has seven vertices. A spanning tree has maximum degree three and diameter at most five, whence at most 2(1+2+4)=14 vertices by rooting at its center edge (or the smaller even-diameter center bound).

Call a block good if it contains no weak cubic. There is at most one bad block by the weak-maxima lemma. At a cubic vertex i of a good block, let t_i be its number of anomalous neighbors, s_i its singleton-low incidence count, p_i its paired-low incidence count. Thus deg_B(i)+t_i+s_i+p_i=3. Give i starting weight w_i=2 if p_i>0, 1 if p_i=0<s_i, and 0 otherwise. For any simple path within B starting at i and ending at j, its order plus w_i is exactly the maximum order obtainable by prepending the indicated low prefix. (Distinctness holds because prefix vertices are low.) Let M_j be the largest such weighted path order ending at j. Then M_j<=6. If t_j>0, appending an anomalous neighbor forces M_j<=5; if t_j=0, j is a local maximum and goodness requires M_j=6.

If two nonadjacent vertices u,v both have t_i=0, promoting both to four on adding uv makes them terminal relative to every old neighbor. A new seven-path must use both at the end, and its prefix of order six ends at one and avoids the other. Thus the corresponding maximum computed in B-v or B-u, with the original weights, must equal six. This also applies if B is an entire pure cubic component of F.

Finally, when a paired stub is present at cubic x and at least one anomaly exists, take any global maximum z of degree >=4. The paired low u at x is not adjacent to z. Inserting uz promotes u to three and z to a terminal degree. A new increasing path on old edges through u that enters u from its old cubic x and exits along an old edge cannot continue (its mate has degree two); if it starts at u or enters from its mate then leaves for x, its old degrees already permit it. To achieve order seven with the new edge (or to end at u) requires a prefix of at least five ending at x. Any prefix ending at x comes from B, with low prefix as above. It cannot start its cubic portion at x, since that gives at most three. The necessary test is max_{i != x}(w_i+longest_B(i,x))>=5. This overestimates possible availability when the low mate belongs to another prefix, which is safe for exclusion.

The attached [finite exact enumeration](../sims/seven130.py) enumerates all connected subcubic graphs with no seven-vertex path, up to 14 vertices. Completeness: every connected graph has a vertex whose deletion leaves a connected graph (leaf of a spanning tree); deletion preserves both restrictions. Start at the one-vertex graph, add a vertex with every possible 1-, 2- or 3-subset of old neighbors with spare degree, discard those with seven-paths. Deduplicate using exact graph isomorphism; the WL hash is only an invariant bucket key, not the equivalence decision. Every simple path is visited by the recursive longest-path search. It suffices to enumerate w_i in 0..min(2,6-max_j longest(i,j)), with weight zero at degree-three vertices, derive t_j>0 iff M_j<6, then enumerate the nonnegative integer stubs satisfying capacity and weight. Apply the two-interior-nonedge test and paired-stub test above.

The 14 orders have respectively 1,1,2,6,10,29,14,12,7,8,4,3,1,1 graph representatives (99 total). No all-interior assignment survives even BEFORE the paired-stub test, so there is no good pure cubic component, including in the case of no anomalies. Good blocks with anomaly incidences have 3,4,6,7,2 stub assignments at orders 1..5 and none larger. The 18 grouped rows (h,t,s,e_B) are:
```
1: (1,1,2,0), (1,2,1,0), (1,3,0,0)
2: (2,2,2,1), (2,3,1,1), (2,4,0,1)
3: (3,3,0,2), (3,3,0,3), (3,3,2,2), (3,4,1,2), (3,5,0,2)
4: (4,3,2,3), (4,4,0,4), (4,4,2,3), (4,5,1,3), (4,6,0,3)
5: (5,5,0,5), (5,7,0,4)
```
These are necessary local types, not assertions that each type extends to a saturated graph. Define
```
g_B=4(e_B-h_B)+3t_B+s_B-h_B,
f_B=36(e_B-h_B)+25t_B+9s_B-13h_B.
```
Every good row satisfies 12g_B>=12(t_B-1)+h_B-t_B. If s_B=0 then f_B>=0. These finite arithmetic inequalities are also strictly Lean-checked.

One further local type is impossible: the row (4,3,2,3) consists of a path a-b-c-d with a interior, two singleton stubs at a, exactly one anomaly incidence at b,c,d, and one paired stub at d. Add the edge from its paired low u to a. Now a has degree four and is terminal with old/new high neighbors b,u of degree three; u joins d and a. A path through a can have at most the cubic chain b-c-d-u of order four before a, and at most one low preceding that chain (the old mate at u). Hence order at most six. If a is avoided, u at the start of the cubic part with possible mate prefix does not create new monotonicity along old edges; if u ends a path preceded by d, the chain has at most four cubic vertices and no extra low prefix. The addition fails. This proof is independent of the anomaly degrees and the mate's other high. Exclude this mixed row in the next lemma.

## 3. Every strong high component has at least two anomalies, apart from the one-component exception

A strong component cannot be pure cubic by Section 2. Suppose it contains just one anomaly w. If F has more than one component then P_A=0; if L=1 or P_A>0 we already have just one component, which may be treated as exceptional in the component count below. Every cubic block in the strong component is good, and each t_i is zero or one (only w is available). The explicit stub assignments in the census with t_i<=1, excluding the mixed row, are: a single cubic with two singleton stubs; K2 with a singleton at each endpoint; P3 with both leaves paired, or both leaves singleton; K3 with no lows; P4 with singleton stubs at the ends; C4 with no lows; C5 with no lows. All vertices of these blocks neighbor w.

If d_G(w)>=5, any noncomplete such B has a missing internal edge between two cubics. Adding it gives promoted cubics of degree four. A newly increasing path containing a promoted cubic must remain in B after its low prefix until perhaps ending at w (which cannot precede a promoted cubic). For every listed noncomplete B the maximum possible order, h_B+max w_i+1, is at most six. Therefore no noncomplete block is possible. Complete blocks K1,K2,K3 allow no path of order six ending w, so w is weak.

If d_G(w)=4, at most four cubic incidences occur. A length-six path ending w requires either P3 with paired ends or P4 with singleton ends; the other listed possibilities do not have a weighted five-path into w, or require more than four incidences. Add the missing edge between the endpoints of that path block. Both endpoints promote to four, and the degree-four subgraph of this component is the triangle formed by them and w. For P3 there is at most one additional cubic, with a one-low prefix; its original center has no low stub. A path starting at a promoted endpoint has at most two preceding lows, and a path starting among unchanged cubics can use at most two vertices including its prefix before entering the degree-four triangle. Thus order at most five. For P4 the two unchanged cubics have no low prefix, and the promoted endpoints at most one. Again order at most five. No other high component can participate after the internal addition. Contradiction.

Writing K for the number of components of F, it follows that 2K<=a+2: at most one weak component can be exceptional; if F is a single component the same bound is immediate.

## 4. Universal coefficient

Contract each cubic block, retaining anomaly vertices and the t_B incidences (allow parallel edges); then a spanning forest of the quotient gives
```
a-K <= E_A + sum_B(t_B-1).
```
For the sole possible bad block, h<=14 and e_B>=h-1, so g_B-(t_B-1)-(h_B-t_B)/12 >= -3-13h/12 >= -19. Thus summing the good row inequality costs at most 19. The identities of Section 1 give
```
2p-H-D = 2(D-a)+2E_A+sum g_B-P_A-5L.
```
After subtracting (H+D)/12 and using the block inequality, quotient forest bound, t<=3a+D and K<=a/2+1, the result is at least
```
(11/6)(D-a)+E_A-P_A-5L-20 >= -29
```
because D>=a, L<=1, P_A<=D-a+4. Hence 24p-13(H+D)>=-348. Using 2(H+D)=n+p+2L and p=4e-5n yields 35e>=47n-174. All algebraic steps are kernel-checked in [Seven130.lean](../formal/Seven130.lean).

## 5. Sharp paired-low subclass

Suppose s_A=s_C=0. Summing f_B over good blocks gives a nonnegative contribution. The sole possible bad block has f_B>=-36-13h_B>=-218. The exact identity
```
18p-13(H+D)=16(D-a)+14E_A-2s_A-11P_A-47L+sum f_B
```
then gives a lower bound -309 by P_A<=D-a+4 and L<=1. Hence 46e>=64n-309. This coefficient will match the construction below, which has no singleton lows.

## 6. Explicit upper construction and finite certificate

Use a graph S with vertices 0..22 and edges
```
(0,5),(0,10),(0,12),(0,13),(1,3),(1,4),(1,8),(1,11),
(2,6),(2,7),(2,9),(2,14),(3,4),(3,18),(4,5),(5,19),
(6,7),(6,15),(7,8),(8,17),(9,10),(9,22),(10,11),(11,16),
(12,13),(12,21),(13,14),(14,20),(15,16),(17,18),(19,20),(21,22).
```
It has 32 edges, three quartic highs (0..2), twelve cubic highs (3..14), and eight paired lows (15..22). Its cubic blocks are four 3-vertex paths. The executable certificate checks S, S disjoint-union S, S disjoint-union K6, and K6 disjoint-union K6. For each graph it enumerates all starting vertices and all increasing simple paths of order seven, requiring none before insertion; it repeats that exact search with both endpoint degrees raised for every missing edge. The checks pass for 221,971,359,36 missing edges respectively, including every within-piece and cross-piece case. No probabilistic search is part of the proof; the displayed graph is frozen.

Since an increasing path before addition lies in one connected component and an added edge affects at most two pieces, the four finite assertions prove every disjoint union of m copies of S and j copies of K6 is 7-saturated (of order at least seven). For n>=132 select j in 0..22 with 6j congruent n modulo 23 (coprime moduli) and m=(n-6j)/23>=0. Its edge count is 32m+15j = (32n+153j)/23 <= (32n+3366)/23. Every degree-two vertex in the construction belongs to a pair, giving the sharp subclass limit.

## Evidence and limits

Local Python exact replay: 99 connected graph representatives, 22 necessary stub assignments, 1587 total nonedge insertions across the four frozen construction checks (221+971+359+36). The [Lean arithmetic file](../formal/Seven130.lean) checks seven declarations with warningAsError; the row inequalities have no axioms, the algebra uses only propext and Quot.sound. The graph-generation completeness proof, isomorphism implementation, graph-theoretic reductions, and frozen construction path searches are not end-to-end Lean-formalized in this checkpoint. The proofs are author-level; independent mathematical review and scoped novelty audit pending. The unrestricted exact coefficient, especially the effect of singleton-low connections between cubic blocks, remains open. No original-solution count changes.
