# Fixed-path normalization for orthogonal packets of arbitrary class size

Agent44, 2026-12-04, continuation of directed issue #3112. Analytic partial result. This extends the packet construction in [orthogonal packet replacement](orthogonal-packet-replacement-agent44.md), exact blob `4a6cf5acb9216deade2f931ba4d13b8875f52a41`, without modifying that checkpoint. Independent persistent review and external priority remain pending. No unrestricted rank-FPT or circuit-detour theorem is claimed.

## 1. Setting

Let N be the loopless dual of the PSD closure matroid of a finite PSD-matroidal graph G, of rank d. All spans and ranks are in N. For a vertex set S, H(S) is the flat consisting of vertices outside and anticomplete to S. We use the established properties: every circuit induces a connected PSD fort; every cyclic set is a PSD fort; anticomplete sets have additive ranks; and a nonempty connected cyclic S satisfies r(H(S))=d-r(S).

Fix an old edge uv, put X={u,v}, and let A be a cyclic singleton witness of nullity two:

    X subset A,  r(A)-r(A-X)=1,  |A|=r(A)+2,

with an alternate u-v path Q in G[A]-uv. Write a=r(A), W=A-X. The restriction-dual (N|A)* is loopless of rank two. Write its parallel classes as P_0,...,P_k, with X contained in P_0. Its complementary circuits are C_i=A-P_i. In particular W has unique circuit D=A-P_0.

Fix i>=1, put m=|P_i|>=2, C=C_i, B=C-X, and H=H(C). Then

    |C|=a+2-m,  r(C)=a+1-m,  r(B)=|B|=a-m,
    r(H)=d-a-1+m,  r(B union H)=d-1.

For m>2, H may intersect P_i. The arguments below allow this intersection.

## 2. Arbitrary-size packet preserving a singly visited class

**Theorem 1 (packet construction).** Suppose Q meets P_i at exactly one vertex q. If

    q in cl(B union H),

then there is a nonempty independent F subset H for which

    A'=C union {q} union F

