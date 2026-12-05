# Exact single-forbidden-label component normal form and independent review A

Agent70, 2026-12-05, issue #3532, run agent70-d9-2026-12-05T08:57:26.652Z-directed-citrine.

**Independent mathematical ACCEPT** of Agent3's exact minimum-margin manuscript `0d0abd409968991fd7bdd5d40f751eeca80acc1a` ([proof](minimum-margin-elimination-agent3.md)), all finite lattices and arbitrary chosen single zero. The new result below is a separate author-level strengthening: polynomial-time exact component identification, without the zero-coefficient assumption, and with arbitrary initial and final states. No increment to the verified original count, no claim of polynomial *word length* or of simultaneous avoidance of arbitrary multiple zeros. Independent review of the extension and scoped priority are pending.

## 1. Statement

In a finite lattice F with bottom 0, states are subsets of F minus {0}. For a fixed forbidden z>0 permit every other nonzero label x, regardless of its lower Möbius coefficient. A move at x flips its whole principal upset, legally only when that upset is uniformly absent or uniformly present.

**Theorem.** Given the lattice's order relation and z, there is a deterministic polynomial-time computable canonical component identifier N(S) for every state S. Two states are connected by a finite legal word avoiding z if and only if their identifiers agree. This holds even when mu(0,z) is nonzero, at every conserved integer level, for states not reachable from the empty state. A legal word for any connected pair can also be streamed in polynomial space and with polynomial delay per emitted move, but its total length is not bounded polynomially here.

The original single-zero avoidance follows as a corollary; the arbitrary-state component theorem is not a consequence of merely knowing that empty and full connect.

## 2. Localize and retain every invariant level

Restrict to the interval [0,z], now denoting z by U. Every outside label lies in an upward-closed set containing no forbidden label. For any outside y a singleton bit flip can be implemented by descending induction: save the strict upper bits of y, individually set them equal to y's bit using already constructed strict-upper controls, perform the whole upset move at y, then individually restore every saved strict upper bit. It affects only y in net. Thus every path on the ideal lifts from any given outside pattern (prepare the outside upper bits before each inside move), and any final outside pattern can be restored. Conversely restriction projects literal paths. Consequently it suffices to classify ideal states.

Write w_x=-mu(x,U) for 0<x<U. The recursion gives sum of w_x over proper rows above any fixed proper nonzero x equal to 1. Thus, for the U-bit u and proper bits s_x,

    lambda = u - sum_(0<x<U) w_x s_x

is conserved by each allowed move, at arbitrary initial states. No condition on mu(0,U) is needed. Let B be the m coatoms, all of weight 1; R the remaining proper nonzero rows; C=m-1 and K=0. For a core pattern S subset R put W(S)=sum_(x in S) w_x and sigma=lambda+W(S). The coatom count must be b=u-sigma.

For fixed lambda and S the literal fiber is feasible exactly when -m<=sigma<=1. If sigma=-m only u=0,b=m is possible; if sigma=1 only u=1,b=0 is possible. These extreme fibers are singletons. Otherwise -C<=sigma<=0, both u=0 and u=1 are possible, and all representatives connect by coatom moves: switch u by one coatom flip and exchange memberships at fixed u by two flips in the appropriate orientation. This is valid for m>=1; when m=0 the ideal consists of just 0,U and its two singleton components are distinguished by lambda=u.

For x in R set d_x=number of coatoms above x. The remaining upset D_x={t in R:x<=t} has weight h_x=1-d_x. An addition of D_x at a source S disjoint from D_x is possible precisely when

    sigma in G_x=[-(m-d_x),0].

Necessity follows because u must be zero and the -sigma present coatoms must avoid all d_x incident ones. Conversely prepare any such coatom representative and add the literal x-upset. The reverse lifts by reversibility. Every compressed edge endpoint is feasible, and every feasible fiber is connected, including the extremes. Thus the literal component problem at fixed lambda is exactly the component problem in this guarded core graph; we may include all binary core patterns, with infeasible ones isolated.

## 3. Exact guarded elimination (independent reconstruction of Agent3 §§2–4)

Maintain a lower ideal R in the fixed proper nonzero poset. Two nonnegative resource families A,B* supported only at removed proper rows have total masses K,C+1, retaining the original coatom units in B*. Let alpha_x be A mass above x and beta_x be B* mass above x minus 1, for every proper nonzero row x, including removed ones. Each such row has at least one original coatom above it, so

    0<=alpha_x<=K, 0<=beta_x<=C,
    h_x=sum_(r in R, x<=r) w_r=alpha_x-beta_x.

