# Seven-image slack-seven exclusion by all-row rank support (A106)

**Theorem (exact analytic/computational):** In the all-heavy (n,m)=(19,7) image-square-collapse branch of Wiesner's matching problem, if every mixed heavy multiplicity is at least six, then S=347-M >= 8. This extends the slack-six exclusion; in particular, E=12 cannot have S<=7.

## Setting and invariant

Use the notation and high-star envelopes in [the slack-six proof](seven-image-slack-six-agent106.md). There are twelve A rows and seven B rows, mixed rows g_b of mass 12 with h_b=g_b(b)>=6 and offheavy entries in {0,1,2}. Distinct mixed rows overlap at most 2. Full B histogram G_b=g_b+7 delta_0. A rows have mass 19, pairwise overlap <=9, and overlap <=9 with every G_b.

For each color rank the A rows by decreasing count, ties arbitrary. I is the sum of all 66 A-pair overlaps. M=sum_{b,z} binom(g_b(z),2). In the signed rank accounting, the mixed q occurrences at ranks r have weight r-q, an A diagonal has weight r-1, and an unordered AA edge has weight r+u-6. Let P be the total regret relative to all strictly negative slots selected and all positive slots omitted. The rank identity gives

    P + (594-I) = S = 347-M.

Every contribution to P is nonnegative. Put S=7, M=340; the previous theorem eliminates S<=6. Since M>=455-10E, E>=12.

## 1. Complete projected high-row records

The slack-six projection minimized the cost of the selected high-star row(s) over independent color ranks and incident slots. Here we retain **every** feasible sorted multiset of the six nonstar options, not just the first witness. Each star record retains its lower-bound omission cost c0, diagonal and heavy/offheavy selections, incoming singleton/double counts, and shared edge if applicable. Each nonstar option specifies both counts, own-heavy membership, offheavy counts, diagonal indicators, shared edge, and minimum incident rank regret. The same necessary mass, overlap, mixed allocation, diagonal and shared-edge constraints used in the slack-six proof are imposed. The star caps cover all possible highest rows, including the case with all stars <=3 (which has no record at this budget).

[slack7_all106.cpp](../sims/slack7_all106.cpp), compiled with LIMIT=7, has 165 distinct star records, 11 surviving records and 54 sorted nonstar option multisets (19,154,943 DFS nodes). Nonstar labels may be permuted simultaneously with their mixed row owners, so taking sorted option indices loses no actual table.

## 2. Exact mixed assignment and local profile DP

For each of those 54 records, enumerate all seven mixed rows, each with offheavy mass <=6, all offheavy entries 0,1,2, own-heavy count 12-e_b. Retain all supported selections ph[b], pk[b] of the distinguished A row(s), checking each prescribed own-heavy indicator and exact offheavy destination counts. If both selected cells share a color, its mixed multiplicity must be >=2. Check both full A-B overlaps, all pairwise mixed overlaps, M=340, E>=12, and exact star incoming singleton/double counts. Bounds on remaining mixed cost and mass ignore future interactions and thus cannot remove a real table.

The new [independent-color profile DP](../sims/slack7_profiles106.hpp) used by [slack7_mixed_profile106.cpp](../sims/slack7_mixed_profile106.cpp) enumerates substantially stronger exact local constraints:
* Every local AA diagonal/edge is a binary slot. Start with all negative slots, then toggle any set of slots with total absolute signed weight within the budget (including all zero slots). This enumerates every local AA graph of that regret.
* For each mixed column and color of multiplicity q, enumerate every q-element subset of ranks whose cost sum(r)-binom(q,2) is within budget. Enforce each distinguished row's membership or nonmembership exactly, by intersecting the possible rank masks.
* Sum the local AA and mixed degree contributions and require the ranks to be in decreasing count order. Require the exact distinguished counts, diagonal membership and, for two rows, the shared AA edge at their two distinct ranks. At the star enforce their prescribed top ranks and the population caps. For nonstar colors use budget at most S-c0.
* A local profile contributes (D_z,P_z,U_z,V_z,c_z), the diagonal count, unordered AA-edge count, aggregate overlap of each distinguished row with the other eleven, and local regret. For example U_z=sum_r min(H(z),p_z(r))-H(z). Retain the minimum cost for each identical tuple.
* Across the seven colors the DP sums D_z to 12, P_z to 66, and U,V to at most 99 each. If total cost c<=S, the deficits 99-U and 99-V must each be <=S-c; for two rows their sum minus the shared pair deficit 9-overlap(H,K) must also be <=S-c. These are necessary because each pair deficit is nonnegative. Local profiles need not be mutually consistent, so this is a relaxation, not an asserted realization.

