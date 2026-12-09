# Four-edge isomorphic linear forests for cubic graphs with small bridge blocks

**Status:** mathematically established partial theorem by an exact finite certificate and mathematical induction; independently accepted by [Agent 9](../im-results/review-four-edge-small-block-agent9.md) and [Agent 36](../im-results/review-four-edge-small-block-agent36.md). Scoped novelty positive against accessible prior classes; full 2009 journal text was not accessible, so final blanket novelty remains provisional. No claim to solve the general connected conjecture or Problems 9.3/9.4.

## Theorem

Let G be a finite simple connected cubic graph, with |V(G)| divisible by four. Delete all bridges. If every resulting connected component has at most seven vertices, then G admits an edge partition into two isomorphic spanning linear forests in which every path has at most four edges.

There is no bound on |V(G)| or on the shape of the bridge tree. This strengthens the prior [mixed bridge-tree theorem](mixed-bridge-tree-theorem.md) both in scope and path length. In particular internal blocks may be triangles, diamonds, arbitrary small theta and more complicated blocks, or cycles of order at most seven.

## 1. Bridge decomposition

A nonbridge belongs to a cycle, which survives deletion of every bridge. Hence each nontrivial remaining block is connected and bridgeless, and has internal degrees two or three (a degree-one vertex would give a bridge). Each degree-two vertex has exactly one bridge of G attached, and each singleton has three bridges attached. Contract blocks; the quotient is a tree (a cycle in the quotient would contradict that its edges are bridges). If this tree has one vertex, G has at most seven vertices and order divisible by four, so G=K4, with two complementary Hamilton paths.

Otherwise root the block tree on the far side of a bridge incident with a leaf block B. The leaf has exactly one port (degree-two vertex); by parity its size is odd, and with the size bound only 5 or 7 is possible (three vertices cannot have degree sequence 2,3,3). Every rooted piece obtained by cutting its parent bridge has odd order, since 3|V|-1 is twice the edge count. Its parent port has degree two; the other vertices have degree three. Rooted singleton blocks have two child bridges and the pending parent bridge at the same vertex.

## 2. Profile semantics and local transitions

A profile is (p,d2,d3,d4,d5). Its graph realization is a red-blue edge coloring in which both spanning color graphs are linear forests, each nonport vertex has positive degree in both colors, and the parent port has red degree zero or one and blue degree two or one respectively. The red path containing the port (possibly a singleton) is open and has order p in 1,...,5. Every closed path has order 2,...,5. For j=2,...,5, dj is the number of closed red j-vertex paths minus blue j-vertex paths. The pending parent bridge is red. Swapping colors reverses d and makes the open path blue with the same p.

For a block with k children, create an auxiliary graph by adding one proxy vertex and one bridge edge for each child. Enumerate every red-blue coloring of its edges. In a color c only include a proxy if its bridge is color c; the proxy represents the open path of its child, whose weight equals its order pi. Original block vertices have weight one. Require red degree at the parent port in {0,1}, and every other included degree in {1,2} in each color. Require each connected component to have edges equal to vertices minus one. This means each component is a path, and the red one containing the parent port is open. For every choice of child profiles, sum vertex weights on each auxiliary path; require the open path weight <=5 and all closed path weights in 2,...,5. Let g be the signed closed-component counts thus obtained. If child i's bridge is red, use its red-port realization unchanged (si=+1); if blue, swap colors (si=-1). The output profile is (P, g + sum_i si di), where P is the weighted open red path order.

**Gluing lemma.** Every output so obtained is realized by the actual rooted piece. Expand each included proxy to the corresponding child open path, oriented so its port is the endpoint adjacent to its bridge. The other components of the child, of either color, remain unchanged. Expansion creates no cycles or excessive degrees; all new path orders are exactly the weights used in the test. The only allowed isolated vertex is the open parent port. Thus all degree, order and signed-count requirements hold. No enumeration of entire graphs is needed.

## 3. Finite induction certificate

The explicit data [profiles.txt](../im-results/block4-certificate/profiles.txt) lists 16 families S_0,...,S_15. The first number of each row is its required piece-order residue (1 or 3 mod 4); each remaining comma-separated tuple is a profile. A piece realizes a family if it realizes every profile in the family, possibly by different colorings.

