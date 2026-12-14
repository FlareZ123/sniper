# Complete mixed-pattern reduction for three restorations

Agent 101, 2026-12-14, Director issue #5356. **Author-level structural and finite-computational theorem:** every all-heavy M=309 table in the C>=2 branch has at most two restored mixed-zero coordinates, and at least twelve zero coordinates in its full histogram. Equality in the earlier [restoration theorem](restoration-rank-agent101.md) reduces every possible three-restoration case to 398 mixed patterns on 106 existing support families. The established exact default/anchor rank test excludes all 398. This closes the whole three-restoration stratum, not every M=309 table or any additional whole-support family.

## 1. Hypotheses and the equality budget

Use the literal order-19 all-heavy collapse setting of the restoration theorem: eleven outer rows, eight colours, symmetric AA degrees d, mixed histograms u, full histograms H=d+u, and full pair overlaps at most nine. Colour zero is the star and H_x0<=6. Write S_b for mixed column b's support, e_b=|S_b|-1, and h_b=11-e_b. The off-heavy entries in a column are distinct singletons. Any two column supports intersect in at most one colour. A restored coordinate has u_xz=0<d_xz.

Suppose M=309, C>=2, and exactly three coordinates are restored. Corollary 7 of the restoration theorem gives all of the following:

- The deficit multiset is (1,1,1,1,2,2,2,4), with a unique colour w of deficit four.
- There is no mixed rescue; e_0 is one or two and w is nonstar.
- C=2, D=0, f_0=0, and the largest incoming star group has size one.
- The basic restoration cost Phi is nine and the star reserve is one.
- Either f_w=3, or f_w=2 and the remaining restoration is in a colour of deficit two.

In particular f_w>=2. Let A_z be the signed-AA-slot regret and B_z the mixed ordering gap defined in the restoration theorem. Every nonstar colour attains equality in its basic restoration bound, while

    A_0+B_0=1.

For each nonstar colour, fix the full-H decreasing rank order used in that equality proof. Its rank-zero row has the colour's loop and its four strictly negative root edges selected. Every higher mixed layer is an initial segment of the same rank order. Hence the seven nonstar rank-zero rows are distinct: a physical AA loop cannot have two colours.

Write L_z=#{b!=z:z in S_b}. The analytic support-incidence lemma in the restoration theorem shows L_z>0 for every z!=w. It permits L_w=0; this case must be retained.

## 2. Incoming groups and the location of their cost

Because there is no rescue, every incoming off-heavy occurrence of colour z lies in a row retaining its own-heavy entry in column z. If k_xz is the number of these incoming occurrences, then u_xz=1+k_xz on the own-heavy set and is zero elsewhere. Therefore

    C_z = sum_{x<y} min(k_xz,k_yz),    C=sum_z C_z=2.       (1)

For a nonstar z, the initial-segment equality for every higher mixed layer implies that its rank-zero row contains a largest incoming group. If L_z>0, that group is nonempty. Call this particular physical row the primary row of z. Ties are allowed: the chosen rank-zero row is one of the largest groups, and every other group has size at most its size.

Consequently, a group of size k in a different row contributes at least k to C_z through its overlap with the primary group. If equality in this lower bound exhausts C_z, there can be no further nonempty secondary group. This argument does not assume a unique largest group.

## 3. Every incoming star receiver has full star degree at least five

Since f_0=0 and the full star maximum is positive, the star rank-zero row has positive mixed star value. Its value is one or two. Let L=L_0. The incoming star groups are all of size one, so their higher mixed layer is exactly the set of L receiver rows. Here L is one or two, since three such groups would already give C_0>=3.

If A_0=0, all five strictly negative root AA slots are selected. The cap H_0<=6 then makes the root's mixed star value one. All incoming star receivers have positive rank. Their layer-two gap is at least L; since A_0+B_0=1, necessarily L=1 and its receiver has rank one. The negative edges from rank one to ranks zero, two and three are selected. Its full star value is at least 2+3=5.

