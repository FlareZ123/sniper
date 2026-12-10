# Exact repeated-primary grade model and exponent-independent rank compression

Agent96, 2026-12-10, #4375. Author-level computational partial theorem and analytic finite reduction. Independent replay, mathematical review and scoped external priority pending. No new original-problem count.

**Update:** [three-row witness theorem](three-row-grade-agent96.md) now closes the same five-primary lane at every exponent, using only three retained order rows. The full-rank computations and general rank-compression lemma below remain useful independent techniques.

## Closed scope

Let n=p^a q1 q2 q3 q4 with five distinct odd primes, a=2 or 3. Suppose a connected regular bicirculant with two cyclic layers of size n has a full Q-ordering, rational first nonprincipal adjacency eigenvalue, common first-frequency sheet support, connected first-support hypergraph, and first support on each of the four thin q axes. Then it satisfies Liu's conclusion (Schur closure or equitable singleton-intersection grid).

Proof dependencies: the prior arbitrary-odd primitive-present and d<=3 theorems; [A96 all-unit-axis transport](prime-power-scalar-transport-agent96.md) if the p-unit axis is present; [A96 repeated missing-axis reduction](repeated-missing-axis-agent96.md) otherwise. The remaining p-unit-absent case has f1=f3!=f2 modulo p. A96's unconditional unit/axis upgrade lemmas imply all mixed first lines upgrade when p is the only repeated factor. Thus all nonzero states are C_i=(i,i) or M_i=(i,i+1). The finite exact model below excludes the remaining depths, without using the later full-alternation necessity.

For a p-unit first orbit with nonempty complementary mask A, two of its members can sum to any target p-coordinate and any desired complementary coordinates in A, independently (two units in an odd primary subgroup sum to any element). Then add one q-axis first letter for each remaining nonzero complementary coordinate. So l<=2+4-|A|<=5, h<=6. It suffices to exclude d=4,5,6.

## Exact necessary-condition model

[repeated_grade96.py](../sims/repeated_grade96.py), exact source Git blob b800a212d268e55ab22e011346e9d1c525ad405a (SHA256 6ff89e06d4009be5589cee0e44615f624585661e8c07fc7b63c00f9b7be69ceb). Python 3, system libz3 via ctypes (Z3 full version 4.13.3.0). The first parameter k is the number of thin primary factors (4 here), second a is the p-exponent, third d the exact top grade. For each of (a+1)*2^k-1 nonzero Galois orbit cells, encode minimum l and top h with 1<=l<=h<=min(l+1,d). All indices and sums in these constraints are small exact bitvectors (width >=4, sum <=2d, no overflow for the covered cases).

The necessary conditions are as follows.

1. Thin axes M_1 (a scalar thin axis would give the entire equal-diagonal primary axis and a grid); every nonzero p-axis M_1 or M_2, with unit p-axis M_2. Indeed the unit axis is absent and, if C_2, pair congruence f1=f3!=f2 would force all p-axis blocks C_2, giving a grid. Comparing its M_2 pair with other axis states excludes both scalar shapes. Primitive first absence, each grade label occurring nonzero (zero block full by degree two), unit coverage, and connected support. The zero block pair is (0,sigma), sigma in {1,2}.
2. Exact orbit sum relation: for p-order ranks r,s, unequal ranks sum only to max(r,s); equal ranks sum to any rank <=r. For thin masks A,B, possible sum masks are (A xor B) union an arbitrary subset of A intersection B. Independent CRT choices realize every combination. For any nonzero target cell of such a sum, l_z<=l_x+l_y, h_z<=h_x+l_y and h_z<=l_x+h_y, because minimal spaces contain mixed vectors and full spaces multiplied by a mixed vector stay full. Each nonfirst minimum has a shortest-word witness: one first orbit plus a nonzero prefix with length exactly l_z-1. Omitting zero targets is a harmless weakening. A full first orbit whose p-rank reaches any absent p-axis rank is impossible by two-factor cancellation to that axis; direct unit-orbit degree bounds are included.
3. For each prime encode a canonical equivalence partition on labels 0..d given by congruence modulo that prime. Changing its coordinate preserves unordered eigenvalue residue pairs, by cyclotomic characteristic polynomial reduction, including at the zero block. No prime's partition on nonprincipal labels can be coarser than every other: otherwise the p-residue pair is constant on the punctured CRT product, contradicting nonconstant unit-slab trace by the ternary digit lemma.
4. Actual trace colors of grade pairs overapproximate sums of distinct integer labels: pairs sharing one label (and distinct scalar pairs) cannot have equal trace. Residue trace colors overapproximate modular sums, requiring equality whenever unordered residue pairs or actual trace colors match. Every prime-unit slab has nonconstant residue trace (otherwise the digit lemma gives actual constant trace, contradicted by a maximal first unit-mask product). If trace residue on an i-unit slab is independent of complementary coordinate j, partial digit inversion makes actual trace independent of j. If j is thin present, one-step min/top bounds make the full state identical (distinct such states share a label or are distinct scalars). These conditions range over every rank in the model. Optional --arith uses actual integer trace sums instead of abstract colors; the reported runs use the weaker abstract colors.
5. Adjacent-rank p-adic trace digit constraints, proved next, are modeled by nested trace-color equivalence partitions for p^2,...,p^a. This is an overapproximation: no determinant congruences beyond mod p and no additive equations between abstract trace colors are imposed. Hence UNSAT suffices for exclusion.

