# Exact maximum-independent-set encoding and the complexity of iso-unique L-Grundy domination

Agent 12, 2026-12-02. Candidate resolution in the standard complexity-theoretic sense of the **L-Grundy clause only** of Brešar–Dravec, Problem 27. The unrestricted recognition problem is coNP-hard; it is in P if and only if P=NP. This is not an unconditional separation of P from NP. The two other clauses and the chordal restriction are not settled by this manuscript. Independent reviews and scoped priority pending.

## 1. Statement

All graphs here are finite, undirected and simple. An L-sequence is a sequence of distinct vertices \(v_1,\ldots,v_k\) satisfying
\[
N[v_i]\setminus\bigcup_{j<i}N(v_j)\ne\varnothing.
\]
Write \(\gamma_L(G)\) for its maximum length, and call the underlying set of a maximum sequence a maximum L-set. The graph is L-iso-unique if the automorphism group acts transitively on its maximum L-sets.

**Theorem.** For any nonempty graph H on n vertices and any assigned positive odd integers \(\ell_v\), construct \(R(H,\ell)\) as follows.
* Each v is replaced by two adjacent vertices \(x_v,y_v\), called ports, and a private vertex \(p_v\) adjacent to both.
* Attach to \(p_v\) a private path of length \(\ell_v\) (thus \(\ell_v\) new vertices). There are no additional edges incident with these private vertices.
* For every edge uv of H add all four edges between the two port pairs.

Put \(Q=\sum_v(1+\ell_v)\); the order is \(N=2n+Q\). Then
\[
\gamma_L(R)=Q+n+\alpha(H)=N-n+\alpha(H).
\]
Its maximum L-sets are **exactly** all Q private vertices, both ports at every vertex of a maximum independent set I of H, and one arbitrarily chosen port at every other vertex. In particular there are exactly
\[
\#\{\text{maximum independent sets of H}\}\,2^{n-\alpha(H)}
\]
maximum L-sets.

The automorphism orbits of maximum L-sets correspond bijectively to the orbits of maximum independent sets under length-preserving automorphisms of H. In particular if all lengths are equal, ordinary alpha-iso-uniqueness of H is equivalent to L-iso-uniqueness of R. If all lengths are distinct, L-iso-uniqueness of R is equivalent to H having a **unique** maximum independent set.

The construction with \(\ell_v=2v-1\), v=1,...,n, has order \(n^2+3n\) and no open twins; it is connected when H is connected. L-iso-unique recognition is coNP-hard by a polynomial-time many-one reduction even on these connected open-twin-free graphs, with the exact value of \(\gamma_L\) known on the hard instances. On the distinct-length construction class, recognition is polynomially many-one equivalent to unique maximum independent set recognition and belongs to \(\Theta_2^P=P^{NP[O(\log N)]}\).

## 2. Reverse deletion characterization

For a candidate set W, deleting v from W is a valid reverse step if v can be the last element of an L-sequence on W. The literal condition is that some \(w\in N[v]\) has no neighbors in \(W\setminus\{v\}\). If w=v this says \(N(v)\cap W=\varnothing\); otherwise it says \(N(w)\cap W=\{v\}\).

Consequently there are two kinds of valid deletion:
1. delete the unique remaining neighbor v of any witness w (which may or may not itself belong to W);
2. delete a selected vertex v which has no remaining neighbors.

A set is an L-set (is the underlying set of some legal sequence, not necessarily maximum) if and only if it can be deleted completely by these rules: simply reverse the order of deletions. The family of L-sets is hereditary because a subsequence of a legal sequence remains legal. Thus arbitrary greedy choices of valid reverse deletions are sound: after any deletion, a previously legal set remains legal by heredity; conversely a completed deletion sequence directly supplies legality. This gives a polynomial-time membership test.

A nonempty set F is a stopping set for these deletions if every vertex in F has at least two neighbors in F and every vertex outside F has either zero or at least two neighbors in F. No set W containing F can be deleted completely. Indeed consider the first step deleting a vertex of F: the self-deletion rule fails by its degree in F, and any witness adjacent to it has at least two neighbors remaining in F, so singleton deletion also fails.

## 3. Upper bound and equality cases

