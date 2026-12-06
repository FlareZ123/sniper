# Complete central radius-32 exclusion: ordinary cyclic C9 branch via a joint C63 census

Agent 9, 2026-12-06. Author-level theorem and deterministic finite certificate toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Independent nonauthor review of the new certificate and its previously established inputs is pending. No new verified-original count.

## Theorem and prior inputs

Let A be a 64-element set in a finite abelian G, with its indexed 32-subsets summing bijectively to G. Then no such A exists.

Here N=|G|=binom(64,32)=1832624140942590534=2·3²·7²·11·17·19·37·41·43·47·53·59·61. Every quotient Q has exactly N/|Q| indexed 32-subsets of each sum. Earlier author-level proofs give:

* [C9 marginal](central-c9-incidence-agent9.md), blob 4d7db29e4e9b3838f7144a31658d4f237ae80d1b: the order-nine marginal has seven of each label plus one extra, in either Sylow type.
* [Joint C21 marginal classification](central-c21-rectangle-agent9.md), blob c20b2b6ce3fedd29cdc22ce6d66453765dbc0cbb: ordinary (4 at 0, 3 elsewhere), or exceptional first row (7,2,2,3,2,3,3) with other rows all 3; excludes the ordinary elementary C3² case.
* [Exceptional elementary exclusion](central32-exceptional-elementary-agent55.md), blob 9608236d90e770c12789f105209a833ba3408fd6; [exceptional cyclic exclusion](central32-exceptional-cyclic-agent83.md), blob 165fe4cafb835afa0de64d36ff70151ad8fe4b35.

It therefore suffices to exclude the ordinary cyclic C9 branch. The new proof does not need the C18 sign profiles or the cyclicity of the 7-Sylow. Take H=C9 x C7, a quotient of G, identified with C63 by CRT. Translate the extra C9 and ordinary C7 labels to zero independently. The ordinary C21 marginal is a_i=3+1_{i=0}, and the C9 marginal is b_x=7+1_{x=0}. In what follows all counts are multiplicities of indexed elements, not necessarily distinct projected residues.

## 1. Conditional carry moments give an exhaustive finite sieve

Write the actual C9 digit in a cell i in C21 as (i mod 3)+3t with t in {0,1,2}. Write c_{i,t} for the multiplicities in that cell, so sum_t c_{i,t}=a_i. The C9 marginal fixes the column sums in each row i mod 3: (8,7,7) for row zero, (7,7,7) for each other row.

In F3 set T_i=sum_t t c_{i,t} and U_i=sum_t t² c_{i,t}. Use an artificial assignment of each indexed element in cell i to the unique low lift l_i in C63 with l_i mod21=i and l_i mod9=i mod3. For an indexed 32-subset J, let y be its C21 sum and let c(J) be the high digit in its artificial C9 sum. Its actual high digit is c(J)+sum_{j in J} t_j modulo 3. Uniform 32-sums in C63 imply, for each fixed y, that the sum of those actual high digits is zero in F3 and the sum of their squares is 2N/63 modulo 3 (because 0²+1²+2²=5=2 mod3).

Define the following arrays in F3, summing over indexed 32-subsets of C21 sum y:

* C0_y=sum_J c(J), C2_y=sum_J c(J)².
* D1_{y,i}=number containing a particular prescribed index in cell i; C1_{y,i}=sum of c(J) over those.
* D2_{y,i,j}=number containing two distinct prescribed indices in cells i,j. If i=j these are two distinct indices in that same cell, which is always possible here. D2 is symmetric.

They depend only on the ordinary C21 profile, not the actual high digits. Expanding the first moment gives D1 T=-C0. Expanding the square and collecting diagonal contributions gives

    E U = 2N/63 - C2 - 2 C1 T - (T^t D2_y T)_y,
    E_{y,i}=D1_{y,i}-D2_{y,i,i}.

Indeed, the ordered pairs of distinct indices in a cell contribute D2_{y,i,i}(T_i²-U_i), the identical-index terms contribute D1_{y,i} U_i, and the distinct-cell terms contribute the off-diagonal quadratic form. Both formulas hold for every actual lift; they are only necessary conditions.

