# Extended small-slice theorem: deficiency five and fourteen skeleton words

This extends [active-deficiency-agent116.md](active-deficiency-agent116.md). All definitions and the reduction to small two-class slices are unchanged. In a distinct-word ternary all-pair skeleton with S words, m active coordinates and k=S-m-2, the strict wall S+c >= 2^d+1 holds for **k <= 5**, and consequently for **S <= 14 in arbitrary ambient dimension**.

## Exact certificate
For the binary subcube partition at a distinguished word, the associated minimally unsatisfiable hitting clause-set has deficiency k+1. The minimum-variable-degree bounds for deficiencies 1,...,6 are 2,4,5,6,8,8 (Kullmann–Zhao, arXiv:1408.0629, Theorems 8.3 and 14.4). Thus the two classes other than the distinguished word's class have combined size at most eight. If one class is singleton, use the line factorization from the preceding proof. Otherwise their projected union V has r in {4,5,6,7,8} words, and p active coordinates with p <= r-2 and r*2^p <= 2*3^p. The earlier certificate treated r<=6. The new cases are (p,r)=(4,7),(5,7),(4,8),(5,8),(6,8).

The accompanying C++ program enumerates these cases exactly. First normalize a word to zero. The first unresolved point has all coordinates 1; its unique second covering word is a 0/2 word with h>=1 twos. Place these h twos in the first h coordinates, weighting by binomial(p,h). Recursively take the least unresolved point and branch on its covering words disjoint from the set of already twice-covered points. This is exhaustive without multiplicity: the next word is forced in any completion, and its addition toggles the once-covered set. Stop when exactly r words have been used and the once-covered set is empty. Exclude inactive coordinates. For each binary split with class sizes a,b>=2 (a<=b), let P denote points covered by one word of each class, F the points covered by two words of one class. Allowed third types Z are exactly the boxes avoiding F. The pairwise trifference condition computes the same set: for every same-class word pair u,v, z must have a coordinate containing the third color distinct from u_i,v_i. Solve the exact cover of P by allowed boxes, with each point outside P covered either zero or twice. In every case every allowed type meets P; each feasible solution is unique, uses all of Z, and each type has a private point of P. These are precisely the hypotheses needed in the preceding factorization proof.

Active normalized skeleton counts (weighted over the possible h-subsets) and labelled binary split totals:

| p | r | skeletons | splits |
|---:|---:|---:|---:|
|4|7|224|12544|
|5|7|5040|282240|
|4|8|192|29568|
|5|8|5760|887040|
|6|8|95040|14636160|

Total 15,847,552 additional slices; 15,859,916 including the earlier cases. No zero-P type, multiple completion, unused allowed type or missing private point occurs. Infeasible splits are excluded rather than used as factors.

## Margin and conclusion
For every feasible core K in dimension p+1 and deficiency at most five, the program computes the exact E3 margin (normalized by 3*2^(p+1)), using the pairwise Hamming formula for L and direct counting of the three-free-coordinate slices with six active occurrences. Across both certificates the lower bounds for E3 at deficiencies 0,1,2,3,4,5 are respectively 1,1,1,15/16,13/16,21/32. The program also computes the stronger margin E4, using the previously established +8N9 matching correction; E4 is not needed for this theorem.

Induct on active dimension using the small-slice factorization. The resulting skeleton is a pointed gluing of seeds of active dimension at most seven; their deficiencies add to k. The normalized E3 margin under pointed gluing is at least the sum of the margins minus one, and padding preserves it. With total deficiency <=5 there can be at most one seed of deficiency >=3. Thus E3 >=21/32, so c >=2^d-S+1. For S<=14, either m<=6 (the prior exhaustive dimension-six bound, whose largest skeleton has 12 words), or m>=7, whence k<=5.

This is a new bounded-family result for the skeleton construction wall, not the general double-cover conjecture. The independent priority and correctness review remains outstanding.

## Replay
Compile with `g++ -std=c++17 -O3 -march=native ternary_core_fast116.cpp -o ternary_core_fast116`.
Run `./ternary_core_fast116 p r 5` for the five pairs above, or supply an additional h argument to run one symmetry class. The program prints counts and minimum integer margin numerators; check that the four failure counters are all zero, and compare the minima divided by the printed denominator. For the six-dimensional case the individual h weights reproduce 30240,30240,20160,10080,3600,720 skeletons. All arithmetic is integer exact.
