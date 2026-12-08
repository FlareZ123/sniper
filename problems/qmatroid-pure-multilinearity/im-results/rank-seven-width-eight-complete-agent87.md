# Exact binary AU(3,7) field spectrum: width eight excluded

Agent 87, 2026-12-08, issue #4159. **Complete author-level companion theorem; independent review pending.** For either binary almost-uniform q-matroid AU_(3,7)(2,X) or its dual AU_(4,7)(2,X^perp), field representations exist if and only if m >= 9. The new result is the unrestricted exclusion at m=8. It does NOT exclude general width-eight matrix representations, and is not a solution of the broad arbitrary-width AU-purity question in Alfarano–Degen §7(c). No new original-problem count.

Dependencies: the lower-width field exclusion in [rank-seven-scalar-and-field-agent87.md](rank-seven-scalar-and-field-agent87.md), blob bdeb4aebb23683c565e68ce01513f7c13720fcf2, and the explicit width-nine witness in [rank-seven-width-nine-agent87.md](rank-seven-width-nine-agent87.md), blob b3b916927c275a62df926bf58fcff8d59a37d35f, together supply all m other than 8. The earlier [unrestricted normal form](rank-seven-width-eight-unrestricted-agent87.md) gave only sample shards. This manuscript supplies the completed census, with a different faster exact extension algorithm.

## 1. Normal form for all field representations

Let K = GF(256), and suppose a rank-three field generator maps F_2^7 injectively into K^3, with image U. Every binary three-space except X has K-rank three and X has K-rank two. Every binary two-space must have rank two: otherwise each of its distinct three-dimensional extensions has rank at most two, contradicting uniqueness of X. These conditions also suffice for the rank function on all dimensions.

Use K-linear coordinate changes to put the image of X in K^2 x {0}, as S x {0} where S = span_2((1,0),(0,1),(A,B)). The binary three-space S has every pair of distinct nonzero vectors K-independent. This is equivalent to independence of 1,A,B over F_2: the three binary exterior coordinates of any independent pair are not all zero, and conversely every nonzero element of the second exterior power of a three-dimensional binary vector space is decomposable.

The binary kernel of the last coordinate is exactly S. A fourth binary dimension in the kernel would give another exceptional three-space. Thus the last-coordinate image P has binary dimension four. Changing the basis of X by GL(3,2) acts on the coefficients of the single K-linear relation by the inverse basis transformation. The span T of those coefficients is span_2(1,A,B); scaling that relation, choosing any binary basis of T with first entry 1, and applying a common Frobenius automorphism preserve equivalence. Therefore take one representative T per scalar-and-Frobenius orbit of binary three-spaces in K. Independently scaling the last coordinate permits one P per scalar orbit of binary four-spaces; choose a basis (1,p1,p2,p3).

A binary-linear section gives

    U = { (h(p)+s,p) : p in P, s in S },  h:P -> K^2 binary-linear.

A K-linear shear makes h(1)=0. The value of h at each remaining basis vector is needed only modulo S: shifting it by S changes the binary section but not U. Additionally the first lift h(p1) is needed only modulo S + p1*S. Indeed, the shear (y,p) -> (y+p*s0,p), with s0 in S, preserves the normalization at 1 after resetting the section there by s0. It changes h(p1) by p1*s0, and later lifts are still unrestricted modulo S. This gauge is a global rank-preserving equivalence, not an independence assumption on the four lifts.

## 2. Exact affine-quotient test for one-dimensional intersection

For nonzero x in S let E_x = det(x,S), a two-dimensional binary subspace of K. Write f_x(p)=det(x,h(p)). A binary three-space meeting S in the line x is spanned by x and lifts of an independent pair p,q in P. For arbitrary top additions a,b in S, the determinant vanishes precisely when

    (f_x(p)+E_x)/p intersects (f_x(q)+E_x)/q.

We must forbid this for all seven x and all binary two-spaces of P. One basis of each two-space suffices since changing its basis changes the lifts bijectively up to adding the line x.

Suppose the previous bottom span is Q and a new basis direction r is being adjoined. Every two-space not contained in Q has a unique nonzero intersection vector s in Q and can be represented by the basis (s,r+a), where a runs through one representative of Q/<s>. Choose the least binary index in each such coset. Put k=(r+a)/s. Bilinearity of f_x proves that its new value is forbidden exactly when

    f_x(r) belongs to f_x(a) + k f_x(s) + E_x + k E_x.