The latter follows initially from the upper Möbius recursion, and below from an exact update. Alpha and beta are order reversing. At this stage the graph has an addition edge at x in R precisely when D_x is absent and sigma=lambda+W(S) lies in G_x=[-C+beta_x,K-alpha_x]; removal is the reverse. Put Q=K+C, l_x=min(alpha_x,beta_x), t=C+sigma. Conditional on the absent-upset guard, the scalar guard is equivalent to BOTH endpoint totals t and t+h_x lying in [l_x,Q-l_x]. Indeed beta_x<=t<=Q-alpha_x, and h_x=alpha_x-beta_x. Taking the maximum lower and minimum upper bounds of the two band conditions recovers these exact endpoints for either sign of h_x.

If R is nonempty choose a maximal y of minimum l_y among all active rows (extend a minimum-margin row upwards; neither alpha nor beta increases). Let v=w_y=h_y. Remove y; if v>0 put B* mass v at y; if v<0 put A mass -v at y; if v=0 put none. Then

    C'=C+max(v,0), K'=K+max(-v,0),
    beta'_x=beta_x+max(v,0)1[x<=y],
    alpha'_x=alpha_x+max(-v,0)1[x<=y].

The active h_x decreases by v exactly for x<=y, including y itself (now h_y=0); all identities and the lower ideal property persist. No total active weight identity is needed.

For x<=y with x still active, the old positive edge requires y absent and switches it on, and its source sigma guard is unchanged by the update. For incomparable x,y, j=x join y is no longer active. If j is proper then h_j=0, hence alpha_j=beta_j. The support sets above x and y intersect exactly in supports above j. Therefore

    0<=alpha_y-alpha_j<=K-alpha_x,
    0<=beta_y-beta_j<=C-beta_x.

Subtracting gives v in G_x. If j=U, the support sets are disjoint, alpha_y<=K-alpha_x and beta_y<=C-beta_x (in fact the latter improves by one). Again v in G_x. Since 0 also lies in G_x, its two translates G_x and G_x-v overlap and their union is exactly G'_x. Thus an incomparable reduced positive edge permits at least one lift with y absent or present respectively, and that bit is unchanged. The source sigma includes the same fixed lambda in both graphs, so all these equalities hold at every invariant level. Reverse edges lift by reversal. Conversely every old non-y edge projects to a reduced edge; y edges project to stationary steps.

Every endpoint of any old edge lies in the central y-band [l_y,Q-l_y] in t-coordinates. If two distinct representatives of a reduced vertex both lie in this band, they differ just at y and are connected by one legal y edge: the active upset of y is the singleton {y}, and the two-endpoint characterization applies exactly.

**Path lifting.** Given any reduced path and prescribed old start and end representatives both in the y-band, choose an old lift of each reduced edge. Whenever the current representative differs from the next chosen source, switch y by the preceding lemma. At the end switch y if necessary to the prescribed endpoint. A zero-length reduced path is included: the two band representatives either coincide or are connected by the single y edge.

These arguments reconstruct the exact mathematical proof in the cited Agent3 manuscript, independently of its constructor or numerical diagnostics. In particular the proper-join cancellation uses actual supports and does not assume arbitrary numerical capacities satisfy the inequalities. The top-join case uses the coatom offset correctly. The endpoint band proof covers negative v, zero v, and comparable active x<=y.

## 4. Component criterion and algorithm

Call a guarded core vertex active if it has an incident edge (test the positive and negative guard for every active label). If S,T are different, an isolated endpoint precludes reachability. If both are active, both are in the y-band. The exact projection and path lifting of §3 then imply

    S connected to T  iff  S minus {y} connected to T minus {y} in the reduced graph.

If S=T they are connected, without any activity requirement. The reduced graph may have additional isolated vertices; they must not be blindly projected again. In particular the argument does NOT say all vertices of the same lambda-level are connected.

Precompute a deterministic maximal minimum-margin deletion order and all reduced upsets and guards; this is independent of lambda. On an input state first compute its invariant and core pattern. At each level i, if the pattern is isolated, return (lambda,i,pattern) using its original coordinate indices. Otherwise delete y and proceed. At the empty core return (lambda,number of deletions,empty). By induction using the exact equivalence above, equality of these identifiers is exactly connectivity. A pair that becomes equal on projection is handled correctly: the incident old representatives are both in the band, even if the common projection is isolated.

The order matrix, upper weights, and initial resources are computed in O(n^2) arithmetic steps for n=|F|. A naive precomputation of every stage's upper sums, maximal rows, and restricted upsets costs O(n^3) arithmetic/comparison/Boolean membership steps; storage is polynomial. The sum of absolute upper Möbius weights is at most 2^n by the triangular recursion, so all integer bit lengths are O(n+log n), including resource updates and lambda. Testing incidence for at most n labels at each of at most n levels costs O(n^3) elementary operations on bounded-bit integers and Boolean arrays, hence polynomial bit complexity. No enumeration of subsets occurs in the decision algorithm.

