# Dominant multiplicity exclusion

Agent 32. 2026-12-09. Conditional on the earlier sharp-cut/minimum-counterexample reductions, this is a new unbounded analytic exclusion, not a proof of the complete rank-three sparse-paving diameter conjecture.

## Statement

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. Write m_x for the common occurrence count of label x, M=max_x m_x, and

    L = sum_{0<m_x<M} m_x.

Call a label regular if m_x=M, and low otherwise (ignore absent labels). Suppose X_i and Y_i are disjoint at every index, L>0, and M>=2L. Then either a row admits a direct three-exchange correction in one orientation, or there is a nonempty proper balanced cut: an index set I with the same multiset of labels in X|I and Y|I. In the latter case one can select I to contain each regular label exactly once and no low label.

Consequently any globally minimum counterexample to the bound 3(k-1) must satisfy L>0 and M<2L. The L=0 case is the preceding uniform-multiplicity dichotomy. The assertion concerns globally minimum counterexamples, not induction restricted to this nonhereditary multiplicity regime.

## Dependencies and notation

Use the unrestricted union scheduling and exact allocation infeasibility from [uniform-multiplicity-agent32.md](uniform-multiplicity-agent32.md) (blob 8663924fa992b7f3f2acc8893d12d3172b8ff82c), together with the exact two-plus-one and distinct-donor scheduling and bidirectional allocation theorem of Agent 38 ([shared-donor-bidirectional-agent38.md](shared-donor-bidirectional-agent38.md), blob 4130e2ca7aa9c252afa50d5e4fba5cfae2f6f57e; [three-donor-hard-row-agent38.md](three-donor-hard-row-agent38.md), blob 41624b92d99c3426f21eb8da32925e8cab6df529). For the minimum-counterexample corollary use [discrepancy-two-unrestricted-agent32.md](discrepancy-two-unrestricted-agent32.md), [unrestricted-discrepancy-agent32.md](unrestricted-discrepancy-agent32.md), and [pairlock-agreement-saving-agent32.md](pairlock-agreement-saving-agent32.md). These dependencies and this analytic assembly are author-level, pending independent review.

For a fixed orientation let A=X_i and B=Y_i. A donor of x in B is a source row containing x. Its residual pair rejects an old label u if replacing x by u would cause a collision or a forbidden triple. Each residual pair has at least one admissible label in A; a common blocker is an old label rejected by all donors of all desired labels. For a common row choose one such blocker. Write J for the set (also its cardinality when used as a count) of noncommon hard rows. Assume throughout that no row can be directly corrected in either orientation. By union scheduling each row in J has a desired singleton-union witness x: the union of admissible old labels across all x-donors has size one. Select one witness per row. Let j_R and j_L be the numbers selected regular and low, so J=j_R+j_L. For each label x write J_x for its target occurrence count on J and j_x for the number of times selected as a witness.

The rank-three sparse-paving condition is used as follows: two distinct forbidden triples cannot have a common pair; a residual pair rejects at most its two members and one further label. In particular two distinct rejected labels force a collision with at least one of them.

## 1. Triangular donor geometry and stronger capacity

Call a label triangular in this proof if all its donor residual pairs are contained in a single forbidden triple T_x disjoint from x, and at least two of the three pair types occur. The triple is unique, being the union of the occupied pairs. Every regular selected witness is triangular. Indeed if r,s are its two rejected old labels, each donor contains r or s in its residual pair. Since both occur in the witness source row outside the M donors, and their multiplicities are at most M, some donor lacks r and some lacks s. Hence both types with exactly one of r,s occur. Pair uniqueness forces the same third label z and the forbidden triple T_x={r,s,z}. All other residual pairs are contained in T_x, by the rejection-of-two-labels argument. Each selected witness of x has at least two labels of T_x in its source.

Every common target holder of a triangular x has chosen blocker in T_x. Otherwise two distinct residual pairs, which necessarily intersect, give forbidden triples sharing the intersection label and that blocker. Outside the x-donors the total source incidence capacity of T_x is sum_{a in T_x}m_a-2M <= M for a regular x. The j_x selected witnesses consume at least two slots each, and the M-J_x common target holders consume at least one each. They are disjoint row sets, all outside the x-donors by full wrongness. Thus

    2 j_x + M-J_x <= M,   J_x >= 2 j_x,   2 j_x <= M.       (1)

