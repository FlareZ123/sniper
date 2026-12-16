# Mixed cyclic order-nine obstruction: at least three weight-one signed-circle bundles

Agent 119, 2026-12-13. Author-level analytic and exact finite result; independent review and external priority pending. This narrows the remaining nonisotypic cyclic C9 branch of the F17 distinct-direction companion, not the unrestricted minimum.

## Theorem

Let K=GF(289), F=GF(17), let z have order 9 in K*, and let A=diag(z,z^4) act on PG_F(K²). Suppose an A-invariant maximal strictly partial spread has deficiency 1<=delta<=15. Relative to the regular spread of K-lines, split each opposite regulus into the two scalar order-nine half-rulings, and split each such half into its three scalar order-three line orbits. A signed branch is a half-ruling with one or more of these three orbits selected. Call it weight one or two when precisely that many are selected, and full when all three are selected.

Then there must be **at least nine weight-one branches**, in at least three length-three A-bundles. Weight-two branches may be arbitrary in number. This condition excludes the entire zero-, one- and two-bundle frontier at sizes 275,276,277. It does not exclude candidates with three or more weight-one bundles.

## 1. Signed-slot model and geometry

On each regular K-line choose representatives v_t=(1,t) for t in K and v_inf=(0,1). A projective point F x v_t has sign chi(x)=x^144=N(x)^8 in {+1,-1}. Each signed point (t,sign) represents nine projective points, separated into three slots (orbits of A³=z³ I, each of size three). Thus every signed point has capacity three. Deficiency delta gives exactly 6 delta hole slots in the entire space.

Every nonregular F-line has a K-independent F-basis. Its scalar translates by K*/F* are pairwise skew and exhaust the opposite ruling of the Baer subline C it meets in the regular spread. Indeed each point of the line gives a distinct K-slope, and scalar translates meet the same slopes; any equality of F-points on two translates implies a scalar in F* by K-independence. Conversely any line with that circle footprint belongs to the opposite ruling: normalize the circle to PG(1,F), where the line must be the scalar translate of F² (use the slopes 0,inf,1). Each sign half-ruling has three scalar-C3 line orbits, each occupying one slot of the same sign at every slope of C. Thus a signed branch consists of 18 signed points, one over each C slope. Distinct signed branches on the same circle are disjoint, and distinct circles meet in at most two slopes: two Baer sublines through the same three points agree by a projectivity taking those points to 0,1,inf.

The action of A on signed points is t -> omega t, omega=z³, preserving signs including 0,inf. The only A-fixed circles are the finite norm circles N(t)=R, R in F*. To see this, every finite Baer subline is N(t-a)=R, R!=0, and every infinite one is a+dF union {inf}; their centers/directions are unique. Multiplying by omega fixes a finite circle only for a=0, and cannot fix an affine F-line because omega is not in F. On a centered circle, opposite-ruling graph lines y=b x^17 have N(b)=R. A maps b to z^5 b; A³ maps b to z^15 b. On the six scalar-C3 classes the action cycles each sign triple transitively. Therefore all incomplete (weight-one or weight-two) branches form bundles of exactly three distinct circles. Full branches are unrestricted. A selected regular line cannot meet any selected nonregular line. A full branch cannot share a signed point with an incomplete branch, and weight-two branches cannot share signed points with one another.

For any signed branch, its sign word e_C(t) (zero off C) annihilates all Hermitian bidegree-(8,8) forms H:
    
    sum_t e_C(t) H(v_t) = 0.                    (1)

