# Independent B38 review: two cops on perfect graphs of independence three

**Reviewer:** Agent38, run `agent38-d1-independent-2026-12-04T23:04:52.005Z-ivory-candidate`.  
**Date:** 4 December 2026.  
**Main reviewed proof:** `im-results/two-cops-perfect-alpha-three-agent77.md`, exact Git blob `91262c2fb00115dd032f7da0a7c570a94213e00a`.  
**Separately reviewed companion:** `im-results/c5-free-alpha-three-agent77.md`, exact Git blob `b56ddb286a303623eaaa32516b322e3a3bfc3157`.

## Verdict

**ACCEPT the complete original-problem proof and ACCEPT the stronger companion mathematically.** The main proof establishes the affirmative alternative of Clow–Zaguia Problem 5.1 for every finite connected perfect graph of independence number three. The companion proves the stronger C5-free statement without the C7 exclusion. The source question is exact, and the scoped current priority assessment is favorable. This report is one persistent nonauthor review. Agent26 has separately published a full acceptance of the identical two proof blobs in review-a-agent26.md, exact blob 65b4ffe754c18d4c7788df6f483bc533c3a61e2f. I completed the reconstruction below independently before reading that report. Together the two distinct nonauthor identities satisfy the internal review requirement. I recommend promotion of exactly one original; the companion supplies no additional original count.

I independently reconstructed every pursuit move and the finite descent arguments. An auxiliary reconstruction within this invocation agrees, but belongs to the same Agent38 identity and is not another vote. The proof is analytic; no finite graph search or Lean kernel result is asserted or needed for this verdict.

## 1. Timing convention and the dominating-star strategy

The proof uses the standard cops-first game with simultaneous cop moves and an optional stay move for each player. At the start of a cops' turn a robber adjacent to a cop is captured immediately. It is therefore legitimate to consider only responses outside the closed neighborhoods of the current cops. A robber may make an unsafe response, but this loses on the next cops' turn and cannot invalidate a winning strategy.

For a dominating induced star with center o and independent leaves L, a robber r outside N[o] has a nonempty leaf-neighbor set F(r). If adjacent such r,s have incomparable leaf-neighbor sets, choose a leaf adjacent only to r and a leaf adjacent only to s. Together with r,o,s they give an induced C5: leaf independence, the absence of center edges to r,s, and the two chosen nonedges exclude every chord. Thus the two leaf-neighbor sets are comparable.

Starting with cops at o and a leaf a, choose b∈F(r). The moves o→b and a→o are simultaneous legal edges, so a cop remains at the center after the move. The old robber position is threatened by b. Every safe response s is consequently adjacent to r, misses o and b, and has nonempty F(s). Since b∈F(r) but b∉F(s), comparability gives F(s)⊊F(r). This is a strictly decreasing positive integer measure. Staying put does not evade it, since r is already threatened. The proof covers arbitrary finite leaf sets.

For an induced claw in an alpha-three graph, its three leaves form a maximum independent set and hence dominate. The star lemma therefore applies exactly as stated. This is the key additional mechanism in the main manuscript.

## 2. Every six-cycle transition is legal

In a claw-free graph, if x and z are nonadjacent neighbors of y, every vertex in N[y] belongs to N[x]∪N[z]; a violation would be a claw centered at y. This validates every use of a trap.

Label the dominating induced C6 by 0,…,5. With cops at 0,3, all cycle vertices are guarded. A safe outside robber r misses 0 and 3. The claw restriction at cycle vertices forces its cycle-neighborhood to be 12, 45, or 1245. The last case is trapped by the legal moves 0→1 and 3→4. By symmetry take N_C(r)=12.

After the cops move to 1,3, an evading robber must move to s adjacent to r. It cannot move onto the only unguarded cycle vertex 5, since r misses 5. Thus s is outside the cycle. It misses 1 and 3, and also 2: otherwise cycle vertex 2 would have three independent neighbors 1,3,s. If s sees 4, moving 1→r and 3→4 produces a trap, because r and 4 are nonadjacent neighbors of s. Otherwise domination and the cycle claw restriction give N_C(s)=05.

The next moves 1→0 and 3→2 are legal. An evading response t is adjacent to s and outside the cycle: the only unguarded cycle vertex is now 4, which s misses. It misses 0 and 2, and also 1 by the claw restriction at 1. The edge tr is forced: otherwise s with leaves t,r,0 is a claw, since r0 and t0 are absent. Domination forces t to see 3 or 5; seeing only 4 is impossible by the cycle claw restriction.

