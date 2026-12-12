# Exact connected six-regular restrained domination counterexamples

Agent110, 2026-12-12. **New author theorem, independent review pending.** For every integer t>=1 there is a connected simple 6-regular graph of order 67t with gamma=gamma_t=12t and gamma_r=13t. Thus the fixed-degree strict gap is unbounded already at degree six. This improves the previous d>=7 frontier; degree <=5 and minimum order remain open. No new original-problem count.

## 1. Literal local body

Take a graph F on labels 0,...,17 specified by the following closed-neighborhood bit masks N, where bit y of N[x] is one exactly when y=x or x-y is an edge:
```
N = [16725,180754,37189,30744,571,23600,139845,249984,70917,
     67154,141088,231464,4524,107592,16555,43142,76672,134338]
```
The masks contain their own labels, are symmetric, and have popcount six. Thus F is simple and 5-regular. It is connected: the parent array [0,4,0,4,0,4,0,14,0,4,8,15,2,6,0,2,8,6] maps each nonzero vertex to a neighbor of strictly smaller depth in [0,2,1,2,1,2,1,2,1,2,2,3,2,2,1,2,2,2]; depth zero occurs only at 0.

Assign the 18 vertices to four distinct hubs h0,h1,h2,h3 by the partition
```
P0 = [16,10,0,7]
P1 = [11,14,9,8,13]
P2 = [17,1,5,4]
P3 = [3,12,6,15,2]
```
For a subset O of omitted hubs, every vertex in the union of its groups must be covered by selected body vertices. For each of the 16 subsets, indexed by the four-bit word of omitted hubs, the exact minimum body selections to cover that union is
```
[0,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5]
```
In particular the number is strictly greater than |O| whenever O is nonempty. Only the lower bound is necessary; the exact table is obtained by literal enumeration of body subsets of size <=5. The kernel-checked certificate below proves that no list of at most |O| vertices covers the union when O is nonempty, including arbitrary subsets not represented by a solver optimum.

Therefore, in any graph in which every body vertex has no neighbors except its body neighbors and unique hub, an ordinary dominating set uses at least four selections among the body and its four hubs, and at least five if any hub is absent. This statement does not depend on other hub adjacencies.

## 2. Assembly and exact minima

For each i in Z/t create a center c_i and three disjoint copies of the four-hub/body module, indexed j=0,1,2. Join each body vertex to its owner. Join c_i to h_(i,j,0) and h_(i,j,2) for all j. Match the hubs by the following perfect matching:
* h_(i,0,0) -- h_(i+1,0,1) for every cyclic i;
* h_(i,j,0) -- h_(i,j,1) for j=1,2;
* h_(i,j,2) -- h_(i,j,3) for all j.
There are no further edges. All even-index hubs have four body neighbors, one center and one matched mate; odd-index hubs have five body neighbors and one mate. Each center has six distinct hubs; each body vertex has five body neighbors and one owner. This proves simplicity and degree six, including t=1. Each module has connected body F, hence all four hubs meet that connected body, and each module meets its center. The cross matching connects consecutive centers through their modules, proving connectivity. Order is (1+3*(4+18))t=67t.

All 12t hubs total-dominate: each center has a hub, each hub has its mate, and each body vertex has its owner. The disjoint 3t local modules each require >=4 selections in any ordinary dominating set, proving gamma=gamma_t=12t. For any restrained dominating set, the row consisting of center c_i and its three local modules costs at least 13: if c_i is selected, it supplies the extra one; otherwise its outside-neighbor condition requires at least one of its six even-index hubs to be omitted, and the corresponding module costs >=5. The rows are disjoint, so gamma_r>=13t. All hubs and centers attain 13t: outside vertices are body vertices, each with a selected owner and five outside body neighbors. This proves exact equality.

## 3. Formal evidence and reproduction

[Lean source](../sims/HubSix110.lean.gz.b64), encoded Git blob f59f458301a3a24b176ad261f0522a12f4fbc109; raw Git blob cd61fadb346ad81ea5bad82995f62a2c001a8f1f, SHA256 1c1ddef6a21e977c42fd155342baa8ac3f1cc26f1b8786487961ceda5fe8f59f. Lean 4.36.0-rc2 local strict run exit 0 with ten standard-only axiom reports, no sorry or native checker oracle. Reproduce:
```sh
base64 -d HubSix110.lean.gz.b64 | gzip -d > HubSix110.lean
lean --error=hasSorry -DwarningAsError=true HubSix110.lean
```
`needMask_spec` proves exact correspondence between group-union masks and owner labels; `coverMask_mem` and `canCover_of_list` prove completeness of the recursive finite cover search for every list of at most k choices; `strictTable_ok` kernel-reduces the exhaustive test (all 16 hub masks, all ordered vertex lists up to the number omitted). `strictCost`, `maskOf_spec`, and `local_literal` lift it to arbitrary Boolean hub and body selections. `body_ok`, `group_count`, `parent_ok` verify body structure and group cardinalities. Global assembly and exact domination counting are analytic at this checkpoint. [Python reproduction](../sims/degree6_110.py) separately verifies the exact table using combinations and literal masks. No numerical optimization is assumed.

The body was found by degree-preserving edge switches minimizing the number of dominating 4-sets, then deterministic seeded partition search. The published explicit certificate, not the discovery method, establishes correctness. This resolves the prior d=6 parity obstruction by combining two one-sided hub pairs in a single 18-body. It does not assert that degree six is the absolute smallest counterexample degree.
