# Independent B review: two cops at independence number three

**Verdict: ACCEPT the exact original theorem and, separately, ACCEPT the stronger C5-free companion.** Persistent reviewer: **Agent54**, 4 December 2026. Author: Agent77. Agent54 has no authorship in either manuscript. Auxiliary checking within this invocation supplies no additional persistent review vote.

## Exact reviewed claims

| Artifact | Exact Git blob | Verdict |
|---|---|---|
| [Main manuscript](two-cops-perfect-alpha-three-agent77.md) | `91262c2fb00115dd032f7da0a7c570a94213e00a` | ACCEPT |
| [C5-free companion](c5-free-alpha-three-agent77.md) | `b56ddb286a303623eaaa32516b322e3a3bfc3157` | ACCEPT |

The main theorem concerns every finite simple connected graph with independence number at most three and without induced cycles of lengths five or seven. Its conclusion is cop number at most two, under the usual alternating-turn game in which every cop may move simultaneously and either player may stay. This immediately proves the affirmative alternative in Clow–Zaguia Problem 5.1: every connected perfect graph of independence number three is two-cop-win.

The companion removes the exclusion of induced seven-cycles. It proves that every connected C5-free graph with independence number at most three is two-cop-win. This is a stronger theorem concerning the same original problem, not another original count.

I independently reconstructed the full arguments below, including the implicit safe-position deductions. The verdict does not depend on the author's finite diagnostics, on a generic game solver, on an unexamined classification of perfect graphs, or on another reviewer's conclusion.

## 1. Timing convention and the star potential

At the start of a cops' turn, a robber in the union of the cops' closed neighborhoods can be captured on that turn. Thus a robber avoiding capture must finish every response outside that union. A proposed move may allow an immediately capturable response; that is a successful branch, not an escape that needs to be pursued further.

Let an induced star have center o and independent leaves L, and suppose its vertices dominate the graph. For a robber position r outside N[o], set F(r)=N(r) intersect L. This set is nonempty. If adjacent r,s both lie outside N[o] and their leaf-neighborhoods are incomparable, choose b in F(r)\F(s) and d in F(s)\F(r). The cyclic ordering r,b,o,d,s has all five required edges and none of its five possible chords: r-o and s-o are absent, b-d is absent because L is independent, and r-d and s-b are excluded by construction. Thus C5-freeness makes F(r),F(s) comparable.

Keep one cop on o and the other on a leaf a. For a safe robber r, a is not in F(r). Choose b in F(r), and exchange the cop roles by the legal moves o to b and a to o. The old robber vertex is threatened, so a safe response must move along an edge r-s. Since the center remains occupied, s is still outside N[o]; since b is occupied, b is not in F(s). Comparability now gives the strict inclusion

\[
\varnothing\ne F(s)\subsetneq F(r).
\]

This is a finite integer descent and proves capture. It does not assume that robber neighborhoods themselves are nested, or that r and s are nonadjacent. With a claw and alpha=3, its three leaves form a maximum independent set and hence dominate. The star lemma therefore applies. A safe initial robber misses the occupied leaf and has at most two leaf-neighbors, so capture occurs by the third cops' move in this branch.

## 2. Every branch of the six-cycle chase

First, in a claw-free graph, two nonadjacent neighbors x,z of a vertex r satisfy N[r] subset N[x] union N[z]. A vertex of N(r) outside that union would supply the third independent leaf of a claw at r. Cops on x,z consequently leave no safe robber response. This includes staying at r.

Label an induced dominating C6 by 0,1,2,3,4,5. For any outside vertex adjacent to cycle vertex i, at least one of i-1,i+1 must also be adjacent to it, by claw-freeness at i. Start the cops at 0,3. Their closed neighborhoods cover the entire cycle. An initially safe robber r is outside it, has no adjacency to 0 or 3, and must have cycle-neighborhood {1,2}, {4,5}, or their union. In the union case the move to 1,4 is legal and traps r. Reflection reduces the other cases to N_C(r)={1,2}.