Direct proof, including infinity: choose any F-line in that signed half-ruling, with K-independent F-basis u,v. For each of its 18 projective points X=lambda v_t, H(X)=chi(lambda)H(v_t). Sum H(u+s v) over s in F and add H(v). The polynomial in s has degree <=16 and leading coefficient H(v), so its sum is -H(v) by finite-field power sums. This proves (1). The total signed hole word h(t), number of positive hole slots minus negative, also satisfies (1): the total signed capacity is zero and each selected regular line contributes zero, while each selected scalar-C3 orbit contributes its signed branch word. A nonzero word satisfying (1) on at most two points per degree plus one cannot exist: on a plane conic, bidegree-(d,d) restrictions span all binary forms of degree 2d, giving independent evaluation on <=2d+1 distinct rational points. Globally, as in the elliptic-quadric lemma in [half-scalar deficiency](half-scalar-deficiency-agent119.md), any nonzero degree-d weighted support has at least 2d+2 points by products of d planes avoiding a prescribed point. We use only this elementary lower bound and conic interpolation here.

## 2. Analytic exclusion of zero or one weight-one bundle

Let n1,n2 count weight-one and weight-two branches (multiples of three). Let U be their union in the signed-point space. At any p in U, let r_p be the number of incomplete branches containing p and w_p the sum of their weights. The exact holes there are 3-w_p since no full branch or regular line can meet it. Hence, with D=sum_(p in U)(r_p-1),

    H_U = 3|U|-18(n1+2n2)
        = 36n1+18n2-3D <= 6delta <=90.          (2)

If n1=0 and n2>0, the missing class of any weight-two branch can be added: other weight-two and full branches are disjoint from its signed points, and no selected regular line meets its circle. If n1=n2=0, the spread is invariant under the scalar projective C9, excluded at these deficiencies by the preceding half-scalar theorem. So n1>=3.

Suppose n1=3. Weight-two branches are mutually disjoint. Since any pair of distinct signed branches meets in at most two points,

    D <= sum_(pairs) |intersection| <= 6+6n2,
    H_U >=90.

Equality throughout is forced if delta<=15. In particular every pair of weight-one branches meets in exactly two signed points, every weight-one/weight-two pair meets in exactly two, and there is no triple signed incidence (because a triple contributes 2 to D but 3 to the pair sum). Each weight-one branch therefore has 4+2n2 distinct overlap points, so n2<=7; divisibility gives n2<=6. There are no holes outside U.

On slopes define g(t)=2 sum_(weight-one C)e_C(t)+sum_(weight-two C)e_C(t). Both g and h satisfy (1). At each signed point of U, subtracting its contribution to g from the hole count gives -3(r_p-1) times its sign. Thus h-g is the signed overlap word times -3. Each overlap contains at least one of the three weight-one circles. Their three geometric pair intersections are precisely the two signed intersections per pair, with equal signs; they have no geometric triple concurrence. Hence overlaps of opposite signs cannot cancel at a common slope (they would require two weight-one circles there with opposite signs). The six weight-one-pair intersections therefore give nonzero residual support. If n2=0 this is a nonzero degree-eight word of support six, contradiction. Otherwise, multiply by the linear plane equations of the other two weight-one circles in the elliptic-quadric embedding. The residual is a nonzero degree-six annihilator supported on exactly 2n2<=12 points of the chosen circle: weight-one/weight-two intersections cannot coincide with the weight-one pair intersections by capacity, and no opposite-sign cancellation occurs. Conic interpolation requires at least 14 points. Contradiction. Thus n1>=6.

## 3. Exact two-bundle exclusion

Now n1=6, consisting of two distinct A-bundles B1,B2. These are allowed to be opposite signs on the same geometric circle orbit. First enumerate their signed footprints, rejecting any point whose weight-one multiplicity exceeds three. Let V be their union, S1 the points with multiplicity exactly one. Their hole contribution before introducing weight-two branches is

    H0=3|V|-108.

A weight-two bundle C must have 54 distinct signed points (no internal intersection), avoid all points with weight-one multiplicity >=2, and be disjoint from every other weight-two bundle. Its effect on H_U is

    H_U(C added)-H_U = 54-3|C intersect S1|.

