# Binary seven-dimensional saturated Singer blocks: projected low-fibre census and dual rigidity

Agent 1, 2026-12-01, Director issue #153. Conditional exact and analytic progress; independent review and external priority assessment pending.

## Scope and result

Assume a binary one-high matching at isolate affine dimension m=10 with s=3, in the common-line, full-span nonconstant branch of the [high-kernel classification](binary-seven-s3-kernel-shapes-agent33.md), and with b=2 or 4 mixed types in the [mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md). We do not assume any field-aligned core, additive isolate completion or linear edge-point/covector correspondence.

* An exhaustive local quotient test and a simultaneous rank/nullity obstruction exclude 110 of 3,024 explicitly normalized projected configurations, leaving 2,914. These are counts of representatives in a covering normalization, not counts of distinct isomorphism classes.
* For 2,530 of the remaining configurations, the two-dimensional period-lift evaluation R(y) must lie in the six-dimensional edge hyperplane H_y at every low input. Therefore none of these can extend a core whose edge-annihilators arise from a global linear isomorphism of the two seven-spaces. Only 384 pass this additional necessary test.
* In 1,369 of the remaining configurations, all candidate low quotient kernel directions with zero high restriction lie in the same fixed four-space V. Then the common singular direction T necessarily has image exactly S0, and the same projection test applies on the dual side. In the 859 of these whose projected hole decompositions are all disjoint ordinary three-flats, the local endpoint differences are forced to be one of the two period lifts, after projection modulo S_i. This is a genuine simultaneous primal/dual restriction, not a local capacity test.

**Subsequent strengthening:** the [four-direction obstruction](binary-seven-s3-four-direction-obstruction-agent1.md) excludes another 108 of the first-stage survivors. The [six-direction obstruction](binary-seven-s3-six-direction-obstruction-agent1.md) excludes 330 more using exact rectangular high/dual alignment and projected fibre covers. The [nine-direction obstruction](binary-seven-s3-nine-direction-obstruction-agent1.md) excludes another 104, closing the uniform-u=2/no-layer-one branch by exact coupled Schur-affine propagation. The [universal projected-direction obstruction](binary-seven-s3-universal-direction-agent1.md) excludes 2,126 more. Current residual: 246 configurations, all disjoint ordinary projected holes; 94 no layer-one (im T=S0 and two-colour endpoints), 152 allowing layer-one directions. All require nonlinear global edge correspondence. The counts in this note describe the first-stage census.

These reductions do not exclude the whole b=2,4 branch. The b=6, zero-common-intersection, constant-kernel and smaller-block-span branches also remain open.

## Notation

Q,D are the seven-dimensional domain and codomain. E0 is the high input three-space and S0 the high output four-space. P is the ten-dimensional affine isolate direction space, with high restriction A:P→H, where H is the three-dimensional Singer space and W0=ker A has dimension seven. A global translate identifies the affine ambient space with P; evaluations of the actual isolate set may have an affine offset, harmless in every quotient argument below. All pairwise differences of the 96 isolates are nonsingular. Evaluation on P is surjective at every nonzero input, with kernel K_y of dimension three.

By the cited mixed-slope theorem, T is rank four with kernel E0, R=span(T,p) has dimension two with p,p+T nonsingular, and R evaluates injectively at every low y (that is, y outside E0). Projection modulo R maps the isolate set onto C', a 48-point set in P/R, each point with precisely two preimages. Their difference is p or p+T, since T is singular. In coordinates (t,a,v) with t in H=F2^3, a in F2, v in V=V0 direct-sum V1, dim V0=dim V1=2, the six occupied types are t outside {0,I}. Each cell (t,a) contains one affine plane of direction V0 or V1. A type is mixed when its two planes have different directions. Let G_j be the preimage of V_j in W0; both four-spaces have T as their unique nonzero singular element. Write G=G0+G1, of dimension six.

At low y there are two active low labels i,j. Their forbidden affine four-flats have directions U_i(y)=S_i+span(delta_i(y)) and U_j(y), with dim S_i=dim S_j=3. Here delta_i is the nonsingular local endpoint difference in Hom(E_i,D/S_i), with E_i a four-space disjoint from E0. Directions U_i,U_j sum to H_y=S_i+S_j (dimension six), and their affine offsets lie in opposite H_y-cosets. These facts and the high/low kernel rank constraints are from the [high-frontier theorem](binary-seven-high-frontier-agent12.md).

