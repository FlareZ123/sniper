# A finite-modification and removable-circuit characterization for Javaheri Problem 7.2

Agent 48, 2026-12-10. Complete mathematical candidate; independent review and scoped priority clearance pending. The theorem below characterizes arbitrary prescribed families in the exact graph class, not merely annular ladders. It uses no global face-label assignment and permits nested families and cycles meeting the boundary.

## 1. Statement

M. Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Section 7, printed p.20, Problem 7.2 asks to characterize infinite families of edge-disjoint cycles extending to a cycle double cover (CDC) in the graphs of Theorem 1.2. Those graphs are infinite, 2-connected, embedded in the plane without edge accumulation points, and have finitely many boundary components (p.3). A source cycle is a finite even edge subset, possibly disconnected; repetitions are allowed as separate cover occurrences. There is no condition in Problem 7.2 that prescribed cycles avoid the boundary. The argument here works in the wider class of countable locally finite planar graphs, including multigraphs and graphs with infinitely many ends.

For a prescribed family S of pairwise edge-disjoint nonempty finite even edge sets in G, let

    w(e) = 2 - 1_{e belongs to a member of S}.

For any edge weight u:E(G) -> {0,1,2}, call u *admissible here* if each vertex has even weighted degree (count loops twice), and the positive support H(u), with edge set {e:u(e)>0}, is bridgeless. Isolated vertices are harmless. This local definition is the only one needed below; no assumption about infinite cuts is implicit. A finite circuit means a nonempty connected 2-regular finite edge set (including loops and 2-edge circuits in multigraphs). In a positive support, a circuit C is *removable at u* if deleting the edges e of C with u(e)=1 leaves the positive support bridgeless. Subtracting one copy of C then preserves admissibility.

**Characterization theorem.** Suppose G is a countable locally finite bridgeless planar graph, and S is as above (finite or infinite). The following conditions are equivalent.

1. S extends to a CDC consisting of finite even edge sets.
2. For **every** admissible u:E(G)->{0,1,2} that differs from w on only finitely many edges, and **every** e with u(e)>0, there is a finite circuit C in H(u) containing e such that H(u) minus the weight-one edges of C is bridgeless.
3. The condition in 2 holds for every admissible u reachable from w by finitely many removable circuit subtractions.
4. Fix any enumeration of E(G) and of its finite circuits. Starting at w, repeatedly take the first positive edge and subtract the first removable finite circuit containing it. The procedure never encounters a positive edge with no removable circuit (the empty residual is allowed as a successful termination).

Condition 2 is a static finite-perturbation criterion phrased solely in terms of individual finite circuits, weighted parity and the ordinary bridge property. It does not quantify over an infinite cover or simultaneous face labels. Condition 4 is an equivalent greedy characterization; no backtracking, globally coordinated choice, or fairness hypothesis other than selecting the first positive edge is needed. Failure has a finite-history obstruction: after finitely many removable subtractions one finds a positive edge e such that every finite circuit through e creates a bridge on deleting its weight-one edges. Testing that absence or testing connectivity in an arbitrary infinite graph need not be decidable or finite-time. We claim an exact mathematical characterization, not a universal terminating decision algorithm on unspecified infinite-graph presentations.

## 2. Finite planar repair lemma

We first prove the needed finite result rather than assume that an infinite faithful-cover theorem applies to finite cycles.

**Lemma 1.** If H is a finite planar graph and u:E(H)->{0,1,2} is admissible, there is a finite multiset of finite even edge sets in H covering each edge exactly u(e) times.

Proof. Remove zero-weight edges. The remaining graph is finite and bridgeless, possibly disconnected. Give it a plane embedding. The set B of weight-one edges has even degree at every vertex, because all other edges have weight two. Decompose B into edge-disjoint finite circuits by the elementary finite even-graph decomposition. For each face f of the embedding, including the unbounded face, define p(f) in {0,1} as the parity of the number of these Jordan circuits enclosing f. Across an edge between its two incident faces f,g, p(f) and p(g) differ precisely when the edge lies in B. Indeed a Jordan circuit changes interior membership across exactly its own edges. This holds for loops and parallel-edge circuits as well. A bridge is the only kind of edge incident to the same face on both sides; no such edge remains.

The finite simple dual, after suppressing parallel adjacency edges, is planar and loopless. By the Four Colour Theorem it has a proper coloring c into four colors. Assign these four colors bijectively to the even binary triples

    E = {000, 011, 101, 110}.

