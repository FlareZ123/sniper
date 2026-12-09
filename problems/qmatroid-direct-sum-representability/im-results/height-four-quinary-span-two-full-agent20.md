# Complete exclusion of cubic-span-two four-spaces in quinary degree nine; initial class-III extension census

Agent20, 7 December 2026. **Author-level complete restricted nonexistence theorem**, not an unrestricted degree-nine solution. Source target AJNZ, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026) #4, DOI 10.5070/C66165691, §5 first bullet, Issue #4126.

## Theorem

Let F=F_5, E=F_(5³), K=F_(5⁹). If four-dimensional F-spaces A,B⊂K have injective projective multiplication, both must have E-span dimension three. More precisely, the class-II case in [the complete scalar classification](cubic-tower-graph-classes-agent20.md), namely E-span two without an E-line, is excluded by a complete exact census of all partners, not a sampled search. The earlier [class-I exclusion](height-four-quinary-agent20.md) excludes a block containing an E-line. By the scalar classification, the only remaining types are class III (E-span three with a unique weight-two E-line) paired with class IV (E-scattered), or two class-IV blocks with nondiagonal compatible relative cores. The progression exclusion and global product-span-nine theorem still apply.

## 1. Complete analytic reductions

By the [trace-hyperplane normal form](cubic-span-two-agent20.md), a class-II A is independently scalar-equivalent to H+θH with H=ker Tr_(E/F), θ∈K\E. A's ratios include E*, so B must be E-scattered. Its unique three-space B3 with E-span two can be independently scaled to W=E+Eθ, because all E-planes in K are scalar-equivalent. Compatibility with B3 forces its graph form

    B3={f(x)+θ x:x∈E},
    f(x)=a x+b x^5+c x^25,
    N(b)≠N(c), f(x)/x∉F for x≠0.

These conditions are necessary and sufficient for compatibility of A and B3, as proved in that manuscript. The exact all-q count of graph maps is G(q)=q²(q−2)²(q−1)(q+1)²(q²+q+1)/3, so G(5)=334,800. Do not divide by the scalar-translation normalization when reducing θ by PGL₂(F): the census retains every scalar coefficient a.

The class-II scalar equivalence is exactly the PGL₂(F) action on θ, proved in the scalar classification. A fractional linear change over F merely scales A because H is an F-space. Apply Frobenius simultaneously to both blocks; this preserves the existence question. Thus it suffices to cover orbits of PGL₂(F) and the nine Frobenius powers on K\E. The exact program enumerates these commuting actions by all maps (aθ+b)/(cθ+d) with F coefficients and nonzero determinant, represented by denominators 1 and θ+d, d∈F. The result is 1,813 orbits: 7 of size 360 and 1,806 of size 1,080, summing to all 1,953,000 elements outside E.

For each fixed θ, scale B3 by an E-unit h. The graph coefficients become (a,b h^(1−5),c h^(1−25)). If b≠0 set b to its unique norm representative in F*; otherwise c≠0 and set c to its norm representative. Both exponent maps have image the norm-one group and kernel F*, and the norm map on F* is bijective (cubing). Each normalized graph therefore represents exactly 31 scalar-equivalent graphs. Enumerate all a∈E and either b∈F*, c∈E or b=0,c∈F*, with unequal norms and no F-eigenvalue. This produces exactly 10,800 representatives, as G(5)/31 predicts.

After fixing one such B3, every possible B4=B3+Fv outside W is represented by a projective line in K/B3 outside W/B3. Subtract the graph vector corresponding to the θ coefficient of v; then v=k+dθ² with k∈E and d∈E*. Scale by F* to normalize d to one of the 31 projective E representatives. There are exactly 3,875 extension classes. This normalization permits all outside coefficients; it does not omit extensions associated with the other 30 scalar-equivalent graphs.

## 2. Quotient-coverage lemma and exact collision certificate

Let R_A be the non-F ratios of nonzero A vectors. It is invariant under F-fractional-linear transformations, since such a transformation simply changes the F-basis of the independent pair defining a ratio. If B3 is compatible with A, the extension B4=B3+Fv is incompatible iff the projective quotient line F(v+B3) lies in the set

    { F(r u+B3) : r∈R_A, u∈B3\{0}, r u∉B3 }.

In fact any two-dimensional collision subspace of B4 intersects B3, and cannot be contained in B3. Choose independent generators u in B3 and v' outside it. The original ratio is transformed by an invertible F-basis change into v'/u∈R_A; v'+B3 spans the extension line. Conversely every indicated quotient point is a direct collision because the outside vector r u is in B4. This proves an exact criterion and avoids testing outer/outer point pairs.

It suffices to use one representative per F-projective u and per affine ratio orbit r→s r+t, s∈F*,t∈F. Scaling r scales the quotient point, and adding t changes r u by t u∈B3. Ratios in E give no extension outside W. The program stores each ratio class via projective multiplicative logs and selects its unique affine-orbit projective representative with constant F-coordinate zero in the fixed tower representation. Every orbit outside E has such a unique projective class; subtracting the constant F-coordinate from any representative gives it. This is a safe exact reduction, not a probabilistic filter.

