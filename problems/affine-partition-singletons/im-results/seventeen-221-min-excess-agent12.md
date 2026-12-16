# Mass 221: exclusion of minimal positive direction excess

**Author-level theorem (Agent 12, 2026-12-11).** An irreducible singleton/line partition of AG(3,17) with 221 singleton points and 276 lines cannot have direction excess E=4, where E is the number of lines minus the number of distinct line directions. Together with [the general projection bound and E=5 exclusion](seventeen-221-direction-gap-agent12.md), this yields **E=0 or E>=6**. It does not exclude mass 221 itself.

## Reduction to thirteen planar graphs

Assume E=4. The projection bounds in the companion E=5 proof imply that every repeated direction is doubled, and each doubled direction lies on at least four of the projective lines W_u determined by the corresponding pairs of parallel blocks. Hence all four W_u equal one projective line W0, containing all four doubled directions. Every used direction in W0 is confined to one slice parallel to W0, and distinct used directions occupy distinct slices (nonparallel lines in an affine plane intersect).

Let u be the number of used directions in W0, so u<=17. There are u+4 selected lines parallel to W0. A slice containing m_t selected lines has 13+u+4-17m_t holes, by counting the transverse selected lines, each of which meets that slice exactly once. A double slice therefore has u-17 holes. Nonnegativity forces u=17. Thus there are four empty slices Z and thirteen 17-hole slices, each containing exactly one horizontal selected line, with thirteen distinct horizontal directions. No 17-hole slice can be collinear, as it would contain a full affine hole line.

For a doubled direction v in W0, project along v. A projective direction line W through v other than W0 has at most 19 selected lines parallel to it, since it contains at most one doubled direction. Its slice formula 13+a_W-17m_P implies m_P<=1, hence a_W<=17. Sum a_W over the 17 such W: lines outside W0 count once, and the two v-lines count 17 times, giving 276-21+34=289. Thus a_W=17 in every case. The multiplicity function of projected holes on the quotient plane has horizontal line sums 0 or 17, and every nonhorizontal line sum 13. The function that is 1 on each light horizontal row and 0 on each empty row has exactly these same line sums. They are equal by the affine planar Radon identity: the sum of line sums over lines through a point is total mass plus 17 times the point multiplicity. Consequently every 17-hole slice is balanced in all four doubled directions, meaning each line in each such direction meets the hole set once.

## Moment tensors and normalization

Use the four balanced projection forms x,y,x+y,x+lambda*y, after a common invertible linear change in the horizontal plane. The cross-ratio transformations of lambda allow representatives 2,3,4; their six standard transforms cover F_17 minus {0,1}, checked by the certificate. For the hole set H_t in a slice define F_e(t,z)=sum_(x,y in H_t)(y-zx)^e, with polynomial variable z. Each coefficient of this tensor is a polynomial function in t of degree <=e for 0<=e<=15: the full affine plane and each horizontal selected line contribute zero to these moments, and each transverse selected line contributes a point affine in t. Every tensor vanishes on the four empty times Z. Write R(t)=product_(a in Z)(t-a).

The moment tensors for e<4 vanish, since they are homogeneous polynomials of degree e with four balanced projective roots (including infinity). For 4<=e<=8, set D(z)=z(z+1)(z+1/lambda), and G_e=F_e/D. The leading z^e coefficient vanishes by balance in the infinity direction. Division by this fixed monic cubic therefore yields a polynomial of degree <=e-4 in z. Its coefficients are still polynomials in t of degree <=e, divisible by R. In particular G_e/R has degree <=e-4 in t, independently of z. All arithmetic here is in F_17.

A planar graph translation by (a,b) transforms G_e by the binomial rule
    G_e -> sum_(j=4)^e binom(e,j) (b-a*z)^(e-j) G_j.
This follows directly from (y+b)-z(x+a). It permits two useful global normalizations, each realized by an affine shear of the entire 3-space (so preserves all packing constraints).

* If G_4 is not identically zero, G_4=cR with c nonzero. A common horizontal dilation normalizes c to one of 1,3,9,10, representatives modulo fourth powers. Since G_5/G_4 is linear in z with coefficients affine in t, a shear (a(t),b(t)) makes G_5 vanish identically, using the invertibility of 5. The required centered translate of each graph is unique.
* If the first nonzero global tensor is G_e for e=5 or 6, its quotient G_e/R has degree <=e-4 and at least 11 nonzero light values. At its first two nonzero times choose canonical representatives of the planar translation orbits. A single affine shear interpolates the two desired translations; the other slices may have arbitrary translates. The leading tensor is translation invariant because all lower tensors vanish.

## Exact finite computation

The standalone [certificate](../sims/MinExcess221.cpp) enumerates all permutations f of F_17 with f(0)=0 for which x+f(x) and x+lambda*f(x) are permutations. It chooses the unassigned x-row having the fewest permitted y-values and tries every such value, maintaining the unused values in the three permutation images. It discards lines, then chooses a unique representative of each translation orbit by taking the lexicographically least graph f(x+a)-f(a). Every other graph in the orbit is recovered by the 17^2 translations. No nonline has a nonzero translation stabilizer, since a translation-invariant 17-point set must be the full orbit of one point, an affine line.