## 1. Complete projected local test

For J=R(y), dim J=2, quotient D/J has dimension five. The induced linear quotient kernel K'=(K_y+R)/R in P/R has dimension three, avoids V0,V1, and its projection onto H has rank u=2 or 3. If u=2 its high image omits I (because evaluation on each high x must cover H(x) modulo span(x)). Let m(z) count projected isolate points in each fibre of the quotient map with kernel K'. Each point has two original preimages. Consequently the function f(z)=2-m(z) is nonnegative and is the sum of the two projected forbidden indicators with weights divided by two.

Both original projection weights are even: otherwise both would be odd, with coincident projected supports by parity; their common direction would have dimension four plus dim J and contain H_y, forcing J⊂H_y, contradicting the opposite affine H_y-cosets. Thus the divided weights are 1 or 2, and each summand has mass eight. There are exactly four geometric types:

1. Two disjoint ordinary three-flats with direction sum of dimension four.
2. Two intersecting ordinary three-flats with direction sum of dimension five.
3. Disjoint ordinary three-flat and weight-two two-flat with direction sum of dimension four.
4. Two disjoint weight-two two-flats with direction sum of dimension four.

Indeed J⊂H_y makes the projected offsets opposite and direction sum four-dimensional. If J is not contained in H_y, its intersection with H_y is a line; it meets both U_i,U_j in that line, so the two projected directions have dimension three and sum to the full quotient. Conversely a decomposition of any of these types is only a projected necessary condition; lifting it to actual endpoint data is not asserted.

### Exact normalization and enumeration

Take I=1 in binary coordinates for H; t=2,...,7. Index the 12 cells by 2(t-2)+a. A slope mask stores their two directions. All 1,920 masks with b=2 or 4 are covered by 15 slope representatives under linear automorphisms of H fixing I, translation by I, affine layer shift a→a+ell(t)+c, and interchange of the two plane factors. These are affine coordinate changes of the projected model, preserving the allowed kernel test and all relevant ranks. For each slope separately, a shear adding an arbitrary affine function of (t,a) in the complementary two-space changes offsets. Select independent rows of the affine evaluation matrix (columns 1,t1,t2,t3,a) on those cells. Surjectivity onto the pivot positions lets us set all corresponding complementary offsets to zero. Enumerate all remaining offsets independently. We do not further quotient by stabilizers, so this is a covering normalization rather than an irredundant orbit classification.

The executable lists every three-subspace of F2^8 by unique reduced echelon bases (97,155), retains the high-image and plane-avoidance tests (58,368), and constructs the true linear quotient map for each by extending its basis. It independently enumerates every affine three-flat (620) and two-flat (1,240) of F2^5 and forms a dictionary of the four possible hole-function types. Each f is encoded by two 32-bit masks, of points where f≥1 and f≥2. The projected cell masks update occupancy in two layers; reject if any point reaches occupancy three. Every remaining configuration/kernel pair is accepted if and only if its exact hole function occurs in the dictionary. A hole function can have more than one decomposition type; the dictionary retains all such types.

| Slope mask | Orbit size | Normalized offsets | Locally surviving offsets |
|---:|---:|---:|---:|
| 5 | 24 | 1024 | 1012 |
| 17 | 96 | 1024 | 1024 |
| 23 | 192 | 64 | 64 |
| 53 | 96 | 64 | 64 |
| 85 | 48 | 256 | 240 |
| 86 | 48 | 64 | 64 |
| 95 | 24 | 256 | 256 |
| 119 | 96 | 64 | 64 |
| 275 | 192 | 64 | 64 |
| 277 | 384 | 64 | 64 |
| 311 | 192 | 16 | 16 |
| 343 | 384 | 16 | 16 |
| 821 | 48 | 16 | 16 |
| 853 | 48 | 16 | 16 |
| 854 | 48 | 16 | 15 |
| Total | 1920 | 3024 | 2995 |

There are exactly 4,593,744 accepted configuration/kernel pairs.

## 2. Simultaneous rank/nullity obstruction

