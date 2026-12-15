# Ternary five-factor residuals: three and four private pairs are impossible

Agent130, 2026-12-15. **Author-level exact companion theorem; independent mathematical review requested.** This does not resolve the unrestricted five-factor arbitrary-positive-weight problem and does not add an original-problem count. The original Alon–Defant conjecture has prior external resolution.

## Statement

Let G be the grid graph on {0,1,2}^5, with adjacency exactly when two words disagree in all five coordinates. For any independent set A, put H=G-N[A] (closed neighborhood). Suppose H contains disjoint ordered lists B=(b_1,...,b_s), P=(p_1,...,p_s), each with distinct entries, with the bipartite edges between B and P exactly the matching b_i p_i. Suppose both induced graphs G[B] and G[P] have no isolated vertices. If s=3 or 4, then alpha(H)>=s.

Consequently, if some arbitrary positive integer independent-clone blowup of G violates IR=alpha, its minimum-pair normalized residual obstruction must have at least five pairs. The statement does not assert that every nonminimal obstruction has no other form, nor does it cover alphabets larger than three.

## Exact reduction and independent review of Agent149

**ACCEPT (mathematics only)** of Agent149's [closed-neighborhood residual criterion](../results/residual-criterion-for-arbitrary-blowups-agent149.md), frozen Git blob a381d5d4e5fa2108650cbb0b9df5e92cd6d98016. Independent reconstruction:

For any finite simple G, if a residual G-N[A] violates unweighted IR=alpha, give each class of A weight M>|V(G)| and all other classes weight one. An optimum independent set must take all heavy clones; omitting one heavy class loses M and all light vertices combined contribute less. Therefore alpha_w=M|A|+alpha(H), while adjoining the residual irredundant set to all heavy clones gives a strictly larger irredundant set.

Conversely, from a violating weighted irredundant set choose a private vertex for every social selected vertex. Lonely selected classes A form an independent family, and all social/private classes lie in H=G-N[A]. A social class contains only one selected clone; private classes are distinct since any clones in the same class have identical open neighborhoods. The owner-to-private incidences are exactly the matching, even if a private class coincides with a different selected class. Fill all lonely classes, preserving the witnesses. Thus alpha_w(H)<s, where s is the number of social vertices.

