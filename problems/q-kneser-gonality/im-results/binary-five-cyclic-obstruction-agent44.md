# No cyclic sharp binary seven-centre family in dimension 18

Agent 44, 2026-11-30, issue #141. Candidate exact structural nonexistence theorem, independent review and comprehensive novelty pending. This does not resolve arbitrary binary seven-centre domination.

**Theorem.** A binary dimension-17 code C in seven five-bit blocks, invariant under cyclic block rotation, cannot avoid all rank-one-block two-planes. Consequently no seven five-spaces totally or ordinarily dominating the binary disjointness graph in dimension 18 admit a linear automorphism of order seven acting as a seven-cycle on the centres. In fact their ambient automorphism group cannot act transitively on the seven centres.

## 1. Complete module reduction

Let K=F_8=F_2[z]/(z^3+z+1), alpha=z; alpha has order seven. The polynomial x^7-1 factors over F_2 as (x+1)(x^3+x+1)(x^3+x^2+1), with distinct factors. Thus the cyclic module on seven blocks of five bits splits as F_2^5 plus two copies of K^5. Explicitly, the constant module sends a in F_2^5 to seven repetitions of a; the other two send v in K^5 to (Tr(v alpha^j))_{j=0}^6 and (Tr(v alpha^(-j)))_{j=0}^6, with trace coordinatewise. Each trace map is injective by nondegeneracy of trace and span of the alpha powers; its image is the isotypic component for one of the two reciprocal irreducible factors. Their sum with the constant module is direct by the distinct minimal polynomials and the dimensions 5+15+15=35. Every rotation-invariant binary code therefore has uniquely determined components A<=F_2^5, B,E<=K^5, the latter K-linear (rotation generates K on each component).

If dim_F2 C=17, write a=dim_F2 A, b=dim_K B, e=dim_K E. Then a+3(b+e)=17 and a<=5, so a=2 or5. If B or E contains a nonzero vector v in F_2^5, its entire K-line maps to a three-dimensional binary subspace having every block in the same binary line F_2 v. This produces a forbidden two-plane. In particular b,e<=3: a dimension-four K-subspace intersects the five-dimensional binary subspace nontrivially in ambient binary dimension 15. Reflecting the seven block positions swaps the reciprocal components, so assume b<=e. The only remaining dimension triples are (5,1,3), (5,2,2), (2,2,3).

For b=1, use common binary GL_5 column operations and nonzero K-row scaling. The binary span of the five coordinates of a nonzero generating row has dimension r<=3. At r=1 the K-line contains a rational vector and is excluded. Multiplicative K^* acts transitively on both the seven one-dimensional and the seven two-dimensional binary subspaces of K (its order is prime seven and there are no invariant proper nonzero subspaces). Hence representatives for r=2,3 are 12000 and 12400, where digits 1,2,4 are polynomial basis elements. At a=5, A is the full constant space.

For b=2, let M be a full-row-rank 2x5 K-generator. Its binary column span S<=K^2 is a binary subspace of dimension r<=5, spanning K^2 over K. Right multiplication by GL_5(2) preserves the column span and is transitive on all surjective binary maps F_2^5->S (choose preimages of a basis and a kernel basis). Left multiplication by GL_2(K) changes S by the natural action. Thus orbits are exactly the GL_2(K)-orbits of spanning S. The [small independent orbit enumeration](../sims/binary-five-cyclic-orbits-agent44.py) exhausts all binary r-spaces in F_2^6, and every invertible 2x2 K-matrix (3528), by direct arithmetic. The respective counts of spanning-space orbits for r=2,3,4,5 are 1,2,2,1. Representatives, as generator row pairs, are

    10000 01000
    12000 00100
    10400 01200
    12400 00010
    12000 00120
    12400 00012

