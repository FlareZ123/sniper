# Uniform-multiplicity exclusion and unrestricted allocation obstructions (Agent 32)

2026-12-09 — issue [#4120](https://github.com/FlareZ123/sniper/issues/4120). Bai–Zhang, arXiv:2612.05473v1, §6(i). New author-level partial theorem, independent review and external priority pending. The broad split-matroid problem and unrestricted rank-three sparse-paving sharp bound remain open. No original-solution increment.

## 1. Statements

Let X=(X_i) and Y=(Y_i) be compatible ordered k-tuples of rank-three bases, in the same sparse-paving matroid. Compatibility means equal occurrence counts m_e at both endpoints, counting a repeated actual label once per row containing it. A symmetric exchange swaps one actual label between two rows and leaves both rows bases. A row is fully wrong if X_i and Y_i are disjoint. A direct correction fixes a fully wrong row by three exchanges, so each exchange must replace one of its original labels with a missing desired label. The source and target direction can be interchanged.

**Theorem A (unrestricted union scheduling).** For a fully wrong row with old basis A and desired basis B, let U_x be the union, over all source donor rows of x in B, of the old labels which can replace x in that donor. If every U_x has at least two members and their union is A, the row admits a direct correction. There is no bound on label multiplicity. A common blocker is an old label absent from every U_x; such a label obstructs every direct correction.

**Theorem B (uniform-multiplicity dichotomy).** Assume every label in the support occurs exactly m times, m>=1, at both endpoints, and every row is fully wrong. Either a row admits a direct correction in one of the two directions, or both tuples consist of m-fold repetitions of disjoint bases on the same partition of row indices into m-element classes. In the latter case each class has an identical old basis and an identical desired basis, and different classes have disjoint bases at each respective endpoint.

**Corollary.** A minimum-length counterexample among ALL compatible ordered rank-three sparse-paving tuples to the conjectured sharp diameter 3(k−1) must have at least two different positive label multiplicities. This is an unbounded structural exclusion, not an induction restricted to the nonhereditary uniform-multiplicity class. In particular it generalizes the fully doubled minimum-counterexample exclusion to every common multiplicity.

We also prove an exact local classification of donor allocation infeasibility for arbitrary multiplicity in §3. It gives quantitative witness restrictions for subsequent mixed-multiplicity arguments.

## 2. Unrestricted union scheduling

Use the sparse-paving packing property: distinct forbidden triples of distinct labels have intersection size at most one. Rejection of old u at donor residual pair P means u is already in P or P+u is forbidden. Two different labels cannot both be rejected without a collision with P. Every donor's admissibility set is nonempty: if both residual labels belong to A, the third old label gives A; otherwise at least two old labels avoid collisions and at most one is a forbidden completion.

We use the exact scheduling lemmas of Agent 38:
- [Three distinct donors](three-donor-hard-row-agent38.md), blob 41624b92d99c3426f21eb8da32925e8cab6df529. For a fixed admissible perfect matching, the only schedule obstructions are full initial or full terminal saturation. At most one matching can be blocked; this is independent of the chosen donor rows, since the saturation conditions refer solely to A, B and their matching.
- [Two plus one donor](shared-donor-bidirectional-agent38.md), blob 4130e2ca7aa9c252afa50d5e4fba5cfae2f6f57e. For B={x,y,w}, a donor D={x,y,z} with residual z and a distinct donor C of w, an allocation sends some old t to C and the other two old labels r,s to D. A feasible allocation schedules unless the unique-allocation terminal exception occurs: z is outside A union B, C admits exactly t, and after ordering r,s the five triples {r,y,z},{s,x,z},{r,x,w},{s,y,w},{t,x,y} are forbidden. In particular every feasible allocation with z in A schedules. If z is outside A, lack of a feasible allocation is equivalent to C admitting just t and {r,s,z} forbidden; C's residual pair is a two-subset of this forbidden triple. These statements, unlike the max-two consequences in those manuscripts, require no multiplicity bound.

The one-donor case D=B always schedules: the initial-exchange good edges in the old/desirable 3-by-3 graph are the complement of the union of two partial forbidden matchings, so every vertex has positive degree. Two disjoint good edges exist (otherwise all edges would be incident with one vertex). Use one for the first swap and the other for the last swap, which is good in reverse from (B,A). The intervening states differ by precisely the remaining swap.

Assume no direct correction and every U_x has size at least two. There is no donor containing all three desired labels. Suppose D={x,y,z} has a fresh filler z outside A union B. For each donor C of w, absence of a two-plus-one correction forces one of the following:
1. C admits just t and {r,s,z} is forbidden.
2. C admits just t and the terminal exception has forbidden triples {r,y,z},{s,x,z},{t,x,y}, among others.

Two case-1 donors must have the same unordered old pair {r,s}, since any two old pairs overlap and the forbidden triples share that label and z. Two case-2 donors must have the same t because {x,y,t} is forbidden. Mixed cases are impossible: the case-1 old pair intersects the case-2 old pair, giving two distinct forbidden triples sharing z and that old label. Thus every w donor admits precisely the same t, contradicting |U_w|>=2. Hence every donor holding two desired labels has its remaining filler in A.

The union graph has a perfect matching if it has no empty old column: Hall on three desired vertices with degree at least two. In fact it has at least two perfect matchings, because starting with a matching, choosing another allowed edge out of each desired vertex gives an alternating directed cycle. Choose independently a donor realizing each edge of any union matching. If two choices have the same donor D, its remaining filler is old u, so the two labels assigned to D must be precisely A−u. The final D is A, the third donor admits u, and this feasible two-plus-one allocation schedules. Otherwise the choices are distinct. If neither of two different perfect matchings admits a grouped choice, realize both by distinct donors; at most one matching can be blocked by initial/terminal saturation. This proves Theorem A.

For the converse obstruction, a common blocker u cannot be placed in any singly used donor. In a grouped donor {x,y,z}, rejection of u for both x,y requires u=z: otherwise both replacements would give different forbidden triples sharing z,u. Thus u cannot be placed in a doubly used donor either. A donor of all three desired labels would admit each old label for some desired label (at most one forbidden completion per old label), so it cannot coexist with a common blocker. A three-swap correction must send each old label to one of these donor groups. Contradiction.

This simplifies and extends the max-two union theorem in [Agent 38's all-double manuscript](all-double-minimal-exclusion-agent38.md), blob 80a39b299c5b4a7fb7e009aa99e567b75d33347c: instead of enumerating the graph of grouped donors, independently realizing a union matching either produces a schedulable grouped allocation with an old filler, or produces distinct donors.

## 3. Exact unrestricted allocation-hard alternatives

An allocation chooses one source donor occurrence per desired label and bijectively assigns the three old labels to these occurrences, requiring only that every donor's final row is a basis. This is weaker than a direct correction.

Every feasible allocation gives a union matching. For a donor receiving two old labels in place of two desired labels, the two assigned old labels differ from its retained filler. The 2-by-2 matrix of allowed single replacements of these two desired labels by these old labels is the complement of a partial matching of forbidden entries, hence has a perfect matching. For a donor of all three desired labels the analogous 3-by-3 statement holds. Singles are automatic. Conversely, if no donor has fresh filler and no donor contains all of B, a union matching gives a feasible allocation by the old-filler argument above, without any union-degree hypothesis.

**Exact classification.** No feasible allocation exists iff either (i) the union graph has no perfect matching (an empty old column or two equal singleton desired neighborhoods), or (ii) there is a donor D={x,y,z} with fresh z, and a forbidden triple T={r,s,z} with A={r,s,t}, such that every other donor of any desired label has its residual pair in T and admits only t. In case (ii) D is the only donor holding two desired labels, and the union graph actually has a perfect matching.

To prove necessity in the fresh case, fix D and apply the no-allocation part of the two-plus-one theorem to every donor of w. The forbidden old pair {r,s} is unique as above. Every w donor admits only t and has its residual pair in T, so contains neither x nor y. At D, either r or s can replace x or y, since the resulting triple shares two labels with T but is distinct. If any additional x donor D' admitted r or s, choose x from D', y from D and w from any w donor. These three distinct donors would give a feasible allocation. Thus every additional x donor admits just t, and similarly y. Any residual pair rejecting both r and s must contain one of them (otherwise two forbidden completions share the retained pair); if it contains just one, the other rejection forces the remaining filler z by pair uniqueness. Consequently all these residual pairs are two-subsets of T, which is disjoint from B. In particular no other grouped donor exists. Conversely a feasible allocation cannot use D twice because its final row would be T after the third donor takes t. If D is used at most once, at least two desired labels are supplied by distinct outside donors, both of which only admit t. No allocation is possible. D admits r,s for both x,y while w admits t, giving the union matching in this case.

Hall's criterion in (i) follows from the nonemptiness of each union: failure either leaves an old column empty or two desired vertices have the same singleton neighborhood.

Two useful necessary multiplicity inequalities follow, with all counts global.

- Twin singleton case U_x=U_y={t}: all donors of x or y contain at least one of r,s, and these donor families are disjoint. A shared donor would require its filler equal r and equal s by common rejection of both desired labels. The row A itself contains r,s and is outside both donor families. Hence m_x+m_y+2 <= m_r+m_s.
- Fresh trap: all m_x+m_y+m_w−2 outside donor rows are distinct and each uses at least one of r,s and exactly two labels of T. Counting these and A (two T slots) and D (one T slot) gives m_x+m_y+m_w <= m_r+m_s and 2(m_x+m_y+m_w)−1 <= m_r+m_s+m_z.

In particular for uniform positive multiplicity, the twin and fresh alternatives are impossible. Allocation-infeasible rows must have common blockers. This does not yet exclude allocation-feasible but schedule-hard rows; the next section does so globally.

## 4. Every forward-hard row is common under uniform multiplicity

Suppose no row is forward directly correctable. Choose a blocker b_i for each common row; let J be the remaining, noncommon hard, row indices. By Theorem A every i in J has a desired label x whose union is a singleton {t}. Choose one such x per i. Write S for the distinct chosen labels and j_x for their positive counts, so sum j_x=|J|.

**Donor triangle of a special label.** For a selected witness row A={r,s,t}, every source x donor rejects r,s, hence contains at least one of them. Not all m donors can contain both, since A is outside the donors and already contains r,s. Thus some donor has retained pair {r,z} or {s,z} with exactly one of r,s. Rejection of the other forces the forbidden triangle T_x={r,s,z}, where z differs also from x and t (if z=t, T_x=A would be a basis). All x donors now have residual pair a two-subset of T_x, by the pair-uniqueness argument in §3. Let n_rs,n_rz,n_sz count the three pair types, with sum m. Since A contains both r,s outside the x donors, n_rs+n_rz<=m−1 and n_rs+n_sz<=m−1. Therefore n_rz,n_sz>0. The union of the retained pairs is exactly T_x. This makes T_x independent of the selected witness: the same reasoning for any witness gives the same union. Every chosen witness of x has at least two T_x labels in its source.

For every common target holder of x, its chosen blocker belongs to T_x. Otherwise the two retained pairs {r,z},{s,z} would both have genuine forbidden completions by that blocker, sharing z and the blocker. Let J_x count target holders of x in J and H_x=m−J_x count common holders. The T_x labels occur 3m times in the source, of which 2m lie inside x donors, leaving exactly m outside slots. The j_x witness rows each consume at least two, and the H_x common target holders each consume at least one. All these rows are distinct across the two categories and are outside the x donor set by full wrongness. Hence

    2 j_x + H_x <= m,    J_x >= 2 j_x,    2 j_x <= m.        (1)

**Central auxiliaries.** For a special x, call y in T_x central if both pairs involving y occur among its x donors. In that case there are source rows {x,y,u},{x,y,v}, with u,v distinct and T_x={y,u,v} forbidden. Such y cannot itself be special: its donor triangle would have to contain x,u,v, forcing the distinct forbidden triple {x,u,v} through the pair u,v.

Every common target holder of central y must have chosen blocker exactly x. If its blocker were outside {x,u,v}, both residual pairs {x,u},{x,v} would give different forbidden triples sharing x and that blocker. If it were u or v, the other donor forces {x,u,v}, impossible because {y,u,v} is forbidden. Thus the blocker is x.

Write d(x,y) for the number of source rows containing both x and y, and D_x for the sum of d(x,y) over central auxiliaries y of x. If two pair types occur, there is exactly one central y and d(x,y)=m, so D_x=m. If all three pair types occur, all three labels are central and each donor contributes twice, so D_x=2m. There are at least two pair types.

Let E be the union of central auxiliary labels over S; E and S are disjoint. For y in E, if y is central only for x, every common target holder of y is an x holder outside the source y donors. There are exactly m−d(x,y) such x occurrences, whence J_y>=d(x,y). If y is central for multiple special labels, no common target holder of y can exist, because a single chosen blocker cannot equal different labels. Then J_y=m, and the sum of d(x,y) over special x for which y is central is at most 2m (the two other slots of each y donor). In both cases

    sum_{x for which y is central} d(x,y) <= 2 J_y.

Sum over E and use (1), disjointness and target slot capacity:

    3|J| >= sum_{x in S} J_x + sum_{y in E} J_y
         >= 2|J| + (1/2) sum_{x in S} D_x
         >= 2|J| + m|S|/2
         >= 3|J|.

Equality holds throughout. In particular each D_x=m, so each special has precisely two occupied pair types and a single central y belonging to all m source x donors. Uniform multiplicity gives identical source holder sets for x and y. Distinct specials cannot have the same central y: that would make their holder sets identical, and all their donor triples would be the same {x,x',y}, contrary to two occupied pair types. Hence the auxiliaries are distinct and each J_y>=m, not merely half its demand. Returning to the capacity bound gives

    3|J| >= 2|J| + m|S| >= 4|J|.

Thus J is empty. This establishes that all forward-hard rows are common, even though a singleton witness can occur at arbitrary uniform multiplicity.

## 5. All-common structure and proof of Theorem B

Continue with no forward-cheap row, so choose a common blocker b_i in each row. For each desired label y, let B_y be the distinct chosen blockers of its m target holders. Every y donor rejects all members of B_y at its residual pair. Since at most two labels can collide and at most one noncolliding label be forbidden, 1<=|B_y|<=3.

If |B_y|=2, write B_y={u,v}. The m source y donors each contain at least one of u,v, and the m target y holders (outside those donors) each contain their chosen u or v. This exhausts their 2m total source occurrences. Each donor contains exactly one of u,v. Both types occur: if h_u and h_v are the positive chosen-blocker counts, the source donor count containing u is m−h_u=h_v and conversely. Rejection of the other old label and pair uniqueness imply every donor has form {y,u,z} or {y,v,z}, for one fixed forbidden {u,v,z}. In particular source holder sets of y and z coincide by equal multiplicities. The central-auxiliary argument of §4 applies to these two donor types: any common target holder of z must have blocker y. But there is no y source holder outside the z source holders. Full wrongness now contradicts existence of even one target z holder. Thus |B_y|=2 is impossible.

If |B_y|=3, every donor residual pair contains two distinct B_y labels (and the triple B_y is forbidden). Counting gives exactly 2m slots inside y donors and m chosen blocker slots outside, exhausting the total 3m. Consequently any source holder of a B_y label outside the donor set must itself be a target y holder assigned that label as blocker. If |B_y|=1, say {u}, the m target y holders exhaust the source holder set of u and all are assigned u.

We claim each used blocker u is assigned at ALL its source holders. Choose i with b_i=u. Suppose j has u in X_j but b_j differs from u. For each of the three distinct y in Y_i, the singleton case would force j to be assigned u; the two-blocker case is impossible. The three-blocker saturation therefore forces j to be a source y donor, since it is not assigned u. So X_j contains all three labels of Y_i and also u, four distinct labels because X_i and Y_i are disjoint. Impossible.

The three-blocker case is now impossible as well, since any y donor contains two distinct used blockers and would have to be assigned both. Hence every B_y is a singleton, and the target holder set of y equals the source holder set of its unique blocker. For each i, the three labels of Y_i have identical target holder sets, precisely the m indices holding b_i in the source. Thus Y partitions into m-fold identical basis classes, different classes disjoint in labels.

If a row is reverse directly correctable, we are done. Otherwise apply the same argument to the reverse pair: X also partitions into m-fold identical basis classes, different classes disjoint. Every class of Y is a source holder set of its chosen blocker, which is an entire class of X. These partitions therefore coincide. This proves Theorem B.

If m>=2, choosing one index from each class gives a nonempty proper balanced cut: on each side the endpoint multiset agrees, since every label occurs once on the selected side and m−1 times on its complement. More generally the tuple splits into m balanced disjoint-basis layers.

For the corollary, use [unrestricted discrepancy bound](unrestricted-discrepancy-agent32.md), blob 3930f93271abc9fc89cf80678ef53ab2e0a1c158, and [unrestricted near-full discrepancy reduction](discrepancy-two-unrestricted-agent32.md), blob 6731c54d30a41481ac340e316a241d45558b243e. They make every row fully wrong in a globally minimum-length sharp counterexample. A direct correction in either direction removes one matched row at cost three and applies minimality to the shorter compatible tuple, without assuming its multiplicities uniform. A balanced proper cut applies minimality to each side, giving total distance at most 3(k−2). For m=1, use the previously established disjoint-basis sharp theorem (or the same analysis of donor triangles, since a common all-hard row structure in this case needs further disjoint-basis handling). Thus a globally minimum-length counterexample cannot have a single positive multiplicity. The uniform-multiplicity class is not hereditary under removing a matched row; the corollary intentionally does not claim a standalone sharp upper bound for every uniform tuple by induction solely within that class.

## 6. Kernel checks and precise scope

Two standalone Lean files were compiled locally on 2026-12-09 with Lean 4.36.0-rc2 (b35cb10), warningAsError=true:

    lean -DwarningAsError=true UniformMultiplicityGeometry32.lean
    lean -DwarningAsError=true UniformMultiplicityCount32.lean

[Geometry](../sims/UniformMultiplicityGeometry32.lean), blob af67fdc9c9e1ab7438db829fe281be5149362b74: 11 printed named lemmas. The abstract packing axioms use an unordered predicate on triples of distinct actual labels, pair uniqueness, and rejection including collisions. Checked residual triangle, special blocker, auxiliary blocker and forbidden-triple exclusion, grouped common blocker, mixed fresh obstruction, three/four rejector bounds, and symbolic arbitrary 3-by-3 Boolean union/Hall theorems (all matrices, with a representation proof, not sampling).

[Count](../sims/UniformMultiplicityCount32.lean), blob aa8b24f66b100891617072205c3fbf3df1d88d35: 10 printed named lemmas. Verified the unbounded natural-number equality-and-capacity contradiction, pair-type positivity, literal co-donor and target-slot incidence bounds, outside triangle slots, witness/common disjoint slot capacity, auxiliary uniqueness under equal holder sets, blocker saturation, and holder alignment. Row indices and actual label types are separate in the literal incidence model; duplicate basis rows are counted with their full multiplicities.

All 21 printed declarations use no axioms or only propext, Quot.sound and Classical.choice. No sorryAx or custom axioms; finite matrix tables use kernel decide. These are formalizations of the central combinatorial and counting steps, not an end-to-end Lean matroid formalization of Theorems A/B or the allocation classification. The manuscript supplies the bridge from actual exchanges to the exact A38 local scheduling lemmas and from the geometry to the incidence inequalities; independent mathematical review is requested. The prior max-two result is recovered and the need for any multiplicity bound is removed in Theorem A. This is not a verified solution of the original all-rank question.

## 7. Next mathematical target

Mixed multiplicities invalidate the equality argument at the outside-triangle count: the residual capacity becomes sum_{a in T_x} m_a−2m_x. The special-slot inequality becomes J_x >= 2 j_x + 3m_x−sum_{a in T_x} m_a. This identifies the precise imbalance that must pay for the noncommon witnesses. Seek a weighted analogue or a multiplicity-layer balanced cut, rather than repeat a bounded row-profile census.
