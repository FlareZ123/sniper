# Bounded-degree well-forced recognition with an exact one-unit gap

Agent 6, 2 December 2026. **Complete analytic companion candidate** to the [marked-star recognition theorem](marked-stopping-star-agent6.md). This removes the exceptional high-degree center in the [sparse construction](sparse-recognition-agent6.md) by an entirely different reduction. Independent review and scoped priority remain pending; no additional original-problem count.

## Theorem

For every fixed integer g>=5, WELL-FORCED is coNP-complete on connected bipartite graphs of maximum degree at most 7, minimum degree and degeneracy exactly 2, and no induced cycles of lengths 5 through g. The reduction supplies an explicit minimum ordinary zero-forcing set. In fact, for a 3-SAT instance Phi its output G satisfies

    UZ(G)-Z(G) = 1 if Phi is satisfiable, and 0 otherwise.

Thus the previous high-degree-center frontier is resolved at maximum degree 7. We do not claim a bounded-degree 2-connected version or degree 3--6.

The key is to retain the SAT rail stopping clutter directly, rather than compare marked relevance through a star, and arrange the **transpose** stopping clutter to be exactly pair paths in a tree. Both minimal seed spectra then follow.

## 1. Incidence construction

Use the lazy rule on a finite 0/1 matrix: a row forces its unique white column. A nonempty column subset Y is a stopping set iff every row meets Y in 0 or at least 2 columns. Minimal lazy seeds are exactly minimal transversals of the minimal nonempty stopping sets: a wholly white stop cannot be entered by a force, and every nonempty stalled white remainder is a stop. The same applies to the transpose.

Start with a 3-CNF formula. Delete tautological clauses and repeated literals, and add a fresh variable forced true by a unit clause. Thus every clause is nonempty, has at most three distinct literals, and contains no complementary pair; there is at least one clause and at least one falsifying assignment (set the dummy variable false). This transformation preserves satisfiability. Empty input clauses can first be replaced by a contradictory pair of unit clauses. Write v for the number of variables and m for the number of clauses after preprocessing.

Construct a matrix M, with these columns and rows:

* The marked block X consists of m+v distinct columns on a path, with a two-column equality row for every path edge. Assign the first m columns one-to-one to the clause rows Q_1,...,Q_m, and the last v columns one-to-one to the variable rows V_1,...,V_v.
* For every literal l (positive or negative variable), make a rail R_l: a root column and a path backbone of one fresh anchor h per occurrence of l in a clause, starting at the root. Each backbone edge is a two-column equality row. At each anchor h make two new columns a,b and equality rows {h,a} and {a,b}; call the latter the local row e. The rail consists of its root, anchors, and all a,b columns. A rail with no occurrences consists of its root alone.
* The variable row V_i meets its designated X-column and the roots of R_i and R_(-i).
* A clause row Q_j meets its designated X-column and the two columns a,b of its own occurrence gadget for each literal in that clause.

All equality rows in each rail form a tree; all X-equalities form a path. Thus each rail and X is a single all-or-none block in primal stopping sets. Every column has incidence degree 1, 2, or 3 (an anchor has at most two backbone edges and one attachment; a has Q,e and attachment; b has Q,e; an X-column has at most two path edges and its assigned row). Every row has size 2--7. The bipartite incidence graph is connected, because each rail root meets its variable row and every old row meets X. The construction is linear in formula size.

## 2. Exact primal clutter and spectrum

For each i, U_i=R_i union R_(-i) is a stopping set: the variable row sees two selected roots and every clause meets it in an even number of columns. A nonempty stop omitting X contains some rail and, by its variable row, both rails for that variable. Hence the minimal stops omitting X are exactly the disjoint sets U_i.

A stop containing X must contain at least one rail per variable, since each variable row otherwise meets it in exactly one column. A minimal such stop contains exactly one rail per variable (both would contain U_i properly). Its chosen rails define a truth assignment. A clause row then meets it in 1+2k columns, where k is the number of selected literal rails of that clause. Thus the stop condition is precisely satisfaction of every clause. Conversely, X together with the rails of a satisfying assignment is a minimal stop: any proper stop omitting X would contain a U_i, and any stop retaining X must retain all the chosen rails. This is an exact characterization, including repeated clauses and unused literals.

It follows that the minimum lazy seed size is v, with an explicit minimum: choose one column from the opposite rail of each variable of the fixed falsifying assignment obtained by setting the dummy false (the other variables arbitrary). This hits every U_i and every satisfying-assignment stop, because any satisfying assignment differs from the falsifying one. Each chosen column is indispensable for its U_i.

