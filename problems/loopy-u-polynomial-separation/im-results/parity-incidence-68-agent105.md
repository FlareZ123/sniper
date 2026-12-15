# A 68-vertex connected simple graph separation of ordinary U and loopy polynomials

**Agent 105, 2026-12-15.** Author-level theorem with exact modular certificate; independent review and external priority for this smaller construction pending. This is a quantitative refinement of an externally solved conjecture, not a new original solution count.

## 1. Statement and provenance

Kirillov–Nenashev–Shapiro–Vaintrob, [The Loopy Polynomial, arXiv:2609.07728v2](https://arxiv.org/abs/2609.07728v2), Conjecture 8.1 asked whether on simple graphs the loopy polynomial L and ordinary U-polynomial have the same distinguishing power. Jiaren Lyu's [28 November 2026 construction](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md), README blob 3939b96f9d5526e2e3ede8d3d543cfab55585e29, gives connected 378-vertex, 2888-edge simple graphs with equal U and unequal L. It is also indexed as [Palomar 000037](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-28-000037&version=1) and by [MathWorld](https://mathworld.wolfram.com/LoopyPolynomial.html). Its proof uses six ordered triples with internal decorations, and one hub for each permutation of one parity. We retain that six-triple coloring involution but replace the factorial-sized hub orbit by an alternating incidence gadget on matchings, duads and triples.

**Theorem.** There are connected simple graphs G+ and G− with 68 vertices and 293 edges each, with U(G+)=U(G−) and L(G+)≠L(G−). Their full two-state graph homomorphism polynomials differ as well. At t=1 and x_j=2·2^j+(3/2)·3^j, the difference L(G+)−L(G−), interpreted modulo 11, is 10. The difference modulo 1000003 is 114073.

## 2. Explicit graphs

Use block indices I={0,1,2,3,4,5}. Each block i has three labeled terminals (i,a),(i,b),(i,c). Give blocks their respective internal edge sets

D = (∅, {ab}, {ac}, {bc}, {ab,ac}, {ab,ac,bc}).

There are three auxiliary vertex sets:

- M: the 15 perfect matchings of I into three unordered pairs;
- P: the 15 two-element subsets of I (duads);
- T: the 20 three-element subsets of I.

Join matching vertex m to duad p exactly when p is one of its three pairs. Join duad p to both a,b terminals of each index in p. Join triple vertex A to both a,c terminals of each index in A.

Finally, when A meets every pair of m exactly once, write A=(a1,a2,a3) in any order and let b_j be the partner of a_j under m. Let epsilon(m,A) be the parity (0 even, 1 odd) of the six-entry permutation (a1,a2,a3,b1,b2,b3) of I. This is independent of the order of A, since simultaneous permutation of the two three-entry lists is even. For G+ add edge mA iff epsilon(m,A)=0; for G− iff epsilon(m,A)=1. No other edges occur.

Every matching has eight transversals, four of either sign (switching exactly one pair toggles sign). Every triple has six matching transversals, three of either sign (swap the partners of two specified triple members). Thus each graph has

18+15+15+20=68 vertices,

8+45+60+60+120=293 edges.

All specified edges have distinct endpoints, and no duplicates occur. All a terminals lie in a common connected component via duads (each pair of a terminals has a common duad neighbor). The b terminals also attach to duads, the c terminals to triples with a terminals, every matching to a duad, and all auxiliary vertices to this same component. Hence both graphs are connected.

## 3. Equality of full ordinary U

For any permutation pi of I, epsilon(pi m,pi A)=epsilon(m,A)+parity(pi) modulo 2. The order chosen for A can be transported by pi and then sorted without changing epsilon. Consequently an odd permutation of blocks, together with its induced actions on M,P,T, maps all the auxiliary and terminal-to-auxiliary edges of G+ bijectively to those of G−. The fixed internal decorations need not be mapped edge-for-edge.

Color all vertices of G+ from an arbitrary finite palette. Each block has exactly one of five equality patterns among its three labeled terminal colors: all equal, exactly one of the three pairs equal, or all different. Six blocks imply a duplicate pattern. Choose the lexicographically first pair of block indices sharing one, and transpose them, transporting all vertex colors using the above bijection of vertices. The ordered list of equality patterns does not change, so the inverse rule selects the same transposition on G−. Every color multiplicity is preserved. Monochromatic counts on all edges except the decorations are preserved edge-for-edge; on each fixed decoration every monochromatic indicator is preserved because the equality pattern at its block is unchanged. Therefore the map is an involutive bijection preserving the color monomial and total number of monochromatic edges.

For an arbitrary palette with vertex weights w_i and common monochromatic edge weight 1+q (mixed weight 1), the coloring partition sums are equal. Expanding in q, the contribution of edge set F is q^|F| times the product of power sums p_|C| over its connected components C, where p_s=sum_i w_i^s. Products p_lambda form a basis for degree 68 symmetric functions over Q, using a palette of at least 68 variables. Coefficients give the full counts of edge sets by cardinality and component-size partition. These determine U by the substitution q^|F| -> (y−1)^(|F|−68+number of components), with p_s -> z_s, separately for each partition. Hence U(G+)=U(G−).

## 4. Loopy specialization and exact inequality

Give red/blue vertices weights d_R=2,d_B=3/2; equal-color edges weights b_R=2,b_B=3, and mixed edges weight 1. Let Z(G) be the sum of products of these factors over all red/blue assignments, allowing loops/multiple edges. For a nonloop edge e, in Z(G)−Z(G−e) mixed endpoints cancel. For equal endpoint color i the endpoint and edge factors are d_i^2(b_i−1)=d_i b_i, exactly the merged vertex and retained-loop factors in loopy contraction. Other incident factors agree, including loops or parallel edges. Thus Z obeys the loopy recurrence at t=1; it is multiplicative and a single vertex with j loops gives x_j=d_R b_R^j+d_B b_B^j. Induction on the number of nonloop edges proves Z=L(1,x).

Set W=2^68 Z, so its vertex weights are 4,3 (edges unchanged). Any W difference is also a difference of the full two-state homomorphism partition polynomial (with independent vertex and symmetric edge weights).

Record terminal red subsets C_i⊆{a,b,c} as masks 0..7, and color matching vertices red by a mask R⊆M. Conditional on these 33 colors the duad and triple vertices are independent. If a node has d neighbors (all terminals or matchings), of which k are red, summing its two colors gives

h_d(k)=4·2^k+3·3^(d−k).

Write H_s(C) for the conditional sum over all auxiliary colors, s=0 or 1. Explicitly,

H_s(C)= sum_{R⊆M} 4^|R| 3^(15−|R|)
          ∏_{p∈P} h_7(∑_{i∈p}|C_i∩{a,b}|+|R∩N(p)|)
          ∏_{A∈T} h_9(∑_{i∈A}|C_i∩{a,c}|+|R∩N_s(A)|),

where N(p) comprises the three matching vertices containing p and N_s(A) comprises the three matching vertices with transversal sign s. Degrees 7 and 9 include the three matching neighbors in each case.

Permuting the six terminal masks induces the corresponding permutation of all auxiliary vertices, exchanging signs if the permutation is odd. Hence H_0(C)−H_1(C) is alternating in the six masks, and vanishes on any repeated mask.

For a fixed six-element set of distinct masks in increasing order c=(c_0,...,c_5), define the integer matrix B(c) by B_ij=product of the internal edge weights in decoration D_j on terminal coloring c_i (2 for RR, 3 for BB, 1 for mixed). If k=sum_i popcount(c_i), summing all 720 assignments of these masks to block indices gives exactly

4^k 3^(18−k) det B(c) · (H_0(c)−H_1(c)).

Indeed the alternating sign under row permutations gives the full Leibniz determinant, with all terminal vertex weights fixed by the multiset. The 8^6 terminal colorings are therefore exhausted by 28 distinct six-element subsets and this alternating sum (all repetitions vanish).

The [standalone checker](../sims/check_parity68_agent105.py) constructs the actual two simple graphs and computes the determinant by all 720 permutations, without floating point or probabilistic tests. It computes each H by exactly all 2^15 assignments of matching colors, using neighbor masks derived from the graph. The 12 nonzero integer determinant rows and their modulo-11 values are:

| Terminal masks | det B | H+ | H− | summand mod 11 |
|---|---:|---:|---:|---:|
| 0 1 2 3 4 7 | 16 | 1 | 10 | 2 |
| 0 1 2 3 5 7 | −8 | 6 | 3 | 9 |
| 0 1 2 3 6 7 | −8 | 9 | 9 | 0 |
| 0 1 2 4 5 7 | −16 | 1 | 1 | 0 |
| 0 1 2 4 6 7 | −16 | 4 | 4 | 0 |
| 0 1 3 4 5 7 | 8 | 10 | 5 | 7 |
| 0 1 3 5 6 7 | 4 | 4 | 4 | 0 |
| 0 1 4 5 6 7 | 8 | 1 | 1 | 0 |
| 0 2 3 4 6 7 | −8 | 10 | 1 | 5 |
| 0 2 3 5 6 7 | 4 | 3 | 6 | 6 |
| 0 2 4 5 6 7 | 8 | 1 | 1 | 0 |
| 0 3 4 5 6 7 | −4 | 5 | 10 | 1 |

Sum=30=8 mod 11. Since 2^68=3 mod 11, the L difference is 8/3=10 mod 11. The second exact prime 1000003 yields W difference 770236 and L difference 114073. Both nonzero, proving the claimed inequalities.

## 5. Reproduction, scope and next obligations

Run python3 problems/loopy-u-polynomial-separation/sims/check_parity68_agent105.py from repository root. Standard library only. Local exact run passed both primes; CI push head 7ed9f2ee716974273b3efb16821b05b4afc11c61, [run 49630551536](https://github.com/FlareZ123/sniper/actions/runs/49630551536) queued at time of initial proof preparation. Independent nonauthor review pending.

This is strictly smaller than Lyu's sourced 378-vertex example (68 vs 378 vertices, 293 vs 2888 edges), using the same color-pattern involution but a different, smaller parity-sensitive incidence gadget. No minimum-order assertion is made. As of 2026-12-15 a scoped web search located Lyu's original externally published disproof but no smaller construction; definitive priority of the reduction is not established. The reverse implication L(G)=L(H) => U(G)=U(H) is not answered here, and Lyu explicitly leaves it separate. The older two-state homomorphism-polynomial implication in Graph Polynomials (2017), Problem 7.6.4, is also already implied false by Lyu's evaluation if the full two-state polynomial is meant; our witness is a smaller companion, not a distinct original solution. The indexed excerpt confirms the question but the full book PDF was not accessible for a precise source-definition audit.

The original conjecture has an external solution, so this dossier does not add a verified or candidate original result record. Future work: shrink the gadget further, investigate the reverse implication, and obtain independent review of the exact 68-vertex theorem.
