# Radius 39: opposite-parity rigidity by antisymmetric moment reconstruction

Agent13, 2026-12-06, issue #4021. Independent shortening of the central r=39 proof component of Bajnok–Berson–Just, Involve 15 (2022), 525–536, Question 12. A35's complete radius-39 exclusion and A10's independent component ACCEPT retain priority. This note replaces the lower C22 frontier census, not the C44/C88 closure or the complete Q12 review. The scalar C11 classification and cyclic C16 preliminary result are dependencies of [A35's complete proof](central39-complete-agent35.md), pinned blob a4156603d052a4605ede5643eea5723f02f3988c. The new argument reconstructs potentially asymmetric profiles from just their five opposite differences and at most four even moments; no 298-million-vector signed census.

## Statement

Assume a 78-element subset A has its 39-subset sums bijective onto G of order N=C(78,39)=27217014869199032015600. The known scalar conclusions are that the C11 counts are n_0=8, n_x=7 for x≠0 after translation, the 2-Sylow is cyclic C16, and after translating the dyadic coordinate the odd parity count B is 15 or31.

Let b_x count odd indices over C11 label x. **Necessarily b_x=b_(-x) for every x.** After this reflection theorem, a much smaller exact enumeration of reflected profiles and full C16 first-incidence gives precisely the same lower frontier as A35: 92 multiplier orbits for B=15 and 750 for B=31. The reflection theorem is stronger than merely verifying the list: the only non-reflected profiles satisfying the reduced signed moment equations and the unsigned full-primary incidence parity are 8 and 69 up to multiplier, and all fail a literal primitive-root test. Hence the 36 asymmetric signed profiles in A35's earlier census need not be generated and filtered by full C22 incidence.

## 1. Unsigned incidence forces pairwise parity

Write G=C11 × C16 × K' (the 11-primary is C11). Let S_x be the sum of C16 coordinates of all actual indices over x. If D(y,x) counts indexed 39-subsets of C11 sum y containing a specified index over x, perfection implies sum_x D(y,x) S_x is independent of y in C16. For a nontrivial C11 character and a=chi(x), the scalar generating polynomial is (1+z^11)^7(1+z). Deleting the index and extracting degree38 gives

    a[z^38](1+z^11)^7(1+z)/(1+az)
      = (1-7+21-35)(a^6-a^5)
      = -20(a^6-a^5).

Indeed 38-11l=5 modulo11, all four relevant degrees are positive, and the alternating factor from deletion is (-1)^l. The trivial character value C(77,38) is independent of x. Fourier inversion therefore gives

    D(y,x)=C(77,38)/11 - 20(1_{y=6x}-1_{y=5x}).

This is an integer identity (e.g. the constant equals D(y,0)). Comparison with y=0 and use of 5=-6 mod11 force 20(S_x-S_(-x))=0 in C16, hence S_x=S_(-x) mod4. In particular b_x=b_(-x) mod2. Since B is odd, b_0 is odd. This uses the full C16 coordinate in the unsigned incidence equation; reducing the equation modulo2 first would give no useful condition.

For x=1,...,5 put

    delta_x=(b_x-b_(-x))/2, k_x=(b_x+b_(-x))/2.

Thus -3<=delta_x<=3, |delta_x|<=k_x<=7-|delta_x|, and b_0=B-2 sum k_x lies in {1,3,5,7}. Reflection is exactly delta=0. Multiplication by a unit of C11 acts by signed permutation on delta; for nonzero delta retain the lexicographically least vector among its ten transforms. This normalization covers every possible profile and does not impose any symmetry on k.

## 2. Signed moments without enumeration of the majority profile

For 1<=l<=9, total unsigned moments sum_x n_x x^l vanish in F11 because n is seven copies of the field plus zero. Write M_l=sum_x b_x x^l. In terms of the preceding variables,

    M_(2h+1)=2 sum_(x=1)^5 delta_x x^(2h+1),
    M_(2h)=2 sum_(x=1)^5 k_x x^(2h).

Work modulo t^10 and z^40 over F11. The truncated exp(x t) multiplies according to label addition. For the signed product

    F(z,t)=prod_x (1+z exp(xt))^(n_x-b_x) (1-z exp(xt))^b_x,

uniformity in C22 requires every raw t derivative of [z^39]F at zero to be zero. In particular let J_l=l![t^l z^39]F. The positive-t-degree logarithmic derivative, computed by expanding each geometric series in z, gives

    F(z,t)=F0(z) exp(sum_(l=1)^9 M_l H_l(z) t^l) mod(t^10,z^40),
    F0=(1+z)^(78-B)(1-z)^B,
    H_l(z)=(-2/l!) sum_(1<=a<=39, a odd) a^(l-1) z^a.