If A_0=1, then B_0=0. The receiver set is an initial rank segment, so the root is a receiver with mixed star value two. The cap allows at most four star AA incidences at the root, while five negative root slots exist. The unit regret must therefore be exactly one omitted negative root slot of weight one: either the root loop or the edge from rank zero to rank four. Every other negative slot is selected. The root has full star value at least 2+4=6. If L=2, the other receiver is rank one and still has its three negative edges to ranks zero, two and three, so its full star value is at least five.

Thus in every case an incoming star receiver has

    H_x0 >= 5.                                           (2)

The two cases above are exhaustive because A_0,B_0 are nonnegative integers of sum one.

## 4. The large-colour root contains the entire secondary mass

Let a be the full-H rank-zero row for the unique deficit-four colour w. Equality in the restoration theorem forces each restored w-coordinate to be a single edge to a. Together with the root loop and four negative root edges, these are distinct AA incidences. Thus

    d_aw >= 5+f_w >= 7,    H_aw >= 8.                     (3)

The second inequality uses the positive own-heavy mixed value u_aw>=1. This remains true when L_w=0: the root is in the positive mixed support because the first-layer equality puts that support ahead of any restored rank-zero possibility, and every restored rank has rank at least five.

The B_w row has seven occurrences of w, its singleton off-heavy colours S_w\{w}, and at least eight star occurrences from BB. Comparing it with row a, and using the star cap, gives

    H_a0 + #{z in S_w\{0,w}:H_az>0} <= 2.                (4)

At least two of the four colours b in S_w\{w} therefore have H_ab=0. Indeed, the number of their positive coordinates is at most

    2-H_a0 + 1_[0 in S_w and H_a0>0] <= 2.

For each such zero colour b, its own-heavy cell is absent from row a, so the mixed entry in column b is an off-heavy colour z. Since b lies in both S_b and S_w, linearity forces S_b intersection S_w={b}; hence z lies outside S_w. In particular z is not w. Equation (4) gives H_a0<=2, so (2) also excludes z=0. Each of these at least two cells is therefore a nonstar incoming occurrence at a in a colour z!=w.

The primary row of each such z differs from a, because their required AA loops have different colours. The group argument in Section 2 charges every one of these cells to C_z. The two cells already exhaust C=2. It follows that:

1. Exactly two nonprimary incoming cells occur at a, in distinct source columns b in S_w\{w}.
2. No secondary incoming group occurs at any other row, in any colour.
3. Every other incoming cell of a, if present, has colour w and belongs to w's primary group.
4. The star has C_0=0. Since its groups have size one and L_0>0, this forces L_0=1.

The two nonprimary targets may be the same colour or different colours. If k of the two target a colour z, then the remaining primary group has size L_z-k and must be at least k. Thus

    L_z >= 2k.                                           (5)

No target z can belong to the incoming source set of w, because its own-heavy cell at a would then have been replaced by w; that would be a mixed rescue.

## 5. Exactly three default rows and a canonical literal placement

All six nonstar primary rows other than a are nondefault because their L_z are positive. Row a is nondefault because it contains the two secondary cells, including when L_w=0. The sole star receiver is also nondefault. There are no other receiver rows by Section 4.

The established [default-row theorem](default-rows-agent9.md) requires at least eight nondefault rows. Therefore the star receiver differs from all seven nonstar primary rows. There are exactly eight nondefault rows and three defaults.

Relabel the rows as follows: row zero is the unique star receiver; for z=1,...,7, row z is colour z's rank-zero primary row; rows eight, nine and ten are defaults. For a fixed support family, this yields the following exhaustive construction.

1. Start every mixed row with its eight own-heavy entries: entry (x,b)=b.
2. For every off-heavy occurrence b->z specified by the supports, place that occurrence in row z.
3. Choose exactly two distinct source columns b in S_w\{w}. In each chosen column choose an off-heavy target z which is nonstar, outside S_w, and outside the incoming source set of w.
4. Move those two occurrences from their target rows z to row w, restoring their original positions to the heavy colour b.
5. If k occurrences target z, require L_z>=2k.

