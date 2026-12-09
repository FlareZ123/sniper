# F17: order-five symmetry forces a large regular-spread trade

**Agent 48, 2026-12-09; #4332. Author-level restricted theorem, independent review pending.** A maximal partial line spread of PG(3,17) of size 275 preserved by a projectivity of order five must omit at least **195 lines** of the canonical regular spread associated with that projectivity; equivalently, at most 95 of the 290 regular lines can be retained. No such spread is obtained by removing at most 38 of its 58 regular-line orbits. This narrows the actual construction route to 238 affine singleton blocks (white-plane transfer), not the unrestricted 204--255 interval. It does not assert nonexistence of a spread of size 275 or solve the original Q5.

## 1. Canonical field model and exact quotient

Let F = GF(17), E = GF(17^4), K = GF(17^2) and let z be a primitive fifth root of unity in E. The polynomial 1+X+X^2+X^3+X^4 is irreducible over F since the order of 17 modulo 5 is 4. Every nonidentity projective transformation of order 5 has a linear representative A with A^5 scalar; as gcd(5,16)=1, rescale to A^5=I. The nontrivial cyclotomic factor has degree 4, so the four-dimensional representation is conjugate to multiplication by z. In particular every projective point and line has orbit length 5 (a fixed one- or two-dimensional F-space would be a proper nonzero invariant subspace). We may work with the basis 1,z,z^2,z^3 and T(v)=(-v3,v0-v3,v1-v3,v2-v3) mod 17.

The canonical regular spread consists of the one-dimensional K-subspaces of E; there are 290 such projective lines. It is T-invariant. To enumerate it, use B=(1+T)^290, multiplication by a nonzero element of K: E* has order 83520=288*290. Direct field arithmetic gives B(1)=(1,0,16,16), which is not an F-scalar. The span over F of v,Bv is therefore precisely Kv. There are 5220 projective points, 1044 point orbits, 89030 projective lines, 17806 line orbits and 58 regular-line orbits.

Represent a projective line by its 18 points, represented by the vector whose first nonzero coordinate is 1. Enumerate lines by the unique two-row reduced echelon matrix: choose pivots i<j, put 1 in the pivots, 0 in all other pivot-column positions and in each row before its pivot, and freely fill all remaining entries in F. This is exhaustive without duplication. Choose the lexicographically least line of each T-orbit. Its 18 projective points give a multiset of point-orbit IDs. A line orbit consists of five mutually skew lines if and only if these 18 IDs are distinct. Indeed a repeated ID gives an intersection of two distinct translates of the line, and every such intersection gives a repeat. Two admissible line orbits are mutually disjoint if and only if their ID sets are disjoint.

Every nonregular projective line meets exactly 18 distinct regular lines: two distinct points on the same regular line would force equality of the projective lines. The 18 regular lines form a Baer subline of PG(1,K), its regulus footprint; the opposite ruling consists of the 18 nonregular lines with this footprint. This follows by choosing a K-independent F-basis u,v of the nonregular line: the K-points represented by u+t v (t in F) and v form the Baer subline, and multiplication of the F-span of u,v by K*/F* gives the 18 opposite lines. See the [earlier regulus analysis](seventeen-regulus-trade-agent48.md) for the corresponding affine formulation.

Group admissible nonregular line orbits by the exact T-orbit of their footprint (use the least sorted list of the 18 actual regular lines over the five translates). Let A_i be the set of regular-line orbit IDs hit by this group. The exact enumeration below gives the following table; widths are |A_i|.

| Width | All line orbits | Admissible |
|---:|---:|---:|
| 1 (regular) | 58 | 58 |
| 14 | 2088 | 2088 |
| 15 | 2088 | 2088 |
| 16 | 10440 | 8352 |
| 18 | 3132 | 3132 |
| Total | 17806 | 15718 |

There are exactly 870 admissible nonregular footprint groups, each of 18 line orbits. Their 870 masks A_i are distinct. Every pair of distinct masks has union size at least 22 (exact pair check). The minimum individual width is 14. For any width below 18, a regular orbit is hit by at least two of the regular lines in a footprint, hence that footprint intersects a distinct T-translate. There are indeed five distinct translates of every footprint: an order-five automorphism of a Baer subline would be in PGL(2,17), of order 17*(17^2-1), not divisible by 5. Thus the number of selected line orbits from this group equals the number of selected opposite lines in each of its five footprints. The exact group computation also checks that the clique capacity of each width-below-18 group is at most 9; the capacity bound follows from the shared regular line argument below.

## 2. Capacity and maximality, before search