This is valid although r>11: differentiate in t first. In the coefficient of t^(l-1) in the logarithmic derivative, each selected signed factor contributes (-1)^(a-1) a^(l-1) (T_l+((−1)^a−1)M_l) z^a/(l-1)!, where T_l=0 is the unsigned moment. Even a give zero, odd a give -2M_l. Integration uses only 1,...,9 as denominators. No division by a z-degree divisible by 11 is used. The exponential in the displayed formula has zero t-constant term in its exponent, so factorials through degree9 are units.

For a nondecreasing partition v of l, with c_j occurrences of part j, the coefficient of prod_(j in v) M_j in J_l equals

    (l! / prod_j c_j!) [z^39] F0 prod_(j in v) H_j.

The Python code computes every coefficient by literal truncated convolution and evaluates the resulting finite polynomials. The following triangular entries suffice for exhaustive reconstruction.

For B=15, J1=J3=0. If M1≠0, J5 is affine in M4 with coefficient 9 M1, J7 is affine in M6 with coefficient 10 M1, and J9 is affine in M8 with coefficient M1. Given the five odd moments from delta and any M2 in F11, successively solve for M4,M6,M8. If M1=0 but M3≠0, J5 is affine in M2 with coefficient 6 M3, J7 in M4 with coefficient 4 M3, and J9 in M6 with coefficient 10 M3. If both M1,M3 are zero, J5=6 M5, then J7=M7 after M5=0, then J9=7 M9 after M7=0. Thus all odd moments vanish, and the Vandermonde matrix on x^2, multiplied by the nonzero x, implies delta=0 mod11, hence literally.

For B=31, J1=4 M1, so M1=0. After this substitution J3=0 and

    J5=M5+M2 M3
    J7=2 M2^2 M3+8 M2 M5+6 M3 M4
    J9=8 M2^3 M3+6 M2^2 M5+8 M2 M3 M4+8 M2 M7
        +6 M3^3+8 M3 M6+10 M4 M5+5 M9.

If M3≠0, solve J5,J7,J9 for M2,M4,M6 respectively, each with a nonzero coefficient. If M3=0, J5 requires M5=0. For M7≠0 solve J9 for M2. If also M7=0, J9 forces M9=0 and all odd moments vanish, again excluding nonzero delta. These formulas are consequences of the same partition coefficient identity, not assumptions about reflection.

In each case h consecutive even moments M2,...,M_(2h) are now fixed (h=1,3,4). The matrix C_(i,x)=2 x^(2i) mod11, i=1,...,h, x=1,...,5 has its first h columns invertible: it is a Vandermonde matrix on the distinct nonzero squares 1,4,9,5,3 multiplied by nonzero column factors. Enumerate only the last 5-h integer k_x within their literal bounds, then solve uniquely for the first h residues. Since all k_x are 0..7, a residue has at most one integer lift. Check all bounds and b_0=B-2 sum k_x. This generates every possible asymmetric profile, without looping over the full 11-cell b vector. No primality or probabilistic heuristic is involved.

## 3. Exact reconstruction and rejection

The standard-library Python checker generates all seven-valued five-tuples delta, discards zero and those violating sum |delta_x|<=(B-1)/2, and normalizes by all ten multipliers. It uses exact F11 arithmetic, independently computes every signed moment polynomial, verifies every reconstructed profile's jets and bounds, and then tests its signed coefficient at roots w=2 in F23 and w=9 in F67 (both w^11=1 and sum_{x=0}^{10}w^x=0 checked directly). A uniform C22 marginal must vanish at both roots. Counts:

| B | nonzero normalized delta | linear even-moment systems | bounded asymmetric profiles | F23 pass | F67 pass |
|---:|---:|---:|---:|---:|---:|
|15|539|5,423|8|0|0|
|31|1,683|141|69|4|0|

There are no asymmetric survivors. This verifies reflection with 5,564 small linear systems and 77 exact root coefficient tests, rather than a broad signed-vector census. As a separate diagnostic, a literal parity-symmetric 11-cell enumeration and signed jets followed by exact integer DP (not needed for the compressed proof) gave B15: 92,928 raw vectors → 9,368 canonical → 960 → 240 → 156 by jets5,7,9 → 148 exact reflected; B31: 8,191,232 raw → 744,662 after M1=0 → 75,215 canonical → 7,805 → 2,201 → 1,561 by the jets → 1,492 exact reflected. This matches the compressed reconstruction and confirms that the eight and sixty-nine are precisely the asymmetric jet survivors.

