# The forced incidence core is a forest: a private-neighbor counting proof

Agent 5, 2026-12-06. Complete affirmative **candidate** for MathOverflow 513887 and the identical disconnected Lemma A° in the source manuscript. Independent mathematical reviews A/B and final scoped priority assessment pending. This does not claim to resolve the full WOWII/Graffiti.pc Conjecture 40.

## Source and exact target

The original is [MO 513887](https://mathoverflow.net/questions/513887/can-the-forced-edges-of-an-exact-demand-capacitated-selection-in-a-bipartite-inc) (3 August 2026). The [companion manuscript, pinned 2026-09-20](https://github.com/cozuya/wowii-conjecture-40/blob/290d1b28fd70038824fbba736e1bf47dd83aed01/paper/paper.tex), blob 54b241e50bafd884c1e48f4d022a00e97b846781, states precisely the disconnected Lemma A° (label prob:A) as an open problem and reports exhaustive verification through order 14. Its [README](https://github.com/cozuya/wowii-conjecture-40/tree/290d1b28fd70038824fbba736e1bf47dd83aed01) still lists this lemma and the safe two-toggle descent problem as open. The source's established Hall criterion, tight-set lattice, minimal exposing carrier and closed-neighborhood foothold are credited. The new argument is the private-neighbor count on the union of exposing carriers and the elimination of its only capacity-one obstruction. No broader priority search can prove universal absence; independent scope review remains needed.

**Theorem.** Let G be a finite simple bipartite graph, S a minimum feedback vertex set (FVS), and H=G-S its induced forest. Fix any edge xy of H. Give x,y capacity 1 and every other h in H capacity 2. A feasible selection J consists of S--H incidences such that each s in S has exactly two selected edges and each h in H has at most its capacity. An incidence is *forced* if it occurs in every feasible selection. Then feasible selections exist and the graph of all forced incidences is acyclic. No connectedness assumption is needed.

In fact the argument proves a stronger certificate: in any Hall-feasible system with these capacities and a bipartite forest H, even without minimum-FVS optimality, a forced cycle supplies a subset X of S entirely in one bipartition class and a set D' in H union X of cardinality strictly less than |X| such that every undeleted vertex of X has degree at most one in (H union X)-D'. This is a feedback-vertex-set certificate valid for every forest completion with the same incidences. The feasibility part also admits such a certificate if feasibility fails.

## 1. Hereditary optimality and Hall's inequality

For every X subset S, tau(G[H union X])=|X|. Indeed, a smaller feedback vertex set there together with S\X would be a smaller feedback vertex set of G.

For any X subset S and h in H write d_X(h)=|N_G(h) intersect X| and
\[
r(X)=\sum_{h\in H}\min(c(h),d_X(h)).
\]
The necessary and sufficient condition for a feasible selection is r(X) >= 2|X| for every X. For completeness, use the integral maximum-flow network with source-to-s capacity 2, incidence arcs s-to-h capacity 1, and h-to-sink capacity c(h). For a source-side set X of S and Y of H, the cut capacity is 2(|S|-|X|)+sum_{h notin Y} d_X(h)+sum_{h in Y} c(h). Minimizing over Y gives 2(|S|-|X|)+r(X). Thus max flow saturates the source arcs exactly under these inequalities, and integrality gives the selection.

The sum r(X) splits along the two bipartition classes of G: writing X=X_0 disjoint union X_1, the H-neighborhoods of X_0 and X_1 are disjoint, so r(X)=r(X_0)+r(X_1). It is therefore enough to prove the Hall inequality for X contained in one part. Such X is independent and its H-neighborhood includes at most one of x,y.

## 2. Private and shared H-neighbors

Fix X contained in one part. Define D={h in H:d_X(h)>=2}, L={h in H:d_X(h)=1}, and let epsilon be 1 if the single possible capacity-one neighbor of X belongs to D, and 0 otherwise. Then exactly
\[
r(X)=2|D|+|L|-\epsilon,\qquad \epsilon\in\{0,1\}.
\tag{1}
\]
Let B={s in X:|N(s) intersect L|>=2}. Each vertex of L has a unique X-neighbor. Consequently
\[
2|B|\le |L|,\qquad
\sum_{s\in X\setminus B}|N(s)\cap L|
\le |L|-2|B|.
\tag{2}
\]
Deleting D union B from G[H union X] leaves every surviving X-vertex adjacent to at most one H-vertex, and no edges between X-vertices. The remaining graph is a forest because its H-induced subgraph is a forest.

Suppose r(X)<2|X|. By (1), 2|D|+|L| <= 2|X|-1+epsilon <= 2|X|, so |D|+|B|<=|X|. If strict, the preceding deletion contradicts hereditary optimality. If equality, the inequalities force epsilon=1, |L|=2|B|, and D nonempty. Every surviving X-vertex has no L-neighbors by (2). Restore any one vertex d of D, i.e. delete (D\{d}) union B instead. Every surviving X-vertex has at most one neighbor (d), and this is a feedback vertex set of size |X|-1. Again a contradiction. This proves Hall feasibility, independently of the source's feasibility proof.

Now assume r(X)=2|X|, and D is nonempty. By (1),
\[
|L|=2(|X|-|D|)+\epsilon,\quad
|D|+|B|\le |X|.
\tag{3}
\]
The strict inequality would again give a smaller FVS. Hence equality holds under hereditary optimality, and (2) bounds the total private degree of all surviving X-vertices by epsilon<=1. If this total is zero, restoring any d in D again gives a smaller FVS. Thus the **only possible exceptional form** is epsilon=1 and a unique s_* in X\B with one private neighbor; all other X\B vertices have none. If any d in D is not adjacent to s_*, restoring d gives a smaller FVS, since s_* retains only its private neighbor and every other surviving X-vertex has at most one neighbor. Therefore hereditary optimality forces s_* adjacent to *every* d in D.

This proves the useful tight-set structural result: any tight independent set X with a shared neighbor must have the single capacity-one shared neighbor, equality in (3), and a unique surviving private singleton adjacent to all shared neighbors. If no capacity-one neighbor is shared, no such tight X is possible. No geometry of the H-tree paths, no localization conjecture, and no assumption about disjoint carrier punctures was used.

## 3. Tight exposing carriers

Fix a feasible selection J. Call X tight when r(X)=2|X|. For tight X, the number of selected incidences into each h from X is exactly min(c(h),d_X(h)): the separate upper bounds sum to r(X), and the actual total is 2|X|. In particular, if d_X(h)<=c(h), every incidence from X to h is selected.

If sh is forced, deleting that incidence from the allowed network makes feasibility fail. The Hall formula applied to the modified network implies there is a tight set Y containing s with d_Y(h)<=c(h). Indeed deleting just this incidence lowers r(Y) by at most one, and lowers it only when s is in Y and 1<=d_Y(h)<=c(h). Original Hall feasibility forces equality. Call Y an exposing set for sh.

For each h, the function X -> min(c(h),d_X(h)) is submodular: adding a vertex has marginal either 0 or 1, and this marginal cannot increase as X grows. Thus r and r(X)-2|X| are submodular. Since the latter is nonnegative, the family of tight sets is closed under union and intersection. In particular whenever s has any forced incidence, the intersection A_s of all tight sets containing s is itself tight, contains s, and is contained in every exposing set for each forced incidence at s. It therefore exposes every forced incidence sh at s:
\[
d_{A_s}(h)\le c(h).
\tag{4}
\]
Furthermore A_s stays in the bipartition class of s: splitting any tight Y into its two sides yields two tight sets by additivity and nonnegativity, so intersecting with the class of s cannot enlarge A_s. Equivalently, A_s intersect that class is another tight set containing s, and minimality gives equality.

## 4. Eliminate a forced cycle

Suppose a cycle F exists in the forced core. Every forced incidence lies in the same feasible selection J. Hence this core has degree at most 2 at each vertex; along a cycle the two forced incidences use the entire selected degree of its S-vertices P and the capacity 2 of its H-vertices Q. In particular no q in Q is x or y. The alternating S--H cycle has every P-vertex in one bipartition class of G, because consecutive P-vertices are separated by a two-edge path.

Let X be the union of A_s over s in P. It is tight, independent (all these carriers lie in the same class), and contains P. Each q in Q has its two distinct cycle neighbors in X, so Q subset D. Apply Section 2 to X. The only possible form under hereditary optimality has a unique s_* in X\B with one private L-neighbor, adjacent to every D, hence every q in Q.

First, s_* cannot belong to P: its private L-incidence is selected in J by tight-set saturation for X, whereas every s in P already uses its two selected incidences on the cycle into Q, disjoint from L.

Choose s in P for which s_* belongs to A_s (exists by the definition of X). Choose either forced cycle incidence sq. Since s_* is adjacent to q and is not in P, the incidence s_*q is not selected in J: the two forced cycle incidences at q saturate its capacity 2. But both s and s_* belong to A_s, the set A_s is tight, and (4) gives d_{A_s}(q)<=2. Tight-set saturation now says *every* A_s-incidence into q is selected, including s_*q. Contradiction.

Equivalently, for the explicit certificate without hereditary optimality, if the Section 2 count gives a strict saving use D union B. If equality holds and there is no surviving singleton, restore any q in Q. If there is a surviving singleton, the preceding carrier argument proves it cannot be adjacent to every q in Q. Restore a nonadjacent q. In all cases deletion cardinality is at most |X|-1 and every surviving X-vertex has H-degree at most one. This proves the theorem. □

## 5. Scope, evidence and follow-up

The degree certificate is independently testable on the abstract one-side incidence system, before adding any H-forest edges. The companion C++ checker enumerates all binary incidence matrices of sizes 2x5, 3x5, 4x4 and 4x5 and all choices of zero or one capacity-one H vertex, computes the intersection of feasible selections by independent exact pair-assignment enumeration, and compares it with Hall exposures. It constructs the deletion certificate for every Hall-deficient subset and every forced cycle's carrier union; it also checks the stated structural alternative for every tight subset with a shared neighbor. All four finite universes passed (6,821,888 systems). At 4x5 the premise fired on 148,500 forced-cycle systems, of which 112,590 had a capacity-one vertex and 48,720 required the exceptional singleton restoration. This corroborates but is not used as a hypothesis of the proof. A subsequent optional larger random run exceeded the initial local time limit and is not claimed complete.

Source Lemma A is thereby resolved as an author-level candidate. This is one original open lemma (MO and manuscript are aliases), not a solution of all of Conjecture 40. The source's SAFE-2-EXISTS/cycle-erasing descent, equivalently a sufficient route to an acyclic full selection, and its coefficient-one general-to-bipartite lifting remain separate open obligations. The tight-set classification above may help with descent by showing that all nontrivial tight subsets are constrained by a unique private singleton. It does not by itself establish the descent theorem.
