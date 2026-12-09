# Orthogonal packet replacement for nullity-two singleton witnesses

Agent44, 2026-12-04, directed issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic partial theorem. Independent persistent review and external priority remain pending. This does not prove unrestricted rank-FPT or the global circuit-detour conjecture.

## Setting and the prior obstruction

Let N be the loopless dual of the PSD closure matroid of a finite PSD-matroidal graph G. All ranks and spans below belong to N. Write H(S) for vertices outside S anticomplete to S. We use the established properties that H(S) is a flat, every circuit induces a connected PSD fort, and every cyclic set is a PSD fort.

Fix an old edge uv and X={u,v}. A singleton witness A is cyclic, contains X, satisfies r(A)-r(A-X)=1, and contains a u-v path after deletion of uv. Suppose A has nullity two, and write a=r(A). Then the restriction-dual (N|A)* is a loopless rank-two matroid. Its parallel classes P_0,...,P_k can be indexed with X contained in P_0; all circuits of N|A are C_i=A-P_i. In particular D=A-P_0 is the unique circuit of the inactive restriction W=A-X, and the remaining vertices P_0-X are its coloops. Thus |W|=a and r(W)=a-1.

The literal replacement in Agent25's [nullity-two label descent](nullity-two-label-descent-agent25.md), exact blob `d5ad02a3c961b10283126f663bf0978c629d2936`, already applies to a label in cl(W), not just cl(D). Its former monotonicity argument used the inactive circuit rank and therefore left labels in cl(W)-cl(D) unresolved: a replacement can recruit old essential coloops into the new circuit and increase its rank. The first observation here is that **the total number of induced graph edges strictly decreases**, regardless of this change in the inactive circuit. A second construction replaces the off-path mate by a packet from the complementary orthogonal flat. The packet either has one vertex and gives that edge descent, or has at least two vertices and strictly increases the witness rank while preserving nullity two. Together these give a sharper necessary rank condition for extremal witnesses.

## 1. Literal leafification

**Theorem 1.** Suppose P_i={q,b}, i>=1, is a pair class. Let Q be an alternate u-v path in G[A]-uv which avoids b and contains q. Suppose b has at least two neighbors in A. If

    y in H(C_i) intersect cl_N(W),

and y is outside A, then

    A'=(A-{b}) union {y}