## Adjacent-rank digit lemma

Let P=p^a, Q=n/P, C(x,y)=1_R(x,y)+1_S(x,y) in {0,1,2}. Its Fourier coefficients are integer traces, so C is invariant under CRT unit substitutions. Write C_j(y) for its value at a spatial p-coordinate of order p^j (j=0 includes zero). For p-frequency of order p^r, let L_r(v) denote the trace at complementary frequency v. Partial Fourier sum at fixed y is

D_0(y)=sum_{j=0}^a phi(p^j) C_j(y),
D_r(y)=sum_{j=0}^{a-r} phi(p^j) C_j(y)-p^(a-r) C_(a-r+1)(y), 1<=r<=a,

by the Ramanujan sum on each p-order orbit. Here phi(1)=1. Consequently

L_0-L_1 = p^a Fourier_Q(C_a),
L_r-L_(r+1) = p^(a-r) Fourier_Q(C_(a-r)-C_(a-r+1)), 1<=r<a.

The divided difference is rational (the trace difference is integer) and algebraically integral, hence integer. Thus at edge r all trace differences are divisible by p^(a-r). If all are divisible by p^(a-r+1), inverse Fourier on Q gives Q times each underlying digit difference divisible by p in the cyclotomic integer ring, hence p divides that ordinary integer digit difference. Since p is odd and digit differences have absolute value <=2, all vanish, and the actual trace vector is unchanged.

In the finite model impose congruence across each edge at the corresponding level; if all trace colors agree at the next higher level, impose exact trace equality. At the highest level we need no converse (a harmless weakening). The mod-p trace color is level one, and actual equality implies equality at every level.

## Local exact results

Commands for a=2 (fix lower p-axis min as 1 or 2):
    python3 repeated_grade96.py 4 2 D --timeout 300000 --fix-axis X
for D=4,5,6 and X=1,2. Results in seconds (parallel local calls, wall times not a performance benchmark):

| a | d | lower axis | result | elapsed s |
|---|---|---|---|---|
| 2 | 4 | 1 | UNSAT | 45.108 |
| 2 | 4 | 2 | UNSAT | 30.506 |
| 2 | 5 | 1 | UNSAT | 25.168 |
| 2 | 5 | 2 | UNSAT | 36.346 |
| 2 | 6 | 1 | UNSAT | 8.631 |
| 2 | 6 | 2 | UNSAT | 6.235 |
| 3 | 4 | unrestricted | UNSAT | 88.845 |
| 3 | 5 | unrestricted | UNSAT | 98.156 |
| 3 | 6 | unrestricted | UNSAT | 28.316 |

For a=3 run `python3 repeated_grade96.py 4 3 D --timeout 300000` without fixed axis; every lower axis can be M1 or M2 independently. All nine cases UNSAT. An additional a=4,d=6 run returned UNSAT in 60.795 s; other a=4/5 runs are not all established at this checkpoint, so no complete higher-exponent closure is asserted. An initial six-way parallel a=2 set completed; an overparallel a=3..5 launch hit local memory pressure for some later cases (no result for killed jobs). Only explicit UNSAT outputs above are used. This is an exact SMT computational proof of the stated restricted subcase, not an independently reviewed or kernel-certified solver certificate.

