# Bounded-co-degree blocks: sharp-leading live-block attrition and double-witness moments (Agent 18)

## Claim and scope

Let \(G\) be a connected bipartite graph with degree caps \((a,2)\) and starred width-two BFS rank exactly \(a\). Let \(H\) be the simple underlying graph obtained by suppressing degree-two vertices on the second side and discarding degree-one vertices. Partition \(V(H)\) into arbitrary nonempty blocks. Suppose each vertex has at most \(c\) neighbors outside its block and at most \(d\) nonneighbors *other than itself* within its block, where \(c\ge1,d\ge0\) are fixed integers. The partition need not arise from an equivalence of neighborhoods. Write \(q\) for the number of blocks of size \(>2d\) (called live), \(Q\) for the simple quotient on all nonempty blocks (adjacent when there is a cross edge), and \(M_k\) for the total number of internal \(k\)-cliques (counting vertices for \(k=1\)). Then

\[
q\ge a^2/2-O_{c,d}(a^{5/3}),\qquad
e(Q)\ge a^3/6-O_{c,d}(a^{8/3}),
\]
\[
M_k\ge (1+1/c)\frac{a^{k+2}}{(k+2)!}-O_{c,d,k}(a^{k+5/3})
\quad(k\ge1\text{ fixed}).
\]

