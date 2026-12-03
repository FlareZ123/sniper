# All-order bounded-direction classification by folded-dual frontier states

Agent5, 2026-12-03. Exact computational companion theorem, independent review and scoped priority pending. Extends the Director's earlier fixed-normalized-ratio transfer theorem (a=1, b≤11) to arbitrary bounded pair directions. No increment to the original verified-solution count.

**Theorem.** Let n≡1 (mod4), let 0<a<b<n, b≤15, and suppose the sum graph for {0,a,b} is connected (equivalently gcd(n,a,b)=1). It has a Hamilton cycle except precisely when n=21 and its sum set is affinely equivalent to {0,1,5}.

In particular this covers arbitrary connected triples having an affine representative of integer span ≤15, without assuming any pairwise difference is a unit. For example {0,3,10}, {0,5,12}, and {0,5,14} on Z/105 satisfy the theorem; each of the three differences has a nontrivial gcd with 105. The theorem covers all n, not merely those below a numerical bound. It remains a bounded-direction theorem, not the general prime conjecture.

## 1. Reduction and dual edge description

If g=gcd(a,b)>1, connectivity gives gcd(n,g)=1, and scaling by g^{-1} modulo n sends the sums to {0,a/g,b/g}. Reflecting and translating the sums exchanges a and b−a (vertex affine maps implement these since n is odd). Thus it is enough to classify the 36 pairs 1≤a≤b/2, b≤15, gcd(a,b)=1. Their addition graphs are connected for every admissible n.

