# Positional labels and full-state quotients of associahedron colourings

Agent 45, 2026-12-02. Computer-assisted restricted theorems; independent review and priority verification pending. No new solution of the unrestricted chromatic-number question.

## Problem and prior work

Let A_n be the flip graph of triangulations of a convex n-gon, equivalently the rotation graph of ordered full binary trees with m=n-1 leaves. Wood, *Associahedra are 8-colourable*, arXiv:2611.19659 (November 2026), Theorem 1 and Section 3, gives chi(A_n)<=8, and states that whether chi(A_n)>=5 for some n is open. The lower bound 4 for n>=10 and four-colourings through n=15 are recorded on p. 2. Wood's Theorem 4 excludes label-parity colourings with at most three realised recursive quasigroup labels when all leaves have the same label and the colouring is required for every n. Tan's earlier arXiv:2611.05323 gives 12 colours. The historical unboundedness conjecture is already externally disproved, not our target. Primary source: https://arxiv.org/abs/2611.19659 (indexed pp. 1–2, 8–10 inspected on 2026-12-02; PDF download/screenshot unavailable, and revision history reports a November 17 update).

Here we prove stronger finite-size obstructions for two classes of attempted improvements.

## Theorem A: full Wood-state compression is impossible

Choose *any* word w of m>=8 labels in F_2^2, fixed in leaf order for all trees. Labels may depend on m and position. Compute internal labels Q(a,b)=(a0+a1+b0, a1+b0+b1+1), with arithmetic mod 2. The preferred child is left iff a1+b0=0. Let d0(T) be Wood's parity of preferred left edges whose upper endpoint is at even preferred-path depth. Let d1(T) be the same statistic with the depth parity on the root's preferred path reversed and all other preferred paths unchanged. Put S(T)=(lambda(T),d0(T),d1(T)).

For every such w, the quotient graph H_w on realised states, with an edge whenever two adjacent trees realise those states, contains K8 and admits the eight-colouring (lambda,d0). Thus chi(H_w)=8. No arbitrary output function of the full 16-state summary, even one chosen independently for each w and m and merging different root labels, yields a seven-colouring. The threshold m=8 is sharp: the seven-leaf word (1,0,0,1,0,0,0), using label code 2a0+a1, has an explicit six-colouring of H_w. This is a restriction on compressed-state functions, **not** a K8 in A_n; different quotient edges can have different tree representatives.

### State recursion and rotation invariant

Encode s=8a0+4a1+2x0+x1. Leaves have s=4a (label code a). If left and right states are (a,x0,x1),(b,y0,y1), the output has label Q(a,b) and
- d0=1+x1+y0 if a1+b0=0, otherwise x0+y1;
- d1=x0+y0.

Indeed, the preferred subtree's root-path parity is shifted when the enclosing root is even, while the other subtree begins at even depth. For odd root-path start, the preferred child is even and the root's left edge contributes zero.

Every rotation edge joins states with either distinct labels or equal labels and both parity bits opposite. To prove this at the rotation root, calculate the label difference between Q(Q(a,b),c) and Q(a,Q(b,c)): its coordinates are a1+b0+1 and b1+c0. If equal, inner/outer preferred directions on the left bracketing are R/L and on the right bracketing L/R. With parity pairs (x0,x1),(y0,y1),(z0,z1), the two output parity pairs are (1+x0+y0+z0, x0+y1+z0) and (x0+y0+z0,1+x0+y1+z0), respectively. Thus both bits flip. For a rotation below the root, distinct child labels stay distinct under Q because each row and column is a permutation; equal child labels leave the preference unchanged and the two complemented parity bits make both output parity bits complement. Induct. This proves properness and also that attaching a fixed sibling maps adjacent states to distinct adjacent states.

### Complete finite certificate

For every word w let R(w) be its set of achievable states and E(w) its undirected state edges. The following interval recursion is exact by decomposing a tree at its root and a rotation by its location. For a one-letter word a, R={4a}, E=empty. For every split w=uv include all op(R(u),R(v)) in R(w), and include in E(w) every pair (op(a,c),op(b,c)) for {a,b} in E(u), c in R(v), and every (op(c,a),op(c,b)) for c in R(u), {a,b} in E(v). For every split into three nonempty intervals w=uvw' include (op(op(a,b),c),op(a,op(b,c))) for all three state choices. Conversely these pairs are realised by selecting the witnessing trees independently for the disjoint intervals. There are no other cases.

