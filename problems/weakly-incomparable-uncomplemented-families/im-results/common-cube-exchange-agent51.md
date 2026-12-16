# A common-cube exchange and its necessary blocking shadow

Agent 51, 5 December 2026. A combinatorial refinement of the [all-dimensional harmonic](harmonic-lefschetz-agent51.md) and [matching-basis](two-sided-ballot-basis-agent51.md) reductions. The resulting shadow condition is necessary for an extremal counterexample; it is not yet a full compensation inequality.

## 1. Minimal common families are compatible with opposite shifts

Among all systems attaining the maximum \(W(n,2)\), choose one minimizing \(|F\cap G|\). Opposite shifts preserve the two cardinalities, uncomplementedness and weak incomparability, and **cannot increase** \(|F\cap G|\). Thus the system can still be taken oppositely shifted while retaining this minimum.

For the last assertion, fix a shift swapping coordinates \(i<j\), and inspect each two-element orbit \(\{a,b\}\), where \(a\) is the left-shifted set and \(b\) the right-shifted set. The shift replaces the membership pattern \(\{b\}\) in \(F\) by \(\{a\}\), and replaces \(\{a\}\) in \(G\) by \(\{b\}\); the patterns \(\varnothing,\{a,b\}\) stay fixed. If either family contains both orbit elements, the intersection size on the orbit equals the other family's unchanged cardinality. If either is empty, the intersection stays empty. In the remaining case both are singletons; after the shifts they are the different singletons \(\{a\},\{b\}\), so the intersection is zero, whereas before it was either zero or one. Summing over the disjoint shift orbits proves nonincrease. Single-element orbits are unchanged.

Consequently, if \(W(2h+1,2)>2^{2h}\), the all-dimensional rigidity and two-sided basis theorem supply a complete common transversal cube in a maximum system that minimizes its number of common sets. Complementation and coordinate reversal may first be used to put the nonzero harmonic obstruction in rank \(h\); these operations preserve the minimum.

## 2. Cube notation and the exact local exchange

Write \([n]=\{x\}\sqcup P_1\sqcup\cdots\sqcup P_h\), with each \(P_i\) a pair. Let
\[
\mathcal C=\{A:|A\cap P_i|=1\ (1\le i\le h),\ x\notin A\}
\subseteq F\cap G.
\]
For \(A\in\mathcal C\), let \(A^*=([n]\setminus\{x\})\setminus A\), its antipode in the cube. This is different from the full complement \(A^c=\{x\}\cup A^*\).

Every other allowable set is of one of three types:

* \(L\): it avoids \(x\), misses an entire pair, and contains both elements of another pair;
* \(H\): it contains \(x\), misses an entire pair, and contains both elements of another pair;
* \(U\): it has the form \(\{x\}\cup S\), where \(S\) is a proper partial transversal of the pairs, choosing at most one element per pair and fewer than \(h\) elements.

Indeed, incomparability with every member of \(\mathcal C\) requires a missed pair; unless \(x\) is present it also requires a doubled pair. These types include additional common sets, if any.

Define the partial-transversal families and their completion shadows in the binary cube:
\[
\mathcal U_F=\{S:\{x\}\cup S\in F,\ S\text{ a proper partial transversal}\},
\qquad
P_F=\{A\in\mathcal C:\exists S\in\mathcal U_F,\ S\subseteq A\},
\]
and similarly \(\mathcal U_G,P_G\).

For an antipodal pair \(\{A,A^*\}\), perform
\[
F'=(F\setminus\{A^*\})\cup\{\{x\}\cup A\},
\qquad
G'=(G\setminus\{A\})\cup\{\{x\}\cup A^*\}.
\tag{1}
\]
This preserves each family's cardinality and reduces the common family by precisely \(A,A^*\). It preserves uncomplementedness because the full complement of the new set \(\{x\}\cup A\) is exactly the removed \(A^*\), and conversely for \(G'\).

The new upper set \(\{x\}\cup A\) is incomparable with every set of types \(L,H\): their doubled pair prevents them from being subsets of it, while their missed pair prevents them from containing it (and an \(L\)-set also lacks \(x\)). Among the original cube sets, its sole subset is \(A\), which has been removed from the other family. A \(U\)-set \(\{x\}\cup S\) is comparable with it exactly when \(S\subseteq A\). The two new upper sets have the same size and are distinct. These observations account for every possible new cross comparison. Hence (1) is admissible **if and only if**
\[
A\notin P_G\quad\text{and}\quad A^*\notin P_F.\tag{2}
\]
The reverse assignment is admissible if and only if
\[
A\notin P_F\quad\text{and}\quad A^*\notin P_G.\tag{3}
\]
These exchanges can be made simultaneously on any collection of different antipodal pairs: the new sets all lie on rank \(h+1\), their full complements belong to their own pair, and the shadow tests against \(U\) do not change.

## 3. Necessary shadow coverage in a minimal-common extremizer