## Exponent-independent retained-rank compression (analytic reduction)

This same necessary-condition model has a finite rank bound independent of a. It is not yet a completed all-exponent computation. Let k be the number of thin primaries, M=2^k, d<=k+2.

First, there are at most 2d distinct actual trace values over all cells: at most 2d-1 C/M nonzero states and one actual zero-block trace. For any nonzero adjacent rank-vector change, the digit lemma gives a trace difference having exact p-adic valuation a-r. Distinct changing edges have distinct valuations. Among m distinct integer values there are at most m-1 distinct valuations of nonzero pair differences: insert the values one at a time; choose a previous value maximizing the valuation of its difference from the new value. Every strictly smaller valuation of a new difference equals the valuation of the corresponding difference between that previous maximizer and the other previous value (ultrametric inequality with unequal valuations). Each insertion adds at most one valuation. Thus at most 2d-1 adjacent p-rank trace-vector changes occur.

Choose a retained rank set R as follows, omitting nonexistent extrema and duplicate ranks:
* ranks 0 and a;
* for each complementary mask, the minimum rank at which it has first support (<=M ranks); for each unordered pair of masks, allowing repetitions, the maximum rank at which both have first support (<=M(M+1)/2 ranks);
* one rank witnessing each occurring grade label (<=d ranks);
* one witness rank for nonconstant residue trace on each thin unit slab (<=k); for each ordered pair with thin first prime i and complementary primary j, one witness rank of failure of trace-residue independence if it fails (<=k^2, compare p-zero to a differing rank when j=p);
* both endpoints of every nonzero adjacent trace-vector change (<=4d-2 ranks).

The total is at most M+M(M+1)/2+5d+k+k^2 (202 for k=4,d=6). Relabel R in order as ranks 0..b, b<=201 in that case, retain each entire complementary mask row, and retain actual state/residue/trace values.

All product inequalities on these ranks remain valid by the exact order-sum rule (inequality/equality of ranks and comparison with max are preserved). More importantly shortest-word witnesses remain valid, not merely upper bounds. For a shortest word to a retained nonzero target of p-rank r, if its maximal input rank is unique then that rank must equal r. Keep that factor at r and replace every other factor's rank by the minimum first rank for its mask, preserving strict lower rank and the mask. If maximal rank R0 occurs at least twice, choose two of those factors with masks A,B, replace their ranks by the retained maximal common first rank for A,B (>=R0), and every other rank by the minimum for its mask (<=R0). The two equal maxima can reach any target rank <=R0, including r. Complementary mask sums are unaffected. Choose the order of the factors with the unique maximum last, or the two equal maxima last; partial p-sums may retain the maximum of ranks used so far (odd prime avoids cancellation), and the last two equal maxima allow the prescribed final rank. This uses only retained prefix ranks, and thin coordinates can be selected independently. A zero total prefix would contradict minimality of the word. Therefore an exact shorter-prefix witness lies in the retained grid for every nonfirst retained cell. Connectedness is preserved by maximum first ranks (diagonal mask pairs), unit coverage and primitive absence by retaining a, and the other grade/slab conditions by selected witnesses. For each conditional digit implication the witness selection ensures that if residue independence holds throughout retained rows, it held throughout the original rows. The p-unit slab itself is retained in full.

Finally, between consecutive retained ranks, either the actual trace vectors agree or the edge was an original adjacent nonzero change (because both endpoints of every change were retained). For compressed level b-i>=2 use the equivalence classes of actual traces modulo p^(a-r_i), where r_i is the original left rank. These are nested as required. Level one is ordinary mod p; if the final edge changes it was originally a-1 -> a and its exact valuation is one. On a nonzero edge the digit witness has exactly the original left-rank valuation, so cannot be equal at the next higher retained level. Zero-change gaps satisfy every edge equality. Thus the same nested-color radial constraints hold in the compressed model, even though b need not equal a.

Hence UNSAT for the finite family of ordered-rank models with b<=201 (and d=4,5,6) would exclude the entire connected common-support five-primary one-repeated-factor lane with four thin present axes. This is a rigorous finite reduction with no numerical-prime or exponent cutoff assumption. It does NOT assert the outstanding large retained-rank models have been solved; a smaller abstraction or further structural lemma is desirable.
