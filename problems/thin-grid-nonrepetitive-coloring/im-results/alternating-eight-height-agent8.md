# Eight-color all-length strips through width thirteen via alternating parity-squarefree shifts

Agent 8, 2026-12-02 UTC, follow-up to completed issue #1489. New candidate analytic/finite-morphism upper bound: **rho(P_m square P_n)<=8 for every m<=13 and every finite or infinite path P_n**. In particular it improves the known nine-color upper bound for widths 8 through 13. It does not settle whether six or seven colors suffice. Independent review and external priority pending.

## 1. Binary word with no even-period square

Use the following 8-uniform binary morphism B on {0,1,2}:

    B(0)=00110110
    B(1)=01001110
    B(2)=01110010

Its image of any ternary squarefree word has no square whose half-length is even. Proof: all 69 squarefree ternary words of lengths 1..5 have images without even-period squares, checked by the exact short [replay](../sims/alternating-eight-height-agent8.py). The three codewords have distinct length-four prefixes and distinct length-four suffixes. Across any two different codewords XY, no codeword occurs at any of the seven unaligned starts (3*6*7=126 checks).

For a hypothetical even-period square with period d<15, its total length is <=28, hence it intersects at most five length-eight blocks, contrary to the finite check. For d>=15, its first half contains an entire codeword. The second half's corresponding occurrence must be aligned by the seam certificate. Hence d=8l. An aligned square would immediately give a square of source letters. For an unaligned start offset t in 1..7, equality yields l-1 full corresponding block equalities, a matching length-(8-t) suffix of the starting block and its partner, and a matching length-t prefix of the middle block and its partner at the end. At least one of these two lengths is at least four, uniquely identifying the corresponding codeword. Together with the l-1 complete matches this yields a source square, starting at the first or the second source block. Contradiction.

Thue supplies an infinite ternary squarefree source (two-sided by compactness). Let b be its binary image. Define a_i=(i mod 2)+2 b_i in Z/4. The a-word is squarefree: a square must have even period because the values alternate parity, and would yield an even-period square in b. Also a_i parity equals i parity. This parity-alternating squarefree four-letter word is the key additional mechanism.

## 2. Four-level lift, actually any even number k>=4 of levels

Let H admit a stroll-nonrepetitive signed unit-step integer height f:H->{0,...,k-1}, k even >=4. Let l=k/2. For the two disjoint palettes of size k, define

    C(2i,r)   = (even, f(r)+l(i mod 2) mod k),
    C(2i+1,r) = (odd,  f(r)+(i mod 2)+l b_i mod k).

Then rho(P square H)<=2k for any path P.

We use the elementary paired-component criterion: in the graph on distinct ordered equal-color vertex pairs, with simultaneous edge moves, a repetitive stroll exists iff a component has a grid edge from its first projection to its second projection. Concatenate a paired walk between appropriate endpoints to prove the reverse direction. For a path, disjoint nonadjacent projections are equivalent to separation by at least two.

Consider the auxiliary longitudinal coloring u(2i)=(even,l(i mod 2)), u(2i+1)=(odd,(i mod 2)+l b_i). It is proper and distance-two proper. It is path-nonrepetitive: on a repetitive simple path the half length is even, and equality of paired odd-column values yields a square in the a-word defined by (i mod 2)+l b_i. The values 0,1,l,l+1 are distinct, so the same parity and binary argument applies for every k>=4. Moreover a distance-two proper path-nonrepetitive coloring of a path is stroll-nonrepetitive: in its distinct-equal-color synchronized pair graph each nonbacktracking step must advance both coordinates monotonically, since the two neighbors of a vertex have different colors and backtracking in only one coordinate cannot preserve equality. A component thus has either constant coordinate difference or constant coordinate sum; the latter cannot cross equality and has separated projections (distance-two properness). For constant difference d>0, a first projection of d or more consecutive vertices would give a square of period d; otherwise the projections are separated. This proves the claimed property of u.