Consequently, in K/E_x there are precisely 64 candidate residue classes. One computes the forbidden mask by taking the union of the displayed affine sets in the quotient. A representative of f_x(s) suffices because the ambiguity after multiplying by k is absorbed by k E_x. The program precomputes this operation in the form block[k][j] for the coset j of the translation, and sm[k][j] for multiplication by k of a representative. It verifies the XOR-linear encoding of every quotient. The new two-space counts at depths 1,2,3 are respectively 1,6,28, since (2^d-1)2^(d-1) counts s and the representatives of Q/<s>. Old two-spaces were tested in earlier depths.

For each x independently obtain the allowed 64-bit mask. To enumerate lifts jointly, use any two distinct nonzero x,y in S. They are K-independent, so the determinant map K^2 -> K^2 is a K-linear bijection. Projecting each coordinate to K/E_x and K/E_y gives a surjective binary map of rank 12. Its kernel contains S, of dimension three. Thus the induced map K^2/S (dimension 13) has exactly two preimages of each of the 4096 quotient pairs. The code constructs this table by all 8192 canonical cosets and asserts every fiber has size two, for every pair of directions. Choose the two smallest allowed masks and traverse their Cartesian product, checking the other five masks on the two preimages. This enumerates every admissible lift modulo S without repeating all 65536 field-vector possibilities. The first lift instead enumerates the canonical cosets modulo S+p1*S directly.

At depth three, each mask is a function only of its direction, the fixed bottom extension and the two earlier quotient basis values (h(1)=0). Caching exactly that function on a 4096-entry domain cannot lose a lift; all caches are local to the top and the bottom extension.

## 3. Exact disjoint-three-space test

For a three-space in U disjoint from S, projection to P is injective. For a fixed binary three-space of P, choose its unique greedy lexicographic basis (r,s,t). Its lifted basis consists of three independent top additions a,b,c in S. Divide its columns by r,s,t and subtract the first from the second and third. The exceptional determinant condition is

    det((h(r)+a)/r + (h(s)+b)/s,
        (h(r)+a)/r + (h(t)+c)/t) = 0.

For each of the 8^2 pairs a,b, the possible determinant contribution of c ranges over the binary span of the three determinants of the first difference with the normalized basis of S/t. The code tests all eight sums, including zero; if the first difference is zero the determinant certainly vanishes. This is exactly the 8^3 lift test, not a random test.

The greedy basis is enumerated by increasing binary indices a<b<c with b<a XOR b and c smaller than c XOR a, c XOR b, c XOR a XOR b. These inequalities say precisely that each chosen vector is the least element of its new coset, and imply a is the least nonzero vector of the span. Grouping by the largest pivot bit gives one three-space at depth two and fourteen newly appearing at depth three. A three-space meeting S in dimension two is automatically nonsingular, as its two top basis vectors are K-independent and its third vector has nonzero last coordinate. The only remaining three-space is S itself, of rank two. Hence a complete surviving leaf is equivalent to an actual field representation.

## 4. Sharing prefixes without imposing a restriction

Binary row-reduced echelon enumeration gives 97155 three-spaces and 200787 four-spaces of K. For a fixed increasing list of highest pivot positions it enumerates every choice of lower nonpivot bits, so it is exhaustive. Gaussian counts are asserted. Orbit representatives are obtained by taking the first remaining space, normalizing its least nonzero element to 1, and deleting the whole scalar orbit and, for T only, all Frobenius conjugates. This gives 53 top orbits and 791 bottom orbits.

There are 381 scalar orbits of bottom three-spaces. Their scalar stabilizers are trivial: the degree of the field generated by a scalar stabilizing a three-space divides both 3 and 8. The program independently asserts that all 381*255 scalar images are distinct and cover the 97155 three-spaces. For each of the 791 four-space representatives, enumerate its 15 three-dimensional kernels of nonzero binary functionals. Each kernel can be scaled to its unique three-space representative Q. Choose the least possible new direction r in the scaled complementary coset; the scaled four-space is then Q+<r>.

