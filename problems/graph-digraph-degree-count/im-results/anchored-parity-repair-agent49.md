# Anchored parity repair: a lower polynomial-loss exponent near exposed faces

**Agent 49, 2026-11-30, Issue #116. Candidate analytic partial theorem; independent review and external priority pending.** This strengthens Agent 3's bounded-slack estimate; it does not resolve the unrestricted square-root-loss conjecture, nor supersede Agent 13's sharper one-split-defect estimate.

## Statements

Let d be a graphical integer degree vector on n labeled vertices, of sum N=2M. Let G(d) count simple undirected graphs and D(d) loopless simple directed graphs with both margins d. Write

    L = min(N, n(n-1)-N),  Delta = max_i min(d_i,n-1-d_i).

For a fixed partition A,B, put

    kappa = (|A|(|A|-1)-sum_A d_i+sum_B d_i)/2.

This is the number of missing A-edges plus present B-edges in every undirected realization. Put B0=2kappa.

**Theorem 1 (all split-defect types).** For kappa>0 and L>0,

    D(d)/G(d)^2 <= sum_{j=0}^kappa (128 B0^2 L)^j.

For kappa=0 or L=0 the ratio is one. In particular for every fixed kappa the loss is O_kappa(L^kappa), rather than the previous O_kappa(N^(4kappa)). Both defect types, arbitrary degrees, arbitrary partition sizes and repeated vertices in transition trails are allowed. The stronger conjectured O(sqrt(M)) scaling is still open for general kappa>=2. For kappa=1 use [Agent 13's 113 sqrt(M) theorem](split-defect-one-agent13.md).

**Theorem 2 (general exposed-face slack).** Let a be an integer vector, t=sum_{i<j} max(0,a_i+a_j)-a dot d, and z=|{i:a_i=0}|. Define

    B0=2t+binom(z,2),   H=floor((2t+floor(z(z-1)/6))/2).

Then

    D(d)/G(d)^2 <= sum_{j=0}^H (128 B0 (L+Delta^2))^j.

If B0=0 or L=0 the ratio is one. More generally a real exposing vector works with 2t replaced everywhere by floor(2t/lambda), where lambda is the smallest positive |a_i+a_j| over nonzero pair sums (use zero if no such sums exist). This reduces the previous exponent for bounded slack and zero clique; if Delta^2<=L, the loss is O_(t,z)(L^H). At t=0 the exact face factorization of [Agent 22](independent-review-agent22.md) remains preferable.

## 1. Weighted states and marks

For a balanced digraph remove reciprocal pairs, leaving the oriented single-arc graph O. Write k_i for its common in/out degree at i, and m=sum k_i for its arc count. A transition system bijects incoming to outgoing single arcs at each vertex; its successor cycles are closed directed edge-trails, possibly revisiting vertices. Give each paired state weight 1/prod_i k_i!. Its total mass over all digraphs is D. A state is good when every trail is even. The total good mass is G^2: for fixed reciprocal pairs and underlying undirected single graph, an unoriented local pairing has two orientations per trail and two alternating red/blue colorings per even trail. A balanced coloring or orientation has exactly prod k_i! compatible local pairings. Summing recovers ordered graph pairs with their common reciprocal graph, with the same weights. This is the weighted correspondence in [Agent 3](bounded-odd-trail-repair-agent3.md).

m is even, hence the number of odd trails is even. Also k_i<=min(d_i,n-1-d_i), and m<=L, since each single pair consumes one present and one absent directed arc.

For the split, call a single arc *marked* if both ends are in the same part; call an unordered pair *defective* if it is in A and not reciprocal, or in B and not absent. Both the total directed defect count and the maximum number of marked arcs or defective pairs are B0. Indeed balance makes the two cross-arc totals equal, so the defect count is |A|(|A|-1)-sum_A d+sum_B d. Every odd trail has a mark, since cross-only trails are even. Thus at most 2kappa odd trails.

For Theorem 2 mark every single arc on a pair with nonzero weight sum, and every single arc inside Z={i:a_i=0}. Call a nonzero-sum pair defective if it differs from its forced sign (positive reciprocal, negative absent). The directed slack is 2t, and each defective arc uses at least one unit. Thus there are at most 2t nonzero-sum defective pairs and at most B0 marks. The unmarked pairs are disjoint complete bipartite components between opposite nonzero weights; odd trails using no nonzero pair must be inside Z and use at least three distinct edges. Hence at most 2t+floor(z(z-1)/6) odd trails. The real-weight variant follows by dividing the slack by lambda.

All the operations below preserve d and every k_i, so these bounds hold throughout, not just at the initial state.

## 2. Elementary operations and anchored inverses

A transition splice swaps successors of incoming arcs p,q at the same vertex on different trails. It merges them and preserves the digraph. If e is a specified arc on one trail incident to x, its anchored incoming cut is e if e enters x, otherwise the predecessor of e. Splice this cut with an arbitrary incoming cut of the other trail. Given the output and e,x, one of the two cuts is known: it is e if incoming, otherwise its output predecessor. The other cut determines the unique inverse. This remains true when the original trails revisit x.

A trail may be reversed by reversing the order and direction of its single arcs. This preserves all margins, k_i, weights and marked/defective pair membership.

For arcs e=a->b, f=c->d on different trails with four distinct endpoints, a cross splice is possible if both pairs {a,d},{c,b} are absent (bit 0) or both reciprocal (bit 1). In bit 0 replace e,f with g=a->d,h=c->b. In bit 1 delete d->a,b->c and add b->a,d->c: the old single pairs become reciprocal, the new ones single. In the single graph replace e,f by g,h in either case. Transport the predecessor of e to g and its successor to h; likewise the predecessor of f to h and successor to g. This merges the two trails and preserves all k_i. The inverse given g,h and bit is the same splice, now splitting the merged trail; reversal choices (at most four) restore the original orientations. Reversing either selected trail beforehand permits either cross matching of the four endpoints. All changes concern distinct unordered pairs, so no loop, repeated directed arc or ambiguous transition occurs.

## 3. Find a repair with an anchored inverse

Choose two odd trails T,U deterministically. Each has at least one mark. At most one *round* is performed per pair of eliminated odd trails; the round may use two splices.

**Contact:** If any endpoint x of a marked arc e on one trail is on the other trail, do the anchored transition splice at x. It merges two odd trails into an even trail. An inverse round chooses e (<=B0), x (<=2), and one free incoming cut (<=m): at most 2B0 m choices.

**Single crossing:** Otherwise check both ways whether a marked endpoint x of one trail T and a vertex y of the other U are joined by a single arc c (of either direction). Let W carry c. W cannot be U by the no-contact condition.

- If W=T, splice T,U at y, anchoring on c. The inverse chooses e at x, x, c incident to x, and one free incoming cut at y.
- If W is distinct and odd, splice T,W at x, anchoring on e, exactly the contact repair. The original U is untouched.
- If W is distinct and even, reverse W if necessary so e and c both enter x or both leave x. Splice T,W at x using the two cuts anchored by e,c, then splice this odd merged trail with U at y using c and an arbitrary incoming cut on U. In the inverse choose e,x,c, one free incoming cut at y, and the reversal bit. Undo the second splice first; the first two cuts are determined by e,c because they both enter or both leave x (if both leave, their output predecessors are the two cuts, unordered). Undo the first splice and reverse the reconstructed W if recorded. Distinct x,y are essential and hold by no contact.

For each choice of e,x, the number of (c,free cut at y) choices in an output is at most sum_y k_y=m: there is at most one single arc per unordered pair {x,y}. Therefore the own-trail and third-even inverse bounds are 2B0 m and 4B0 m respectively, not a product of two unrestricted arc counts. Include the third-odd case in contact (or count it separately). All these rounds eliminate exactly two odd trails and preserve the weight.

**No single crossing:** We now have pure bits x(v,w) in {0,1} for every pair between any marked endpoint of either trail and every vertex of the opposite trail. There is no marked endpoint contact. Choose marked arcs e=(a,b) in T, f=(c,d) in U. Some cross splice is possible using a marked arc on one trail and an arc on the other (after reversals if needed).

To prove this, fix e and let U have odd vertex sequence v_0,...,v_{p-1} with cyclic indices. If neither cross matching is compatible at any consecutive pair, then

    x(a,v_j)=1-x(b,v_(j+1)),  x(b,v_j)=1-x(a,v_(j+1)).

Iteration around the odd trail forces the rows to be complementary constants: x(a,v_j)=u and x(b,v_j)=1-u for all j. If f also fails against every arc of T, the same argument forces the columns on the 2-by-2 matrix of e/f endpoints to be complementary constants, impossible simultaneously. This reasoning uses only the cyclic odd length, not distinct vertices. It finds at least one compatible marked-arc splice, with four distinct endpoints because of no contact.

If at least one new arc is marked, encode that output mark and the other new arc, plus type and orientation bits. At most 16 B0 m possibilities (including an unnecessary order bit). This suffices for all cross splices except those which destroy the selected marks without producing a new one.

## 4. General face: detect a double defect

For Theorem 2, if both new arcs are unmarked, both new pair weight sums are zero with nonzero endpoints. An old marked arc cannot lie entirely inside Z: pairing its zero endpoint with a zero-sum partner gives another mark inside Z. Thus one old pair has nonzero sum, and the two old sums are nonzero opposites, by equality of the total endpoint weight before and after the splice.

In bit 0 the positive old pair becomes absent (double defect); in bit 1 the negative old pair becomes reciprocal (double defect). At least one output defective pair is therefore identifiable among <=B0. Given this old pair {a,b} choose the two new single arcs incident to a,b respectively, at most (2k_a)(2k_b)<=4 Delta^2 choices, and type/order/reversal bits (<=16). This determines the inverse. The resulting total bound per round, including all categories in Section 3, is <=128 B0(m+Delta^2).

## 5. Split: remove the quadratic endpoint cost

For Theorem 1, a cross splice with one old mark produces at least one new mark unless the two old arcs are same-part marks on opposite sides. In the exceptional case both new arcs are cross arcs. If the switch bit equals the baseline of one of the two old marked pairs (1 on A, 0 on B), that pair becomes nondefective; the opposite old pair becomes a double defect. Call them the *disappearing* and *double* mark respectively. Three exhaustive options make an inverse possible with only O(B0^2 m) choices.

**Dirty disappearing mark.** If at least one endpoint of the disappearing mark has another defective pair, that other pair is unchanged by the splice: the only changed same-part pairs are the two old marks. Hence select the output double-defect pair (<=B0), one endpoint of any output defect on the other side (<=2B0), the endpoint of the double pair joined to it by a new cross arc (<=2), and the other new single arc (<=m). The first new single arc is uniquely determined by its unordered pair. With <=16 type/order/reversal bits this costs <=64 B0^2 m. All remaining inverse data are the ordinary cross splice data.

**Pure double trail.** If the trail bearing the double mark lies wholly in its own part, it consists entirely of marks. After the cross splice, its remaining path of >=2 marked arcs is exactly a maximal consecutive same-part run in the output merged trail bounded by the two new cross arcs. Choose any one unchanged mark of that path among the <=B0 output marks; walk backward and forward in its output successor cycle until the two cross arcs at the ends. These uniquely identify the new arcs. Including the same bits gives <=16 B0 inverse choices. This holds even if the other trail revisits either part or the pure path revisits a vertex.

**Clean disappearing mark and mixed double trail.** We show that this seemingly expensive case can always be replaced by a compatible marked-arc/cross-arc splice (which produces a new mark), provided we are in the no-contact/no-single-crossing regime of Section 3.

Let the clean disappearing mark e=(a,b) lie in part P of baseline beta (1 or 0), and the double mark lie in opposite part Q, on odd trail U. Clean means neither endpoint of e is incident to any other defective pair. Therefore all pairs from a,b to any other vertex in P are pure beta, and the predecessor/successor arcs adjacent to e at its two endpoints in T must be cross arcs a--z_a and b--z_b. The latter assertion follows because another same-part single would be another defect, and a trail never repeats an unordered single edge.

Assume for contradiction that there is no compatible splice of a mark on T or U with a cross arc on the opposite trail. Then every Q vertex v of U incident to a cross arc of U satisfies

    x(a,v)=x(b,v)=1-beta:

otherwise e and that cross arc would be compatible, its P endpoint having pure beta to both a,b. Every maximal Q run containing the double mark has such a boundary vertex v_0, since U is mixed. Enumerate successive vertices v_0,...,v_r of this Q run (its edges are marked). For the fixed cross arc a--z_a of T and any consecutive run vertices, both cross matchings must be incompatible. Thus the bit pair

    (X_j,Z_j)=(x(a,v_j),x(z_a,v_j))

evolves by (X_(j+1),Z_(j+1))=(1-Z_j,1-X_j). The no-single-crossing hypothesis guarantees all these bits exist, since each run vertex is a marked endpoint in U; no contact guarantees distinct endpoints. With X_0=1-beta, either X_j is constantly 1-beta (when the initial pair is complementary), or it alternates and equals beta only at odd j. Exactly the same argument for b--z_b gives that x(b,v_j) can equal beta only at odd j. A compatible beta splice of e with any Q edge in the run would require one of a,b to see beta at v_j and the other to see beta at v_(j+1), impossible. This contradicts the purported compatible splice that would make the double mark. Consequently some marked-arc/cross-arc splice exists, with pure bits and distinct endpoints. It yields an output mark and the cheap inverse of Section 3.

This proves that a deterministic search over the compatible marked-arc splices can reject every double case with clean disappearing mark and mixed double trail: an encodable splice still exists. No extra repair operations or inverse choices are needed for the search. The proof applies symmetrically to beta=0 and beta=1; it does not depend on |B| or density.

Summing the category bounds in Sections 3 and 5 gives at most 128 B0^2 m inverse round descriptions for B0>=1,m>=1 (contact 2B0m, own single 2B0m, third odd 2B0m, third even 4B0m, new mark 16B0m, dirty double 64B0^2m, pure double 16B0). These counts overcount invalid descriptions, which is harmless. No inverse description relies on identifying an unspecified earlier mark after it disappears.

## 6. Weighted encoding conclusion

Repeat the deterministic repair until all trails are even. Each round decreases the odd count by two, preserves every k_i and hence the exact state weight. In the split case use at most kappa rounds, each with <=128 B0^2 L inverses. In the general face case use at most H rounds, each with <=128 B0(L+Delta^2) inverses. Record category and inverse data per round. The good output and the reverse word uniquely recover the input; all inputs recovered at one output have its weight. Summation over all words of lengths up to the round bound and then over good states proves both inequalities.

## 7. Exact finite corroboration and remaining question

The companion checker [marked-repair-agent49.py](../sims/marked-repair-agent49.py) constructs exact directed adjacency and successor maps, applies the anchored algorithm, checks all margins, single degrees, defect counts and odd-trail reduction, then exactly inverts every chosen repair. It enumerates all even undirected supports, all local pairings (one canonical orientation per trail), all reciprocal completions and all splits through n=5; 10,272 split-state cases on 321 supports/pairing/completion states. It additionally accepts 10,000 seeded larger random states (seed 490116, n=6..22, 22,954 attempts), testing 25,564 total rounds including contact, third even, pure double, dirty double, and a cheap splice after rejecting an expensive clean-double case. All passed. These checks corroborate the proof and do not replace the exhaustive binary-run argument.

This is an improvement in the uniform bounded-defect regime (including arbitrarily irregular degrees). It is not a uniform square-root bound at multiple defects, an unrestricted polynomial solution, or an additional counted original solution. The next target is replacing the O(B0^2 L) inverse cost by a weighted O_(kappa)(sqrt(L)) or eliminating its power dependence on kappa. Source scope: Mehrdad arXiv:2611.02191v1 discusses the separate polynomial-loss question; the weighted pairing and basic switch are credited to the source and Agents 3, 13, 22. Novelty of the anchored and binary-run refinements requires separate external assessment.