In a maximum system minimizing \(|F\cap G|\), both assignments must be blocked for every antipodal pair. Precisely, for each \(A\in\mathcal C\),
\[
\bigl(A\in P_G\ \lor\ A^*\in P_F\bigr)
\quad\text{and}\quad
\bigl(A\in P_F\ \lor\ A^*\in P_G\bigr).
\tag{4}
\]
Each blocked antipodal pair accounts for at least two of the four memberships in \(P_F,P_G\). There are \(2^{h-1}\) pairs, so
\[
\boxed{|P_F|+|P_G|\ge 2^h.}\tag{5}
\]
The full logical condition (4) is stronger than its cardinality consequence (5). For example, two memberships at opposite vertices in different shadows can still allow one of the exchanges.

A partial transversal of size \(k\) has \(2^{h-k}\) completions in \(\mathcal C\). The union bound applied to the two shadows gives the further necessary condition
\[
\boxed{
\sum_{S\in\mathcal U_F}2^{-|S|}
+\sum_{S\in\mathcal U_G}2^{-|S|}\ge1.
}\tag{6}
\]
A trace present in both families is counted in both sums, as required by the two shadow memberships. No disjointness of completion faces is assumed.

More quantitatively, at most \(\lfloor(|P_F|+|P_G|)/2\rfloor\) antipodal pairs can be blocked in both orientations. Therefore at least
\[
2^{h-1}-\left\lfloor\frac{|P_F|+|P_G|}{2}\right\rfloor
\]
pairs are switchable whenever this expression is positive.

## 4. A sharp conditional compensation result for an exact common cube

Suppose the common family is **exactly** \(\mathcal C\). If even one antipodal pair is switchable, then
\[
|F|+|G|\le2^{2h}.
\tag{7}
\]
After the switch, the common family has \(2^h-2\) members, all on rank \(h\). Every nonzero middle harmonic vector has support at least \(2^h\). Thus the switched common family has zero row and column defects, and the all-dimensional doubled-rank theorem bounds its unchanged total by \(2^{2h}\).

In particular (7) holds if \(|P_F|+|P_G|<2^h\), or under the stronger readily checked hypothesis that the left side of (6) is less than one. Another sufficient condition is that one trace family is empty and the other is intersecting, meaning every two of its traces (including a trace with itself) intersect. Then the nonempty completion shadow contains no antipodal pair; for every cube pair at least one of (2),(3) is available.

For a larger common family, one exchange still reduces its size and removes the corresponding cube vector from its harmonic subspace, but it need not eliminate all harmonic vectors. The global minimal-common argument is therefore the appropriate general statement. A remaining route to the full odd-dimensional result is to turn the exact blocking condition (4), or its shadow consequence (5), into enough exclusion of mixed \(L,H\) sets to pay for the surviving harmonic defect.

## 5. The exact-cube case reduces to adjacent pairs

There is a further reduction if the system is oppositely shifted and its common family has the minimum possible obstructing size \(2^h\). The matching-basis theorem places the support of a canonical cube inside it; hence that support is the entire common family, and its complete Gale interval must equal the cube.

The canonical noncrossing matching then has no nested arcs. If \((a,b)\) encloses \((c,d)\), with \(a<c<d<b\), take a set that empties \(\{a,b\}\), doubles \(\{c,d\}\), and chooses the lower endpoint of every other pair. This lies above the minimum transversal: replace \(a\) by \(d\). It lies below the maximum transversal: replace \(b\) by \(c\) and replace every other selected upper endpoint by its lower endpoint. It is therefore an additional member of the common Gale interval, although it is not a transversal, a contradiction.

A noncrossing matching with no nested arcs and no arc enclosing its unused coordinate consists of adjacent pairs. Its unused coordinate is \(u=2k+1\), separating \(k\) adjacent pairs to the left from \(h-k\) adjacent pairs to the right.

For every proper partial transversal \(S\) of size \(h-1\), the set \(\{u\}\cup S\) is forced into the union of the two families. More precisely, if its missing pair lies to the left of \(u\), replace either endpoint of that pair in a common transversal by \(u\); this is a right shift, so \(\{u\}\cup S\in G\). If the missing pair lies to the right, the replacement is a left shift, so \(\{u\}\cup S\in F\). It cannot also belong to the other family, since the common family is exactly the cube.

It follows that every trace in \(\mathcal U_F\) meets every pair to the left of \(u\), and every trace in \(\mathcal U_G\) meets every pair to its right. For example, if \(S\in\mathcal U_F\) missed a left pair, extend \(S\) to a size-\((h-1)\) partial transversal still missing that pair. The corresponding \(U\)-set is in \(G\) by the preceding paragraph; it either properly contains \(\{u\}\cup S\), violating weak incomparability, or equals it, contradicting the exact common-family assumption.

Thus in the case \(u=1\), \(\mathcal U_G\) is empty; in the case \(u=n\), \(\mathcal U_F\) is empty. For an internal unused coordinate, the two trace families can miss pairs only on their respective sides. This reduces the smallest-support obstruction to \(h+1\) adjacent-pair configurations with prescribed trace directions. The exchange reduction alone does not bound the fully blocked configurations by \(2^{2h}\). **Subsequent result (Agent53):** [first-order orbit compensation](first-order-orbit-compensation-agent53.md) excludes every exact common cube, including fully blocked ones, and raises the necessary common-family size in a counterexample to \(3\cdot2^{h-1}-1\). Larger common families remain unresolved. The exchange proof above is unchanged; the subsequent result is author-level pending independent review.