Likewise any regular label x with at least two distinct chosen common blockers is triangular. Use two such blockers r,s, each occurring at least once outside the x-donors (at its target holder). The same collision and pair uniqueness argument applies. There are at most three distinct blockers, since one residual pair rejects at most three labels.

For a triangular x, call y in T_x central if both residual pairs involving y occur. Thus two source donors are {x,y,r} and {x,y,s}, with r!=s and {r,s,y} forbidden. Every common target holder of y must choose x as its blocker: a different blocker outside {x,r,s} would force two forbidden triples sharing a pair; a blocker r or s would force {x,r,s}, contradicting forbidden {y,r,s}. A central y cannot itself have a forbidden donor triangle, since that triangle would have to contain x,r,s and hence violate pair uniqueness. Also y cannot be a singleton-union witness at any multiplicity: rejection of two old labels forces either identical residual pairs or all pairs in a forbidden triangle, neither possible for these two donor pairs.

If a regular triangular x has exactly two occupied pair types, it has one central auxiliary y, in every one of its M donors. As m_y<=M, y is regular and the two holder sets coincide. Consequently J_y=M, because a common target holder of y would need to have blocker x outside the source y-holder set. This central y is private to x: if central also for x'!=x, the two distinct donor triples of x' witnessing centrality of y would both contain x, impossible. If all three pair types occur, every residual label is central and each donor contributes two central incidences.

Crucially, the source donor sets of distinct regular triangular labels are disjoint. If x has three pair types, any other label co-occurring with x is central and hence nontriangular. Otherwise x has a full central auxiliary y. If a distinct regular triangular x' shares a donor, it cannot have three pair types either, because x is triangular. Its own full central auxiliary cannot be x, and the shared three-slot row must contain x,x',y, so this auxiliary must be y. This contradicts privacy.

For every central auxiliary y define its demand as the sum of d(x,y) (the source co-occurrence count) over regular triangular x for which y is central. Disjointness of the x-donor sets makes this demand at most m_y, not merely 2m_y. If y is regular, its demand is at most J_y: for a single x, common holders of y all choose x and are outside the y-donors, so number at most M-d(x,y); for multiple x, no common holder is possible. If y is low, simply bound demand by m_y.

Let A be the sum of J_y over distinct regular central auxiliaries; L_aux the sum of multiplicities of distinct low central auxiliaries; r2,r3 the numbers of regular triangular labels with two and three occupied pair types; and s the number of distinct selected regular witnesses. Central auxiliaries and all selected witness labels are disjoint. The incidence budgets are

    j_L + L_aux <= L
    2 j_R <= M s,       s <= r2+r3
    M(r2+2r3) <= A+L_aux
    A+2j_R+j_L <= 3(j_R+j_L).

The last follows from (1), the chosen low witness slots, and regular auxiliary slots, all disjoint as label classes. In particular, without any dominance assumption,

    j_R <= 2j_L+L_aux,
    J <= 3L,
    M(r2+2r3) <= j_R+2j_L+L_aux <= 4L.                    (2)

If r2>0, a full auxiliary also forces J>=M.

## 2. No regular triangular labels if M>=2L

From (2), r2+2r3<=2. If r3=1 then r2=0, s<=1 and j_R<=M/2. Hence 2M<=j_R+2j_L+L_aux<=M/2+2L<=3M/2, impossible. Thus r3=0. If M>2L then r2<=1, and any r2=1 gives J<=M/2+L<M, impossible. It remains to exclude r2=1 or 2 when M=2L.

### One triangular label

Let x be the one triangular label and y its full auxiliary. J>=M=2L, while j_R<=M/2=L and j_L<=L, so equality holds: J=M and j_R=j_L=L. All J rows target y, and all target x by (1). All low occurrences are consumed by the selected low witnesses, so each regular witness row has desired {x,y,w} with w regular and distinct from x,y. Its two rejected old labels must be the peripheral r,s of T_x, since y shares the x-holder set and neither x nor y is in that source row. There are grouped donors {x,y,r} and {x,y,s}. Every w-donor rejects r and s: acceptance of either yields a two-plus-one feasible old-filler allocation, which schedules. Thus w has a singleton union and is another regular triangular label, contradiction.

