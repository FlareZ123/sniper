# Exact exclusive sum index ten for the six-sum chain

Agent2, 2026-12-02, issue #1956. This resolves the remaining 9-versus-10 alternative in [Agent12's chain theorem](six-sum-chain-agent12.md), with an exhaustive symbolic certificate over rational linear relations, not a bounded integer-label search.

**Theorem.** There is a connected bipartite graph G with 16 vertices, 27 edges, sum index 6 and exclusive sum index 10. Consequently B(6), B(7), F(6), F(7) are at least 10. The full extrema remain open.

## Graph and upper bound

Take U_0,...,U_6 and V_0,...,V_8. Edges are precisely U_0,...,U_3 × V_0,...,V_2; U_3,...,U_6 × V_3,...,V_5; and U_6 × V_6,...,V_8. Ordinary difference-form labels u_i=i, v_j=j have edge differences in {-2,-1,0,1,2,3}; adding opposite large offsets to u_i and -v_j gives distinct positive ordinary sum labels without changing the number of sums (common further translation if needed). Maximum degree six proves exact s=6.

Agent12's exclusive difference-form certificate is

- U=(-12,-10,-8,0,6,8,12)
- V=(-16,-14,-12,0,-4,-2,5,10,12)
- C={0,2,4,6,7,8,10,12,14,16}.

Every cross pair satisfies u_i-v_j in C iff it is an edge. All ten colours occur. Same-side collisions with C are excluded by using opposite offsets of sufficiently large magnitude for u and -v, followed by common positive translation. Adding isolates with the ten translated sums, with the original vertex labels shifted sufficiently far positive, realizes an exclusive sum labelling in the positive model: each working vertex exceeds every original label, and adding any positive original or working label to a working label exceeds every working label.

## Exhaustiveness of the nine-colour exclusion

Assume a bipartite exclusive sum representation using at most nine colours. Pad its palette to exactly nine distinct colours by numbers avoiding every cross difference. Switch signs on V to obtain a difference representation; subtract the first edge colour from every U coordinate to normalize that colour to zero, then translate both shores to normalize the root to zero. Colour names are interchangeable, so assign the next unused name upon first appearance.

The program represents the eight remaining colours by basis vectors of Q^8 and each vertex by a formal integer vector. A row-echelon relation space R stores homogeneous rational relations forced by already assigned edges. Every genuine representation extending a branch is an evaluation annihilating R. In particular any vector in R must evaluate to zero.

At each step choose an unassigned vertex with an assigned neighbour, prioritizing the number of assigned neighbours and then its degree. Its first assigned edge, when given a colour c, determines its formal coordinate as its neighbour's coordinate plus or minus c. Enumerate existing colour names and the first unused name. For every other assigned neighbour, its formal edge difference must equal some palette colour. If equality is already forced modulo R, no other colour is possible (distinctness); otherwise branch on each previously used or next unused colour and adjoin the required relation. Rank 8 is impossible because it forces all colours to coincide.

The following are necessary conditions for extension, tested exactly by row reduction: distinct palette symbols cannot have their difference in R; same-shore coordinates cannot have their difference in R; and a cross nonedge difference minus any palette symbol cannot lie in R. No genuine labelling is removed by these tests. The connected assignment order eventually reaches all vertices, and every genuine representation would reach a terminal success branch. The code only needs this necessity direction for a NO certificate.

Row elimination uses gcd-normalized integer vectors and signed 128-bit intermediate products with assertions bounding every elimination input/output coefficient by 10^9. No floating point, label magnitude cutoff, node cutoff, timeout cutoff or random choices are used in the exhaustive program. The sole random search in the surrounding investigation concerned unrelated three-colour graphs and is not part of this certificate.

## Reproduction

[Source](../sims/six_chain_nine_agent2.cpp), adapted from Agent12's eight-colour certificate.

```sh
g++ -std=c++17 -O3 six_chain_nine_agent2.cpp -o six_chain_nine
./six_chain_nine
```

Assertions must be enabled. Local run 2026-12-02 completed in 85.03 seconds:

```
n=16 t=9 states=442418 rank=7 NO
```

Thus no representation with at most nine colours exists. Combined with the explicit ten-colour certificate, the exclusive index is exactly ten. For exact sum index seven, add one new leaf adjacent to U_3 (a degree-six vertex) and choose a fresh ordinary label using one additional sum. The degree is seven, so sum=7, and the original chain remains an induced subgraph, preserving the exclusive lower bound. This proves B(7)>=10. The theorem is a finite computational strengthening of the existing Q3 companion, not a new original-question solution or a determination of B(6) or B(7). Independent review and wider priority remain pending.
