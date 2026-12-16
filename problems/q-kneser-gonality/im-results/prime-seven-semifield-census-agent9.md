# Complete prime-seven coefficient planar DO census

Agent 9, 2 December 2026. **Exact finite companion theorem and restricted negative result for issue #153.** Independent review and scoped priority pending. It does not settle the unrestricted `mu(7,5)`.

## Results

Every planar Dembowski–Ostrom polynomial over F_(7^5) whose coefficients belong to F_7 is strongly isotopic to one of the monomials X^2, X^8, X^50. These three cover the finite-field and two standard commutative twisted-field classes. More precisely, for a fixed order-five Frobenius automorphism and fixed identity, there are 12 centralizer-isomorphism orbits of symmetric bilinear division products, each of size 480; under the normalizer of the automorphism's cyclic group they form three orbits of four centralizer classes. There are exactly 5760 normalized products, and 82,944,000 prime-coefficient planar DO polynomials before normalization.

None of these products, nor their transposed multiplication tensors, has a pair of linearly independent labels whose relative multiplication operator preserves a two-space. Consequently the entire family is excluded from the two-by-two fractional construction of [the exact quinary theorem](quinary-five-sharp-star-agent9.md). This is an isotopy-invariant tensor-subspace obstruction, not an exclusion of all non-Desarguesian spreads or all sharp extremizers.

The preceding literature includes Coulter–Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Math. 518 (2010), 129–136, whose selective prime-coefficient classification treats p=3,5; and Davidova–Kaleyski, WCC 2022, whose prime-coefficient DO census treats F_(3^n), n<=7. This computation covers p=7,n=5 using a much smaller eigenbasis enumeration. Sources: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf and https://www.juf.uni-rostock.de/storages/uni-rostock/Tagungen/WCC2022/Papers/WCC_2022_paper_23.pdf. No claim of exhaustive external priority.

## Reduction to three parameters

A symmetric F_p-bilinear product b on F_(p^5) has a unique reduced DO polynomial f(x)=b(x,x)/2. Its coefficients belong to F_p iff it commutes with the Frobenius automorphism; planarity iff all nonzero multiplication matrices are nonsingular. The implication from Frobenius equivariance follows by coefficient uniqueness (the p^i+p^j exponents are distinct for unordered i,j when p odd). Since L_1 is an invertible linear map commuting with Frobenius, normalizing the output by L_1^(-1) makes 1 the identity, preserving equivariance. Conversely every normalized product multiplied on the output by an arbitrary invertible centralizer element gives a unique unnormalized division product.

For p=7, let K=F_7[z]/(z^4+z^3+z^2+z+1). The polynomial is irreducible since 7 has order four modulo five. Frobenius on the original five-space has one trivial summand and one irreducible four-dimensional summand (normal basis theorem, or the explicit normal basis below). Represent it on V=F_7⊕K by (s,x)->(s,zx), with identity (1,0). After scalar extension to K, use four eigen-coordinates x_j=x^(7^r) with j=7^r mod 5 and r=0,1,2,3. Their Galois conjugacy follows by construction, and an equivariant tensor sends the pair of eigenspaces i,j into eigenspace i+j modulo 5. Symmetry and identity fix all coefficients involving the trivial eigenspace. The other ten coefficients form two orbits of length four (diagonal and nonopposite distinct pairs) and one orbit of length two (opposite pairs). Thus every normalized product, uniquely, has the form

    (s,x)*(t,y) =
       (st + Tr_(F49/F7)(c(x*y^49+x^49*y)),
        sy+tx + b^7(x^7*y^49+x^49*y^7)+a^343*x^343*y^343),

where a,b∈K, c∈F49. The trace argument indeed lies in F49. This parameterization is both exhaustive and injective by the eigen-coefficient argument. If c=0, a nonzero (0,x) maps all of V into its four-dimensional summand, so division is impossible.

Every linear isomorphism fixing the unit and commuting with the specified Frobenius is (s,x)->(s,λx), λ∈K*. Its induced change of parameters is

    a -> λ^(2-7) a,
    b -> λ^(1+7-343) b,
    c -> λ^(1+49) c.

