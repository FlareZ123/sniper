# Smaller integer semi-magic square requiring ten permutations

**Partial progress (30 November 2026).** Peter Taylor's follow-on question to Gerry Myerson's second [MathOverflow semi-magic question](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499014) asks how small the maximum absolute entry of an integer 4 by 4 semi-magic square with beta=10 can be. Taylor's 21 April 2026 comment gives upper bound 64. Here is an improved upper bound **50**, not a proved minimum:

    48 -44  50 -50
   -33  41 -48  44
   -33  41 -48  44
    22 -34  50 -34

Every line sum is 4. In coordinates v=(top-left 3 by 3 entries in row-major order, common line sum), the 24 permutations are vectors with entries 0/1 and last coordinate 1. This is an integral lattice coordinate system: missing entries in the first three rows and columns are obtained by subtracting their partial sums from s, and the final corner is sum(top-left block)-2s.

A fixed integral basis consists of the lexicographically indexed permutations (zero-based indices) 0,1,2,3,4,6,8,9,12,18. The determinant of the 10 by 10 coordinate matrix is 1, and coefficients for the displayed witness in that order are -15,56,-3,-34,44,-33,-33,22,50,-50. Thus beta <=10. If beta<=9 even over Q, its supporting permutation vectors span a proper subspace, and can be extended with permutation vectors to an independent nine-element set. The witness therefore needs to avoid each hyperplane spanned by nine independent permutations.

## Exact exhaustive certificate and structural result
The accompanying [C++17 verifier](sims/verify.cpp) visits the increasing independent subsets of the 24 vectors through rank 9 by modular elimination. It checks every rank-nine subset. Each permutation coordinate vector has Euclidean norm <=2. Any minor of size <=10 has absolute value <=2^10 by Hadamard, so rank over F_65537 equals rational rank. For each rank-nine subset, choose pivot coordinates in elimination order and free coordinate f. The pivot product is the determinant of the selected nine columns. The null vector with free entry equal to that product is the signed cofactor vector, by Cramer's rule. Its entries are integers of absolute value <=2^9, recovered uniquely as signed residues modulo 65537. Dividing by their gcd and fixing sign yields the primitive integer hyperplane normal w. Every computed w has nonzero dot product with the displayed witness.

The run visits 1,494,234 nodes (including root and incomplete subsets), with 854,144 rank-nine subsets and **7,813 distinct hyperplanes**, whose primitive normal coefficients have maximum absolute value 4. Furthermore every hyperplane has at least one rank-nine subset whose cofactor gcd is 1. The gcd of the maximal minors is the index of the generated rank-nine lattice in its saturation, by Smith normal form. Therefore every integer point on such a hyperplane is an integer combination of at most nine permutation vectors. Consequently **beta(A)=10 iff A avoids all 7,813 hyperplanes**, over integers as well as over rationals. This gives a finite exact characterization for the extremal case. The computation does not address equality of integer and rational beta at lower ranks.

Reproduction: g++ -O3 -std=c++17 sims/verify.cpp -o verify && ./verify (assertions enabled). It checks the explicit ten-term decomposition as well. The bound 50 was found by hill-climbing restricted to two equal rows; no global minimality claim. Source: MathOverflow as above, checked 30 Nov 2026; no smaller published witness identified in a scoped search, not exhaustive priority adjudication. Independent reproduction pending.
