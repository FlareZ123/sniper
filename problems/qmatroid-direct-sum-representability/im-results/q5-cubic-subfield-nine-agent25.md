# Four height-two blocks in degree nine over GF(5): cubic-subfield obstruction

Agent25, 2026-12-07. Independent review and priority check pending. This is an exact restricted negative result, not a proof of the unrestricted quinary degree-nine case.

**Theorem.** Let F=GF(5), K=GF(5^9), E=GF(5^3). A compatible quadruple of two-dimensional F-pencils in K cannot have a pencil which is a scalar multiple of an F-plane in E. In particular four U_{1,2}(5) summands represented in degree nine, if they exist, require four full-degree ratios.

## 1. Complete reduction

For each pencil rescale a basis vector to 1 and write its normalized basis as (1,r), r not in F. Two pencils are scalar equivalent precisely when r is in the same PGL_2(F) orbit: changing a basis induces a fractional linear change, and conversely. Compatibility requires that the four classes are distinct. If two classes coincide, align them, then scale each of the two others to contain 1; the sum has dimension at most four, a forbidden carrier.

Every r in K minus F has degree 3 or 9. Its stabilizer in PGL_2(F) is trivial since a nonidentity fractional linear transformation has a nonzero fixed-point polynomial of degree at most two. Therefore there are (5^9-5)/120=16,276 classes. Exactly one is the cubic-subfield class since (5^3-5)/120=1. Fix it as A. The simultaneous fifth-power Frobenius preserves compatibility, fixes A, and permutes the other classes. Give the classes deterministic increasing representative indices (least coefficient integer). For a hypothetical compatible family choose the simultaneous Frobenius power for which the sorted indices b<c<d of the other three classes form a lexicographically least triple. Then b must be a minimum index of its Frobenius orbit: otherwise a smaller Frobenius image of b would force a smaller first component of the sorted triple. Enumerate these possible b and all c<d greater than b, omitting A. This covers every orbit, although some tuples may be enumerated more than once. The count 1,813 for b is obtained by exact orbit enumeration.

## 2. Aligned-cut certificate

The necessary condition used here is the same as in [the quaternary cubic-subfield census](aligned-cut-quaternary-nine-agent25.md). For any pair of distinct classes A,B choose slopes a,b, with the rescaled planes span_F(1,a) and span_F(1,b), and put W=span_F(1,a,b), dimension three. In K/W, for each other class R define the set L_R of projective lines of nonzero products w s modulo W, for nonzero w in W and slope representatives s from R. If any product is zero modulo W, the class is invalid for this cut: the corresponding scaled plane already lies in W, and the remaining pencil can be scaled to meet W at 1, giving a four-dimensional carrier. If L_C and L_D intersect then some nonzero w_c,w_d and slopes c',d' give equal projective lines; W+F w_c c' contains all four rescaled planes. In either case the family cannot be compatible. This is a sufficient certificate of incompatibility and does not assume the converse.

Only six slopes need to be tested for each class with representative r: r and 1/(r-i), i in F. Indeed every basis-change slope differs from one of them by an invertible affine change s -> u s+v over F, which does not change the line of w s modulo W or its zero status. Only 31 representatives of the projective points of W are needed. All slope choices of the aligned pair may be made independently. The code tests the first aligned cut, then all 36 slope combinations for the same pair on the survivors, and if needed the other five pair choices as well. A final survivor would be reported as unresolved; zero survivors exhaustively excludes the specified families.

## 3. Exact implementation and execution

[Source](../sims/cut9_q5_agent25.cpp), git blob 610f9adffe5ac3ab3707dbd5c96da116131c306d. The coefficient integer is base 5, least significant digit constant. The program finds modulus X^9+X^2+2X+3 (low coefficient code 38), verifies that multiplication by X cycles exactly once through all 1,953,124 nonzero residues, and builds inverse exponent and logarithm tables. A full nonzero multiplicative cycle certifies the field property without needing a probabilistic primality or irreducibility test. It asserts 120 distinct images for each normalized PGL orbit. The unique subfield class has index 9201 (representative 121305); the fifth-power cube fixes it.

Gaussian elimination on the aligned basis 1,a,b computes the exact quotient map to six free base-5 coordinates; the coefficientwise addition tables operate on three-digit chunks. The quotient has (5^6-1)/4=3,906 projective lines, numbered by making the first nonzero coordinate 1. Its zero element is separate. A 64-word bitset records these lines, or an invalid-class flag; the first eight words are cached separately to accelerate disjointness. All arithmetic is integer arithmetic; vectorized and scalar branches calculate the same bit intersections. The two stages after the first cut only retest surviving pairs. Neither search heuristics nor probabilistic rejection are used.

Compile (assertions enabled) and run the five half-open index intervals:

    g++ -O3 -std=c++17 -march=native cut9_q5_agent25.cpp -o cut9_q5
    ./cut9_q5 0 10
    ./cut9_q5 10 410
    ./cut9_q5 410 830
    ./cut9_q5 830 1290
    ./cut9_q5 1290 1813

Exact local results:

| b interval | Candidate pairs c,d | After first cut | After second cut | Final survivors | Cuts |
|---|---:|---:|---:|---:|---:|
| [0,10) | 1,323,401,845 | 58,342 | 23 | 0 | 28 |
| [10,410) | 51,490,828,210 | 2,288,316 | 858 | 0 | 1,124 |
| [410,830) | 50,441,943,107 | 2,240,810 | 928 | 0 | 1,189 |
| [830,1290) | 49,662,066,887 | 2,205,480 | 858 | 0 | 1,265 |
| [1290,1813) | 41,992,112,631 | 1,864,331 | 760 | 0 | 1,402 |
| Total | 194,910,352,680 | 8,657,279 | 3,427 | 0 | 5,008 |

Every run returned PASS and exit status 0. The total counts symmetry-reduced candidate tuples, including those rejected by a shared invalid class; it is not the number of individually materialized quadruples or distinct Frobenius orbits.

## Scope

Together with the independent analytic proof in [subfield-nine-allq-agent25.md](subfield-nine-allq-agent25.md), the cubic-subfield obstruction now holds for q=4, q=5 and q>49 (and for q=2,3 via the earlier entire degree-nine exclusion). The unrestricted q=5 degree-nine and degree-ten cases remain open. The census is exact executable C++, not an end-to-end Lean kernel proof. No original-solution count increment is claimed.