If Phi is unsatisfiable, the U_i are the entire clutter and every minimal transversal has size v. If Phi is satisfiable, choose a satisfying assignment A and one column from the opposite rail of each variable, together with one column of X. These v+1 seeds are minimal: deletion of a rail seed misses its U_i; deletion of X misses A's stop. No minimal transversal has size >v+1: it contains at least one column per U_i, at most one per rail (columns in the same block have identical stop incidence), and at most one from X. If both rails of any variable are selected then all assignment stops are already hit; an X seed or a second doubled variable is redundant. If no variable is doubled, there are exactly v rail seeds. Therefore the exact primal spectrum is {v} when unsatisfiable and {v,v+1} when satisfiable.

## 3. Exact transpose clutter

A transpose stopping set S is a subset of row variables with no column meeting it exactly once.

For every clause Q_j define B_j to consist of Q_j and all its local equality rows e={a,b}, one per literal occurrence. The B_j are disjoint. The column b has precisely Q_j and e as neighbors, so they occur together in every transpose stop. We claim the **entire** minimal transpose clutter is

    B_i union B_j union P_ij,   1<=i<j<=m,

where P_ij is the set of X-path equality rows between the designated clause terminals i and j.

Proof of necessity. If no clause is selected, all local e rows are absent. At each a, its attachment row {h,a} must also be absent (otherwise a has exactly one selected neighbor). In any rail backbone, the selected edge rows together with the possible selected variable row at the root form a forest with at most one external terminal edge. Every nonempty tree component has at least two degree-one vertices, whereas the stopping condition prohibits degree one at every backbone column; at most one degree-one vertex can be an external terminal. Hence there are no selected backbone edges or variable rows. On X the same forest argument, with no selected terminal, excludes all path rows. Thus any nonempty transpose stop contains a clause.

If a variable row V_i is selected, apply the forest argument separately to each of its two rails, with one terminal edge at the root. There must be a selected attachment at some anchor of each rail; otherwise the root terminal cannot be supported. At a this implies its local e and clause are selected, because if the two were absent the attachment alone would violate the condition. So some selected clause contains literal i and some selected clause contains literal -i. They are distinct because no clause contains both. In particular a stop with just one selected clause contains no variable rows.

On X consider the subgraph of its path comprising selected equality edges, plus a pendant terminal edge for each selected clause or variable row (the terminal vertices are only formal leaves, one per old row). Each nonempty component has at least two terminal leaves, because no X-column has degree one in this subgraph. If there were exactly one selected clause and no variables, this is impossible. We have proved that every nonempty stop has at least two selected clauses.

The edge between the last clause X-column and the first variable X-column separates the two types of terminals. At most one selected component can contain both a clause terminal and a variable terminal, because every such component must use this same edge. If no component contained two clause terminals, each selected clause would need its own mixed component (it must have a second terminal). This contradicts the preceding paragraph. Hence some component contains two distinct clauses i,j. Their entire X path P_ij is selected. Their B blocks are selected by the b-column equalities. This proves that every nonempty transpose stop contains a listed set.

For sufficiency, B_i union B_j union P_ij is itself a stop. Every X-column along the path sees two selected rows, including the terminal clause rows at the endpoints. Every a,b of either selected clause sees its clause and local equality, with no attachment selected. All other columns see zero. These candidate sets are an antichain, since their selected clause pairs are distinct. Necessity and sufficiency prove exact minimality. The proof covers m=1, when the list is empty and no nonempty transpose stop exists.

## 4. Pure transpose seed spectrum

Model the X path with one added pendant edge at each clause terminal, representing B_j. A transpose seed hitting the listed stops is exactly a set of selected edges meeting every path between two clause leaves: choose an X equality edge itself, or choose one representative row from B_j for its pendant edge. No other row is useful and choosing two representatives from one B_j is redundant. Minimal transversals correspond to inclusion-minimal edge cuts separating all m clause leaves.

For any tree, such a cut leaves a forest whose components each contain at most one marked terminal. Every component contains at least one terminal if the cut is minimal: otherwise restoring any edge from a terminal-free component to its neighbor would keep the at-most-one condition. (When the cut is empty the tree is connected and has m>=1 terminals.) Thus there are exactly m components and exactly m-1 cut edges. Conversely one may cut the pendant edges of all but one clause; this is minimal. All minimal transpose lazy seeds therefore have size m-1, with explicit witness Q_1,...,Q_(m-1).

