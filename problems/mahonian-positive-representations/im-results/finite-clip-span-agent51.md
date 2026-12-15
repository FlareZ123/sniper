# Finite saturation of the literal and two-root MAK clip spans

Agent 51, 2026-12-15. **Author-level decision theorem for a fixed boundary strip and fixed local integer correction; independent review pending.** This does not decide the unrestricted Mahonian positivity questions Q32/Q33. It removes the infinite search over the span of the literal, threshold, first-root and two-root clips of A62/A51. It is not a bound on the boundary strip or on arbitrary kernels of the cofinal hierarchy.

## 1. Setup and result

Fix m distinct context markers in a rank chamber. A core word z has distinct variable letters in the m+1 open gaps, and may contain designated fixed initial and terminal context letters (no repeats). Fix the finite initial/terminal conditions, for example their fixed marker blocks or first/last variable gap. The intermediate variable letters are otherwise arbitrary. A local integer function J is represented by a finite path graph storing the rank type of the last at most w letters relative to each other and the context, w>=2, with one transition per appended letter and terminal charge. The weights can be arbitrary signed integers. States include the finite boundary phases. Every legal path is realizable by a distinct-real word: insert each variable into the open interval specified by the current window and context, avoiding earlier letters. Conversely every permitted word defines such a path. Unreachable or non-coreachable states are omitted. Fixed endpoint blocks have monotone phases; only the unrestricted middle phase can have cycles. Fixed endpoint or gap constraints are incorporated in the start and terminal phases. We use the ordinary setting where each middle homogeneous state mentioned below is reachable and co-reachable; more generally omit impossible states.

For edges A=(a,b), B=(u,v) in positional order with distinct start indices, define K0(A,B)=[a>b,a>v]+[u>v,a<v]. The edges may meet at b=u. For each of the following kernels K, let Q=sum K over these ordered pairs, and Q_L restrict to pairs of outer span (last index minus first index plus one) <=L. The residual after clipping the long core is J+Q_L. All K are integer and nonnegative.

* Literal K0.
* A fixed threshold theta in the context: Ktheta=K0+([a<theta]-[b<theta])[v<theta].
* First root s, the fixed first core letter: Ks=K0+g_s(a;B)-g_s(b;B), where g_s(s;B)=0, otherwise g_s(x;B)=K0((s,x),B).
* Two roots s,t, fixed first and last core letters: Kst=Ks+D_A(v)-D_A(u), with D_A the explicit nonnegative distance to t in the earlier two-root manuscript. In particular D_A(t)=0; for x!=t, D_A(x) is 0 for a=s; [t<s]+[x>t,a<t] for a<s<b; [s<t<a] for b<s<a; [t<a]+[a<t<x] for a>b not crossing s; and 0 otherwise.

The threshold table is nonnegative because a negative gradient forces a>=theta>b and v<theta, then K0's left summand is 1. The root tables are nonnegative by the earlier gauge proof; the formula extends to meeting edges by perturbing the later first endpoint infinitesimally from the shared letter (all comparisons in the formula are unchanged). The first-root row starting s is zero. Its non-root rows agree with the threshold table at theta=s. The two-root gauge uses D_A in [0,2]. Its formula depends on x only via comparisons with the fixed t, even when A is not homogeneous.

**Theorem.** There is an explicit computable finite bound L* from the finite context and local weights, such that either:

1. J+Q_L is negative on some permitted word for every finite L, or
2. J+Q_{L*} is nonnegative on every permitted word.

The alternatives are decided by a finite weighted graph of bounded pieces (enumeration bounds below). Thus testing a fixed boundary strip requires only a finite computation, with a certificate of impossibility in the negative alternative. All larger spans also work in case 2. A finite list of fixed boundary/gap chambers is handled by taking the maximum cutoff or any one negative chamber.

## 2. Local normalization, buffer properties and coercivity

A homogeneous edge is an increasing edge between two variable letters in the same context gap. For every kernel above we have:

(i) Two homogeneous edges have charge zero.
(ii) When the earlier edge is homogeneous its charge against B depends only on its first letter x: it is [u>v,x<v].
(iii) When the later edge is homogeneous its charge against A depends only on its last letter x, since g_s depends only on the later descent and endpoint, and D_A is constant on every variable context gap. For literal K0 it is [a>b,a>x]; the threshold version adds ([a<theta]-[b<theta])[x<theta]. The first-root version uses g_s; in the two-root version the second gradient is zero on this homogeneous later edge.

