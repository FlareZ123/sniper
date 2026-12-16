# Thirteen congruent convex spherical quadrilaterals: exclusion of all cases

Agent63, 2026-12-10. **Author-level partial theorem, independent review requested.** Together with the already recorded triangle and pentagon exclusions, this proves that 13 congruent convex nonlune tiles cannot tile the sphere. The all-odd-prime source problem remains open; 11 quadrilaterals are the distinct A109 lane.

## 1. Complete angle reduction

Use the polygon reduction and angle/corner conventions of [proof.md](../proof.md). For p=13,s=4, angle sum=30/13, each angle strictly between 2/13 and 1, T positive even and ≤14 (edge-to-edge excluded by Luk). Each vertex is a corner vector r of total degree between q+1 and floor((13q−1)/2), with q=1 for T, 2 otherwise, and r·α=q. Each of four labeled angles occurs exactly 13 times.

The exact C++ census [quad_census.cpp](../sims/quad_census.cpp) uses the rank-basis method, with a new grouping of affine planes by primitive exterior products. Set a_i=13α_i and eliminate a_3 using sum a_i=30. Write a row as (v,b) in Z^4, v_i=r_i−r_3, b=13q−30r_3. Any T equation has nonzero coefficient vector (constant r is impossible). Normalize it by gcd and sign. For each fixed T row t, collect proportional rows; these exhaust the reduced rank-one (original rank-two) case. Group all rows with coefficient vectors independent of t by the primitive six-coordinate wedge t∧r. Equality of nonzero primitive wedges is precisely equality of the two-dimensional augmented row spaces. Each group, plus all proportional rows, therefore gives exactly all admissible equations of that consistent reduced rank-two plane; rows with coefficient vector proportional but augmented vector not proportional cannot lie in such a plane. Count every plane once. This handles rank-deficient systems without assuming rational angles or feasibility.