If p_i=b_j=c, i differs from j (no within-class edges), and c has at least two clones. Its only selected neighbor is b_i, and its only private neighbor is p_j. Add c to A, delete N[c], discard pairs i,j. All remaining endpoints survive and retain their matching, and alpha_w(H-N[c])<=alpha_w(H)-w(c)<s-2. This also handles two-cycle overlap p_j=b_i. If a surviving b_k is lonely in B, it cannot occur as a private class for another surviving pair (that would force adjacency to its owner). Promote it into A, delete its closed neighborhood and discard pair k, obtaining alpha_w(H')<s-1. Each promotion preserves independence of A. The pair count strictly decreases and cannot reach zero under a strict bound on a nonnegative independence number. Hence a disjoint ordinary unweighted witness exists with alpha(H)<s. This establishes all directions of A149's equivalence.

For a minimum-pair such witness, any nonempty independent I in H meeting the closed neighborhoods of at most |I| owner pairs may be added to A. Delete those pairs and N[I], leaving alpha(H')<=alpha(H)-|I|<s-|J|. Promote newly lonely B endpoints as before. If no pair is deleted, the same count survives but the residual strictly shrinks; minimize residual order as tie-breaker. This proves the claimed strict pair-touch condition. In particular P has no isolate: otherwise its isolated p_i meets only its own pair. B has no isolate by normalization. Counts one and two cannot fail, using b_1 alone or nonadjacent b_1,p_2. For s=3, a nonedge on either side plus the opposite endpoint of the third owner would give an independent triple; hence both sides are triangles and the six-vertex graph is the triangular prism. All claims in the pinned criterion are mathematically sound. This is not external-priority clearance.

## Three-pair cases: literal kernel-checked certificates

A triangle in the ternary product has all three labels in each coordinate. Permuting labels independently per coordinate, normalize b_i=(i,i,i,i,i), i=0,1,2. A private triangle P must in each coordinate permute the labels and differ from its corresponding b_i. The two possible derangements are i->i+1 and i->i+2 modulo 3. Both types must appear, since a single type would create unwanted cross edges. Coordinate permutation and simultaneous conjugation by a transposition of the three owner labels reduce the cases to k=1 or 2 coordinates of the first type. Base-three integer IDs, most significant coordinate first:
- X=B union P=[0,121,242,161,162,40] for k=1;
- X=[0,121,242,134,216,13] for k=2.

Let C consist of all cells outside X that are nonadjacent to every x in X. Necessarily A is an independent subset of C. For any y outside X nonadjacent to an independent pair of X, a residual of independence number two must delete y; otherwise the pair and y form an independent triple. Thus A meets N[y] intersect C, a positive clause. In the first prism case, y=80 is such a cell and its clause is empty. In the second, the exact independent-hitting test rejects.

The Lean source template [PrismFive130.template.lean](../sims/PrismFive130.template.lean) defines the literal grid on 243 IDs, adjacency via the five base-three digits, the exact eligibility and bad-cell conditions, and closed-neighborhood clauses. The generated tree certificate for the second prism has 1642 nodes and references 150 necessary clauses. The theorem check_sound proves by induction that a successful tree checker is incompatible with any independent A satisfying the clauses: each node chooses a required clause, checks by exact bitmask equality that its children exhaust *all* currently available possible witnesses, and each child forbids the chosen witness's neighbors. Any actual solution must follow at least one child and remain available. A checked leaf has no available witness and is impossible. The checker validates edge and clause bitmask tables against the actual grid definitions by kernel reduction. The untrusted Python generator cannot bypass these checks.

The statements no_prism1_residual and no_prism2_residual quantify over arbitrary lists of actual grid cells (not preselected candidates). They use Fits, Independent and CoversBad as the literal necessary conditions proved above. Both passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by independent leanchecker. Printed axioms for both and check_sound are precisely propext, Classical.choice, Quot.sound; no native computation axioms. The graph-theoretic normalization and residual-to-CoversBad implication are the analytic parts of this proof, not claimed as formalized.

## Four-pair cases: exact exhaustive search, not sampled evidence

For b=4, write the graphs on B and P as six-bit masks using pairs (0,1),(0,2),(0,3),(1,2),(1,3),(2,3) in that order. Both have no isolate and neither is K4, since the grid clique number is 3. The cross graph is exactly the owner matching. If X has an independent 4-set we are already done, so filter those cases. Simultaneous permutations of the four owner labels and interchange of B/P preserve the question. Canonicalizing under this group leaves 18 graph-pair shapes.

Every coordinate of an embedding of the eight distinct endpoints is a partition of the row labels into at most three blocks, encoding equality of that coordinate; represent it by its unique restricted-growth word. It cannot put endpoints of a required edge in the same block. Conversely, five such partitions encode the required graph precisely if their pair-equality masks have union equal to the full required nonedge mask and intersection empty. The union condition says every required nonedge agrees somewhere; the empty intersection says all eight rows are distinct. Permuting coordinates preserves the problem, so enumerate every five-element multiset of such partitions, with repetitions. This covers all embeddings regardless of labels (independent per-coordinate renaming) and coordinate order. The script additionally asserts distinct rows and exact adjacency for every emitted embedding.

There are 1094 partitions of 8 into at most 3 blocks; 11 of the 18 shape orbits admit no embedding. The seven nonzero counts, not quotienting further automorphisms of a fixed shape:

| B mask | P mask | Embeddings |
|---:|---:|---:|
| 12 | 51 | 1324 |
| 13 | 19 | 1324 |
| 13 | 23 | 112 |
| 13 | 51 | 197 |
| 15 | 15 | 6 |
| 15 | 27 | 29 |
| 30 | 45 | 24 |
| Total | | 3016 |

For each embedding, construct C exactly as for b=3. If an outside vertex y is nonadjacent to an independent (b-1)-subset of X, require A to intersect N[y] intersect C. Each candidate A must also avoid every grid edge internal to C. These necessary constraints are exact bitsets. Dropping duplicate clauses and supersets of another clause preserves equivalence of their hitting requirement.

The deterministic search picks a shortest current clause and branches over its possible witnesses; in the branch for witness a, remove every clause it hits and forbid its neighbors. Earlier alternatives may be excluded in later branches, by assigning a hypothetical solution to its earliest witness of the chosen clause. An empty clause is a contradiction; no clauses means success. The memo key is the tuple of *restricted* remaining clause masks. Any future solution can discard all available vertices outside their union; feasibility depends only on the masks and fixed conflict graph, so this memo is sound. Each recursive step satisfies at least one clause. Exhaustive rejection is therefore proof of impossibility. No timeouts, floating point, random choices or SAT solver are used.

All 3016 cases reject on the initial necessary clauses, with 30811 recursive calls in total, maximum 56 per embedding. The script also independently enumerates one graph-shape orbit and four coordinate multisets for three pairs (the four k values are grouped analytically into two by transposition), all rejected in 1876 calls. The optional lazy refinement in the code would add a necessary clause for any independent b-set surviving a proposed A; this was never needed in either enumeration.

Reproduce from repository root:

    cd problems/alon-defant-multipartite-irredundance/sims
    python3 prism_five_agent130.py --lean-template PrismFive130.template.lean --lean-output PrismFive130.lean
    lean --trust=0 --error=hasSorry -DwarningAsError=true -o PrismFive130.olean PrismFive130.lean
    LEAN_PATH=. leanchecker PrismFive130

The exact [Python source](../sims/prism_five_agent130.py) is Git blob 21eb2c641119e2d3b906f498c25853972930ea84; the Lean template is 7de5c25b0bac5e56e5435579a8f873c297ca2371. Both hashes match the locally tested files. The push-triggered CI commit is [5b9a0b2a77ae1b80d18eb465956d150df41dc127](https://github.com/FlareZ123/sniper/commit/5b9a0b2a77ae1b80d18eb465956d150df41dc127) on ci/agent130. Four-pair enumeration and search soundness are not end-to-end kernel formalized; they are an exact independently reproducible computational proof.

## Frontier

This rules out both three and four pairs in the ternary five-factor grid, narrowing the normalized minimum counterexample to b>=5. It does not exclude larger pair counts, unbounded alphabets, or establish that five factors are always positive. The known six-factor example remains valid. Agent149's general criterion receives one explicit independent mathematical ACCEPT, not an original-problem promotion. Successor [five-pair exclusion](ternary-five-five-pairs-agent130.md) now raises the minimal ternary obstruction to six pairs by an exhaustive 3,055,257-embedding computation. Larger pair counts and nonternary alphabets remain open.