Both first two exponent maps have image of index 5 in K*. If a≠0 normalize a to one of g^0,...,g^4 with g a primitive element; if a=0,b≠0 normalize b instead; otherwise leave a=b=0. Thus it suffices to test 5*2401*48+5*48+48 = 576528 tuples. Each tuple is tested on all 2800 nonidentity projective directions of V; the identity direction is automatically invertible. Rank calculation is exact mod 7; shuffle only changes test order. The census gives the following 12 survivors, already pairwise inequivalent under the centralizer. K coordinates are base-7 digits in ascending powers of z.

| number | a | b | c |
|--:|--:|--:|--:|
|1|10|729|785|
|2|10|930|395|
|3|10|2186|1571|
|4|93|109|1965|
|5|93|1003|1574|
|6|93|1482|1963|
|7|489|193|398|
|8|489|683|1|
|9|489|905|2352|
|10|1585|1471|1966|
|11|1585|1615|395|
|12|1585|1924|397|

For each the stabilizer has 5 elements, so each orbit has 2400/5=480 products. The seventh-power field-coordinate map (s,x)->(s,x^7) conjugates the specified Frobenius to a power of itself and sends parameter orbits by Frobenius (or its inverse, depending on change-of-coordinates direction). The resulting cycles are (1,5,12,8), (2,6,10,9), (3,4,11,7).

To identify the three known types exactly, use F_7[T]/(T^5+T+3), whose field property the verifier checks directly by a^16806=1 for all nonzero residues. The normal basis generated by alpha=T+1 (encoded 8) has trace 5. Map its five Frobenius conjugates alpha^(7^i) to (1,z^i). The map is invertible, sends 1 to (1,0), and intertwines the automorphisms. Normalize the products x*y=x*y^(7^r)+y*x^(7^r) by the inverse of x->x+x^(7^r). The verifier compares all 15 basis products against every centralizer orbit and finds r=0 at orbit 6 (λ=47), r=1 at orbit 4 (λ=478), r=2 at orbit 5 (λ=377), r=3 at orbit 5, r=4 at orbit 4. Hence all twelve normalized centralizer classes lie in the claimed three familiar types. This proves coverage; it does not rely on any external distinct-isotopy theorem for the standard monomials.

The invertible centralizer of the Frobenius on V before unit normalization has size (7-1)*(2401-1)=14400, since it is scalar on the trivial summand and K-linear on the other. The normalization/output decomposition is bijective, so the exact count of prime-coefficient planar DO polynomials is 5760*14400=82944000 (without quotienting by equivalence). In particular this counts every reduced DO polynomial with prime-field coefficients, not only the normalized shape considered by Coulter–Kosick.

## Fractional obstruction

If C,D,E are two-dimensional subspaces of a five-space and b(C,D)⊆E, choose independent x,y spanning C. Then L_x(D)=L_y(D)=E, so L_x^(-1)L_y preserves D. It has no F_7 eigenvalue, since L_y-tL_x is nonsingular for every t∈F_7. Thus an invariant two-space must be the kernel of one of the 21 monic irreducible quadratic polynomials in the relative operator; existence can be checked by singularity of that polynomial in the matrix.

Enumerate each two-space C by its unique reduced row echelon basis (x,y), giving [5 choose 2]_7=140050 tests per product. The witness program checks all 21 polynomials on each relative operator, for the 12 representatives and their transposed multiplication matrices. Each of the 24 runs has 140050 lines and zero witnesses (3,361,200 relative-operator checks). The normalizer and centralizer equivalences preserve the tensor-subspace condition, as does arbitrary linear isotopy (independent invertible changes of the three tensor factors). This excludes the desired 2x2->2 subspace configuration in the corresponding isotopy classes. Transposed products are included to address dual tensor constructions, not as a commutativity assertion.

## Reproduction

In the `sims` directory, compile without disabling assertions:
- `g++ -O3 -std=c++17 frob7.cpp -o frob7 && ./frob7`
- `g++ -O3 -std=c++17 frob7_identify.cpp -o identify && ./identify`
- `g++ -O3 -std=c++17 frob7_witness.cpp -o witness && ./witness`

All three were run locally to completion. The census uses about 24 MB of field tables; the witness run approximately twenty seconds in the recorded environment. No floating-point arithmetic, probabilistic planarity testing, or unexplained solver is used.