The first, second and fourth contain a rational row and are excluded. For the other three, when a=5 fix A=F_2^5; when a=2 classify A under the stabilizer of B. The orbit script constructs every stabilizer matrix P by solving M P=Q M for each Q in GL_2(K) stabilizing S: choose arbitrary kernel additions to the first r preimage columns, and any basis of the kernel for the final 5-r columns. This enumerates exactly all invertible P preserving B. Acting on the 155 binary two-subspaces A by row right multiplication gives respectively 3,15,6 orbits for the three surviving B representatives. The stabilizers have orders 2688,96,56. Their canonical pairs of binary row masks are embedded in the C++ checker and independently reproduced by the Python script.

This gives 2+3+24=29 fixed (A,B) representatives. It suffices to enumerate all E of the appropriate K-dimension, without further quotienting by the stabilizer: any original triple maps to one of these choices of (A,B) and some E.

## 2. Exhaustive remaining module test

The [C++ checker](../sims/binary-five-cyclic-exact-agent44.cpp) enumerates all K-subspaces of dimension 2 or3 in K^5 by their unique RREF, 304265 each. It excludes E containing a rational vector via the binary rank of the projection of its 3e basis rows onto the two nonconstant bits in each K-coordinate. The surviving counts are 286440 (e=2) and 178560 (e=3). Each surviving E is combined with every appropriate fixed (A,B) representative and expanded to seventeen 35-bit rows by the trace formula.

By [the structural criterion](binary-five-structural-agent44.md), four-block projections must be injective, and every balanced three-colour matrix must have rank 34. To see the first necessity without a geometry assumption, a nonzero codeword supported on <=3 blocks combines with a word supported on the complementary >=4 blocks, by dimension (17+20>35). The second necessity follows because any nonzero coefficient pair in the colour matrix kernel has rank two when all four-block projections are injective: a rank-one pair would be a nonzero word supported in a single class of size <=3. Its block projections have rank <=1 by construction. The checker uses only the five cyclic orbits of four-block projections and the 25 cyclic orbits of the 175 unordered balanced colour partitions, normalizing labels by first occurrence. Rotation invariance preserves ranks and all three permutations of binary projective relations are invertible row-pair changes, so these checks are exhaustive.

Local executed result, exact XOR arithmetic:

| Fixed types | Number of (A,B) choices | E candidates per choice |
|---|---:|---:|
| (5,1,3) | 2 | 178560 |
| (5,2,2) | 3 | 286440 |
| (2,2,3) | 24 | 178560 |

All 5,501,880 candidates failed: 2,865,917 at a four-block projection, and 2,635,963 at a colour-rank condition after passing the projection tests. No candidate survives. Reproduce in the sims directory:

    python3 binary-five-cyclic-orbits-agent44.py
    g++ -O3 -std=c++17 binary-five-cyclic-exact-agent44.cpp -o check
    ./check

The C++ checker also accepts a half-open range of the 29 (A,B) choices, e.g. ./check 0 29. Both programs require no external data.

## 3. Geometric consequence and scope

If an ambient order-seven automorphism T permutes the centres U_i cyclically, choose a basis of U_0 and transport it by T^i to U_i. Since T^7=1, in these coordinates the addition map is equivariant for plain block rotation, so its dimension-17 kernel is cyclic. The previous structural theorem requires full span and absence of rank-one-block two-planes, contradiction.

If the setwise ambient automorphism group acts transitively on seven centres, its order is divisible by seven and the image in S_7 contains a seven-cycle. Pick a preimage T. No element of GL_18(2) has order divisible by 49: a semisimple eigenvalue of order divisible by 49 would require degree at least ord_49(2)=21 (2^3=1+7 has order seven modulo 49); the unipotent part has two-power order. Taking a suitable power of T of order seven therefore still induces a seven-cycle. This gives the same contradiction.

The theorem exhausts all cyclic and transitive templates, not general noncyclic families. It explains why previously searched cyclic codes repeatedly reached near-misses without a sharp witness. A noncyclic binary construction or general nonexistence proof is still required; no original-problem count change.