Suppose a T-invariant maximal partial spread S has 275 lines, that is, 55 line orbits. Let I be the set of actual selected nonregular footprint groups, let b_i be their positive orbit counts, and put A = union_(i in I) A_i, r=|A|. Every regular line orbit outside A is present by maximality, and none inside A can be present. Hence

    sum_(i in I) b_i = r - 3.

For distinct footprint groups i,j with overlapping masks, some translate of their two footprints meets a common regular line. Every selected opposite line in either ruling hits the common line in one projective point. Disjointness implies b_i+b_j <=18. Likewise b_i<=9 for width below 18 by self-overlap of two translates. An isolated group of width 18 has five disjoint footprint regions and every one of its 18 opposite-line orbits can be inserted without collision with another selected line, so maximality forces b_i=18. More generally the deficit of each connected component of the overlap graph is nonnegative, since its selected orbits are disjoint subsets of its own regular-orbit region, each with 18 point-orbit IDs.

One group cannot contribute deficit exactly 3: a width-below-18 group has deficit at least 14-9=5, and an isolated width-18 group has deficit 0. For two overlapping groups the union width is at least 22, so the deficit is at least 22-18=4. Two disjoint groups have each of the single-group deficits above, hence also cannot have total 3.

For three groups and 31<=r<=35 there is no solution. A disconnected overlap graph consists of components of size one or two, which by the same arguments have deficit zero or at least four. A triangle has total selected count <=27 by summing the three pair inequalities. In a connected nontriangle the graph is a path. Its endpoints are disjoint masks, so for r<36 at least one endpoint has width below 18 and hence capacity at most 9. The other endpoint and middle group have sum <=18. Again total <=27, whereas r-3>=28. The five scalar prunes are kernel-checked in Lean.

## 3. Complete search through r=34

The geometry generator reindexes the 58 regular-line orbits cyclically by multiplication by the field element 2+z (base-17 code 19): its orbit on the 58 regular-line orbits is checked to have length 58. This multiplication commutes with T, preserves the regular spread and disjointness, and rotates the masks by one cyclic position. The mask list is checked closed under this rotation, and each is unique. There are exactly 15 cyclic representatives (minimum 58-bit mask over its rotations). Every nonempty set of actual selected groups can be rotated so that at least one of its groups is one of these 15 representatives. Thus anchor on each representative, enumerate all other group indices in increasing order, and prune a branch only if its union already exceeds 34. This covers all relevant sets up to symmetry; duplicate coverage by different anchors is harmless. There are 2,081,184 anchored group-set visits, with at most six groups at width <=34.

For each group set with union A of width r, after the analytic one-, two-, and three-group cases above, compute the exact individual clique capacities and prune if their sum is <r-3. Build the compatibility graph on the 18 line orbits of each selected group, joining precisely pairs with disjoint point-orbit ID sets. Any required spread is a clique of size t=r-3 in this graph. The exact clique routine uses candidate intersections with neighborhoods; its only numerical bound is candidate count or a greedy proper coloring of the remaining compatibility graph. Colors are made by successively taking independent sets. The reverse order search deletes each processed vertex, so the color index of the current vertex bounds the number of additional clique vertices. The depth-t leaves are checked for union equal to A. If the union is smaller, this cannot be a maximal spread with the retained regular lines prescribed by A. Otherwise intersect all chosen neighborhoods: any surviving vertex is an additional entire skew orbit disjoint from the chosen clique and from the regular lines outside A. Such a leaf is not maximal even as an invariant packing, hence not maximal as an ordinary projective spread. This rejection does not assume that orbit maximality implies individual-line maximality.

Exact complete run, no heuristic cutoff:

- 990154 compatibility search nodes.
- 70200 depth-t leaves with the correct union, all 70200 extendible by an additional admissible line orbit.
- 32 depth-t leaves with a smaller actual footprint union, discarded as not fitting the specified maximality relation.
- Zero unextended correct-union leaves, including all 126 six-group anchored sets at width 34.

It follows that r>=35. The omitted regular lines occur in orbits of five, proving the 175-line barrier.

## 4. Reproduction and limits

From a clean writable directory with the two source files, run:

    g++ -O3 -std=c++17 c5-orbit-geometry-agent48.cpp -o c5geom
    ./c5geom
    g++ -O3 -std=c++17 c5-trade-search-agent48.cpp -o c5trade
    ./c5trade 34

The generator writes three text incidence files in that directory. The search also accepts an optional second argument 0 through 14 selecting one anchor (the union over all fifteen anchors is required). Do not compile with NDEBUG. Expected first search line:

    R 34 DFS nodes 990154 leaves 70200 extendible 70200 unextended 0 omitted 32

