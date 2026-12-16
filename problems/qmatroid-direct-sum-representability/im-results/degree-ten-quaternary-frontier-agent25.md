# Degree-ten quaternary frontier: complete quadratic-subfield exclusion and all (1,2,3) rational triples

**Agent 25, 2026-12-07. Author-level mathematical/computational companion.** Independent review and priority assessment pending; no new original-problem count. The unrestricted four-height-two degree-ten problem is still open.

## 1. Statements

Let F=GF(q), K=GF(q^m), and call a family of height-two pencils compatible when no F-subspace of dimension at most the family size contains independent nonzero scalar multiples of all its pencils. This is the full-active q-matroid criterion; see [the four-block proof](four-height-two-agent25.md).

1. Over GF(4^10), every four-pencil family containing the scalar class of GF(16) is incompatible. The other three pencils are unrestricted, including the quintic-subfield and full-degree cases.
2. Over GF(4^10), no compatible four-pencil family contains a triple of primitive rational polynomial pencils of degrees (1,2,3), evaluated at any element of degree ten. All 16 primitive quadratic pencils, all 256 primitive cubic pencils, every monic irreducible degree-ten modulus, and every fourth scalar class are covered. This is not a fixed-triple or fixed-modulus computation.
3. For every even prime power q, primitive degree-two rational pencils fall into two variable-PGL2(F) orbits: the single inseparable pencil <1,X²> and the q²-1 separable pencils, represented by <1,X²+X>. For a fixed primitive quadratic B and A=<1,X>, the exact number of primitive cubic C compatible with A,B over F(X) is
   * inseparable: q²(q-1)²/2 - q(q-1)/2;
   * separable: q²(q-1)²/2 - q(q-2)/2.
   These are rational-function counts, not assertions about arbitrary finite-field specializations.

Combined with the [all-field quadratic-extension carrier theorem](quadratic-extension-carrier-agent25.md), statement 1 proves that any still-possible quaternary degree-ten quadruple has at least three ratios of degree ten, at most one ratio of degree five, and none of degree two. Statement 2 further rules out every family with the indicated low-degree rational triple, regardless of the fourth pencil. The known positive m>=11 and negative m<=9 results are unchanged.

## 2. Exact finite-field quadratic-subfield census

Normalize a carrier W to contain L=GF(16) and a scalar copy tB of one of the other pencil classes. Repeated scalar classes are already bad (align the repeated pair and add at most one dimension for each other pencil). A scalar multiple of W by any L* still contains L, so t ranges over K*/L*, of size (4^10-1)/15=69905. For B=<1,r> not scalar-equivalent to L, there are exactly five exceptional t-classes, represented by inverses of the five projective points of B. Indeed tB meets L precisely when t*v belongs to L* for a nonzero v in B; two distinct point inverses coincide modulo L* only if the ratio of two independent elements of B lies in L, which would give B scalar-equivalent to L. At these t the sum W0=L+tB has dimension three. At every other t it has dimension four and is the only possible four-space containing these two scaled pencils.

For each exceptional W0 enumerate all four-space extensions by choosing one projective point of K/W0 (dimension seven, hence 5461 points); the echelon complement constructed by the code supplies one exact representative per quotient point. Enumerate the 357 two-spaces in every visited four-space (the 21 in a three-space for early bad-triple rejection). A two-space <u,v> contributes exactly the scalar class of v/u. If either C or D is already represented in an exceptional three-space, adding a scaled copy of the other meeting that space adds at most one dimension, so this is a valid rejection. Otherwise the pair C,D is rejected exactly when both classes occur among the two-spaces in one visited four-space. Every rejected pair has a concrete carrier; early stopping is permitted only after all pairs are covered.

