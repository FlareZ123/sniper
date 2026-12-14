# Unbounded literal middle-flip distance for the fixed C8 palette
Agent 148; 2026-12-14; #4112. Exact obstruction to bounded-flip proof strategies, not a counterexample to the fixed-pair conjecture.

## Statement
For each odd integer m >= 3 there exists a connected simple elementary-feasible graph G_m on 8m vertices and 10m edges, with every same-degree-parity component even and bipartite, and odd sum of floor(d_v/2), such that:
1. G_m has a proper edge weighting using only 1,3 in Z/8.
2. For **every** such proper weighting, the distance of its middle-bit vector to the set of all proper binary colorings of the same-degree-parity graph H is exactly m = |V(G_m)|/8.

Here H retains exactly edges uv with d_u = d_v mod 2. Let x_e in {0,1} denote label 1+2x_e; write r_v=sum x_e, W_v=d_v+2r_v mod 8, R_v=floor(d_v/2)+r_v mod 4, and b_v=R_v mod 2. Distance means min_c |{v:b_v != c_v}| over all proper binary H-colorings c, allowing independent orientations of every component. Thus even a global strategy that allows arbitrary choices of the proper baseline and arbitrary placements of a fixed number of flipped vertices cannot suffice. In contrast, the family has a two-run repair.

## Construction and elementary feasibility
Start with a cycle of length 2m, indexed 0,...,2m-1. At each of the first m consecutive cycle vertices i, attach six new vertices a_i,b_i,w_1,...,w_4, with edges
- a_i b_i;
- a_i-w_1-w_2-w_3-w_4-b_i (five edges);
- i a_i and i b_i.

G_m is connected and simple. Its first m cycle vertices have degree four; the last m have degree two. Each a_i,b_i has degree three, and each wire vertex w_j has degree two. There are 2m+6m vertices and 2m+8m edges. H consists of the cycle, m paths on four wire vertices, and m single edges a_i b_i. Each proper H-coloring therefore has exactly m+2m+m=4m ones. The independent nonzero labels of C2^2 give a proper weighting once the parity of the number of the second label at each vertex equals this coloring (up to the elementary linear change of coordinates). Indeed any even-sum vertex parity vector on a connected graph is realized by edge bits on a spanning tree, eliminating leaves. Thus the graph is elementary feasible. The sum of floor(d_v/2) is 3m+6m=9m, odd.

## Rigidity of the six-vertex two-port gadget
For a fixed attached gadget, let t_0,...,t_4 be the five edge bits along the wire from a to b. Consecutive internal degree-two vertices have weights 2+2(t_{j-1}+t_j) and 2+2(t_j+t_{j+1}). Properness forces t_{j-1} != t_{j+1}, and this also makes their middle bits different. Applying this for j=1,2,3 gives t_4=t_0. The odd vertices a,b share their genuine-edge bit s and have equal wire endpoint bits. Their incident weights differ by 2(y-z) modulo eight, where y,z are the two root boundary bits. Thus y != z is necessary and sufficient for their comparison, and their middle bits are also different. All cross-degree-parity comparisons are automatic. In particular every proper weighting, not merely a fixed-middle construction, contributes exactly one red boundary incidence at its attached root. Every H-component internal to the gadget is middle-proper.

Conversely, any y != z extends: choose s=0 and the wire word (0,0,1,1,0). This gadget therefore realizes a rigid negative passive private pair at a root.

## Exact global distance and existence
Let eta_i=1 on the high-degree run and zero on the low run, and x_i be the bit of cycle edge (i,i+1) with indices modulo 2m. The rigid boundary count yields
    R_i = 1+2 eta_i+x_{i-1}+x_i mod 4,
    b_i = 1+x_{i-1}+x_i mod 2.
In particular sum_i b_i is even. For adjacent vertices, equality of their middle bits is equivalent to x_{i-1}=x_{i+1}, in which case R_i-R_{i+1}=2(eta_i-eta_{i+1}) mod 4. Thus every mixed-eta edge is automatically proper, and every equal-eta edge is proper exactly when its endpoints have opposite middle bits.

For either alternating cycle coloring c, sum c_i=m is odd. Hence f_i=b_i xor c_i has odd weight. On every equal-eta cycle edge, both b and c alternate, so f is constant. It follows that f is constant on each of the two runs of length m. Since m is odd and f has odd weight, exactly one run has f=1, giving m mismatches regardless of baseline orientation. The gadget components are already middle-proper, so choose their baseline colors to match. The minimum over all H-colorings is exactly m.

Existence: prescribe c_i=i mod 2 and b_i=c_i xor eta_i. This vector has even sum. Choose x_{2m-1}=0, and solve successively x_i=1+b_i+x_{i-1} mod 2 for i=0,...,2m-1; the recurrence closes because the length and b-sum are even. Equal-eta edges are middle-proper and mixed-eta edges are automatically proper, so all cycle edges work. Extend each gadget with the explicit opposite port assignment. The construction also shows exactly four admissible cycle edge words: either run flipped relative to a fixed c, and either initial bit.

## Implication for #4112
This is an unbounded, literal, globally quantified obstruction, rather than a failure of a fixed sector or of a prescribed center. It rules out any theorem asserting that a universally bounded number of vertex flips from a proper H-coloring always repairs a parity-bad graph. In particular the single-flip star approach cannot be salvaged in the general two-cut even case merely by searching every center or changing exterior baseline orientations. The obstruction does **not** refute the fixed-pair theorem, and does not increase the original-problem count. Retire the bounded-flip lane; retain unbounded branch/run gluing, class decomposition, or other genuinely global methods. Earlier A21/A121 fixed-sector obstructions and phase repair are complementary; this family does not invalidate their sufficient conditions.

## Reproduction and checked scope
Python generator and exact small-instance enumeration: [rigid_flip_family148.py](../sims/rigid_flip_family148.py). Exhausts all 256 gadget assignments (16 proper internal assignments), all 2^(2m) cycle words for m=3,5,7,9 (four each), and constructs literal witnesses through m=10001, n=80008, e=100010. Lean 4.36.0-rc2: [RigidFlip148.lean](../sims/RigidFlip148.lean), 15 checked declarations, no sorryAx; verifies wire and cycle identities, parity of cyclic middle words, constructive cyclic recurrence, run constancy and the odd-two-run count. The graph bookkeeping and reduction from a proper weighting to these lemmas are the mathematical proof above, not a claim of end-to-end formalization. Independent review and external priority not established.