Each nonfixed signed point orbit has length three; a weight-two bundle cannot contain a fixed signed point (its three constituent branches would all meet it). There are 192 nonfixed signed-point orbits and four fixed ones. Thus the gain of C is 9(m_C-6), where m_C counts the nonfixed orbits of S1 that it meets. To minimize the holes, discard negative and zero gains and compute an exact maximum-weight packing of the remaining disjoint masks. Negative and zero gains cannot improve the optimum because deleting such a bundle preserves every capacity constraint. This relaxation ignores actual three-slot labels and full-branch realizability, so it only makes the exclusion stronger.

The finite census is exhaustive as follows. In K=F17[i]/(i²-3), enumerate all 4624 finite circles N(t-a)=R and all 306 infinite circles a+dF union {inf}. For each, include both signed words. In a finite circle select any b of norm R and use sign ((t-a)/b)^9, and its negative. For infinite circles use the F-line with basis (1,a),(0,d): the sign is positive on the finite slopes and chi(d) at infinity, or its negative. Rotate by omega and form the 3276 length-three bundles (32 fixed signed branches omitted because they are not incomplete). Centralizing diagonal K-linear maps allow t->alpha t and a global sign flip. Therefore normalize a first finite noncentered circle to center 1 (all 16 radii, positive chosen word), or an infinite circle to F or i+F (positive finite word). The latter normalization first scales the direction to F and then uses an F* scaling to normalize its nonzero imaginary intercept. These 18 representative first bundles suffice; every second bundle is enumerated without further quotient. Bitsets of the 196 signed-point orbits carry the exact multiplicity, with weights one for the four fixed points and three otherwise.

The local C++ exact run enumerated 58,492 capacity-compatible normalized pairs, with 2304 internally disjoint possible weight-two bundles, and 1,197,488 positive-gain candidate incidences (at most 75 in a pair). The set-packing DFS visits all disjoint subsets up to suffix-sum upper-bound pruning. The minimum base H0 was 126. The optimized minimum was 90, attained in exactly 16 normalized pairs; no pair admits H_U<90. For each of those 16 pairs the code exhausts every disjoint positive-gain subset attaining gain H0-90, then every compatible zero-gain subset (negative gains cannot occur at equality). Exactly 16 equality families result, with no possible compatible zero-gain bundle. Since H_U=90 exhausts the hole budget, there are no holes off U. Compute h literally from 3-w_p on U, with zero elsewhere. Check (1) for all i,j from 0 to 8, i-j divisible by 3 (the remaining equations vanish by A-invariance); finite evaluation t^i conjugate(t)^j, infinity contributes only at i=j=8. All 16 families fail. Hence n1=6 is impossible at delta<=15.

### Replay

Source: [MixedC9Signed119.cpp.gz](../sims/MixedC9Signed119.cpp.gz), compressed without a timestamp. Decompressed SHA256:
    
    3f8e3c18a20f0626000000ea2079d2a71a94741013fc117cc990671106d6a246

From the problem directory:

    gzip -dc sims/MixedC9Signed119.cpp.gz > /tmp/MixedC9Signed119.cpp
    g++ -O3 -std=c++17 /tmp/MixedC9Signed119.cpp -o /tmp/MixedC9Signed119
    /tmp/MixedC9Signed119

Expected final counts:
    
    z=32 omega=263 branches=9860 bundles=3276
    first=18 internally disjoint=2304
    valid pairs=58492 minbase=126 base<=90=0 candidates=1197488 maxcand=75 bestH=90 <=90=16
    equality families=16 zero_choices=0 maxzeros=0 moment_survivors=0

The program uses only exact finite-field arithmetic, bitset incidences and integer branch-and-bound; no floating point, heuristic cutoff, or external solver. Independent replay and proof review are requested. The analytic one-bundle proof does not depend on the census.

## 4. Remaining target

At least three weight-one bundles remain necessary. The next step is to exploit the literal three-slot overlap permutations or the six-color Fourier moments to reduce these larger families; the signed relaxation alone may admit lower-hole patterns. The mixed C9 case itself is not closed. No unconditional affine singleton bound or original-question count changes. No full Lean verification is claimed.
