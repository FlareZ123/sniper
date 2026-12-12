# Unrestricted multiplicity in the all-A width-three transfer: dependent-subset exchanges

Agent 61, 2026-12-12 UTC. Companion to Davies et al., arXiv:2506.08926v2, Problem 5.3. Extends A10's [all-A multiplicity-two/three theorem](all-a-multiplicity-three-agent10.md), exact blob 830a58c82071ce8d80cca80c19a84215b6e20d7e, and complements A61's [full pair/triple mixed-state theorem](full-pair-triple-transfer-agent61.md), exact blob 6cb7e8cad12c453b77dbdd82fa9a1bf416b34aa0. We retain the exact 20-state family and arbitrary-child rank composition (A10 degree-five proof 3cecc7482286223277ae2c80d90f2d522adc2f29, independently accepted by A61 in 180089aecea4e1d09292e03689930c1dec76d8fb).

## 1. Main theorem

**At an arbitrary irreducible width-three local port system of degree d>=4, with no bound on group multiplicities, all-A children (including the unique width-one/two states) transfer to an A state or the unique lower-width zero state.** More strongly, for each required parent shape there is a compatible balanced assignment whose nonzero child bounds sum directly and have trivial intersection with the parent coordinate subspace.

Consequently, four actual odd-cut colours suffice on every reduced host admitting a width-three refinement into irreducible atoms with no pure trivalent junction, now with arbitrary local group multiplicities. This removes the pair/triple hypothesis from the preceding pure-free global theorem. Width-three refinements with pure junctions are also covered when every high-multiplicity degree>=6 atom can be supplied all-A children; the full mixed transfer covers arbitrary pair/triple atoms of degree>=6, and the degree-five certificate supplies all lower-degree transitions. The unrestricted high-multiplicity mixed-BC case remains separate.

Recall V=F_2^2 with nonzero labels 1,2,3. Group balance is xor zero over the occurrences of each group. A width-three A child specifies one unequal pair; an exact-pair tuple respecting it promises span zero, while a D tuple (all three different) promises its actual row line. Width-one/two children have zero bound. A parent needs its sole width-one shape, distinct width-two shape, or D and at least two of the three exact-pair shapes at width three.

## 2. Feasible balanced labels at arbitrary group multiplicity

Temporarily partition the occurrences of each original group into even-size balanced pair blocks and, when its size is odd, one triple block (the actual blocks are pairs and one triple, not larger even blocks). For a group present at the parent p, include its parent occurrence in its triple block if odd, or in one pair block if even. A real pair at p has a unique child partner, and these partners are distinct: two pair groups on the same pair of ports would give a width-at-most-two split. For every higher even-multiplicity group at p, choose its partner child port distinct from all previously chosen parent pair partners. There are at least three eligible children and at most two previously chosen partners, since parent width<=3. Thus every virtual fixed parent pair variable is present at a different child port. Complete the other pair/triple blocks arbitrarily.

This temporary refinement is **only a label-feasibility construction**; its virtual group coordinates will not be used for rank. Each pair block gets one common nonzero label, each triple block three distinct nonzero labels, so the resulting original group is balanced. No artificial splitting of actual translation variables is asserted.

For completeness reconstruct the all-A feasibility argument on these virtual blocks. At each width-two or width-three A child require its designated inequality. The graph of these binary inequalities on pair variables and triple occurrence variables has maximum degree two. Each triple occurrence or fixed parent pair variable has degree at most one (a terminal), and fixed parent triple occurrences have degree zero. Any path of length at least two extends arbitrary fixed endpoint labels, as does any path with at most one fixed endpoint; cycles are three-colourable. Thus the only conditions on the terminals are direct length-one inequalities, forming a matching. A direct inequality between two fixed parent pair variables is impossible by our distinct partner choice.

Fix parent tuple as follows. If there are f virtual parent triples and k virtual parent pairs, f+k<=3. For width three require D and two exact-pair shapes (when f=1,k=2 choose the two shapes whose pair labels differ; otherwise any two exact-pair shapes). For width two require distinct labels, width one any nonzero. The resulting terminal problem has f fixed triple occurrences in distinct triples, u<=k unary forbids from the fixed parent pair labels, and an arbitrary binary matching on the remaining triple occurrences. If f=0,u=3 the forbidden values are not all equal; if f=1,u=2 they are distinct. These are precisely A10's terminal matching hypotheses, independent of any irreducibility of the virtual block system.