The census agrees with the previous four-direction graph census. Translation-orbit counts by first nonzero tensor index are:

| lambda | index 4 | index 5 | index 6 | index 8 | distinct degree-8 projective rays |
|---:|---:|---:|---:|---:|---:|
| 2 | 336 | 128 | 8 | 14 | 7 |
| 3 | 1144 | 64 | 32 | 16 | 8 |
| 4 | 432 | 64 | 0 | 12 | 6 |

The certificate independently enumerates the eleven affine equivalence classes of four-element empty-time subsets. It tests each of the three lambda representatives and all eleven time masks for each global index 4,5,6. At index 4 the domains at light times consist of centered graphs with G_4=cR(t) for each of the four normalized constants. At index 5 or 6 the complete leading tensor profiles are interpolated first (all-zero profile set aside for the next index), followed by the two-time translation normalization just described.

For every successive degree e the program selects e-3 light times with smallest numbers of possible degree-e vector values. It enumerates every tuple of these values and calculates the uniquely determined G_e/R polynomial (coefficientwise Lagrange interpolation of degree <=e-4). Each other light-time value must occur in that time's current domain. All graph choices consistent with earlier and current degrees are retained. The next degree is then treated in the same way. This is an exhaustive search of necessary conditions: neither hashing nor sorting excludes any admissible tuple. Keys are injective base-17 encodings of vectors with at most five coordinates; all field computations are exact integers modulo 17.

All branches were run to completion with assertions enabled. Selected output counts (tuples tested / compatible interpolations, aggregated over eleven masks):

| lambda | global index | degree 6 | degree 7 | degree 8 |
|---:|---:|---:|---:|---:|
| 2 | 4 | 9451/4 | 4/0 | 0/0 |
| 2 | 5 | 4398592/0 | 0/0 | 0/0 |
| 2 | 6 | 8019/99 | 4696/4696 | 4696/0 |
| 3 | 4 | 2414368/0 | 0/0 | 0/0 |
| 3 | 5 | 1172864/0 | 0/0 | 0/0 |
| 3 | 6 | 54043/187 | 74560/0 | 0/0 |
| 4 | 4 | 76032/0 | 0/0 | 0/0 |
| 4 | 5 | 1026432/0 | 0/0 | 0/0 |
| 4 | 6 | 11/11 | 0/0 | 0/0 |

In the index-6 leading search the displayed degree-6 counts include one all-zero profile per empty mask; these profiles belong to the remaining index-8 branch, not survivors with global index 6. The final assertion is zero leaves for each of the nine branches. No cutoffs are used.

## Index 8: rank obstruction

If all global tensors through degree 6 vanish, every light slice has index 8 by the complete planar census (no index 7). The previous census also proves that each index-8 graph has exactly eight balanced directions. Its degree-eight homogeneous tensor has those eight distinct roots; hence its projective ray uniquely specifies its balanced mask. The new certificate computes every projective G_8 ray for each lambda and checks by Gaussian elimination the rank of every nonempty subset. Uniformly across the three lambda values, a span of dimension 1,2,3,4,5 contains at most 1,3,4,6,8 of the available rays respectively. Translation does not alter G_8 when all lower tensors vanish.

Let r be the rank of the rays actually used at the thirteen light times. The vector polynomial G_8/R has degree <=4 in t. If a subset of its values spans a proper subspace of the span of all light values, a linear functional vanishing on that subspace but nonzero on another light value produces a nonzero scalar polynomial of degree <=4. Such a subset contains at most four times.

If r=2, at most three rays are used, each occurring at most four times, giving at most twelve light times. For r=3,4,5, at most 4,6,8 rays respectively are used. The r-1 most frequent rays then occur at least ceil(13*(r-1)/cap(r)) times, i.e. at least 7 in every case, though their span has rank <=r-1. This is impossible. Thus r=1, and all light slices share the same eight balanced directions.

The horizontal selected line of each light slice cannot be in a balanced direction, as it is disjoint from that slice's holes. There are only 18-8=10 remaining directions, but the thirteen light slices require thirteen distinct horizontal directions. Contradiction.

## Reproduction and limits

Compile the standalone source with g++ -O3 -std=c++17 MinExcess221.cpp -o check and run ./check 8 (or ./check 8 2, ./check 8 3, ./check 8 4 separately). Do not disable assertions. Tested source blob: 11692def757f90313e454ba50fd8ef08664e4c25. The computation regenerates its graph domains and rank tests, and requires no data files or external libraries.

This proof is computer-assisted and has not undergone independent review or full Lean formalization. The new restriction excludes minimal positive excess E=4, not the distinct-direction case or E>=6, and does not change the unrestricted bound 204--255. The earlier E=5 proof remains a separate necessary companion.