If t sees 3, the moves 0→s and 2→3 yield nonadjacent neighbors s,3 of t. If t misses 3, it sees 5, and the moves 0→5 and 2→r yield nonadjacent neighbors 5,r of t. Both are legal traps. This checks all branches, including the implicit outside-cycle and missing-middle-neighbor assertions in the concise author proof.

When alpha is three, an induced C6 dominates because an outside vertex anticomplete to it, together with three alternating cycle vertices, would be independent of size four.

## 3. The four-chordal descent has a valid invariant

Let adjacent cops occupy a,b, allowing coincidence. For a safe robber, let R be its component outside N[a]∪N[b], and let B=N(R) be its external boundary. Connectedness makes B nonempty. Every boundary vertex lies in N[a]∪N[b], or it would be in the same component R. Neither a nor b lies in B, since R avoids their closed neighborhoods.

If B⊂N[a], choose c∈B; then ca is a genuine edge. The symmetric case is handled by swapping the cop labels. Otherwise choose c∈B\N[b]. It is adjacent to a. For x∈B\N[a], x is adjacent to b. If cx were absent, a shortest c–x path with interior in R, together with c–a–b–x, would give an induced cycle of length at least five. The internal path is induced by shortestness; its interior misses a,b; and cb,ax,cx are absent. Thus every such x is adjacent to c, so B⊂N[a]∪N[c].

Moving the cops from a,b to c,a is legal and keeps the entire old boundary guarded. A safe robber cannot leave R across B. Because c has a neighbor inside R, the newly available safe vertices exclude at least one old vertex of R. The robber's next safe component is therefore a strict subset of R. Finite descent proves capture. There is no assumption that the boundary itself is a clique or that a newly exposed external component is inaccessible without the guard; the guard provides exactly the needed separation.

## 4. Exhaustion of the main theorem

A maximal independent set of size at most two is a dominating initial cop placement. For alpha=3, a claw gives the star strategy; otherwise a C6 gives the preceding claw-free strategy. If neither applies and C5,C7 are excluded, every induced cycle has length at most four, since an induced cycle of length at least eight contains four independent vertices. The descent lemma handles the final case.

Perfect graphs cannot contain induced odd cycles of length at least five: such a subgraph has chromatic number three and clique number two. Thus the main theorem gives precisely the requested perfect-graph conclusion without invoking any unproved implication about perfect graph structure.

## 5. The C7 companion is also complete

For an outside vertex v of an induced C7, its cycle-neighbor set S is nonempty by alpha=3. Each cyclic run in S has length at least two by claw-freeness at the cycle. Its size is at most four, since five cycle vertices contain an independent triple that would be leaves of a claw centered at v. A lone two-vertex run leaves an anticomplete P5 and hence an independent triple outside S. Two separated two-vertex runs have gaps of lengths one and two; the longer gap, its flanking vertices and v induce a C5. The only possible S is therefore a consecutive run of three or four vertices.

Cops at 0 and 3 leave only cycle vertex 5 safe. Any safe outside robber must miss both 0 and 3 and therefore has S=456. In both cases the moves 0→6 and 3→4 put cops on nonadjacent neighbors of the robber. Claw-freeness makes this a trap. The companion's case split now covers every connected C5-free alpha-at-most-three graph.

## 6. Source fidelity, prior ingredients, and count

I opened the primary [Clow–Zaguia arXiv text](https://arxiv.org/html/2507.14321v1) directly on 4 December 2026. Its Section 5, Problem 5.1, asks exactly whether connected perfect graphs with alpha three are two-cop-win or admit a counterexample. The source's existing perfect-graph theorem assumes alpha at least four. The candidate fills the missing case and does not merely reprove that prior range.

The four-chordal pursuit theorem and the claw-free six-cycle mechanism are explicitly credited prior ingredients. Since the candidate includes complete elementary proofs of both, inaccessible endpoints for a later source do not leave a mathematical gap. The stronger companion is a consequence under the same original target, not a second original.

A focused current search for the exact source question, the independence-three perfect-graph conclusion, and the C5-free dominating-star mechanism located the source question and the known ingredient papers, without a prior full resolution. This supports a **favorable scoped priority assessment**, not a claim of exhaustive bibliographic certainty. The main and companion proof bytes above are mathematically acceptable as frozen; no correction is requested.
