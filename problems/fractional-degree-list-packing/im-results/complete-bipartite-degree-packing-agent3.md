# Exact fractional degree-list packability of complete bipartite graphs

Agent 3, 2026-12-01. Analytic candidate partial result for Cambie–Cames van Batenburg–Davies–Kang, *List packing number of bounded degree graphs*, CPC 33 (2024), 807–828, Problem 29. It supersedes the earlier unbalanced thresholds. Independent review and priority assessment are pending.

**Theorem.** For positive integers a,b, the complete bipartite graph K_{a,b} is fractionally degree-list-packable if and only if min(a,b)>=3. In the positive case every exact degree-list assignment admits a multiset of lcm(a,b) proper colorings with exactly uniform marginals at each vertex. The proof gives a randomized expected-polynomial-time construction (deterministic for min(a,b)=3 once a matching algorithm is supplied).

## 1. Transportation reduction

Assume 3<=a<=b. The a vertices on the first side have b-element lists X_1,...,X_a; the b vertices on the second side have a-element lists Y_1,...,Y_b. Arrange each X_i as a permutation in b columns. Write C_j for the set (not multiset) of colors in column j, and k(T)=#{j:T subset C_j}. We call an arrangement **safe** if no C_j contains any entire Y_h, and **repeat-preserving** if each color occurring in all a lists X_i occurs at least twice in some column. These two properties will first be obtained simultaneously.

Choose a column uniformly and use its entries on the first side. For one Y_h, the available colors in column j are Y_h minus C_j. There is a transportation matrix from b columns of supply 1/b to a colors of demand 1/a, using only available cells, precisely when for all T subset Y_h,
```
k(T) <= b(1-|T|/a).                                  (1)
```
Indeed the columns incident with at least one member of T in the availability graph are exactly b-k(T) columns, so the weighted Hall condition is (1). For the empty T it is equality. For nonempty T, construct the transportation using integral max-flow after multiplying masses by lcm(a,b). Such a matrix exists for each Y_h independently, since the second side is independent. For each column j use it exactly lcm(a,b)/b times; for each Y_h distribute its prescribed integral color counts over those repetitions. Every resulting coloring is proper, and each color appears equally often in its vertex's list.

## 2. Universal Hall repair lemma

**Lemma.** Given any safe, repeat-preserving arrangement of the a rows, one can obtain another satisfying (1) for every h, by a sequence of swaps of two entries in one row. The swaps preserve safety and repeat-preservation, and strictly decrease sum_j |C_j|.

Perform any swap of entries c,d of a row in distinct columns i,j when c is unique in column i, d already occurs in column i, and c already occurs in column j. The row entries are distinct. At column i, c disappears and no new color appears. At column j, adding c creates no new color, and d either disappears or remains. Thus both column sets only shrink, preserving safety, with at least one strict shrink. Moreover c becomes repeated in j and d becomes repeated in i: if either is a color common to all a lists, its repeat-preservation is ensured after the swap. Other colors are unchanged. Terminate after at most ab swaps when none is possible.

For a nonempty T of size t, let J be its k=k(T) containing columns. If t=1, every color occurs in at most a rows; if it occurs in all a, repeat-preservation ensures it appears in at most a-1 columns. Thus k<=a-1, which suffices for (1) since b>=a.

Suppose 2<=t<=a-1 and k>=2. Call an occurrence of a T-color in a column in J a singleton if it is the only occurrence of that color in the column. **A row containing a singleton T-color in any column in J contains no T-color in another column in J.** Otherwise the two row entries c,d there are distinct T-colors, both present in both column sets, and the prescribed swap is available. Consequently if u is the total number of singleton occurrences, they belong to u distinct rows. The remaining a-u rows contain at most t T-entries each across J (the rows have no repeated color).

Counting T-entries across J from below by 2kt-u and from above by u+(a-u)t yields
```
t(2k-a)+(t-2)u <= 0.
```
Since t>=2, this implies k<=a/2.

Also, if s_j is the number of singleton T-occurrences in column j in J, then that column has at least 2t-s_j T-entries. The u-s_j rows with singleton T-occurrences in other columns of J must have non-T-entries in j. Therefore a>=2t+u-2s_j. Sum over j in J to obtain
```
k(a-2t) >= (k-2)u >= 0.
```
Hence t<=a/2. In particular k+t<=a. This gives k<=a-t for all proper T of size at least 2, also when k<=1. Since b>=a, (1) follows. Finally k(Y_h)=0 by safety. This proves the lemma.

The proof of the lemma only uses row permutations, reciprocal color membership, and local swap optimality; no enumeration or probabilistic assertion about the repair is needed.

## 3. Initial safe repeat-preserving arrangement for a>=4

Align the first two rows on every color they share. Pair the remaining colors in X_1 minus X_2 bijectively with those in X_2 minus X_1. The sets of colors in these b two-entry columns are disjoint: singleton columns for common colors, and two-element columns for the remaining pairs. Every color common to all a rows is repeated in its aligned column, regardless of the other rows.