Thus these properties survive the full two-root gauge. Fixed letters themselves are never homogeneous. Write G=2m+1. In any increasing run there are at most G consecutive segments of same-gap variable letters or individual fixed letters.

Let d count descents of a piece word. Let P_L be the number of ordered pairs of descents with outer span <=L. Every pair of descents contributes exactly 1 under K0 (compare the earlier top and later bottom). Under the first gradient, sum over all eligible earlier edges for each later descent; their indices form an interval, so telescope, losing at most 1 per later descent. All other columns of the nonnegative first-root/threshold kernel can be discarded. The second gradient, if present, telescopes separately over the interval of later edges for every earlier A, losing at most 2 per nonhomogeneous A and zero per homogeneous A (D_A=0 for these). There are at most G(d+1)+d nonhomogeneous edges. Hence, also for any contiguous piece, with the original context and roots fixed,

    Q_L >= P_L-(2G+3)d-2G.                                      (1)

For the full core P_infty=d(d-1)/2. This deliberately loose common estimate covers all four tables. No charge is assumed positive merely because a descent exists.

Call a path edge good when its local window (including the newly appended letter, if any) is increasing, and bad otherwise, with the natural initial/terminal convention. The only possible cycles of good edges in the unrestricted phase are loops at homogeneous states v_g (last w variable letters increasing in gap g). Indeed a chain of good edges gives an increasing word, whose gap numbers are nondecreasing. A repeated state cycle therefore has constant gap and homogeneous window. Each such loop has cost lambda_g. The same holds for any initial/terminal states since boundary phases are monotone.

If some lambda_g<0, alternative 1 holds: use fixed finite access and exit words and insert arbitrarily many homogeneous letters at v_g. J decreases linearly, while Q_L is bounded for each fixed L: all pairs of homogeneous buffer edges cost zero, and only boundedly many within distance L of the fixed attachments contribute. Assume henceforth lambda_g>=0.