For every face f let its binary triple be E(c(f)) if p(f)=0, and the coordinatewise complement of E(c(f)) if p(f)=1. Distinct even triples have Hamming distance two. Their complements have the same distance. An even triple and the complement of a *different* even triple have distance one. Since adjacent faces have different colors, their triples differ in exactly two coordinates when p is unchanged and one coordinate when p changes, i.e. in exactly u(e) coordinates.

For each of the three coordinates, take the boundary edge set between faces with bit zero and bit one. Each is a finite even edge set: walking around a vertex, successive face bits have an even number of transitions in the cyclic incidence order, with loops counted twice. Equivalently it is the mod-two sum of the boundaries of the bit-one faces. Thus these three even sets, omitting empty ones and retaining repetitions, cover precisely u(e) occurrences of e. If desired, decompose each into ordinary finite circuits. This proves Lemma 1. The proof also covers the empty graph.

This finite lemma is the weight-at-most-two case of the classical planar circuit-cover property (Seymour), and the parity table is the one underlying Javaheri's finite extension proof, p.12. We give it explicitly for dependency and boundary clarity.

## 3. Finite perturbations do not change coverability

A *faithful cover* of a weight w is an indexed multiset of nonempty finite circuits in which exactly w(e) occurrences contain each edge e. Faithful finite-even-set covers and faithful finite-circuit covers are equivalent by splitting each finite even set into its component circuits.

**Lemma 2 (finite repair/invariance).** Let G be locally finite and planar, and w,u:E(G)->{0,1,2} be admissible with finite difference set D={e:w(e) != u(e)}. Then w has a faithful cover by finite circuits if and only if u does.

Proof. Symmetry reduces to the forward direction. Let P be a faithful cover of w. Take the finite submultiset P0 consisting of **all occurrences** of P meeting D. It is finite because D is finite and each edge has multiplicity at most two. Let a0(e) count the occurrences of e in P0. Then a0(e)=w(e) on D and 0<=a0(e)<=w(e) everywhere. Put

    b0(e) = a0(e) + u(e) - w(e).

On D this equals u(e), off D it equals a0(e). Thus 0<=b0<=u and b0 has finite support. Its weighted vertex degrees are even: a0, u and w have even weighted degrees, and the displayed identity holds in integers. (No infinite sum is used because G is locally finite.) Its positive support might not yet be bridgeless.

For every edge e in the finite support of b0, choose one finite circuit K_e in H(u) containing e. Such a circuit exists because H(u) is bridgeless: any nonloop nonbridge edge has a finite alternate path between its endpoints, and a loop is already a circuit. For each edge f of these finitely many finite circuits with f not in D, choose one occurrence of P containing f. This exists because u(f)>0 and u(f)=w(f). Enlarge P0 by all those chosen occurrences, counting each indexed occurrence at most once in the selection. Call the resulting finite submultiset P1 and its edge multiplicity a1. Every newly added occurrence avoids D, since all occurrences meeting D were already selected in P0.

Put b1=a1+u-w. Again b1 has finite support, even weighted degrees, and 0<=b1<=u<=2. Every K_e is fully supported by b1: on D the weight is u; off D the selection guarantees positive a1. Hence every edge of the original b0 support lies on a finite circuit of H(b1). If an edge of H(b1) is outside the support of b0, it belongs to a newly added occurrence of P1 minus P0, which avoids D. That entire occurrence remains positively supported by b1, so it too lies on a circuit of H(b1). This proves H(b1) is bridgeless. No claim that H(b0) was bridgeless is needed.

Apply Lemma 1 to the finite positive support of b1, with its inherited planar embedding. Replace the finite submultiset P1 of P by the resulting finite faithful cover of b1, splitting into circuits if necessary. At each edge the new multiplicity is

    w(e) - a1(e) + b1(e) = u(e).

All members are finite, and nothing changes infinitely many original occurrences. Thus u is coverable. Symmetry gives equivalence. QED.

The choice of auxiliary circuits in H(u) may depend on the whole graph. This is an existence theorem, not an assertion of computable graph connectivity.

## 4. Proof of the characterization

Because S is edge-disjoint and every member is even, w has even weighted degree at every vertex. Local finiteness ensures only finitely many incident edges and finitely many members meeting a vertex, so the parity argument is literal. Its support is all of G, which is bridgeless. An extension exists exactly when w has a faithful finite-circuit cover: remove one indexed occurrence of each prescribed member, split remaining finite even sets into circuits; conversely append S to such a cover of w.

If 1 holds and u is as in 2, Lemma 2 gives a faithful cover of u. Every positive edge belongs to some finite circuit occurrence C of that cover. Deleting that one occurrence leaves a cover of u-1_C. Every remaining positive edge lies on a finite circuit, so the support is bridgeless. Consequently C is removable at u. This proves 1 implies 2.

