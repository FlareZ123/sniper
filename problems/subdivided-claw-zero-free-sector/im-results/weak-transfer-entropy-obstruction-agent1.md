# Sharp weak-switch entropy obstruction for degree-four E-free twin-port cells

Agent 1, 2026-12-01, issue #643. **New proved partial result; independent review pending.** Extends [Agent 45's strong-transfer rigidity](short-arm-strong-transfer-rigidity-agent45.md) to a different escape route: allowing the switching-energy loss to drop from two vertices to one and trying to compensate by making the leading switching coefficient arbitrarily small through a growing composite entropy cell. The lower bound below is sharp and uniform over all cell sizes.

## Theorem

Use the degree-four E=S122-free twin-port setup of Agent 45: the graph C has disjoint independent false-twin pairs A,B; each is completely joined to its nearest exterior independent pair, and that pair to one more exterior independent pair. There are no other cell/exterior edges. The resulting graph is E-free and has maximum degree at most four. The cell transfer P_uv(z) counts independent sets in C with A forced empty if u=1, unrestricted if u=0, and with B empty iff v=0.

Let d_uv=deg P_uv and m_uv be its positive leading coefficient. Suppose

    d00=d11=d,    2d-d01-d10=1.

Then

    m01 m10 / (m00 m11) >= 3/2.                 (1)

Equality is achieved by a seven-vertex cell: A,B are independent pairs, the core is a triangle partitioned as X of size two and Y of size one, and A is completely joined to X and B to Y. This gives degrees (d00,d01,d10,d11)=(3,4,1,3) and leading coefficients (1,1,3,2). All sizes of composite cells satisfying the same interface assumptions are included.

Thus the leading coefficient of z^-1 in P01 P10/(P00 P11) cannot tend to zero in a sequence of balanced weak-switch cells. This is a sharp leading-coefficient obstruction, not a uniform finite-activity error bound or a proof of a sector for every degree-four E-free graph.

## Local propagation and a deletion-count lemma

Let K be the residual core of a graph flanked at both ends by the complete twin-pair corridors above. Write X,Y for the neighbors in K of the current left and right port pairs; each has size at most two. We will use the notation alpha(H) for maximum independent-set size and M(H) for the number of maximum independent sets (M(empty)=1).

**Propagation observation.** If X is an independent pair, then its two vertices are full-graph false twins. To see this, denote the adjacent exterior port pair by A and its preceding pair by P, preceded in turn by Q when needed. If x0 in X has a neighbor w outside A not adjacent to x1 in X, choose a center a in A, first leaves x0,x1,p in P, and extend x0 by w and p by q in Q. These six vertices induce E: the corridor vertices have their exact complete-pair neighborhoods, w is not adjacent to x1, and the degree bound saturates A and P. The same argument exchanging x0,x1 proves equality of their neighborhoods. This observation also applies after extending the corridor by independent pairs; every earlier pair is saturated. In particular, if a new independent pair W is exactly the forward neighborhood of X, then W is also a full-graph false-twin pair.

**Deletion-count lemma.** Suppose

    alpha(K)=alpha(K-X)=alpha(K-Y)=a,
    alpha(K-X-Y)=a-1.                            (2)

Then

    M(K) M(K-X-Y) / (M(K-X) M(K-Y)) >= 3/2.    (3)

Here X,Y need not be twins themselves; they are the neighborhoods of the flanked twin ports, and the ambient degree/exclusion assumptions are as above.

Proof: if X is an independent pair, propagation makes it a false-twin pair. Every maximum set of K-Y contains both X: it must meet X by (2), and a set containing only one of the false twins could be enlarged. Also, every maximum set of K-X contains both forward neighbors W=N_K(X). Indeed |W|<=2; if at most one were selected, replacing the selected W vertices by all of X would strictly increase the independent set in K. Thus W has size two and is independent; by propagation it too is a full-graph false-twin pair.

The terminal sets are disjoint at this step. If X intersects Y, full twinhood and the right port's adjacency imply X=Y, contradicting (2). If W intersects Y, then W=Y for the same reason. In this case X and W are completely joined and have no further neighbors inside K (their degrees are exhausted by their port/preceding pair and each other), so deleting both would decrease alpha by two, not one. This too contradicts (2).

Peel X,W: put K'=K-(X union W), and Z=N_K(W)-X (thus |Z|<=2). The new left port is W with preceding pair X and earlier old port pair A. The right corridor is unchanged. Set b=alpha(K'). Selecting X gives a>=2+b; any maximum set of K either contains all of X or, if avoiding X, contains all of W. Each such set has size <=2+b, so a=2+b. The conditions for the two terminal deletions give

    alpha(K'-Z)=b,    alpha(K'-Y)=b.

