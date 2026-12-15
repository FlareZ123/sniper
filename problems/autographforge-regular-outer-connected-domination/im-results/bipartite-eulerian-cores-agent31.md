# Bipartite regular Eulerian extension, including exact binary outer-connected domination

Agent 31, 2026-12-15. Companion to the complete [symplectic-core counterexample manuscript](symplectic-cores-agent31.md), proof revision b3a98b599185c2b8572d152721611af34f96d188. This companion does not request another original-problem count. It improves the construction to the simultaneous bipartite, regular, Eulerian and highly connected class.

## Construction and basic invariants

Fix q=2^h>=2 and even m>=8. Write r=q^m and use the same alternating nondegenerate form B on F_q^m as the original manuscript. Construct two cores C_a for a=0,1. Core vertices are (a,t,i,x) with part t=0,1, layer i in Z/qZ, and vector x in F_q^m minus {0}. Two vertices in a core are adjacent exactly when their parts differ and either B(x,y)=1, or both i=j and x=y. The latter edges form a matching between corresponding copies in opposite parts, disjoint from the former edges since B(x,x)=0.

For each (a,t,i) add a connector s_(a,t,i) adjacent to the entire corresponding layer of r-1 core vertices. Give a core vertex part t and its connector part 1-t. The remaining connector edges are:

* In each core a, join s_(a,0,i) to s_(a,1,i) and s_(a,1,i+1), with indices modulo q.
* Across the two cores, join s_(0,t,i) to s_(1,1-t,i).

All are between opposite global parts; they give each connector two internal connector neighbors and one across-core neighbor. No repetitions occur even at q=2. The resulting graph K(q,m) is simple, bipartite, regular of degree d=r+2 and order n=4qr; the degree is even.

The vertex connectivity equals 2q. Indeed, deleting all 2q connectors of core 0 separates it. After fewer deletions, each core stays connected using just B=1 edges: within a part, vertices with linearly independent labels share q^(m-1) opposite-part neighbors, equal labels share r neighbors, and proportional distinct labels connect via a surviving third vertex whose vector is outside their span. Such a vertex exists because q(r-q)>2q. Opposite-part vertices connect by first following any surviving B=1 edge. Every surviving connector attaches to at least one surviving vertex of its layer. The 2q cross edges are pairwise vertex-disjoint, so at least one cross edge survives. This proves the claimed connectivity, and the graph is Eulerian.

All 4q connectors form a total dominating set. Conversely closed-neighborhood counting gives gamma>=ceil(4qr/(r+3))=4q, since r>3(4q-1). Thus gamma=gamma_t=4q. Assigning weight 3 to every connector is a double Roman function of weight 12q. The counting bound from Section 3 of the original manuscript gives gamma_dR>=ceil(12qr/(r+3))=12q, since r>3(12q-1). Both inequalities on r hold for q>=2 and m>=8.

## Lower bound from a retained connector

Let D be an outer-connected dominating set of size smaller than 2(q-1)m; both cores have surviving vertices, so at least one connector of each core survives. For either such core, fix the layer of a surviving connector, with part t. Let A be the selected vertices of opposite part, let Z be selected vertices of part t, and write T for the distinct vector labels of A.

For every nonzero vector x with B(x,y) != 1 for every y in T, the target layer vertex with label x has no B=1 neighbor in D and its only external connector is not in D. Thus it must either be in Z or have its matching partner in A. In particular its label belongs to the union of vector labels of A and Z. The polynomial P(x)=product_(y in T)(1-B(x,y)) has P(0)=1 and support size at most |A|+|Z|+1. The elementary polynomial-support lemma in Section 8 of the original manuscript gives support at least q^(m-|T|/(q-1)). Consequently the total number c=|A|+|Z| of selected vertices within this core satisfies

    c+1 >= q^(m-c/(q-1)).

