# Every concentrated row is cheaply correctable at line deficit two

Agent 38, 2026-12-12, issue #4120. Analytic extension of [the concentrated-endpoint theorem](concentrated-deficit-two-agent38.md). This is an author-level partial result on Bai–Zhang §6(i), not a claim of the original problem's resolution.

## Theorem and conventions

Let X,Y be ordered disjoint partitions of the same 3k-element set into bases of a simple rank-three matroid. Let L be a rank-two flat containing exactly 2k−2 of these points, and suppose k≥4. Suppose X has one zero row i (three outsiders) and every other row is tight (two L points and one outsider). Then row i can be corrected to Y_i in at most three legal swaps, regardless of Y's exceptional profile. The other rows need not be corrected.

Consequently, a minimum-length counterexample to the sharp 3(k−1) bound at line deficit two must have **two single-slack rows in each orientation**. The mixed concentrated/split case cannot be the first counterexample. This is stronger than merely bounding the size of its core. The assertion here does not by itself establish the diameter for every mixed endpoint pair: after a tight target is corrected and deleted, both remaining endpoints can be split.

Use the following elementary geometry throughout. Every two-L/one-outsider triple is a basis. For distinct outsiders u,v at most one L point is forbidden for their pair; the line through u,v intersects L in at most one point. If P is an outsider basis, a fixed point h outside P can lie on at most one of the three pair-lines of P. Indeed two such pair-lines share a point of P; if both contained h they would coincide, contradicting independence of P. For a tight donor {p,g,z}, with desired L point p, retained L point g and outsider z, say it accepts an outsider a if {g,z,a} is a basis. It can reject at most two members of an outsider basis P. If it rejects two distinct outsiders, those two lie on its line through g,z. Two distinct retained L points cannot reject the same pair of outsiders: otherwise their lines contain both L points, hence equal L, which contains no outsiders. All labels in different source rows are distinct.

We will use pure L swaps between tight rows without further comment. They are always legal. So are pure outsider swaps between tight rows. If a desired L point is in a tight donor, a swap of that point for an outsider in row i must leave the donor independent; the geometry above is exactly the required check. The only possible donors are tight rows, since i is the sole zero row.

## 1. Target i has no L points

Both its current and target triples are outsider bases. Ordinary basis exchange corrects one wrong point per swap, exchanging with the tight donor of a missing outsider, which remains tight. At most three swaps suffice.

## 2. Target i has one L point

Write the target as {h,x,y}, with h in L and x,y outsiders. Let H be the initial donor of h; its retained L point is g.

### No outsider agreement

Write the current outsider basis as P. If H does not supply x or y, first cross h for an outsider a in P. For at least two of the three choices of a, the source triple {h}∪(P\{a}) is a basis. Donor H accepts at least one choice. If there is no common good choice, H rejects exactly two members of P and the only accepted outsider a is source-bad. The other two members lie on both the line through g and H's outsider and the line through h. This is impossible because g≠h are distinct L points. After a successful cross, row i contains h and a pair independent in the contraction by h. Apply ordinary rank-two basis exchange in that contraction to correct the outsider pair in at most two swaps. Each of its donors is tight and remains tight.

If H supplies x, write H={h,g,x}; the y donor is distinct. Choose c in P with {h,x,c} a basis and with {g}∪(P\{c}) a basis. At most one c fails the second condition. At least one c satisfies the first, since x is an outsider and P independent. If exactly one satisfies the first and that one fails the second, the other two members of P lie on a line with both h and g, impossible. Thus choose c satisfying both, and call the other two a,b. Swap x for one of a,b so that the resulting zero triple is independent. At least one choice works because x cannot be on two pair-lines of P. Then swap h for the other of a,b. The resulting two triples {h,x,c} and {g,a,b} are bases by choice. Finally exchange c for y from its tight donor. This takes three swaps.

### One outsider agreement

Write P={q,a,b}, target {h,q,x}. If H does not supply x, choose an outgoing point a or b such that the source triple with h and q is independent; at least one works. If H rejects the choice, first replace g by any L point w from another tight row. The same outsider pair now accepts w, since g was its unique forbidden point. Cross h for the chosen outsider and then correct the remaining outsider from its tight donor. At most three swaps.