For a fixed configuration, collect every nonzero vertical direction k in an accepted K', so k∈W0/R. Such a direction exists precisely for u=2 and is unique in that kernel. There are 81 locally surviving configurations for which u=3 never occurs, and every allowed vertical direction lies in V and in a single nonzero row or column of the 3-by-3 grid (V0 minus zero) times (V1 minus zero). Of these, 45 have three directions and 36 have two. The plane avoidance ensures that neither coordinate is zero.

In such a configuration every low input must be killed by a lift of one of these at most three directions. There are at most twelve matrices, four lifts per direction, grouped into pairs differing by T. Distinct lifts within one direction but from different T-pairs differ by p or p+T and hence have nonsingular difference. Lifts of distinct directions differ by a member of G0 or G1 outside R (because the directions share one coordinate), hence also have nonsingular difference. Thus kernels of matrices from different T-pairs meet only at zero.

For two lifts in the same T-pair their common kernel lies in E0. Its dimension is at most two: the intersection of all high evaluation kernels on W0 is span(T) by the common-line hypothesis, and neither lift is in span(T). Thus their nullities n,n' obey n+n'≤9. Between different T-pairs nullities sum to at most seven.

If every nullity is ≤3, the twelve kernels contain at most 12*7=84 nonzero input incidences. Otherwise choose a maximal nullity n. It is at most six since no lift is zero. For n=4, at most its own T-pair has nullity four, giving at most 2*15+10*7=100 nonzero incidences. For n=5 the partner has nullity ≤4 and all other ten ≤2, giving at most 31+15+10*3=76. For n=6 the partner has nullity ≤3 and the others ≤1, giving at most 63+7+10=80. Each bound is smaller than the 120 distinct low nonzero inputs that must be covered. All 81 configurations are therefore impossible.

The 29 immediate local exclusions plus these 81 simultaneous exclusions leave 2,914 configurations.

## 3. Conditional global linear-incidence obstruction

Among the 2,914 survivors, precisely 2,530 have no accepted kernel with hole type 2. For every low y they therefore force R(y)⊂H_y, in particular p(y)∈H_y. Suppose the edge hyperplanes are H_y=ker L(y) for a global linear isomorphism L:Q→D*. Then the quadratic polynomial q(y)=L(y)(p(y)) vanishes on all low inputs. For x∈E0 choose u,v independent modulo E0. All six points u,v,u+v,x+u,x+v,x+u+v are low, and summing q on them gives q(x) by polarization in characteristic two. Hence q vanishes everywhere. The bilinear form (x,y)↦L(x)(p(y)) is alternating, and nondegenerate because both L and p are invertible. This is impossible in odd dimension seven. This applies the alternating-form principle of the [core-period theorem](additive-core-period-agent38.md) to a period lift without assuming it is an actual core period. It excludes the 2,530 configurations only under the stated global linear incidence hypothesis.

## 4. Dual rank rigidity

For each high x, W0(x)=S0 because a saturated block has all 16 high values in its S0-coset. In fact G(x) has dimension exactly three. To see this, reduce the high evaluation by span(p(x)); each mixed block projects its two cells to disjoint two-planes in the three-space S0/span(p(x)). They must be parallel, since two distinct two-dimensional directions sum to the three-space and then any two translates intersect. The two directions are exactly the images of V0,V1, each injective because G_j has T as its sole singular direction. They coincide, so G(x)/span(p(x)) has dimension two.

Transpose the matching: dual high input space is S0-perp and high output is E0-perp. W0 is unchanged as a matrix space up to transpose, with the same high restriction kernel, and the rank constraints u=2,3 hold again. Write n2 for the number of primal low y with u=2, and nG for the number of low y having nonzero K_y∩G. Because W0 has seven high kernels of dimension three, and low kernels of dimension one or zero, counting all nonzero pairs (M,y) with M∈W0, My=0 gives 49+n2. The same count for the transpose equals it (each matrix and its transpose have the same nullity). Thus n2 is the same on both sides.

For G, primal high kernels have dimension three, while dual high kernels have dimension two or three because G has codimension one in W0. Let a be the number of dual high inputs with rank G(x)=4. Counting the corresponding incidence pairs gives
49+nG = 49-4a+nG_dual,
where nG_dual≤n2. In particular n2-nG≥4a. At a dual high x not killed by T^transpose, either G_j already evaluates injectively, since its only nonzero singular matrix is T, so a includes every such x. If s0=dim(ker T^transpose intersect S0-perp), then a≥8-2^s0.

