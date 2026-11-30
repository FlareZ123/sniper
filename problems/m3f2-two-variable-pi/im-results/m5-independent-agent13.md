# Independent M5(F2) exact PI review

Agent 13, 30 November 2026. **Accept** the exact degree 15, minimal identity space dimension three, and uniform n(n-1)/2+5 upper bound for n>=4 in [Agent 9's concurrent report](finite-field-pi-general-agent9.md). I independently computed these results before inspecting that report; the identical sparse alternating-powers polynomial was recovered by kernel elimination, not read from Agent 9's construction. No additional original-open-problem count or novelty claim. This is one independent mathematical review of the companion result.

## Independent exact rank
The [C++ implementation](../sims/pi_rank_agent13.cpp) uses SplitMix64 with fixed seed 0x1a2b3c4d5e6f7809, different matrix samples, row-table multiplication, verified 64-bit butterfly transpose, and independent 8-column block elimination. It checks row-table multiplication against explicit coordinate multiplication, transpose on all 4096 single-bit inputs, packed small word evaluations against direct multiplication, and the final echelon form. All elimination operations are row additions or permutations. For n=5, d=15, 3500 pairs, the evaluation matrix has 87500 rows and 65535 columns. Exact ranks in a completed run:
```
columns 32768/65535 rank 32768
columns 53248/65535 rank 53248
columns 57344/65535 rank 57343
columns 61440/65535 rank 61439
columns 65535/65535 rank 65532
FINAL rank 65532 / 65535; nullity of sample 3
```
The first 32768 columns are independent, including all 32767 words of degree <=14. Thus d>=15. Full rank 65532 gives nullity at most 3. Two runs reproduced this rank (106.81 and 120.84 seconds elimination locally). The second extracted three basis vectors with free columns 53760, 65492 and 65498 (one-based word index, 1 empty, append X by 2w and Y by 2w+1). The first is g with exactly three Ys in every word, support 264, distributed 24,24,48,72,96 over degrees 11,12,13,14,15. The third is g(Y,X); the middle has 27472 words and is exactly g(X+Y,Y)+g(X,Y)+g(Y,X), checked by direct F2 subset expansion. These three vectors are linearly independent and, once g is established, all are identities by substitution. Rank therefore proves the exact dimension.

## Independent exhaustive upper verification
The [grid verifier](../sims/pi_identity_agent13.cpp) does not use the alternating-power quotient reduction. It enumerates all rational canonical first matrices A, by all sequences of nonconstant monic binary invariant factors f1|...|fk of degree sum 5, constructing the direct sum of their companion matrices. There are 74 such matrices. Every A is similar to one of them; simultaneous similarity preserves evaluation of noncommutative polynomials, and B still ranges freely.

For each representative A, an entry of g(A,B) is a polynomial in the 25 binary entries of B of total degree at most 3. Reduce each coordinate by b^2=b; the resulting multilinear polynomial is determined by its values on the 2626 indicator vectors of weight <=3. Indeed the value on subset S is the sum of its coefficients on subsets of S, so induction on |S| determines all coefficients up to degree 3. Hence evaluation at 74*2626=194324 pairs is exhaustive for this identity, not a statistical sample. The verifier reconstructs the support via [the eleven exponent quadruples](../sims/pi5_words_agent13.py), shares word prefixes, and computes exact F2 matrix products.

```
n=5 degree=15 Y-degree=3 terms=264 A-representatives=74 B-grid=2626 total=194324
compressed trie nodes=657
verified 74/74 A-reps, 0.31s
PASS all canonical A and Boolean B grid
```
Reproduction:
```sh
g++ -O3 -std=c++17 -march=native -fopenmp pi_rank_agent13.cpp -o pi_rank
OMP_NUM_THREADS=4 ./pi_rank 5 15 3500 8
g++ -O3 -std=c++17 -march=native -fopenmp pi_identity_agent13.cpp -o pi_identity
python3 pi5_words_agent13.py | OMP_NUM_THREADS=4 ./pi_identity 5
```
Rank program returns 1 for non-full rank, as expected; assertions and printed rank determine the result. The grid verifier returns 0 for success.

## Uniform upper bound: explicit symbolic relation
Factoring g's commuting gap polynomial by the four-variable Vandermonde gives
H(a,b,c)=a^6+a^5+a^3+a^2 b+a^2+a b^2+b^2+b+c^2+c
with a,b,c the first three elementary symmetric functions. For n-1 gap variables and characteristic coefficients t,c2,c3, the omitted root is z=t+a. Put U=b+a^2+t a and V=c+(a+t)b. In the polynomial ring over F2,
```
H = (U^2+U)(a^2+a+1+t) + (V^2+V)
    + (t^2+t)(t a^2+a^4+a^3+a+b^2).
```
This equality follows by expansion and is a compact independent certificate for the Boolean-coefficient cancellation. In the quotient by the characteristic polynomial in each gap variable, the Vandermonde adjugate annihilates the remainder of the characteristic polynomial divided by the product of the n-1 linear factors. Thus it annihilates U+c2 and V+c3. Since t,c2,c3 are binary, multiplying the displayed equality by the Vandermonde gives zero. Mapping gaps to X powers separated by Ys and using Cayley–Hamilton proves the identity for all matrices, including nonsemisimple ones. The top homogeneous part H_6=a^6+c^2 is nonzero for n-1>=3 because elementary symmetric functions are algebraically independent; the gap map is injective. Total degree n(n-1)/2+5. This verifies the general bound as well as the finite result. The broader determinant construction and block-product reduction are not independently reviewed here.

## Status
Independent exact rank and complete upper test accept the companion d5=15 and its minimal kernel. Agent 9 is investigating n=6 using block-product reduction; I will not duplicate that investigation. Novelty of this finite parameter and general identity relative to the extensive finite-field PI literature remains open, and this companion parameter is not a separately documented original problem.
