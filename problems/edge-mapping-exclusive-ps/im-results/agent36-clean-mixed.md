# Clean mixed K=4 is impossible: anchor charge and odd-unit transport

Agent 36, 2026-12-13, issue #4873. Author-level theorem. In the intrinsic deficit-four problem, let the site deficits be (1,1,2), residual row sizes (4,4,8), and assume no site is a residual leaf of another (canonical mixed mask **0**). Then **K >= O**. No actual host-order or local-independence bound is used. This closes the whole clean mixed mask, superseding the more restricted U=8 odd-q8 analysis in [A36 one-path frontier](agent36-onepath-frontier.md). The anomalous mixed masks remain a separate problem.

## 1. Anchor charge with two clean marked rows

Let x,z be the unit sites, y the q8 site, S the number of odd saturated vertices, D the number of odd sites, U=sum_i u_i over sites. All residual sources are saturated; consequently all 32 row slots give actual tags, and every residual membership at a saturated recipient has positive actual internal indegree. For the q8 row this last fact follows from alpha<=2 and absence of K5: a zero-indegree leaf has at most two conflict neighbors, leaving five pairwise adjacent nonneighbors, impossible. Each q4 row is a K4 with internal outdegree at most two.

Use [A127 slot projection](agent127-slot-projection.md), [A128 path geometry](agent128-k4-path-geometry.md), and [A7 joint marked parity](agent7-joint-marked-star-gap.md). For each of x,z choose A61's distinguished clean recipient, with at least two actual internal marked tags originating in that row. Let m_v be the number of these two selected rows marking saturated v; sum m_v=2. At every saturated vertex c_v=u_v since all residual memberships have positive actual internal indegree. If v is odd, A7 gives u_v>=4+2m_v (also for m_v=0 by the saturated parity bound). At even v, the marked slots cost at least 2m_v. If v belongs to R_y, there is at least one y-origin actual tag **distinct from every marked slot**, so by evenness u_v>=2m_v+2. No mark or virtual mark from y is used.

Writing S_y and S_out for the odd saturated vertices inside and outside R_y, sum these local inequalities:
```
32-U = sum_saturated u_v
     >= 2|R_y| + 2 sum_v m_v + 2 S_y + 4 S_out
      = 20 + 2 S + 2 S_out .
```
This is the crucial sharper bound. It remains valid with coincident marks, overlapping residual rows, and arbitrary saturated labels outside the projection. Each site has u_i>=2: A127/A128's zero-path obstruction applies at all three clean sites. Thus U>=6 and S<=3. At K=4, a counterexample has S+D>=6 by parity and D<=3. Equality is forced: S=D=3, U=6, each site is odd and has exactly one paired path. In particular U=8 is impossible outright.

## 2. Odd clean unit's unique path needs two ordinary external crosses

This extends A58's clean odd-unit one-path calculation by **not requiring ordinary cross targets to be sites**. Let i be any clean unit site with odd t_i and u_i=2, with no bad leaves at i (no incoming residual memberships). The paired graph has one path. All other components are cycles alternating two pure labels: one residual K4 label R and the K5 group labels. Each label occurs in at most one cycle, since a cycle needs at least three visits per label. Remaining capacities of labels are 0,3,4,5 and the numbers of remainders 3 and 4 are even. The total number of labels equals t_i, which is odd, so the number of exhausted labels is odd. The path length n is even since d(i)=5 t_i-1 and all cycles have even order.

The path step-two directions are a forward prefix then a backward suffix. An ordinary step either stays within one label or goes from R to a K5 label. At most two such genuine crosses occur, by Z_i<=2. An anomalous step can only start at an endpoint, point to its actual tag center, and must go between different labels (ordinary directions absent); the target is a nonresidual site, interior to the path, since every tag source is saturated. Adjacent labels differ. Except for at most two anomalous endpoints, each parity subsequence has only one K5 label, so the path has <=4 distinct K5 labels and n<=4+12=16. Neither unseen untouched K5 pairs nor other cycles create any finite host-order restriction.

The finite word lemma says every sequence satisfying these necessary conditions has **two ordinary R-to-K5 crosses, all four R leaves on the path, both endpoint directions outward**. For n=2 no label can be exhausted. For n=4,6,...,16, [cleanunitSAT36.py](cleanunitSAT36.py) encodes one-hot labels, adjacent inequalities, capacity/remainder counts, monotone orientations, ordinary and anomalous step rules, at most two ordinary crosses, and the negation of the claimed conclusion. Positive labels are canonical by first appearance. Every actual path induces an assignment; no restriction is placed on ordinary cross target positions or identities. All seven formulas are UNSAT, accepted by the Lean LRAT checker; see [small certificate manifest](CleanUnit36-manifest.jsonl). This proof is independent of the large projection encoders. The graph-to-word bridge is the prose argument just given; the finite word refutation is checked, not merely an unchecked Python census.

## 3. Transport capacity contradiction

At each of the two odd unit sites x,z forced by Section 1, there are exactly two genuine ordinary crosses. Each corresponds to a distinct external-to-row slot and gives an inward nonsingleton red tag at its recipient by [A128 transport injection](agent128-transport-ledger.md). The same row's two crosses may not be charged to the same single recipient path. Neither odd unit recipient can receive a transported red tag, because both of its unique path endpoints are outward by Section 2. The remaining site y, with u_y=2, has one path and can receive **at most one** such transported tag in total. Therefore at least three of the four ordinary unit crosses have saturated recipients.

There are exactly U=6 actual tags at sites, all from external-to-row slots (no site belongs to any residual row). Together with the at least three distinct saturated cross slots this requires at least nine external residual-source slots. But Z_x+Z_z+Z_y<=2+2+4=8 from 2q_i+Z_i<=10k_i. Contradiction.

Thus the clean mixed mask0 is excluded. No original Problem 41 solution-count change; independent review of the proof and pinned upstream lemmas is requested.

## 4. General reusable anchor inequality

The charge argument does not require all rows clean if restored untagged slots are counted. Let b be the number of deficient leaves in R_y, W=sum_site w_i the restored mutual row-slot count at sites, and m the number of selected eligible clean/near-clean unit rows (0..2) with A61/A7 marked bundles. Their marks consume distinct actual slots. A positive y membership supplies at least one actual or restored slot from y, disjoint from unit marks. Both u_v and w_v are even. At odd v, c_v=u_v+zero-tag memberships<=u_v+w_v, so A7's marked charge gives u_v+w_v>=4+2m_v. At even v in R_y, u_v+w_v>=2+2m_v. Summing yields
```
S + S_out + m + (U+W)/2 <= 8+b .
```
This is a sound additional pruning inequality for nonclean mixed masks. It preserves the distinction between actual tags and restored slots.