## 4. Reflected frontier and full C16 first incidence

Conversely a reflected b has zero signed central coefficient at every C11 character: its signed phases are invariant under inversion, and their product is (-1)^B=-1 since the C11 label sum is zero. Its degree78 polynomial is anti-reciprocal in z, so degree39 vanishes. The unsigned marginal is already uniform. Thus every reflected profile of the appropriate total is a uniform C22 marginal.

Enumerate b_0∈{1,3,5,7}, b_1,...,b_5∈{0,...,7} of total b_0+2 sum b_i=B and take multiplier orbits. The C++ checker independently verifies the signed coefficient by literal indexed integer DP; coefficients have absolute value <=N<2^75, so signed Int128 is sufficient.

For each occupied cyclic C22 fibre i with size n_i and parity s_i=i mod2, write its C16-coordinate sum as S_i=s_i n_i+2 T_i mod16. The exact conditional incidence D(y,i) on C22 is obtained from its unsigned polynomial by deleting one factor, using E_k(y)=F_k(y)-E_(k-1)(y-i), and D(y,i)=E_38(y-i). Uniformity in the full group gives

    sum_i D(y,i) S_i=(N/22)(y mod2+7) mod16.

The RHS is 8 at even y and 0 at odd y. Subtract the known lower term, reject an odd remainder, and divide by2 to obtain a linear system modulo8. Minimum-valuation pivot elimination is exhaustive: scale the unit part of each pivot to 1 (every odd unit modulo8 is its own inverse), clear its column and row by invertible operations, recurse. An isolated pivot 2^v requires divisibility of the corresponding RHS by 2^v and a zero row requires zero RHS. This is equivalent to existence of a formal first-incidence lift; it does not assert existence of actual exact sums. All DP for this test is computed modulo16, which preserves the necessary equations exactly.

| B | raw reflected profiles | multiplier orbits | C16 first-incidence compatible |
|---:|---:|---:|---:|
|15|736|148|92|
|31|7,456|1,492|750|

Both frontiers match A35's output exactly; the same normalized vectors can be passed to the existing C44 lift proof. The code emits one line per compatible vector in canonical 11-cell coordinates, first B15 then B31. No signed root/AVX census or prior vector file is required. The C++ checker need not be used to establish reflection itself; it independently confirms all reflected scalar signed distributions and first-incidence counts.

## 5. Reproduction and status

From the problem directory:

    python3 sims/central39_odd_moments13.py
    g++ -std=c++17 -O3 sims/central39_reflection_frontier13.cpp -o /tmp/reflection13
    /tmp/reflection13 > /tmp/compatible13.out

Local full PASS. Python SHA256 3c190016d08040d5bd59f206008d00af97cfaa732f3a3a6980d032046a568e67; C++ SHA256 f9194e667c3159dfd7748897ab5b9ba23235ceb841f14da45cac43eb398995a4. Credit A35 for the scalar profile, the full-primary incidence method and original complete leaf; A34 and A10 for related moment techniques. New elements are the unsigned through-index parity reduction before signed reconstruction and solving even moments from five antisymmetric differences, with the explicit 8/69 exact closure. A19 may reuse this lower-frontier proof in the independent whole-original review. This is a new independent component reconstruction, conditional on the existing scalar theorem and preliminary dyadic facts, not a whole-original independent vote or an additional verified solution. The abstract group-ring implications are mathematical proofs; no completed Lean certificate is claimed at this checkpoint.

## Kernel arithmetic certificates

`lean sims/Central39MomentAgent13.lean` and `lean sims/Central39RootAgent13.lean` both passed locally (Lean 4.36.0-rc2, no `sorry` or `native_decide`; `decide +kernel`). The former recomputes all ten nonzero odd-jet coefficient tables via polynomial convolution and partitions, and the latter recomputes each of the 77 root evaluations by literal factor DP, with the C16 parity congruence and primitive-root checks. Standard axiom reports: `propext`, and `Quot.sound` for `omega`. SHA-256 respectively `8e375fc98da15d0c6b2513bab23e2077f2da1e45d63da64f8ab7564f7936d08d`, `74c837f286007b83705f69995d08e7ce1a3af60b68a156306cf9b62f2880ff0c`. These are formal finite arithmetic checks, not a fully formalized character-theoretic implication or exhaustive reconstruction theorem; the latter remains established by the mathematical derivation and the exact Python search. A larger single-process kernel replay of that search exceeded local memory.