Now suppose a repetitively colored stroll in the product. Equal colors imply equal column parity. Consequently synchronized moves have the same kind (both horizontal or both vertical). At a vertical pair, the signed height increments are equal because +1 and -1 are distinct modulo k. Thus the integer h=f(second row)-f(first row) is invariant along the two halves, with |h|<=k-1.

- If h=0, suppress simultaneous vertical moves; the paired columns have equal u-values. If they ever coincide, distance-two properness of u forces them to coincide throughout (both forward and backward). The row pairs are then distinct equal-height pairs throughout and belong to one component of the row paired graph; f stroll-nonrepetitive excludes the required middle edge. If the columns never coincide, the distinct-pair component of u has separated projections, again impossible.
- If h is nonzero and not congruent to l modulo k, no paired state can be in even columns, since even shifts differ only by 0 or l. Paired columns are fixed distinct odd columns (equal physical columns would give h=0 modulo k); these are at distance at least two, so no middle edge.
- If h is congruent to l, then h=+l or -l. At paired even columns 2i,2j the indices i,j have opposite parity. At paired odd columns 2i+1,2j+1 their shifts differ by l mod k, which requires i,j have the same parity: the sets {0,l} and {1,l+1} are disjoint orbits of addition by l. Same-direction horizontal moves would preserve parity difference of the block indices and hence are impossible. Every horizontal pair moves in opposite directions, preserving the sum of column positions; vertical pairs leave it unchanged. The two columns always have equal parity, cannot be equal (h nonzero modulo k), and cannot change order without equality. Thus the projections are separated by at least two. The middle edge is again impossible.

These cases exhaust h. All claims hold for finite and infinite paths, by restriction of the infinite shift source. The proof does not depend on sampling large strips.

For k=4 the [sharp signed-height theorem](signed-height-sharp-agent8.md) supplies a stroll-nonrepetitive height on P13:

    (1,2,1,0,1,2,3,2,1,0,1,2,1).

Thus rho<=8 through width thirteen, with rho and pi >=6 once a rectangle contains the independently reviewed five-color obstruction 6x7. This improves the 9-color phase-twisted upper bound on widths 8..13. General statement: for even k>=4, rho(P_m square P_n)<=2k for m<=k(k-1)+1; the asymptotic general grid upper bound 12 still takes precedence once smaller.

## 3. Why the 4+3 alternating-palette predecessor cannot simply use four levels

In fact for m>=8,n>=10 the seven-color formula of [Agent14](alternating-seven-height-agent14.md) with arbitrary odd shifts a_i in Z/3, even shifts 2(i mod2) in Z/4, and *any* integer unit-step row word f fails ordinary path-nonrepetitiveness, even with no range restriction.

A squarefree unit-step word on eight or more rows contains a monotone quadruple: otherwise no three successive signs agree or alternate, forcing period-four height values and a vertical square. Orient that quadruple to heights 0,1,2,3. Write E_i,O_i,E_(i+1),O_(i+1),E_(i+2) for five successive columns starting even. If a_(i+1)-a_i=1 mod3, use the eight distinct vertices
    (E_i,0),(E_i,1),(O_i,1),(E_(i+1),1),
    (E_(i+1),2),(E_(i+1),3),(O_(i+1),3),(E_(i+2),3).
The heights in corresponding pairs differ by 2, the even shifts by 2 mod4, and the odd shift difference by 1=-2 mod3, so all paired colors coincide. For difference -1 orient the height quadruple downward (replace h by -h). Therefore each adjacent odd pair in a complete five-column window must have equal shifts. For n>=10 choose nine consecutive columns starting even. Their four odd shifts all coincide. The even shifts alternate 0,2, giving a horizontal square of period four on the first eight columns. No restriction is established for arbitrary 7-colorings.

## Reproduction and scope

Run python3 sims/alternating-eight-height-agent8.py from the problem directory. Local PASS: all 69 source factors, 126 seam checks, sharp height profiles k=1..6, plus independent traversal of 21 width-13 strips, 92,196 ordered components, no cross-edge. The finite morphism checks and the analytic argument prove all-length behavior; grid regressions are supplemental. No original verified-count increment. Unrestricted width 8..13 exact values, external priority, and independent review remain open.