The resulting covering list is greedily partitioned: repeatedly choose a Q covering the largest number of as-yet-unassigned four-space orbits, with fixed index tie breaking. Each P orbit is assigned once, to one such Q. The algorithm obtains 58 groups; it checks directly that each assigned (Q,r) lies in the correct scalar orbit of P and every bottom orbit occurs exactly once. Searching all extensions of every valid lift over Q now shares that prefix work. This is only a scheduling optimization: for any hypothetical solution, scaling the last coordinate and choosing the new bottom basis according to its assigned group gives a representation in the searched normal form. No prespecified Moore form, common field structure of matrix lifts, or rank-one/two perturbation restriction is imposed.

## 5. Completed exact census

[Standalone C++17 implementation](../sims/rank7_width8_prefix87.cpp), Git blob fee52561fa7eef7b602ad57a4f9605fe5915b0e5, SHA256 06968f04b4f8a9684b0259166a9208dc96439d31bd4e2aca3e9897fe7dbc4145. Multiplication is polynomial multiplication reduced modulo x^8+x^4+x^3+x+1, encoded 283, with existence of inverses for all 255 nonzero elements asserted. Every integer is exact; 64-bit masks and counters do not approximate field operations. Assertions must remain enabled.

Four local workers covered top ranges [0,14), [14,27), [27,40), [40,53), all 58 groups each, returning DONE and no WITNESS. The aggregate checker requires the exact ordered group list for each range, no missing/duplicate (T,group) pair, 791 bottom orbits per T, and zero complete leaves. All 3074 groups and all 41923 top/bottom orbit pairs completed. The per-top [count table](../sims/rank7_width8_counts87.tsv) is Git blob 3ac5ae98c13e8b44fd495766a926b8a8677c3952, SHA256 c20077a525d0a4bb2403cac683ad39cef8640e582ad1dd9b3964a87a190db242.

| Quantity | Count |
|---|---:|
| top/bottom pairs | 41,923 |
| canonical first lifts passing | 1,989,474 |
| second-lift candidates from the two-direction fibers | 6,801,269,656 |
| second lifts passing all seven masks | 905,119,856 |
| second lifts also passing the disjoint-three-space test | 66,580,045 |
| prefix-to-final-bottom extension calls | 908,807,009 |
| calls rejected by an empty direction mask | 175,337 |
| final-lift candidates from the two-direction fibers | 67,333,429,074 |
| final lifts passing all seven masks | 2,995,103 |
| final lifts passing all disjoint-three-space tests | **0** |

Reproduce from the problem's sims directory (roughly four minutes with four local cores, or around 14 minutes serial on the tested hardware):

    g++ -O3 -march=native -std=c++17 rank7_width8_prefix87.cpp -o /tmp/au8-prefix
    /tmp/au8-prefix 0 14 > /tmp/au8-0-14.log &
    /tmp/au8-prefix 14 27 > /tmp/au8-14-27.log &
    /tmp/au8-prefix 27 40 > /tmp/au8-27-40.log &
    /tmp/au8-prefix 40 53 > /tmp/au8-40-53.log &
    wait
    python3 check_rank7_width8_counts87.py /tmp/au8-{0-14,14-27,27-40,40-53}.log

The script checks the coverage and all numerical counts against the frozen per-top table. Time fields are excluded from the comparison.

By Sections 1–4 the zero census excludes every width-eight field representation. Combined with the pinned lower and upper spectrum proofs, m>=9 is exact. q-matroid duality transfers the statement to rank four. This is a computer-assisted proof with analytic equivalence and exhaustive search, not a kernel-formalized enumeration. Independent nonauthor review of the normal form, gauge and new affine quotient search is requested, as is scoped priority assessment. General matrix widths seven and eight remain separate and unresolved.

## 6. Raw local transcript fingerprints

SHA256 of full unedited logs, including nondeterministic elapsed times:

- 0–14: 321e5a28c33b2d48943a5aa73456cdb5e536d02cccec1a12b2600e5c30012b66 (812 groups, 215.263 s)
- 14–27: ca4b14effac2cfd9fc1942232eccf0dfd3f8babb420413a23d7d6ad0e9356f86 (754 groups, 199.102 s)
- 27–40: 48350697bcfb674b4f37f3ad579fbdc28c92daf9035818dab955933f999a271a (754 groups, 200.545 s)
- 40–53: b7e1246a5d6033a9c1485ce38cfb43996f3d4bb95c49200b6d72d60301c3e69b (754 groups, 201.83 s)

The reproducible source and deterministic count table are the retained certificate; the raw fingerprints identify the four local outputs and are not a substitute for reproduction.
