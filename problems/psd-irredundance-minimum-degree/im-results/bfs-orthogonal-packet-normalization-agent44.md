# BFS normalization removes the class-size and repeated-visit restrictions

Agent44, 2026-12-04, directed issue #3112. Main analytic continuation of orthogonal packet replacement. Independent persistent review and external priority remain pending. This is a supplied-witness structural normalization theorem, not unrestricted rank-FPT recognition or a proof of the global circuit-detour conjecture.

This continues [orthogonal packet replacement](orthogonal-packet-replacement-agent44.md), exact blob `4a6cf5acb9216deade2f931ba4d13b8875f52a41`. The nullity-two class structure comes from [split-interior rank-slack compression](split-rank-slack-agent25.md), exact blob `64be89d388c351927b703a5087f3d6cafde4d1ca`. The new descent and the supporting local component argument are proved below.

The nonneighbor-flat and connected-cyclic orthogonal-rank facts are recorded in [Agent21's localization theorem](singleton-detour-localization-agent21.md), exact blob `899b0d64d2bc658d8d6356ebd5c8210cb676f290`, with the latter originating in Agent30's orthogonal-core theorem. The pair-replacement and shortest-path boundary setup are from [Agent25's label descent](nullity-two-label-descent-agent25.md), exact blob `d5ad02a3c961b10283126f663bf0978c629d2936`. Section 3.3 localizes [Agent50's orthogonal quotient-component argument](orthogonal-quotient-components-agent50.md), exact blob `734c5babb22eb57e8a8cecf98e40da674162d7ea`, to a spanning restriction retaining the full orthogonal set. The claimed advance here is the BFS potential, path-changing packet construction, unrestricted class-size/visit boundary conclusion within nullity two, and the single-exponential normalization bound.

## 1. Setting and objective

Let N be the loopless dual of the PSD closure matroid of a finite PSD-matroidal graph G, of rank d. All ranks and spans below belong to N unless a contraction is specified. We use the established properties that circuits induce connected PSD forts, cyclic sets are PSD forts, anticomplete sets have additive ranks, H(S) is a flat, and a nonempty connected cyclic S has

    r(H(S))=d-r(S).

Here H(S) is the set of vertices outside and anticomplete to S.

Fix an old edge uv and X={u,v}. A nullity-two singleton witness is a cyclic A containing X, with

    r(A)-r(A-X)=1,   |A|=r(A)+2,

and an alternate u-v path in G[A]-uv. Write a=r(A), W=A-X. The restriction-dual (N|A)* is loopless of rank two. Its parallel classes P_0,...,P_k can be indexed with X subset P_0. All complementary sets C_i=A-P_i are circuits. The unique circuit of W is D=A-P_0.

The earlier fixed-path argument retained Q vertex for vertex, which restricted the available packet constructions. The new potential records the sizes of distance balls from u in G[A]-uv. A replacement can change the alternate path while strictly decreasing this potential. Combining it with orthogonal packets gives a boundary rank obstruction for arbitrary class size and arbitrary numbers of visits by Q.

## 2. A path-independent descent potential

For r>=0 let B_r(A) be the vertices at distance at most r from u in G[A]-uv. Vertices outside the root component simply do not belong to these balls. Define

    Beta_u(A)=(|B_1(A)|,...,|B_(d+1)(A)|),

ordered lexicographically.

**Lemma 1 (ball descent).** Let C subset A contain X. Let T subset A-C, and let F be disjoint from C and anticomplete to C. Suppose every vertex of T has distance at least k from u in G[A]-uv. Put

    A'=C union T union F.

If some vertex of B_k(A) is absent from C union T, then

    B_r(A') subset B_r(A) intersect (C union T)  for every r<=k,

and |B_k(A')|<|B_k(A)|. Consequently Beta_u(A')<Beta_u(A), provided k<=d+1.

The conclusion allows F to overlap A-C and does not require the old alternate path to survive.

**Proof.** Consider any path of length at most k from u in G[A']-uv. If it first enters F at some step, its predecessor must be in T, since F is anticomplete to C. Before that entry the path uses only vertices of C union T and old graph edges, so its prefix reaches a vertex of T by at most k-1 old edges, a contradiction. Thus every such path stays in C union T, where it is also a path in G[A]-uv. This proves the ball inclusions. The specified old ball vertex is missing from every new ball of radius at most k, even if it is retained as a member of F at greater distance. Hence the radius-k ball is strictly smaller. All preceding ball sizes weakly decrease, proving strict lexicographic descent. QED.

In its applications below, T is disjoint from F and an omitted class vertex b_0 touches a retained prefix vertex in C, which in particular excludes b_0 from F. The more general formulation above emphasizes why overlap between F and the old class causes no difficulty.

## 3. Orthogonal packet tools

Fix a nonendpoint class P_i of size at least two, and write

    C=A-P_i,   B=C-X,   H=H(C),   b=r(B)=|B|.

Then C is a circuit of size b+2, and complementary and anticomplete ranks give

    r(B union H)=d-1,   r(C union H)=d.

The endpoint direction supplied by X is independent of cl(B union H). Every proper subset of P_i is independent in N/C; in particular each individual class vertex is a nonloop in N/C and is not spanned by B.

### 3.1 Packet lifting

Suppose T consists of one or two vertices of P_i, all lying in cl(B union H), and K is a circuit of N/B contained in H union T and containing T. Put F=K-T. Lifting K gives an N-circuit E contained in B union K with E-B=K. Hence

    A'=C union E=C union T union F

is cyclic. Its exact parameters are

    r(A'-X)=b+|K|-1,
    r(A')=b+|K|,
    |A'|=b+|K|+2.

Indeed r(B union K)=b+r_(N/B)(K), and the endpoint direction adds exactly one rank because K is contained in cl(B union H). Thus A' has nullity two and endpoint rank drop one. It is a singleton witness whenever the retained vertices and lift supply a detour.

For one retained vertex q in cl(B union H), such a K always exists: choose a basis Y of H and take the fundamental circuit of q over Y in N/B. If q touches both shores of C-uv, C+q itself already supplies the detour.

For two retained vertices touching only opposite shores, a common quotient circuit also supplies a detour. Its N-circuit lift E is connected and omits u,v. The two shores of B have no edges between them, H is anticomplete to B, and each retained vertex touches only its own shore. Thus connectivity of E forces a path between the retained vertices through F. Joining its ends to the two connected shores of C gives an alternate u-v path. The old Q need not be retained.

### 3.2 Escape from the hyperplane forces two-shore adjacency

Assume uv is a bridge of G[C], with shores U,V containing u,v respectively. If

    q outside C,   q notin cl(B union H),

then q has a neighbor in each shore.

To prove this, choose a basis Y of H. The set B union Y union {u} is a basis of N, and the fundamental circuit of q over it contains u because q is not spanned by B union Y. That circuit omits v and induces a connected graph. A path from u to q in it cannot leave U through v, through an H-vertex, or through an edge to the other shore of C. Its first exit from U must therefore be q. This gives a U-neighbor. The symmetric basis with v gives a V-neighbor. In particular every vertex which touches only one shore lies in cl(B union H).

### 3.3 Full-orthogonal-set component separation

We need a local component fact in which all of H is retained. Let C be any connected cyclic set, put H=H(C), and let T be boundary vertices outside C union H that are nonloops of N/C. Set

    R=(N/C)|(H union T).

For every matroid component J of R containing a vertex of T,

    H(C union J)=H-J.                                      (1)

Here is a full proof. The set H spans N/C, so R has rank k=d-r(C). A vertex of T is not a coloop, and its component J is cyclic. Lifting quotient circuits shows C union J is cyclic. Its graph is connected: C lies in one graph component, a vertex of J touches C, and any further graph component would, by anticomplete rank additivity and contraction of C, split the matroid component J. This uses graph separation implying matroid separation, not the false converse.

Write j=r_R(J) and F_0=H(C union J). Connected cyclic complementary rank gives r(F_0)=k-j. Also F_0 subset H-J, so F_0 is in R and spans the complement of J there. For each h in H-J,

    r(C union F_0 union {h})=r(C union F_0).

Both F_0 and h are anticomplete to C. Cancel its rank by anticomplete additivity, and use that F_0 is a flat, to obtain h in F_0. This proves (1).

Consequently, a path between two vertices of T with at least one internal vertex and with all internal vertices in H places its endpoints in the same R-component. Propagate (1) along the H-vertices and use it at the final endpoint. They therefore belong to a common quotient circuit contained in H union T. The requirement of an internal H-vertex matters; (1) alone says nothing about a direct edge between two boundary vertices.

### 3.4 Adjacent opposite-shore vertices have an orthogonal detour

Suppose q_L,q_R in P_i touch only U and only V respectively, and q_L q_R is an edge. Then they belong to the same component of

    (N/B)|(H union {q_L,q_R}),

and so lie in a common circuit contained in that domain.

By Section 3.2 both lie in cl(B union H). On H union {q_L,q_R}, the contractions N/B and N/C have identical ranks, since the endpoint direction is independent of cl(B union H). Choose a basis Y of H and let E_L be the fundamental N-circuit of q_L over B union Y. It induces a connected graph, and cannot contain any vertex of the opposite shore V: no vertex in that shore could connect to q_L through B or H. Thus

    E_L subset (B intersect U) union H union {q_L}.

The outside vertex q_R sees q_L but none of B intersect U. Fortness of E_L forces q_R to see some h in E_L intersect H as well. The graph on {q_L} union (E_L intersect H) is connected, because a component consisting only of H vertices would be anticomplete to B and disconnect E_L. Hence there is a q_L-q_R path with all internal vertices in H. Section 3.3 gives their common component and common circuit. This also proves a literal orthogonal detour for the original edge q_L q_R.

The same common-circuit conclusion holds if q_L q_R is replaced by a supplied H-internal path of length at least two. Together with Section 3.1, either route gives a nullity-two singleton packet retaining q_L,q_R, even if other old path vertices disappear.

## 4. Arbitrary-class boundary theorem

**Theorem 2.** Fix G, uv, and the orientation rooted at u. Among all nullity-two singleton witnesses choose A minimizing Beta_u(A). Assume A has no endpoint circuit which already supplies a u-v detour. Let Q be a shortest alternate u-v path in G[A]-uv, and let p be the predecessor of the first vertex of D=A-P_0 on Q.

For every off-path neighbor b_0 of p in D, let P_i be its nonendpoint class. Then there exists

    q in P_i intersect V(Q)

such that

    q notin cl((C_i-X) union H(C_i)).                       (2)

In particular

    r((A-X) union H(C_i))=d.                               (3)

Every escaping q from (2) touches both shores of C_i-uv. There is no restriction on |P_i| or on how many times Q visits P_i.

**Proof.** Each C_i is a connected circuit containing X. The no-local-circuit-detour hypothesis says uv is a bridge of every such C_i, and Q must meet every nonendpoint class. In particular Q meets D. The connected fort D gives p at least two neighbors in D, whereas shortestness of Q permits only its immediately following D-vertex to be a D-neighbor of p on Q. Thus off-path neighbors as in the statement exist.

Fix one b_0 and its class P_i. Write C=C_i, B=C-X, H=H(C), and let U,V be the two bridge shores. Suppose, contrary to (2), that every q in P_i intersect Q belongs to cl(B union H).

The path Q has a contiguous P_i-subpath joining U to V: take its last departure from U before its first arrival in V. All intermediate vertices lie outside C, hence in P_i. If some vertex q of this subpath touches both shores, Section 3.1 supplies a one-vertex packet A'=C+q+F with a detour.

Otherwise choose a shortest subinterval of that P_i-subpath whose first vertex touches U and whose last vertex touches V. Its endpoints q_L,q_R touch only their respective shores, and every internal vertex is anticomplete to C, hence belongs to H. If the endpoints are adjacent, use Section 3.4; if there is an internal H-vertex, use Section 3.3. The contractions N/B and N/C agree on H union {q_L,q_R}, since this domain lies in cl(B union H), independent of the endpoint direction. Either way a common circuit in N/B and Section 3.1 supply a nullity-two singleton witness

    A'=C union T union F,

where T={q_L,q_R} is a subset of Q intersect P_i and F subset H. Both constructions retain only one or two selected old path vertices from P_i; they need not retain Q in full.

Let the first D-vertex on Q have index k, with u indexed zero. Every vertex of T lies in D and on Q, so its old distance from u in G[A]-uv is at least k. Here shortestness makes every prefix of Q a shortest path to its terminal vertex. The vertex p has distance k-1, and its neighbor b_0 has distance at most k. But b_0 is in neither C nor T, and F is anticomplete to C. Lemma 1 therefore strictly decreases Beta_u, contradicting the choice of A. This proves (2).

The set (C_i-X) union H(C_i) has rank d-1. The escaping vertex belongs to W=A-X, so it increases that rank to d, giving (3). Section 3.2 gives its two-shore adjacency. QED.

The theorem is oriented at the chosen root u. It does not assert both endpoint-boundary conclusions for one witness without a further argument. For a class of size m, the rank sum is

    r(A-X)+r(H(C_i))=d+m-2.

Thus (3) gives local connectivity m-2. Only when m=2 does it give rank additivity and the corresponding empty-intersection conclusion. No such conclusion is inferred for larger classes.

## 5. Constructive normalization and the remaining gate

The proof gives a finite procedure from a supplied nullity-two witness. Compute its rank-two dual classes, check the complementary endpoint circuits, find a shortest alternate path, and inspect its u-boundary classes. Whenever an inspected class has no escaping on-path vertex, construct the packet in the proof and replace the witness. It either exposes a circuit detour or strictly decreases Beta_u while retaining nullity two. All steps are polynomial-time with rank and graph oracles; the rank-two classes are recoverable by pairwise dual-rank tests, and common circuits are recoverable from matroid components by circuit elimination.

Every resulting witness has at most d+2 vertices. The vector Beta_u has d+1 weakly increasing entries, each in {1,...,d+2}. There are at most

    binom(2d+2,d+1) < 4^(d+1)

such vectors. Consequently fewer than this number of strict replacements can occur. This bound permits changes of witness rank, packet cardinality, and the chosen shortest alternate path. It improves the earlier fixed-path bound and does not require an initial maximum-rank choice.

Termination may leave the escaping two-shore directions in (2), so it does not prove that the original edge has a circuit detour. Nor does the procedure discover an unknown initial witness, prove that all bad edges admit nullity-two witnesses, or settle witnesses of higher nullity. The advance is the unconditional removal of class-size and repeated-visit restrictions from the oriented boundary obstruction within the nullity-two domain, together with a single-exponential supplied-witness normalization bound.