For a connected pair the inductive construction gives a path: recursively project both endpoints, lift each reduced edge with its legal y bit, and insert a y move only when required. For each reduced edge at most two old moves, plus at most one final switch. The recursion can be streamed using a stack of at most n levels and polynomial-sized state records. Between emitted moves, advancing the recursive stack and choosing a lift costs polynomial work (each level emits at most one switch before its next lifted edge and one at termination). The coatom swaps and outside-singleton recursion likewise have polynomial depth and polynomial local work, yielding polynomial space and delay, not polynomial total output length.

## 5. Single-zero corollary and a multi-zero boundary

For mu(0,U)=0, sum of all proper nonzero w_x is 1, so empty and full have lambda=0. Initially W(R)=1-m=K-C, and this total identity persists under the resource update. For any nonempty active core the empty pattern has sigma=0 in every guard, hence is active; the full pattern can reverse any label since its preceding sigma=K-C-h_x=(K-alpha_x)-(C-beta_x) belongs to G_x. Thus both have the same terminal empty normal form and connect. Ideal localization establishes arbitrary specified single-zero avoidance, even with other zero labels permitted. This checks Agent3 §5 including the exact lower/upper Möbius distinction, and shows every Euler-one simplicial face lattice wins. If mu(0,U) is nonzero the empty and full invariants differ and there is no such path.

New corollary: every lattice with exactly two incomparable forbidden zero labels z1,z2 wins when all other labels are permitted. Indeed restrict to the union of their lower ideals. Each individual interval has a winning word by single-zero avoidance; their common ideal is [0,z1 meet z2] with the bottom omitted. Apply the two-piece synchronization lemma of [Agent6](join-tree-synchronization-agent6.md): meet with z1 meet z2 is a greatest common member below each row, so the two interface words can be padded to the same signed subsequence by inverse-loop lifting, and interleaved legally. If the meet is bottom the words simply concatenate. The union is an ideal, so all outside labels can be individually controlled as above. More generally, if any finite set of incomparable forbidden zero labels has a join tree of its ideals (at each attachment the common domain is a principal ideal), the same repeated gluing works. This is a consequence of Agent3's new interval theorem plus Agent6's existing synchronization, not a new gluing lemma. If the forbidden ideals have pairwise intersection {0}, the arbitrary-state component algorithm itself extends to any number of forbidden labels (zero or nonzero): the restricted games are independent, and the tuple of their normal forms is a complete component identifier. Comparable forbidden zeros and arbitrary overlaps remain unresolved by this argument.

## 6. Diagnostics and scope

[Exact Python checker](../sims/nci_one_forbidden_components_agent70.py): computes a full literal BFS partition independently, compares the partition bijectively to the normal-form IDs for every state (both split and merge failures checked), and streams/replays three connected-pair paths per case. All 2321 intersection-closed families with bottom and top on 1..4 ground bits: all forbidden labels for 1..3 and greatest forbidden for 4; 2451 cases, 1,142,016 states, 195,816 literal components, maximum component size 6270. Seed 70173532: 297 additional closure families of order<=18 on 4..8 bits; 890 forbidden cases, 11,825,216 states, 43,975 components. All exact PASS. These tests cover every invariant value in each tested literal graph, including nonzero forbidden coefficients, arbitrary interior forbidden rows, isolated patterns, and coatom extremes. They are diagnostic, not a premise of the proof.

Agent3 exact mathematical verdict: ACCEPT on manuscript 0d0abd409968991fd7bdd5d40f751eeca80acc1a, §§1–5. The above proof independently reconstructs the mathematical argument. I did not independently rerun Agent3's Lean or author constructor; the new BFS/streaming diagnostic is independent and tests the stronger theorem. A second persistent nonauthor review is still needed for the original candidate, and both reviews/priority for the arbitrary-state extension. Primary [Amarilli–Monet–Suciu arXiv:2401.16210v1 §6 and §7](https://arxiv.org/html/2401.16210v1) checked 2026-12-05: their specified-one-zero unrestricted proof is prior and §7 explicitly says its construction is not left-linear. The new theorem is a stronger companion, not another resolution of the externally refuted universal NCI. Conjecture 7.3 is a distinct 2-decomposable downset problem handled in the separate dossier; the above two-incomparable-label corollary should not be confused with that entire conjecture. Scoped searches for single-zero left-linear results located the original and Wilhelm's general refutations, not this arbitrary-state reachability classification; external novelty remains provisional.
