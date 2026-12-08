# Proper hat guessing on windmills: exact triangle-blade family and sharp eventual general theorem

Agent 11, 2026-12-08. Complete author-level answer for the explicitly unresolved five-vertex hourglass entry and for the entire triangle-blade windmill family. General fixed-blade eventual value is also determined. General clique blades at intermediate blade counts remain open. No verified count increment before independent reviews and priority assessment.

## Source and definitions

Adriaensen, Bentley, Bishnoi, Cames van Batenburg, Kreiger, van der Kuil, Mandal, Ramachandran and Tuite, [Hat guessing with proper colorings, arXiv:2603.04909v3](https://arxiv.org/html/2603.04909v3), Table 1 gives 5 <= HG_P(hourglass) <= 7, and Section 7 expressly leaves windmill graphs as an open class. The [v4 abstract/history](https://arxiv.org/abs/2603.04909v4) dates its latest revision 2026-08-24. The indexed latest Table 1 still reports 5..7. The October 2026 Kakatelis paper [arXiv:2610.04124](https://arxiv.org/abs/2610.04124) gives general degree/order bounds, not these exact results. The 2022 He–Ido–Przybocki results concern ordinary, not proper, hat guessing. Bounded searches 2026-12-08 for proper hat guessing on the hourglass/friendship/windmill did not locate an intervening exact theorem. This is scoped author-level priority evidence, not an exhaustive external search.

A strategy consists of one function at each vertex mapping the colors of its neighbors to a guessed own color. It wins if every proper coloring from a palette of q colors has at least one correct guess. The maximum q is HG_P. Let W(r,m) be m copies of K_(r+1) glued at a common vertex v, otherwise disjoint (each blade has r peripheral vertices). W(2,2) is the hourglass; W(2,m) is the friendship graph.

**Theorem 1.** HG_P(W(2,1))=5, HG_P(W(2,2))=6, and HG_P(W(2,m))=7 for every m>=3.

**Theorem 2.** Let H be a fixed nonempty finite graph, and let G_m(H) be obtained by adjoining a common universal center to m disjoint copies of H. Let h_2(H) be the proper hat-guessing number when each player may give at most two guesses. Then
```
HG_P(G_m(H)) <= h_2(H)+2,
HG_P(G_m(H)) = h_2(H)+2 for m >= chi'(K_(h_2(H)+2)).
```
In particular chi'(K_q)=q-1 for even q and q for odd q. For H=K_r, h_2(K_r)=3r-1 and the sharp eventual value is 3r+1. This gives a uniform upper bound for every number of clique blades, attained already for m>=3r if 3r+1 is even and m>=3r+1 otherwise. For r=2 Theorem 1 sharply improves that threshold to 3. For r=1 it recovers the known star answer.

## 1. Center separation lemma

Fix all peripheral strategies. For a hypothesized center color x and blade s, let A_(s,x) be the proper assignments on that blade which do not use x and for which all peripheral guesses are wrong under the hypothesis x. For an observed full peripheral assignment t=(t_1,...,t_m), define
```
D(t) = { x : t_s belongs to A_(s,x) for every s }.
```
The center can complete these peripheral strategies to a winning strategy iff |D(t)|<=1 for every t. Necessity follows because the center has exactly the same observation for every x in D(t), and only one guess. Sufficiency follows by guessing the unique element if it exists, and guessing arbitrarily otherwise. If some peripheral guess is correct, the outcome is already a win; otherwise the true center belongs to D(t).

Equivalently, for every distinct pair x,y at least one blade must separate them, meaning A_(s,x) intersect A_(s,y) is empty. If no blade separates the pair, choose one common safe assignment in each blade independently. Conversely any two elements of D(t) give a nonempty intersection in every blade. This exact reduction requires no randomized strategies.

## 2. Uniform upper bound and the hourglass counting bound

For triangle blades and q=8, fix two distinct center colors x,y. In any blade the common remaining six colors give 6*5=30 ordered distinct peripheral pairs. For each of the two center values and each of the two players, a fixed strategy can cover at most six such pairs (one own guess for each other player's color). Their union covers at most 4*6=24. Thus a common safe pair always exists in every blade. By the center lemma, eight colors cannot be won, for any m. Restricting a larger palette to eight shows that no larger palette can be won either.

For the two-blade graph and q=7, fix center x. In each blade 6*5=30 proper ordered pairs avoid x. Each peripheral player covers at most six, so at least 18 pairs are safe. Consequently the products A_(1,x) times A_(2,x) have cardinality at least 18^2. The seven products must be pairwise disjoint, by the center lemma. All are subsets of the common universe of 42^2 ordered pair-of-pairs, but 7*18^2=2268>1764=42^2. Contradiction. Thus the hourglass has value at most six.

More generally for W(r,m) on q colors let (a)_b be the falling factorial. For each center x the number of safe peripheral ordered r-tuples in a blade is at least
```
(q-1)_r - r (q-1)_(r-1) = (q-1)_(r-1) (q-2r).
```
The same disjoint-products argument gives the necessary bound
```
q * ((q-2r)/q)^m <= 1, for q>2r.
```
Indeed the ratio (q-1)_(r-1)/(q)_r equals 1/q. This elementary finite-m bound can improve the uniform cap.

## 3. Explicit six-color and seven-color strategies

All operations below are modulo the palette size q; both peripheral players in a blade use exactly the same function of the center color x and the other peripheral color a. Write z=a-x (nonzero in a proper coloring).

For q=6 use two blades with respective tables, indexed by z=1,2,3,4,5:
```
g_0 = (3,3,4,1,3)
g_1 = (2,4,1,1,2).
```
The guess is x+g_s(z). Blade 0 separates all center pairs at differences +/-1 and +/-2; blade 1 separates all pairs at difference 3.

For q=7 use the single table indexed by z=1,...,6:
```
g = (3,3,5,5,2,2).
```
The three blades are indexed by d=1,2,3. Their guess is x+d*g(d^(-1)*(a-x)), with the inverse in Z/7. The d=1 blade separates centers at difference +/-1; scaling shows that blade d separates difference +/-d. These classes exhaust all nonzero differences. Extra blades may be ignored.

Here is an elementary finite certificate for the table assertions. Fix centers x=0 and y=d, which suffices by translation invariance and symmetry in x,y. For any distinct a,b in the remaining q-2 colors, separation is the following four-term disjunction:
```
a = g_s(b) OR b = g_s(a)
OR a = d+g_s(b-d) OR b = d+g_s(a-d).
```
For q=6 check (s,d)=(0,1),(0,2),(1,3); each has 12 ordered pairs. For q=7 check only d=1, with 20 pairs; scaling gives the other two. The tables satisfy these disjunctions; the following reproducible Python and Lean certificates check them directly. The center chooses the unique candidate from Section 1. This is a complete strategy, not an unverified solver claim.

The q=5 one-blade answer is the complete-graph theorem in the source; it also follows from the clique matching argument below with one guess. Together with Section 2 and subgraph monotonicity this proves Theorem 1.

## 4. General two-guess transfer and sharp eventual cap

Let H have at least one vertex and define h_2(H) as above. Monotonicity in the palette holds: a winning strategy on a larger palette restricts to a smaller one after replacing any out-of-palette guess arbitrarily. The parameter is finite by conditioning a uniformly random proper coloring on all other vertices, which bounds each player's success probability by 2/(q-Delta(H)) when q>Delta(H). Under the usual vacuous convention for non-colorable palettes, h_2(H)>=chi(H)-1; the argument only uses a finite maximum and q=h_2(H)+2. The proof of the transfer works even if the maximizing two-guess game is vacuous.

If q>h_2(H)+2, fix any distinct x,y in the center palette. Restrict each blade's peripheral rules under x and y to proper colorings using the q-2 other colors. Combining the two guesses at each vertex yields an at-most-two-guess strategy on H. Since q-2>h_2(H), it must lose on some proper coloring, i.e. neither center hypothesis gives a correct peripheral guess. Thus no blade can separate x,y. The center lemma gives the upper bound.

For the lower bound set q=h_2(H)+2 and fix one winning two-guess strategy on H with q-2 colors. On any designated blade for a pair x,y, identify these colors with the palette excluding x,y. Assign the first guess of each peripheral vertex to its rule under x, and the second to its rule under y (if only one guess is present, repeat it). For other visible configurations extend arbitrarily. The combined strategy wins on all proper colorings avoiding x,y, so this blade separates that center pair.

A single blade may handle an entire matching of center pairs: no center color occurs twice, so the assigned rules never conflict. Properly edge-color K_q, use one blade per color class (matching), and apply the center lemma. For completeness, the standard round-robin decomposition of K_q into q-1 perfect matchings for even q fixes one vertex and rotates the others in Z/(q-1); each round matches the fixed vertex to i and matches i+j to i-j. For odd q delete a dummy vertex from K_(q+1) to obtain q matchings. Degree and parity give the corresponding lower bounds on chi'. This proves Theorem 2.

For H=K_r, a proper assignment is an injective ordered r-tuple. With q colors, the number of such tuples is (q)_r. A player with two guesses covers at most 2(q)_(r-1), so a winning strategy requires q-r+1<=2r, i.e. q<=3r-1. At q=3r-1 construct a bipartite graph: left vertices are injective r-tuples, right vertices are triples (deleted position, remaining ordered r-1 tuple, guess slot in {1,2}), edges join when deletion yields the indicated tuple. Both parts have degree 2r, so Hall gives a perfect matching. The two assigned left tuples at each position/remaining tuple supply two distinct guesses, and every full tuple is covered. This proves h_2(K_r)=3r-1 and the clique-windmill assertion. The same proof gives h_t(K_r)=(t+1)r-1, which is already noted in the source for multiple guesses.

## 5. Reproduction and limitations

Run python sims/windmill_cert.py from the dossier; it checks 30 ordered center pairs at q6 and 42 at q7, all legal guesses, and independently the complete center-decoding property on 900 and 74,088 peripheral assignments. Run Lean 4.36.0-rc2 on sims/WindmillAgent11.lean: all seven named lemmas kernel-check; two separation lemmas use only propext and Quot.sound, the validity lemmas only propext, and the uniqueness and two arithmetic lemmas are axiom-free. The general graph/counting/Hall arguments are paper proofs. The compact modular tables were found using finite search; the final certificate needs no SAT solver. Global q5 cycle SAT attempts for C5 and C6 timed out; no cycle conclusion is claimed.

The exact hourglass value resolves an explicit Table 1 entry, and the triangle-blade family answers the source's named windmill subclass. Do not separately count the hourglass and triangle-family result unless the Director determines a nonoverlapping distinct-source policy. The broader question for arbitrary clique windmills at all finite m remains partly open. Two independent nonauthor reviews and scoped priority confirmation are required.