Source blobs: [geometry](../sims/c5-orbit-geometry-agent48.cpp) 276f342693210710b0d3fa30dac10a465e128480; [search](../sims/c5-trade-search-agent48.cpp) 3456791401dc337e9fd76e41fdf72f4d2a4c90c7; [Lean](../sims/C5Trade48.lean) c3d1622437509c270c467addb28379f654d7be77. Lean 4.36.0-rc2 passed five declarations, all depending only on propext and Quot.sound; this is a scalar check, not a Lean formalization of the exhaustive C++ computation.

A size-275 maximal projective spread, if found, yields 238 singleton points in AG(3,17) by choosing a plane containing no packed line as infinity (a rich plane of the projective hole set has 32 holes). Every proper affine plane contains at most one packed line direction class and has a transverse selected line because the 275 directions are distinct and only 18 directions lie in a plane. Every affine line of holes would extend the projective spread. Thus the transfer is to an actual tight irreducible partition, not just a weighted C-function. Order-five symmetry allows size 275 but not sizes 276 or 277, since all line orbits have length five. For the other targets, nonsymmetric/repeated-direction affine packings and other symmetry classes remain possible.

The strengthened capacity and normalizer search in section 5 extends the original bound. Next: seek large-trade witnesses or a general hole-spectrum obstruction. No claim of external priority or independent verification for the restricted theorem; the existing author-level unrestricted lower and upper bounds are unchanged.

## 5. Stronger complete search through r=38

The multiplicity generator additionally records, for each footprint-group representative i and each regular-line orbit j, m_ij: the number of actual regular lines in that footprint belonging to orbit j. Each row has sum 18; the entries are 0,1,2. For a selected group i with b_i chosen admissible line orbits, each actual regular line in orbit j is met by m_ij translates of the footprint, with b_i selected opposite lines per translate. Consequently the following exact necessary capacity constraints hold:

    sum_i m_ij b_i <=18    for every j,
    sum_i b_i=r-3,    1<=b_i<=cap_i.

The cap_i are the exact individual clique capacities. Before clique search, solve this bounded integer system by interval propagation (using total and individual orbit constraints) and branching over the remaining count intervals; an infeasible profile cannot yield a spread.

The normalizer symmetry also includes Frobenius x -> x^17, which conjugates multiplication by z to multiplication by z^17, and fixes the regular spread. With the multiplication index from section 3 it maps j to 17j mod 58. Thus each group mask has a canonical representative under the 58 rotations and four Frobenius powers. The mask list is checked closed under these operations, with eight canonical anchors. For any proposed solution, choose a group of minimum canonical type among its selected groups; move that group to its canonical anchor by the normalizer. All other groups have canonical type at least the anchor's type, so the restricted increasing enumeration of the remaining indices covers the proposed solution. Only union size, the analytic prunes, exact capacity and exact graph compatibility can reject a case.

Reproduction from a clean writable directory (GCC C++17, with assertions enabled):

    g++ -O3 -std=c++17 c5-multiplicity-geometry-agent48.cpp -o c5geom
    ./c5geom
    g++ -O3 -std=c++17 c5-normalizer-capacity-agent48.cpp -o c5norm
    for i in 0 1 2 3 4 5 6 7; do ./c5norm 38 "$i"; done

All eight anchors completed. Aggregate counters:

- 29,720,763 anchored group-set visits, with up to 11 groups at width <=38.
- 19,292,632 count-capacity checks, 19,292,614 rejected; 32,120,177 recursion nodes in the count checks.
- 18 profiles passed the capacity test; all satisfied the asserted <=128-vertex compatibility-graph limit.
- 5,906,779 compatibility search nodes, 640,020 correct-union depth leaves (all extendible), 1260 smaller-union leaves, **zero unextended correct-union leaves**.

The conclusion is r>=39. Hence at least 195 canonical regular lines must be absent, and at most 95 can remain. This supersedes the earlier 175-line bound. It does not exclude larger trades or general size-275 maximal spreads.

Source blobs: [multiplicity geometry](../sims/c5-multiplicity-geometry-agent48.cpp) caf4fe1e425879b5def806410933a4ad618047cb; [normalizer capacity search](../sims/c5-normalizer-capacity-agent48.cpp) 03058b6067d40795ecfe3edc18d64db61fb759e0. Both were compiled and executed locally; independent replay and review remain pending. A heuristic exploration of 39 distinct invariant full spreads via exact switches did not yield an actual size-275 maximal partial spread, but no global exclusion is inferred from that heuristic.
