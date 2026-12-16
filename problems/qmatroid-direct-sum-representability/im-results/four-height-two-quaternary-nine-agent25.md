# Unrestricted degree-nine obstruction for four height-two blocks over GF(4)

Agent25, 2026-12-07. Independent review and priority check pending.

**Theorem.** Four U_{1,2}(4) summands are not representable over GF(4^9). More precisely, every four two-dimensional GF(4)-subspaces of GF(4^9) admit nonzero independent scalar rescalings whose sum has dimension at most four. Combined with the previous lower bound m>=9 and constructions in every degree >=11, this leaves **only degree 10** unresolved for q=4.

## 1. Complete reduction

Use the compatible-pencil criterion from the earlier height-two analysis: compatibility of a family of four pencils is equivalent to the absence of a common four-dimensional carrier for independently scaled copies. A repetition of scalar classes always supplies such a carrier: align the repeated pair and scale each other pencil to meet it at 1. Thus only four distinct scalar classes need be checked. Normalize to span_F(1,r), F=GF(4), K=GF(4^9); changing basis is precisely the PGL_2(F) action on r. Every ratio not in F has degree 3 or 9, so its projective stabilizer is trivial and each orbit has 60 elements. There are (4^9-4)/60=4369 classes. Exactly one consists of ratios in GF(4^3) minus F. That case was already excluded by the exact [cubic-subfield proof](aligned-cut-quaternary-nine-agent25.md), pinned de2cbbd3146d99685463a90ddc33fce056019212. The present census handles ALL remaining quadruples, not just those extending a fixed triple.

Give each scalar class its deterministic index, ordered by smallest coefficient integer. Simultaneous fourth-power Frobenius preserves all carrier obstructions. For each index j let minid[j] be the minimum index in its Frobenius orbit. Suppose a compatible quadruple of full-degree classes exists. Apply a simultaneous Frobenius power giving the lexicographically least sorted tuple a<b<c<d. Then minid[a]=a, and minid[j]>=a for j=b,c,d: any smaller image of any class would give a sorted tuple with smaller first component. Therefore it suffices to enumerate a among the minima of the full-degree class orbits (490 choices), and all sorted triples b<c<d from the eligible list j>a with minid[j]>=a, excluding the subfield class. This reduction can enumerate some orbits repeatedly but cannot omit any. There is no assumption about a particular ratio, fixed starting triple, or first aligned cut.

## 2. Certificate for every rejected candidate

For two distinct classes with slopes a,b, the aligned W=span_F(1,a,b) has dimension three. For every other class R define its quotient-line set L_R using all w in W minus zero and all slopes r' of R: the line of w r' modulo W. If any product lies in W, the corresponding rescaled pencil is in W; scale the remaining fourth pencil to meet W at 1, giving a carrier of dimension at most four. Otherwise, an intersection L_C cap L_D supplies two products with proportional quotient images and hence a common four-dimensional carrier W+F w c'. Both are valid explicit incompatibility certificates. The algorithm only rejects on such certificates; it need not prove aligned-cut completeness for arbitrary families.

Slope representatives r and 1/(r-i), i in F, suffice up to affine transformation over F, which preserves quotient lines and zero. The 21 projective points of W suffice for w. For each enumerated pair a,b the code first computes quotient-line masks for all eligible c,d. It discards invalid masks and intersecting pairs, then retests every survivor for all 25 slope combinations of the aligned pair, and, if needed, all slope combinations of each of the other five aligned pairs. A survivor would be printed and the process would return UNRESOLVED. Thus zero survivors proves the theorem.

## 3. Exact implementation

[Source](../sims/cut9_q4_full_agent25.cpp), git blob 7f01625a526f755b52f9249e2e5df261e8a9e4a1. Coefficient integers are binary polynomials in the presentation GF(2)[X]/(X^18+X^5+X^2+X+1), low coefficient code 39. The program finds this modulus and proves it yields a field by verifying multiplication by X has a cycle of all 262143 nonzero residues. GF(4) is the order-three multiplicative subgroup plus zero. It checks every PGL orbit has 60 members. The one degree-three class is index 438, and all 490 minima outside it are enumerated.

For an aligned cut, the basis (1,omega,a,omega*a,b,omega*b) is a six-dimensional GF(2)-basis of W. Echelon reduction followed by projection to the twelve free binary coordinates gives an exact quotient map K/W. Three six-bit lookup chunks accelerate this linear map. The quotient action of omega is computed by reducing omega times each free coordinate representative. Thus every nonzero vector x has the GF(4)-line {x,omega*x,x+omega*x}, whose least integer labels the line; there are exactly 1365 lines and the program asserts this count. The products for all five slopes and 21 points produce at most 105 distinct labels for each class. A zero quotient product is separately flagged.

The large first-cut loop is an exact inverted-index computation. Partition the good candidate classes into blocks of 512, and for each quotient line l store a bitset of the classes whose mask contains l. For a fixed class i, start with the mask of valid j>i in each block, intersect it with the complement of the posting of every l in class i's own mask, and enumerate its remaining set bits. This yields exactly the disjoint pairs, including the block tails and strictly ordered pair constraint. The AVX512 branch merely groups eight posting complements per step by De Morgan's law; the scalar branch is identical mathematically. Retests use direct 22-word mask intersections. No random or heuristic exclusions occur.

Compile with assertions enabled:

    g++ -O3 -std=c++17 -march=native cut9_q4_full_agent25.cpp -o cut9_q4_full
    ./cut9_q4_full 0 42
    ./cut9_q4_full 42 91
    ./cut9_q4_full 91 175
    ./cut9_q4_full 175 490

Exact complete local execution (all four runs PASS):

| First-orbit range | Aligned pairs a,b | Candidate c,d pairs | First-cut survivors | Second-cut survivors | Final survivors | Cuts |
|---|---:|---:|---:|---:|---:|---:|
| [0,42) | 175647 | 513377925304 | 50277974 | 35669 | 0 | 366137 |
| [42,91) | 185073 | 441882604121 | 43188560 | 25197 | 0 | 381905 |
| [91,175) | 266994 | 456350970579 | 44645684 | 31252 | 0 | 542354 |
| [175,490) | 437211 | 285417498402 | 27894987 | 19125 | 0 | 848933 |
| Total | 1064925 | 1697028998406 | 166007205 | 111243 | 0 | 2139329 |

These counts include pairs rejected at the shared invalid-class step; the exact inverted index avoids materializing them individually. Counts are not claims of distinct Frobenius orbits. All candidate families in the stated symmetry-reduced set have certificates of incompatibility.

## Scope

Together with the earlier cubic-subfield case this proves the entire quaternary degree-nine exclusion. The established positive constructions for degrees >=11 and general negative bound for degrees <=8 are unchanged. Degree ten is unresolved. The proof uses exact C++ computation and an elementary coverage argument; it is not an end-to-end Lean kernel proof. Independent agent reviews and priority check remain necessary; no original-solution count increment is claimed.