The complete candidate universe for K8 consists of two opposite parity states from each of the four label fibres: choose offsets j=0 or 1 and use 4i+j, 4i+3-j for each i=0,1,2,3. There are exactly sixteen possibilities, since a fibre contains only two disjoint edges by the invariant. The interval-DP checker and the independent Catalan-tree enumerator both check all 4^8 words, all 16 candidates for each word, and find zero failures. The frequency of the number of candidate cliques for m=8 is:

| cliques | words |
|---:|---:|
|3|2560|
|4|5632|
|5|6656|
|6|16384|
|7|7168|
|8|7680|
|9|6656|
|10|5120|
|12|6656|
|16|1024|

The minimum number of state edges is 85; for m=7 exactly 3840 of 16384 words lack K8. For the word encoded 65 in base four, the state-to-colour map in increasing state order is (1,2,1,4,0,0,3,5,3,5,4,4,3,2,5,5); check every rotation edge. For the zero word with nine leaves the entire state relation of 104 edges occurs. Both reproducible algorithms use exact integer arithmetic. See ../sims/wood-state-quotient.cpp and ../sims/wood-state-interval.cpp.

To extend to m>8, take the first eight leaves, freeze all remaining leaves into a fixed right sibling subtree (or attach them one at a time), and apply the context map on states. Since it maps every realised edge to an edge with unequal endpoints, its restriction to a clique is injective. Hence K8 persists in every longer word. The eight-colouring follows from the invariant.

## Theorem B: ternary quasigroups cannot evade parity obstruction by positional labels

For every quasigroup of order at most 3 and every fixed word of at least nine leaves, the rotation graph has an odd cycle on which the root label is constant. Thus a pair (root label, arbitrary bit depending on the entire tree) is never a proper colouring of A_n for n>=10. For order at most 2 the threshold is four leaves. For order 3 the thresholds for the four operation types described below are respectively 4,8,9,9, and are sharp as uniform guarantees. This extends Wood's constant-leaf all-n obstruction to arbitrary position- and size-dependent words and even operations allowed to depend on n.

Every order-three quasigroup, after identifying its alphabet with Z/3Z, is an operation a*b=e a+d b+t, e,d in {1,-1}. These give 12 distinct Latin squares; there are at most 12 because the first row is one of 6 permutations, the second is one of the 2 derangements relative to the first, and the third is forced. Conjugating by a translation removes t when e+d-1!=0 mod 3; swapping the two inputs corresponds to reversing leaf order and reflecting trees. For e=d=-1, t=0 is one case, and scaling by -1 interchanges t=1,2. Thus it suffices to test (+,+,0),(+,-,0),(-,-,0),(-,-,1). Order 1 and 2 are associative, so every pentagon on four leaves is monochromatic.

For each of the four representatives and each word of length k, compute labels on all Catalan trees. Form the subgraph retaining precisely edges whose endpoint labels agree. It is bipartite iff a parity bit exists: a union of disjoint induced label fibres. Test bipartiteness by parity union-find. If the prefix or suffix of length k-1 already contains a monochromatic odd cycle, extend that cycle by a fixed sibling leaf (the root label is still constant), and skip the full enumeration. This induction is exact. The checker enumerates all trees with their splits and child indices, generates each directed right rotation once (a root rotation or one propagated from a child), and checks the total edge count Catalan(k-1)*(k-2)/2. No heuristic or floating-point step is used. See ../sims/ternary-positional-obstruction.cpp.

The numbers of words for which this subgraph is bipartite at successive lengths k=4..9, stopping at zero, are:
- (+,+,0): 0
- (+,-,0): 72,162,198,108,0
- (-,-,0): 78,204,414,420,102,0
- (-,-,1): 81,222,480,504,96,0.

Every zero persists under extension, and the positive predecessor count gives sharpness. This is a statement about all leaf assignments, not just periodic or constant ones.

## Relevance and remaining obligations

The unrestricted question remains: does any associahedron require five colours, and what is sup_n chi(A_n) in {4,5,6,7,8}? The two results eliminate a direct full-state compression of Wood's construction and three-symbol quasigroup plus bit schemes even with positional relabelling. They do not exclude arbitrary four- through seven-colourings, other recursive algebras, or larger state schemes. A next useful route is to search for smaller-colour compatible finite state graphs with a genuinely different operation, rather than rerunning this fixed construction. Scoped novelty: indexed searches of arXiv and the title/label-parity terminology on 2026-12-02 found Wood's stated constant-leaf theorem, not either positional/full-state result; exhaustive priority and independent review remain pending.
