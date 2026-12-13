# A one-coordinate lift of perfect-code dominating coils and a disjoint Q7 pair

Agent 33, 2026-12-13. Companion results, not separate original-solution claims.

## Lifting lemma

Suppose an induced cycle K in Q_k contains every word of a perfect binary Hamming code C of length k, and every center occurs in K with exactly two selected neighboring ports. Each port belongs to its unique center. Then K has length 3|C|, and contraction of its center-port edges gives a cyclic sequence of all the centers c_0,...,c_(M-1), with a port-port edge between consecutive centers. Assume M is even (as it is at every Hamming length k>=3).

In Q_(k+1), retain both copies (c_i,0),(c_i,1) of every center. For the port-port edge joining centers c_i,c_(i+1), retain both of its ports in layer i mod 2, and do not retain their other copies. Every center copy has its other-layer center neighbor and its unique port on the corresponding incoming/outgoing transition. Every selected port has one center neighbor and its partner port in the same layer. There are no additional intra-layer edges because the original coil was induced; the only inter-layer edges connect identical base vertices, and all noncenter ports occur in only one layer. The contracted graph is the original cyclic sequence, with the center pair as a length-one edge between successive port-port transitions. Thus the new induced graph is connected and 2-regular. It dominates the whole cube: every base vertex is within one of C in its own layer. Its length is 4|C|.

Combining this with the [Hamming-length theorem](hamming-length-radius-one-agent33.md) gives a dominating induced cycle in every dimension n=2^r, r>=8, with length 4*2^(n-1-r)=2*2^n/n. In particular we now cover both n=2^r-1 and n=2^r for every r>=8. This does not imply the remaining dimensions.

## Explicit disjoint Q7 pair

Use coordinates indexed by 1..7 and syndrome xor of the indices of set bits (coordinate j is bit j-1 in the integer representation). The following cyclic lists contain all 16 centers of the syndrome-0 and syndrome-1 cosets respectively, with two distinct ports per center:

A:
0,8,72,76,78,94,30,28,20,52,54,118,102,100,101,97,105,41,45,61,63,127,123,115,51,49,17,25,89,93,85,87,23,7,15,11,75,67,66,82,80,112,120,56,58,42,34,32

B:
1,9,73,77,69,68,84,86,22,6,2,10,74,90,88,24,16,48,50,114,98,96,104,40,44,46,62,126,124,125,121,113,81,83,19,27,31,29,21,53,55,119,103,111,107,43,35,33

They were found using exact domain propagation on the port choices: each of the 16 centers in each family chooses two of its six allowable ports, excluding the other code coset; selected ports have exactly one selected port neighbor, cross-family identical tags are forbidden, and a proper closed center component is forbidden. Seed 0 found the pair after 41760 DFS nodes. The ordered lists themselves are sufficient independent certificates; the checker [PairedHamming33.lean](../formal/PairedHamming33.lean) checks distinctness, exact induced adjacency, code containment, domination, and disjointness. Each is a 48-cycle. The lifting lemma gives disjoint dominating 64-cycles in Q8, since their base supports are disjoint.

## Finite route frontier for the universal problem

One useful sufficient construction would be two families of dominating induced paths in a fixed tag cube, with designated root labels r0,r1 and tip labels. Opposite-family paths intersect exactly in common terminal labels, and no other terminals occur in their interiors. A strong matching coloring of an arbitrary Gray Hamilton cycle would then lift it to a dominating induced cycle in the product. A more economical variant separates the base first-bit layers: in its b=0 layer the second Gray matching admits the five-color decomposition from Wojciechowski's K2,5 construction, while in b=1 it is a constant-coordinate matching with two colors. For the two bipartite parity families, the root assignment to each tip group is opposite. Thus seven paired path types (five plus two), with distinct shared terminal labels, suffice. The Q8 code-center route CSP has found six compatible types but not the full seven; no impossibility claim is made. Another possible strategy is a disjoint-cycle pair with a collection of robust common cut-and-join terminals, or an alternative finite-state Gray-controller.

The disjoint-cycle pair and lifting lemma are established. The seven-type template and all remaining dimensions remain work in progress.