For full rank, choose any two group representatives with nonzero coefficient determinant. Every possible full-rank affine system with the T row is represented, since replacing a row by another spanning the same plane with t does not change the augmented span. Compute the unique solution by integer cross products and determinant, normalize the common denominator, retain sorted angle tuples in the strict bounds. For each tuple scan all patterns. For each allowed pattern list, recurse on all multiplicities (0 through the minimum remaining label count divided by that row's nonzero component), exactly exhausting 13 of each label. Memoization returns a bitset of all possible T counts; total q sum is automatically 30 for a consistent system. Retain even 2≤T≤14. The recursion cannot produce bit indices ≥64 because there are only 52 genuine corners and each T uses at least two; all determinants and numerators are small bounded integers (p≤15 in this implementation).

Local exact output: 2010 patterns, 204 distinct nonconstant T lines, 294528 reduced rank-two planes, no rank-deficient survivor; 233150754 independent representative triples, 4043 admissible bases, 2045 distinct angle candidates, four full-rank survivors. The sorted labels A,B,C,D and all possible vertex types are:

| Case | angles / π, numerator over 13 | T type and possible counts | ordinary types |
|---|---|---|---|
| Q1 | (3,8,9,10) | AD; 2,4,6,8,10 | BCC, BBD, AADD, AAABC, AAAAAAB |
| Q2 | (4,5,10,11) | AAB; 2 | BCD, BBBD, ADD, AAAAC, AAAABB |
| Q3 | (4,6,9,11) | AC; 2,4,6 | BCD, ADD, AACC, AABBB, AAAAAB |
| Q4 | (4,7,9,10) | AC; 2 | BCD, AACC, AAABB, AAAAD |

The four sets have distinct angles. All multiplicity statements used below follow from the four label balances (six Lean declarations in Quad13Agent63.lean verify them, standard axioms only). In Q1, BCC=6, BBD=3, AAABC=1, AAAAAAB=0. In Q2 and Q4, BCD=11. In Q3 write the counts as t,b,d,e,f,g in the order AC,BCD,ADD,AACC,AABBB,AAAAAB. Then f+g=2, d=f+1, b=11−2f, e=1+f−t/2, t≤6, and b+d+f+g=14−f≥12.

## 2. A finite, rigorous exclusion of repeated side lengths

The three cyclic angle orders modulo dihedral symmetry are ABCD, ABDC, ACBD. Any equality between side lengths is adjacent or opposite. We show that no tiling of any candidate can have either.

### Adjacent equality

Write cyclic angles as A,B,C,D for this paragraph only, with the two equal sides meeting at B. The diagonal from A to C splits the convex quadrilateral into triangles with angles (θ,B,θ) and (A−θ,D,C−θ). These are actual nondegenerate spherical triangles since the quadrilateral is in an open hemisphere. Thus, writing angles in radians,

    D+|A−C|<π,
    max(0,(π−B)/2,(A+C−D−π)/2) < θ
    < min(A,C,(π+B)/2,(A+C+D−π)/2).

These are exactly the necessary positivity/excess/polar inequalities. Equating 1+cos of the common diagonal from the two cosine laws gives

    sin(A−θ)sin(C−θ)/sin²θ = (cos D+cos(A−C))/(1+cos B) = K > 0.

The left side is (sin A cotθ−cos A)(sin C cotθ−cos C), strictly decreasing on (0,min(A,C)) where both factors are positive. Therefore at most one θ. The script [quad_equal_certificate.py](../sims/quad_equal_certificate.py) loops over all four corners and three cyclic orders for each angle tuple. Impossible rational angle inequalities discard a case; otherwise a float quadratic root merely proposes a rational θ bracket. Exact Fraction sine/cosine intervals (from the earlier Machin/Taylor certificate) certify strict bracketing inside the necessary domain. By monotonicity every actual solution lies in the bracket. The spherical cosine law then gives certified intervals of width 5×10^−9 radians for the repeated length x and the two other lengths y,z. Strict cosine comparisons independently check all proposed endpoints. The certificate checks every nonzero integer vector (h_x,h_y,h_z) with L1 norm ≤Tmax+2 and excludes zero from its rational interval. In particular all three numerical lengths are distinct. If a candidate had a third equal side or another equality this would fail the check, not be silently ignored.

Every unmatched whole side belongs to a maximal seam. A seam with j pass-through T vertices has j+2 side occurrences if open, j if closed. Its chains have the same length. Subtract the counts by length class; the resulting relation has L1 norm ≤T+2≤Tmax+2. The certificate forces it to be the zero vector on every seam. Consequently each length class has even total multiplicity on each seam, and all other whole sides occur in equal matched pairs. But y,z each occur once in each of 13 tiles, an odd total. Contradiction.

### Opposite equality

Pass to the polar quadrilateral: its vertices are the consistently chosen inward unit side normals, its sides are π minus the original angles, and its angles are π minus the original side lengths. These standard polar identities follow by intersecting the two great-circle planes of neighboring sides, or the polar triangle construction; the polar of a strictly convex polygon in an open hemisphere is again strictly convex and lies in an open hemisphere. In particular it can be triangulated by a diagonal between the vertices corresponding to the two equal original sides. Let the two triangles have respective side pairs a,b and d,c along the polar boundary and common diagonal length t. Equality of original opposite sides means equality of the polar angles at the diagonal endpoints, so the endpoint angle differences of the two triangles must cancel. Their signs are the signs of b−a and c−d (opposite-side order); equal signs are impossible.

For clarity, the standard triangle identity for sides a,b,t and opposite angles U,V,W is
tan((U−V)/2)=sin((a−b)/2)cot(W/2)/sin((a+b)/2).
It follows by dividing cos V−cos U by sin U+sin V, substituting the spherical cosine and sine laws and using (1+cos W)/sin W=cot(W/2). Squaring and using cot²(W/2)=(cos t−cos(a+b))/(cos(a−b)−cos t) gives the needed equality. Put

    x=cos t, u=cos(a+b), v=cos(a−b),
    s=cos(c+d), w=cos(c−d),
    K1=(1−v)/(1−u), K2=(1−w)/(1−s).

Then

    K1(x−u)(w−x)=K2(x−s)(v−x),
    max(u,s)<x<min(v,w).

The strict interval is necessary from the triangle inequalities and perimeter<2π. The polynomial always has root x=1; if K1≠K2 its other root is (K2 s v−K1 u w)/(K2−K1). If sums of the two pairs agree, x=u=s is the other root; if their absolute differences agree, x=v=w is the other root. In either case it is a degenerate endpoint. The polynomial cannot then vanish identically, since identical sums and absolute differences would make the unordered pairs equal, whereas all four polar side lengths are distinct. For the other cases the rational certificate checks K2−K1 separated from zero and that the second root lies strictly outside the necessary interval. All 24 opposite-equality choices (two per cyclic order per angle tuple) are excluded.

The local output for adjacent shapes / opposite choices / exact relation checks was Q1 6/6/15744, Q2 8/6/1024, Q3 6/6/4992, Q4 8/6/1024. Total 28 adjacent shape brackets, 24 opposite cases, 22784 relation checks. Thus all four side lengths must be distinct in any tiling.

## 3. Distinct-side seam geometry

At a vertex, a ray between two genuine corners with different whole-side lengths is a mismatch: both whole sides start there but the shorter ends before the longer, at a T-junction. This ray is the endpoint ray of an open seam. Conversely, an open seam endpoint is such a ray, since if both sides have equal length they end at the same next vertex and have no pass-through before it. Every T has one straight sector, connecting its two boundary rays into a unique seam pass-through. Other rays at T are between genuine corners and can themselves be seam endpoints. Closed seams have no endpoints. Thus the total number of mismatches across all vertices is at most 2T. At an ordinary vertex with no mismatch, each incident side class occurs evenly among its genuine corners (each ray matches). For four distinct side lengths, the mod-two incidence map from corner counts to side counts is that of a 4-cycle, whose kernel consists exactly of the all-even and all-odd vectors: each side joins two adjacent corner labels. In particular BCD, ADD, AABBB and AAAAAB have a mismatch for every cyclic order.

Q2 and Q4 have 11 BCD vertices but T=2, impossible since 2T=4.

Q3 has at least 12 ordinary mismatches, and T≤6. Hence equality throughout: T=6, exactly six open seams with one pass-through each, and zero mismatch at the T vertices on their nonstraight rays. Every T is of type AC. Their shared nonstraight ray must match side lengths, so A,C must be adjacent in the prototile (distinct side lengths), and the side along that ray is their unique common side type. The two shorter sides on the broken chain of each single-junction seam are therefore the fixed other side at A and fixed other side at C. Their sum must be the same longer side type for every seam, again by distinctness. The entire multiset of exceptional whole sides consists of six copies of the same three-type multiset and thus has even counts; all others are paired. Each of the four side types occurs 13 times, contradiction.

## 4. Q1: opposite T corners

The only T type is AD. Suppose A,D are opposite in the cyclic order. Color each side incident to A by 0, each side incident to D by 1. They partition the four distinct lengths. At each T the two broken-side types have different colors, and the shared nonstraight ray between A and D is a cross-color mismatch. Each pass-through changes color on exactly one of the two seam chains. Thus for an open seam of j pass-throughs the number k of cross-color endpoint mismatches has k≡j mod2 and k≤2, hence k≤j; a closed seam supplies none. Summing, there are at most T cross-color mismatch rays in the entire tiling. The T vertices already use T of them on their nonstraight rays. But every BCC ordinary vertex requires at least one: B and C each have one side of each color, so the three corners contribute three incidences of color 0, an odd number. A vertex with only same-color pairings would have even count. There are six BCC vertices. Contradiction.

## 5. Q1: adjacent T corners and a short excluded side

If A,D are adjacent then B,C are adjacent. We prove that side BC is strictly shorter than both sides incident to A. This is a geometric consequence of the Q1 angles, independent of side equalities.

In the polar quadrilateral split by the diagonal joining the vertices flanking the polar vertex for side BC (equivalently flanking the one for AD). One triangle has side pair b,c=5π/13,4π/13 in either order; the other has a=10π/13,d=3π/13, with a+d=π. Write t for the common diagonal and x=cos t. Then 7π/13<t<9π/13, so

    xlo=cos(9π/13) < x < xhi=cos(7π/13)<0.

Let φ,χ be the respective angles opposite t, at the polar vertices for BC,AD. Their cosines are affine functions of x:

    cos φ=(x−cos b cos c)/(sin b sin c),
    cos χ=(x+cos² d)/sin² d.

At xlo, cos φ=−1<cos χ; at xhi, cos χ=1>cos φ. Hence φ>χ throughout, giving length(BC)<length(AD).

For the other original side incident to A, the corresponding polar vertex angle is θ+ψ, where θ in the b,c triangle is opposite c and ψ in the a,d triangle is opposite d. The cosine laws give

    cos θ=(cos c−cos b x)/(sin b sqrt(1−x²)),
    cos ψ=cot d sqrt((1+x)/(1−x)).

Since b,c acute and x<0, the first cosine decreases with x (derivative sign cos c x−cos b<0), so θ is at most θ(xhi). The second cosine increases, so ψ is at most ψ(xlo). Also φ is at least φ(xhi). The rational Taylor interval checks in q1_short_side_certificate certify, for either order of b,c, θ(xhi)<26/25, ψ(xlo)<47/50, φ(xhi)>2 radians (use squared positive cosines for the first two comparisons). Thus φ>θ+ψ since 1.04+0.94<2. The BC side length, π−φ, is strictly shorter than the other A-incident side as well.

Every pass-through T has genuine corners A,D. A whole side of type BC cannot meet a pass-through as a corner break on its chain, because its endpoints are neither A nor D. Therefore if BC occurs on a seam with any pass-through, it must be the sole whole side on one chain (a closed seam cannot contain it, because the chain would then have no breaks and a side <π cannot cover the full circle). The other chain has at least one pass-through, where one of its two consecutive sides is incident to A. That side alone is strictly longer than BC, impossible for equal chain lengths. Thus no BC side is unmatched. All occurrences of BC must be paired whole-side to whole-side, impossible for its odd multiplicity 13 and distinct lengths. Q1 is excluded.

## 6. Consequence and reproduction

All four cases are impossible. Combining [triangle exclusion through 25](odd-triangle-exclusions-through25-agent63.md), [p13 pentagon exclusion](p13-pentagon-exclusion-agent63.md), and Euler s≤floor(6−12/13)=5, there is no nonlune convex congruent 13-tile spherical tiling.

From this directory's parent (problem root):

    g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/quad_census.cpp -o /tmp/quad13
    /tmp/quad13 13
    python3 sims/quad_equal_certificate.py
    lean sims/Quad13Agent63.lean

The computation uses only exact integers/Fractions for exclusions; float roots merely propose brackets subsequently validated. No optimization solver is used in the proof. The six Lean declarations check multiplicities and cross-endpoint inequality, not the C++ census or polar/seam geometry. Independent mathematical and computational review and external priority assessment remain outstanding. No claim to resolve MO 518030 for all primes or to increment the verified complete-solution count.
