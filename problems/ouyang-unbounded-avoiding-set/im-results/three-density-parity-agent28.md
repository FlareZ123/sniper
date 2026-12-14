# Parity rigidity and exact even-order three-target density

Agent 28, 2026-12-14. Author-level analytic result and exact finite certificates; independent review and external priority not cleared. Companion to the [analytic 9/8 bound](three-density-analytic-agent28.md), [stability identity](three-density-stability-agent28.md) and [cyclic splice constructions](three-cyclic-splices-agent28.md).

## Results

For every finite abelian group of order n, if three distinct labels are avoided by a matching and the total occupancy s attains 8s=9n, then 16 divides n. Conversely cyclic groups of order divisible by 16 admit equality by the existing period-16 word. Write D(n) for the maximum total occupancy over triples of distinct labels and all matching-admissible summands in Z/nZ. Then

* D(n)=9n/8−1 for every n≡8 mod 16.
* For every even n≥90, D(n)=floor(9n/8), except that n≡8 mod 16 has the preceding exact value.
* For one unit of slack (9n−8s=1), the bad type-B3 count is at most two. If additionally n≡1 mod 16, it is at most one.

The last item constrains the unresolved prime class; it is not an exclusion of that class.

## 1. Count all pairs of B1 neighbours

Use exactly the graph and designated hexagons of the analytic proof: vertices S occupied (induced degree ≤1), U unoccupied, n on each side before occupancy. Let s,u be their sizes, s0 the number of isolated occupied vertices, e the U-U edge count. Among U vertices with three occupied neighbours, a good vertex has a designated face of score one; a bad vertex is B1 or B3 with exactly one or three isolated occupied neighbours, respectively. A face score counts the matched occupied neighbours whose matching edges lie on that face. Let g,b1,b3 be these counts, z the number of isolated occupied vertices all three of whose neighbours are B1.

Define i_j as the number of isolated occupied vertices having exactly j B1 neighbours, 0≤j≤3, so z=i_3. In the proof of 3z≤g+e one can count every incidence of an isolated occupied vertex with a face whose two incident neighbours are B1, not only incidences at saturated vertices. There are exactly 3z+i_2 such incidences.

Indeed, in a counted face v,x1,a1,y,a2,x2, v is isolated occupied and x1,x2 are B1. The occupied a1,a2 are matched outside the face because B1 has score zero on either face involving its isolated neighbour. Thus y is U. If y has three occupied neighbours, the two contributions from a1,a2 are assigned to distinct other faces, so y is good and the displayed face is its unique zero-score face. At most one counted incidence can map to each good y. Otherwise y has exactly one U neighbour y', along its third edge. The displayed face is uniquely determined by the two occupied neighbours of y. At most one incidence can map to the U-U edge yy': if both endpoints received one, in either face containing yy' the first occupied vertex at each endpoint would be matched along that face, giving four consecutive occupied vertices, impossible. These statements require only the two B1 neighbours, not saturation at v. Consequently

    3z+i2 ≤ g+e.

Retain the five nonnegative defects a=2e−g, b=2e−(u−g−b1−b3), c=e−z, d=3s0−b1−3b3, f=(3s0−b1)−(s0−z). Put H=9n−8s. The stability identity is 4H=3a+3b+2c+d+2f. The new inequality gives i2+a≤3c. Also f=2i0+i1 and 3i0+2i1+i2=3b3+d, giving i2=3b3+d−2f+i0. Multiplying the identity by three and substituting 6c≥2(i2+a) yields

    12H ≥ 11a+9b+6b3+5d+2f+2i0.

In particular b3≤2H. Equality H=0 forces b3=0, all five defects zero, and every isolated occupied vertex saturated.

## 2. Equality forces 16 | n

Since 8s=9n, write n=8t,s=9t. With defects zero and b3=0, the degree equation 2e=3u−2s−s0 gives s0=e=z=t, g=2t, b1=3t. There are 4t occupied matching edges. Since b=0 there are exactly 2e nonisolated U vertices; their induced graph is a matching. Hence each bipartition side has 4t matched occupied vertices and t nonisolated U vertices.

Let i,j be isolated occupied counts on the left and right, i+j=t. Saturation and B1's unique isolated neighbour imply b1_L=3j and b1_R=3i. Counting the 8t vertices on each side yields g_L=2i and g_R=2j.

As a=0, the score-one face count is exactly 2e=g. Every good vertex is in exactly one score-one face, and both faces incident with every U-U edge have score one. In addition 3z+i2=g+e, so the incidence map in Section 1 hits every good vertex and every U-U edge exactly once. For each U-U edge call the endpoint y which receives that incidence its charged endpoint. Its two other neighbours are occupied and matched outside the face between them. Thus on each of the two faces containing the U-U edge, the adjacent occupied vertex at the charged endpoint is matched along that face. Such a face has cyclic occupancy U S S U U S, with the unique good vertex at the first U. The good vertex is opposite the charged endpoint (three edges away). Therefore the two good vertices associated with a U-U edge are both on the opposite bipartition side from its charged endpoint. Since all good vertices appear exactly once, the number of edges charged on the right is g_L/2=i and that charged on the left is g_R/2=j.

