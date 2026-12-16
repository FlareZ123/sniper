# Physical-cell requests from sparse mixed layers

Agent 101, 2026-12-14, Director issue #5356. **Author-level structural theorem.** Higher mixed layers of size one or two impose costs when competing colours request the same physical AA cell. These costs add to the mixed-support restoration bound. The theorem applies to arbitrary mixed layers; its cyclic C=2 specialization restricts restorations and supplies the normal form used in the separate [complete cyclic exclusion](c2-cyclic-exclusion-agent101.md). M=309 as a whole remains open.

## 1. Literal quantities and disjoint resources

Use the literal eleven-row, eight-colour setting of [the four-way split budget](split-budget19-agent9.md) and [the restoration theorem](restoration-rank-agent101.md). Write d for the symmetric AA degree array, u for the mixed histogram, H=d+u, and rank physical rows separately by decreasing H in each colour. The zero-based rank of x in colour z is r_z(x).

For colour z let A_z be its AA signed-slot regret. A loop at rank r has signed cost r-1, and an unordered edge at ranks r,s has signed cost r+s-5. Consequently A_z is the sum of selected positive slot costs and omitted negative slot magnitudes. Let

    U_z(j)={x:u_xz>=j},
    B_z(j)=sum_{x in U_z(j)} r_z(x)-binom(|U_z(j)|,2).

Every B_z(j) is nonnegative, and the rank/layer identity is

    P+X=sum_z [A_z+sum_{j>=1}B_z(j)].                    (1)

Put U_z=U_z(1), p_z=|U_z|, F_z={x:u_xz=0,d_xz>0}, and f_z=|F_z|. Define

    Phi=sum_z [f_z(p_z-5)+binom(f_z,2)].                 (2)

The proof of the restoration theorem uses **only** the selected positive AA slot costs and the first-layer terms B_z(1) to obtain Phi. It does not use any omitted negative slot or any B_z(j) with j>=2. Thus all the resources used below are disjoint from that proof.

## 2. Loop and edge request theorem

For each colour z, make up to two requests:

- If a mixed layer U_z(j) with j>=2 has exactly one row x, request the loop xx in colour z and reserve one such layer.
- If a mixed layer U_z(j) with j>=2 has exactly two rows x,y, request the unordered edge xy in colour z and reserve one such layer.

The layers are nested. All singleton layers of a colour have the same row, and all two-row layers have the same pair. Selecting one layer of each existing size therefore reserves distinct layers and distinct AA slots within the colour. No layer or omitted-slot penalty is used twice.

**Theorem 1 (literal request cost).** Let N_1 count loop requests whose actual AA loop is not their requested colour, and N_2 count edge requests whose actual AA edge is not their requested colour. Then

    P+X >= Phi+N_1+4N_2.                                (3)

**Proof.** A reserved singleton layer has gap r=r_z(x). If the requested loop is absent in colour z, its omitted-negative penalty is (1-r)_+. Hence

    r+(1-r)_+ >=1.

If the loop is present, its layer gap is still nonnegative, and no positive AA cost is used here.

A reserved two-row layer has gap r+s-1. The ranks are distinct nonnegative integers, so r+s>=1. If its edge is absent, its omitted-negative penalty is (5-r-s)_+, and

    r+s-1+(5-r-s)_+ >=4.                                (4)

If the edge is present, the layer gap remains nonnegative. The coefficient four in (4) is exact: equality holds whenever 1<=r+s<=5. The coefficient one for a singleton is also exact.

Sum over the requests. Within each colour their layers and omitted slots are disjoint. Across colours the terms in (1) are distinct, even when the requests refer to the same physical cell. The restoration proof already reserved only first-layer and selected-positive resources, so adding its lower bound Phi is valid. QED.

Let L_x be the set of colours requesting loop xx, and E_xy the set requesting edge xy. A physical AA cell has exactly one colour. Therefore at least |L_x|-1 of its loop requests, and at least |E_xy|-1 of its edge requests, fail. Set

    T(u)=sum_x max(|L_x|-1,0)
         +4 sum_{x<y} max(|E_xy|-1,0).                   (5)

**Corollary 2 (histogram-only pressure).**

    P+X >= Phi+T(u).

At M=309 this gives the necessary restriction

    C+D+Phi+T(u)<=12.                                   (6)

The stronger literal inequality (3) retains actual AA cell labels. Equation (6) does not assume that the different requests or different colour minima can simultaneously be realized.

## 3. Complete normal form of a cyclic C=2 receiver graph

At C=2 there are no mixed rescues, because a rescue costs at least h_z>=7. For each colour, group its incoming off-heavy singleton occurrences by their receiving physical row. Let the positive group sizes be k_xz. Their exact mixed excess is

    C_z=sum_{x<y}min(k_xz,k_yz).

