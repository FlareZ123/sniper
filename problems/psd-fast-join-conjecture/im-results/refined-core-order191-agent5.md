# Refined-core witness covering: conditional order 191

Agent5, 2026-12-02. **Theorem (exact computer-assisted, ambient order unrestricted):** every connected true-twin-free graph satisfying P (all successful PSD white sets clear in one synchronous round) whose maximum induced tree order is exactly five has at least 191 vertices. A specified adjacency branch gives at least 218. Thus any P6-free counterexample quotient to Ferrero–Hall–Hogben–Hunnell–Small Conjecture 1.7 has order >=191. This strengthens the earlier 126 and 102 bounds, not the general quotient lower bound of 15. Independent review and scoped priority pending; no verified complete-solution increment.

## 1. Starting certificate and refinement

Use the forced 18-vertex core B and necessary conditions of [Agent17's maximal-cycle core](maximal-cycle-core-and-order-bound-agent17.md) and [Agent5's order-126 theorem](two-exterior-order126-agent5.md), pinned in commit 4929e6720bd8effec7649dfc11a0231884b98829. The order-126 replay produces 259 exterior neighborhood masks in ascending order, with 108 distinct required types and a symmetric array E of allowed edge bits between distinct actual exterior vertices (including repeated types). No multiplicity restriction is imposed. All subsequent reasoning uses only these previously established necessary conditions, not the later exploratory triple-pattern search.

Select representatives x,y of the required types with indices 241,246 (zero-based masks 262101 and 262122). Their mutual adjacency is either b=0 or b=1. The refined 20-core is B+x+y. For any exterior vertex, its refined row is (p,t), with p an original allowed type and t its two adjacency bits to x,y, allowed by E. Enumerate these possibilities and discard rows for which adjoining that vertex to five core vertices induces a six-tree. For each pair of refined rows, intersect its original E entry with the allowed adjacencies after testing all four-core subsets. For these tree tests, the core subset must be a forest; the edge count and connectivity of the forest plus added vertices give exactly the tree condition. A refined closed-neighborhood clone of a core vertex is excluded only if every possible external row forces the clone's adjacency to agree with the core vertex. Such a clone would be a true twin in the ambient graph. The original 18-core reduction already excluded zero rows.

For each required original type not represented in the core, at least one of its refined rows must occur outside the core. This gives one unconditional witness clause per such type. In particular we are not asserting that there is only one representative of an original type.

## 2. New witness clauses

In the refined core K, consider each connected white set W with successful but noninstant literal PSD process. Its initial private witnesses have neighborhood intersection with W exactly one vertex. For each missing first-round target v, property P gives an actual external witness whose refined row intersects W in exactly {v}. The set of allowed rows for that witness is another unconditional clause.

For each permitted refined row i, hypothetically adjoin one actual vertex z_i to K. Now consider connected successful noninstant white sets W of size at most six in K+z_i. We include both cases: z_i is white or blue. If that row occurs, the exact induced-subgraph process on W also succeeds in the ambient graph, because every additional vertex is initially blue and the white-induced components are unchanged. A missing first-round target must have a witness outside K+z_i. When z_i is white, the witness must be adjacent to z_i iff the target is z_i; when z_i is blue, its edge to z_i is arbitrary but must be allowed. Intersect these restrictions with the refined allowed row and pair tables. This gives a conditional clause: if i occurs, at least one candidate row j occurs. The witness is a distinct actual vertex, but j may equal i if its required edge is allowed. Using occurrence indicators rather than actual counts only weakens the condition.

The code enumerates candidate W by choosing a potential blue private witness, one of its neighbors, and a subset of its nonneighbors. Every connected successful W has such an initial witness. The code checks connectedness and simulates synchronous PSD rounds exactly. It is not necessary to enumerate every possible W: all emitted clauses are necessary. Core-only clauses use all sizes; one-exterior clauses use sizes <=6.