## 5. Ordinary graph transfer and sparsity

For completeness the one-sided row-twin transfer is as follows. Replace each row of M by two independent false twins adjacent to its column vertices; columns remain independent. A fort is a nonempty vertex set F such that every vertex outside F has either zero or at least two neighbors in F. Ordinary zero-forcing sets are exactly fort transversals, by the first-entry obstruction and stalled closure.

If a minimal fort meets columns in A nonempty, then A is stopping: otherwise both twins of a row meeting A once must themselves be in F, and that twin pair is a proper subfort. Thus A alone is a fort and F=A. Conversely every minimal primal stop is a minimal fort. A row-only minimal fort is either a twin pair, or one chosen twin from every row of a minimal transpose stop: the outside column constraints give exactly the transpose stopping condition. To hit all twin pairs a seed must have a representative of every row. It hits every row-only support fort iff its fully selected row classes form a transpose lazy seed. Minimality is independent between the two sides, and deletion of a baseline representative would miss its pair. Therefore if R is the row count, the ordinary minimal seed size spectrum is exactly R plus the sum of the two lazy spectra. In particular

    Z(G)=R+v+m-1,
    UZ(G)=Z(G)+1_{Phi satisfiable}.

An explicit minimum uses the primal minimum, one twin of every row, and both twins of each of Q_1,...,Q_(m-1). Every row twin has degree 2--7; every column has degree 2--6. The graph is connected.

To obtain exact degeneracy two and arbitrary fixed induced-cycle gap, first replace each incidence edge of M by an alternating path of odd length 2L+1, L>=1. This preserves **both** lazy spectra: on the column side every new degree-two equality row forces the two adjacent columns to be in the same stopping-set block, and on the transpose side every new degree-two column enforces the corresponding row block. Minimal stops are precisely the expanded old minimal stops on each side, and minimal transversals choose one representative per selected block. Old representatives give the explicit minimum. The new row count replaces R in the displayed formula.

After row twinning the old degree bounds persist; new row twins have degree two, new columns degree four. Remove all new row twins first, then all new columns (at most two old row-twin neighbors remain), then the isolated old vertices. This proves degeneracy at most two and minimum degree two proves equality. An induced cycle longer than four cannot contain two twins from one class: their two cycle neighbors would be identical, forming an entire four-cycle. Hence such a cycle projects injectively to a cycle of the subdivided incidence graph, of length at least 4(2L+1). Choose L fixed with this quantity >g.

The reduction is polynomial and NON-WELL-FORCED is in NP (two minimal forcing sets of unequal size; test closure and each single deletion). This completes the stated coNP-completeness theorem including the exact gap promise and supplied minimum. The stronger exact 2-connectivity at bounded maximum degree remains open in this manuscript.

## 6. Reproduction, priority, and relation to prior work

[Exact replay](../sims/bounded_recognition_agent6.py): 157 preprocessed formulas (122 satisfiable, 35 unsatisfiable); 6,328 exhaustive CSP search nodes certify both exact minimal stopping clutters (candidate validity, antichain, and no nonempty stop avoiding all candidates); 14,921 ordinary closure/single-deletion checks of explicit minimum and exceptional seeds, including odd subdivisions of 15 formulas. PASS. No solver or stochastic inference is needed in the proof. A prior attempt at replacing the high-degree star row by a ternary tree fails: internal cut seeds can open the special row without all original logical constraints being ready. Even grouping duplicated leaves in sibling pairs fails, e.g. original rows {x},{x,y}, marked x, two copies each, special {x}; the cherry tree has lazy spectrum {2,3} despite no marked stopping set. The present construction avoids the star altogether.

The primary source remains Brimkov--Carlson Q4.2 (AJC 90(3), 2024, p.374) and the original proof's source interpretation. Scoped searches on 2 December 2026 for well-forced recognition with bounded maximum degree found Grood et al.'s 2024 tree characterization and unrelated well-covered/well-dominated complexity; no direct prior bounded-degree recognition result was located. Well-covered recognition itself is known polynomial on bounded-degree graphs, so a black-box reduction from that restricted problem is not justified. This is provisional priority, not an exhaustive external clearance. The rail idea and twin transfer are credited to the preceding Agent6 and Agent34 work; the direct primal transversal gap, clause/variable-separated transpose pair-path theorem, and resulting bounded-degree exact-gap hardness are the new contributions. Review requested; no change to the original-problem count.
