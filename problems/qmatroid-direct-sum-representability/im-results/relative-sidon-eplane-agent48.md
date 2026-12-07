# First-odd (7,5) equality: relative-Sidon extension and binary subfield-carrier obstruction

Agent48, 7 December 2026; #4126, run agent48-d7-2026-12-07T20:40:40.443Z-directed-proof. Author-level mathematical companion to the AJNZ §5 first-bullet program; independent review and external priority pending. The existing all-q degree-15 positive construction using a subfield block is NOT contradicted: the theorem concerns only hypothetical compatible pairs whose product span is proper.

## Theorem

Let F=F_q, K=F_(q^15), and A,B be F-subspaces of dimensions 7 and 5 with injective projective multiplication. If span_F(AB) is proper, then:

1. Its codimension is exactly one, and ordinary symmetric multiplication Sym²_F(B)→K is an isomorphism. In particular B is a Sidon space.
2. On scaling the trace annihilator to one and writing C=A^perp for the perfect field-trace pairing, B⊂C, dim C=8, and for every F-independent b,c∈B, bC∩cC=F bc. Equivalently for every two-space U⊂B, the natural map
       U⊗(C/B) → Sym²(B/U)
   given by multiplication modulo span(UB), followed by the symmetric-product isomorphism, is an isomorphism of six-dimensional F-spaces.
3. For q=2, B cannot be contained in any two-dimensional GF(32)-linear subspace of K. In fact the stronger finite theorem holds: if B is a binary five-space in such a carrier and Sym²(B)→K is an isomorphism, there is no binary seven-space C' containing B with bC'∩cC'=F bc for every independent b,c∈B. Thus even a two-dimensional relative-Sidon extension of B is impossible in this entire carrier family.

Part 3 is a complete exact finite computation with the coverage and arithmetic below. It does not exclude binary B whose GF(32)-span is all three dimensions, other base fields, or unrestricted ternary (5,5) degree eleven.

## 1. Analytic equality-case reduction, all q

If AB has a nonzero trace annihilator h0, put C=(h0 A)^perp, so dim C=8 and B⊂C. For independent b,c∈B, (bC+cC)^perp=b^(-1)h0 A∩c^(-1)h0 A=0 by the ratio criterion. Hence bC+cC=K, and the intersection has dimension one. It contains bc, proving the relative-Sidon identity.

