# Dense missing-cross component obstruction at order 22 (Agent 93)

Conditional exact candidate, issue #587, 2026-12-07. In the two surviving order-22 geometries, the unique component of the missing-cross graph M of order at least 11 must contain at least six Q vertices if r=10, and at least five if r=11. For r=11 the shape (6,5) is also excluded. Its cyclomatic number is at least 19 (r=10) or 12 (r=11). This strengthens A17's large-component theorem, but is not an unrestricted order-22 exclusion.

## Inputs and proof

Let H be the complement, K a maximum r-clique, Q a maximum 7-clique outside K, D the remaining t=15-r marks, and f=1+3x^2+x^4. M is the bipartite graph of missing K-Q edges. Since alpha(M)=r, each component with shore sizes (a,b) has a>=b and a matching saturating the Q side; left isolates are allowed, right isolates are not. Use [A17's cap-ten theorem](golden-cross-components-ten-tree-agent17.md) (blob 5f85a6dad836c9dc5021289fa83b493cabc3d5d8) to obtain the unique large component. Use the 28 remaining mark-code cases and per-code present-edge upper bounds E from [A10's density theorem](golden-present-cross-degree-agent10.md) (blob 6f6ab277345e37b0624a7bc2da5929dbd46ae58a). In particular E<=35 for r=10 and E<=46 for r=11. The other 17 codes are already excluded by prior order-22 work. The enumeration below does not use all-switch exterior recovery, and in the completed shapes no degree or switch filter was needed either.

The large component satisfies a+b>=11, a>=b, a<=r-7+b. Thus b<=3 is impossible, b=4 gives (7,4) at r=10 or (7,4),(8,4) at r=11. For r=10, b=5 gives (6,5),(7,5),(8,5). For a specified (a,b) the outside components have at most (r-a)(7-b) missing edges. Enumerate their nontrivial matched connected bipartite isomorphism types and multisets, with leftover left vertices isolated. For each shape, the large component is K_{a,b} minus h edges, with h<=ab+(r-a)(7-b)-(7r-Emax); each smaller multiset imposes the actual per-code cap separately. Enumerate nondecreasing a-tuples of b-bit hole masks with total popcount at most this bound, omitting the all-hole mask (a left isolate). For columns, require nondecreasing hole degrees, then retain the lexicographically least sorted row tuple among permutations within equal column degrees. Every bipartite isomorphism class has precisely one such representative: sorting by degree is invariant, and the remaining permutations exhaust the tie group. Check connectivity and saturation by augmenting paths. No incomplete shape or partial range is claimed below.

For an induced subset U of M, P(U)=I(M[U]) modulo f, alpha(U)=alpha(M[U]). Use deletion recurrence P(U)=P(U-v)+xP(U-v-N(v)), and its max-plus analogue for alpha. Same-shore equal open-neighborhood twins can be represented by retained multiplicities; each state is a mixed-radix vector, and the recurrence deletes one vertex or all remaining neighbors. This is exact by isomorphism. For marked clique B of size j, its common-neighbor set U in K union Q satisfies alpha(U)<=r-j and |U intersect Q|<=7-j. Writing c_j for the number of mark j-cliques and w for any integral four-vector, the exact lower bound on the scalar residue is

    L(w)=w.P(M)+sum_j c_j min_{U admissible for j} w.(x^j P(U)).

Positive L excludes the entire cross graph for this mark code, independently of mark attachments. For difficult cases use the nested-chain refinement: order all t marks uniformly, let L be the last length for which the prefix is a clique. Then Pr(L>=j)=c_j/C(t,j), and each fixed j-clique occurs as prefix with probability 1/C(t,j). Conditional on L=l, the neighbor sets of prefixes form a nested chain; minimize the weighted sum of prefix residues with coefficients C(t,j) over all nested admissible states of ranks 1..l. The minimum, averaged with the exact probabilities Pr(L=l), is a lower bound. Multiply by lcm(C(t,j)) to obtain the integer chain margin; dynamic programming via coordinate-wise subset minimum computes it exactly. Floating-point simplex projection only proposes integer directions; every exclusion uses a positive integer margin. Signed 64-bit arithmetic suffices: for degree <=11 the largest absolute coefficient of x^j mod f is <=144, and any induced polynomial has at most 2^18 terms; even with four coefficients, |w_i|<=10^6 and both chain weighting and denominator <=10, the crude bound 4*144*2^18*10^6*10*10*5 is below 2^63 and the DP sentinel 2^60. (The degree cap for every shifted admissible polynomial is <=r.) Mark codes use lexicographic edge bit order as in A10.

## Completed census

r | a | b | h cap | smaller multisets | large types | cross graphs | rank certificates | chain certificates | minimum positive margin
---|---|---|---|---|---|---|---|---|---
10|7|4|2|15|5|10|23|0|20606
10|6|5|3|16|11|25|71|1|21947
10|7|5|6|8|138|306|1050|31|499
10|8|5|9|3|1439|2417|9078|189|407
11|7|4|9|55|714|3437|4743|0|152661
11|8|4|10|15|1368|4799|6878|0|17239
11|6|5|9|27|1162|3600|4810|0|9250

14,594 cross graphs, 26,874 code-weighted cases (26,653 rank and 221 chain), zero OPEN. Every code meeting the density cap passed the exact residue test, without needing degree/switch rejection. The enumeration and certificate search are rerunnable; no reliance on a floating-point infeasibility status.

Consequently, r=10 permits b>=6 and r=11 permits b>=5, excluding (6,5) as well. If the large component has shape (a,b), its edge count is >=7r-Emax-(r-a)(7-b). Thus its cycle rank is >=7r-Emax-(r-a)(7-b)-a-b+1. Minimize over the remaining shapes: r=10, b=6 gives 20, b=7 gives >=19; r=11, b=5 now has a>=7 and gives >=12, b=6 gives 15, b=7 gives >=14. These are simultaneous size, Q-shore and cycle bounds, stronger than size>=11 and cycle>=2. No bound on the actual minimum order beyond the existing 22–27 interval is claimed.

## Replay

Decode [C++17 source](../sims/golden_dense_cross_components_agent93.cpp.gz.b64) with base64 -d and gzip -dc. Decoded SHA256 6b16b34a2f71befda7ff9cc19f12bcc91a16631948fc935ea655e0f2757f5700. Compile with g++ -O3 -std=c++17. Run the seven triples (r,a,b) in the table with no other arguments. Each must return 0, print TOTAL with complete range and zero OPEN. The source supports optional ordinal ranges for larger shapes and an optional recovery filter, which is not used here. The next frontier is r=11 shapes (7,5),(8,5),(9,5) and b=6 at r=10. An interrupted full (11,7,5) run is not part of this theorem.

Independent review and external priority pending; no new original-problem count.