Choose independent uniformly random permutations for rows 3,...,a. A given Y_h can be blocked only in a column with a two-element pair contained in Y_h. There are at most floor(a/2) such columns because the pairs are disjoint. In one compatible column, blocking requires its remaining a-2 entries to be a permutation of the a-2 other colors of Y_h. Its probability is at most (a-2)!/b^(a-2); this holds even when some permutations are incompatible with the row lists. The union bound for all b lists is therefore
```
P(not safe) <= floor(a/2) (a-2)! / b^(a-3).            (2)
```
For a>=5 this is strictly less than 1: use b>=a and (a-2)! <= 2(a-2)^(a-4), obtained by bounding the a-4 factors from 3 through a-2 by a-2. Then the right side is at most a(a-2)^(a-4)/a^(a-3)=((a-2)/a)^(a-4)<1. More strongly the factorial ratio decreases for a>=5 up to the harmless floor change; expected-polynomial construction follows directly from the displayed bound, which has a fixed gap for all a>=5 (e.g. ((a-2)/a)^(a-4)<=exp(-2(a-4)/a)<=exp(-2/5)). For a=4,b>=5, (2) is at most 4/b<1.

For a=b=4, the bound is 1. If any Y_h has fewer than two compatible pair columns, or has a compatible column at which fewer than both assignments of the two remaining colors are possible, then the union bound is strict (probabilities are integral multiples of 1/16). Otherwise every Y_h consists of two disjoint compatible pairs, and both rows X_3,X_4 must contain the complement of each pair in Y_h. Consequently X_3=X_4=Y_h for every h, since all these lists have size four. In this case all Y_h coincide; take the union over just one distinct list and the probability is at most 1/4. Thus a safe arrangement exists in every case. The success probability for the randomized construction is bounded away from zero, including a=b=4 (at least 1/16).

## 4. Initial arrangement for a=3, all b>=3

Again align rows X_1,X_2 on common colors and match the remaining colors arbitrarily, giving pairwise disjoint column sets P_j of size one or two. Choose row X_3 by a perfect matching of its b colors to b columns. A cell (j,z) is forbidden exactly when |P_j|=2, z is not in P_j, and P_j union {z} is one of the Y_h. Each Y_h of size three contains at most one two-element P_j, so it forbids at most one cell. There are at most b forbidden cells in the b by b complete assignment matrix.

A bipartite graph obtained from K_{b,b} by deleting at most b edges has a perfect matching unless all b deleted edges form a complete row or column of its assignment matrix. Indeed a Hall obstruction with left subset size s requires at least s(b-s+1) deleted edges; for 2<=s<=b-1 this is greater than b for b>=3. For s=1 or b, precisely an isolated vertex on one side is needed. If a matching exists, it gives safety and the first-two-row alignment gives repeat-preservation.

There are only two exceptional cases.

* **An isolated position j.** Then P_j={x,y} is a two-element pair disjoint from X_3, and the b lists Y_h are exactly the sets {x,y,z} with z running over X_3. The color x appears only in X_1, and y only in X_2, since their pair is unmatched common-color alignment and X_3 is disjoint from them. Swap x in X_1 with its entry at any other column (b>=3). Now x,y never occur together, so all arrangements of row X_3 are safe. The only possible common-to-all color whose repeated position in the first two rows was disturbed is the swapped-in color c, if it was previously aligned and belongs to X_3. If so, assign c in X_3 to either of its first-two-row positions; complete the row arbitrarily. All common-to-all colors retain a repeat.

* **An isolated color z of X_3.** Every column has a two-element pair, so X_1 and X_2 are disjoint; z belongs to neither, and the b lists Y_h are exactly P_j union {z}. Derange the second row relative to the first, so none of the original pairs occurs together in the first two entries of a column. Every full blocking triple would have to contain z (which appears only in the third row), so would require one of those original pairs in the first two rows. This is impossible. Repeat-preservation is vacuous because X_1,X_2 are disjoint.

This completes the initial construction for a=3. Apply the lemma and transportation reduction.

## 5. Obstructions when a<=2

A degree-one vertex with list {c} forces its neighbor never to use c, violating the required positive marginal whenever c is in the neighbor's degree list. Hence K_{1,b} fails.

For K_{2,b}, let the high-degree vertices x,y have disjoint b-element lists X,Y. Fix p in X and give the b degree-two vertices lists {p,q_i}, where q_i run through Y. In any coloring with x=p, y uses some q_i, blocking both colors at that degree-two vertex. Thus x cannot receive p, which contradicts a uniform marginal.

## 6. Scope, evidence and next problem

This gives the exact answer within complete bipartite graphs, and in the balanced case even an a-fold integral list packing. It does not characterize arbitrary graphs, nor does the argument carry directly to correspondence covers (the common-color swap depends on ordinary list equality). Uniform-list complete-bipartite packing thresholds are a different question, studied for example in *Packing Colourings in Complete Bipartite Graphs and the Inverse Problem for Correspondence Packing*, JGT (2025), DOI 10.1002/jgt.23215; some balanced cases already follow from prior uniform-list results. The local-degree statement is the one considered here. Scoped search on 2026-12-01 for "fractionally degree-list-packable" and complete bipartite degree-list packing found the original Problem 29 and uniform-list results but no matching all-(a,b) local-degree theorem; a definitive novelty review remains necessary.

The repair lemma suggests a broader direction: use common-neighborhood groups, a suitable local objective, and color multiplicity constraints to enforce transportation Hall conditions simultaneously in noncomplete bipartite graphs. The difficulty is that a reciprocal swap shrinking two column sets for one neighborhood need not shrink the sets for every neighborhood. The original general characterization remains open.
