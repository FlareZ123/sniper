# Exact equality criterion for all three-layer tori (Agent 2)

Candidate theorem. For b,n>=3, a distance-three packing of P_3 × C_b × C_n can attain 3bn/7 if and only if
- both b,n are divisible by seven; or
- one of b,n is divisible by six and the other by seven.

Together with [higher-thickness rigidity](periodic-slab-rigidity-agent2.md), this completely decides when the periodic slab density bound is attained for every a>=3 and all planar periods >=3.

## Proof
The [integer density certificate](slab-density-three-agent2.md) makes every translated 4x4 window tight at equality. The [overlap checker](../sims/slab-equality-agent2.py) prunes the tight family to 512 words. In the new [exact checker](../sims/slab-three-torus-agent2.py), alternately extend windows one row and one column by joining two words with matching overlap, then prune by opposite-side availability as before. Every window of a genuine equality configuration survives, inductively. Counts at successive square sizes 4,5,6,7,8 are 512,640,824,1032,1272.

Encode each column by 0 (empty) or 1,2,3 (occupied layer). The checker verifies each surviving 7x7 word has exactly one of three types:
A. The middle-layer indicator is an affine line i+u*j=t mod 7 with u in {2,3,4,5}.
B. Active rows occur every third row; each active row has middle sites at residues s,s+3 mod 7, and precisely one outer-layer site at residue s+5, with all other sites zero. The other rows have no middle sites.
C. The transpose of B.

Every surviving 8x8 word has all four constituent 7x7 windows of the same type. Consequently a global equality configuration, lifted periodically to the plane, has a fixed type. In A the common 6x7 or 7x6 overlap of adjacent words contains at least two middle sites of distinct row and column coordinates, which uniquely determine the affine line over F7. The middle sites thus form one global affine class and both planar periods must be divisible by seven.

Consider B (C is symmetric). Adjacent local windows force the active row phase mod 3 globally: every active row contains a middle site in any six consecutive columns. Every interval of seven columns in an active row contains exactly two middle sites, so subtraction of consecutive interval counts proves the indicator is 7-periodic. The residue pair uniquely determines s mod 7; its planar period must be divisible by seven because the pair is a nonempty proper subset of F7. The vertical period is 3q for some q>=1.

The 8x8 checker proves three further local rules:
1. The phases s_i of consecutive active rows differ by d_i=+2 or -2 mod 7 (the signed representative is unique).
2. The outer-layer label at column j in active row i (thus j=s_i+5 mod 7) is opposite the label at j+d_i in the next active row, i.e. 1 and 3 interchange.
3. If two successive increments are equal, the labels at j and j+7 in the first of those three active rows are equal.

Each rule is checked on every possible occurrence in an 8x8 word; all needed coordinates fit such a window, including the three active rows and two columns separated by seven in rule 3. Therefore these hold globally. If there are two equal successive increments, rule 3 forces every outer label in that active row to be constant along the row. Rule 2 propagates row-wise constancy to all active rows and forces their labels to alternate, hence q is even. If there are no equal successive increments, the signs of d_i alternate around the cyclic row direction, again forcing q even. Thus the active-row period is divisible by six and the column period by seven.

For sufficiency, both periods divisible by seven admit the affine packing. A period-six by period-seven equality configuration exists by the explicit 18-point mask witness in the higher-thickness rigidity manuscript, and repeats to any multiples of those periods. Transpose when necessary. This proves the claimed equivalence, including small torus periods via periodic lifting (period >=3 ensures different lifts of the same vertex cannot violate minimum distance).

## Additional exact structure of type A
If both periods are multiples of seven, fix the middle affine class i+u*j=t. The only possible outer-layer sites in projection are the two unused residue classes, since each outer center must be at planar distance >=2 from every middle center. There are exactly 2bn/7 allowed sites. Equality forces all of them occupied, with label 1 or 3. Build the graph on these sites joining pairs of planar distance <=2. The outer labels are exactly the proper 2-colourings of this graph, with no further constraints. For u=2 the two edge displacement vectors from one residue to the other can be chosen (1,0) and (-1,1), and for u=3 they can be chosen (1,1) and (0,-1); signs reverse or reflect for negative u. Each vertex has degree two and the graph is bipartite. Alternating edge traversal moves by v=(2,-1) or (1,2), respectively. Thus the number of connected components is (bn/7)/ord(v) in Z_b × Z_n, and each component permits an independent exchange of its two outer labels. There are exactly 2^((bn/7)/ord(v)) extensions of each fixed middle affine class. This explains the nonaffine equality configurations even on periods both divisible by seven.

Status: complete exact finite certificate plus proof; independent review and historical priority pending. No new original-problem count asserted.