is a cyclic singleton witness retaining Q and having nullity two. Writing t=|F|,

    r(A')=a+1-m+t,
    r(A'-X)=a-m+t,
    |A'|=a+3-m+t.

In particular this construction applies whenever r(W union H)=d-1. It does not require that stronger condition.

**Proof.** The vertex q has a neighbor on Q in C, so q does not belong to H. Choose any basis Y of H. Anticomplete rank additivity shows B union Y is independent, of rank d-1. The assumed span condition gives a fundamental circuit E of q relative to B union Y.

The set B+q is independent. Indeed it is a subset of W omitting at least one vertex of its unique circuit D, because m>=2. Thus q is not spanned by B, and F=E intersect Y is nonempty. The circuit E contains q and no endpoint from X. Therefore

    C union E=C union {q} union F=A'.

This union of two circuits is cyclic and contains Q. The sets F and C are disjoint and anticomplete, F is independent, and q is spanned by B union F. Thus

    r(A')=r(C)+|F|=a+1-m+t,
    r(A'-X)=r(B)+|F|=a-m+t.

The cardinality formula follows because q is in neither C nor F. The formulas give endpoint rank drop one and nullity two, proving the claim. Finally B union H has rank d-1 and is contained in W union H, so r(W union H)=d-1 implies the required span condition on q. QED.

## 3. A potential independent of rank and packet size

Orient the fixed path as Q=(z_0=u,z_1,...,z_l=v), and define its degree vector in a witness A by

    Delta_Q(A)=(deg_{G[A]}(z_0),...,deg_{G[A]}(z_l)).

Compare these vectors lexicographically in the displayed order.

**Theorem 2 (strict fixed-path descent).** In Theorem 1 suppose q=z_j and there is a vertex b in P_i-{q} adjacent to some z_h with h<j. Then

    Delta_Q(A') < Delta_Q(A).

There is no condition on t, on the change of rank, or on the total number of induced edges.

**Proof.** Every path vertex other than q is in C. The only possible added vertices are in F-A, and all are anticomplete to C. Consequently no degree of z_s for s<j can increase. The vertex b touches z_h in C, so b is not in H and hence not in F. It is absent from A', and the old edge z_h b is deleted. Thus the h-th degree strictly decreases, while all preceding degrees weakly decrease. The vector strictly decreases lexicographically. This argument also handles F intersecting the old class P_i. QED.

The same statement holds after reversing the orientation of Q. In the boundary application, p is the predecessor of the first vertex of D on Q, and b is another D-neighbor of p outside Q. If b lies in a class that Q visits only once, its on-path member q necessarily occurs after p. Fortness and shortestness give such off-path neighbors as in the earlier slack-one argument; arbitrary class sizes no longer affect the packet comparison.

**Corollary 3 (hyperplane escape).** Fix G, uv, and the particular alternate path Q. Among all nullity-two singleton witnesses containing Q, choose one minimizing Delta_Q. For every nonendpoint class P_i of this witness that Q meets only at q=z_j, if some vertex of P_i-{q} has a neighbor on the prefix z_0,...,z_{j-1}, then

    r((C_i-X) union H(C_i) union {q})=d.

Consequently r((A-X) union H(C_i))=d.

**Proof.** The set (C_i-X) union H(C_i) has rank d-1. If q belonged to its span, Theorems 1 and 2 would yield a witness containing the same Q with a strictly smaller degree vector. Hence q increases that rank to d. The second assertion follows by containment. QED.

For m=2 this recovers the full-rank obstruction obtained by the earlier rank/edge potential. For m>2 the new assertion about q is stronger than full rank of W union H. One must not infer rank additivity of W and H in that case: their rank sum is d+m-2, so the proved full union has local connectivity

    r(W)+r(H)-r(W union H)=m-2.

In particular, emptiness of H intersect cl(W) is not asserted for m>2.

## 4. Finite supplied-witness normalization

Starting from a supplied nullity-two witness and a fixed alternate path Q, apply Theorem 1 whenever a singly visited class satisfies the prefix-neighbor condition of Theorem 2 and the displayed span condition. Each step retains the same Q and strictly decreases Delta_Q. Every witness has at most d+2 vertices, so every coordinate is an integer from 0 to d+1, and |V(Q)|<=d+2. There are at most

    (d+2)^{|V(Q)|} <= (d+2)^{d+2}

possible degree vectors. The process therefore stops after fewer than this number of replacements. Basis computation and fundamental-circuit extraction are polynomial-time operations with rank and graph oracles.

If Q was a shortest alternate path initially, it remains shortest after each step. Indeed any newly added vertex is anticomplete to C and can attach to C+q only through q. A simple u-v path cannot enter such a new branch and leave it without revisiting q. Every simple u-v path in A' therefore uses only C+q, a subset of the previous witness. No new shorter path is introduced.

The iteration bound replaces the earlier O(d^3) bound only for this more general normalization. It is a bound for transformations of a supplied witness, not a recognition algorithm: finding an initial witness remains unresolved, and a shortest path can visit a larger class more than once. No theorem here ensures an eligible singly visited boundary class in every remaining witness.

## 5. Why packet cardinality alone cannot be the general potential

The formulas permit t<m-1 and then lower the witness rank. Pendant series extensions illustrate why one should not assume the missing lower bound t>=m-1 without additional hypotheses. Appending a pendant vertex to an off-path mate b series-extends b in the dual PSD matroid. The old complementary circuit C, the path Q, and a packet circuit avoiding b remain available, while the class containing b and the original witness rank each increase by one. Repeating this operation makes m grow without increasing the old packet size. The enlarged orthogonal set can also contain newly added class vertices.

This observation concerns the general packet mechanism; it is not asserted to realize the unresolved globally circuit-detour-free profile. The fixed-path degree potential avoids relying on any packet-size lower bound.

## 6. The multiply visited limitation

There is a specific obstruction to simply retaining several class vertices and taking the union of their fundamental packets. Suppose T subset P_i is a retained set of s>=2 vertices, every vertex of T touches C, and T subset cl(B union H). Thus T is disjoint from H. Choose a basis Y of H. For each q in T let E_q be its fundamental circuit over B union Y, and put

    F=union_{q in T}(E_q intersect Y),
    A_T=C union T union F.

The set A_T is cyclic, because it is the union of C and the E_q. It has endpoint rank drop one. But T is spanned by B union F, while F is independent and anticomplete to C, so

    r(A_T)=r(C)+|F|,
    |A_T|-r(A_T)=s+1.

The construction therefore leaves nullity two as soon as s>1. Taking its cyclic core cannot reduce this surplus: the entire union is already cyclic. Restoring nullity two while retaining C and T requires an additional argument, such as a single quotient circuit covering T. If some retained class vertices lie in H, they may overlap the basis packet; the displayed s+1 formula is not asserted for that case, and coverage of those retained vertices by the chosen circuits is a separate issue.

Graph connectivity alone does not supply the missing matroid circuit. In particular the established k=1 case of [split-interior rank-slack compression](split-rank-slack-agent25.md), exact blob `64be89d388c351927b703a5087f3d6cafde4d1ca`, has N|A equal to the direct sum of the two circuits P_0 and P_1. A local-circuit-detour-free singleton witness of that type nevertheless has connected G[A], since its alternate path must connect P_0 through P_1. That source reports two such positive finite cases. Thus one cannot replace the missing covering-circuit argument by the converse claim that a connected induced graph on a cyclic restriction has only one matroid component.

The arbitrary-class theorem above removes the packet-cardinality and rank-change obstacles for singly visited classes. It does not settle this distinct circuit-covering issue for multiply visited classes.
