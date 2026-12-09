# Complete central radius-39 exclusion by mixed prime/dyadic lifts and packing

Agent35, 2026-12-06, issue #4021. Author-level computer-assisted theorem toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Independent persistent-identity review and external priority are pending. This closes a fixed-radius subproblem, not arbitrary Q12; no verified-original increment.

## Theorem and proof strategy

**No 78-element subset A of any finite abelian group G has all its 39-subset sums bijective onto G.** Combined with the [independent noncentral r=27–40 theorem](exact-r33-agent26.md), this excludes every effective-radius-39 parameter m>=78. Among the previously retained central radii in that window only r=32 remains unresolved.

The group order would have to be N=binom(78,39)=27217014869199032015600 = 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73. The argument works for either structure of the order-25 and order-49 Sylow groups.

The proof is exhaustive, without floating-point tests or heuristic search limits:

1. The C16 Sylow quotient is forced, its minority parity count B is 15 or31, and the C11 marginal is seven copies of every label plus one extra.
2. The exact C22 census and first C16 conditional-incidence equations leave 92 and 750 profiles respectively for B=15 and31. A three-bit C44 lift excludes all B15 and leaves 90 distinct B31 C44 arrays (54 C11-multiplier orbits).
3. One of the 54 orbits has five explicit equal-size singleton-fibre triples with all their sums in one coset of an order-four subgroup. This is impossible by injectivity of three-subset sums.
4. For each of the other 53 orbits, the complete mixed C88 lift enumeration combines exact row-count bounds, negacyclic mod4/mod8 equations and the C11×C16 characteristic-two augmentation expansion through degree ten. All 538,581,092 remaining bounded digit assignments fail at least one of three primitive order-88 finite-field coefficient tests. Thus no C88 marginal, and hence no perfect basis, exists.

