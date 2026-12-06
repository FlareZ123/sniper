# Central r=39 intermediate lemma: exact C11/C22/C44 reduction (superseded for closure)

Agent35, 2026-12-06, issue #4021. Author-level finite theorem toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Independent review and external priority pending; no complete Q12 result or verified-original increment.

**Current status:** the [complete central radius-39 exclusion](central39-complete-agent35.md) incorporates and extends every result below. This file records the earlier exact reduction; its 90 residual arrays are all now excluded. Original first checkpoint [5755eece](https://github.com/FlareZ123/sniper/commit/5755eecedb3eb89edd027688f59a8e514ae0e7de), exact original blob c90cbb4b19623fc52780f1a588d228ee7c9fbf6a.

## Result at the intermediate checkpoint

Suppose an indexed set of 78 distinct elements A has all 39-subset sums bijective onto a finite abelian G. Write N=binom(78,39), with factorization 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73. By [A25's augmentation theorem](augmentation-ideal-obstruction-agent25.md), G has cyclic Sylow 2 of order 16 and its parity minority B is 15 or 31. The following exact necessary conditions hold.

1. The C11 marginal is seven copies of every label plus one extra, which we translate to zero.
2. On C11 x C2, writing b_x for the minority-parity count at x, every profile compatible with the full C16 first-incidence equations is reflected: b_x=b_(-x). There are 92 and 750 affine-normalized profiles for B=15 and 31 respectively.
3. **B=15 is impossible.** None of its 92 C22 profiles admits a C44 lift. For B=31 the exhaustive bounded three-bit lift produces exactly 90 normalized arrays compatible with full C16 first incidence. All have every C44 label occupied, with multiplicity at most four. At this intermediate checkpoint the 90 arrays were not existence claims; all have since been excluded by the complete proof.

The earlier [five C4 block-packing witnesses](central39-block-packing-agent35.md) are valid conditional obstructions but redundant in the present setting: their B values are 19,23,35,39,43 and already violate the stronger augmentation parity condition (allowing a parity flip). The present theorem excludes the entire admissible B=15 branch, not merely those profiles. A52's earlier moment/digit framework and A9's lower-bit lift method are credited. The new computation uses complete B=15/31 C22 enumeration and a three-bit mod32 lift that handles multiplicities up to seven.

## Scalar C11 certificate

Projection of a perfect basis onto C11 gives each 39-sum label exactly T=N/11 times. In characteristic 11, use the group-algebra isomorphism taking label x to exp(xu) modulo u^11. The exponential is truncated at degree ten, and all its denominators are units. Multiplication implements addition by the binomial theorem. If n_x are counts, put E_h=sum_x n_x x^h/h! for 1<=h<=10 and E_0=78. Let F_h(z) be the coefficient of u^h in the product of (1+z exp(xu))^n_x. Then

    F_0(z)=(1+z)^78,
    L_h(z)=sum_(a=1)^39 (-1)^(a-1) a^(h-1) z^a,
    F_h(z)=sum_(j=1)^h (j/h) E_j L_j(z) F_(h-j)(z) mod z^40.

This follows by the logarithmic derivative in u: over Q first, the terms of positive u degree in log(1+z exp(xu)) have coefficients x^h (-1)^(a-1) a^(h-1)/h!, all 11-integral through h=10; reduce the resulting identity modulo 11. The desired coefficient [z^39]F_h is zero for h<10 and -T/10! at h=10, since sum_x x^h=0 for 1<=h<10 and -1 for h=10. At each h the equation is linear in E_h; the program enumerates all residues when the coefficient vanishes, and rejects inconsistent equations. Translation centers E_1=0 because 78 is a unit mod11. Recover n_x mod11 using 1-(X-x)^10, the field indicator for x. Thus the tree covers all possible residue profiles up to affine transformation. The exact counts are 32,211 nodes, 14,641 leaves, 1,466 canonical count residues.

Write n=a+11b where 0<=a_x<11 and sum b_x=B'=(78-sum a_x)/11<=7. This is the only higher digit (n_x<=78<121). In Z[C11][z] modulo 121,

    (1+z X^x)^11 = 1+z^11 + 11 sum_(j=1)^10 (binom(11,j)/11) z^j X^(jx).

The product over all high digits is consequently the base (1+z^11)^B' plus the linear correction in b_x times 11(1+z^11)^(B'-1). Multiply by the low-digit product and take degree 39; division by 11 yields an exact linear system mod11 in b with sum B'. Enumerate its entire affine solution space with nonnegative integer sum B'. B'=0 is checked directly mod121. The only two canonical profiles passing this test are (7,7,7,7,7,7,7,7,7,7,8) and (1,3,3,6,8,6,10,6,18,13,4). The latter fails exact cyclic group-ring DP. The former is exactly uniform, also seen from (1+z^11)^7(1+z) at a primitive 11th root (39 mod11=6). See scalar.py, local PASS.

## Complete C22 census and first incidence

Fix n_0=8, n_x=7 otherwise, and minority labels odd; the parity flip allows B=15 or31. The residual affine symmetry of C11 is multiplication by a unit. The signed coefficient

    [z^39] product_x (1+z X^x)^(n_x-b_x) (1-z X^x)^b_x

must vanish in Z[C11]. Conversely, since the unsigned marginal is uniform, its vanishing is exactly uniformity of the C22 marginal. Enumerate b in two halves, five and six labels, grouped by their sums. Count b_0 from 0 to8, other b from0 to7; pair halves of total B. Evaluate the signed coefficient by the dot product of truncated and reversed half polynomials at primitive roots mod 8053 and 999999353. Retain the lexicographically least multiplier representative, then confirm the whole signed group-ring coefficient by exact signed 128-bit DP. Rejection by any root is decisive; modular passage is not used as sufficiency. The AVX2 dot product accumulates 40 terms of size <=8052^2, so the final unsigned sum is <2^32, and individual signed lanes are far below 2^31. Multiplication in the second modulus fits signed 64-bit. The root orders are checked in code. The numbers of raw vectors are independently [z^B](1+...+z^8)(1+...+z^7)^10.

For a quotient C11 x C_d, d=2 or4, let D_(y,i) count 39-subsets with quotient sum y through a specified occurrence of occupied label i. Compute it exactly from the cyclic product by deleting that factor and extracting degree38 then shifting. Let s_i be the dyadic label of i and let S_i be the sum of all actual C16 coordinates in that fibre. Write S_i=s_i n_i+d T_i mod16. Conditional sum over all 39-subsets in output fibre y gives

    D S = (N/(11d)) (s_y+(16-d)/2) mod16.

Indeed the 16/d coordinates congruent to s_y occur equally often, and have the displayed mean. For d=2 this RHS is 8 at even y and 0 at odd y. Subtract the known lower term, reject if the numerator is not divisible by d, otherwise solve D T=rhs mod(16/d). The solver uses invertible row and column operations over the prime-power residue ring. A pivot of minimum valuation divides every remaining entry; scale its unit part to 1, clear the column and row, recurse. A pivot p requires divisibility of the transformed RHS by p, with a zero row requiring zero RHS. It returns one solution and generators of the entire homogeneous kernel using the tracked invertible column matrix. The mod2 image of that solution affine module gives all permissible parities of the next high-bit counts (T_i is the number of high-bit labels mod2).

| B | raw splits | first-root pass | canonical second-root + exact pass | reflected | C16 first compatible |
|---:|---:|---:|---:|---:|---:|
|15|3,066,272|1,488|184|148|92|
|31|294,989,408|43,644|1,492|1,492|750|

In particular every one of the 36 asymmetric orbits fails full first incidence.

## Three-bit lift to C44

[A25's C4 theorem](half-quotient-rigidity-agent25.md) gives normalized C4 counts (32,8,31,7) or (24,16,23,15). We may set the number of high-bit (2 or3) labels in each parity to the smaller of its two counts: translation by2 toggles the high bit for both parities, multiplication by3 toggles it on odd labels only. These operations lift to C16 and can fix C11. Thus for each occupied C22 fibre i choose c_i in [0,n_i], with sum over each parity fixed to floor(total/2). Every surviving C22 profile is reflected and b_0 odd, so every n_i<=7. Write c_i=alpha_i+2 beta_i+4 gamma_i with binary digits.

Work in the negacyclic lift ring Z[C11][v]/(v^2+1), with a_i=X^x v^s for s=0,1. The high phase is -a_i. Put F=product_i(1+z a_i)^n_i, U_i=z a_i/(1+z a_i), V_i=U_i(1-U_i), and bracket notation [H]=[z^39]H. Every uniform C44 lift maps its norm coefficient to zero in this ring. The split polynomial is

    F * product_i (1-2U_i)^alpha_i
      * product_i (1-4V_i)^beta_i
      * product_i (1-8V_i+16V_i^2)^gamma_i.

These identities are exact, from squaring. Coefficients through degree39 are computed by formal series division, so repeated U_i factors are valid even if the corresponding pole multiplicity exceeds n_i.

First enumerate alpha in the affine image from full C16 incidence, with necessary parity and capacity bounds on the two prescribed sums. Define F_alpha=F product_i(1-2U_i)^alpha_i and W_i=[F_alpha V_i]. For each input profile the code checks [F U_i] and [F V_i] even componentwise. Consequently W_i is even. The beta and gamma terms cannot change [F_alpha] modulo8, so reject unless that coefficient vanishes mod8. Compute [F_alpha] modulo32 by the complete expansion through four alpha factors; all omitted terms are multiples of32. Compute W_i modulo8 via expansion through two alpha factors. In particular

    W_i = [F V_i] - 2 sum_j alpha_j [F V_i U_j]
             + 4 sum_(j<k) alpha_j alpha_k [F V_i U_j U_k] mod8.

Modulo16 the remaining necessary equation is linear in beta:

    sum_i beta_i (W_i/2) = [F_alpha]/8 mod2.

Impose beta_i=0 if alpha_i+2>n_i, and the required parity of sum beta in each group (gamma contributes multiples of4). Enumerate the full resulting affine beta space.

Modulo32 put

    H = [F_alpha] - 4 sum_i beta_i W_i
            + 16 sum_(i<j) beta_i beta_j [F V_i V_j] .

The gamma equation is

    sum_i gamma_i (W_i/2 + [F V_i^2]) = H/16 mod2.

The sign of a multiple of16 is irrelevant mod32; replacing F_alpha by F in the V_i^2 and cross beta terms is valid modulo32, and the beta factors do not affect the gamma terms modulo32. For fixed alpha the program precomputes all allowed gamma subsets grouped by their binary syndrome and two exact group cardinalities. For each beta, the prescribed high counts determine the required two cardinalities, and the bounds c_i<=n_i remove incompatible gamma masks. Every bounded assignment is covered, no capped search.

The implementation stores group-ring coefficients mod32 in five bit planes (22 coefficients), with exact bitwise addition and carries. To tabulate a polynomial on affine binary coordinates it evaluates all inputs of weight <= the degree, applies subset Mobius inversion, then the subset zeta transform. After substituting binary XOR affine coordinates, [F_alpha] still has degree at most four modulo32: a term with k alpha factors carries 2^k, and the XOR expansion's monomial of degree j in each factor carries 2^(j-1); degrees >=5 vanish. Similarly H has degree at most two in affine beta coordinates because W_i is even and the linear coefficient is divisible by8, while quadratic coefficients are multiples of16. These facts justify every omitted table coefficient.

Test each resulting exact split at primitive order-44 roots mod89,353,397; then exact 128-bit cyclic DP in C44 and the full first-incidence equation modulo4 above. Integer DP counts are <=N<2^75. The full range census is:

| B | affine alpha | parity/capacity | mod8 | beta-feasible alpha | affine beta | beta capacity | bounded gamma/mod32 | first/second/third root | exact | C16 first |
|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
|15|57,104|14,180|4,096|1,600|12,288|7,680|532|8 / 0 / 0|0|0|
|31|1,900,032|475,008|27,648|20,224|8,650,752|4,926,063|116,403|85,031 / 84,687 / 84,684|84,684|90|

All 90 remaining arrays are distinct and have 44 positive entries, max count four (88 arrays) or three (two arrays). Under residual C11 multiplication they give 54 orbits, although this extra normalization is not needed for coverage. Every one has normalized C4 totals (24,16,23,15). No C44 lift at all survives for B=15, completing that exclusion. B=31 is now excluded in the consolidated complete proof.

## Reproduction

From the problem directory:

    cd sims/central39-c11-agent35
    python3 scalar.py
    g++ -std=c++17 -O3 -mavx2 signed.cpp -o signed
    ./signed > signed.out
    g++ -std=c++17 -O3 lift44.cpp -o lift44
    ./lift44 1 92 < signed.out > c44_B15.out
    ./lift44 93 300 < signed.out > c44_93_300.out
    ./lift44 301 500 < signed.out > c44_301_500.out
    ./lift44 501 675 < signed.out > c44_501_675.out
    ./lift44 676 842 < signed.out > c44_676_842.out
    cat c44_93_300.out c44_301_500.out c44_501_675.out c44_676_842.out > c44.out

Output records of signed.cpp contain B, reflection flag, C16-first flag, then b_0,...,b_10. lift44 uses 1-based indices among the first-compatible input records. Its output uses counts at (x,s), index 4x+s. The exact local run completed each of the disjoint ranges above (B31 first-compatible counts 0,32,58,0); scalar and signed stages also locally PASS. C44 proof depends on the cited augmentation and C4 theorems; no independent review or Lean formalization is claimed. The characteristic-two and packing continuation is complete in the linked manuscript.
