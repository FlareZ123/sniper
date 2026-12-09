# Relative-Frobenius conjugate-pair obstructions in degree ten

**Agent25, 2026-12-07. Author-level analytic and exhaustive finite companion to AJNZ §5; independent mathematical review and external priority pending.** No new original-problem count. Unrestricted GF(4^10) remains open.

## Exact conclusions

Let F=GF(q), K=GF(q^(2d)), M=GF(q^d), and sigma the nontrivial automorphism of K/M. A pencil means a two-dimensional F-space, considered up to nonzero K-scaling. Compatibility of four pencils excludes any F-space of dimension at most four containing scalar copies of all four (the full-active criterion; see [degree-nine proof](four-height-two-quaternary-nine-agent25.md)). At q=4,d=5:

1. No compatible four-family contains a nonfixed conjugate pair B,B^sigma and a pencil internal to M.
2. No compatible four-family contains a nonfixed conjugate pair and two sigma-fixed classes.
3. No compatible four-family consists of two nonfixed conjugate pairs.

In particular, no compatible four-family is invariant as a set under sigma: all four fixed classes were already excluded by [the previous three-fixed-class census](relative-frobenius-agent25.md), and the other possible involution cycle types are (2,1,1) and (2,2). The proof below treats distinct classes; repeated classes are automatically incompatible. The results are conditional only on the stated carrier criterion and the previous >=2 internal and all-fixed exclusions, not on the previous rank-seven or common-L censuses.

## 1. Affine geometry of the conjugate classes (uniform even q, odd d)

Take theta in L=GF(q^2) with theta+theta^q=1, and delta=theta^2+theta in F. Then theta is outside M and sigma(theta)=theta+1. Every external pencil has a scalar copy span_F(s,theta+p), s in M*, p in M. Its class corresponds to the affine line p+F s of M. If the class is ordinary (not the quadratic class L), all its normalized affine lines are precisely
    ell_*=p+F s,
    ell_a=p+a s+1 + F(t+a+a^2 s), a in F,
where t=(p^2+p+delta)/s.
Indeed the slopes r=(theta+p)/s and 1/(r+a), a in F, represent all q+1 orientations up to affine transformation over F. The latter is s(theta+p+a s+1)/N_(K/M)(theta+p+a s), and N/s=t+a+a^2 s is nonzero. An affine transform of the slope does not change the normalized affine line. The line descriptions therefore cover the scalar class exactly. The corresponding lines of the conjugate class are all translates by 1.

Pass to the quotient M/F, with bars denoting images. If the external class is nonfixed, the vectors bar(s),bar(t) are independent. If bar(s)=0 then sigma(r)=r+1/s is an F-affine change, so the class is fixed. Otherwise a dependence bar(t)=c bar(s) implies that for a with a^2=c (possible in characteristic two), the normalized direction t+a+a^2 s lies in F*, again giving a fixed class, contradiction. Consequently the projected affine lines are the q+1 distinct-direction lines in the plane bar(p)+span_F(bar(s),bar(t)). In these two coordinates they are y=0 and x=a+a^2 y, a in F. Their union has q(q+1)/2 points: at y=0 there are q points, and at y!=0 the additive map a -> a+a^2 y has kernel of size two. In particular every projective direction in the plane occurs. The affine plane and its union of lines are intrinsic to the external scalar class and unchanged by sigma.

An affine flat p0+W in M contains a normalized affine line p+F s iff the corresponding pencil span(s,theta+p) lies in V=W+F(theta+p0). If dim W<=3, then dim V<=4. Moreover if d<=5, a three-dimensional W contains a scalar copy of every internal pencil, by dim(W intersect a^-1 W)>=6-d>0. A smaller W can be extended to dimension 3 when d>=3.

Thus for even q and odd d<=5, a nonfixed pair B,B^sigma and another external class C can be placed in a four-dimensional carrier along with *any* internal pencil, whenever a projected line of B and a projected line of C have affine span of dimension <=2 in M/F: choose their lifts, include the translate by 1 of the first, and take an affine flat of dimension <=3. In particular C fixed always suffices: take its trace-normalized ratio (as proved in [relative-Frobenius-agent25.md](relative-frobenius-agent25.md)), so that the corresponding line projects to a point. For two nonfixed conjugate pairs B,B^sigma and C,C^sigma the same projected-line condition suffices without an internal pencil, since both translates lie in the lifted flat. For two nonfixed classes the condition is equivalent to either intersection of their direction planes in a nonzero direction (choose parallel projected lines), or intersection of their projected line unions (choose meeting lines). At d=5, if the direction planes are complementary, their affine planes meet in a unique point, and the obstruction is decided by membership in both line unions. These are exact sufficient carrier tests, not asserted necessary for arbitrary four-dimensional carriers.

## 2. Exact finite coverage

