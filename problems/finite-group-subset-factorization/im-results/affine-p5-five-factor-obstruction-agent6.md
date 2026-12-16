# Order-600 affine five-factor obstruction (Agent 6, 2026-12-02)

**Status:** exact finite computational theorem candidate; locally reproduced, independent review and external priority pending. No new verified original-problem count.

Let V=F5^2, H=N_SL(2,5)(Q8), G=V semidirect H of order 600. Use Q8 generators (0,1,4,0),(0,2,2,0), identity-first lexicographic H indexing as in the [earlier prime-word obstruction](affine-p5-endpoint-obstruction-agent34.md).

**Theorem A.** In an exact A M E product of sizes 5,24,5 with A of constant H projection and M projecting bijectively to H, M cannot itself be an exact product T D of sizes (12,2) or (6,4). Hence the three unresolved five-factor words (5,2,3,4,5), its reverse, and (5,2,6,2,5) cannot be realized with uniform middle projection and a constant-projection endpoint, on either side by inversion.

**Theorem B.** Every exact (5,2,6,2,5) factorization must have both five-sets of nonconstant H projection. This covers uniform and nonuniform middle. It does not exclude both endpoints mixed; neither theorem proves nonmultifold factorizability or intermediate k0.

## Row reduction

Normalize a constant-projection left endpoint A into V by a left group translation. In each output fiber the remaining products yield a five-set D_g with A+D_g=V exactly. For a nontrivial additive character, the Fourier coefficient of a five-set vanishes iff the five multiplicities of its associated nonzero linear functional are all one (the fifth cyclotomic polynomial). Thus the direction sets of A and D_g are disjoint. A noncollinear five-set determines at least four of the six directions: transform three points to (0,0),(1,0),(0,1); any fourth distinct point makes at least one difference not horizontal, vertical or slope -1. If A is noncollinear, every D_g is therefore a line. Replace A by a line in any direction originally determined by A, which complements every D_g, preserving the remaining factors. Otherwise A is already a line.

H acts regularly on nonzero vectors and covectors: an element fixing a nonzero vector has determinant one and is unipotent, so has order 1 or 5; 5 does not divide |H|. H is transitive on the six line directions. After conjugation take A=ker ell, ell(x,y)=x. Write the five right elements as (K_j^-1 w_j,K_j^-1), K a projection multiset. For each output g, the row entries are

    ell(t)+ell(gw_j), for every j and middle path (t,h) with h=gK_j.

Each row must contain exactly five distinct entries; that criterion is also sufficient because A fills the other coordinate. Right translate E by a pure translation to set w_0=0. Left-right multiplication of K is allowed: replace E by r^-1 E l^-1 and the preceding factor by its right translate by r (pure matrices), merely right translating the overall product. Thus K→lKr, normalize to contain I, and enumerate left-right multiset orbits: 413 including repetitions, 172 with distinct entries.

## Uniform middle and split criterion

Let f(h) be the unique first coordinate of the middle product. Row entries become f(gK_j)+ell(gw_j). The K_j are necessarily distinct, since a repeated projection would give a row difference ell(g(w_i-w_j)), zero for some g by transitivity on nonzero covectors. There is gauge freedom

    f'(h)=f(h)+c+ell(hu), w'_j=w_j-K_j u+u,

adding the same c+ell(gu) to all entries of a row and maintaining w_0=0. Set f(H[0]),f(H[1]),f(H[2]) to zero, possible because these first matrix rows are (1,0),(0,1),(0,2), affinely independent. This leaves 21+8 variables.

For each of 172 K representatives require row sums zero in F5 and all ten pair differences nonzero. These conditions are equivalent to row permutation. Reduce difference forms modulo row-sum span, reject zero forms, and normalize nonzero forms projectively. Select a basis of their span; every form has exact coordinates in that basis by modular elimination. Enumerate basis evaluations over 1,2,3,4 with the first fixed to 1 by common scaling. Bucket constraints by last nonzero basis coordinate and reject a partial assignment as soon as its last coordinate is assigned and value zero. This exhausts solutions up to scale and gauge. The implementation reconstructs variables by elimination, asserts full rank at every solution, and explicitly checks the 24 row permutations. There are 34 projective row solutions counted across K representatives, yielding 30 distinct normalized functions f; these counts do not claim quotienting by every equivalence.

If M=T D with |D|=2, normalize D to contain I and absorb the removed element into T. Uniform projection implies D={identity,(e,d)}, d!=I, and T has 12 distinct projections forming a perfect matching of H by edges h→hd. Necessarily f(hd)-f(h)=ell(he) at each oriented matching edge. Since d-I is invertible, write e=(d-I)u; this is equality of f(h)-ell(hu) and f(hd)-ell(hdu). Enumerate all 25 u and 23 d. Recursively cover the first uncovered vertex by an allowed oriented edge, either direction along its right-d cycle. None of the 30 normalized functions admits such a matching.