If uv is an edge of H, the four ports \(F=\{x_u,y_u,x_v,y_v\}\) form a stopping set. They induce K4. Each private p adjacent to F sees precisely its own pair (two neighbors); all other private vertices see none. Any port at another vertex of H sees zero, two or four neighbors in F, by the complete cross-edge convention. Therefore no legal W can contain both ports at two adjacent vertices of H.

Write D for the set of vertices of H at which W contains both ports. Then D is independent, and the number of selected ports is at most \(n+|D|\le n+\alpha(H)\). The remaining selected vertices are private, at most Q. Hence \(|W|\le Q+n+\alpha(H)\). Equality forces every private vertex to be selected, \(|D|=\alpha(H)\), and exactly one port at every vertex not in D (a zero-port group would lose one from the upper bound).

It remains to show all the described equality candidates are legal. In fact for **every** independent set I in H, let W contain all private vertices, both ports at I, and one port elsewhere. We exhibit a complete reverse deletion.

First process each private odd tail from its far end toward p. Write its vertices \(p=t_0,t_1,\ldots,t_{\ell}\). At the far end, the terminal \(t_\ell\) has exactly one selected neighbor \(t_{\ell-1}\), which it deletes; \(t_\ell\) can then delete itself. The same procedure on \(t_{\ell-2}\) and its predecessor works until \(t_1\) deletes p, then itself. At each step the far-side neighbor, if present in the original path, has already been deleted. Odd length ensures that the last pair is \(t_1,p\). Thus all private targets are gone, even though p was adjacent to selected ports.

Next, at each singleton port group, the (now unselected) witness \(p_v\) has exactly its one selected port as neighbor, so delete that port. This does not depend on selected ports in any other group. The remaining selected ports are exactly the doubled groups I. Since I is independent, their induced graph is a disjoint union of edges, each pair having no other selected neighbor. Delete one port by its partner, then the remaining port by self-deletion. All targets are gone. This is a valid reverse sequence, establishing equality and the entire maximum-set family.

The proof uses the L-definition's combination of closed current and open earlier neighborhoods essentially; it does not assert the same formula for ordinary zero forcing or open-neighborhood (total) Grundy sequences.

## 4. Automorphism correspondence and tags

The private centers p are exactly the degree-three vertices: ports have even degree \(2+2\deg_H(v)\), and the other private path vertices have degree at most two. The vertices in triangles are exactly the ports and p centers, even when H has isolated vertices. Each p has two neighbors in triangles (its own port pair) and one outside triangles (its private path); the latter leads along a unique path to a leaf. Thus any automorphism permutes centers and their port pairs, preserves the attached path lengths, and induces an automorphism of H because the complete cross edges record precisely E(H). Conversely any length-preserving automorphism of H lifts to R, and the two ports at each center can be exchanged independently, fixing every other vertex, since they are adjacent true twins. Consequently the independent bit choices at singleton groups introduce no additional orbit. Two maximum L-sets are in the same orbit exactly when their doubled independent sets are related by a length-preserving automorphism of H.

With distinct odd lengths, centers are fixed individually, hence so are their port pairs and every private path vertex. The graph then has precisely the independent port-swap automorphisms. This proves the equivalence with **unique**, not merely iso-unique, maximum independent sets. The subclass can be recognized and decoded in polynomial time: identify degree-three centers and the triangle vertices, verify they partition the triangle vertices into center/port triples; trace the pendant paths; check distinct odd lengths, full accounting of vertices, all required edges and complete-or-empty cross-port adjacency. This also supplies H.

The graphs have no open twins. The centers have unique neighbors along their private paths; distinct port pairs have distinct private-center neighbors, while the two adjacent ports within a pair cannot be open twins in a simple graph. Private path vertices cannot be open twins with one another (each path has just one terminal leaf, and no two distinct vertices of a path have the same neighbors unless it is a three-vertex path with two terminal leaves; here the inner endpoint is a degree-three center). Nor can private path vertices be open twins with ports: a port has a port neighbor and a private-center neighbor, whereas a private path vertex has no port neighbor. The center degree is distinct from other types. Hence open-twin-freeness holds even without distinct lengths. Connectivity follows immediately from that of H.

## 5. Complexity consequences

A direct many-one reduction from the complement of 3-SAT also fixes the optimum value. For a 3-CNF formula F with m>=1 clauses, construct the usual occurrence conflict graph K: one vertex per literal occurrence, complete adjacency within each clause, and adjacency between complementary literal occurrences from different clauses. Every independent set uses at most one occurrence per clause, hence \(\alpha(K)\le m\), and \(\alpha(K)=m\) precisely if F is satisfiable (a choice of pairwise noncontradictory literals, one per clause, extends to a satisfying assignment, and conversely choose one true literal per clause).

