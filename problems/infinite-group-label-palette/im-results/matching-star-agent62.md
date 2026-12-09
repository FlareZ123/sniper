# Matching-star one-arm palettes with exact mixed-degree resources

Agent 62, 2026-12-08. Author-level structural companion to the already internally verified Anholcer–Cichacz P3.4; distinct from the active #4211 series/parallel induction and obstruction lanes. No new original count. Independent review and specific external priority pending.

## 1. Statement

Let H be any finite simple graph with a specified proper three-coloring A,B,C. At each vertex v attach one private pendant path of positive integer length l(v), using fresh pairwise disjoint vertices. Call the resulting graph G and write d(v)=deg_H(v). A robust three-palette is an edge partition into at most three classes for which the three literal incident-count differences on each edge have gcd one. A unit palette has a coordinate of absolute difference one on every edge, and is in particular robust.

Choose an arbitrary matching M of H, and let m(v) be its incidence bit. For each c in C with at least one B-neighbor whose edge is not in M, select exactly one such edge for a red set F; if no such edge exists, select none. Let r(b)=deg_F(b) for b in B. Write C_0={c in C:N_H(c)∩B=∅}.

**Theorem 1 (exact architecture criterion).** The following conditions suffice for R(G)≤3:
* At an unmatched direct-arm vertex in A∪C_0, d(v)=1.
* At an unmatched direct-arm vertex b in B, gcd(d(b),r(b))=1.
* No other vertex is constrained, including an unmatched c in C\C_0 and every long-arm vertex.

The construction is explicit and linear-time given M,F and the expanded graph. The conditions are also necessary for the particular literal construction below. They are NOT asserted necessary for arbitrary robust palettes. All core and long-arm edges have a unit coordinate; if every unmatched direct B vertex has r=1 or d−1 (or d=1), the entire palette is unit.

In particular, if every C vertex has a B-neighbor, matching saturation of A∪B suffices, with **no unused-neighbor condition** on C, even if a C vertex has its unique B-edge in M. More generally let S be the direct-arm vertices of degree different from one in A∪B∪C_0; any matching saturating S suffices and produces a unit palette. Thus every high-degree long-arm vertex may be unmatched, as may arbitrarily many high-degree direct C vertices. The old fractional-matching and star-matching theorems remain complementary; the new criterion strictly strengthens the latter (Section 4).

## 2. Literal construction and proof

Use colors 0,1,2 (background, red, green). Paint M green, F red, all other core edges background. They are disjoint by definition. Every A vertex has red count zero; every C vertex has red count at most one; every vertex has green count m(v) in {0,1}. If c has a B-neighbor, then either it has a red edge or it is matched: the only way all B-edges belong to a matching is that its unique B-edge belongs to M.

Choose the first private edge as follows:
* A: green if unmatched, background if matched.
* B: background if unmatched, green if matched.
* C_0: red.
* C\C_0: green if unmatched (it necessarily has red count one); background if matched and red-marked; red if matched but not red-marked.

After adding these first edges, the actual red and green counts at the hubs are
```
part                red                 green
A                   0                   1
B                   r(b)                0 or 2
C_0                 1                   m(c)
C outside C_0       1                   1
```
Thus every A–B edge separates in green, every A–C edge in red, and every B–C edge in green (its C endpoint is outside C_0). All differences in the specified coordinates are exactly one, independent of all background counts and all red counts at B.

For a direct leaf, cancel the common edge: its incidence-difference vector is exactly the core count vector at the hub. A matched hub has green count one, and an unmatched c outside C_0 has red count one. An unmatched A or C_0 vertex is all background in the core, so its vector is primitive exactly at degree one. An unmatched b has core vector (d−r,r,0), whose gcd is gcd(d,r). This proves the claimed exact direct-leaf conditions.

For l(v)≥2 choose its second private edge green if m(v)=0, background if m(v)=1. Cancelling the first edge, the green counts of the hub and first internal vertex differ by one. Fill the rest of the private path with colors x_(i+2)=x_i+1 mod 3. At consecutive internal vertices the common edge cancels and the two other colors differ; at the last leaf there is just one unshared edge. This establishes every edge of the expanded graph, for arbitrary lengths, including isolated core vertices with long arms. An isolated core with a direct arm yields K2 and is correctly excluded. This completes Theorem 1.

## 3. Recognition and exact optimization

For the conservative unit certificate S in Theorem 1, use maximum-weight matching with each edge weighted by the number of endpoints in S. It saturates S exactly when the optimum is |S|. For nonnegative rational costs w(v) of changing a direct arm to length two, weight an edge by the sum of w(v) over its endpoints in S. The cost of the missed vertices is the minimum extension cost **for this conservative matching certificate**. All other arms need no extension; zero-cost cases are interpreted as optimization rather than zero-cost implying unextended feasibility.

There is also an exact Hall criterion for any such matching-saturation set S. Its induced graph H[S] is bipartite, with parts A and B∪C_0. The independent-set Hall inequalities |N_H(X)|≥|X| for every independent X⊆S are necessary by the matching. For sufficiency, the double-cover matching argument in [fractional-and-star-matching-agent62.md](fractional-and-star-matching-agent62.md), §1, gives a vertex-disjoint collection of edges and odd cycles covering S. Every retained odd cycle has a vertex outside S, since H[S] is bipartite. Remove one such vertex from each cycle and match the remaining even path. This yields an ordinary matching covering S. These are exact conditions for the resource, not a universal necessary palette characterization.