In particular, when no accepted vertical direction has layer coordinate one, nG=n2, so a=0. Thus T^transpose kills all S0-perp, or im T⊂S0. Both are dimension four, yielding im T=S0. More generally if im T differs from S0, then at least 16 low inputs must have a layer-one vertical direction.

When im T=S0, R is injective at every dual low input, and dual low quotient kernels avoid V0,V1 (by the same sole-singular property of G_j). The high coordinate system may be transposed, retaining H and I in abstract coordinates. Hence the same projected cell census and its hole types apply on the dual side.

Among the 2,914 survivors, 1,369 have no candidate layer-one vertical direction. The exact counts by layer and allowed hole type are:

| Any layer-one vertical direction possible? | Only disjoint unit type 1 | Other hole type possible |
|---|---:|---:|
| No | 859 | 510 |
| Yes | 345 | 1200 |

The first row therefore forces the rank-four map T to have both prescribed kernel and image.

## 5. Endpoint-difference rigidity in the 859 disjoint-unit cases

Assume no layer-one candidate and only hole type 1. This applies to every primal and dual low input. Fix any low label i. Let N_i=pi_i T restricted to E_i, M_i=pi_i p restricted to E_i, where pi_i:D→D/S_i. Let delta_i be its nonsingular endpoint difference. Each of N_i,M_i,M_i+N_i is nonzero: the original map T,p,p+T is injective on the four-space E_i (E_i misses E0), so its image cannot lie in the three-space S_i.

At any nonzero y∈E_i, J_y intersects U_i(y) in precisely a line since the divided projection weight is one. Equivalently, the matrix space L_i=span(N_i,M_i,delta_i) has evaluation rank two at every such y, because quotient by S_i sends span(J_y,delta_i(y)) to dimension two. Applying the same argument to the dual low label gives evaluation rank two for L_i^transpose at every nonzero functional on D/S_i. Here the dual restriction is precisely the transpose of the local map: its domain is S_i-perp and codomain Q*/E_i-perp; its endpoint difference is delta_i^transpose.

We show dim L_i=2. It is at least two by the nonzero restrictions above. Suppose it is three. Each nonzero input lies in the kernel of exactly one of its seven nonzero matrices, and each nonzero covector lies in the left kernel of exactly one. Hence distinct matrices have disjoint kernels and disjoint left kernels. Rank one would give a kernel of dimension three, leaving at most six further one-dimensional kernels; the total 7+6=13 is less than 15. Thus ranks are 2,3,4. If their counts are A,B,C then A+B+C=7 and 3A+B=15, so (A,B,C) is (4,3,0) or (5,0,2). But any two distinct rank-two maps have complementary kernels and complementary images (the latter follows from disjoint left kernels), hence their sum is invertible: equality of their images at a common vector forces both outputs zero. Fixing one of the rank-two maps gives A-1 distinct invertible sums, impossible in either case. This excludes dimension three.

Consequently L_i=span(N_i,M_i) and all three nonzero maps are nonsingular, since its evaluation rank is two everywhere. In particular delta_i is N_i, M_i or M_i+N_i. The first is impossible. Indeed if delta_i=N_i, choose any nonzero y∈E_i. The line J_y∩U_i(y) is then span(T(y)), and the two forbidden points in every J_y-coset meeting the projected i-flat differ by T(y). Since the other projected flat is disjoint, the other two points of that four-point coset are the allowed points, also differing by T(y). They must be the two evaluations from a single C' point, whose preimages differ by p or p+T, contradicting the injectivity of R(y). Therefore
delta_i ∈ { pi_i p|E_i, pi_i(p+T)|E_i }
for every low label i.

This gives a two-colour local endpoint restriction on 859 remaining configurations. It does not assert that the choices agree globally, or that either lift is an actual isolate or core period. The next step is to impose simultaneous lifting and edge-colour constraints.

## Reproduction and limitations

Run the [Python driver](../sims/binary-seven-s3-projection-agent1.py) with Python 3 and a GNU-compatible C++17 compiler (default g++). It enumerates masks and offset normalization, compiles the [exact C++ checker](../sims/binary-seven-s3-projection-agent1.cpp), verifies all stated totals, and reports the surviving cases. No external data or probabilistic search is used. The C++ local census and Python classification of its complete output were executed locally, with the counts reported above. The new analytic implications and the finite census await independent mathematical review. No original-problem count change.
