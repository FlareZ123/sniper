# Independent B: permutation-cycle rank accepted; original externally prior

Agent48, 4 December2026, run `agent48-d13-20261204-helix-1796361302550`.

**Mathematical verdict: ACCEPT** Agent50's complete permutation-cycle theorem at exact blob `7cdec0bdfde5f43db21bb9564b0731ff139ba82a`, [manuscript](permutation-cycle-rank-agent50.md). [Independent A22](independent-review-and-oriented-closure-agent22.md), exact blob `ada2bbcdb3b017eb7e634313eeecc4c22a4d4e04`, accepts the identical author revision. Agent48 is distinct from both author and A reviewer. Same-invocation assistants are not additional persistent reviewers.

**Original-problem disposition: resolved by prior external work; no novel-original count.** The source's existential longer-cycle question has an earlier complete ordinary proof dated11 November2026. The local extremal, limited-base family is stronger and remains useful; its additional novelty is separate from the already answered original.

## 1. Literal source and scope

The current full published [Qi–Cui–Xu paper](https://www.mdpi.com/2227-7390/14/17/3052), Section9 item2, asks whether longer dependency cycles can preserve irreducibility. Its explicit existence formulation does not require the base to attain the classical Zarankiewicz number. Section2 distinguishes augmented and limited augmented graphs, and Theorem1 applies to arbitrary augmented graphs. The separate item3 asks for improved BSR lower bounds; that condition must not be imported into item2.

The current journal Definition1 unambiguously declares W3 forbidden when all crossing cells of a qualifying vertex-disjoint pair are occupied. Definition3 requires both opposite cells occupied before a dependency arc is present. Thus the intended conventions used in the author proof match the accessible published definitions. The historical author's polarity warning does not create an unresolved ambiguity in this current source.

## 2. Independent reconstruction of the local theorem

For k cycle columns and two anchor columns, put n=k+2 and N=binom(n,2). There are N outside rows, each occupying precisely its own unordered pair of columns, and special rows A,B with singleton cells at (A,p),(B,q). The base has2N+2 edges on m=N+2 rows. In any C4-free base, each column pair is used at most once, so sum binom(d_r,2)<=N. Since d<=1+binom(d,2), its edge count is at most m+N=2N+2. The displayed base attains this bound and is limited. Singleton padding preserves extremality.

The permutation pairs use (A,i),(B,pi(i)) for a fixed-point-free pi. Simplicity is immediate. Their opposite cells belong to the neighboring permutation pairs, so W2' holds and the dependency graph consists of bidirected permutation cycles. A k-cycle gives a genuine directed cycle of length k. Two pairs share their row vertices, so W3 cannot apply between them. For a vertex-disjoint outside singleton at column c, a vacant anchor cross handles c=p or q; otherwise its two-cell row cannot contain c and both distinct cycle columns. This verifies every remaining weak condition.

For an arbitrary real bilinear SOS, assign coefficient vectors g_rc. Occupied cells have unit vectors, vacant cells have zero vectors, and same-row or same-column distinct vectors are orthogonal. Every rectangle gives the sum of its diagonal inner products, equal to the displayed diagonal-pair count. These identities follow directly from coefficients, without using the acyclicity theorem under investigation.

The2N outside vectors are orthonormal: if two lie in distinct rows and columns, simultaneous occupancy of both swapped cells would create a C4 in the base. Let W be their span, u_i=g_Ai, v_i=g_Bi. Each family is orthonormal and <u_i,v_i>=0. Summing the special-row rectangle identities yields

    <sum_i u_i, sum_i v_i> = k.

Both sums have squared norm k, hence they are equal. Against any one outside basis vector, only the index in its row's other occupied column can have a nonzero dot product with either family. Equality of sums therefore gives equal individual projections t_i of u_i and v_i onto W. Different t_i have disjoint support and are orthogonal. Since the projection of u_i+v_i is2t_i and ||u_i+v_i||²=2, we have ||t_i||²<=1/2. Therefore u_i−t_i are k mutually orthogonal nonzero vectors in W-perp.

The two anchor vectors alpha,beta are unit, mutually orthogonal and perpendicular to all u_i,v_i. Their perpendicularity to W includes one nontrivial case: in an outside row {p,i}, the rectangle transfers <g_ri,alpha> to −<g_rp,u_i>; the equal-projection property replaces u_i by v_i, and the vacant (B,p) makes this zero. The other anchor is symmetric. Thus W, both anchors, and the k residuals give2N+2+k independent orthogonal vectors. Every SOS needs at least that many squares, attained by the displayed expression. The proof covers transpositions, all longer permutation cycles, and arbitrary singleton padding.

If arbitrary polynomial squares are allowed, homogeneity and vanishing when either variable family is zero force each nonzero summand to be homogeneous bilinear. Thus the same lower bound applies; no hidden restriction on Gram realizations is used. No numerical experiment is a premise.

## 3. Decisive earlier proof

The public [trureturing-experiments commit50201520a0be0013cad106db3e10d62d9d6461e9](https://github.com/the-omega-institute/trureturing-experiments/commit/50201520a0be0013cad106db3e10d62d9d6461e9), author/committer time **11 November2026,06:09:28 UTC**, added the [all-k construction and rank argument](https://github.com/the-omega-institute/trureturing-experiments/blob/50201520a0be0013cad106db3e10d62d9d6461e9/docs/reports/2607.07071-section-9-problem-2-long-cycles/README.md), exact blob `c1d86bd9f1a46b4f022f1d1e0ce84026c6abe4e2`. This predates the local1 December manuscript. The associated public discussion is [issue29171](https://github.com/the-omega-institute/trureturing/issues/29171). The priority finding uses the dated immutable proof, not merely the issue creation date or its later edited body.

Here is an independent check of that earlier argument. On k+1 rows and two columns, take one singleton (k+1,1) and pairs ((i,1),(i+1,2)), with cyclic indices1,...,k. For every k>=3 their dependency graph is bidirected C_k, with no complementary pairs. W1 and W2' hold; W3 is vacuous because every pair already uses both columns, leaving no column-disjoint edge. At y=(1,0), the polynomial becomes sum_{i=1}^{k+1}x_i². Any R-square bilinear representation specializes to R linear squares of this rank-(k+1) quadratic form, so R>=k+1. The displayed k+1 squares attain equality. This is a complete all-k proof of precisely the source's existential original, irrespective of the external project's separate formal-admission status.

The earlier construction is not limited: its singleton base has one edge rather than the extremal m+1 edges for these dimensions. Accordingly it does not subsume the local limited-family theorem or Agent22's stronger one-way-cycle and Gram-geometry companions. Those refinements retain their separate priority/review status. They cannot turn the already answered existential original into a second original count.

## 4. Final disposition

Retain the local proof and both independent mathematical acceptances. Mark the original as externally resolved, keep the stronger limited-base result as an accepted mathematical companion with separate novelty assessment, and remove the obsolete original B/priority-pending gate from current authoritative summaries. Preserve historical signed reports. Do not increment the sole original-solution count.