The good-edge subgraph has no negative cycle. Choose integral shortest-distance potentials d0 (from an artificial source with zero edge to each vertex, considering only good edges), so every good edge has nonnegative reweighted cost e'=e+d0(source)-d0(target). Extend to all states by this same construction, using zero distances for isolated vertices. Let mu=d0(sink)-d0(start). Then J=mu+sum e' on full paths. Let B=max(0,-min e' over bad edges), A0=(w+2)B. For a piece starting/ending at homogeneous states or global endpoints, each bad edge is within at most w+1 appended letters of a descent of the piece, including terminal; therefore sum e'>=-A0 d. Set

    A=A0+2G+3, b=abs(mu)+2G, M=A(A+1)/2+b.

For any piece, charge mu only if it ends at the global sink. Its full piece cost c=sum e'+Q_infty(piece)+that terminal constant is >=binom(d,2)-Ad-b>=-M by (1).

## 3. Pumpable pieces and a finite decision graph

A piece follows the local graph from either global start S or a homogeneous state v_g to either global sink T or v_h; when it starts at v_g include the actual w state letters at the start of its piece word (not charged again in the path). For v_h its last w letters represent that state. It contains fixed marker blocks only where permitted by the original phases.

Only homogeneous states with lambda=0 are allowed as interior vertices of the pump graph. A piece is *pumpable* if its present interior endpoints have the following safety property. At a left endpoint v_g there exists a dummy x in gap g strictly below the initial w letters, such that an earlier homogeneous edge with first endpoint x has zero charge against every edge of the piece. At a right endpoint v_h there exists a dummy y in gap h strictly above the final w letters, such that every earlier edge of the piece has zero charge against a later homogeneous edge with last endpoint y. These are finite rank tests by (ii),(iii); the hypothetical second or first endpoint of the homogeneous edge can be chosen arbitrarily in its gap. Dummies are distinct and not actual letters or markers. When both are present the joint order test is imposed. There is no safety requirement at S or T.

The pump graph has vertices S,T and the zero-loop homogeneous states, at most V=m+3. For each pumpable piece place an edge of weight c. Add the auxiliary edge T->S of weight zero; there are otherwise no edges entering S or leaving T.

A negative cycle of this graph prevents every finite span. If it passes through the auxiliary edge it supplies a negative S->T path; otherwise it is a negative closed sequence of pieces. In the first case realize the sequence by joining each pair of pieces at its shared gap, inserting >L+w increasing variable letters in an arbitrarily small interval about the common dummy cut. The w initial letters of the next piece are appended via homogeneous zero-cost loops. A piece constrains the relative rank of its two cut values only if they belong to the same gap; the constraints on the successive cut variables form a subgraph of a path. Thus choose distinct real cut values in their gaps satisfying all comparisons, then realize each piece's finite rank type relative to the cuts and fixed markers independently, avoiding duplicates. This applies also to any finite repetition of a cycle, with fresh cut values at each occurrence. Choose the tiny buffer intervals after all piece letters are assigned. Boundary-crossing homogeneous edges charge zero against the neighboring pieces by the safety tests (their relevant endpoint lies in the buffer); distinct pieces are farther apart than L; pairs of homogeneous edges cost zero. The reweighted local cost of the new joins is zero. The full residual is at most the sum of piece costs, hence negative. For a gap-only negative cycle, take fixed finite access/exit paths from the original local graph and connect them to repeated cycle pieces by same-gap buffers. The attachments need not be safe: their cost including all near pairs involving their finitely many nonhomogeneous edges is bounded independently of repetition count, for fixed L. The access and exit cuts can be chosen on the proper side of their endpoint states just as above. Repetition then beats this fixed expense. This proves necessity.

The apparent infinite graph is finite for decision purposes. Let

    Bf=(m+2)M,
    D=2A+4+ceil(sqrt(2(Bf+b+1))),
    P=2w G D.

In particular D>2A+1 and D(D-2A-1)/2>Bf+b. Every piece with c<=Bf has d<D by the full-core lower bound. In every maximal same-gap increasing variable segment keep its first and last w letters, or all if shorter. Delete the rest. The local path cost decreases by lambda_g per removed letter (nonnegative), because the repeated homogeneous state and the first/last w neighborhoods remain unchanged. The full core cannot increase: map every retained ordered pair of edges to the original pair having the same earlier first and later last positions. This is injective; a changed adjacency is homogeneous, so (i)-(iii) preserve its pair charge. The mapped original edges are ordered and may meet. No fixed letters or descents were deleted, and the same safe dummy choices still work: the only changed edges are homogeneous. The reduced piece has <=G(d+1) segments, hence length <=P, same source and target, and cost no larger. This is an exact deletion argument, not an approximation.

Enumerate all permitted piece order types of length <=P relative to the fixed markers and up to two dummies, retaining only the pumpable ones. This is finite. Keep the minimum cost for each ordered pair of vertices, with auxiliary T->S. If the infinite graph has a negative cycle, it has a simple one of <=V edges; each edge then has cost <(V-1)M<=Bf since all edges cost >=-M. Replacing each by a compressed representative proves that the finite graph has a negative cycle too. The reverse implication is immediate.

If the finite graph has no negative cycle, let f be shortest distances from an artificial zero source to its vertices. Then -(V-1)M<=f<=0 and f(T)>=f(S) by T->S. For positive-loop homogeneous states set f=0 (they are not pump vertices). All differences have absolute value <=Bf. Crucially, every pumpable piece, even if not enumerated, obeys c+f(source)-f(target)>=0: if c>Bf this is automatic, otherwise use its compressed representative in the finite graph.

## 4. Explicit sufficient span

Assume no negative loop and no negative pump cycle. Define

    U=A(D-1)+b+Bf,
    R=U+w+3,
    H0=2R+w,
    L*=D G H0+2.

Partition an arbitrary word at each maximal same-gap increasing variable segment of length >=H0. Make two cuts: after its first R+w letters, and just before its last R letters. At both cuts the state is homogeneous. The path between the cuts is entirely homogeneous loops, with nonnegative cost. The pieces left between skipped regions begin with w state letters followed by R letters of the left buffer (when present), and end with R+w letters of the right buffer (when present). Pieces can overlap in w homogeneous state letters, but never in a positive core charge, since any pair common to two pieces would consist of homogeneous edges. The local path transitions are disjoint. With the terminal constant included once, the full residual is >=the sum of piece residuals plus skipped loop costs; all omitted near pairs are nonnegative. Every increasing run in each piece has at most G H0 letters: the two possible buffer ends have length <=H0 and all other segments are shorter. Fixed markers count singly.

For each piece consider its *reduced* cost, adding f(source)-f(target) to its reweighted path and near-core cost, plus mu only at T. If d>=D descents lie in the piece, each has at least D-1 other descents within outer span L*: choose a block of D successive descents containing it; successive descents are separated by an increasing run of length <=G H0. Thus P_L*>=d(D-1)/2. By (1) and the local bounds the reduced cost is >=

    d(D-2A-1)/2 - b - Bf > 0.

If d<D, the entire piece length is <=D G H0<L*, so its near core equals its full core. Suppose its reduced cost is negative. The sum of its nonnegative good-edge charges and full core is then <U, by the bounds on bad edges, terminal constant and potential differences. Each present buffer contains at least R homogeneous self-loops in its local path. Since costs are integral and R>U, neither can have positive lambda. Thus both present endpoint states are pump vertices.

We can make this piece pumpable without increasing cost. In the left buffer consider its first R letters, each with a homogeneous outgoing edge and at least w subsequent buffer letters. A letter unsafe as hypothetical earlier endpoint must give at least one unit of positive charge against a later edge; any nonzero witness must be nonhomogeneous by (i), hence is beyond this buffer. Such witnesses for distinct candidate letters use distinct earlier starts. Fewer than U letters can be unsafe because the full core is <U. Choose a safe one, delete the preceding part of this buffer, and take its first w letters as the initial state. Removed path transitions are zero loops, core cannot increase (we took a contiguous subword), and the gap state is unchanged. Choose the left dummy just below the safe first letter in its gap, sufficiently close to preserve all comparisons to nonhomogeneous edges. The right buffer works symmetrically: among its last R letters choose one with a homogeneous incoming edge and no positive charge from any earlier edge. Any nonzero witness is earlier and nonhomogeneous, with distinct later ends for distinct candidates. Delete the subsequent suffix of the buffer, move the end state to the last w letters, and take the right dummy just above the chosen letter. The safety tests still hold jointly (the buffers are separate, and dummies can be chosen sufficiently close to the corresponding endpoints). When a buffer is absent the corresponding global endpoint needs no trimming. The result is a pumpable piece with unchanged source/target and no larger cost. This contradicts the pump-graph potential inequality.

Consequently every reduced piece cost is >=0. The f terms telescope along pieces and skipped homogeneous regions (same state at the two cuts), leaving a lower bound f(T)-f(S)>=0 on J+Q_L*. This proves sufficiency and the stated explicit cutoff. The bounds are conservative; the enumeration is not claimed to be practical for large contexts or weights.

## 5. Application to the narrow positivity problem

Fix the strip and a chamber of all boundary letters needed by F and the core, including s,t for a rooted gauge. With F=MAK+H where H is any fixed integer signed one-free-block correction with anchored context, F-Q0 on the retained core is local: omitted occurrences with an external singleton depend on an interior adjacent pair, those with an external adjacent pair depend on an interior singleton, and the finite boundary seams use a first/last rank flag. For the threshold/first-root gauge the difference of the full cores telescopes over earlier starts, giving local boundary and consecutive-edge terms. For two roots the additional difference telescopes over later starts with fixed A, ending at t with D_A(t)=0; the remaining D_A(b) is local in A and context. This includes shared-edge pairs, which we allowed throughout (the actual long core excludes them for L>=3). Therefore J=F-Q satisfies the setup by increasing w to cover the longest local window and context phases. Fixed-context short exceptions are treated directly, taking L at least their maximal length; for a Mahonian F they are nonnegative. For each fixed strip, finitely many rank chambers/endpoint flags suffice. A positive decision implies the finite local shortest-path/padding compiler of A62/A51 at L*, and hence a positive integer anchored expression. A negative decision supplies a pumping obstruction for every finite span of that gauge at that strip.

This is a finite **span** decision, including the canonical full two-root gauge; the boundary strip and arbitrary larger gauge kernels remain unbounded. It does not show that Mahonianity implies a positive decision. The direct clipping strategy is already known incomplete even for some genuinely Mahonian laws (threshold-switched-clip-agent51.md); the wider cofinal gauge hierarchy is different. No catalogue recensus is necessary.

The companion finite_clip_span51.py is a diagnostic of the kernel identities, pair coercivity, deletion and buffer joining, and explicit positive/negative clip examples. The finite piece enumeration and cutoff are justified analytically above; the diagnostic is not an exhaustive enumeration at the huge theoretical bounds, nor an independent review.