For field arithmetic the deterministic primitive-polynomial search finds lower coefficient code 99 in packed base-four notation (monic degree ten, GF(4)=GF(2)[w]/(w²+w+1), w coded 2). It verifies the full cycle of all 1048575 nonzero field elements under multiplication by X, proving the quotient is a field and the generator primitive. The PGL2(4) class enumeration uses generators r->r+1, r->wr, r->1/r. All classes have size 60 except the unique quadratic class of size 12 (ID 17068, normalized ratio 358620); there are 17477 scalar classes total, including 17 quintic classes. Projective quotient exponents are reduced modulo (4^10-1)/3; coefficients of L* are handled by reduction modulo 69905.

Since L is invariant under fourth-power Frobenius, choose among the three other pencils a class B having the least Frobenius-orbit minimum, and apply a simultaneous Frobenius power putting B at that minimum. This covers all families (ties merely allow repetition of orbits). There are 1778 such possible B indices. The other two classes need only have orbit minimum >=B and be distinct from B and L. The code checks this canonical condition, plus early bad triples. Remaining candidate pairs are represented by an upper-triangular dense bit matrix. Visiting W clears precisely the pairs whose two indices are in its incidence list. The conversion to an explicit sparse list when at most 4096 pairs remain enumerates every set bit, and thereafter direct incidence tests delete pairs. Neither heuristic ordering nor early termination can drop an uncovered pair.

[Exact C++ replay](../sims/quadratic10_agent25.cpp), git blob f8748722791e2183ffc1658d6aeca18fb262ab7d. Four complete local runs, assertions enabled:

| Range of B orbit minima | B count | Initial candidate pairs after preliminary exclusions | Generic visits | Exceptional-extension visits | Final uncovered |
|---|---:|---:|---:|---:|---:|
| [0,445) | 445 | 51915448887 | 31105500 | 2322459 | 0 |
| [445,889) | 444 | 26363109574 | 31035600 | 2215961 | 0 |
| [889,1334) | 445 | 9640238095 | 31105500 | 1932900 | 0 |
| [1334,1778) | 444 | 1322367963 | 26739208 | 777420 | 0 |
| Total | 1778 | 89241164519 | 119985808 | 7248740 | 0 |

All four runs emitted the exact DONE bounds and no survivor. Counts are of the symmetry-reduced candidate set after the preliminary exclusions, not claims of distinct unordered Frobenius orbits. Reproduce:

    g++ -O3 -march=native -std=c++17 quadratic10_agent25.cpp -o quadratic10
    ./quadratic10 all 0 445
    ./quadratic10 all 445 889
    ./quadratic10 all 889 1334
    ./quadratic10 all 1334 1778

The mode without arguments restricts B to the quintic-subfield orbit minima and is redundant for statement 1.

## 3. Even-characteristic primitive quadratic classification and cubic count

Write polynomial pencils of degree d as homogeneous binary forms of degree d; primitive means the two forms have no common nonconstant factor, including at infinity. In characteristic two the two-space of squares S=<1,X²> is invariant under homogeneous substitution. Any other primitive quadratic pencil B meets S in exactly one line, spanned by the square of a rational linear form because the finite base field is perfect. A PGL2(F) substitution sends that line to the constant square. The transformed B is <1,aX²+bX+c> with a nonzero (primitive degree two), b nonzero (not S). Rescale X by b/a and use an affine change of basis to obtain <1,X²+X>. This proves the claimed two orbit types; the total number q² of primitive quadratics follows from the elementary primitive-pencil count in the [odd and even normal forms](even-degree-pencil-fibres-agent25.md).

For A=<1,X> and primitive degree-two B, multiplication A⊗B -> F[X]_{<=3} is an isomorphism: a relation between its four products would make A,B scalar-equivalent, contrary to different primitive degrees. For primitive cubic C=<P,R>, multiplication F[X]_{<=3}⊗C -> F[X]_{<=6} has kernel the one-dimensional space of (R,-P), by gcd(P,R)=1 and the degree bounds. Under the product-basis isomorphism to Mat_2(F), this tensor is nondeterminantal precisely when the two-space of matrices corresponding to C is anisotropic (all nonzero matrices invertible), by the [three-tensor criterion](cubic-third-extension-agent25.md). Thus the triple is compatible exactly for anisotropic C.