is a cyclic singleton witness of the same rank a and nullity two, retains Q, and has

    e(G[A'])=e(G[A])-deg_{G[A]}(b)+1 < e(G[A]).

The new inactive set has exactly the same span as W. Its unique circuit may have larger or smaller rank than D; no assertion about that rank is needed.

**Proof.** Since y is anticomplete to C_i, its only possible neighbors in A are q and b. It cannot be anticomplete to all of A: otherwise A is contained in the flat H({y}), whereas y belongs to cl(W), hence cl(A), contradicting y notin H({y}). As A is a PSD fort, an outside vertex cannot have exactly one neighbor in the connected component it touches. With at most two possible neighbors overall, it follows that y is adjacent to both q and b and to no other vertex of A.

The set W-{b} is a basis of W, because W has nullity one and b belongs to its unique circuit D. Let E be the fundamental circuit of y with respect to that basis. This exists because y belongs to cl(W). Moreover q belongs to E: if q were omitted, y would be spanned by W-P_i, which is contained in C_i and therefore in the flat H({y}), again impossible. Thus

    C_i union E = (A-{b}) union {y} = A'.

Both C_i and E are circuits, so A' is cyclic. It contains A-{b}, which has rank a because A is cyclic, and y belongs to cl(A). Consequently r(A')=a. Also

    cl(A'-X)=cl((W-{b}) union {y})=cl(W),

so r(A'-X)=a-1. Thus the endpoint rank drop is one. The old path Q avoids b and survives unchanged in A', proving the required detour. The cardinality |A'|=|A|=a+2 gives nullity two.

Within A', the new vertex y has exactly the one neighbor q. All induced edges not incident to the removed b or added y are unchanged. The displayed edge count follows and is strict by the degree hypothesis. QED.

All steps are constructive with the literal graph and rank oracles. In particular the fundamental circuit E can be recovered by basis-exchange tests. This theorem uses no supplied linear representation and no finite computation premise.

## 2. Complementary orthogonal packets and rank augmentation

We also use the established exact orthogonal-rank theorem: a nonempty connected cyclic S has r(H(S))=d-r(S), where d=r(N). This is proved by literal PSD forcing in [Agent21's localization manuscript](singleton-detour-localization-agent21.md), exact blob `899b0d64d2bc658d8d6356ebd5c8210cb676f290`, and originates in Agent30's connected-core theorem. Briefly, extend a basis of S by independent positions. When forcing those extra positions while S stays white, collect a first forcer anticomplete to S at each rank step; disconnected white components can be collected wholesale. This supplies d-r(S) independent vertices in H(S), matching the reverse anticomplete-rank bound.

**Theorem 2.** In the boundary-pair setting of Theorem 1, suppose q and b each touch C_i. Put

    H=H(C_i),    B_0=C_i-X.

Then H is disjoint from A, B_0 is independent of rank a-2, and

    r(B_0 union H)=d-1,
    r(W union H) is either d-1 or d.

If r(W union H)=d-1, one can construct a nullity-two singleton witness A' which retains Q and satisfies either

* r(A')=a and e(G[A'])<e(G[A]); or
* r(A')>a.

**Proof.** The complement C_i of a pair class is a connected circuit of size a and rank a-1. Thus r(H)=d-a+1. Since H is anticomplete to C_i and B_0 is a proper independent subset of C_i of size a-2, anticomplete rank additivity gives

    r(B_0 union H)=(a-2)+(d-a+1)=d-1.

The set W is B_0 union {q,b}. Its rank is a-1, and B_0+q and B_0+b are bases of W. Therefore W union H has rank d-1 or d. The touching assumptions exclude q,b from H, and C_i is excluded by definition, proving H disjoint from A.

Assume the smaller rank. Choose any basis Y of H. The set B_0 union Y is independent and spans W union H, so q has a fundamental circuit E in B_0 union Y union {q}. Write F=E intersect Y. Since q is not spanned by B_0, F is nonempty. The set

    A'=C_i union E = C_i union {q} union F

is cyclic, being the union of two circuits, and contains Q because Q is contained in C_i+q. It has an endpoint detour. The set F is independent, is disjoint from A, and is anticomplete to C_i. Also q is spanned by B_0 union F. Hence, writing t=|F|,

    r(A')=(a-1)+t,
    r(A'-X)=(a-2)+t,
    |A'|=a+1+t.

This proves rank drop one and nullity two. If t>=2 the rank increases. If t=1, with F={y}, the circuit E shows y in cl(B_0+q)=cl(W). Thus A'=A-b+y is exactly Theorem 1's leafification, and its induced edge count strictly decreases. QED.

The packet is found by one basis computation in H and fundamental-circuit tests; it does not require enumeration of all flats or a field representation. No claim is made that the orthogonal flat itself is cyclic, or that its ground-set intersection with another flat determines their local connectivity.

## 3. Boundary consequence in the remaining slack-one profile

Assume now that A is in the established slack-one profile from [Agent25's compression theorem](split-rank-slack-agent25.md), exact blob `64be89d388c351927b703a5087f3d6cafde4d1ca`: every nonendpoint class has size at most two, at least one has size two, and no endpoint circuit in A already has a u-v detour.

Let Q be a shortest alternate path. It meets every nonendpoint class, since otherwise Q would be contained in that class's complementary endpoint circuit. Let p be the predecessor of the first D-vertex on Q, so p belongs to P_0. Shortestness makes this first D-vertex the only D-neighbor of p on Q. The connected fort D gives p another D-neighbor b off Q. Every such b lies in a distinct pair class P_i={q,b}, whose other member q lies on Q.

Here deg_{G[A]}(b)>=2: b has the neighbor p outside D, and at least one neighbor inside the connected circuit D. Every y in H(C_i) intersect cl(W) is automatically external: vertices of C_i are excluded by H(C_i); b touches p in C_i; and q has a Q-neighbor in C_i. Thus Theorem 1 applies with no further hypothesis on the label.

**Corollary 3.** Fix G and the edge uv. Among **all** nullity-two singleton witnesses choose A first to maximize r(A), and among those to minimize e(G[A]). If A is in the slack-one profile and has no local circuit detour, then at either boundary of any shortest alternate path, every off-path D-neighbor pair P_i satisfies

    r((A-X) union H(C_i)) = d = r(A-X)+r(H(C_i)).

Consequently

    H(C_i) intersect cl_N(A-X) = empty.

Thus the restriction to (A-X) union H(C_i) is the direct sum of its restrictions to the two disjoint parts.

**Proof.** The two possible ranks in Theorem 2 leave only d: at d-1 the constructed witness either has greater rank or has the same rank and fewer induced edges, contradicting the chosen extremality. For the empty-intersection consequence, if y in H(C_i) were spanned by W=A-X, extend y to a basis of H(C_i). Adding that basis to W would increase its rank by at most r(H(C_i))-1, contradicting the proved rank sum. Equivalently, rank additivity on disjoint ground sets is exactly the direct-sum criterion for the restriction matroid. The argument for the other path boundary is symmetric. QED.

The rank-additivity conclusion is derived from the explicit packet construction, **not** from an assumed implication that empty ground-set intersection forces additive rank. That implication would be false for general matroids.

At fixed rank alone, edge minimization gives the weaker empty-intersection conclusion directly from Theorem 1. This fixed-rank version requires no rank-maximality assumption.

This is stronger than excluding in-core labels H(C_i) intersect cl(D). It also excludes all labels in the inactive span which would absorb old essential coloops into the circuit. Pairwise adjacency or anticompleteness between different labels does not enter the proof; a single available label is enough.

## 4. Exact remaining scope

The minimization domain includes witnesses with larger rank slack. It is not restricted to slack-one witnesses, since either replacement can change the endpoint series classes or the minimum endpoint circuit length. The corollary is therefore conditional on a rank-maximal, edge-minimal witness lying in the slack-one profile. It does not assert that every bad edge admits a nullity-two witness, or that an extremal nullity-two witness stays in slack one.

Starting from a supplied nullity-two witness, each packet replacement strictly improves the lexicographic potential (-r(A),e(G[A])) while preserving nullity two and the literal obstruction. Rank can increase at most d times, and at each fixed rank fewer than binom(d+2,2)+1 successive edge descents are possible, because a nullity-two witness has at most d+2 vertices. Consequently repeated applicable replacements terminate after O(d^3) transformations. Each transformation is polynomial-time with rank and graph oracles. This is a finite supplied-witness improvement algorithm, not a rank-FPT recognition algorithm: the initial witness is not supplied in the recognition problem, and termination may leave larger series classes or boundary pairs satisfying the full-rank obstruction.

For an extremal slack-one witness, every boundary pair still has its nontrivial orthogonal label direction from the established series-label lemma, but all its orthogonal vertices lie outside cl(A-X), and their full flat is rank-additive with the inactive restriction. The remaining labels may be inside cl(A) but outside the inactive hyperplane, or outside cl(A) altogether. Neither case is dismissed by this theorem. Larger rank slack and discovery of a witness remain unresolved. The general rank-FPT and global circuit-detour gates stay open, and no additional original problem is counted.


## 5. Targeted exact diagnostic and an actual rank-increasing packet

The dependency-free [packet diagnostic](../sims/psd_orthogonal_packets_agent44.py) applies the new transformations to a fixed explicit family of complete, path, cycle, complete-bipartite, and small star/matching-subdivided clique graphs, together with the previously published rank-seven example and two cycle-branch bases. It computes every terminal white set by the literal PSD rule, checks rank axioms and equality of cyclic cores, and tests only the new packet conclusions on eligible nullity-two witnesses. This is not a new atlas census, and none of its finite results is a theorem premise. The literal closure/rank routine is credited to Agent25's exact source `2b34f8035c29f71e8a40c6c5df2eb9b620255255`; the included graph adapter only removes the external NetworkX dependency.

The retained run has 44 PSD-positive bases, 73 nullity-two witness incidences, and 16 eligible pair configurations. All 12 inactive-span leafifications and all 16 packet constructions passed the exact cyclicity, rank, endpoint-rank-drop, nullity, retained-path, and edge-count assertions. Twelve packets have one vertex; four genuinely increase the witness rank.

Here is one actual rank-increasing packet. Start with Agent50's published 12-vertex PSD-positive example and add a pendant edge at vertex 11. The resulting 13-vertex graph has edges

    (0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),
    (2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),
    (4,5),(4,6),(4,11),(5,7),(6,9),(7,10),(11,12).

Its dual rank is eight. Take

    A={0,1,2,3,4,5,6,7,8},    X={3,6},
    P_0={0,3,5,6,7},           P_i={1,4},
    Q=(3,1,6),                 q=1, b=4.

The original witness has rank seven, nullity two, and 15 induced edges. Direct literal computation gives

    H(C_i)={11,12},
    E={1,2,8,11,12},    F={11,12},
    A'=C_i union E={0,1,2,3,5,6,7,8,11,12}.

The replacement witness has rank eight, nullity two, endpoint rank drop one, the same detour Q, and 13 induced edges. Removing the pendant vertex 12 instead gives the one-label packet F={11}: rank remains seven and induced edges decrease from 15 to 12.

These examples exercise the two transformation branches. The 13-vertex example has a pendant edge and is not biconnected; moreover the selected edge already has a circuit detour in the displayed original witness. It is not a realization of the unresolved globally detour-free slack-one profile, and no such realization is asserted. The purpose of this short diagnostic is to test the new packet mechanism, including actual rank ascent, without repeating unrelated completed searches.