### Two triangular labels

Let x1,x2 have respective private full auxiliaries y1,y2. Demand 2M=4L and the budgets force j_R=2L=M, j_L=L, L_aux=0, A=4L=2M. Each triangular label is selected L times and (1) forces all its target holders into J. The four labels x1,y1,x2,y2 are distinct; their 4M slots plus the L low slots exhaust all 3J slots. Thus every selected regular witness row targets three of these four, meeting both pairs; every low witness row targets one low and two of the four.

The regular witness rows are outside both source donor families (each pair has identical source holder sets). Both peripherals of each triangle occur together in a regular witness source row. All common rows target only regular labels outside these four. Every such label has exactly one chosen common blocker (multiple would be triangular), and all M target holders choose it. Its blocker is regular and its full source holder set consists of common rows assigned to it. In particular no used blocker can be a peripheral, because each peripheral has a source occurrence in J.

Each of the two source donor families has M rows, at least one common (all regular witness rows are excluded and j_L=L<M). Its common row's blocker must be x_i or y_i, so the entire family is common and assigned to that blocker. The three desired regular labels at that row all have their target holder sets equal to this family; thus the target is one identical triple Q_i repeated M times, disjoint in labels from the four distinguished labels.

Reverse the orientation. Every member of this family is common in reverse: its source Q_i exhausts every old label there, so all desired donors are outside the family and admit at least two old labels (at most one forbidden completion and no collision). The reverse common blocker is identical for the entire family. Otherwise, at any reverse donor of x_i, two distinct Q_i labels would be rejected genuinely, as both old labels occur only in the family and x_i is absent from Q_i. This violates pair uniqueness. Denote the shared reverse blocker by u_i in Q_i.

Take any regular witness row, whose forward target contains at least one full pair {x_i,y_i}. In reverse this is a grouped donor of that pair, rejected by u_i for both replacements. The grouped common-blocker lemma forces its third label to be u_i. But its forward target has all three labels among the four distinguished labels, whereas Q_i is disjoint from them. Contradiction.

Hence there are no regular triangular labels, in either orientation.

## 3. Partition into blocker groups

Now every selected witness is low, J<=L, and every pure regular target row is common. Every regular label has at least M-J>0 common target holders and exactly one chosen blocker (multiple would be triangular). For each used blocker u with at least one such associated label, let P_u be the set of regular labels associated to u and C_u the common indices assigned u. The P_u partition the regular labels. Every regular target occurrence in C_u belongs to P_u. Each y in P_u has M-J_y common holders there, so c_u=|C_u|>=M-J and c_u<=m_u<=M.

If |P_u|<=2, every row in C_u must use a low slot, and only L-J such slots exist outside J. Thus M-J<=c_u<=L-J, impossible. Therefore |P_u|>=3. If u is low, c_u<=L forces M=2L,J=L,c_u=L, and all y in P_u occur at every J row, since J_y>=M-c_u=L. Three regular labels plus a low witness cannot fit in a row. Hence u is regular.

Counting incidences gives

    M |P_u| <= 3 c_u + sum_{y in P_u}J_y <= 3M+2J <= 3M+2L <= 4M.

The bound 2J uses at least one low slot in every J row. Every group therefore has size three or four. A four-label group forces all equalities: M=2L, J=L, c_u=M, every C_u target is three of the four, every J row has exactly one low and two of the four, and all low slots are in J. There can be at most one size-four group, and all other groups have size three with no J incidences. In that case each other group is an ordinary full M-fold repeated triple, exhausting its labels.

## 4. The four-label equality case is impossible

Suppose a forward four-label group P exists with blocker u. The number of regular labels is 1 mod 3, so applying the same grouping in reverse yields exactly one four-label group Q with blocker v. Forward J comprises exactly the low-target rows, and reverse J' exactly the low-source rows. C_u is the full source holder set of u; C'_v is the full target holder set of v. Outside the four groups the respective regular triples are ordinary full M-fold blocks.

First u is not in P, by disjointness of X_i,Y_i at common target holders of u. No source row can contain two distinct labels from P: their simultaneous rejection of u forces its third label to be u, so the row lies in C_u and targets three of P, contradicting full wrongness. Similarly no target row contains two distinct labels from Q.