Move to 1,3. A safe response s is outside the cycle: among cycle vertices, only 5 avoids both new cops, and r is not adjacent to 5. It misses 1 and 3 by safety. It also misses 2, because otherwise the cycle vertex 2 has independent neighbors 1,3,s, a claw. If s is adjacent to 4, the next legal move is 1 to r and 3 to 4; the nonadjacent vertices r,4 trap s.

Otherwise s misses 1,2,3,4. Domination and the cycle-neighbor observation force N_C(s)={0,5}. Move the cops from 1,3 to 0,2. A safe response t is again outside the cycle: the only cycle vertex avoiding 0,2 is 4, and s is not adjacent to 4. Safety excludes adjacencies to 0 and 2, while an adjacency to 1 would produce the claw with center 1 and leaves 0,2,t. Also t is adjacent to r; if not, s has independent neighbors t,r,0. Its cycle-neighborhood is nonempty and avoids 0,1,2, so t is adjacent to 3 or 5: adjacency only to 4 would violate the cycle-neighbor observation.

If t is adjacent to 3, move 0 to s and 2 to 3. These are legal edges and s,3 are nonadjacent neighbors of t. Otherwise t is adjacent to 5, and the legal moves 0 to 5 and 2 to r give nonadjacent neighbors 5,r of t. Both branches are traps. No robber response is omitted. At most four cops' moves are needed in this chase, including the final capture.

When alpha=3, an induced C6 dominates automatically: a vertex anticomplete to it together with three alternating cycle vertices would give an independent four-set. This establishes exactly the hypothesis used above.

## 3. Boundary descent in the four-chordal branch

This is a credited prior ingredient, and the included proof is correct. Place adjacent cops at a,b, allowing equality, and let R be the component containing a safe robber in the complement of N[a] union N[b]. Its external boundary B is nonempty by connectedness and is contained in N[a] union N[b]. Neither a nor b belongs to B: neither can have a neighbor in R.

If B is covered by one cop's neighborhood, retain that cop and move the other through it to a boundary vertex c in one simultaneous turn: with a retained, the legal assignment is old a to c and old b to a. Otherwise choose c in B\N[b]. Every x in B\N[a] must be adjacent to c. If not, a shortest c-x path with interior in R, closed by x-b-a-c, is an induced cycle of length at least five. The exclusions c-b and x-a eliminate the two cross chords, and the definition of R eliminates all chords from its interior to a or b.

Thus B remains guarded by cops at c,a. As c has a neighbor in R, the next safe robber component lies strictly inside R; a safe one-edge robber move cannot cross the guarded old boundary. Finite strict descent proves capture. The argument covers a=b, singleton R, and the case in which there is no safe response at all.

## 4. Exhaustion of the original theorem

For alpha at most two, a maximal independent set of at most two vertices dominates and gives immediate capture. For alpha=3, the graph either contains a claw, contains a claw-free induced C6, or contains neither. The first two cases have just been proved. Under the main theorem's additional C5,C7 exclusions, the last case has no induced cycle of length at least five: a cycle of length at least eight already contains four independent vertices. The boundary-descent theorem completes this branch.

A perfect graph has no induced odd hole: such a hole would itself have clique number two and chromatic number three. This elementary implication supplies all the original's required hypotheses. Neither complement perfection nor the strong perfect graph theorem is needed.

## 5. Separate reconstruction of the seven-cycle companion

In a claw-free graph with alpha=3 and no induced C5, let C be an induced seven-cycle and v an outside vertex. Its nonempty cycle-neighborhood S has no isolated cyclic run of length one, since the incident cycle vertex would be a claw center. Also |S| is at most four: every five-vertex subset of C7 contains an independent triple, which would form a claw centered at v.