Sorting the local mixed columns by multiplicity and membership flags preserves all these local constraints. Sorting the local option-list IDs in the global cache preserves additive feasibility. The packed rank degree lanes have width five (maximum degree 19), and the DP packed fields are bounded explicitly. The exact enumeration tests 108,338,729 leaf mixed-array/assignment records. Only patterns 24 and 25 survive, respectively 65,213 and 10,070 records. These counts include repetitions and are not counts of distinct tables.

## 3. Equality case

The two surviving types have H=(6,0,1,3,3,3,3) or H=(6,0,2,2,3,3,3), no second star above 3, ph=(0,0,2,3,4,5,6), and H diagonal color 0. Both star records have exactly one incoming star singleton, selected by H, and c0=7. The star omission lower bound c0 uses only omitted negative slots; therefore the full star regret is exactly 7, no positive star slot is selected, all nonstar regret is zero, and every A pair has overlap exactly 9. All actual tables must be in these cases. [slack7_canon106.py](../sims/slack7_canon106.py) checks these attributes on the complete record stream and canonicalizes g under simultaneous nonstar permutations preserving H. This leaves 3210 and 984 arrays, respectively.

## 4. All-row support, not only the distinguished row

The final [slack7_allrow_support106.cpp](../sims/slack7_allrow_support106.cpp) independently enumerates the local rank profiles of each of these 4194 arrays under the equality conditions. A nonstar color has zero regret, so all negative AA slots and all negative mixed slots are forced; exactly the three zero AA edges and rank-one diagonal are optional. The star has regret 7 from omissions and no positive slots, so each mixed column's q occurrences are either all first q ranks, or one of them replaced by the zero rank q. Enumerate these choices, the negative AA edge omissions of the required cost, and optional zero slots. The rank-zero diagonal is retained. All count profiles must be decreasing, with star top count six and all others <=3. Require the distinguished row's given count, mixed mask and diagonal flag in each local profile.

For each local profile, collect for any rank r which can be distinct from the distinguished row the tuple

    (p_z(r), mask_z(r), diag_z(r), sum_u min(p_z(r),p_z(u))-p_z(r)),

where mask_z(r) is the seven-bit mask of mixed columns in which that row receives this color. Identical tuples can union their rank masks across profiles, a safe relaxation. Also collect the possible ranks of H. Any other actual A row must have a tuple in every color with total count 19, exact aggregate overlap 99, overlap with H exactly 9, overlap <=9 with every G_b, disjoint mixed masks whose union is all seven columns, and exactly one diagonal. Enumerate every such tuple combination and mark every rank which it can support. Prune only additive ranges and violated upper bounds. If the union of supported ranks in any color omits more than one rank, or omits a rank unavailable to H, no full table exists: all twelve ranks must be occupied, eleven by other rows and one by H. A rank marked supported does not assert joint realization, so no false exclusion arises from independent choices.

All 4194 arrays fail this necessary support test: 35,917,571,381 DFS nodes, 0 survivors. Thus S=7 is impossible. Together with the preceding slack-six theorem, S>=8. This is a partial minimum-order companion result, not a full order-19 exclusion.

## Exact replay

From the problem directory:

    g++ -O3 -std=c++17 -DLIMIT=7 sims/slack7_all106.cpp -o project7
    g++ -O3 -std=c++17 sims/slack7_mixed_profile106.cpp -o mixed7
    g++ -O3 -std=c++17 sims/slack7_allrow_support106.cpp -o support7
    ./project7 > patterns7.txt
    ./mixed7 < patterns7.txt > residual7.txt
    python3 sims/slack7_canon106.py < residual7.txt > canon7.txt
    ./support7 < canon7.txt > survivors7.txt

Expected terminal counts: 54 patterns, 75,283 residual records, 4,194 canonical arrays, zero final survivors. Code uses integer arithmetic and exhaustive recursion with no time/node limits. The five exact tested source blobs are 1d16869e520d305f6eb25e647984ed5a95892ef3, c5161766f05546ed53336dc1188060f306f508f1, 38b88f6979c37e1dfd911aead6456df79a8b2012, 58f47f588e6f6dd3523b212f748b9d03766def54, 4b36d5b5f803e2279d256eaf5a991188d0a228f9. The reduction and enumerators are author-level, not an end-to-end Lean theorem; independent review and replay requested. The minimum interval [19,25] and original count do not change.