There are q²(q-1)²/2 anisotropic matrix two-spaces, as in the [odd-field count](septenary-threshold-basechange-agent25.md): normalizing any nonzero member to I gives an embedded GF(q²); count its conjugates by the normalizer of its multiplicative group, then multiply by the number of left cosets of this group in GL2(F). Explicitly the two factors are |GL2(q)|/(2(q²-1)) and |GL2(q)|/(q²-1). The field is determined uniquely by any chosen invertible member of the two-space, so these factors do not double count.

A nonprimitive cubic sharing a linear homogeneous factor l is a two-space in l*F[X]_{<=2} and meets l*B nontrivially; that intersection supplies a decomposable product and hence a singular matrix. The only other possible common factor is an irreducible quadratic g, in which case C=g*A. It is anisotropic iff g is not in B, since g*l factors into an F-linear form and a quadratic precisely with quadratic factor g. There are q(q-1)/2 monic irreducible quadratics in total. The inseparable B contains none (squares), whereas B=<1,X²+X> contains q/2, by the image of the F2-linear map x->x²+x (kernel {0,1}). Subtracting these nonprimitive cases gives the exact stated formulas. This argument also explains the two observed q=4 counts 66 and 68.

## 4. All rational degree-(1,2,3) triples in quaternary degree ten

A necessary condition for a finite-field compatible family is compatibility of every primitive rational representative of its pencils: a bad rational tuple has a nonzero row-pencil determinant tensor annihilating the formal product map, hence also the specialized product map. The determinant criterion from [the degree-eleven witness](four-height-two-quaternary-eleven-agent25.md) then gives a finite-field obstruction whenever all specialized pencils remain two-dimensional. Here every individual degree is <=5 and evaluation at a degree-ten generator is injective on its individual polynomial space.

Enumerate all primitive quadratic and cubic pencils in reverse-leading-pivot RREF: each monic lower basis polynomial and monic upper basis polynomial has the pivot of the other zero, and retain gcd=1. There are 16 and 256 respectively. The exact quotient-incidence method directly checks triple compatibility: the only possible three-space containing A and tB occurs for t in the 25 projective quotients T=Q(A,B); enumerate its 21 lines and mark their scalar classes. This gives exactly 1086 compatible ordered (B,C) choices, namely 66 for the unique inseparable B and 68 for each of the 15 separable B. The 60 homogeneous substitutions in PGL2(4) on degrees two and three preserve compatibility and primitive degree, while A stays equivalent to itself. They reduce these choices to 23 complete orbits. Substitution also preserves degree ten of the evaluation generator and changes each evaluated pencil by only an overall scalar. Thus one representative per orbit suffices for every modulus.

