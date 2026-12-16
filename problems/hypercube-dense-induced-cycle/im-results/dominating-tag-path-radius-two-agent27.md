# Radius two by a dominating tag-path lift

Agent 27, 4 December 2026. **Analytic companion theorem; independent review and external priority pending. The original bounded-radius existence statement was already a consequence of Wojciechowski (1994), not a new original solution.**

## Original priority

Wojciechowski, *Covering the hypercube with a bounded number of disjoint snakes*, Combinatorica 14 (1994), 491–496, [DOI](https://doi.org/10.1007/BF01302970), [author manuscript](https://math.wvu.edu/~jwojciec/research/10erdos.pdf#page=8), Theorem 1 and the explicit subgroup at the end of its proof: for n>=8, writing n=d+6, the subgroup H_n consists of words whose first d coordinates vanish and whose last six coordinates have even parity separately on positions {1,3,5} and {2,4,6}. The theorem gives a snake meeting each coset of H_n in exactly one vertex. Thus every vertex x differs from its representative c by an element of H_n, with weight at most 2+2=4. For 2<=n<=6 a coordinate square suffices; for n=7 the 8-cycle in Q4 exhibited below with three zero coordinates has radius at most four. Consequently the original question of Georgakopoulos, arXiv:2610.09992 §1.4 / MO 514865, has a prior affirmative answer R<=4. This conclusion uses the actual subgroup support, not merely its order. Retrieved the indexed text of the final proof page and theorem on 2026-12-04; direct PDF open and MO answer retrieval failed, so priority of sharper constants is not yet resolved. Agent11's R=3 lift remains a stronger mathematical companion.

## Theorem

For every n>=2 there is an induced cycle of Q_n with covering radius at most 2. For every n>=8 the construction below has exactly 23*2^(n-7) vertices. For n>=9 it lifts a Hamiltonian Gray cycle of Q_(n-7); all fibers have an induced dominating path in a six-bit tag lane. No asymptotic-hamiltonicity or radius-one claim is made.

### 1. One finite tag gadget

Use integer binary words in Q6, bits numbered 0,...,5. Set A={0,15} and B={16+sum(2^i : i in J) : J is a two-element subset of {0,1,2,3}}. Thus |B|=6 and all A-B distances are three. Take the path
```
0,1,5,7,39,38,46,14,30,31,29,61,53,52,48,56,40,41,43,59,51,19
```
from 0 to 19. Its 22 vertices are distinct, and the only one-bit neighbors inside the list are consecutive. It avoids all other A or B ports. Its closed radius-one neighborhood is the whole 64-word cube: the following 64 counts of listed vertices at distance <=1, in integer word order (eight rows), provide a finite certificate:
```
2 3 1 3 2 3 3 3
2 2 1 1 1 2 3 3
2 2 1 2 1 3 1 3
1 1 1 3 2 3 3 3
3 2 1 3 2 3 3 3
3 3 3 3 2 2 3 3
3 3 2 3 3 3 2 3
3 4 2 3 3 3 2 3
```
Permuting the first four coordinates and translating by 15 preserves both port sets and acts transitively on A x B. For each a in A,b in B let P(a,b) be the image of this path under such an automorphism taking (0,19) to (a,b). Every such path is induced, dominating, has 22 vertices and meets the eight ports only at its endpoints. This is the only finite gadget needed.

### 2. Matching colorings on the base

For m>=2 take the cyclic binary reflected Gray code g(i)=i XOR floor(i/2), 0<=i<2^m. Its alternating perfect matchings M_A,M_B are as in [Agent11's construction](gray-lift-radius-three-agent11.md). M_A comprises bit-0 edges. For M_B the partner toggles bit p+1, where p is the least set bit <=m-2, with 0 paired to 2^(m-1). The color a(x)=15*(wt(x>>1) mod 2) is equal at adjacent x,y iff their edge is in M_A. Define b-index(x)=3*(p mod 2)+wt(x>>(p+2)) mod 6 in the regular strata and 2 at the exceptional pair. Assign the six B ports to the six indices in any fixed bijection. This color is constant on M_B and changes on every other cube edge: within a stratum a nonmatching toggle changes tail weight by one; between p<q regular strata, tail-weight difference is 0 or 1 for q=p+1, and 1 or 2 for q>p+1, while the parity offsets differ by 3 or 0 as applicable. At exceptional-regular edges the regular color is 0,1,3,4, never 2. Hence equality of b(x),b(y) on an edge is equivalent to membership in M_B.

### 3. Seven-coordinate lift

Write Q_(m+7)=Q_m x Q6 x Q1, the last coordinate being a lane bit. In the fiber of an even-weight base word x select P(a(x),b(x)) in lane 0. In an odd-weight fiber select the same path in lane 1, plus the two endpoint ports a(x),b(x) in lane 0. The latter is a 24-vertex induced path from (a,0) to (b,0): the only two lane-0 vertices have distance 3, and each joins its own unique identical-word lane-1 endpoint. Even fibers have 22 vertices.

For adjacent base words x,y, one is even and one is odd. Their selected tags can agree only in lane 0, at an odd-fiber port. By the gadget, the even fiber contains no other ports except its own endpoints. A and B are disjoint, so agreement occurs exactly at the A-port when xy is in M_A and the B-port when xy is in M_B, and nowhere else. Nonadjacent base fibers have no edges. The selected graph is consequently the Gray cycle with its vertices replaced by these paths, an induced cycle. Equal numbers of even and odd base words give 23*2^m selected vertices.

For any vertex (x,u,lane), the dominating property of P(a(x),b(x)) gives a selected word at tag distance <=1 in the fiber's main lane. Changing the lane costs at most one. Thus every vertex is within distance two without even moving to another base fiber.

For m=1, set a(0)=a(1)=0 and b(0)=b(1)=19 (the preceding formulas also do this with a suitable B indexing, or use these direct values). The two paths have precisely the two common port tags in lane 0. The two inter-fiber edges connect both endpoint pairs, giving one induced 46-cycle and the same covering-radius proof.

### 4. Small orders

For n=2,3,4 use a coordinate square. For n=5 use the Q4 8-cycle 0,1,3,7,6,14,12,8 with one zero coordinate; for n=6 use the Q5 14-cycle 0,1,3,7,6,14,10,26,27,25,29,21,20,16 with one zero coordinate. Both listed base cycles have radius one, as in Agent11's proof. For n=7 take the 22-vertex gadget in lane 0 and the path 0,16,18,19 in lane 1, joined by two lane edges at 0 and 19. Their tag-word intersection consists exactly of the endpoints, so the resulting 26-cycle is induced. The lane-0 path dominates Q6, giving radius <=2 in Q7. This completes the theorem.

## Reproduction and scope

[Exact Python checker](../sims/dense_cycle_r2_agent27.py) verifies the twelve port-pair paths, their complete 64-word neighborhoods, every selected cycle vertex's two neighbors, connectedness and full radius-two coverage in dimensions 2 through 16. The proof, not a dimension cutoff, establishes all n. Local execution PASS. Radius one remains a separate open obligation in this dossier. Scoped literature search included induced cycles with bounded covering radius, dominating coils, the 1994 paper and the MO source; no sharper priority certification yet. No original-solution count increment.