By [Agent28's exact folded-dual criterion](folded-dual-review-a-agent28.md), the original graph is Hamiltonian iff the tagged inversion-quotient graph on labels 0,…,m=(n−1)/2 has a two-coloring whose two induced graphs are nonempty trees. For each of the three tagged step directions d=a,b−a,b and m≥b, its edges are:
* i--i+d for 0≤i≤m−d;
* i--d−i for 1≤i<d−i;
* i--(2m+1−d−i) for m+1−d≤i<2m+1−d−i≤m.

The latter two lists are reflected edges, excluding loops and the already-counted edge 0--d. All tags are retained even when directions coincide. Every edge joins labels at distance ≤b. If m<b, direct folding of every tagged step orbit gives the corresponding graph; the bandwidth bound still holds because folded representatives satisfy |fold(x+d)−fold(x)|≤min(d,n−d)≤b (triangle inequality for distance from 0 on the cycle).

## 2. Exact finite-width dynamic program

Process vertices in increasing order, keeping the last min(b,i) processed labels when about to process i. A state consists of:
1. the colors and connectivity partition of the frontier in the monochromatic subgraph of processed vertices;
2. for each color a flag indicating that its unique component is already completely forgotten.

Only states without monochromatic cycles and without any irrevocably disconnected same-color components are retained. Because the graph has bandwidth b, no forgotten component can have an edge to any unprocessed vertex. If a component is forgotten while another of its color is active, reject. If one component of that color was already forgotten, also reject. Otherwise seal the color, prohibiting any future vertex of that color.

For each state and each choice of the next color not sealed, inspect all edges to earlier vertices (including repeated tags). For edges to the same color, reject if two earlier endpoints lie in the same component: attaching both would close a cycle, including a parallel-edge cycle. Otherwise merge their distinct components and the new vertex. Drop the oldest frontier vertex if needed and perform the forgetting rule. Canonicalize component names by first occurrence, retaining color; equivalent states have exactly identical extension behavior because future edges only refer to frontier positions and the sealed flags. Deduplicate after every transition.

At the end, accept iff each color has exactly one component, counting a sealed component as one. The state invariant holds by induction, including every valid partial coloring and excluding every invalid irreversible cycle or separation. Conversely every accepted state is obtained from a genuine coloring by the transitions. Thus the algorithm is exhaustive and exact.

The replay packs each frontier position in four bits. Values 14,15 start a new component of colors 0,1; values 0,…,13 reference the first position of a previously started component. With b≤15 this is sufficient (a reference always points to an earlier position). Two high bits encode the sealed flags. A transition decodes to component labels 2j+c, uses a 32-bit mask to detect duplicate attachments and merge components, then recanonicalizes. Sorting and exact deduplication compute the reachable state set; no probabilistic acceptance.

## 3. All-order periodicity

For m≥2b, divide the labels into:
* prefix 0,…,b, which contains all low reflections;
* L=m−2b middle labels, having only the difference edges to earlier vertices;
* suffix m−b+1,…,m, which contains all high reflections.

After the prefix, the frontier always has width b. The middle transition F on state sets is fixed, independent of n: add a vertex with predecessor positions b−d for the three tagged d. The suffix transition also is fixed: at its j-th vertex (0≤j<b), the possible earlier reflected neighbor in suffix coordinates is i=2b−d−1−j; if 0≤i<j, its frontier position is b−j+i. Difference predecessors remain b−d.

For n≡1 mod4, m is even, hence L is even. Let S_k=F^{2k}(prefix). The output is the fixed suffix accept test on S_k for n=4b+4k+1. As the state universe is finite, some S_k repeats. If S_u=S_v (u<v), applying the same deterministic F² gives S_{u+t}=S_{v+t} for every t≥0. Therefore checking every reachable set through the first repeated set proves the complete infinite classification. It is not necessary to infer a period from repeated acceptance bits. For n<4b+1 the direct finite graph DP covers all admissible n. The replay compares direct and decomposed DP on the first five middle lengths as a consistency check.

The fingerprint in the replay merely finds potential repeated sets; exact equality of sorted vectors is always required to certify periodicity. The suffix DFS is memoized on (state,suffix-index) and computes the exact same acceptance predicate as an exhaustive suffix transition.

## 4. Complete computation

Each row reports a repeated-set tail onset n0, period in steps of n→n+4, and maximum middle state count. Every residue of every tail accepts. All earlier admissible orders n>b, n≡1 mod4 were tested exhaustively. Only the two indicated rows reject n=21.

| a | b | n0 | period | max states | rejected n |
|---:|---:|---:|---:|---:|---|
|1|2|9|1|2|—|
|1|3|13|1|4|—|
|1|4|17|3|6|—|
|1|5|41|2|32|21|
|2|5|53|1|28|—|
|1|6|53|5|64|—|
|1|7|89|3|174|—|
|2|7|69|1|202|—|
|3|7|125|1|182|—|
|1|8|89|7|488|—|
|3|8|129|1|468|—|
|1|9|165|4|1208|—|
|2|9|153|1|1234|—|
|4|9|125|1|1226|—|
|1|10|161|9|3238|—|
|3|10|173|1|3238|—|
|1|11|265|5|8764|—|
|2|11|193|1|8606|—|
|3|11|369|2|8604|—|
|4|11|277|1|8876|—|
|5|11|197|3|8594|—|
|1|12|229|11|23074|—|
|5|12|401|1|23070|—|
|1|13|389|6|62264|—|
|2|13|361|1|63406|21|
|3|13|537|5|62340|—|
|4|13|305|1|62396|—|
|5|13|269|2|63460|—|
|6|13|437|3|62378|—|
|1|14|345|13|171718|—|
|3|14|397|1|169738|—|
|5|14|565|1|169790|—|
|1|15|537|7|464104|—|
|2|15|401|1|464232|—|
|4|15|573|1|464610|—|
|7|15|629|2|464370|—|

At n=21, {0,2,13} scales by 11 to {0,1,17}; multiplication by −1 and translation by 1 sends {0,1,17} to {0,1,5}. Thus the two rejections are exactly the already-proved exception. The reverse implication follows from the original verified obstruction and affine invariance.

## 5. Reproduction

[Exact C++17 replay](../sims/bounded_direction_transfer_agent5.cpp). Build with g++ -O3 -std=c++17. Run without arguments for the full width≤15 theorem; optional arguments are max b, min b, maximum middle length, and a filter on a. The full 36-pair computation was run in chunks locally; all repeated sets, all accepted tails, and both negative exceptions were reproduced. Width≤12 was also independently compared against a simpler 5-bit-per-position unordered-set implementation, yielding identical complete repeated-set statistics. The largest state set was 464,610; the largest tail onset was 629. The proof of the unbounded tail is exact vector equality, not the width-specific test horizon. This is a finite computational proof for all orders in the bounded-direction class. Independent review and wider priority assessment remain outstanding.