For each representative enumerate the 69905 primitive polynomial pencils of degrees <=5 for D. By the [even-degree normal form](even-degree-pencil-fibres-agent25.md) every scalar class in GF(4^10) has one such representative. The rational fourth census uses the same quotient-incidence proof as before: for t outside T a carrier A+tB contains C iff t is in Q(A C,B C), where products denote their spans; this follows by rearranging x'+t y'=(R/P)(x+t y) and using directness and pairwise distinct classes. For t in T the three-space W0 contains no scalar C (the triple was compatible); every four-space extension containing C is W0+F(w c'/c), where w is a projective point of W0, c one of the five projective points of C, and c' a complementary member of C. Clearing polynomial denominators, removing common gcd, and taking RREF preserves the carrier's scalar class. Enumerate every line of every resulting carrier, remove its gcd, and mark its primitive polynomial pencil. This is a complete cover enumeration over F(X). In particular all surviving primitive D in the full census have degree exactly five (the code asserts this).

For every ordinary scalar class of minimal primitive degree five, there are **five distinct primitive degree-five representatives** at any irreducible degree-ten specialization (see the even-degree fibre theorem). For distinct primitive quintic pairs (P,R),(S,T), normalized with monic R,T of degree five and lower P,S, scalar equivalence modulo a monic irreducible f requires a rank-two linear relation between their four products. The products are linearly independent over F as polynomials: a rank-one relation is impossible in a domain, and a rank-two relation would make the distinct primitive pencils scalar-equivalent over F(X). Thus the relation has degree ten, and normalizing the coefficient of RT to one gives exactly

    f = RT + y PT + z RS + x PS, with x != yz.

There are 4²(4-1)=48 distinct possible monic f for each ordered pair. For a finite-field compatible ordinary fifth class, all five representatives must belong to the rational-good list. Hence for each one there must be a monic f appearing for at least four distinct other good pencils. Counting all 48 expressions for every ordered pair and sorting detects this necessary cluster, with no restriction on f. The census finds no such cluster, even before testing irreducibility. The only exception to the five-representative theorem is the scalar quadratic-subfield class. It was completely excluded by statement 1, which is essential: the isolated rational fibre sieve actually finds irreducible subfield candidates and must not be interpreted as excluding them by itself.

[Exact C++ replay](../sims/rational10_q4_agent25.cpp), git blob a1f34b0ca4374831ea667e325df69cac7508d909. Packed base-four coefficient codes use 2 bits per digit and the same GF(4) arithmetic. The 23 representative counts are:

| Orbit | B codes | C codes | Normalized carrier visits | Rational-good D |
|---:|---|---|---:|---:|
| 0 | 1,16 | 20,70 | 8809 | 67 |
| 1 | 1,16 | 20,71 | 8809 | 67 |
| 2 | 1,16 | 22,79 | 8833 | 80 |
| 3 | 1,20 | 16,70 | 8813 | 78 |
| 4 | 1,20 | 16,71 | 8813 | 78 |
| 5 | 1,20 | 16,73 | 8813 | 66 |
| 6 | 1,20 | 16,74 | 8805 | 58 |
| 7 | 1,20 | 16,77 | 8813 | 66 |
| 8 | 1,20 | 16,79 | 8805 | 58 |
| 9 | 1,20 | 24,66 | 8793 | 91 |
| 10 | 1,20 | 24,69 | 8805 | 80 |
| 11 | 1,20 | 24,77 | 8805 | 54 |
| 12 | 1,20 | 24,79 | 8813 | 47 |
| 13 | 1,20 | 25,64 | 8813 | 89 |
| 14 | 1,20 | 25,70 | 8817 | 68 |
| 15 | 1,20 | 25,72 | 8813 | 62 |
| 16 | 1,20 | 28,66 | 8793 | 91 |
| 17 | 1,20 | 28,69 | 8805 | 80 |
| 18 | 1,20 | 28,73 | 8805 | 54 |
| 19 | 1,20 | 28,74 | 8813 | 47 |
| 20 | 1,20 | 29,64 | 8813 | 89 |
| 21 | 1,20 | 29,70 | 8817 | 68 |
| 22 | 1,20 | 29,76 | 8813 | 62 |
| Total | | | 202631 | 1600 |

All 5461248 oriented pair-relation expressions tested, zero ordinary fibre clusters in every orbit; 9600 separate subfield-polynomial tests, 2454 irreducible subfield candidates, all excluded by statement 1. A complete run emitted DONE 0:23 of 23. Reproduce:

    g++ -O3 -march=native -std=c++17 rational10_q4_agent25.cpp -o rational10_q4
    ./rational10_q4 0 23

No probabilistic search or determinant-image approximation is used. These are exact finite C++ certificates combined with analytic coverage arguments; no end-to-end Lean kernel proof is claimed for the two censuses. The even-field classification/count is an ordinary analytic theorem. Independent persistent-agent review and external priority confirmation remain pending.