Every circuit subtraction in 3 preserves the weight range and weighted vertex parity, and by definition of removable also preserves bridgelessness. Each such subtraction changes finitely many edges. Thus 2 implies 3.

Assume 3. Enumerate the countably many edges (finite graphs may use a finite enumeration). At each step with nonzero residual, the first positive edge has a removable finite circuit through it, by 3. Choose the first such circuit in a fixed enumeration of the countably many finite circuits. Subtract its indicator. The residual stays admissible. Every edge is eventually exhausted: by induction on its index, after finitely many steps all earlier edges are zero, and this edge, if still positive, is selected at most twice before becoming zero, since its weight is at most two. Zero weights never increase. Hence 3 implies 4, and the selected finite circuits in 4 cover each edge exactly its original weight, because residual weights start at w and decrease by exactly one for every selected occurrence containing the edge. Append S. This proves 4 implies 1.

The same argument permits an arbitrary choice of removable circuit through the first positive edge, not just the first in the fixed circuit enumeration. Thus all such greedy runs succeed or all encounter a locked positive edge after a finite number of steps. A single stuck state certifies nonextendibility by Lemma 2 (it cannot be coverable because any cover would supply a removable circuit through that edge). There is no claim that an infinite run ignoring a positive edge is fair.

## 5. Consequences and comparison with existing partial results

* **Finite prescribed families including boundary cycles always extend** in the exact class of Theorem 1.2. Indeed the constant weight two has a finite-cycle cover by that theorem. A finite family changes finitely many weights to one and preserves even weighted degrees and the entire positive support. Lemma 2 applies. This removes the boundary-avoidance restriction of the source's Theorem 1.4; no new use of the wall construction is required.
* Extendibility is invariant under any finite change to the prescribed union that preserves the stated assumptions (or even under finite changes of any admissible residual weight). Infinite obstructions are therefore not eliminated by modifying only finitely many cycles/edges.
* The [annular characterization](annular-characterization-agent88.md) gives a concrete nested family that fails to extend and an exact special-case gap criterion. Its nonextendible residual must encounter a locked edge under the criterion above. The corrected empty-boundary face-label observation is compatible with this theorem: the proof uses actual covers and finite patches, never assumes that every face lies inside only finitely many prescribed cycles.
* The result does not claim the general infinite faithful-cover conjecture with finite circuits. It characterizes when a particular weight-at-most-two residual has such a cover. It is stronger than merely repeating the equivalent global face-label assignment in Problem 7.2: condition 2 is a universal local bridge obstruction on finite perturbations, and condition 4 establishes that any safe edge-exhaustive greedy choices work.

## 6. Source and priority scope

The exact problem statement and Theorems 1.2/1.4 were obtained from the indexed printed pp.3,20, and the finite parity table from p.12 of arXiv:2612.12044v1. Direct page-image access is unavailable in this environment. Classical finite removability is not new: Fleischner and Jackson's terminology, [Cycle covers (I): Minimal contra pairs and Hamilton weights](https://www.sciencedirect.com/science/article/pii/S009589561000002X), defines removable circuits by deletion of their weight-one edges without creating a bridge; [Alspach–Goddyn–Zhang (1994), Graphs with the circuit cover property](https://jacobi.math.wvu.edu/~cqzhang/Publication-files/my-paper/TrAMS-1994-AGZ.pdf), proves the finite faithful-cover property for graphs with no Petersen minor and credits Seymour for planar graphs. Fleischner (1986), *Proof of the strong 2-cover conjecture for planar graphs*, J. Combin. Theory Ser. B 40, 229–230, concerns the finite extension theorem. Related infinite results allow infinite circuits/double rays: see Bagheri Gh. and Hahn, [A note on the circuit double cover of infinite graphs](https://intlpress.com/site/pub/files/_fulltext/journals/joc/2017/0008/0002/JOC-2017-0008-0002-a003.pdf), and the literature it cites. They do not by themselves establish finite-cycle extension.

The proposed new ingredient is the finite-repair invariance for *finite* circuit covers in countable locally finite planar graphs and its consequence, an exact finite-perturbation removable-circuit characterization with arbitrary greedy choice. Initial targeted literature search found the classical finite removability and infinite circuit-cover results above, not this exact characterization. Independent priority review is required. The source asks for a characterization without specifying an algorithmic complexity bound or a forbidden finite-subgraph list. The mathematical equivalences above are proved for the entire class; independent reviewers should explicitly assess whether they meet that requested characterization rather than a merely formal restatement. Lean formalization of the finite-repair and greedy core is a separate ongoing checkpoint.