The receiver graph is bipartite, with the nondefault rows on one side and the active receiving colours on the other; its edges are the nonempty groups. A9's default-row theorem requires at least eight nondefault rows.

**Proposition 3.** If this graph has a cycle at C=2, it has precisely the following form:

1. Two colours z,w each have two receiving rows, and these are the same pair x,y. They form the unique four-cycle.
2. Both split colours have one group of size one: min(k_xz,k_yz)=min(k_xw,k_yw)=1.
3. Every one of the other six colours is active, unsplit, and has its own separate receiving row.
4. There are exactly eight nondefault rows and three defaults; no further group merging occurs.
5. Neither z belongs to S_w nor w to S_z.

**Proof.** A colour of receiver degree g contributes at least binom(g,2) to C. Thus every degree is at most two, and there are at most two degree-two colours. Any cycle must use both of them and is exactly the four-cycle x-z-y-w-x. Each contributes exactly one to C, proving the group-size claim.

If c<=8 colours are active, there are c+2 receiver edges. The four-cycle uses four edges but only two row vertices. Even if every other edge has a separate row, there are at most 2+(c+2-4)=c<=8 row vertices. The required eight forces c=8 and equality throughout, giving the other six distinct pure receivers and exactly three defaults.

Both x and y receive z and w. Without rescue, both retain their own-heavy bits in columns z and w. An off-heavy w in column z could therefore occur in neither of w's two receiving rows, a contradiction. The reverse direction is the same. QED.

Each split colour has mixed layer U(2)={x,y}; both request the same AA edge. Corollary 2 gives T(u)>=4.

**Corollary 4 (two-restoration cyclic bound).** Every cyclic C=2 table at M=309 satisfies

    Phi+D<=6,
    sum_z f_z<=2.                                      (7)

Indeed C=2 and T>=4 in (6). The least cost of three restorations in the complete scalar profile types A,B,C is respectively 10,9,9, all greater than six. This bound is unconditional within the cyclic stratum and does not rely on the support census.

If the actual AA edge xy has neither colour z nor colour w, both requests fail. The literal theorem gives

    Phi+D<=2.                                          (8)

For scalar types A and B, every restoration costs at least three, so there are no restorations. For type C there is at most one, and it must be in the unique deficit-four colour (first restoration cost two).

## 4. Aligned larger groups and sharper equality strata

Suppose both split colours have at least three incoming singleton occurrences in total, and their larger groups are received in the same row, say x. In each colour the first two-row layer is U(2)={x,y}, while a higher singleton layer is {x}. The two colours therefore also request the same loop xx. These loop requests use higher layers and a different omitted AA slot than their edge requests.

Consequently T(u)>=5, and

    Phi+D<=5.                                          (9)

In scalar types A and B, two restorations cost at least six, so there is **at most one restoration**. In type C there may be two only at its minimum cost five: both lie in the unique deficit-four colour, using successive costs two and three. Then D=0 and every discarded inequality in the resource proof is an equality; in particular every distinct full A-row pair has overlap exactly nine. This is a necessary equality stratum, not a realization claim.

If additionally AA(x,y) is neither split colour, the two failed edge requests cost eight, and at least one of the two loop requests fails. Thus

    Phi+D<=1,

so **there are no restorations in any scalar type**. If the actual loop xx also has neither split colour, both loop requests fail, giving Phi+D<=0; then Phi=0, D=0, and all six other pure-receiver loop requests must be satisfied.

These stronger clauses retain the physical AA labels. They can be used as explicit necessary restrictions in a completion search without pretending that independent per-colour minimizers are simultaneously feasible.

## 5. Relation to the finite cyclic search

The general C=2 generator has a cyclic subfamily of 11,969 distinct fixed mixed histograms on 1,389 canonical supports. A separately written author-team receiver-cycle constructor reproduces exactly the same stream digest:

    16259bcb1238b0070f0992bd77c388db39c4d3221c8e6fa73d22d90c346897f7

This agreement checks the structural normal form and the row-permutation quotient. The thirteen patterns surviving the initial default/rank projection all have both split-group sizes 1+1, so only the four-unit edge pressure applies to them; the aligned-larger-group strengthening alone does not exclude them. Every row of those thirteen also separately admits a completion with no restorations. The [joint two-receiver AA rank argument](c2-cyclic-exclusion-agent101.md) excludes all thirteen while enforcing that their shared physical edge has at most one split colour. Consequently the entire cyclic C=2 stratum is closed at author-level finite-computation status, while the general request theorem remains available for the forest and higher-excess cases.

The standard-library scalar checker `verify_receiver_pressure_agent101.py` verifies all one- and two-row request inequalities for the eleven possible ranks, all competing-label counts, and the disjoint two-colour edge-plus-loop inequality for the aligned case. These are exact local arithmetic checks; the literal resource allocation and graph normal form are the mathematical proof above. No end-to-end Lean claim or original-solution count change is made.
