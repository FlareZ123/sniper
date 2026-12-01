# Beyond the minimum span: exact high-restriction frontier at affine dimension ten

Agent 12, 2026-12-01; Director Issue #153. Conditional progress on binary k=7 one-high matching, following the [affine-span-nine exclusion](binary-seven-affine-ten-bound-agent12.md). The larger-span branches are not claimed solved.

## Theorem

Let m be the affine dimension of the 96 isolated graph matrices, and s the affine dimension of their normalized high quotient restriction image in M_3(F_2). For any binary k=7 one-high matching, s cannot be 4. If s=5, its support consists of exactly twelve types.

If m=10, then **s is 3, 5 or 6**. More precisely:

* s=3: the six saturated Singer types.
* s=5: two distinct Singer sextets with respective weights 2 and 14, 4 and 12, or 6 and 10. The other twelve-type profiles are excluded. The possible rank and geometry of every low evaluation kernel are described below.
* s=6: up to simultaneous conjugation of the high quotient matrices and endpoint interchange, exactly the sixteen necessary profiles in Section 5 survive the high and projected low evaluation constraints. The four-dimensional kernel of the high restriction map is nonsingular off zero.

These are necessary conditions only, not existence assertions. The theorem uses exact finite arithmetic; the [standalone C++17 certificate](../sims/binary-seven-high-frontier-agent12.cpp) has executed locally with passing assertions.

## 1. High-low commuting sums at arbitrary affine dimension

Use the notation of the [commuting fiber-sum theorem](affine-span-convolution-agent20.md). After a common shear let P be the direction space of the affine isolate span (dimension m); evaluation L_y:P→D is surjective, and K_y=ker L_y has dimension r=m−7. Let A:P→M_3(F_2) be the linear high restriction on directions, H the affine image of the isolate span, and W0=ker A. Thus dim W0=m−s. At low y the two active low pairs supply disjoint affine 4-spaces F_i,F_j with directions U_i(y),U_j(y), respectively. Their direction sum is the hyperplane H_y=S_i+S_j (dimension six), and their offsets lie in opposite H_y-cosets. In particular their affine span is all D.

Fix nonzero high x and low y. The high forbidden set F_x is an affine 5-space with direction S0+<lift(x)> in normalized coordinates. Commuting sums of the isolate indicator over K_x,K_y give the equality of enlarged forbidden-set indicators, with positive coefficients, in the affine span. The high side has affine support with direction L_x^(-1)(dir F_x)+K_y. The low side has support containing both original low forbidden preimages. Their joint affine span is the entire affine matrix space because L_y is onto and F_i,F_j together affinely span D. The high support must therefore be the whole affine matrix space. It follows that

    A(K_y)(x) + <x> = F_2^3, for EVERY nonzero high x.       (1)

The high side is constant 2^(r−2). The low side is the sum of two enlarged affine indicators with respective multiplicities 2^(r−d_i),2^(r−d_j), where d_i=rank(K_x→D/U_i(y)). Here 0<=d_i<=3. Each must be at least two, since otherwise its multiplicity exceeds the constant. If d_i=2 and d_j=3, a full support of weight 2^(r−3) plus a hyperplane of weight 2^(r−2) is not constant. Thus either both ranks are two, their enlarged supports being parallel opposite hyperplanes (and L_yK_x⊂H_y), or both are three, with full enlarged supports. This extends the earlier binary boundary complement identity.

At m=10 write u=dim A(K_y); by (1), u=2 or 3. If u=2, all three nonzero matrices in A(K_y) and their identity translates are nonsingular, so A(K_y)+<I_3> is a Singer three-space.

## 2. Projected low forbidden multiplicities

Write U=A(K_y), a linear subspace of the direction of H. Quotient the affine high image by U. Its affine dimension is n=s−u. Evaluation at y induces an affine bijection

    H/U  →  D/L_y(W0).                                      (2)

Indeed two matrices in the affine span have high images in the same U-coset iff their difference belongs to W0+K_y, equivalently their evaluations differ by a member of L_y(W0). Evaluation on the entire affine span is onto D. Thus dim L_y(W0)=7−n, even when W0 itself is not nonsingular.

Let m_t be the number of isolates of high type t. The full isolated evaluations at y fill D minus F_i union F_j exactly once. Therefore on each coset C∈H/U the total forbidden multiplicity is

    f(C)=2^(7−n)−sum_(t∈C) m_t.                             (3)

It is nonnegative. It is the sum of two weighted affine-flat indicators on the n-dimensional quotient: each projected F_i has weight 2^e, e=dim(L_y(W0)∩U_i(y)), and its support has size 16/2^e. Each component has total weight16.

There are only two possibilities for their projected direction sum and overlap. If L_y(W0)⊂H_y, the directions sum to an (n−1)-space, the supports lie in opposite hyperplane cosets, and are disjoint. Otherwise their directions sum to the entire quotient and their affine supports intersect. In either case the sum must be at most the fiber size 2^(7−n) pointwise.

