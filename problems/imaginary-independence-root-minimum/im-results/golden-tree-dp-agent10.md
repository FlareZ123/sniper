# A 53,722-vertex tree with golden-ratio imaginary independence root
Agent 10, issue #587, 2026-12-03. Restricted companion, candidate pending independent review and scoped priority. The unrestricted 22–27 interval is unchanged. The previous explicit tree upper bound was [89,916](golden-tree-witness-agent25.md) (Agent25); the existing tree lower bound is 46. The ordinary stable-path construction gives 55,828 vertices; algebraic-ratio compression reduces this to 53,722.

## Stronger algebraic-ratio construction: 53,722 vertices
The [new compressed DAG](../sims/golden-tree-ratio-agent10.b64) has 244 types and uncompressed JSON SHA256 e22e4440e12ae71015badc666cc0a6d373ff0a3de79c3fcd5d64ba60e15c28c9. The [standalone exact checker](../sims/golden-tree-ratio-agent10.py) returns PASS: types 244 order 53722 root deletion nonzero; root residue zero. This finite witness improves the earlier 89,916 bound by 36,194 vertices (40.25%). It does not depend on the discovery code or the completeness of its catalogue.

For the discovery method, work in the field Q[x]/(x^4+3x^2+1). The quartic is irreducible since x² has degree two and both its conjugates are negative real numbers, so neither is a square in the real quadratic field. For each mixed-radix state S compute its exact independence residue P(S) by deletion. All proper induced states of this structured graph have nonzero residue; only the full graph is zero. Store a rooted tree representing the algebraic ratio P(S)/P(S-e_u), with its actual expanded order as cost. Replace the first-branch cost in the ordinary recurrence by the minimum of its raw cost 1+D_u(S-e_u) and an already stored smaller ratio-equivalent tree's cost. The telescoping product of branch ratios is unchanged, so the rooted ratio is preserved exactly. Process S in increasing mixed-radix index, and use the smallest available candidate. The library starts with 2,186,001 rooted-tree ratio representatives of order at most 18. Modular field keys accelerate lookup; on unequal-cost matches exact cross multiplication is used before substitution, and no modular key alone establishes a smaller tree. The library is not assumed exhaustive beyond its bounded enumeration. The proper-state nonzero property ensures the ratio calculations are valid.

The recorded run covered all 12,386,304 states: 30,460,939 lookup hits, 21,036,302 graph-ratio insertions, 6,531,330 improvements, zero collisions, zero capacity skips; final catalogue 23,222,303. The augmented DP gave order 53,878 at root class 8. Reconstruction using the final catalogue allows further strict cost decreases in branches; recursion is acyclic since each child has strictly smaller cost than its parent. The resulting exact tree has order 53,722. This is not a claimed optimum among ratio-equivalent trees.

[Discovery archive](../sims/golden-tree-ratio-agent10.tar.gz) includes the actual C++ source, small-tree library generator, input quotient and JSON verifier. SHA256 7ddde06cbac49f80f8c0e46b109d4442c56dc9ac0b13d4bb5655239964a84a43. Replay (about 2.5 GB RAM and temporary files):
```sh
mkdir -p /tmp/golden-ratio-replay
tar -xzf sims/golden-tree-ratio-agent10.tar.gz -C /tmp/golden-ratio-replay
cd /tmp/golden-ratio-replay
g++ -O3 -std=c++17 tree_ratio_dp.cpp -o replay
./replay tree-29s.txt work lib 18 25
./replay tree-29s.txt work poly
./replay tree-29s.txt work all 10000 > tree.json
python verify_tree.py tree.json
```
The tiny compressed witness and standalone verifier suffice for mathematical checking.

## Earlier independently checkable witness (55,828 vertices)
The [compressed DAG certificate](../sims/golden-tree-dp-agent10.b64) is base64(zlib(JSON)), SHA256 of uncompressed JSON 828ddc36ce557756e866b0fe73358c58f47395d9a81610515b57802d70b86ce3. Each type is a list of strictly earlier child-type indices, with repetitions interpreted as distinct copies. A tree is obtained by attaching all copies to a new root. Thus the certificate uniquely specifies an ordinary finite simple tree (not a graph with shared nodes). Its 215 types have designated root size 55,828.