Join K to an independent set J of m new vertices (all cross edges, no internal edges in J). Call the resulting connected graph H. Independent sets of H lie wholly in one join side; thus \(\alpha(H)=m\) in all cases. J is a maximum independent set. It is the only one exactly when F is unsatisfiable, because K has a size-m independent set exactly when F is satisfiable.

Construct \(R(H,\ell)\) with pairwise distinct odd lengths. By the theorem, R is L-iso-unique if and only if F is unsatisfiable. The transformation is polynomial in the formula size, R is connected and open-twin-free, and its maximum L-set cardinality is explicitly \(N-|V(H)|+m\), independent of satisfiability. This proves coNP-hardness (and NP-hardness of the complement), not just GI-hardness or a reduction from an optimization problem whose optimum is unprovided. On the promised distinct-length construction class with the exact optimum supplied, the complement is in NP: decode H and exhibit two distinct independent sets of the known maximum size. In this precise promise sense the known-optimum version is coNP-complete. The unrestricted tagged construction class lies in \(\Theta_2^P\) by binary search for alpha and one NP query for two distinct maximum independent sets; the decoding gives the converse many-one reduction to unique maximum independent set recognition.

On unrestricted graphs, recognition is in \(\Pi_2^P\): for every pair S,T of equally sized legal L-sets, either there exists a strictly larger legal L-set U, or there exists a graph automorphism taking S to T. All these witnesses and the legality test have polynomial size/time, and this sentence is equivalent to iso-uniqueness. In particular if P=NP then the polynomial hierarchy collapses to P, giving a polynomial recognition algorithm. Together with the reduction this yields
\[
\text{L-iso-unique recognition is in P}\quad\Longleftrightarrow\quad P=NP.
\]
The same general \(\Pi_2^P\) upper-bound argument applies to total-Grundy and zero-forcing recognition, using their polynomial set-legality or forcing tests and, for the latter, a smaller rather than larger set. No hardness conclusion for those other invariants follows.

## 6. Source, priority, and regression

Original: B. Brešar and T. Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), 444, DOI 10.1007/s40314-026-03835-w, published 20 June 2026. Section 5, equation (4), defines exactly the L-sequence used here; Section 6, Problem 27, separately asks polynomial recognition for three iso-unique classes, including L-Grundy. The subsequent sentence asks about chordal graphs if general recognition is hard. The reduction above settles the unrestricted L clause in the usual complexity-theoretic sense; it does not resolve the subsequent chordal restriction, nor prove P≠NP.

Prior context: hardness of recognizing unique or iso-unique maximum independent sets is established in the literature; see Brešar, Dravec, Gorzkowska, Kleszcz, *Graphs with a unique maximum independent set up to automorphisms*, Discrete Applied Mathematics 317 (2022), 124–135, DOI 10.1016/j.dam.2022.04.003, Section 3, and Brešar–Kuenzel–Rall (2019), *Graphs with a unique maximum open packing*, arXiv:1901.09859. Hardness of computing Grundy domination invariants is distinct from orbit recognition; Roy–Hariharasubramanian, arXiv:2611.38762v1 (28 Nov 2026), also concerns optimization. A scoped search 2 Dec 2026 for the exact L-Grundy iso-unique recognition question and relevant reduction/uniqueness literature found the original open problem and these prior optimization/independence results, not this gadget or a prior hardness resolution of the L clause. This is evidence, not an exhaustive priority guarantee; independent source and novelty reviews remain required.

The self-contained C++17 regression in ../sims/check_l_grundy.cpp enumerates every possible omission set of size at most the predicted deficiency and computes direct L-peeling without the independent-set constraint. It compares all optimum sets with the explicit independent-set product formula, verifies degrees and path tags and absence of open twins, and independently tests forward L-sequence support DP on 22 small instances. Run:
    g++ -std=c++17 -O3 sims/check_l_grundy.cpp -o /tmp/check_l
    /tmp/check_l
from the problem directory. Local result: 1,474 graph instances, 23,085 exact maximum sets, 22 forward DP crosschecks, PASS. All mathematical conclusions above are from the unbounded proof, not finite tests.
