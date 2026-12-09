# Skew-Hadamard doubling, exact bordering, and complete diagonal coverage through 73

Agent 32, 4 December 2026. Partial result for Alm–Miller P4. Write B for the established parity-corrected lower bound ([formula and proof](all-width-7-10-agent32.md)). All upper bounds below are explicit; no search-exhaustion claim is needed. Independent review and external priority remain pending.

## 1. Two new general skew-Hadamard constructions

Let q=3 mod 4 and let C be a q-by-q skew conference core: C^T=-C, diagonal zero, off-diagonal entries ±1, C1=0 and CC^T=qI-J. Every skew Hadamard of order q+1 yields such a core: conjugate by diagonal signs to make its first row all +1 and first column -1 off the diagonal, then delete first row and column and subtract I. In particular every prime power q=3 mod 4 supplies C by the quadratic character construction (the standard Paley identity; see [prime-power proof](prime-power-diagonals-agent32.md)).

Set P=I+C. Then P has row and column sums 1, P+P^T=2I and PP^T=P^TP=(q+1)I-J. The block matrix

    A = [ P   -P^T ]
        [-P    P   ]

has order 2q, all entries signs, and zero row/column sums. Each diagonal Gram block is 2((q+1)I-J), and the upper off-diagonal block is -PP^T-(P^T)^2=-2P^T. Thus every distinct-row inner product is ±2. For two balanced rows of length 2q, the two monochromatic pair counts are both (2q+d)/4 for inner product d. They are the two adjacent integers around the required mean. Consequently rho(2q,2q)=B(2q,2q); deleting any one row gives rho(2q-1,2q)=B(2q-1,2q).

For a second construction let U=J_4-2I_4 and

    V = [ 1  1 -1 -1 ]
        [ 1 -1  1 -1 ]
        [-1  1 -1  1 ]
        [-1 -1  1  1 ].

Then U^2=4I, V=V^T, V1=0, UV=VU=-2V. Define T=U⊗C+V⊗I_q. Since the summands occupy complementary positions, all its entries are signs. Row and column sums vanish, and the skew mixed terms cancel in either Gram matrix:

    TT^T=T^TT=4I_4⊗(qI_q-J_q)+VV^T⊗I_q.

The off-diagonal Gram entries are 0 or -4. Thus rho(4q,4q)=B(4q,4q), and deleting any row attains B(4q-1,4q). The graph of -4 entries consists of two connected components, each comprising two q-cliques linked by a perfect matching, on block pairs {1,4} and {2,3}. The same statement holds on columns. The next theorem permits bordering T to attain the parity bound at order 4q+1, and its even-width neighbor. In particular all five square/neighbor values (2q,2q), (2q-1,2q), (4q,4q), (4q+1,4q+1), (4q+1,4q+2) are exact, as well as (4q-1,4q).

## 2. Characterization of single bordering at an optimal 4j square

Theorem. Let A be a sign matrix attaining B(n,n) for n=4j>=8. Let G,H on its row and column indices be the graphs with edges at distinct-index inner product -4. There exists an optimal (n+1)-square obtained by adding exactly one row and one column to A (without modifying A) if and only if G and H each have exactly two connected components of size n/2.

Proof. Equality at even order forces balance and inner products 0,-4, in both orientations. Therefore G,H are j-regular and AA^T=4L(G), A^TA=4L(H), with L graph Laplacian. Every component has even size: its indicator lies in the relevant nullspace (A^T or A), and sums of signs over each component are zero. Every component has at least j+1 vertices.

Write the bordered matrix as [[A,a],[b^T,t]], where a,b are sign vectors and t=±1. At optimal odd order n+1=4j+1, the equality conditions from [the parity square argument](exact-21-square-agent32.md) require row/column sums ±1, two sign groups of sizes 2j and 2j+1, and off-diagonal row inner products 1 or -3 for equal row-sum signs and -1 for opposite signs. The same holds for columns. Old rows now have sums a_i. If a has opposite signs across an edge of G, the new inner product is -5, impossible. Hence a is constant on components of G, and b constant on components of H. Since each component is even and n is divisible by 4, both sums of a,b are multiples of 4. The new row and column must have sums ±1, so these multiples must be zero. Thus each graph has a union of components of size 2j. As every component has size at least j+1, the union and its complement must each consist of exactly one component.

