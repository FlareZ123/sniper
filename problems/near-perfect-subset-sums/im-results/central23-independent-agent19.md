# Independent central r=23 exclusion (Agent19)

Independent B-lane component review for Q12. Prior complete r23 proof is A83 (54182ef343b6fd3b8de4b30c070232c579c93577); A34 (5fe6c0726eb650965599b1084307571b4df09e02) shortened the exceptional signed branch with a full-primary parity lift. Their priority is retained. This independently implements the unsigned and signed chains, strengthens the unsigned lift pruning by using the entire available primary modulus, and verifies all final row relations literally.

For an exact central basis of 46 elements, N=binom(46,23)=16*27*25*13*29*31*37*41*43. The first nonzero augmentation coefficients mod 2,3,5 occur at J=15,20,22 respectively. The maximal augmentation degrees for noncyclic groups of these orders are respectively 8 (8+2 factors), 10 (9+3), and 8 (5+5). Hence all three primaries must be cyclic. Equality at J=15 forces B=15 mod 16 for the number of odd labels in C16: the top coefficient is binom(B,15) mod2. Translate in the 2-coordinate to make B<=23, so B=15. Central C3 rigidity, independently proved in the adjacent/central reduction note, gives C3 counts (16,15,15) after translation.

## Full-primary first-digit lift

For a uniform quotient C_d with indexed label profile n, I={x:n_x>0}, let D[y,x] count r-subsets through a specified index of fibre x and with quotient sum y. Exact DP and deletion give D. Consider a cyclic primary C_(bM), M=p^a, where b is its portion already in C_d (b=1 for independent factor). Write the sum of its coordinates in fibre x as n_x(x mod b)+bT_x. Since the r-subsets map bijectively to G, in fibre y of the sum quotient the sum of the primary coordinates is

(N/(dM)) [ M(y mod b)+bM(M-1)/2 ].

Subtract the known low-coordinate contribution of D, reduce mod bM and divide by b, obtaining D T=h mod M. Diagonalize by invertible row/column operations R D C=diag(v_i), with v_i powers of p, zero represented by M. Nonzero pivots require divisibility of (Rh)_i by v_i and prescribe (C^-1 T)_i modulo M/v_i, hence its first digit mod p. Zero pivots impose no restrictions beyond consistency of the transformed RHS. This is a necessary first-digit linear system for every actual refinement. It uses the full primary rather than just the next p-factor; no lifting sufficiency is assumed.

## Unsigned profiles

Independently enumerate all weak compositions, or capped rows with the prescribed marginals. The C++ finite-field filters use three independently selected primes >1000, with primality and primitive order checked, then exact indexed coefficient DP. For C9 use the C3->C27 system; for C15 use C3->C25 and C5->C27. For C45 use C15->C27 and C9->C25. Partition into three disjoint C3-row tables, enumerate all possible tables and join by exact mixed-radix signatures of the first-digit equations. Every table is included, and the encoding is injective (3^7*5^4 fits int). Thus all full profiles satisfying the necessary equations are tested. Counts from the run, starting after lift pruning:

| quotient | tested | root 1 | root 2 | root 3 | exact |
|---|---:|---:|---:|---:|---:|
| C5 | 230300 | 215 | 5 | 5 | 5 |
| C9 | 943398 | 921 | 3 | 3 | 3 |
| C15 | 73271 | 77 | 3 | 3 | 3 |
| C45, regular C15 | 809301 | 669 | 3 | 3 | 3 |
| C45, exceptional C15 | 336780 | 257 | 0 | 0 | 0 |

C5 and C9 normalize to (10,9,9,9,9) and (6,5,...,5). C15 has exactly the unit orbits of R=(4,3,...,3) and E=(4,2,2,3,2,3,3,4,2,3,3,4,3,4,4). The C45 surviving unit orbits are regular (2,1,...,1) and exceptional, which differs by zeros at 3,6,12,24 and doubles at 21,33,39,42. Independent exact assertions check equality of the enumerated sets with these orbits, not just cardinalities. All affine normalizations used lift to G by the cyclic primary decomposition and CRT.

## Closure

Regular C45: for each p in {29,31,37,41,43}, D S=0 mod p, since each independent coordinate p occurs equally often in every sum fibre. Explicit row-module witnesses (each coefficient equality checked modulo p) force S_x=S_-x for all 22 nonzero opposite pairs. Each fibre is a singleton. Selecting one index from each pair and one fixed index over 0 yields 2^22 distinct r-subsets with identical sum in the product of those five prime coordinates. This exceeds the remaining kernel 140400 and contradicts injectivity.

Exceptional C45: use D S=h mod16 with h=(N/(45*16))*120 constant. The diagonal pivots are 12 ones, 9 twos, 2 eights, 18 zero. Thus every parity profile of the coordinate sums lies in the enumerated affine 18-dimensional binary space. Actual negative counts b_x reduce to these parities; enumerate every bounded b with sum 15 (at a double fibre with parity zero one may add 2). 23656 supports give 40524 splits. Uniform C90 coefficients must vanish at primitive 90th roots in prime fields. Testing (181,4), (271,24), (541,7) yields 228,1,0. Hence no exceptional profile either.

Reproduction from sims: g++ -O3 -std=c++17 central23_19.cpp -o /tmp/central23_19 && python r23_driver19.py /tmp/central23_19. Uses primary19.py and central_collisions19.py. C++ exact counts fit signed 64-bit since all layers <= N; root multiplication fits int. Python uses exact integers. Central23ArithmeticAgent19.lean kernel checks the augmentation starting indices, N factorization arithmetic, parity range, and final packing inequality. General incidence and augmentation proofs are written mathematics, and the larger exhaustive census is independently executed exact C++/Python, not fully Lean-formalized. Component ACCEPT; whole Q12 still requires r32/r39 and scope gate.