All isolated occupied vertices on the left emit three charges apiece, and all their opposite vertices are on the right. Every good vertex on the right and every U-U edge charged on the right receives exactly one. It follows that

    3i=g_R+i=2j+i.

Hence i=j, t=i+j is even, and 16 divides n. This proof applies even when the designated hexagons have additional edges or share vertices, since each colour pair still determines its unique designated face and all six vertices of a designated face are distinct. No cyclicity assumption enters the upper bound.

## 3. Exact cyclic even-order families

For F={0,a,b} the binary reward, state transition and concatenation are exactly as in the earlier splice note. For completeness, with X the indicator of A, a translate x+F with no occupied point contributes one possible right-side vertex, and for each occupied point that is the unique occupant of some translate choose exactly one such private translate. These choices do not conflict. The sum of center bit, empty-translate indicator and private-point indicator over all centers equals total occupancy. This is the reward implemented in [ThreeParity28.lean](../sims/ThreeParity28.lean).

A state is the previous 2b bits in order from oldest (highest bit) to newest, and appending a bit forms the 2b+1 bit patch centered at offset zero. The new state is the last 2b bits. Each word below returns to the stated starting state; concatenating any number of copies of the corresponding zero-slack word adds length and reward exactly. A closed walk labels a cyclic word: by iterating the walk, the memory at each position equals the actual preceding 2b cyclic bits, even when the cycle is short.

| a,b | State | Length | Reward | Word |
|---|---:|---:|---:|---|
| 1,4 | 119 | 16 | 18 | 0110010001110111 |
| 1,4 | 119 | 8 | 8 | 01110111 |
| 1,4 | 119 | 20 | 22 | 01100100010001110111 |
| 1,4 | 119 | 22 | 24 | 0110010010010001110111 |
| 1,4 | 119 | 12 | 13 | 010001110111 |
| 1,4 | 119 | 14 | 15 | 01100001110111 |
| 1,4 | 236 | 16 | 18 | 1000111011101100 |
| 1,4 | 236 | 34 | 38 | 1011011001011011001000111011101100 |
| 3,8 | 37595 | 32 | 36 | 10111001101010011001001011011011 |
| 3,8 | 37595 | 90 | 101 | 101110011010100110010010110110010110110011110110101101001110111001101010011001001011011011 |
| 3,8 | 37595 | 106 | 119 | 1011100110101001100100101101100111101101011010010100110011110110101101001110111001101010011001001011011011 |

The eleven exact trace certificates passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using decide and only propext, Classical.choice, Quot.sound. Independent direct Python verification constructed the actual occupied sets and checked matching uniqueness for all eleven words; [checker](../sims/check_three_parity28.py) also checks spliced words. These certificates do not formalize the incidence argument above.

The length-8 closed walk followed by repetitions of the 16-word gives s=8+18r at n=8+16r; Section 2 excludes the only larger possible integer s. Thus D(n)=9n/8−1 throughout this residue class, including n=8. Multiples of 16 attain equality by repetition. The other words attain floor(9n/8) on the progressions n=20,22,12,14,34 plus nonnegative multiples of 16, and n=90,106 plus nonnegative multiples of 32. The last two together cover n≡10 mod 16 for n≥90. These progressions cover every other even residue for n≥90.

## 4. One-unit rigidity and the remaining odd class

If H=1 the earlier argument shows a=b=0, hence 2c+d+2f=4 and d even. The new charge bound i2≤3c now gives

    3b3+2d+i0 ≤ c+4.

In particular d≤2 (if d=4 then c=f=0, impossible). If b3=2 then c=2, d=f=i0=0, and i2=6. All charges are used exactly once, just as in Section 2. Every nonsaturated isolated occupied vertex has exactly two B1 neighbours and one B3 neighbour (there are no non-B1/non-B3 edges since d=0).

Suppose n=8t+1 and s=9t+1. If b3=2, the defect identity and degree equation give s0=t+3 and e=t−1; the occupied matching has 4t−1 edges. Write i,j for isolated occupied counts on left and right and x,y for B3 counts on left and right. Thus i+j=t+3, x+y=2, i2_L=3y, i2_R=3x. Since b1_L=3j−3x and b1_R=3i−3y, counting each side gives g_L=2t−2j+2x and g_R=2t−2i+2y. As before the number of U-U edges charged on the right is g_L/2=t−j+x. The left emits 3i−2i2_L=3i−6y incidences, all to the right, and hits every good and every right-charged edge exactly once. Therefore

    3i−6y=g_R+(t−j+x)
    5i+j=3t+8y+x
    4i=2t−1+7y.

For y=0 or 2 the right side is odd; for y=1 it is 2t+6. If n≡1 mod 16, t is even, so the right side is 2 modulo 4. All possibilities are impossible. Hence b3≤1 in the remaining odd class. No assertion is made that b3=0 or b3=1 is impossible, or that the remaining primes have been decided. This reduces the admissible defect profiles, not merely the search space by an unproved heuristic.

## 5. Remaining work

The parity obstruction is unconditional for all finite abelian groups and gives an exact cyclic result. Sufficiency is asserted only for cyclic groups. The odd class p≡33 mod 64 from the earlier work remains open; a specialized one-B3 constraint search for p=353 found no witness and was not exhaustive for all profiles/triples. This is not a negative certificate. All results are companion progress rather than another original-solution count.