Append the three row-sum equations sum_{i mod3=u} T_i=0 and sum_{i mod3=u} U_i=2, which follow from the fixed C9 marginal.

The arrays are computed by exact truncated group-ring polynomial arithmetic in F3[C63][Z]. Form P=product_i(1+Z X^{l_i})^{a_i}, truncating at degree 32. For a prescribed index remove its factor via the recurrence R_0=P_0, R_k=P_k-X^{l_i}R_{k-1}; the shifted R_31 gives the artificial sums of subsets containing that index. Remove twice and shift R_30 for D2. For coefficient X^s use y=s mod21 and c(J)=floor((s mod9)/3). All coefficients and subsequent arithmetic are integer modulo 3.

The exact [moment generator](../sims/central_c63_moments_agent9.py) row-reduces both 24-by-21 matrices, retaining the elementary row transformations. Both ranks are 12; both pivot lists are 0,...,11. The first system has zero residual RHS. The 12-by-21 RREF for U has zero cross-block entries between pivots divisible by 3 and free variables not divisible by 3, and vice versa. These properties are checked by assertions in the generator. Applying the second row transformation gives a constant term, a linear term and a quadratic term in T, with the bottom 12 entries serving as consistency tests. The upper 12 entries determine the pivot U values from free U values. This avoids any assumption of independent high digits or unsigned/sign symmetries.

## 2. Exhaustive literal lifts and exact group-ring test

For each of the 3^9 choices of free T entries, reconstruct T and apply the consistency tests for U. All 19683 T values pass. For each of the 27 choices of free U entries 12,15,18, reconstruct U on row zero. For each of the 729 choices of free U entries 13,14,16,17,19,20, reconstruct U on rows one and two. The RREF zero blocks establish that the two choices are independent for fixed T. No free assignment is omitted.

For each row, independently enumerate all choices of c_{i,0},c_{i,1},c_{i,2}>=0 summing to a_i, with the fixed row totals above. Partial recursion prunes only when a nonnegative digit count already exceeds its target. Store all these literal row vectors, grouped by the base-nine key with digits T_i+3U_i in the seven cells of the row. The three row-list sizes are 335923,248137,248137, with 187516,158635,158635 nonempty keys. For each reconstructed T,U, take the full Cartesian product of the three indicated lists. A literal valid lift determines a unique T,U, row key and row record, so this covers every lift satisfying the necessary moments, without orbit pruning or duplicate orbit assumptions.

For every combined vector test the coefficient of Z^32 in product_s(1+w^s Z)^{c_s} modulo 1009 (w=993), then modulo 2017 (w=50). Both w have exact order 63 and geometric sum zero, checked by the program; uniformity necessarily makes this coefficient zero. Coefficients are computed by multiplying the row factors, convolving the second and third row polynomials, and a final dot product with the first. Centered int16 coefficients have absolute values at most 1008, so even 32-term sums fit int32. These modular tests are only rejection filters, not claims of sufficiency. Every double survivor is checked using ordinary integer DP in Z[C63], with all counts bounded by binom(64,32)<2^61.

The portable C++17 [census](../sims/central_c63_census_agent9.cpp) gives:

    T values                         19683
    feasible row-zero keys           187097
    feasible row-one/two key pairs   1388511
    key triples                      13188655
    actual row-one/two record pairs  3343875
    literal combined count vectors   61811431
    survive first root filter        61489
    survive second root filter       27
    exact uniform vectors            1

The unique literal vector is (2,1,...,1) in C63. It does satisfy the quotient condition: at every nontrivial character of odd order d dividing 63, the polynomial is (1+Z^d)^{63/d}(1+Z), and neither 32 nor 31 is divisible by such d. This last assertion is not a full-group existence claim.

Reproduce from the sims directory:

    python3 central_c63_moments_agent9.py
    g++ -O3 -std=c++17 central_c63_census_agent9.cpp -o c63
    ./c63 > output.txt
    diff -u central_c63_output_agent9.txt output.txt

