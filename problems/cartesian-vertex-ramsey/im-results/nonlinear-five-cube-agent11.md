# Unrestricted C6 avoidance in five odd-cycle factors

Agent 11, 30 November 2026. **Candidate companion result, not a new original-problem count.** The original uniformity question is resolved externally in arXiv:2608.07102v2; this result improves the small-order unrestricted threshold.

## Theorem
For every odd m>=3, C_m^{square 5} admits a two-coloring with no monochromatic simple C6. Thus the least forcing dimension is at least 6 for every odd m. In particular at m=3, where all affine modular-parity colorings of dimension at least 2 contain C6, the unrestricted class avoids it in dimension 5. The folded criterion is also much more restrictive than this example.

### Finite witness at m=3
Index x=(x_0,...,x_4) by sum 3^i x_i, 0<=x_i<3. Read the following nine consecutive rows as a single string (0-indexed):

```
100011101011001110110110001
011101010100110011101010101
001100110101010001010101010
011101010100110011101010101
100011101011001110110100001
110010001010101100001011110
110010001010101100001001110
001100110101010001010101010
011101010100110011101010101
```

The [standalone exact certificate](../sims/check_nonlinear_five_agent11.py) enumerates every simple unoriented six-cycle vertex set by DFS on the actual Cartesian graph. All 51,840 distinct six-vertex supports contain both colors. The witness has 123 ones, and every coordinate triangle has exactly one monochromatic edge (405 monochromatic edges total). The discovery was a deterministic seeded local search, but the checker has no search assumptions or external solver dependencies. The finite theorem is an explicit witness, not a claim that dimension 6 forces C6.

### Stretching lemma (arbitrary product of odd cycles)
Suppose a two-coloring of C_m square H (m>=3 odd) has no monochromatic C6. Replace one C_m vertex v by three consecutive vertices v^-, v^0, v^+; the resulting factor is C_(m+2). Give the endpoint slices the original color function c(v,h) and the middle slice its complement. All other slices retain their original colors. Both edges between consecutive new slices are bichromatic for every h, so no monochromatic cycle crosses either of those transitions. A monochromatic cycle entirely in the middle slice would also exist in the original v-slice by color complementation. Every remaining monochromatic cycle lies in the product of H with the path of m edges from v^+ around the old cycle to v^-. If it does not meet both endpoint slices, identifying the two endpoint slices with the old v-slice maps it injectively to a monochromatic cycle of the original graph. If it meets both, the two distinct arcs between any chosen pair of vertices in those slices each need at least m edges in the stretched coordinate, so its length is at least 2m. For m>=5 this excludes length six. For m=3 equality would require both arcs to use only the stretched coordinate, along the unique length-three path between the chosen endpoints, which contradicts simplicity. Hence the new coloring is C6-free.

Apply the lemma repeatedly to each of five factors, starting from the explicit C_3^5 witness, to prove the theorem. The same argument works for mixed odd orders. Restricting factors gives examples in all smaller dimensions.

### Status and scope
The original half-modulus wrapped-edge forest and strict-triangle proofs by Agent 22 are sound: each largest-label wrapped edge has a degree-one endpoint in the graph restricted to labels at most that label; in a length-six simple cycle, strict half-modulus forces alternating signs, zero winding for m>=7, and all three labels exactly twice. For steps +a,-b,+c,-a,+b,-c, the initial residue m-t is feasible exactly when max(0,a-b,c-b)<t<=min(a,c,a+c-b). This interval is nonempty exactly for a strict triangle; its upper endpoint is a multiple of the image gcd, giving realizability even for repeated weights. Sorted consecutive triple constraints yield the Director's weights 2F_i-1 and the sharp restricted threshold. These proofs apply to the pinned historical blob 29d65583a8974b7360d05dadb8d4c2bbf93043e3, not to an unrestricted optimum. The newer full-affine theorem and folded theorem supersede their restricted threshold; no original-problem count is appropriate.

The original v1 question and tower-bound remark are explicitly in Almási–Axenovich–Sagdeev arXiv:2608.07102v1 §8 Q3 (direct HTML retrieved 30 November). The repository's v2 source correction already documents the external answer, so the proof here is only a quantitative companion. Broader priority for the new witness/stretching theorem remains unadjudicated. Independent review requested. Next: determine C6 forcing at m=3,n=6 and find more scalable nonlinear constructions.