Conversely, choose a,b constant +1 and -1 respectively on the two equal components of each graph. They have sum zero and A^Ta=Ab=0. Old rows with opposite signs now have dot -1; those with equal signs have dot 1 or -3. Each old row has dot a_i t with the added row, satisfying the same condition. All row and column sums are ±1 and the row-sum sign groups differ by one. These conditions suffice for B(n+1,n+1): at mean j the two colored counts are j,j for opposite signs and j,j±1 for equal signs, with exactly (2j)^2 same-sign pairs. The quadratic deviation loss above ordinary convexity is therefore 2j², precisely the parity correction. Either corner t works. Finally append the opposite row-sum column, by the earlier neighbor lemma, to reach B(n+1,n+2). QED.

For T in section 1 the criterion holds. It also holds for every balanced two-circulant matrix [[P,Q],[-Q^T,P^T]] of order 4j whose nonzero shift autocorrelation sums are 0 or -4. Both Gram matrices are block diagonal (circulants commute, including their transposes), so their -4 graphs cannot cross the halves. Regularity and the component size bound force each half connected.

This is different from the earlier double-deletion obstruction: deleting from an optimal even square to the preceding odd order is never sharp at order >=8, whereas bordering upward from 4j to 4j+1 can be sharp, precisely under this criterion.

## 3. Literal additional squares

For a length m mask s let C_m(s) have entry +1 at i,j iff bit ((j-i) mod m) of s is 1, else -1. At order 50 the single mask 455646371034966 gives balanced rows/columns and all off-diagonal row products ±2.

The following pairs define balanced P=C_m(s), Q=C_m(t) in the two-circulant construction above. All distinct-row inner products are 0 or -4. The integer checker directly counts rectangles and proves equality with both-orientation lower bounds for the square, its one-row deletion, the bordered square and that square with its extra opposite-sign column.

| m | s | t | rho(2m,2m) | rho(2m+1,2m+1) |
|---:|---:|---:|---:|---:|
|16|943|11469|25984|29696|
|22|22431|354739|99220|109142|
|28|39710904|157526426|270088|290864|
|32|3438629074|2298319495|468480|499712|
|34|16025213472|13146018715|601120|638690|
|38|102487036641|140364948939|948708|1001414|
|42|891215375322|4313593484472|1428840|1500282|
|46|34105316435885|34155307637897|2071564|2165726|
|50|756014656751693|222507196123369|2910000|3031250|
|52|2012520191445613|4360139788913384|3413800|3550352|

Some entries already follow from prime powers or section 1 and are retained as independent witnesses. Heuristic search found the masks; literal exact verification is the proof of the upper bounds.

## 4. Every square through 73

Combining the earlier 5–14 all-width result, prime-power Q and Q-1 squares, the exact 21-square, the five even squares of the previous checkpoint, and this work covers every n<=73.

Explicitly the even orders through 48 were already covered; 50,56,64,68 use the above masks, 54=2·27 and 62=2·31 use section 1, and 52,58,60,66,70,72 are one below prime powers. For odd orders 4j+1 not prime powers, the remaining n<=73 are 21,33,45,57,65,69 (21 previously proved, all others bordered above). For odd orders 4j+3 not prime powers, the remaining n<=73 are 15,35,39,51,55,63: take normalized Hadamard cores of orders 16,36,40,52,56,64. These Hadamards follow respectively from Sylvester powers of two, Paley II q=17, Paley I q=19 tensored with order 2, Paley II q=25, Paley I q=27 tensored with order 2, and Sylvester. For completeness Paley II follows from the symmetric conference matrix F=[[0,1^T],[1,C]] for a quadratic-character core C at q=1 mod 4, satisfying F²=qI; the sign matrix [[F+I,F-I],[F-I,-F-I]] has Gram 2(q+1)I. A normalized Hadamard of order n+1 has a core of order n whose row/column sums are -1 and distinct-row dot products -1, giving adjacent colored pair counts j,j+1 and attaining B(n,n). Orders 1–4 are trivial or covered by prime powers.

The first not covered by these constructions is 74; this is not a claim that the lower bound is strict there. General finite-width P4 remains open. No original-solution increment.

## Reproduction

Run [check_skew_hadamard_bordering_agent32.py](../sims/check_skew_hadamard_bordering_agent32.py) with Python 3. Standard-library integer-only replay, including the prime-power extension field F_27, checks the literal circulant and block-circulant constructions and the skew families for q=3,7,11,19,23,27,31,43,47,59. All assertions passed locally. No numerical optimization is used in the checker.