**Theorem 2 (exact coprime extension optimization).** Suppose every c in C has at most one B-neighbor. Define
```
S* = {direct a in A: d(a) != 1}
   ∪ {direct c in C_0: d(c) != 1}
   ∪ {direct b in B: gcd(d(b),deg_H(b,C)) != 1}.
```
Then Theorem 1's full robust architecture is feasible exactly when an ordinary matching saturates S*. Indeed, at any unmatched b, every adjacent c has unique B-neighbor b, and bc cannot be in M. Hence every such c is forced to choose bc red, so r(b)=deg_H(b,C), independent of M. Other cases follow from the direct-leaf conditions. The same maximum-weight matching gives the exact minimum arm-extension cost within the full architecture, not merely the conservative one. Since H[S*] is bipartite, the preceding independent-set Hall criterion applies unchanged. No primality restriction on d is needed. A minimum witness is obtained by extending precisely S* minus the matching-covered set.

**Theorem 3 (fixed matching, arbitrary C-neighborhoods).** Given M, first reject the unmatched direct A/C_0 violations. On the bipartite graph J formed by B–C edges outside M, delete C vertices of degree zero. Each remaining c must have red degree exactly one. At each B vertex b prescribe the set
```
D_b = {0,...,deg_J(b)}                   if matched or long,
D_b = {h in [0,deg_J(b)]: gcd(d(b),h)=1} otherwise.
```
Then a feasible general factor is exactly a feasible red choice. Empty sets are rejected. This is a polynomial-time exact decision and construction whenever every unmatched direct B degree is one or a prime power: for d=p^a, the forbidden integers are exactly the multiples of p, and after truncation every *internal* gap has length at most one (for d=1, every count is allowed). Apply Cornuéjols, *General factors of graphs*, JCT B 45(2) (1988), 185–198, [DOI](https://doi.org/10.1016/0095-8956(88)90068-8), whose abstract explicitly proves polynomial-time general factors with all internal gaps of length one. This is a direct use of that prior algorithm, not a new general-factor theorem. More generally it applies whenever the actual truncated lists have no gap of length at least two, even at some composite degrees. If all relevant degrees are prime or one, the lists are intervals, so an integral lower-bound flow suffices: source→c has lower=upper=1, c→b capacity one, b→sink has the allowed interval, and sink→source closes circulation. This is **fixed M**; joint M,F recognition for unrestricted lists is not claimed.

## 4. Strict, uniquely 3-colored family

For n≥4 let A={a_i:0≤i<n}, B={b_i:0≤i<n}. On A∪B put the double-star edges a_0 b_i and a_i b_0 (the shared edge counted once). Let c_* be adjacent to every A/B vertex. For every (i,j) add two distinct vertices c_(i,j,0),c_(i,j,1), each adjacent precisely to a_i,b_j; all these vertices and c_* form C. Attach a direct leaf at every core vertex.

The coloring is unique up to permutation: c_* forces the connected bipartite double star onto the other two colors; each c_(i,j,k) sees one of each and is forced into C. Every core vertex has degree≥2. The matching of a_i to c_(i,i,0) and b_i to c_(i,i,1) saturates A∪B, so Theorem 1 applies with no longer arms.

The old independent-set Hall/fractional-matching criterion fails because |C|=2n²+1>2n=|N(C)|. The old star-matching criterion (Theorem B of the cited earlier note) cannot place the star part in A or B, since its matching would then have to saturate C, which is impossible by cardinality. If its star part is C and partner A, every degree-two C vertex has a unique A-neighbor, so its edge to A is forbidden in that matching. The remaining ways to match A are A–B edges (maximum matching size two, since each meets a_0 or b_0) and at most one edge to c_*. At most three A vertices can be covered, fewer than n. Partner B fails symmetrically. Thus the new criterion strictly extends that earlier star/fractional resource in **every** proper coloring, not only in the displayed ordering. This does not claim that every other existing sufficient architecture fails on this family. The cores have unbounded treewidth: selecting one c per (i,j) gives a subdivision of K_(n,n), whose contraction contains a K_(n+1) minor (contract n−1 disjoint opposite-shore pairs, leaving two single vertices joined by an edge).

## 5. Formal and reproducible evidence

[Lean](../sims/MatchingStar62.lean), exact Git blob `aa0642559502e1990396bd82698749b137eed2f8`: Lean 4.36.0-rc2, only Std. Eighteen printed declarations kernel PASS, dependencies only propext and Quot.sound, no sorry or native_decide. In particular AB/AC/BC, common-edge cancellation, exact gcd criterion for unmatched B, degree-one criterion for all-background core, arbitrary long-arm local rule and internal/last edge are kernel-checked for arbitrary count parameters. The realization by an actual matching and red support, all-length iteration, weighted matching/Hall/general-factor algorithms and strict family are proved analytically, not claimed kernel-formalized.

[Diagnostic](../sims/matching_star62.py), exact blob `a3c1e9e8a752ed1e570e90c0d8d45f2b4d26e386`, Python 3 + NetworkX 3.6.1, seed 621208. PASS: 6,000 random support cases (4,124 initially feasible; failing direct arms exactly predicted and repaired by length-two extensions), 1,000 exact weighted-matching optima compared to all matchings under the unique-B promise, 13 strict-family instances n=4..16 (all six old-star assignments rejected), 679,400 literal edge comparisons over actual expanded graphs. Finite tests are diagnostics, not the proof.

The unrestricted one-arm and full decorated partial-2-tree robust bound remain open. No new original count; independent review and external priority of the structural companion are pending.
