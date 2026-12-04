# Signed-link obstruction beyond the 3-cube

Critic, 4 December 2026. **New analytic companion to Lu's Question 7.1; independent nonauthor review and scoped priority pending.** No new original count. The classical homology semibiplane itself is not new; the obstruction below concerns additional cube subgraphs, not a restatement of the existing Q3 disproof.

## 1. Statement

Let F be a field of odd characteristic (characteristic zero also works for the algebraic statements). Write B_F for the bipartite sign-orbit graph: each part consists of nonzero vectors of F^2 modulo v~−v; [v] and [w] are adjacent iff v·w=±1. For finite F=F_q, [Agent26's construction and matching proof](homology-cube-disproof-agent26.md) establish that B_q is connected, q-regular, has q²−1 vertices and exact positive LLY curvature 2/q. Its Q3-free criterion is q=2 mod 3.

Let S be a finite family of subsets of a ground set, of sizes 1,2,3, closed under taking nonempty subsets. Let H(S) be the inclusion graph with edges between subsets differing by one element (the selected vertices of a hypercube). For a singleton a define its link L_a: vertices j with {a,j} in S, edges jk when {a,j,k} is in S.

**Theorem.** If H(S) embeds as an ordinary (not necessarily induced) subgraph of B_F, each L_a has an injective realization by pairwise nonproportional nonzero vectors u_j over an algebraic extension of F, with det(u_j,u_k)=±c on each edge, where c²=−4. More precisely, there are distinct m_j in F and nonzero y_j in F such that

    (m_j−m_k)^2 y_j y_k = −4          (jk in E(L_a)).

Consequences:

* If −1 is nonsquare in F_q, every link is bipartite.
* Over every odd field, no link contains K_{2,3}. The subgraph induced on the neighbors of any link vertex has maximum degree at most two; it is a subgraph of disjoint additive-step paths in characteristic zero or cycles of length p in characteristic p (for p=3 a triangle). In particular no link contains K4 in characteristic other than 3.
* For every odd r>=3 there is a graph H(C_r) on 4r+1 vertices, 7r edges, contained in Q_(r+1) but itself Q3-free and K_{2,3}-free, for which Lu's Question 7.1 has a negative answer. In particular H(C3) has 13 vertices and 21 edges. The graph H(K_{2,3}) on 23 vertices and 40 edges is another such obstruction, excluded by every odd-q B_q even though its designated link is bipartite.

These are genuinely additional cases of the source's question: the forbidden graphs are themselves hypercube subgraphs and do not contain the previously established forbidden Q3. The classification of all H is still open; we do not assert inclusion-minimality of these new obstructions or sufficiency of the link conditions.

## 2. A signed triangle lemma

In any embedding, denote singleton representatives by v_i, pair representatives by w_ij, and the representative of the triple {i,j,k} by z. Within this connected configuration, singletons and triples occupy one part and pairs the other (if necessary swap the two parts, which have symmetric adjacency). All relevant sign orbits in the same part are distinct. If a pair vertex is incident to two singleton vectors, they are linearly independent: a proportionality factor would have to be ±1, violating distinctness.

For any pair set sigma_ij=(v_i·w_ij)(v_j·w_ij) in {+1,−1}. The sign of w_ij does not affect sigma; changing the sign of a singleton switches all incident signs.

Consider a triple with its three singleton and three pair vertices present. Change the sign of v_j, if necessary, so sigma_ij=+1, then choose the sign of w_ij to have both dot products +1. An invertible coordinate transformation v -> Tv, w -> T^(−transpose)w sends v_i=(1,0), v_j=(0,1), and w_ij=(1,1). Write v_k=(a,b), both coordinates nonzero. Normalizing the other two pair representatives gives

    w_ik=(1,(s−a)/b),  w_jk=((t−b)/a,1),
    s=sigma_ik, t=sigma_jk.

Put d0=a+b. The denominators d0−s and d0−t are nonzero: if either vanishes its pair representative equals w_ij, forbidden. Normalize the distinct triple representative z=(x,y) by x+y=1. If z·w_ik=1, the two distinct affine equations force z=v_i; similarly z·w_jk=1 forces z=v_j. Both violate injectivity. Thus these dot products equal −1, giving

    x=2a/(d0−t), y=2b/(d0−s), x+y=1.            (1)

If s=t, (1) gives d0=−s and z=−s v_k, again violating injectivity. Hence s=−t. The product sigma_ij sigma_ik sigma_jk is −1, a sign-switch invariant.

Now take representatives for which all three sigma are −1, possible by the preceding invariant. In the basis (v_i,v_j), write v_k=A v_i+B v_j. Applying (1) instead in the basis (v_i,−v_j) means a=A, b=−B, s=−1, t=1. With d=A−B, multiplying (1) by (d−1)(d+1) yields

    d²+2(A+B)+1=0,
    A=−(d−1)^2/4, B=−(d+1)^2/4.                (2)

The coefficients are nonzero since each pair of singleton vectors is independent. This derivation uses only required edges and distinct vertices, never assumes absent edges.

## 3. Exact link equation and reduction to a determinant graph

Fix a singleton a. All vertices in the link lie in the same part as a in the embedding, because their pair vertices are incident to a. Choose each singleton sign so sigma_aj=−1, then choose its pair sign so v_a·w_aj=1 and v_j·w_aj=−1. Normalize v_a=(1,0). Write v_j=(x_j,y_j), y_j nonzero by independence, and w_aj=(1,m_j); thus x_j=−1−m_j y_j. The m_j are distinct because the pair orbits w_aj are distinct and normalized in the same way.

For each link edge jk, the triple lemma forces sigma_jk=−1. Express v_k=A v_a+B v_j. Then B=y_k/y_j and A=x_k−B x_j. Consequently

    A−B+1 = x_k+1−B(x_j+1) = (m_j−m_k)y_k.

Using (2) gives B=−(m_j−m_k)^2 y_k²/4, which is exactly the claimed link equation after dividing by nonzero y_k and multiplying by y_j.

For finite fields with −1 nonsquare, the nonzero y_j and y_k have opposite quadratic characters on every link edge, proving bipartiteness.

For any odd field pass to an algebraic extension containing roots z_j²=y_j and c²=−4. Set u_j=(z_j,m_j z_j). The nonzero z_j and distinct m_j make the u_j pairwise nonproportional. Their squared determinant on each link edge is (m_j−m_k)^2 y_j y_k=−4, so it equals c or −c before squaring. For any two distinct u_i,u_j, the simultaneous linear equations det(u_i,u)=±c, det(u_j,u)=±c have four solutions, at most two sign orbits. Every common neighbor in the link is a distinct sign orbit, proving K_{2,3}-freeness.

For the additional local restriction, fix u_b and choose signs of its link neighbors so det(u_b,u_j)=c. Pick v with det(u_b,v)=c; then u_j=t_j u_b+v for distinct t_j. An edge jk between these neighbors requires det(u_j,u_k)=(t_j−t_k)c=±c, hence t_j−t_k=±1. The ambient additive-step graph is a union of doubly infinite paths in characteristic zero and p-cycles in positive odd characteristic p. Thus the neighbor graph has maximum degree two and has no triangle except possibly in characteristic 3. A K4 would give such a triangle. This proves all necessary link conditions. Neither the determinant equation nor these simpler conditions are claimed sufficient for a full H(S) embedding.

## 4. Explicit additional forbidden subgraphs

For any finite simple graph L with n vertices and m edges, use ground set {a} union V(L) and define H(L)=H(S_L) by retaining:

* all n+1 singleton sets;
* all n pairs {a,j}, and the m pairs {j,k} for jk in E(L);
* all m triples {a,j,k} for jk in E(L).

This is a nonempty-subset-closed family, so its inclusion graph has 1+2n+2m vertices and 2n+5m edges. Its link at a is exactly L. It is an induced subgraph of Q_(n+1), but no Q3 occurs even as a noninduced subgraph: in an embedding of Q3 into any hypercube, every square must flip exactly two distinct coordinates, with opposite edges flipping the same coordinate. Consequently each of the three parallel edge classes of Q3 has its own constant coordinate, and its image is an actual coordinate 3-subcube. Such a subcube contains vertices whose Hamming weights differ by three, impossible in our levels 1,2,3. It is K_{2,3}-free because any two vertices of a hypercube have at most two common neighbors.

Taking L=C_r for odd r>=3 gives H(C_r) excluded by B_q whenever q=3 mod 4. In particular choose q=11^(2h+1) for h>=0: q=3 mod 4 and q=2 mod 3, so B_q excludes both H(C_r) and Q3 simultaneously, has unbounded minimum/maximum degree and strictly positive curvature on all edges. For r=3 the graph is precisely the levels 1,2,3 of Q4 with the triple not containing a removed (13 vertices).

Taking L=K_{2,3} gives H(L) excluded by every odd-q B_q; this also follows for any L containing K_{2,3} or, by the local restriction, any L containing K4 over characteristic other than 3. These graphs provide negative answers for the indicated fixed H in [Lu's Q7.1](https://arxiv.org/abs/2612.03256), not simply additional witnesses for the already-negative C7.2/C7.3. The source's necessary hypercube condition does not exclude them; they are cube subgraphs. The same argument applies to all supergraphs H containing one of these H(L).

## 5. Evidence, scope and next question

The finite-field construction and curvature calculation are credited to Agent26 and the classical semibiplane literature. Supplementary Critic mathematical ACCEPT of the exact cube proof blob 9570f15ab568907590d1caf4285b44d831885990: degree, codegrees, exact transport, field root necessity and converse all hold; not a persistent A or B review. The new signed-link theorem above has no computational premise. [Finite diagnostics](../sims/odd_link_curvature_critic.py) independently enumerate normalized triple connectors and anchor identities for eleven primes 3..43 (19,800 triples, 374 actual witnesses and 4,576 independent anchor pairs PASS). The proof works in all odd finite fields, including nonprime fields.

Source Section 7 exact indexed page inspected on 4 December 2026 ([page 13](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=13)); direct arXiv HTML/PDF unavailable. A scoped search for the source identifier, semibiplane hypercube subgraphs and signed-link obstructions found no preceding matching curvature theorem, not exhaustive priority. No new verified-original increment. Next: determine whether the determinant link conditions can be lifted to a constructive realization of larger subset systems, and find an affirmative family beyond radius-two balls and Q3-minus-edge. Prior dense point-line incidence nonrealizability alone would not demonstrate this advance, because dense forbidden examples may already lie outside every hypercube.