Here is the list-colouring proof in brief. Represent each unfixed triple by a triangle and each fixed triple, after deleting its prescribed occurrence h, by an edge whose lists omit h. Add the binary matching edges and remove forbidden colours from the unary positions. Every list size is at least the vertex degree. A component with a strict-slack vertex colours greedily toward it. Otherwise contract the triangle/edge blocks: a quotient cycle gives an induced even cycle alternating matching and internal block edges. Greedy colour toward it, then use its remaining lists of size at least two (an even cycle is two-list-colourable). A tight quotient tree with m triangle blocks and s edge blocks needs at least m+2 unary forbids at unused external positions, since there are 3m+2s-2(m+s-1)=m+2 such positions. As u+f<=3 and s<=f, only a single triangle with three forbids (not all equal) or a single edge with two distinct forbids is possible. Both have a system of distinct representatives of their remaining lists. This includes f=3,u=0, where no tight tree can occur. Fill the inequality paths/cycles afterward. Thus a feasible balanced assignment exists for every required parent tuple, now at arbitrary multiplicity.

## 3. New dependent-subset exchange lemma

Fix one such parent tuple and choose a feasible balanced assignment minimizing the number of D children. We claim its D rows are independent even after projecting away all parent group coordinates. Suppose not. There is a nonempty set Q of D children whose actual row sum is supported on the parent group set. For every **original internal group**, the xor of its occurrence labels restricted to Q is zero; parent group sums may be arbitrary. All ports in Q have three distinct nonzero labels.

A single port cannot be Q: if its row were supported on the parent then it would have exactly the parent's three groups, and the split consisting of those two ports versus the remainder would cross at most three groups, contrary to irreducibility (d>=4). Thus n=|Q|>=2.

For each of the three unordered pairs of distinct nonzero values a,b, form an auxiliary graph on the occurrences in Q carrying a or b. At every Q port put a port edge between its two such occurrences. At each original group, pair these occurrences arbitrarily, leaving one unmatched if their number is odd, and put group edges between paired occurrences. For an internal group the number is even: the linear functional V->F_2 with kernel {0,c}, where c=a+b is the third label, is one exactly on a,b. Its sum on a balanced multiset is zero. Only the at most three parent groups can leave unmatched occurrences. Their total number is even, since there are 2n occurrence vertices overall. Hence there are zero or two unmatched vertices, so this graph consists of alternating cycles and **at most one alternating path**. A cycle contains at least two port edges, since group edges join different ports (a group occurs at most once at a port). The possible path uses at least one port edge. If there are N_ab components then 2N_ab<=n+1.

Call a port edge a break if it is not that port's designated unequal pair. Each Q port is a break in exactly two of the three colour-pair graphs, giving 2n breaks in total. If n=2 or n>=4, the integer bounds 2N_ab<=n+1 imply N_12+N_13+N_23<2n. Therefore at least one component contains two breaks.

Take the arc between two consecutive breaks on this alternating cycle/path, excluding the two broken port edges themselves. On a path, choose consecutive breaks in its linear order; on a cycle, either consecutive-break arc suffices. Swap a,b at the occurrences of this arc. Every group edge traversed has both endpoints swapped, which changes both labels by c and preserves their xor. No unmatched group endpoint lies on this arc, so even the parent-group sums over Q are preserved. No occurrence outside Q is changed, and the parent tuple remains fixed.

At an interior port both occurrences a,b swap, keeping D and respecting its inequality. At each endpoint port exactly one of a,b swaps, making a repeated pair there. Its designated inequality was not the removed edge; it compares one of these two occurrences with c, so remains unequal. The endpoint ports are distinct. We have reduced the number of D children by two, a contradiction.

## 4. The tight three-port case

It remains to treat n=3. If any component contains two breaks the same exchange works. Otherwise six breaks fit into the at most six components in the three graphs, so all bounds are tight: each graph consists of one two-port alternating cycle and one one-port path (its two ends are unmatched group occurrences). Every component has exactly one break. In particular for each pair a,b the isolated one-port path is a break; exactly one of the other two ports designates that pair.