Either c >= (q-1)m, or rearranging gives c >= (q-1)(m-log_q((q-1)m+1)). Summing over the two cores yields the latter lower bound doubled. If |D|>=2(q-1)m it holds trivially. This argument uses the unique external connector of each layer; it would fail if duplicated connectors were allowed.

For an upper bound keep all connectors of part t=0 in core 0 (i.e. those attached to t=0 layers) and all of t=1 in core 1, putting the other 2q connectors into D. In each core select one copy of every nonzero scalar multiple of a basis vector, in the core part opposite the retained layers. These (q-1)m vertices dominate every target layer via B=1. The other layers have their own connectors in D. Every retained connector has an internal connector neighbor in D. The remaining cores are connected by the preceding common-neighbor argument, now using q^(m-1)>(q-1)m and q(r-q)>(q-1)m; each retained connector still attaches to its layer. All q cross edges of retained types survive. Thus D is outer-connected dominating, giving

    2(q-1)(m-log_q((q-1)m+1)) <= gamma_oc(K(q,m))
        <= 2((q-1)m+q).

Hence even within bipartite Eulerian regular graphs of any prescribed lower bound on fixed vertex connectivity, gamma_oc/(2(q-1)m) tends to 1, with gamma_t and gamma_dR held fixed.

## Exact binary case

For q=2 and even m>=8, gamma_oc(K(2,m))=2m+4.

We prove the matching lower bound. If a candidate D has fewer than 2m+4 vertices both cores survive. Each core must have a surviving connector, because all edges between cores are connector edges. Fix either core; write a,b for the number of selected vertices in its two parts. Suppose a layer of one part survives via its connector; let U be the span of the distinct selected vector labels T in the opposite part, and set u=dim U and W=U^perp, s=m-u. Every nonzero w in W lacks a B=1 neighbor among A (the selected opposite-part vertices), so the vertex in the retained layer with label w must be selected itself or have its matching partner selected. Each such w requires at least one selected vertex with that label (of either part). Meanwhile at least u-dim(U intersect W) >= u-s of the selected opposite-part vertices have labels outside W: their images must span U/(U intersect W). The groups counted are disjoint, giving

    a+b >= u-s + 2^s-1 = m-2s+2^s-1 >= m-1.

If both layers of that same part have surviving connectors, every w in W minus {0} requires TWO selected vertices with its label, since a selected matching endpoint covers only the corresponding layer occurrence and selecting a target vertex covers only itself. Thus

    a+b >= m-2s+2(2^s-1) >= m,

using 2^s >= s+1.

Now examine the retained connector types in this core.

* If only one of the two parts has surviving connectors and both its layers survive, the other two connectors are in D, and the core contributes at least m selected vertices, for total at least m+2.
* If only one of the four connectors survives, the other three are in D and the core contributes at least m-1, again total at least m+2.
* If both parts have at least one surviving connector, assume for contradiction a+b<=m+1. The smaller of a,b is at most m/2, since m is even. Choose a retained layer in the opposite part. The selected labels on the smaller side have span dimension <=m/2, so the orthogonal subspace contains at least 2^(m/2)-1 nonzero vectors. Each needs a selected vertex with its label by the matching/self-cover argument. But 2^(m/2)-1>m+1 for even m>=8 (at m=8, 15>9, preserved on doubling the power when m increases by 2). Contradiction. Thus a+b>=m+2.

In every case each core together with its connectors accounts for at least m+2 members of D. The two groups are disjoint, proving gamma_oc>=2m+4. The general upper bound specializes to 2m+4, proving equality.

For example m=8 gives order 2048, degree 258, vertex connectivity 4, gamma=gamma_t=8, gamma_dR=24, gamma_oc=20, violating touch 115 (20>14). At m=10 order 8192, degree 1026, gamma_oc=24>22=gamma_dR-2, violating touch 74 as well. This companion shows the failure of both inequalities on the more restrictive bipartite Eulerian regular class; the original counterexamples require fewer vertices and remain the pinned main proof.