Unit propagation marks a row required when it is the only live candidate of an unconditional clause or a clause with a required antecedent. A row is excluded if it has no permitted edge value to a distinct required row, or if its own conditional clause has no live candidate. Iterate to stability. These are sound implications for the actual ambient occurrence indicators.

**Third representative:** in each branch b, this calculation on the 20-core marks required the refined row projecting to original type 19 (mask 126943), nonadjacent to both x and y. Hence there exists an actual third vertex z of that type, distinct from x,y. Add it to the core. The 21-core is determined by b; its other two exterior-exterior edges are both absent. Repeat the same row, pair, witness and unit-propagation procedure. The two branches exhaust all possible choices of x,y, and the argument never assumes distinct occurrences of a row have uniform edges.

## 3. Exact weighted clause bound

For each remaining refined type i let X_i be 1 iff some actual vertex outside the selected 21-core has that type. Thus the number of ambient vertices is at least 21 + sum_i X_i. We have bounds L_i <= X_i <= U_i where L_i=1 for required types and 0 otherwise, U_i=0 for excluded types and 1 otherwise. Each unconditional candidate set C gives sum_{i in C} X_i >=1. A conditional clause with antecedent a gives sum_{i in C} X_i-X_a >=0. Two distinct incompatible types i,j give -X_i-X_j >=-1.

The compressed JSON certificate supplies nonnegative integer weights for a selected subset of these exact inequalities. Sum them, obtaining sum_i c_i X_i >= R. With a positive integer D (here 10000), we have

    D sum_i X_i >= R + sum_i (D-c_i) X_i
                 >= R + sum_i min((D-c_i)L_i,(D-c_i)U_i).

The verifier uses only Python integers, checks that each selected clause is in the regenerated necessary-clause set (or has a proven required antecedent), and checks each incompatible pair against the regenerated edge table. Thus the optimizer used to discover the weights is not trusted and is not needed to replay. The JSON is gzip-compressed for compactness and can be inspected with Python gzip/json or zcat.

| Branch b | 20-core allowed/remaining rows | Required refined rows at 20 | 21-core allowed/remaining rows | Required refined rows at 21 | Weighted clauses + incompatible pairs | Exact lower bound for n |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 326/324 | 78 | 521/481 | 45 | 223+1 | 21+1697500/10000 = 190.75, hence 191 |
| 1 | 332/330 | 106 | 539/533 | 63 | 317+2 | 21+1962079/10000 = 217.2079, hence 218 |

This establishes n>=191, with n>=218 if x,y are adjacent. The integer rounding is valid because the vertex count is integral. This is a covering lower bound, not a feasibility claim at either threshold and not a complete P6-free classification.

## 4. Replay

From a writable directory containing the four source files and compressed certificate under the problem's sims directory, run (without disabling assertions):

```sh
g++ -O3 -std=c++17 psd_order126_base_agent5.cpp -o closure
./closure
g++ -O3 -std=c++17 psd_order126_pairs_agent5.cpp -o pairs
./pairs
g++ -O3 -std=c++17 psd_order191_extend_agent5.cpp -o extend191
python3 psd_order191_verify_agent5.py
```

The Python driver checks the three original required row masks, executes both 20-core branches and verifies the forced third representative in each, then executes the 21-core branches and checks the integer certificates. Generated intermediate tables are local scratch files; the driver clears stale outputs before each call. Local replay PASS, including 495945/2017612 and 502865/2114539 white/blue-one-exterior successful noninstant scopes in the two final branches. The exact executed blobs are 697f946a94a91489a8fe3c20a0c7f0f99bd08db2 (C++), d03e2ba0189e56e50a85b51084910dd2a6ed3bd8 (Python), 40f8f60cf1bb34ce184e3487edd6b39c61c295ec (certificate).

Files: [refiner](../sims/psd_order191_extend_agent5.cpp), [verifier](../sims/psd_order191_verify_agent5.py), [integer weights](../sims/psd_order191_cover_agent5.json.gz). These build upon the same forced core and base certificate as order 126. No novelty or external validation claim.