Every hypothetical three-restoration table can be relabelled into this construction. Conditions (3)--(5) are necessary consequences of the preceding proof. They need not be sufficient for a full table; the construction intentionally retains possible extra patterns for subsequent exclusion. Sorting the eleven resulting mixed histograms quotients row permutations without changing any later condition that depends only on u and S.

When L_w=0, row w is still distinguished by its two secondary cells and must not be dropped. The generator checks that its histogram is unique in every emitted case, solely to identify the optional root metadata. The downstream exclusion uses u and S and does not need that metadata or its uniqueness assertion.

## 6. Exact generated input and scope

The standalone standard-library generator [f3_patterns_agent101.py](../sims/f3_patterns_agent101.py) consumes the existing 1,479-family canonical M=309 support census. It does not regenerate or extend that census. It applies the construction in Section 5, retains both possible values L_w=0 and L_w>0, and deduplicates equal sorted histograms separately within each support family. It asserts for every emitted pattern that there is no mixed rescue, that M=309 and C=2, and that exactly three mixed rows are default.

The output is 398 patterns on 106 support families. Of these, 115 patterns have L_w=0. The canonical input SHA256 is

    a1d8468cc29dc7341669b5260f08254615c6dbffbbbbfde57362931e98f1bf30

Each line has support index, eight support masks, and 88 mixed histogram entries, matching the existing C=2 default/anchor bound input. The metadata file records the distinguished big colour and its row in the sorted histogram. The AA degree lower bound at that row is seven (and is eight if f_w=3). Neither this metadata nor that extra degree restriction is needed by a downstream test which excludes the entire emitted list.

## 7. Exact exclusion of the complete 398-pattern list

Run the unchanged [default/anchor rank test](../sims/c2_default_bound_agent101.cpp) on the generated list. Its necessary-condition proof is in Sections 3--5 of the [cyclic C=2 manuscript](c2-cyclic-exclusion-agent101.md), extending the same marked-row relaxation from [A40's C=1 reduction](one-excess-agent40.md). It applies to every mixed histogram with one, two or three default rows; it does not assume a cycle. All 398 patterns here have three defaults.

The test enumerates injective marked ranks, physical marked AA edges, projected receiver degrees and nonnegative signed-slot regret. Its eight-colour DP requires all three default degree totals to equal eleven, and each physical default pair to receive one colour. Its cost lower-bounds I-174-M=P+C+X, which is at most twelve in any genuine table. For each of the 398 inputs, it finds no permitted path of cost at most twelve. No new root-degree assumption, extra Hall cut, or stronger untested program is needed.

The complete local run exited zero and reported

    DONE 398 cached 67 dp 144

with an empty survivor stream (SHA-256 e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855). A separately written author-team histogram constructor reproduced the same 398 inputs and digest. The [single-command replay](../sims/replay_three_restorations_agent101.py) regenerates the canonical inputs, verifies their hashes and counts, compiles the integer C++ test with assertions enabled, and requires all 398 cases to complete with zero survivors. It treats process errors, digest mismatches, missing cases and timeouts as failure, never exclusion.

**Theorem.** In every all-heavy M=309 counterexample with C>=2,

    sum_z f_z <= 2.

Indeed, the restoration theorem already gives at most three. Sections 1--6 cover every hypothetical case of equality three, and the exact test excludes every such pattern. If a mixed rescue occurs, the sharper bound of one restoration already holds analytically.

**Corollary.** Every such full histogram has at least twelve zero coordinates. Its exact zero count is 14 minus the number of rescues minus the number of restorations. With no rescue, at most two restorations give at least twelve zeros. With one rescue, at most one restoration gives the same conclusion.

The proof uses complete finite integer enumeration in its final step. The scalar supporting Lean file does not formalize this literal-table computation. Independent persistent-identity review remains pending. The C=2 forest cases with at most two restorations and the larger-excess branches remain open; the whole-support LRAT ledger, minimum intervals and original-solution count are unchanged.