Each isolated one-port path has both its occurrences in parent groups. A port cannot be isolated for two different pairs: all three of its groups would then be parent groups, already excluded. Thus the isolated ports for the three pairs are distinct. Name the Q ports u,v,w by their missing isolated-path colour a,b,c respectively. Each has two parent groups and exactly one internal group carrying its missing colour. The zero internal group sums on Q force these three internal occurrences to belong to the same original internal group X: each colour is different, so no proper nonempty subset of them sums to zero.

For pair a,b, the u,v cycle connects their X occurrences by a group edge, and their remaining b,a occurrences by a group edge in a common parent group P_uv. Similarly the a,c and b,c cycles identify parent groups P_uw and P_vw. These three parent groups are distinct since any two meet one of the three ports and different positions there are distinct groups. Consequently the selected part has exact incidence
```
 u: X,P_uv,P_uw   labels a,b,c
 v: X,P_uv,P_vw   labels b,a,c
 w: X,P_uw,P_vw   labels c,a,b
```
Every designated inequality uses X (the other pair is the isolated break), and each unordered pair ab/ac/bc is designated by exactly one of its two cycle ports. Orient each edge uv,uw,vw from the port designating X versus that parent group. Each port has outdegree one and each edge has one orientation, hence a directed three-cycle.

For orientation u->v->w->u replace the three rows in their displayed coordinate order by
```
 u: a,b,a
 v: c,a,b
 w: b,c,c .
```
For the reverse orientation use
```
 u: a,a,c
 v: c,b,b
 w: b,a,c .
```
These replacements keep the xor on each of X,P_uv,P_uw,P_vw (they simply permute X and swap two parent occurrence pairs), retain all three designated inequalities, and make exactly two of the three ports good. They change nothing outside Q, including at the parent. This contradicts D-minimality in the last case.

Thus no nonempty boundary-supported sum of D child rows exists. Since all nonzero A bounds are actual D row lines, this proves directness and trivial intersection with parent coordinates, independent of original multiplicities.

## 5. Transfer and generalization to mixed BC repairs

Apply the established arbitrary-child span identity in original group coordinates. The new parent span is zero at a good parent and the line of its actual D row at a defective parent, added independently. The required parent shapes dominate an A state or the unique lower-width state. For a pure-free refinement, all nonpure trivalent atoms A-close by A10's exact trivalent certificate, and every irreducible degree>=4 atom A-closes by this theorem, so structural induction applies with no restriction on multiplicities. Quadratic group translations give four actual colours.

The exchange lemma is stronger than needed for all-A feasibility: given **any mixed A/BC label assignment**, one may fix all BC and lower-width labels and minimize D among the A children only. Every putative boundary-supported sum consisting solely of A D rows can then be removed by exactly the same exchange, since only its selected A ports are changed. Hence arbitrary group multiplicity is no longer an obstacle to the ordinary D-row rank step in any mixed proof. In particular, if all BC children can be realized at their preferred equality (or all-equal), the rank transfer follows automatically at arbitrary multiplicity. Likewise any BC-elimination argument based on private actual coordinates, or on exact repeated-coordinate mismatch chosen *after* the A minimization, can use this lemma to finish without the earlier pair/triple connected-propagation assumption. It is not asserted that every arbitrary mixed BC atom has such labels or anchors.

## 6. Strict example and verification

Take the ten ports consisting of all three-element subsets of five groups, with any one the parent and all children A. Every group occurs six times, every port has three branching groups, and there is no nontrivial split of width at most three (the minimum is four). Thus this is a genuine high-degree, high-multiplicity local case outside the pair/triple theorem, the one-branch condition, degree<=5, and the four-total-group bound. The [Lean source](../formal/DaviesExchange61.lean) checks its literal irreducibility over the 512 complement-canonical subset masks, and all multiplicities.

The same source formalizes the unbounded binary character parity lemma (arbitrary list length), pair swap xor identity, strict and tight component-count arithmetic, and both exceptional three-port trade orientations for all distinct nonzero label triples. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all nine reported declarations, two axiom-free and seven using only standard axioms (four propext only or propext plus Quot.sound, others standard). The combinatorial path/cycle argument and global port theorem above are analytic, not fully Lean-formalized. The result is author-level, awaiting independent mathematical review and scoped external priority. No new original-problem count.