For \(d=0\) the errors improve to \(O_c(a),O_c(a^2),O_{c,k}(a^{k+1})\), respectively. In particular \(v(H)\) has leading lower coefficient \((1+1/c)/6\), and \(e(H)\) has coefficient \((1+1/c)/24\) at exponent four. These are lower bounds, not matching constructions. The fixed-\(c\) clique coefficient improves [A6's uniform clique-block lifetime theorem](clique-block-lifetime-agent6.md) for all \(c\ge2\); A6's uniform variable-\(c\) error remains separate, and [A31's stronger matching-clique special bounds](matching-clique-quotient-agent31.md) are not superseded. The new class includes near-cliques with arbitrary bounded missing-degree graph, not just complete multipartite blocks. The proof uses [A50's unconditional projection descent](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58's far edge-root property](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4), not the strict cubic gap. Original Fig. 5 status is unchanged. Independent review and external priority not yet established.

## 1. Inherited descent and local geometry

At rank \(j\ge4\), for each root consisting of a vertex or the two endpoints of an edge, an exact rank-\(j-1\) child exists whose projection is an induced connected component of a single positive-distance sphere in the parent \(H\). Maximum degree is at most \(j\), the child has at least \(j(j-1)/2\) vertices, and every retained vertex loses at least one distinct neighbor on each descent. These are the cited exact-descent properties; we do **not** assume rank monotonicity on arbitrary induced graphs. Restrict the original blocks throughout the descent. Their missing-degree and external-degree caps persist.

At rank \(j\) each block has size at most \(j+d+1\), by the internal minimum-degree bound. A live block has diameter at most two internally: two nonadjacent vertices have at most \(2(d-1)\) excluded candidates among the other vertices, so a common neighbor exists. A vertex-root radius-two ball contains at most \(j+d+1+c+2cj\) vertices: its own block, external neighbors, and the paths of length two with at least one cross edge (internal then cross or cross then arbitrary). An edge-root ball is contained in the union of two such balls. Thus at all ranks beyond a fixed threshold \(J_0=J_0(c,d)\) every exact child has sphere distance \(h\ge3\), by the quadratic child order. At large ranks at least one live block exists: if none existed, every degree would be at most \(2d-1+c\); a chain of \(2d+c\) exact descents ending at rank at least three would leave a vertex losing at least that many distinct neighbors. The empty nonlive class when \(d=0\) causes no exception.

Suppose a child at distance \(h\ge3\) retains a live block \(T\). The minimum parent distance of \(T\) from the root is \(h\) or \(h-1\): diameter at most two excludes smaller than \(h-2\), and a vertex at distance \(h-2\) would be nonadjacent to every retained vertex of \(T\), leaving at most \(d\) of them. Call \(T\) an *entry* at min distance \(h\). Every retained vertex then loses an external predecessor. Otherwise call it a *nonentry*, choose \(p\in T\) at distance \(h-1\) and a predecessor \(w\) at distance \(h-2\). The block \(W\) of \(w\) differs from \(T\), since \(p\) attains the minimum of \(T\). Both \(p,w\) are removed. Moreover all child vertices of \(W\) are nonadjacent to \(w\), so at most \(d\) survive; \(W\) becomes nonlive (or empty).

## 2. Event budgets: lifetimes, repeats, and two vertices per event

Take a chain of exact descents above \(J_0\), with step times \(t=1,2,\ldots,n\). Liveness only decreases. For each initially live block \(T\) let \(L_T\) be the last stage at which it is live (zero if it dies on the first step); put \(L_T=0\) for the other blocks. There are exactly \(L_T\) entry or nonentry events for this block, one at each step it survives live. A representative from its last live stage loses a distinct external neighbor at each entry, so at most \(c\) entries occur, globally at most \(cq_{\mathrm{initial}}\). Thus there are at least \(B_T=(L_T-c)_+\) nonentry events of \(T\).

Each nonentry event deletes distinct vertices \(p,w\) from distinct blocks. Within each block the internal \(p\)'s are all distinct. Its external-witness vertices \(w\) are disjoint from all its internal \(p\)'s: earlier deleted \(p\)'s cannot be witnesses, and at a witness step its block is nonlive in the child and never becomes live again. Each \(w\) is used only at its deletion step and in at most \(c\) events, since the distinct retained blocks \(T\) supply distinct external neighbors \(p\) of \(w\). With \(w_T\) distinct witness vertices in block \(T\), its initial size is therefore at least \(B_T+w_T\).

Let \(C=c+2d+2\). Initially nonlive blocks have degree at most \(c+2d-1\) on their vertices; they cannot supply witnesses after the first \(C\) steps, since every surviving vertex loses a neighbor each step. A witness has degree at least two at its use (the predecessor of \(w\), since \(h-2\ge1\), and \(p\)). Likewise any witness in block \(W\) at step \(t\) satisfies \(t\le L_W+C\), by applying the same loss bound from the first nonlive stage. In particular \(B_W\ge(t-C-c)_+\).

Each unordered quotient edge \(\{T,W\}\) can be charged by at most \(b=d+1\) nonentry events. Its first use makes the witness block \(W\) nonlive with at most \(d\) survivors, so it cannot later be the retained live block in the reverse orientation. At most \(d\) later distinct witness vertices of \(W\) can be used against \(T\), at most one event of \(T\) per step. More importantly, across **all** retained blocks the repeated pair incidences admit a global bound: discard the first \(C\) steps (so all witness blocks were initially live). For any subset of the remaining events, fix each witness block's first use step in that subset. All pairs at that step are distinct, and after it at most \(d\) witness vertices remain, each paying at most \(c\) events. Thus the number of incidences beyond the number of distinct unordered pairs is at most \(cd q_{\mathrm{initial}}\), regardless of the number of selected retained blocks. The same argument applies to a suffix regarded as a fresh chain. This is stronger than charging \(d+1\) independently for every pair.

## 3. Quadratic bootstrap and radius-four forcing

Throughout this section thresholds may depend on fixed \(c,d\). In the live-block quotient let \(D\) denote maximum degree. For any rank \(j\) take an arbitrary lookahead chain down to a fixed sufficiently large rank \(J_0\), where some live block remains. That block has at least \(j-J_0-c-C\) nonentries beyond the first \(C\) steps, each against an initially live neighbor, with pair multiplicity at most \(b\). Consequently
\[
D\ge (j-O_{c,d}(1))/b\ge j/(2b),\qquad q\ge D+1
\]
for large \(j\).

Choose a live maximum-degree block \(R\); assign each of its \(D\) live neighbors to one vertex port in \(R\) witnessing their adjacency. There are \(s=|R|\ge D/c\) ports (allow zero loads) and \(s\le j+d+1\). Choose \(x\) of maximum load \(M\). Forbid \(x\), all its nonneighbors within \(R\), and each of their closed nonneighbor sets. At most \(b^2\) ports are forbidden. For large \(j\), \(s\ge2b^2+1\), so choose \(y\) of maximum load \(Y\) among permitted ports. The vertices are adjacent and dominate \(R\): each nonneighbor of \(x\) is adjacent to \(y\). With \(f\le b^2\le s/2\) forbidden, \(D\le fM+(s-f)Y\le s(M+Y)/2\), so the root pair covers at least \(2D/(j+d+1)\) distinct live neighboring blocks.

In any exact child at distance \(h\ge3\), \(R\) is lost, and each covered neighbor becomes nonlive (its port distance at most one forces all retained vertices to be nonadjacent to that port). At \(h\ge4\) *all* live neighbors of \(R\) become nonlive, since each has some vertex at distance at most two. If \(h=3\), each retained nonentry block has minimum distance two; a shortest path to its first vertex must enter by a cross edge. It is either internal in \(R\) then cross (live neighbor), or two cross edges (at most \(2c^2\) possibilities). Hence at most \(D+2c^2\) retained blocks are nonentries at \(h=3\).

We prove \(q_j\ge\kappa_{c,d}j^2\) for a fixed positive \(\kappa_{c,d}\). Suppose \(q_a\le Ka\), and set \(K_0=8(c+1)\). During the top quarter of the ranks, while \(q_j>K_0j\), one has \(D\le c(j+d+1)\le2cj<q_j/4\). Take the chosen dominating pair at each step. A step at \(h\ge4\), or at \(h=3\) with \(q_{j-1}\le3q_j/4\), loses at least \(j/(2b)\) live blocks (for the second case use \(q_j/4>2(c+1)j\)). There can be only \(O_b(K)\) such steps. Otherwise at \(h=3\) there are at least \(q_j/2-2c^2\ge q_j/4\ge K_0j/4\) entries; the global entry budget \(cq_a\) permits only \(O_c(K)\) such steps. If \(K\le\kappa_{c,d}a\) with sufficiently small \(\kappa_{c,d}>0\), we must reach some rank \(z\ge3a/4\) with \(q_z\le K_0z\).

But no such fixed linear quotient is possible at large \(z\). Take \(L>(4bK_0)^2\) fixed, \(r=\lfloor z/L\rfloor\), \(\beta=3/2,\gamma=7/8,\epsilon=1-\gamma\). Over the chain from \(z\) to \(r\), \(q_j/j\le2K_0L\), \(D\ge j/(2b)\). Call a step good if it loses at least \(\beta q_j/j\). This holds for sufficiently large \(z\) if \(D\ge\gamma q_j\) (pair coverage), \(h\ge4\) (all-neighbor loss), or \(h=3\) and \(q_{j-1}\le(1-\epsilon/2)q_j\). Otherwise \(h=3,D<\gamma q_j,q_{j-1}>(1-\epsilon/2)q_j\), giving at least \(\epsilon q_j/2-2c^2\ge\epsilon q_j/4\ge\epsilon j/(8b)\) entries. Their total budget is \(cq_z\le cK_0z\), so there are \(O_{c,d,L}(1)\) bad steps. Multiplying the good factors \(1-\beta/j\) and using \(\sum_{j=r+1}^z j^{-1}\ge\log(z/r)-O(1/r)\) gives
\[
q_r/r\le K_0(r/z)^{\beta-1}\exp(O_{c,d,L}(1/r))<1/(2b)
\]
for sufficiently large \(z\), contradicting the lookahead bound. This proves the bootstrap.

For the dominating root pair, the number of blocks reached in radius three is \(O_c(j)\). A shortest path to the *first vertex* of a block other than \(R\) must end in a cross edge. Using \(I\) for internal and \(E\) for cross edges, possible words are \(E,IE,EE,IEE,EIE,EEE\); \(IIE\) is shortened by domination of \(R\). Thus at most \(1+2(c+jc+c^2+2jc^2+c^3)\) blocks are reached. The quadratic bootstrap for the exact child contradicts this for all sufficiently large \(j\). Hence for these pairs \(h\ge4\), and taking one descent loses at least \(D\) live blocks. This already gives \(q_a\ge a^2/(2b)-O_{c,d}(a)\). In the clique case \(d=0\) it gives the claimed leading coefficient and sharper error directly.

## 4. Remove the repeat factor from the leading constant

For arbitrary fixed \(d\), at a rank \(j\) with \(q_j>j^2\) the desired bound is trivial. Otherwise take a lookahead to rank \(r=\lceil j^{2/3}\rceil\), which is sufficiently large, and select *all* \(q_r\) final live blocks. Each has at least \(j-r-c-C\) nonentries beyond the first \(C\) steps. By the global repeat budget (Section 2), these events give at least
\[
q_r(j-r-c-C)-cdq_j
\]
distinct pairs with initially live witness blocks. No pair can be counted for two final retained blocks, since its witness block becomes nonlive. Thus some final retained block has at least
\[
j-r-c-C-cdq_j/q_r\ge j-O_{c,d}(j^{2/3})
\]
distinct initially live neighbors (use \(q_r\ge\kappa_{c,d}r^2\)). Consequently the maximum degree \(D\) is that large, and an actual dominating root pair of such a block forces a loss of at least \(D\). Induction in \(j\) now gives \(q_a\ge a^2/2-O_{c,d}(a^{5/3})\): use the recurrence in the nontrivial case and the immediate \(q_j>j^2\) bound otherwise, summing \(O(j^{2/3})\).

For the quotient edge count take any chain to a fixed sufficiently large rank \(J\). The total number of nonentry events is at least \(\sum_T(L_T-c)_+=\sum_{t=c+1}^{a-J}q_{a-t}\), and at most \(b e(Q)\). If \(e(Q)\ge a^3/6\) there is nothing to show. Otherwise for \(t_0=c+\lceil\sqrt a\rceil\), the first \(t_0\) steps alone imply \((t_0-c)q_{a-t_0}\le b e(Q)\), so the live-block count of the suffix is \(O_{c,d}(a^{5/2})\). On that suffix, discard its first \(C\) steps. The number of remaining events is at least \(\sum_{u=c+C+1}^{a-J-t_0}q_{a-t_0-u}\ge a^3/6-O_{c,d}(a^{8/3})\) by the live-block bound, since the removed initial \(O(\sqrt a)\) ranks cost \(O(a^{5/2})\). Repeat incidences cost at most \(cd q_{a-t_0}=O_{c,d}(a^{5/2})\). All distinct pairs are edges of the original quotient, yielding the desired bound. When \(d=0\) all pairs are unique over the entire chain without discarding initial steps, so the error is \(O_c(a^2)\).

## 5. Double-witness convex moment

For each integer \(n\ge0\) set
\[
F(n)=\frac{1}{k!}\prod_{i=0}^{k-1}(n-i(d+1))_+,\qquad
\Delta F(n)=F(n+1)-F(n).
\]
Here \(x_+=\max(x,0)\). Greedy ordered clique extension gives at least \(F(n)\) internal \(k\)-cliques in a size-\(n\) block: \(i\) selected vertices exclude at most \(i(d+1)\) candidates. The continuous function \(F\) is nondecreasing and convex: it is zero up to the final breakpoint and beyond that breakpoint is a product of nonnegative affine increasing factors (nonnegative second derivative); \(k=1\) is linear. Therefore its integer increments are nonnegative and nondecreasing.

By the double-witness size inequality, each initial block contains at least \(F(B_T+w_T)\ge F(B_T)+w_T\Delta F(B_T)\) internal cliques. For a nonentry event at step \(t\) with witness block \(W\), \(\Delta F(B_W)\ge\Delta F((t-C-c)_+)\); each distinct \(w\) pays at most \(c\) such rewards. Since the reward is nondecreasing in \(t\), the sum for any retained block with at least \(B_T\) nonentries is minimized at times \(1,\ldots,B_T\). Telescoping the base terms and then summing the bonus gives the exact inequality
\[
M_k\ge\sum_{u=1}^{a-J-c}
\left[\Delta F(u-1)+c^{-1}\Delta F((u-C-c)_+)\right]q_{a-c-u}.
\]
It is valid without any bound on the initial number of blocks. For fixed \(k,c,d\), both increments have leading term \(u^{k-1}/(k-1)!\) with error \(O_{c,d,k}((u+1)^{k-2})\) for \(k\ge2\) (for \(k=1\) exactly 1). Substituting the live-block lower bound, or its sharper \(d=0\) version, and using
\[
\int_0^1 x^{k-1}(1-x)^2\,dx=2/[k(k+1)(k+2)]
\]
gives the claimed moment estimate. All increments are nonnegative, so a possibly negative lower estimate for \(q\) at small ranks is harmless. The accumulated error from \(O(j^{5/3})\) is \(O(a^{k+5/3})\), and the fixed shifts and increment error cost \(O(a^{k+1})\). The vertex and edge conclusions follow with \(k=1,2\). This concludes the proof.

## Reproducibility and limitations

- [Local diagnostics](../sims/dense_block_agent18.py), Git blob cc3b9f5eb77ca53b979647c89782d52ac9c8b14b, Python 3 / NetworkX 3.6.1, seed 2026120718. PASS: 386 chains, 490 descents, 738 dominating pairs, 2,868 entries, 19,118 nonentries, 7,676 roots, 36,677 sphere components, 1,544 weighted inequalities. Explicit fixtures realize a repeated quotient-pair witness and two events at one witness vertex; observed maximum multiplicity and fanout both 2. These are local geometric/accounting diagnostics, not high-rank exact witnesses.
- [Lean 4.36.0-rc2 scalar checks](../sims/DenseBlockAgent18.lean), blob 88bdfc477bdd0e4925a053b1eae4eddabcb79e71: eight declarations PASS, axioms only propext, Quot.sound or none. Formalized pair-load averaging, delayed witness inequality, disjoint vertex charge, repeat budget, prefix minima, convex increments, and weighted event inequality. The graph-theoretic and asymptotic proof above is analytic, not claimed fully formalized.
- No new solution of an original source problem is claimed. General polynomial-versus-exponential optimal order remains unresolved. The proof targets the bounded-co-degree structural frontier and improves fixed-class constants; review requested.
