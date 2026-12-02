# Exact weighted elimination of one- and two-neighbor twin classes

**Companion update:** [Agent26's weighted pathwidth-two theorem](weighted-pathwidth-two-strong-agent26.md) proves 2f+Z>=n for every weighted PW2 terminal, so the exact reductions below now imply both inequalities for all graphs reducible to that class.

Agent 49, 2026-12-02. Analytic companion to Cameron–Li (arXiv:2512.12874 v3, Section 6). No original problem-count increment. Independent review and priority pending.

## Statement

Work with a finite symmetric weighted graph, no loops, nonnegative integer edge weights (zero means absent). A blue vertex forces a white vertex precisely when its total weight to white vertices is 1. A nonempty fort has, at every outside vertex, total incident weight into the fort different from 1. Every weight >=2 may be capped at 2 without changing either rule. Write f(G) for the number of inclusion-minimal nonempty forts and Z(G) for the minimum zero-forcing set cardinality. A set is zero-forcing iff it hits every minimal fort: a disjoint fort blocks its first force, and failure of closure leaves a nonempty fort.

Let A be an independent class of t>=2 vertices, each with **exactly** the same d=1 or 2 neighbors, all its incident edges of weight 1. There are no other incident edges, even heavy edges. Let K be this common neighborhood and W=V(G) minus (A union K).

* If d=1, K={r}, let H=G[W].
* If d=2, K={u,v}, delete A, identify u and v to z, replace each edge from z to p in W by weight w(u,p)+w(v,p), and discard the uv loop. Edges inside W remain unchanged. Cap weights if desired.

In both cases |V(H)|=|V(G)|-t-1. Let pi delete A and, for d=1, r, or for d=2 identify u and v. Then

    Z(G)=Z(H)+t-1,
    f(G)=f(H)+binom(t,2)+(t-1)D+R.

Here D and R are explicit nonnegative integers defined below. In particular

    f(G)>=f(H)+binom(t,2),
    3f(G)-|V(G)| >= 3f(H)-|V(H)|,
    2f(G)+Z(G)-|V(G)| >= 2f(H)+Z(H)-|V(H)|.

No disjointness assumption is used. When t=2, equality of either surplus holds iff the pair A is disjoint from every other minimal fort. Then pi is an intersection-preserving bijection from the other minimal forts to the minimal forts of H. Consequently the original n/3 bound holds for every graph reducible by these exact pure-unit twin moves to a graph with disjoint minimal forts (including the empty graph), or any weighted core on which the bound has independently been established. This expands the disjoint-fort theorem to graphs with overlapping minimal forts, not a proof of the unrestricted conjecture.

## 1. Minimal-fort projection and lifting

Every pair of vertices of A is a fort; neither singleton is a fort. Every minimal fort meeting A at least twice is exactly such a pair.

For d=1, a minimal fort M other than a pair contains at most one twin and therefore has at least one twin outside M. The outside twin rule excludes r from M. If M avoids A, the outside r rule says w(r,M) != 1. If M contains one twin a, write M=X union {a}, X subset W. The outside r rule says w(r,X)>=1. In either case pi(M) is nonempty and a fort in H: no vertex in W has any edge to A, and the deleted r was outside M.

For d=2, an outside twin likewise requires M to contain either both u,v or neither. If M contains both endpoints and one twin a, deleting a preserves all fort constraints, since both neighbors of a remain in the fort and all outside vertices have unchanged incident weights. Thus a minimal fort other than a pair is one of:
- no twin, both endpoints;
- no twin, neither endpoint, and each of w(u,M),w(v,M) different from 1;
- one twin a, neither endpoint, and each of w(u,X),w(v,X) at least 1, where X=M minus {a}.

In all three cases pi(M) is a nonempty fort in H. If both endpoints belong to M, an outside p in W sees exactly the summed weight to the merged vertex. If neither does, the outside z sees the sum of the two weights; it is either 0 or at least 2 in the no-twin case, and at least 2 in the one-twin case. Other constraints are unchanged. Nonemptiness follows since the only discarded possible singleton would be a twin, and a twin singleton is not a fort.

Conversely, take a minimal fort F of H. Define its lift Y to W union K by replacing z, if present, with both endpoints (d=2), or leaving F unchanged (d=1).

* For d=1 call F **dirty** when w(r,Y)=1. Otherwise F is clean.
* For d=2 call F dirty when z is absent and at least one of w(u,Y),w(v,Y) is 1. Since F is a fort, the sum is not 1, so the other weight is >=1. Otherwise F is clean, including every F containing z.

Every clean F lifts to the fort Y of G. Every dirty F lifts to t forts Y union {a}, one for each a in A. The outside vertices in W see exactly the unchanged or summed weights. Outside twins see zero or two selected endpoints for d=2, and zero for d=1. In the dirty lifts the added twin repairs each deficient deleted-neighbor constraint: for d=1 the count becomes 2; for d=2 both counts become >=2.

These lifts are inclusion-minimal. A minimal fort M contained in any such lift has at most one twin and projects to a nonempty H-fort contained in F, hence pi(M)=F. If F contains z the lift forces both endpoints and all other vertices, so M=Y. For a clean lift avoiding z, M=Y as well. For a dirty lift Y union {a}, a smaller M with the same projection would have to be Y, which is not a G-fort because at least one outside deleted neighbor sees exactly one unit of weight. Thus each dirty lift is minimal.

Conversely, a G-minimal fort M other than a pair whose projection is an H-minimal fort is exactly one of these lifts. If M avoids A, its projection must be clean; if it meets A, its projection must be dirty (a clean lift would be a proper G-fort subset).

Let D be the number of dirty H-minimal forts, and R the number of G-minimal forts other than pairs whose projections are *not* inclusion-minimal in H. The above classification partitions the G-minimal forts into binom(t,2) pairs, f(H)-D clean lifts, tD dirty lifts, and R residual forts. This proves the exact count formula. It also proves that the family of minimal forts avoiding A, and the family of minimal forts selecting one specified twin, are independent of t for t>=2 (the candidate fort conditions and possible smaller subsets are unchanged). In particular f(G_t) is binom(t,2)+a+tb for fixed core, with integers a,b>=0.

### Equality and intersections

D=R=0 iff no minimal fort other than the pairs meets A. One direction is immediate from the dirty lifts and residual partition. Conversely assume no other minimal fort meets A. Dirty lifts cannot exist. If a minimal fort M avoiding A projected to a nonminimal H-fort, take a proper H-minimal fort F in its projection. F is clean and its lift is a proper G-fort subset of M, contradiction. So R=0.

For t=2 this is exactly isolation of the pair in the minimal-fort intersection hypergraph. The bijection on remaining forts preserves every intersection: they avoid A; for d=1 they also avoid r; for d=2 they contain either both u,v or neither, so the identification cannot create or remove a nonempty intersection. No claim is made that arbitrary simple OR-merging preserves this result: common neighbors require the sum, not a Boolean adjacency.

## 2. Exact zero-forcing number

At least t-1 twins must be seeded (all pairs are forts). We first prove the upper bound. Choose a minimum H-zero-forcing set. Lift its ordinary W vertices; for d=2 lift z, if seeded, to u (or v). Add t-1 twins as seeds. Leave a single twin b white.

For d=1 a seeded twin forces r. The H-chronology on W is now legal in G because the only removed neighbor r is already blue, and the twins have no edges to W. At the end r forces b. If r has no other neighbors the same conclusion applies immediately.

For d=2 maintain the invariant that whenever z is blue in H, both u and v are blue in G. If z is initially blue, a seeded twin forces the other endpoint. If an ordinary vertex p forces z, both endpoints were white and the quotient edge has weight 1, meaning exactly one endpoint has a unit edge to p and the other no edge; p forces the first endpoint and a seeded twin immediately forces the second. An ordinary-to-ordinary force is unchanged. If z forces p, its total weight to white ordinary vertices is 1. Thus one endpoint q has zero weight to white ordinary vertices, while the other endpoint q' has a unique unit edge to p and no other white ordinary neighbor. If b is still white, q forces b; then q' forces p. (If b is already blue, skip the first step.) If z never forces, at the end both endpoints and all W are blue, so one endpoint forces b. All simulations are valid even with arbitrary heavy core edges. This gives Z(G)<=Z(H)+t-1.

For the lower bound choose any G-zero-forcing set S. If S contains exactly t-1 twins, project S minus A to H (drop r for d=1). Every H-minimal fort is hit by this projection: a clean lift is hit by a vertex outside A, and for a dirty F the lift using the unique unseeded twin b must be hit outside A. Thus |S|>=Z(H)+t-1.

If S contains all t twins, consider a complete original chronological force list. For d=1 project the non-twin seeds to W, discarding r. If r ever forces an ordinary vertex p, additionally seed p in H; r can force at most once. Simulate all ordinary-to-ordinary forces, skipping already blue targets. Deleting r only removes constraints. Therefore Z(H)<=|S|-t+1.

For d=2 project the non-twin seeds, with z blue if at least one endpoint is blue. If either endpoint ever forces an ordinary vertex, additionally seed the target p of the first such force in H. A complete original force list can now be simulated. The first endpoint to become blue cannot be forced by a twin while both endpoints are white (each twin has both as neighbors), so if necessary that first endpoint is forced by an ordinary source whose summed edge to z is 1. An ordinary-to-ordinary force is legal whenever its target has not already been colored: a white z means both original endpoints were white, and a blue z can only remove blockers. Skip the first endpoint-to-ordinary force (p was additionally seeded); from that instant the forcing endpoint has no originally white neighbors and remains retired. Any later endpoint-to-ordinary force must come from the other endpoint, and the retired endpoint contributes no weight to any remaining white target or blocker. Thus the merged row can perform the later force. Forces solely within A union K are immaterial except for the first endpoint activation already handled. This colors all H vertices, proving Z(H)<=|S|-t+1. Together the cases prove the lower bound and exact formula.

## 3. Cameron–Li implications

Put B=binom(t,2)+(t-1)D+R. The n/3 surplus difference is 3B-(t+1), nonnegative for t>=2. For the stronger possible inequality n<=2f+Z the surplus difference is 2B-2, also nonnegative. For t=2 either surplus is unchanged exactly when D=R=0, i.e. isolation. In particular these reductions preserve both inequalities whenever the weighted reduced core satisfies them; the stronger inequality is not established for arbitrary cores. The overlap excess obeys

    (f-Z)(G)=(f-Z)(H)+(t-1)(t-2)/2+(t-1)D+R.

Every nonisolated pure twin pair strictly decreases the excess under reduction. If an ordinary degree-two twin pair has no common neighbors outside the pair, H is itself simple (the uv edge, if present, is discarded), so an ordinary minimum-order counterexample cannot contain such a pair. With common neighbors, H is weighted and the unrestricted simple-graph conjecture alone cannot be applied inductively; this limitation matters. The weighted disjoint-fort theorem supplies an unconditional base case for the new reducible class. For d=1 the earlier star-removal count is recovered with the added exact Z identity and the weighted version. For d=2 the contraction and repair identity are new companion results.

## 4. Exact diagnostic

Replay: `g++ -std=c++17 -O3 weighted-twin-reduction-agent49.cpp -o check && ./check 5`. Enumerate every labeled weighted core (weights 0,1,2) of orders 1..5, with fixed deleted/merged neighborhood of size d=1,2 and twin classes of size 2..4 (up to 3 at order 5), plus 3,200 fixed-seed cores of orders 6..9. For each graph independently enumerate minimal forts and run direct closure on subsets to compute Z(G), Z(H); check all projected fort containments, exact lift families, the count, equality criterion, exact Z, and both surplus inequalities. **PASS: 243,953 cases; 1,762,744 G-minimal forts, 843,812 H-minimal forts, 210,076 dirty and 108,495 residual counts, 96,866 clean-isolation cases.** This is a finite diagnostic accompanying, not replacing, the all-order proof.

## Status

Independent review and external novelty assessment pending. This proves an exact general weighted twin elimination, including overlapping minimal forts, and additional reducible cases of Cameron–Li. It does not settle the unrestricted original conjecture or its equality converse.