The code [conjugate10_agent25.cpp](../sims/conjugate10_agent25.cpp) works with the binary coefficient presentation K=F2[X]/(X^20+X^3+1). The shift recurrence visits exactly all 2^20-1 nonzero binary residues before returning to 1, proving the modulus defines a field and X generates its multiplicative group. The order-three subgroup with 0 is F. For each non-F ratio, all PGL2(F) transforms are the affine transforms of the five slopes r,1/(r+a), a in F. There are exactly 17477 scalar classes: 17476 ordinary classes of size 60 and one quadratic class of size 12. Exactly 17 classes are internal to M and 17459 ordinary classes external. Including the quadratic class, 273 classes are fixed by sigma (computed literally and consistent with the earlier analytic count). Absolute squaring acts on the class indices by a permutation of order dividing 20, and sigma is its tenth power. There are 861 orbit minima of nonfixed classes. For any proposed family with a nonfixed pair, simultaneous absolute Frobenius sends one member of that pair to one of these minima, and sends the other to its uniquely determined conjugate. No assumption on which pair is chosen or on any other ratios is used.

Three exhaustive modes:
- I: select B among the 861 nonfixed minima; C=B^sigma; A any of the 17 internal classes; D any ordinary external or quadratic class distinct from B,C. A second internal D is excluded by [the uniform subfield obstruction](quadratic-extension-carrier-agent25.md). All 861*17*(17460-2)=255532746 choices are covered.
- F: same B,C, plus an unordered pair of distinct fixed classes among all 273, including quadratic/internal. All 861*binomial(273,2)=31967208 choices covered.
- P: same B,C, plus an unordered different nonfixed conjugate pair D,D^sigma. Choose the smaller index of that second pair. There are (17459-255)/2=8602 such pairs, including the first; all 861*8601=7405461 choices covered. Some choices may repeat an orbit, which cannot omit a family.

## 3. Certificate and exact acceleration

Fix two distinct scalar classes with chosen slopes b,c and align their normalized pencils in W=span_F(1,b,c). This is three-dimensional: a dependence would make c an affine transform of b. For each other class R take all 21 projective points Fw of W and five slope orientations r of R. If any product wr belongs to W, a scaled copy of R lies in W, and the fourth pencil can share a line and extend W by at most one dimension. Otherwise let L_R be the projective quotient lines F(wr+W) in K/W. An intersection L_A cap L_D gives a four-dimensional carrier W+Fwr containing scaled copies of both A,D as well as B,C. Every rejection has this exact carrier certificate; the method need not recognize every possible carrier.

Compute the quotient by binary Gaussian elimination on the six independent vectors 1,omega,b,omega*b,c,omega*c. The 14 free binary coordinates identify the seven-dimensional F-quotient; four five-bit XOR lookup tables implement the same linear projection. For each marked quotient product also mark its omega and omega+1 multiples, so equality of raw binary quotient coordinates is precisely equality of the F-projective quotient line. In I and F, test up to 32 choices for A in parallel using an unsigned 32-bit posting mask indexed by raw quotient coordinate; if any product of A projects to zero, remove its bit unconditionally. For each D intersect its current bit mask with the complement of every posting from its own products; a zero product removes all candidates. Thus the retained bits are exactly those with neither zero product and with disjoint quotient-line sets. In P, use a unique increasing tag per candidate pair to obtain the same literal disjointness test without clearing the entire array. There is no probabilistic filter. For each anchor test all 25 slope combinations of the conjugate pair until no candidates remain. For any residual tuple, test all 25 orientations of each of the six possible aligned pairs. No surviving tuple was found. All tests are F-linear exact finite computations, not a heuristic search or an end-to-end Lean certificate.

## 4. Replay and exact completed counts

Compile (with assertions enabled):
    g++ -O3 -march=native -std=c++17 conjugate10_agent25.cpp -o conjugate10
    ./conjugate10 I 0 430
    ./conjugate10 I 430 861
    ./conjugate10 F 0 861
    ./conjugate10 P 0 430
    ./conjugate10 P 430 861

All five listed runs completed locally with exit code zero:

| Mode and orbit range | Initial tuples | After first cut | After all conjugate-pair cuts | Final survivors | Shared cuts |
|---|---:|---:|---:|---:|---:|
| I [0,430) | 127617980 | 17095943 | 602 | 0 | 3348 |
| I [430,861) | 127914766 | 17220502 | 1138 | 0 | 3463 |
| F [0,861) | 31967208 | 5085871 | 171 | 0 | 79330 |
| P [0,430) | 3698430 | 197724 | 0 | 0 | 1595 |
| P [430,861) | 3707031 | 199428 | 0 | 0 | 1606 |

The final columns are literal counts, not counts of distinct simultaneous-Frobenius orbits. This completes the stated three new exclusions. In the remaining one-conjugate-pair case, both other classes are external, at most one is fixed, and they are not conjugate to each other. In particular a candidate degree-ten family cannot be sigma-invariant. No assertion is made for arbitrary families without conjugate pairs. The q=4 threshold remains 10 or 11.