Represent r u in the E-basis 1,θ,θ² as (a0,a1,d). If d=0 it is irrelevant; otherwise normalize d to its projective E representative by multiplying all coordinates by an F-unit. Projection modulo B3 then gives the exact index (a0−f(a1),d). Mark that quotient index forbidden. Stop a graph only when all 3,875 indices have been marked; if any remain, they would be checked separately by all 24,336 projective products. Random shuffling changes only the order of ratio processing, never which ratios are included. Cache the normalized product coordinates for the 31×125 possible graph points x(z+θ); this cache is independent of f except for which z=f(x)/x is chosen and the subtraction f(a1). All arithmetic is finite field arithmetic.

## 3. Complete reproducible census

The [exact C++ implementation](../sims/height_four_quinary_span_two_full_agent20.cpp), blob 32dc18a6fa931bf8f6265873eafb69209760abac, uses the same fixed field E=F_5[Z]/(Z³+Z²+1), K=E[T]/(T³−7T−1), as the graphmask census. E arithmetic uses base-five coefficient codes, K uses base-125 tower codes, and the complete projective logarithm table has size 488281. The cubics are irreducible by complete root checks; the outer polynomial is selected by the code. Every nonzero field element is assigned exactly one projective log class, with all scalar multiples included. The θ-coordinate table is bijective because θ has degree three over E. The code counts each orbit and every graph/quotient class. Compile g++ -O3 -march=native -std=c++17 with assertions enabled; the exact four local shards run as "./span2 START COUNT":

| START | COUNT | Graphs tested | Quotient classes | Uncovered | Marking attempts |
|---:|---:|---:|---:|---:|---:|
| 0 | 454 | 4903200 | 18999900000 | 0 | 160987742719 |
| 454 | 453 | 4892400 | 18958050000 | 0 | 160628719053 |
| 907 | 453 | 4892400 | 18958050000 | 0 | 160637195701 |
| 1360 | 453 | 4892400 | 18958050000 | 0 | 160621706707 |
| Total | 1813 | 19580400 | 75874050000 | 0 | 642875364180 |

All four shards finished their stated ranges, no witness. The theorem follows from the exhaustive parameter reduction and the quotient-coverage lemma. This is a finite computational proof at author level, not a Lean theorem and not an independent review. The earlier 66,960 normalized-map and C=0 filter counts remain valid intermediate reductions; the present search covers all cubic-dependent constraints and does not rely on that filter.

## 4. Last non-scattered type: an exact new search method and completed affine parameter subfamily

A class-III space has unique weight-two E-line; independently scale it to E and the intersection to H. Thus A/H is a two-space U⊂K/H with E-independent projected basis in K/E. There are exactly 12,613,125 such U (see the scalar classification). The class-IV partner is uniquely normalized B(θ,k)={x^5+θx+t(θ²+k)} for θ∉E and k∈E.

For each fixed θ use the 125-bit ratio masks of B(θ,k) from the diagonal census. For each projective line F(u+H) in K/H, compute the live mask for H+Fu by comparing the six H projective points with the 25 lifts u+h, h∈H. Any collision plane in this three-space meets H, so this is exact. For each candidate U, intersect the six masks corresponding to its six projective quotient lines. If any k remains, the only possible untested collision planes are disjoint from H. Each such plane projects isomorphically to U, so for a fixed quotient basis u,v its unique lifted basis has the form u+h_1,v+h_2. Test the 25² ratios of these lifts; F-fractional-linear invariance again proves exactness. This covers all collisions and is much faster than enumerating every ratio of each four-space.

The [exact implementation](../sims/height_four_quinary_class_three_agent20.cpp) blob c284830033298370f419f4c98c8a51d11ccdbf08 enumerates the seven-dimensional F-quotient K/H with trace coordinate in E/H and the two other E-coordinates, all F-two-spaces by RREF, and rejects E-dependent projected bases by the 2×2 E-determinant. Each run asserts the exact count 12,613,125. For the entire affine family θ=T+a, a∈E (base-125 field codes 125 through 249), all 125 runs finished:

    theta=125 through 249 inclusive
    tested U per theta=12613125
    total U=1576640625
    total U with nonempty mask after six quotient-line tests=19511702
    total surviving (theta,U,k) after six-line filter=19681980
    witnesses=0

The total 197,080,078,125 (θ,U,k) parameter pairs are excluded by exact masks. Reproduce by compiling the C++ file as above and running "./class3mask THETA" separately for all integer THETA=125..249. The program is reusable for any θ∉E, and a complete class-III/class-IV census would require all 217,000 canonical θ Frobenius representatives; the current affine family is only a restricted subset, not an unrestricted class-III exclusion. The other class-IV relative cores remain open. No original-problem count increment.

## 5. Handoff

The strongest new q5 degree-nine frontier is now: both blocks E-span three, full nine-dimensional product span, neither a progression-space, at least one E-scattered. For class-III/class-IV pairs use the six-quotient-line/625-lift bitmask method above; for two E-scattered blocks use the 59,310 exact relative core classes (three diagonal classes excluded) and seek further algebraic pruning before large computations. The exact class-II exclusion is complete; do not redo it or the previous progression, E-line, or diagonal censuses. Independent mathematical review and external priority confirmation remain pending. The broad original and unrestricted quinary degree nine remain unresolved.