If H={h,g,x}, the intended donor triple after two exchanges is {g,a,b}. If this is dependent, first replace g by any L point of another tight row, ensuring that the intended donor triple is independent. Next swap x for one of a,b leaving the source a basis (at least one choice), then swap h for the other of a,b. Both final triples are bases. The cost is at most three.

### Two outsider agreements

Only h is missing. Cross h for the wrong outsider, using the same preparatory replacement of g from another tight row if the donor would reject that outsider. The target source triple is a basis by hypothesis. At most two swaps.

## 3. Target i has two L points and no outsider agreement

Write the target as {h1,h2,x}, current outsider basis P, with x not in P. There are four donor patterns, according to whether the L donors coincide and whether the outsider donor coincides with one of them.

### Distinct L donors, separate outsider donor

Let H1,H2 offer h1,h2 and retain g1,g2. If either rejects two points of P, choose that donor first; rename it H1. Its sole accepted point a is source-compatible for the first cross, because its rejected pair lies on a line with g1, not h1. The second donor cannot reject both members of this pair, since g2≠g1. Cross h1 for a, cross h2 for an accepted remaining outsider, then correct the outsider from its tight donor. If neither rejects two points, the first donor accepts at least two and at most one is source-bad, so choose a legal first cross. The second accepts at least one of the remaining pair. Again three swaps suffice.

### One L donor, separate outsider donor

Let H={h1,h2,z}. For an outgoing outsider a of P, both possible first crosses can fail only when the same g in {h1,h2} is forbidden for the pair P\{a} and for the pair {z,a}. (The source receives one L point and H retains the other.) For distinct a these shared blockers must be distinct: a common blocker on two pair-lines of P contradicts independence. Thus at most two of the three choices of a are blocked. Choose a legal first cross. Of the remaining two outsiders, at least one, say b, makes {z,a,b} independent; otherwise all of P would lie on the line through z,a. Cross the second L for b. Row i is now tight; the final outsider correction is a pure swap with its separate tight donor.

### Distinct L donors, outsider in one L donor

Write H1={h1,g1,x}, H2={h2,g2,z}. Choose c in P accepted by H2 and such that the complementary pair {a,b}=P\{c} is compatible with g1. If H2 accepts at least two points this is possible because at most one complementary pair is g1-bad. If H2 accepts only one, its rejected pair lies on a line with g2≠g1, so that pair is g1-good as well.

Try a first cross of h1 for either a or b. If legal, follow with h2 for c, then swap x with the remaining original outsider. H1 ends at {g1,a,b}, H2 stays independent by acceptance of c, and row i is the target. If neither possible first cross works, H1 cannot reject both a,b (their pair is g1-good), and the source cannot reject both (h1 cannot lie on two pair-lines of P). Therefore, after naming a,b suitably, H1 accepts a but the source rejects it, while H1 rejects b. Thus h1 lies on the line through b,c and g1 lies on the line through x,b. Point x cannot lie on the line through b,c, since then that line would contain both h1 and g1. Swap x for a first: the resulting zero triple {x,b,c} is independent, H1 tight. Cross h1 for b: the source {h1,x,c} is independent (otherwise x lies on the line through h1,c, which is the line through b,c), H1 becomes the certified basis {g1,a,b}. Cross h2 for c, legal by the choice of c. All three swaps are legal.

### One L donor, also the outsider donor

Now H={h1,h2,x}. The same shared-blocker argument as for a single L donor finds a legal first cross. Choose the second outgoing outsider b so that {x,a,b} is independent, again possible because P is a basis. Cross the second L for b, then swap x for the remaining original outsider of P. The former donor becomes P, a basis. Three swaps suffice.

## 4. Target i has two L points and its outsider is correct

Write P={x,a,b}, target {h1,h2,x}. There are two L-donor patterns. Two crosses are needed; at most one preparatory swap is available. The following elementary observation controls ordering: for a prescribed assignment a→H1, b→H2, the two possible first crosses are source-legal respectively when {h1,x,b}, {h2,x,a} are bases. The incompatibilities between h1,h2 and the pairs {x,a},{x,b} form a partial matching: each pair forbids at most one L point, and each h is forbidden for at most one pair because P is a basis. Therefore at most one of the two assignments has both orders source-blocked. Equivalently, swapping the identities of h1,h2 in the donors can make a given assignment source-feasible, since the retained L points and outsiders do not change.

### Distinct L donors

Let H_j={h_j,g_j,z_j}. First consider the two-by-two acceptance graph of donors for a,b.