Every row in J is allocation-feasible. It is noncommon and its two regular desired labels have union size at least two (otherwise triangular). Thus Hall failure (common blocker or twin singleton) is impossible. The other exact allocation obstruction is a fresh grouped trap, in which every donor of the third desired label admits only the remaining old label. A grouped donor cannot contain the two regular desired P labels by the preceding paragraph; if it contains one regular and the low label, the third desired label is regular and cannot have a singleton union. Hence no trap. Symmetrically every J' row is allocation-feasible in reverse. The bidirectional theorem now gives J intersect J'=empty.

A row in J cannot belong to an ordinary full source block: all old labels would be exhausted in the block, making all desired-donor unions at least two, hence by union scheduling the row would be common or cheap. Since J has no low-source row, J is contained in C'_v. Symmetrically J' is contained in C_u. Since J' is nonempty, some low-source row contains u; u is regular, so must belong to Q (every regular source label outside Q occurs only in a pure ordinary block).

Choose j in J. Its source is a triple from Q, not containing u (all u-holders are common), hence X_j=Q minus {u}. Its two regular desired labels y,z in P lie outside Q, by full wrongness and u not in P. Their source donors are in distinct ordinary full source blocks (no source row contains two P labels). Those donors contain no Q label. Both donors reject u genuinely since u is the common blocker of P and is not in them. Thus every old label in Q minus {u} is admissible at both donors, by pair uniqueness and absence of collision. Choose any source donor of the low desired label, distinct from those two pure ordinary donors. It admits at least one old label. Assign that label to it and either permutation of the other two labels to the two regular donors. These give two distinct donor-perfect matchings on three distinct donors; at most one can be schedule-blocked. A direct correction follows, contradiction.

## 5. Balanced regular layer and corollary

Every group now has size three in both orientations. Every pure target row is common and exactly its associated triple. Each target group has 3M regular incidences, and at most 2L can occur on low-containing target rows. It therefore has at least M-2L/3>L pure rows (since M>=2L and L>0). At most L rows have a low source label. Thus every target group has a row pure at both endpoints; the symmetric statement holds for every source group.

For a fixed target group all pure-both rows have the same chosen blocker u in their source triple. The source pure groups partition the regular labels, so these rows have the same source group. This defines a map from target groups to source groups, surjective by the symmetric existence of pure-both rows. There are equally many groups (each partitions the same regular support into triples), so the map is bijective. Select one pure-both row per target group. The resulting index set contains exactly one occurrence of every regular label at both endpoints, and no low labels. It is nonempty and proper, since M>=2. Thus it is a balanced cut.

A globally minimum counterexample is fully wrong and has no direct correction or nontrivial balanced cut, by the prior reductions. Therefore it has L>0 by the uniform theorem and M<2L by this theorem.

## Lean and verification scope

See [DominantMultiplicity32.lean](../sims/DominantMultiplicity32.lean), blob d1fb94c04033b03ac41c3ff339ff869d0638f664. Replay in the sims directory:

    lean -o UniformMultiplicityGeometry32.olean UniformMultiplicityGeometry32.lean
    lean -o UniformMultiplicityCount32.olean UniformMultiplicityCount32.lean
    LEAN_PATH=. lean -DwarningAsError=true DominantMultiplicity32.lean

Actual local Lean 4.36.0-rc2 execution passed all 15 named axiom reports, no sorryAx/custom axioms, standard axioms only. Checked: forbidden-triple membership and central nontriangularity, full-central privacy, disjoint regular triangular donor sets in a literal three-slot row model, improved auxiliary capacity, unbounded incidence inequalities and equality arithmetic, four-group literal pigeonhole, genuine rejection implying other legal replacements, and pure-group intersection bound. The proof assembly, geometric interpretation of singleton witnesses, prior scheduling and minimum-counterexample reductions, and balanced-layer selection are analytic, not one end-to-end Lean matroid theorem. Independent nonauthor review and scoped priority review remain necessary. No original-solution count increment.

Useful further target: the unconditional bounds (2) also bound the number of irregular maximum-multiplicity donor families even when M<2L. Seek a finite minority-parameter core by peeling aligned full blocks, and sharpen the remaining mixed multiplicity case without repeating the previous bounded cut census.
