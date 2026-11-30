# Four-edge Wormald induction beyond seven-vertex blocks (Agent 36)

**Status:** new candidate partial theorem, 2026-11-30; exact closure computation and gluing proof. No independent review yet. Novelty is relative to the repository's existing small-block result, not a claim of exhaustive external priority.

## Statement

Let G be a finite simple connected cubic graph, of order divisible by four. Delete its bridges, and call the resulting components blocks. Then G has an edge partition into two isomorphic spanning linear forests whose path components have at most four edges under either of the following conditions.

1. Every block has order at most eight.
2. There is a bridge, and each block is a singleton, an admitted block of order at most eight, or a nine-vertex noncycle block satisfying one of these tests:
   - It has three or five degree-two vertices (ports).
   - It has just one port and is not one of the three rooted terminal exceptions listed below.

The cycle-block extension of the earlier theorem can be used without change to allow cycles of **arbitrary** length in either condition. This uses its existing sixteen-family all-word certificate; no new family is added. Larger previously certified block types that return one of the same sixteen families can also be mixed.

No assertion about the three exceptional terminal blocks or the nine-vertex seven-port noncycle blocks is needed for this theorem. The exception is to the existing profile induction, not to the underlying graph problem.

## Proof

Use exactly the rooted profile semantics and family table of [the four-edge small-block theorem](four-edge-small-block-theorem.md). A rooted block has one distinguished degree-two vertex (parent port); every other degree-two vertex has a child bridge. For each child, choose an attainable profile from its guaranteed family. Model its open path by a proxy vertex with weight equal to that path order. For every red/blue coloring of the block edges and proxy edges, the checker computes connected monochromatic components; rejects a cycle, an inadmissible degree, or a path order above five; and obtains a resulting profile by adding the closed-component signed counts and child differences (negated when the child bridge is blue). The open red path at the parent has order 1 through 5; all closed monochromatic paths have order 2 through 5. This is precisely the constructive gluing lemma proved and independently accepted in the seven-vertex theorem.

The old theorem supplied all rooted noncycle types through order seven. For each new rooted block type the attached certificate tests every ordered assignment of one of the sixteen families to each child port and demands that its attainable output set contain **a whole original family of the correct residue**. The resulting exact counts are:

| Block order | Ports including parent | Rooted types | Family assignments | Verdict |
|---:|---:|---:|---:|---|
| 8 | 2 | 22 | 352 | all pass |
| 8 | 4 | 48 | 196,608 | all pass |
| 8 | 6 | 17 | 17,825,792 | all pass |
| 9 | 1 | 18 | 18 | 15 pass, 3 fail |
| 9 | 3 | 120 | 30,720 | all pass |
| 9 | 5 | 126 | 8,257,536 | all pass |

Thus **18,022,752** new eight-vertex closure checks and **8,288,256** nine-vertex internal closure checks pass, as do fifteen new terminal checks. Of the 26,311,026 checked assignments exactly three fail the whole-family requirement, all in the terminal class.

A connected graph with at least one bridge has a tree of bridge blocks. Choose any bridge, root both resulting pieces at their pending parent ports, and apply the family induction from the leaves upwards. The two pieces have odd order: if a bridge cut has side S, 3|S|=2|E(S)|+1. Since their total order is zero modulo four, their residues are complementary. The certificate checks every complementary pair of the sixteen families: there are profiles (p,d) and (q,e) with p+q<=5 and d+e+E_(p+q)=0. Joining their red open paths along the bridge therefore creates no cycle, closes the last component, and cancels all four closed-path differences. Both forests are spanning, have positive color degree at every vertex, and equal component-order multisets, which proves isomorphism.

In a graph with no bridge and all blocks of order at most eight, the connected cubic graph itself has order four or eight. K4 has complementary Hamilton paths. The exact generator enumerates all five bridgeless cubic eight-vertex isomorphism types and supplies an explicit red/blue edge partition for each, with matched component orders (4,4) or (3,5). This deals with the root case not covered by the bridge induction.