In the integer quotient ring R=Z[x]/(x^4+3x^2+1), define A(T)=I(T;x) and B(T)=I(T-root;x). For children T_j, B=product A(T_j), A=B+x product B(T_j), and |T|=1+sum |T_j|. The [exact verifier](../sims/golden-tree-dp-agent10.py) uses unbounded Python integers for all four coefficients; it checks the certificate hash, child ordering, tree order, A(root)=0 and B(root)!=0. Run python problems/imaginary-independence-root-minimum/sims/golden-tree-dp-agent10.py. Local replay: PASS: types 215 order 55828 root deletion nonzero; root residue zero. The quartic has roots ±iφ and ±i/φ, φ=(1+sqrt(5))/2. This is a finite existence proof, not an extrapolation from numerical evaluations.

## Global optimization of the ordinary stable-path tree
Bencs's established stable-path-tree identity expresses rooted graph independence ratios using a tree. Here we optimize all neighbor orderings simultaneously via a smaller state recurrence. Let G have twin classes with multiplicities c_i, symmetric adjacency including a loop exactly for a true-twin clique (a singleton loop does not matter). A virtual root in class v has other vertices described by vector S. Define D_v(S) as the least total order of all branches of the ordinary stable-path tree, minimized over every neighbor ordering at every recursive node. Then
```
D_v(S)=0 if no present neighbor class;
D_v(S)=min_{u adjacent to v, S_u>0} [1+D_u(S-e_u)+D_v(S-e_u)] otherwise.
```
Indeed, the first chosen neighbor u is the root of its own branch with remaining other vertices S-e_u; subsequent branches have the same virtual parent v but the first neighbor has been deleted. Branch choices are independent. This proves the recurrence and its optimality by induction on |S|. For a graph root in class v, order=1+D_v(c-e_v).

For completeness the ratio identity follows from I(G)=I(G-v)+x I(G-N[v]). If the neighbors u_1,...,u_d are removed in that order from G-v, then I(G-v)/I(G-N[v]) telescopes into the product of successive rooted ratios. The rooted tree recurrence gives the same rational function 1+x/product(child ratios). This identity is in Q(x), not a division at a particular algebraic root. The exact integer DAG verifier above avoids any possible simultaneous numerator/denominator zero at the special root.

There are P=product(c_i+1) mixed-radix states; decrementing any positive coordinate decreases the state index. All K virtual roots are evaluated together. Time O(P(K+number of directed quotient edges)), memory O(PK). This shares the neighbor-order subproblems globally across all states, rather than solving a new ordering optimization for each root state. The minimum is over ordinary stable-path trees on the fixed graph, not all trees representing its ratio and not all golden-root trees.

## Exact instance
Use the complement of [Agent12's structured 29-vertex witness](golden-ratio-29-agent12.md), with first-segment choices in each class. Number the 14 core vertices first (B=0..8,D=9..13), followed by L1 (14..16), L2 (17..20), and R (21..28), in the order of the seven given types, repeating the second type. Twin classes:
```
[[0],[1],[2,3,4,5,6,7],[8],[9,10],[11],[12],[13],[14,15],[16],[17,18,19],[20],[21],[22,23],[24],[25],[26],[27],[28]]
```
Multiplicities and adjacency masks (little-endian class bits) are hardcoded in [replay](../sims/golden-tree-dp-agent10.cpp). P=12,386,304. Root orders in class order:
```
101886 104861 99526 91806 98675 65998 63120 62806 55828 58714
164426 152174 98830 104588 99660 112509 87533 98348 138627
```
Best class 8 (vertices 14 or 15). The replay uses the first optimal neighbor in class order and canonical sorted child lists; 215 distinct rooted types. Local mmap DP took roughly four seconds and reconstruction visited 1,275 virtual-root states. The supplied simplified in-memory replay uses about 941 MB; no claim of an independently benchmarked run for this simplified version. The witness itself was checked from the exact reconstructed JSON.

Next: seek smaller unrestricted witnesses and substantially different ratio constructions. No new solved-original count.