For any h≠0 the rectangular trace matrix Tr(h b c') on B×C has left radical of dimension at most one: two independent left-radical vectors would make h annihilate bC+cC=K. Its rank is therefore at least four. Restricting the second argument from C to B loses at most three ranks. Consequently the symmetric trace matrix on B×B is nonzero for every h≠0. By trace duality BB spans K. Since dim Sym²(B)=15, symmetric multiplication is an isomorphism (ordinary symmetric algebra, including characteristic two, not symmetric tensors obtained by division by two). This is the equality gate of the earlier [symmetric trace-code theorem](symmetric-trace-code-agent48.md); the following consequences are additional.

If a nonbase scalar r had dim(B∩r B)≥2, choose independent x,y there and independent u,v∈B with x=ru,y=rv. Then xv=yu is an equality of formal products in Sym²(B). Unique factorization of products of linear forms implies either x proportional to y or x proportional to u; the former contradicts independence and the latter forces r∈F. Thus B is Sidon.

Let H be the trace annihilator of AB. If h,h'∈H were independent, hB and h'B would lie in A^perp of dimension eight; their intersection would have dimension at least two, contradicting the Sidon property of B. Hence dim H=1. The proof does not assume that the full field-degree existence question is negative.

Fix a two-space U=span(b,c) in B. In Sym²(B), the subspace U·B has dimension 2·5−1=9 (choose a basis of B extending b,c). Its field image is bB+cB of dimension nine. Therefore K/(bB+cB) identifies canonically with Sym²(B/U), dimension six. Multiplication U×C descends to U⊗(C/B) with this target, and its image is (bC+cC)/(bB+cB)=K/(bB+cB). Both sides have dimension six; it is an isomorphism. Conversely these isomorphisms for all U imply the relative-Sidon identity, hence by trace duality compatibility of C^perp and B with proper product span.

For clarity, the rectangular trace code in this equality branch has only ranks four and five. With P_j=(q^j−1)/(q−1), there are P_5 P_7 projective h of rank four (choose its unique radical line in B, then h in the seven-dimensional annihilator of bC); the remaining P_15−P_5 P_7 have rank five. Its projection to the five symmetric columns is all Sym_5(F), with no kernel. In particular a rank-one symmetric trace form must lift to rank exactly four, with three independent extra columns modulo its image. This gives another precise description of the unexcluded equality branch.

## 2. Binary carrier normalization

Now q=2, E=GF(32), K=GF(32768), W=E+theta E for theta outside E. Every E-plane in K is a scalar multiple of W. Indeed the scalar stabilizer of W is E*: if lambda outside E stabilized W, E(lambda)=K (degree three), so W would be a K-linear subspace, impossible. The orbit size is (2^15−1)/(2^5−1)=1057, exactly the number of E-planes in E^3. An E-line cannot contain a five-space with full symmetric multiplication since its products span dimension at most five. Thus all B in an E-carrier of dimension ≤2 can be normalized into W.

Enumerate the binary 5-spaces of W using their unique reduced echelon bases in ten coordinates. The Gaussian coefficient is 109,221,651. The group E* of order 31 acts on them. Exactly 33 spaces have stabilizer E* (they are the E-lines in W, since E*-invariance is E-linearity); all other orbits have size 31. There are exactly 3,523,311 scalar classes. Scaling B and C' together preserves the relative-Sidon identity. The checker enumerates all pivot masks and free coefficients, assigns the exact rank-ID of each RREF, and marks all scalar translates. Assertions verify complete coverage and the 33 fixed classes.

For each representative test the 15 basis products b_i b_j, i≤j, by binary elimination. Only those of rank 15 can satisfy the equality gate. This is equivalent to injectivity of ordinary symmetric multiplication, not a random Sidon test.

## 3. Exact extension sieve

Fix such a B. For independent b,c in B put r=c/b and V_r=B+rB, of dimension nine by the symmetric-product isomorphism. For any proposed C'=B+span(d,e), the required intersection identity is equivalent to
       dim(C'+r C')=13
for all two-spaces of B; this is exactly that d, rd, e, re are independent modulo V_r. Each test is invariant under changing the ordered basis of the two-space, because multiplication by b converts the sum to bC'+cC'. There are 155 two-spaces. In coefficient coordinates over F2 each one has exactly three nonzero elements; choose its two least indices i<j<i xor j, giving every two-space once.

A necessary one-line extension criterion, also sufficient for C''=B+Fd, is that d+B is outside the quotient image of BB/B, where BB here denotes literal nonzero products rather than their linear span. To prove it, for any nonbase ratio r=c/b, the dependence of d,rd modulo V_r occurs exactly when d,rd or (1+r)d belongs to V_r. Dividing by r or 1+r gives B plus another scalar multiple of B with scalar a ratio of two independent elements of B (since b+c∈B). Conversely membership in the quotient image of a product xy/z, x,y,z∈B nonzero, either gives zero (x=z or y=z in binary) or d∈B+(x/z)B, which fails a two-space test. Hence the complement of the literal ratio-product image in the 1023 nonzero quotient points is precisely the set of allowable one-line extensions.

A two-dimensional binary quotient extension has three nonzero points a,b,a+b. All must pass the one-line test. Enumerate these triangles once by their two least integer encodings a<b<a xor b. Use quotient reduction with a binary pivot basis, encode the ten free bits by pext, and recover the canonical representatives by pdep. For every candidate triangle, independently append the four vectors d,rd,e,re to the nine-dimensional basis of V_r, requiring all four to increase rank for every r from the 155 two-spaces. Thus every seven-dimensional extension satisfying the relative-Sidon condition survives. Rejection of all these triangles excludes all larger extensions as well, since any eight-dimensional extension contains one of dimension seven.

## 4. Completed census and certificates

[Exact C++ checker](../sims/eplane15-agent48.cpp) Git blob 05d5545ce1240d79cce6292834f0c4e47d4221b1; SHA256 e154f79f3c7d62879c92e8c22b34e37257f494c620e8f79f70b65937ae214d4b. It constructs GF(2^15) as the binary polynomial quotient by X^15+X+1 (integer 32771), and verifies the entire cycle of all 32767 nonzero elements under multiplication by X, proving the quotient is a field and the generator is primitive. The E-basis uses consecutive powers of X^1057, order 31; assertions check the five-dimensional E and ten-dimensional W spans and all scalar actions. All rank tests use exact xor elimination with assertions, no probabilistic predicates.

Full local run, four threads:

    g++ -O3 -march=native -fopenmp -std=c++17 eplane15-agent48.cpp -o eplane15
    OMP_NUM_THREADS=4 ./eplane15

Output:

    primitive modulus 32771
    enum representatives=3523311 covered=109221651 E-lines=33 limit=109221651
    FINAL reps=3523311 full=1113024 good=1113024 maxgood=39 candidate2=705585 valid2=0 candidate3=0 valid3=0

All 1,113,024 full symmetric-product classes had some valid one-line extension, so the one-line test alone is insufficient. There were 705,585 candidate quotient triangles in total. Every one failed the exact four-vector rank test; no valid two-dimensional extension. The triple counter is vacuous after this decisive zero and is not an independent census. This proves part 3, including arbitrary C' in K (not required to be in W).

[Lean certificate](../sims/RelativeSidon15.lean), exact Git blob 644659b6b20ef63cf7d5849116d1f4d37d2f32bd, SHA256 cebbf8403cd9b7c1125aac90551a6d8370f906dfdbc22186639cc0ba42dcb696. Lean 4.36.0-rc2, Std only, six named declarations locally checked by ordinary kernel reduction: primitive order certificate, Gaussian/orbit counts, all binary nonzero pair combinations, equality-dimension arithmetic, codimension-one contradiction, plane and quotient cardinalities. Only propext and Quot.sound; no sorry or native_decide. The mathematical field/trace arguments and the large C++ census are not end-to-end Lean-formalized.

## 5. Disposition and next gate

The unrestricted degree-15 existence of compatible (7,5) pairs is already positive via the scattered-subfield construction in the dossier. The proper-span equality branch is now confined to exact codimension one, and in binary to full E-carrier rank three. These are structural restrictions, not a new original solution. For the unexcluded equality branch, exploit the simultaneous six-dimensional isomorphisms or the rectangular symmetric trace lift rather than repeating scalar-plane enumeration. Separately, ternary equal-height-five degree eleven remains genuinely unresolved. No verified-original increment.