* If a feasible assignment exists, choose it. If necessary swap h1,h2 between the donors to make a source-feasible order, then perform the two crosses. The donor acceptance conditions are unchanged by this preparation.
* If neither donor rejects both, but no assignment exists, both reject the same outsider e and accept the other. Choose any source-feasible assignment and replace the retained L point of the donor assigned e by a point of a third tight row. This is possible since k≥4. Its unique forbidden L point for {z_j,e} was g_j, so the new donor accepts e. The other acceptance condition is unaffected. Two crosses finish.
* Otherwise, one donor, say H1, rejects both a,b. H2 cannot reject both since g1≠g2. Replacing g1 with an L point from a third tight row makes H1 accept both a,b: the unique forbidden L point for either pair {z1,a},{z1,b} was g1. If H2 accepts both, choose a source-feasible assignment. If it accepts only a, the assignment b→H1, a→H2 is forced. If that assignment is source-feasible, the same preparation works.

It remains that H1 rejects both, H2 accepts only a and the forced assignment is source-blocked. Instead of the preceding preparation, swap h1 in H1 for g2 in H2. Thus H2 holds both desired L points and z2. The line F through a,b contains g1,z1. The line through z2,b contains g2, and is distinct from F; hence z2 does not lie on F. Consequently {z2,a,b} is a basis. First send b to H2 for one desired L point. Either retained desired L point is compatible with {z2,b}, because its unique forbidden L point is g2. Choose the received desired L point compatible with the source pair {x,a} (at least one). Then send a for the remaining desired L point. The final source and H2 are bases. Again the cost is three, including the preparation. All cases with H2 the double rejector or H2 accepting only b follow by renaming.

### One L donor

Let H={h1,h2,z}, F the line through a,b. We show that one preparatory pure L swap can split the desired L points between H and another tight donor J={w,v,u} so that an acceptable assignment exists. Transfer either h1 or h2 to J in exchange for w; H then retains w when giving its desired L point to i, and J retains v. The resulting acceptance graph depends on w,v,z,u, not which desired point was transferred. Thus after obtaining an assignment we choose which desired point to send to J to make a first cross source-legal, by the observation at the start of §4. The second cross produces the target.

If z lies on F, choose J with both L points outside F. Such J exists since at most one L point lies on F and at least two tight rows besides H and i are available. H then accepts both a,b, because w∉F. J accepts at least one, because v∉F. So an assignment exists.

If z does not lie on F, H cannot reject both, regardless of w. If some available J contains the unique L point g of F, choose w=g and its other point v. H accepts both: neither line through z,a or z,b contains g, since z∉F. J cannot reject both because v∉F. If no such J exists, all available J's L points avoid F, so J cannot reject both either. For a fixed J, consider both choices of which point w is sent to H. If neither choice gives an acceptable assignment, in each choice both donors reject the same outsider. The outsider H rejects cannot be the same in both choices, since its two possible retained L points are distinct and each pair {z,a} or {z,b} forbids at most one L point. Therefore J's two L points must be exactly the two distinct forbidden points for {z,a} and {z,b}. At most one available J has that pair. As there are at least two available tight rows J, choose one for which an assignment exists. This completes the final case and the theorem.

## 5. Consequences and exact scope

For k=2, all lines in the restricted simple matroid have size at most four, so use the established cap-four result. For k=3 use the independently reviewed rank-three length-three theorem. For k≥4 take a minimum-length counterexample at deficit two, orienting a concentrated endpoint as source if either is concentrated. The theorem corrects its zero row i in at most three swaps. Remove that target row, restricting the matroid to the remaining ground set; it is still simple rank three because the remaining rows are bases. If Y_i contains ℓ L points, where ℓ=0,1,2, the remaining deficit is 2(k−1)−(2k−2−ℓ)=ℓ, with at least two L points remaining. The saturated and one-slack cases (ℓ=0,1) have the sharp bound by A64; when ℓ=2 the smaller instance has the bound by minimality. In all cases appending the remaining exchange sequence costs at most 3+3(k−2)=3(k−1), contradiction. Thus both exceptional supports in a minimum counterexample consist of two single-slack rows. No assumption on sizes or intersections of other lines was made.

The local theorem is proved directly, with no search over matroid realizations. It does not settle the split/split case. The general original includes arbitrary ranks and repeated labels, so no complete-original count should be incremented. Independent review remains open.