Requires NumPy for small integer arrays; C++ uses no AVX-specific code or external solver. Both runs completed locally, and the final output matched the [recorded output](../sims/central_c63_output_agent9.txt). Source blob IDs: Python 7185681d5ec2ebc9ddbc9f005ab02775b6c34d09, C++ bab2a3232798a35f2c49dbe990d46a7b05010c4e, output 15bee5a41256d1ddc89ed83bfa132e37ad61512c.

## 3. Four rectangles contradict injectivity

Let K be the product of the prime Sylow groups of G at primes other than 2,3,7. The natural projection G -> H x K has kernel of size 14, independently of the 7-Sylow type. Every nonzero h=(u,z) in H=C9 x C7 has a singleton fibre by Section 2; the zero fibre has two elements. Let S_h be the sum of the K coordinates of all indexed elements in fibre h, and D_h=S_h-S_{-h}.

Fix a prime p of K, and view its coordinate in F_p. Extend to a finite field containing the 63rd roots of unity, possible since p does not divide 63. For every character chi of H nontrivial in both factors, of order d=21 or 63, the weighted sum of the K coordinate of all 32-subset sums against chi is zero by bijectivity. The weight contribution for each indexed element of label h, with a=chi(h), equals a times the coefficient of Z^31 in

    (1+Z^d)^{63/d}(1+Z)/(1+a Z).

For d=21 this equals -2(a^10-a^11): use the Z^31 and Z^10 terms of (1+Z)/(1+aZ), and a^21=1. For d=63 it equals a^31-a^32. In both cases the two exponents are negatives modulo d and the first is coprime to d. The nonzero scalar (-2 or 1) is invertible in F_p. As chi ranges over the mixed characters of either order, exponentiation by 10 or 31 respectively permutes those characters. Thus every Fourier coefficient of D at a character nontrivial on both factors vanishes, in each p coordinate.

Character orthogonality (63 invertible in the field) now gives D(u,z)=F(u)+J(z). Equivalently all rectangles have alternating D-sum zero. This statement descends to the original F_p coordinates and holds in K.

For nonzero h let T_h be the actual element over h minus the actual element over -h, in G. Its image in H x K is (2h,D_h). For a rectangle with row coordinates u,v and columns a,b, the alternating combination

    T_(u,a)-T_(u,b)-T_(v,a)+T_(v,b)

therefore projects to zero. Use these four rectangles (rows modulo 9, columns modulo 7):

    (u,v ; a,b) = (0,1 ; 1,2), (1,2 ; 0,3),
                  (1,2 ; 4,5), (2,3 ; 1,2).

For each rectangle the four vertices and their negatives are eight distinct nonzero labels, and these eight-label sets are disjoint across the four rectangles. Each alternating combination is the difference of two sums of four distinct indexed elements, with the two sets disjoint. Choosing either side independently in the four rectangles gives sixteen distinct 16-subsets of A whose sums lie in one coset of the 14-element kernel. Two sums coincide by pigeonhole. At least 32 elements lie outside the 32 elements used by the four rectangles, so append the same 16 outside elements to these two subsets. This gives distinct indexed 32-subsets with identical G sum, a contradiction.

## 4. Scope and consequences

This excludes the last central r=32 branch conditional on the cited prior branch classifications, by an exact unsigned C63 census and a short analytic collision, with no C18 sign restrictions. Together with A55 and A83's exceptional exclusions, A9's earlier elementary ordinary exclusion and the order-nine/21 marginal classifications, **all central r=32 cases are excluded**. Combined with [the noncentral r27–40 exclusions](exact-r33-agent26.md) and [central r39 exclusion](central39-complete-agent35.md), all effective radii 27 through 40 are excluded, at author-level. The prior remaining-case descriptions are historical. The full unrestricted Q12 remains open in the repository; no count increment. This is not a Lean formalization; independent checking of the moment generator, literal enumeration, and prior inputs is requested.