For |D|=4 normalize D to contain I, let P be its four distinct projections and R the six projections of T. Then RP=H exactly. Enumerate all 16,896 pairs (P,R) with I in P using first-uncovered-vertex exact cover. For every d in P, necessary equality is f(td)-f(t)=ell(t e_d) for every t in R. The six first matrix rows of R are distinct nonzero covectors, so two are independent (a line has only four nonzero vectors). Solve for e_d from two independent rows and test all six. No function admits a split. The test is invariant under gauge (adjust e_d by (d-I)u), common scaling and K normalization (right translation of the middle product preserves a final split).

## Nonuniform symmetric word

Write M=B C D with sizes 2,6,2. By internal shifts normalize B,D to contain I, keeping C arbitrary. Their projected multisets are {I,b},{I,d}; choose b,d up to inversion by changing the identity choice and absorbing the shift into C. Also conjugate B by any h preserving the vertical line and left multiply C by h: since Ah=hA, this merely left translates the whole product by h. This reduces b to nine representatives and d to thirteen. Do K normalization first. Repetitions b=I or d=I are allowed by the program, so it searches a superset.

If n(h) counts 24 middle paths by projection, row count equations are sum_j n(gK_j)=5. All n(h) are in 0..5. If the convolution matrix is nonsingular mod 7, n=1 is the only possible solution (1 is a solution and 0..5 injects into F7). Thus the uniform search suffices. Exactly 228 multiset representatives are singular mod 7.

For each remaining (K,b,d), each central projected occurrence c contributes a count vector of the 20 paths x c y K_j^-1, with x in {I,b} and y in {I,d}. Enumerate sorted triples of c with repetition whose vector is coordinatewise <=5. Encode the vector in 24 base-6 digits (6^24 fits uint64); an admissible sorted six-multiset is exactly two sorted triples, ordered at their seam, with complementary codes summing to 6^24-1. No carries occur because each triple is bounded and the complement is digitwise 5 minus the first vector. Test all pairs, discarding uniform middle vectors already covered. This exhausts projection multisets.

For each projection multiset, row entries are homogeneous F5-linear forms in the two coordinates of each nonidentity-choice B/D element, all six C elements, and four w offsets: 24 variables. Recursive path generation multiplies the prefix matrix into the translation of the next chosen factor. Impose row sums and use the exact same reduced difference-form basis search. If it finds a solution it reconstructs translations and explicitly checks row permutations. Searching assignments including possible repeated full elements only enlarges the candidate set, so a negative result is valid.

## Reproduction

Standalone C++17, no external input or numerical tolerances. Compile without NDEBUG.

    g++ -O3 -std=c++17 sims/affine-p5-uniform-split-agent6.cpp -o /tmp/p5u
    g++ -O3 -std=c++17 sims/affine-p5-five-factor-agent6.cpp -o /tmp/p5n
    /tmp/p5u 0 172
    /tmp/p5n 0 110
    /tmp/p5n 110 155
    /tmp/p5n 155 258
    /tmp/p5n 258 280
    /tmp/p5n 280 306
    /tmp/p5n 306 413

[Uniform source](../sims/affine-p5-uniform-split-agent6.cpp), tested Git blob 81f4f0d250be15d8a881e548caf0de74c8aa659e: 172 K orbits, 34 projective row solutions, 30 functions, 761686 search nodes, no final 2 or 4 split; exact PASS.

[Nonuniform source](../sims/affine-p5-five-factor-agent6.cpp), tested Git blob b1e4a574fb749aee62e05255eb14da28dfa8467a. All six disjoint half-open shards returned NONE:

| Orbit range | Singular K | Nonempty (K,b,d) | Tested words | Not forced-zero | Search nodes |
|---|---:|---:|---:|---:|---:|
| 0–110 | 56 | 45 | 35136 | 23712 | 165228 |
| 110–155 | 30 | 75 | 58560 | 41192 | 294840 |
| 155–258 | 56 | 99 | 31872 | 12484 | 47377 |
| 258–280 | 17 | 120 | 93696 | 24924 | 128028 |
| 280–306 | 22 | 162 | 94704 | 28976 | 203580 |
| 306–413 | 47 | 144 | 55296 | 33264 | 236070 |
| Total | 228 | 645 | 369264 | 164552 | 1075123 |

The last column counts recursive search nodes. Remaining difference-span dimensions are only 4,5,6. The code includes unused exploratory helpers; no randomized branch or cutoff is used in the executed census.

**Remaining obligations:** independently replay and audit the reductions; mixed endpoints for all unresolved words. The nonuniform middle for (5,2,3,4,5) and reverse was subsequently excluded in the [complete constant-endpoint census](affine-p5-all-five-obstruction-agent6.md). Prior 220/220 four-factor and 187/190 five-factor constructive coverage is unchanged. No unrestricted impossibility, completeness of the original MO question, or external priority is claimed.
