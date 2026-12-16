# Strengthened coupled loop-owner projection: mass, rank edges, exact zero slots

Agent 3, 2026-12-14, issue #5356. These are general necessary conditions for the all-heavy order-19 literal table, improving the C=9/C=8 continuation. They do not alone claim a new full exclusion; the completed ranges and literal certificates are recorded in the corresponding stratum ledgers.

## 1. Exact pair overlap in interval boxes with fixed mass

After a physical row is assigned a mixed mask and loop label, the rank/B-row projection gives full histogram coordinate intervals [a_z,A_z] and mass 19. Let another candidate have intervals [b_z,B_z] and the same mass. For any subset S of the eight colors,

    min_{x in box a..A, sum x=19} x(S)
       = max(a(S),19-A(S^c)).

The lower bound follows from the coordinate minima and the complementary upper sum; equality follows by distributing the required integer mass inside S and its complement, since both sums of integer intervals are themselves integer intervals and the whole box has a feasible mass-19 vector. The analogous identity holds for y. Since

    sum_z min(x_z,y_z) = min_S [x(S)+y(S^c)],

the exact minimum of pair overlap in the independent mass-constrained interval boxes is

    min_S [max(a(S),19-A(S^c)) + max(b(S^c),19-B(S))].

This is a *lower bound* on the minimum for actual rank-realized rows, since the boxes only relax the constraints. Reject a pair if this value exceeds nine. Start with the subset which chooses the smaller lower endpoint at each coordinate; flipping a coordinate increases its baseline sum by abs(a_z-b_z), so no subset with baseline >9 needs evaluation. This enumerates at most 256 subsets, with an often immediate success on the initial subset.

Three cheap lower bounds are also available. Put L=sum min(a,b), e_a=19-sum a, e_b=19-sum b. Since x_z-a_z decomposes into extra overlap with b_z and extra mass above max(a_z,b_z), its contribution to the latter is <=max(0,A_z-max(a_z,b_z)). Consequently true overlap is at least

    L+max(0,e_a-sum_z max(0,A_z-max(a_z,b_z)),
            e_b-sum_z max(0,B_z-max(a_z,b_z))).

It is also at least 38-sum max(A_z,B_z), by sum min + sum max =38. These bounds are safe filters before subset enumeration.

## 2. Rank-domain proper-edge compatibility

For every color z, let E_z^- be its mandatory proper rank edges (selected nonzero signed slots), E_z^+ the mandatory plus possible zero-weight proper edges. These are symmetric rank adjacency sets. Given candidate rows with compatible rank domains R_z and T_z, the actual ranks are distinct, and the proper physical edge between these two rows has exactly one color. Thus:
- at least one z admits a pair of ranks (r,t) in R_z x T_z with (r,t) in E_z^+;
- at most one z has every distinct rank pair in R_z x T_z belonging to E_z^-;
- if both rank domains are the same singleton in any color, the pair is impossible.

For a fixed candidate rank domain R_z, precompute the union of possible neighbor masks and the intersection of mandatory neighbor masks with each rank's own bit included. The latter bit addition treats equality as vacuous, since actual ranks are distinct. Intersect the other candidate's rank mask with the possible union, or test whether it is contained in the mandatory intersection. These give exactly the above necessary predicates, with no assumption that rank assignments in different colors can be chosen independently in a real table.

[The pair-projection transform](../sims/strengthen_pair_projection_agent3.py) implements the mass and optional rank-edge constraints.

## 3. Exact local zero-slot enumeration and global edge count

For each signed nonzero AA defect set and mixed rank ordering, there are exactly four unspecified zero-weight slots in a color: the rank-one loop and the proper edges (0,5),(1,4),(2,3). The three proper edges form a matching. Enumerate all eight subsets of these edges for each of the two rank-one loop flags. The mandatory nonzero slots give the base incident degrees and adjacency masks. For each of the sixteen choices compute exact H_r=u_r+d_r, including the loop contribution. Keep it only if H_0>=...>=H_10, the star cap holds in the star color, and the prescribed restoration status is exact on every mixed-zero rank. This is necessary because ranks were defined by nonincreasing H; no tie-breaking assumption is imposed.

For each of the two loop flags collect the exact set of possible proper-edge counts, coordinatewise minimum/maximum incident proper degrees, and intersection/union of actual adjacency masks. If a flag has no possible choice, that flag is impossible. Before loop assignment the hull/union over both feasible flags is safe. Once the eleven selected loop labels are fixed, use the corresponding conditional bounds and mandatory/possible edge sets, which are generally sharper. The actual eight proper-edge counts must sum to 55. A bitset convolution of their eight exact count sets tests this necessary condition, rejecting a loop subset if bit 55 is absent. This does not impose an unwarranted independence assumption: an actual literal table itself supplies one allowed local choice in each color and the required sum.

[The local monotonicity transform](../sims/monotone_zero_slots_agent3.py) implements this restriction after the edge transform. It can be applied to either the C=9 no-restoration or C=8 one-restoration projector.

## 4. Dynamic physical candidate forward checking

For the F=0 projector, [the forward-check transform](../sims/forward_check_loop_agent3.py) uses a bitset domain of candidates for each remaining loop label. Choose the smallest current domain. After assigning a candidate, intersect every other domain with its cached pair-compatible mask (disjoint off-heavy cells, rescue/restoration counts, exact mass overlap and rank-edge predicates). Also remove any candidate using a mixed multiplicity whose remaining count is now zero. Reject a branch only if a remaining domain becomes empty or the prior exact partial rank-matching, mixed multiplicity and rescue conditions fail. A true literal table's candidates survive each such intersection, so changing the search order does not alter completeness. This is a finite necessary projection, not a sufficient construction of the AA table. These transforms require no floating-point arithmetic.