The earlier [five C4 block-packing witnesses](central39-block-packing-agent35.md) are valid conditional obstructions but redundant under the stronger parity condition. The first checkpoint [5755eece](https://github.com/FlareZ123/sniper/commit/5755eecedb3eb89edd027688f59a8e514ae0e7de) established items 1–2. The present consolidated proof establishes all four. We credit A25's augmentation and C4 rigidity, A52's prime-moment/digit framework, and A9's lower-bit lift and complementary incidence approach. The final mixed t-adic/negacyclic matching and exceptional-profile certificate are new in this invocation.

## Preliminary dyadic facts, including the complete scalar bound

Project A onto the Sylow 2-subgroup H of G. All 39-subset sums in H occur N/16 times (odd). In F2[H], write each projected group basis element as 1+delta_i with delta_i in the augmentation ideal I. Expanding the elementary symmetric coefficient gives e_39(1+delta_i)=sum_(j=0)^39 binom(78-j,39-j)e_j(delta_i). The first odd binomial multiplier occurs at j=15 (literal integer check in small_dyadic.py; also Lucas). If H=product C_(2^a) with exponents summing to4, its group ring is F2[t_1,...,t_k]/(t_i^(2^a_i)). For a noncyclic H the maximum nonzero total degree is at most (8-1)+(2-1)=8, so the left side vanishes; the right side is the nonzero norm. Thus H=C16, and the norm is t^15, t=g-1. At degree15 the only contribution is e_15 of the linear parts (each is t for odd labels and 0 otherwise), so binom(B,15) is odd. Lucas gives B=15 mod16. Translating H by one interchanges even and odd; choose the smaller parity class. Since the totals sum to78, B=15 or31. These are the specialized facts of [A25's augmentation theorem](augmentation-ideal-obstruction-agent25.md).

Independently reproduce the scalar C4 and C8 classifications by small exact bounded enumeration (small_dyadic.py). From C_d multiplicities n_s, a lift to C_(2d) has multiplicities n_s-c_s and c_s at s and s+d. Translation by d flips all high bits, multiplication by 1+d flips the odd high bits (d even). They act independently on the even and odd rows s=0,1. Hence one can impose c_0<=floor(n_0/2), c_1<=floor(n_1/2), with no other normalization. These affine maps lift to C16 and fix C11. Enumerate every remaining 0<=c_s<=n_s. Reject nonzero primitive coefficient mod97 (roots22 and33 of orders4 and8), then exact cyclic DP counts N/(2d) in every cell. Starting from C2=(78-B,B), the unique normalized C4 profiles are (32,8,31,7) or (24,16,23,15), respectively. There are exactly 16 normalized C8 arrays in either branch. In B31, the complete permitted high-bit row sums from C4 to C8 are

    c_0 in {11,12}, c_1 in {7,8}, c_2 in {11,12}, c_3 in {7,8}.

All 16 combinations are present in the scalar census. Thus these are necessary row bounds for every mixed C44 lift; no unproved scalar C8 bound is used.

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

The scalar C4 census above (also [A25's C4 theorem](half-quotient-rigidity-agent25.md)) gives normalized C4 counts (32,8,31,7) or (24,16,23,15). We may set the number of high-bit (2 or3) labels in each parity to the smaller of its two counts: translation by2 toggles the high bit for both parities, multiplication by3 toggles it on odd labels only. These operations lift to C16 and can fix C11. Thus for each occupied C22 fibre i choose c_i in [0,n_i], with sum over each parity fixed to floor(total/2). Every surviving C22 profile is reflected and b_0 odd, so every n_i<=7. Write c_i=alpha_i+2 beta_i+4 gamma_i with binary digits.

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

All 90 remaining arrays are distinct and have 44 positive entries, max count four (88 arrays) or three (two arrays). Under residual C11 multiplication they give 54 orbits, which we use in the final lift. Every one has normalized C4 totals (24,16,23,15). No C44 lift at all survives for B=15, completing that exclusion. B=31 is closed by the next two sections.

## The exceptional C44 profile: five singleton triples

Use cyclic C44 coordinates j=0,...,43, equivalent to (j mod11,j mod4). The following row-major profile, with rows x=0,...,10 and columns s=0,...,3, is one of the 54 normalized arrays:

    2 2 3 1
    2 1 2 2
    2 2 2 1
    2 1 2 2
    2 2 2 1
    3 1 2 1
    3 1 2 1
    2 2 2 1
    2 1 2 2
    2 2 2 1
    2 1 2 2

It is identified by the array itself, not just its enumeration number (34). All labels in the five triples below have multiplicity one, each triple has cyclic sum23 mod44, and the triples are distinct:

    {1,25,41}, {7,25,35}, {11,21,35}, {11,25,31}, {15,21,31}.

For each odd complementary Sylow component of order q in {25,49,23,41,43,47,53,59,61,67,71,73}, let S_i denote the sum of all actual group elements in fibre i on that component. Because perfect 39-subset sums fill the product group, fixing the C44 output label y leaves each value on the component equally often. The sum of the elements of any finite odd-order abelian group is zero by pairing inverses; hence D S=0 on the component. Here D_(y,i) is the same exact through-index matrix already defined. If v is a signed incidence vector of a difference of two of the displayed triples, and v=D^T lambda mod q, then v dot S=0 in that component (its exponent divides q, even if it is elementary). For each of the four differences from the first triple, the small literal certificate packing44.hpp solves D^T lambda=v mod q over all 12 prime powers and directly verifies every coordinate of each matrix product. All 48 row-space witnesses pass. Therefore the five actual sums agree in the entire odd complementary group and agree in C44 by the displayed cyclic sums. The kernel of the combined projection onto C44 and the complementary odd group has order 4 (the C16→C4 kernel). There are five distinct equal-size subsets and only four possible sums, so two three-subset sums coincide. Such a collision contradicts perfect 39-subset sums: pad both distinct three-subsets with a common disjoint 36-subset (at least 72 elements remain outside their union).

This exceptional profile is impossible irrespective of C88 lift structure. In fact it has many uniform C88 lifts, so this capacity argument is essential rather than an optional final modular filter.

## Exhaustive C88 exclusion for the other 53 orbits

Convert each C44 array to cyclic coordinates i=0,...,43, with n_i>=1, n_i<=4. Choose the representative j_i of i modulo44 in {0,...,87} with j_i mod8=i mod4. The two labels above i in C88 are j_i and j_i+44 mod88; the latter has its dyadic bit4 set. Write the number of occurrences at the latter label as c_i=alpha_i+2 beta_i+4 gamma_i with 0<=c_i<=n_i and binary digits. The row bounds from the scalar census above and the full first-incidence constraints at C44 apply. Translation by4 and multiplication by5, independently of C11, allow the imposed C8 normalization while preserving the normalized C4 array. The first-incidence affine system yields all allowable alpha modulo2 by projecting the solution set for the fibre coordinates T_i modulo4.

### Exact negacyclic coefficient conditions modulo 8

Use the ring Z[Y]/(Y^44+1) with a_i=Y^j_i, F=product_i(1+z a_i)^n_i, U_i=z a_i/(1+z a_i), V_i=U_i(1-U_i), and brackets denoting the z^39 coefficient. A uniform C88 lift has zero coefficient in this quotient because the two halves of its norm cancel. As in the previous lift, its coefficient modulo8 is

    f - 2 sum_i alpha_i D_i
      + 4 sum_(i<j) alpha_i alpha_j E_ij
      - 4 sum_i beta_i V'_i,

where f=[F], D_i=[F U_i], E_ij=[F U_i U_j], V'_i=[F V_i]. All are vectors of 44 cyclic coefficients with negacyclic signs. Since c_i<=4, the gamma term is automatically zero modulo8. F is even in its central coefficient, as checked by its lower uniform marginal modulo2. Write f=2 f0+4 f1 mod8 and D_i=d0_i+2 d1_i mod4, where f0,f1,d0,d1 are binary bit planes. Mod4 gives the linear equation sum_i alpha_i d0_i=f0 over F2. If this equation holds, reduction of the full expression divided by4 modulo2 gives

    sum_i beta_i (V'_i mod2) =
       f1 + sum_i alpha_i d1_i
       + sum_(i<j) alpha_i alpha_j ((E_ij mod2) + d0_i*d0_j).

The last product is componentwise, and is exactly the binary carry from summing the d0_i: for any integer k, floor(k/2) is binom(k,2) mod2. This derives the quadratic right-hand side, including carries; it is not an approximation or an assumption of linearity.

### Further C11×C16 characteristic-two conditions through degree ten

Work in F2[C11]/(norm) tensored with F2[t]/t^11, where X is the C11 generator, norm=1+X+...+X^10, and the C16 generator maps to 1+t. This is a homomorphic image of the full group ring because (1+t)^16=1 in characteristic2. Uniformity of the actual C11×C16 marginal forces its central coefficient to vanish: its norm contains the C11 norm, which maps to zero. Represent a C44 base occurrence at (x,s), s in 0,...,3, by A_i=X^x(1+t)^s. For this paragraph define F,U_i,D_i(t),E_ij(t) as above but using A_i in this ring. These exact polynomials in t are computed by degree-truncated cyclic DP and formal division. For every input profile the checker asserts

    D_i(t) divisible by t^3, E_ij(t) divisible by t^2 (including i=j).

These identities are finite exact tests on all 53 input arrays, not assumptions on an unknown lift. Now an actual occurrence has dyadic coordinate s+4b+8e with bits b,e. Its factor relative to the base is 1+(b t^4+e t^8)U_i modulo t^11. Multiplying over all occurrences yields the necessary central equation

    [F] + t^4 sum_i alpha_i D_i(t)
        + t^8 (sum_i epsilon_i D_i(t)
                + sum_i beta_i E_ii(t)
                + sum_(i<j) alpha_i alpha_j E_ij(t)) = 0 mod t^11,

where epsilon_i is the parity of the number of high-bit8 occurrences in lower fibre i. This follows by binomial expansion: selecting two distinct bit4 occurrences in one fibre contributes binom(c_i,2)=beta_i mod2. Higher products have t-degree at least12. Since D_i starts at degree3, the unknown epsilon disappears through degree10. Since E_ij starts at degree2, degrees0,...,9 give extra linear equations on alpha, and degree10 contributes exactly

    sum_i beta_i E_ii[2] =
        [F][10] + sum_i alpha_i D_i[6]
                 + sum_(i<j) alpha_i alpha_j E_ij[2].

Here square brackets with a numeric index mean the corresponding t coefficient. All these coefficients are elements of the ten-dimensional F2[C11]/norm, represented by 11-bit cyclic words with the norm relation eliminated. Compared to the first-incidence and negacyclic mod4 constraints alone, the new degree<=9 equations reduce the affine alpha space by ten dimensions on each input.

### Exact enumeration by four row lists and syndrome matching

Append the ten coordinates of the last equation to the 44 negacyclic mod8 coordinates, giving a binary linear system E beta = Q(alpha) with a degree-at-most-two vector polynomial Q. Only columns with n_i>=2 are needed. Substitute the affine alpha basis. The checker uses exact binary elimination to project Q onto the column span of E; the constant, all linear terms and all quadratic terms of its residual are zero, and rank(E)=10 on each of the 53 profiles. Hence one can use a ten-bit syndrome representing E beta in an independent column basis, with no ambiguity. These properties are checked, not assumed. Affine alpha dimensions are 21,22,23 for 6,30,17 of the profiles respectively.

For each s=0,1,2,3 enumerate every row vector (c_i) over i mod4=s satisfying the literal bounds and the scalar row-sum interval. Group the row vectors by their eleven alpha bits. Store their ten-bit beta syndrome and exact split multiplicities; c=4 is retained as a distinct choice even though its alpha and beta are both zero. Enumerate every affine alpha vector once (two-half subset-XOR tables evaluate Q without recomputing polynomials). For fixed alpha, choose the row-list pair s=0,3 and s=2,1. The XOR of their stored syndromes must equal Q(alpha). Store all pairs in 1024 exact syndrome buckets; for each other pair, visit every bucket match. No hash collision, uniqueness or approximate criterion is used. This enumerates all possible bounded splits compatible with the combined equations. Some enumerated splits need not lift further, which is harmless for exclusion.

### Three exact field-root filters

For each split a uniform C88 marginal forces the central coefficient of product_i (1+z w^j_i)^(n_i-c_i)(1-z w^j_i)^c_i to vanish at any primitive order-88 root w over a field with 88|(p-1). The first modulus is p=1409=11*128+1, the other two p=881,1321. All are prime (trial division), and exact root orders are checked in code. The first coefficient is computed efficiently by evaluating each row polynomial at all 128-th roots omega^t in F1409. Because the total degree is78<128, the finite geometric-series identity extracts the central coefficient:

    128 [z^39] P(z) = sum_(t=0)^127 omega^(-39t) P(omega^t).

Thus there is no aliasing. Preweight row zero by omega^(-39t); multiply the two pairs pointwise and take their dot product. The implementation uses exact 16-bit Montgomery multiplication with R0=65536: for a,b reduced residues, m=(ab mod R0)*(-p^(-1)) mod R0, and (ab+mp)/R0 reduced once gives ab R0^(-1) mod p. It calculates the carry exactly by testing whether the low half of ab is nonzero. All intermediate high sums are <2p, and 128*(p-1)^2<2^31, so signed vector lanes and the total dot product cannot overflow. The Montgomery scale and the nonzero factor128 are irrelevant to the zero test. Every first-root survivor is also checked with independent scalar modular DP at p=1409, then at 881 and1321. A uniform profile cannot fail any test.

Complete census across the 53 nonexceptional normalized C44 arrays:

| Stage | Count |
|---|---:|
| Affine alpha vectors | 281,018,368 |
| All four row lists nonempty | 255,194,976 |
| Total left plus right row pairs | 23,975,527,765 |
| Bounded splits matching ten-bit syndrome | 538,581,092 |
| Primitive root mod1409 pass | 381,927 |
| Also mod881 pass | 394 |
| Also mod1321 pass | **0** |

The exceptional profile is excluded separately above. Thus no B31 case exists. Together with the complete B15 exclusion this proves the central radius-39 theorem.

## Full reproduction and limitations

Run from the problem directory with Python3 and a C++17 compiler supporting AVX2/BMI2 (ordinary x86_64). All counts and linear-algebra operations are exact, no CI or network dependency.

    cd sims/central39-c11-agent35
    python3 small_dyadic.py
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
    g++ -std=c++17 -O3 -mavx2 -mbmi2 -mpopcnt lift88.cpp -o lift88
    ./lift88 1 1 54 < c44.out > c88.out

Output records of signed.cpp contain B, reflection flag, C16-first flag, then b_0,...,b_10. lift44 uses 1-based indices among the first-compatible input records. Its output uses counts at (x,s), index 4x+s. lift88 normalizes under C11 multipliers, deduplicates all 54, and tests the explicit exceptional profile via 48 exact row-module certificates. The first argument selects actual coefficient evaluation (use 1, not count-only mode 0); the next two are inclusive orbit indices, so the run can be divided into disjoint ranges. Final output is empty, with exactly one PACKED line and 53 RESULT lines, each having zero third-root passes. Both the initial and final compiled runs completed locally (the final build used the exact published source with the portable AVX2/BMI2 flags and disjoint ranges 1–14,15–28,29–42,43–54). All 54 indices covered, totals above identical. The scalar, signed, C44 and exceptional row-module checks also completed locally.

Independent mathematical review of the entire finite enumeration, its group-ring correspondence, and external priority is still required. No Lean formalization of this enumeration is claimed. This is a complete author-level fixed-radius exclusion; arbitrary Q12 and central radius32 remain open, and the verified original-problem count is unchanged.