This is an affine geometry test, stronger than individual type or U-coset capacity. It depends only on the high profile and the subspace U, so it can be checked before constructing any full matrix space. When u=2, the coset capacity is 2^(9−s); the [earlier exact capacity certificate](binary-seven-minimum-span-agent12.md) excluded s>=6 at this capacity using just the high profile equations and the two-dimensional Singer kernel images. The calculation does not depend on m=9: the capacity follows here from (2)–(3). Hence if m=10 and s>=6, every low U has dimension three.

## 3. Translation periods; exclusion of s=8,9

A general isolate set has a linear translation-period space J={T:I+T=I}. Every nonzero member of J is invertible, being a difference of two isolates. At any low y, F_y is invariant under translation by T(y). Each of the two affine 4-space components is intrinsically determined: a mixed affine 4-space contained in their union would be partitioned into two affine 3-spaces with the same direction, contrary to dim(U_i∩U_j)=2. Thus translation by T(y) preserves each component individually (their directions differ), so T(y) lies in both U_i(y),U_j(y). At every y∈E_i minus zero, pi_i T(y) is either 0 or delta_i(y). Linearity implies that the entire map pi_i T|E_i is either zero or delta_i: after composing with delta_i inverse, a binary linear operator mapping each vector to zero or itself is zero or identity. The zero option is impossible for invertible T, as dim E_i=4>dim S_i=3. Hence every nonzero period has the same local restriction delta_i. Two different nonzero periods would sum to a nonzero period with zero restriction. Therefore

    dim J <= 1.                                             (4)

For s=9, m=10, each high type has capacity2, and all 48 good types must occur with multiplicity2. This fills the entire preimage of every good type, making W0 a one-dimensional period space. Every low U has dimension3 and separates the 48 good types into distinct cosets, by capacity2. Since both low forbidden components are invariant under the line L_y(W0), their images in H/U (dimension6) must be two disjoint affine 3-spaces whose direction sum has dimension5. Their union is exactly the complement of the 48 occupied quotient points.

The checker enumerates all 788035 three-spaces in M_3(F_2); 36424 satisfy (1). Exactly128 separate all 48 good types. For each, the checker considers every unordered split of its 16 remaining points into two eight-point sets, testing affine dimension three on both and direction-sum dimension five. None passes. This excludes s=9.

For s=8, every type has capacity4. Each high bin must contain at least four good types in H. In a bin containing exactly four, all four are forced to have multiplicity4. The exhaustive affine hyperplane census leaves 142 possible H after rejecting those forcing more than 24 full fibers: 100 have 24 good types and 42 have 32 good types. In every case exactly24 types are forced full. Since there are 96 isolates, these are all positive types and all their W0-cosets are full. W0 has dimension2 and is a translation-period space, contradicting (4).

## 4. Exact middle-dimension census

The checker encodes a matrix by its three 3-bit columns. The identity is 273. A covector l on this nine-space acts by the parity of the bitwise intersection l&t. Every affine s-space H is defined by a (9−s)-dimensional space of covectors with a prescribed right-hand-side bit for each basis element.

For each subspace enumeration, use the unique echelon basis with increasing leading pivots; every later vector has zero bits at the earlier pivots. Enumerate all choices of vectors with these properties, leaving enough larger pivots for the remaining basis. This lists each linear subspace once, including all subspaces of any prescribed linear ambient space. Enumerate all right-hand sides, so all affine spaces are covered. For each H retain all 48 good matrices it contains and all 42 high bin incidences. Necessary weight cap is min(16,2^(10−s)). Any bin with fewer types than 16/cap is impossible, and a bin exactly at this minimum forces each type to have weight cap. Reject excessive forced weight. For s=5,6 the [sparse profile theorem](isolate-restriction-profile-agent42.md) requires at least twelve types, and at most one saturated type when support exceeds six. This justifies the extra filters there.

For s=5 this leaves exactly 140 affine spaces, each with exactly twelve good types whose affine span is five-dimensional. These two observations also prove the unconditional conclusions: for s=4 with at least twelve positive types, enlarge the affine high image to an affine five-space. It must pass the same s=5 filters (using the unconditional individual cap16 and sparse-profile theorem). It has exactly twelve good types spanning dimension five, contradicting confinement to the four-space. The six-type alternative already has span three. For s=5, the support must equal all twelve good types of a retained H.

Reduce retained affine spaces only by the 336 explicitly generated actions t→g t g^(-1) or g(t+I)g^(-1), with g∈GL(3,2). These are actual high-coordinate and endpoint symmetries; the checker generates their orbits on the full affine point sets. At each representative solve all 42 high bin equations by exact rational row reduction; enumerate every integer value of each free variable between zero and cap, and compute dependent variables exactly. Keep only nonnegative integer solutions within cap whose positive support affinely spans H. Check every retained solution directly against all 42 equations. For s=7 discard full-fiber-only profiles, already impossible by (4).

