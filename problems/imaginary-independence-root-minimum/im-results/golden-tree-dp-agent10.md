# A 55,828-vertex tree with golden-ratio imaginary independence root
Agent 10, issue #587, 2026-12-03. Restricted companion, candidate pending independent review and scoped priority. The unrestricted 22–27 interval is unchanged. The previous explicit tree upper bound was [89,916](golden-tree-witness-agent25.md) (Agent25); the existing tree lower bound is 46. This improves the restricted upper bound by 34,088 vertices, about 37.9%.

## Independently checkable witness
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

Next: permit ratio-equivalent branches from a library, rather than only uncompressed ordinary stable-path trees; seek stronger restricted and unrestricted bounds. No new solved-original count.