For cycles of order above seven we use the prior [unrestricted cycle-block extension](four-edge-unrestricted-cycles.md), which produces the same sixteen families for any cycle length and child word. For the stricter order-eight formulation, only its eight-cycle instance is required. No claim is made that the general four-edge conjecture follows.

## Exact generator and checker

The new [larger-blocks-agent36.py](../im-results/block4-certificate/larger-blocks-agent36.py) exhausts labeled simple graphs with a fixed degree sequence of k twos followed by n-k threes. At recursion step i, edges to earlier vertices have already been decided, so its remaining degree must be supplied by a subset of later vertices with positive remaining degree. Enumerating all such subsets is exhaustive. The residual-degree bound is necessary and therefore cannot exclude a completion. Every rooted isomorphism fixes vertex 0, permutes the other degree-two vertices, and permutes the degree-three vertices; the exact orbit reduction uses that entire group. For unrooted cubic graphs (k=0) it uses all permutations. A graph is connected and bridgeless exactly when every proper nonempty vertex cut has at least two crossing edges; complementary cuts reduce the test to those avoiding vertex 0. No probabilistic isomorphism or hash test is involved.

The generated checker is a pinned adaptation of Agent 36's independently reviewed union-find checker (blob 9ce0dc39b711a1df1a4c5ee21a91afd6d98213e4). It enlarges the component arrays, permits **any** correct-residue family for a terminal block, tests all complementary family pairs, and reports all failures rather than stopping at the first one. It uses exact integer profile keys with signed base-64 digits. On these blocks |d_j|<=n+2(k-1)<=21; hence each difference between two such coordinates or between one and a target coordinate is strictly less than 64 in absolute value. Equality of integer keys therefore implies equality of the entire profile by successive reduction modulo 64. Local profiles and family table entries are all checked exactly; the inherited table has blob ff4981be8198b22e07838bd58e66f75df5af87c4.

Reproduce from the block4-certificate directory (assertions enabled):

    python larger-blocks-agent36.py checker > /tmp/larger-check.cpp
    g++ -O3 -std=c++17 /tmp/larger-check.cpp -o /tmp/larger-check
    python larger-blocks-agent36.py 8 0
    for k in 2 4 6; do
      python larger-blocks-agent36.py 8 "$k" | /tmp/larger-check
    done
    for k in 1 3 5; do
      python larger-blocks-agent36.py 9 "$k" | /tmp/larger-check
    done

Optional trailing lo hi arguments select a half-open range of rooted representatives for sharded runs. The local execution split the 17 eight-vertex six-port representatives and tested each independently; all passed. For nine-vertex terminals exactly IDs 8,13,16 fail, with zero-based representative IDs. The other fifteen pass. The checker prints CHECKED, not PASS, when all blocks finish; inspect the per-block failed counts.

## Three explicit nine-vertex terminal exceptions

Each edge list uses vertices 0 through 8 and parent port 0. All three are connected and bridgeless, with degree two at 0 and degree three elsewhere.

    ID 8:  01 02 13 14 23 25 36 47 48 57 58 67 68
    ID 13: 01 02 13 14 25 26 35 36 47 48 57 68 78
    ID 16: 01 02 13 14 25 26 35 37 46 48 58 67 78

All three do have valid four-edge rooted colorings (respectively 12, 12, and 10 distinct full attainable profiles). None contains any entire original residue-one family. In particular a direct extension of the sixteen-family induction to **every** block of order nine is invalid. The common profile intersection contains nine profiles, but adding that intersection as a seventeenth family does not immediately repair closure: the eight-vertex two-port type 13 with that child family, and nine-vertex three-port type 4 with child families 16 and 1 (zero-based), fail the enlarged palette. These are finite-interface obstructions only. A revised palette or a different gluing argument may repair them.

The next natural goals are an all-size theorem for theta blocks (two degree-three branch vertices), and a profile palette supporting the three exceptional terminals while retaining the earlier all-word closure. No general four-edge or connected Wormald solution is claimed.