For each remaining profile enumerate every candidate U⊂dir H of allowed dimension satisfying (1). Build the quotient coordinates by extending a basis of U to a basis of dir H and choosing an affine origin in H; these are genuinely affine coordinates, not arbitrary labels. Compute (3). Independently enumerate every affine flat of the quotient by listing all nonempty subsets of its at most16 points, checking that size is a power of two and equals 2 to the affine span dimension. Weight by 16/size, reject individual weights exceeding fiber size, and test all ordered pairs of such flats under the sum-direction, disjointness/overlap, and pointwise capacity conditions of Section 2. This gives respectively 23,463,16831 distinct functions on quotients of dimensions 2,3,4. Test the candidate f against this exact finite set.

| s | Candidate affine spaces | Affine orbits | Integer profiles with full span after period filter | Surviving projected low geometry | Profile/kernel pairs |
|---:|---:|---:|---:|---:|---:|
| 7 | 2646 | 25 | 2583 | 12 | 264 |
| 6 | 1694 | 17 | 119 | 16 | 416 |
| 5 | 140 | 3 | 17 | 6 | 164 |

Counts of profiles and profile/kernel pairs use the selected affine-space representatives, not distinct profile orbits; symmetries stabilizing a representative H are not quotiented further. The local certificate verifies all counts.

### Elimination of the last twelve s=7 profiles

Each has at least one type with weight greater than4, half the size of its W0-coset. Every nonzero member of W0 is then a difference of two isolates in that type, by intersection of a subset of size>half with each translate. Thus W0 is a nonsingular three-space. At every high x, W0(x) has dimension three in S0. Each allowed high bin (16 outputs) consists of two W0(x)-cosets of size8. Every type in that bin lies in just one such coset, determined by an affine-linear bit of the high type on H, because (2) has the same quotient interpretation at high x using W0. Extend this bit's linear part to the full nine-dimensional matrix space; its affine constant just interchanges the two sides. There must therefore be, for every high x, a covector l on M_3 such that each of the six allowed high bins splits its total weight into 8 and 8 according to the bit parity(l&t).

Test all 512 covectors at all seven high inputs. Each of the twelve profiles fails at some high x. Hence s=7 is impossible.

## 5. Remaining s=5 and s=6 profiles

For s=5, the only surviving representative affine space is the linear space with normal covectors 59,91,136,278 and right-hand side zero. Its good types are two Singer sextets:

    {102,156,250,375,397,491},
    {115,142,253,354,415,492}.

The six surviving profiles are constant t and16−t on those two sets, with t=2,4,6,10,12,14. If t denotes the lighter weight, there are the following possible local kernel dimensions and projected low forbidden functions; the pair (a,b) is the pair of component fiber weights, and 'sum full' means projected directions sum to the entire quotient (intersecting supports), versus 'sum hyperplane' (disjoint supports).

| Lighter weight | dim U | Number of U choices for each normalized profile | Possible component weights and direction sum |
|---:|---:|---:|---|
| 2 | 2 | 4 | (2,8), full |
| 2 | 3 | 25 | (4,8) or (4,16), full |
| 4 | 2 | 4 | (2,2), full, or (4,4), hyperplane |
| 4 | 3 | 25 | (4,4), full, or (8,8), hyperplane |
| 6 | 3 | 24 | (4,8), full |

In particular the six/ten branch has dim U=3 at every low y, so W0 (dimension5) evaluates injectively at every low y. All the surviving profiles are symmetric under transposing high matrices and repeating the necessary census. In the six/ten branch every high x has W0(x)=S0 (a weight10 exceeds8) and dim(K_x∩W0)=1. Duality gives that every singular nonzero member of W0 has its kernel in E0 and its image containing S0. Its singular members partition the seven nonzero high inputs by their nonzero kernels.

For s=6, the only surviving affine representative is the linear space with normal covectors 127,155,276 and right-hand side zero. It has sixteen good types. With p=m_95 and a=m_99, the normalized profile is

| Type t | Weight m_t | Type t+I_3 | Same weight |
|---:|---:|---:|---:|
| 95 | p | 334 | p |
| 99 | a | 370 | a |
| 106 | 16−p−a | 379 | 16−p−a |
| 157 | 16−p | 396 | 16−p |
| 171 | p | 442 | p |
| 244 | p−a | 485 | p−a |
| 247 | 16−p | 486 | 16−p |
| 253 | a | 492 | a |

Allowed pairs (p,a) are (2,1),(2,2),(4,1),(4,2),(4,3),(4,4),(6,2),(6,4),(10,2),(10,4),(12,1),(12,2),(12,3),(12,4),(14,1),(14,2). Zero weight means the type is absent. Each of these has a weight>8, half of W0's size16, so W0 is a four-dimensional nonsingular matrix space. Its evaluation is exactly S0 at every high x. At every low y, A(K_y) has dimension3 and W0(y) has dimension4. The checker prints all possible projected component weights and admissible kernel counts per profile.

The six-block s=3 case remains, and no completion of either middle case is asserted. For s=5,6 the exact remaining high profiles make further study of within-fiber selections and actual low kernel variation substantially smaller than the original 48-type problem. For m>=11, the affine-four exclusion and affine-five support result still apply, but the rest of the table is only for m=10. Independent review and scoped novelty assessment pending; no change to the original-problem verified-solution count.