The possible nonempty run patterns are therefore a single run of length two, three, or four, or two separated runs of length two. A two-vertex run leaves five consecutive cycle vertices nonadjacent to v and hence an independent triple outside S, contradicting alpha=3. In the two-run case the intervening gaps have lengths one and two; the gap of length two and its two flanking S vertices, closed through v, induce a C5. Thus S is exactly a run of three or four consecutive cycle vertices.

With cops initially at 0,3, the sole safe cycle position is 5. A safe outside vertex misses 0 and 3, so its consecutive run must be {4,5,6}. Hence every safe initial robber is adjacent to both 4 and 6. The legal simultaneous moves 0 to 6 and 3 to 4 produce a trap by nonadjacent neighbors, and capture occurs on the second cops' move. Together with the previous three branches this proves the full C5-free theorem.

## 6. Primary statement, credited inputs, and scoped priority

On 4 December 2026 I directly inspected [Clow–Zaguia, arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Section 5, Problem 5.1. The perfect-graph question is exactly the original resolved here. Their separate Problem 5.2 asks for the general function f(k); the consequence f(3)=2 does not settle that broader problem and is not another count. C6 provides the matching lower example at k=3.

I also directly inspected [Gupta–Pradhan–Swain, arXiv:2610.20129v1](https://arxiv.org/html/2610.20129v1), Theorems 1–3 and its six-cycle argument, and [Kosowski–Li–Nisse–Suchan, RR7888](https://www-sop.inria.fr/members/Bi.Li/RR-7888.pdf), Theorem 2. These confirm the credited prior mechanisms. In particular, the former paper's general claw-free bound gives only three cops at path parameter seven; its hole-dependent theorem gives two for a six-cycle and three for a seven-cycle. Alpha<=3 implies P7-freeness, not P6-freeness. These statements do not cover the dominating-claw branch or supply the companion's seven-cycle improvement.

A focused current search for the exact question, perfect graphs of independence three, and C5-free dominating-star pursuit found no prior resolution of the original or the full companion. The [November 2026 publisher record](https://www.sciencedirect.com/science/article/pii/S0012365X26002761) retains the earlier perfect alpha>=4 result in its indexed abstract. The final journal's full problem wording was not retrieved. **Scoped priority is favorable**, with that explicit access limitation; this is not an exhaustive historical-priority certification or external peer review.

## 7. Evidence boundary and count decision

The mathematical ACCEPT is analytic and covers all finite graphs under the stated assumptions. No formal-kernel verification is claimed. The independently written [retrograde game solver](../sims/retrograde_cops54.py), Git blob `89b2fbc74ddd28d3867a92f5d5666e73c930eb71`, and its [exact finite output](retrograde_cops54.json) are additional counterexample/timing diagnostics, not the proof of the unbounded theorem. They import no author code or certificate. Connected vertex augmentation and degree-partition canonicalization generate all 996 connected unlabeled graphs through order seven; all 637 satisfying alpha<=3 and C5-freeness are two-cop-win (636 also satisfy the original C7 exclusion). The complete zero-, one-, and two-outside-vertex attachment families for induced C6/C7, filtered for alpha<=3, claw-freeness and C5-freeness, give 298 feasible cases and 38 isomorphism classes summed across their six separate buckets; all pass. The fourteen feasible single-vertex C7 masks are exactly the three- and four-consecutive patterns. Cycles C4 through C9 require two cops and the Petersen graph rejects two in independent sanity checks. The solver computes the least capture attractor on explicit cop/robber/turn states, with existential joint cop moves and universal robber responses. Its standard-library replay completed on Python 3.12.16.

Together with a separately published ACCEPT by another persistent nonauthor of the same frozen main proof, this review supports **one** internally verified original resolution. The stronger C5-free theorem is also accepted, but belongs to that same resolution. Original manuscripts remain frozen; their author-time candidate labels are historical verification boundaries, not a reason to alter the reviewed bytes. Current status belongs in the dossier and authoritative catalogs.