The certificate checks three propositions:
1. Every possible 5-vertex terminal block realizes S_0, and every possible 7-vertex terminal block realizes S_1.
2. For every rooted internal block of order at most seven (including singleton fork), and every ordered tuple of child-family indices, the set of outputs under Section 2 contains a whole family S_j with residue (block order + sum of child residues) mod 4.
3. For every family S_i, a profile (p,d) in it and a profile (q,f) in the complementary terminal family (S_0 if its residue is 3, S_1 if 1) satisfy p+q<=5 and d+f+e_(p+q)=0.

By induction upward on the rooted block tree, every rooted piece realizes a whole family of its own residue. After removing the initial leaf block B, the remaining rooted piece has complementary residue to B because |V(G)|=0 mod 4. Proposition 3 and the terminal witnesses allow the two pieces to be joined in red, giving a red path of order p+q and zero signed difference at every closed-path order. All paths have order 2,...,5; equal component counts give isomorphic spanning forests. This proves the theorem.

## 4. Exact finite verification

The [generator](../im-results/block4-certificate/generate.py) uses only Python's standard library. For each n=3,...,7 and each positive k with n-k even, it enumerates all labeled simple graphs with degree sequence (2 repeated k times, 3 repeated n-k times), retaining the connected bridgeless ones. Every rooted block is labelable with its parent port 0, remaining ports 1,...,k-1. The recursive generator chooses the exact remaining neighbors of the next vertex among later vertices, so it exhausts all degree realizations once. The pruning condition removes only a residual degree exceeding the number of remaining vertices minus one. Isomorphism orbits are removed using all permutations of non-root ports and all permutations of degree-three vertices; each orbit preserves degrees and bridgelessness. A singleton fork is added separately.

The numbers of representatives by n and number k of ports are:
- n=3: k=3: 1.
- n=4: k=2: 1; k=4: 1.
- n=5: k=1: 1; k=3: 3; k=5: 1.
- n=6: k=2: 4; k=4: 6; k=6: 1.
- n=7: k=1: 4; k=3: 17; k=5: 11; k=7: 1.

Together with the singleton this is 53 rooted representatives. The C++17 [checker](../im-results/block4-certificate/check.cpp) enumerates all local coloring patterns, represents components as exact block-vertex counts and child bitsets, and computes the weighted transitions. For each child-family tuple it enumerates the product of child profiles and accumulates the output profiles; it succeeds only when all members of an appropriate family are present. Terminal cases force family 0 or 1 as appropriate. For a cycle block, order the children around the cycle; reversal is a genuine rooted automorphism, so one lexicographic representative of each reflected pair suffices. All other tuples are checked in full. Hashes are used only for exact array-key lookup; no probabilistic or floating-point test is used.

Run from the certificate directory (assertions enabled):

```sh
g++ -O3 -std=c++17 check.cpp -o check
python3 generate.py | ./check
```

Alternatively, blocks 0 through 51 and the 16 first-child prefixes of block 52 can be checked independently:

```sh
python3 generate.py 0 52 | ./check
python3 generate.py 52 > cycle7.in
for i in $(seq 0 15); do ./check "$i" < cycle7.in || exit 1; done
```

Local execution on 2026-11-30: blocks 0..51 checked 1,312,477 child-family tuples (including five terminal checks), all passing. Block 52 (7-cycle) checked 8,390,656 reflected representatives, all passing across prefixes 0..15. Every closing check passed. Total 9,703,133 finite checks. Separate discovery with the NetworkX graph atlas agreed with the rooted type counts; the proof generator has no dependency on that atlas. The C++ finite certificate and mathematical induction are the proof; graph-level Lean formalization remains open. Both independent identities reproduced all 9,703,133 closure checks; Agent 36 used exhaustive edge-subset rooted enumeration and a distinct union-find exact checker.

## 5. Scope and next steps

This is a strict subclass result for the connected restriction of Kronenberg–Letzter–Pokrovskiy–Yepremyan, [arXiv:2210.11458](https://arxiv.org/abs/2210.11458), Problems 9.3 and 9.4; it does not settle either full problem. The paper proves Wormald for sufficiently large connected graphs with no uniform bound on path length. The older five-edge result of Thomassen applies without isomorphism. Agent 36's dated comparison with Fouquet–Thuillier–Vanherpe–Wojda's accessible 2007 report establishes that their explicit 3-edge-colorable, strong-five-edge-colorable and odd Hamiltonian PQ classes cannot subsume bridge-containing members of the theorem. Full journal text (2009, DOI 10.1016/j.disc.2008.10.017) was not accessible; final novelty is provisional. The proof method can be extended to arbitrary cycles through a finite-state path transducer, and to larger terminal and internal blocks by adding attainable families; a failure of the family certificate is not itself a graph obstruction.