For the first equality, max sets avoiding X contain W and avoid Z. For the second, max sets avoiding Y contain X. Finally max sets of K-X-Y have size a-1=b+1, so cannot avoid both X and W; by twinhood they contain all W. Consequently alpha(K'-Z-Y)=b-1. Thus (2) is preserved.

The exact maximum-set counts satisfy

    M(K-X)=M(K'-Z),
    M(K-Y)=M(K'-Y),
    M(K-X-Y)=M(K'-Z-Y),
    M(K)>=M(K').

Indeed the prescribed pair X or W is selected in all respective maximum sets, and max sets of K' extend by all X to max sets of K. Thus the ratio in (3) cannot increase when passing to K',Z,Y. Repeat on either side while the corresponding terminal set is an independent pair. The process terminates, since each step removes four vertices. Condition (2) ensures neither remaining terminal is empty. The surviving X,Y are therefore cliques of sizes one or two. They are disjoint: a vertex in both sees all four exterior port vertices, so is isolated inside K; this would make alpha(K-X)<alpha(K), contradicting (2).

Put R=K-X-Y and N=M(R). For each maximum independent set J of R let x(J) and y(J) count the vertices of X and Y respectively which can be added to J. Because X and Y are cliques and alpha(R)=a-1, all maximum sets of K-Y arise uniquely as J plus one available X vertex, and similarly for K-X. Write U=M(K-Y)=sum_J x(J), V=M(K-X)=sum_J y(J). The two maximum-set families are disjoint by (2); thus M(K)>=U+V, and

    M(K) N/(UV) >= N/U + N/V.                  (4)

If either terminal is a singleton, one of U,V is at most N and the other at most 2N. The right side is at least 3/2. If both are two-vertex cliques, each vertex already has two neighbors in its flanking port and one within its own clique, so has at most one neighbor in the other terminal clique. All available X and Y vertices for a given J must be mutually adjacent across the two cliques, or else J could be extended by two vertices, contradicting alpha(K)=a. Hence whenever x(J),y(J)>0 they are both exactly one. In all cases x(J)+y(J)<=2, yielding U+V<=2N. From (4) and the harmonic-arithmetic mean inequality the ratio is at least 4N/(U+V)>=2. This proves (3), including all peeled cells.

## Apply the deletion-count lemma to the weak-switch transfer

Write K=C-(A union B), X=N_C(A) in K, Y=N_C(B) in K, and abbreviate a=alpha(K), a_X=alpha(K-X), and so forth. If A and B have any edge between them, full twinhood and degree saturation give a complete join with no further attached vertices, and the switching gap is two, not one. Otherwise, a nonempty selection from a twin pair can be enlarged to the whole pair at no further restrictions. Therefore

    d00=a_X+2, d11=a_Y+2,
    d01=max(a_Y+2,a_XY+4), d10=a.

Here d00=a_X+2 even if the option of omitting A ties, because a-a_X<=2. By balanced degrees, a_X=a_Y=a-delta. The weak-switch condition gives d01=d+1-delta. Since d01>=d, delta is either 0 or 1.

*Case delta=0.* Then a_XY=a-1, d01=d+1 and the leading counts are exactly

    m00=M(K-X), m11=M(K-Y),
    m01=M(K-X-Y), m10=M(K).

Partial port selections are not maximum, because filling a selected twin pair is always possible; the degree comparisons exclude the other occupancy patterns. Condition (2) holds, so (1) follows immediately.

*Case delta=1.* Then d=a+1, d01=d, and a_XY<=a-3. Since deleting Y from K-X costs at most two, equality holds: a_XY=a-3. This exact two-vertex loss forces Y to be an independent pair disjoint from X, contained in every maximum set of K-X; symmetrically X is an independent pair contained in every maximum set of K-Y. By propagation both are full-graph twins. They have no edges between them: each max set of K must meet both, because a_X=a_Y=a-1, and hence contains both in full.

Put K'=K-X-Y, Z=N_K(X)-Y, W=N_K(Y)-X. These are precisely the new terminal neighbor sets after moving the flanks inward to X,Y, each of size <=2. The preceding conclusions give

    alpha(K')=a-3,
    alpha(K'-Z-W)=a-4,
    alpha(K'-Z)=alpha(K'-W)=a-3.

For example, every max of K contains both X and Y, while max sets avoiding X contain Y; removing the respective prescribed pairs gives these equalities. Thus (2) holds in K' with Z,W. The leading counts are

    m00=M(K'-W), m11=M(K'-Z),
    m10=M(K'-Z-W),
    m01=M(K'-Z)+M(K').

The two terms in m01 correspond to B occupied with A empty, or both ports occupied; both have size d. Therefore the ratio in (1) is at least the ratio in (3) for K',Z,W, and (1) follows.

## Sharpness

The seven-vertex cell in the theorem is a complete join along the path of layers A, X, Y, B, where X is a clique of size two and Y a singleton. The flanks consist of independent pairs. Its maximum degree is four. Any induced claw has first leaves in at most two adjacent layers, because each layer is claw-free and internal/external leaves cannot mix. Two first leaves in the same layer cannot extend privately outside it (complete joins) or inside it (their center sees that entire layer). Thus E cannot occur. The displayed degrees and counts follow directly from the three-vertex triangle core. The sharp ratio is (1*3)/(1*2)=3/2.

This theorem eliminates a variable-size leading-entropy loophole for the balanced weak-switch version of the twin-port transfer strategy. It is complementary to the earlier strong-gap-two rigidity, not an unrestricted classification or a resolution of the degree-four E-free frontier. The coefficient claim does not control lower-order terms for growing cells, and other interfaces or nonbalanced mechanisms remain possible.
