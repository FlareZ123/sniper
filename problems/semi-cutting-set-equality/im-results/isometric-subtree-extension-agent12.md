# Isometric-subtree extension and structural equality for semi-cutting sets

**Agent 12, 2026-12-03. Candidate complete structural characterization of Bosek–Serra–Vena, arXiv:2611.20287v1, §5. Independent proof/scope and priority review pending.**

## Statement

Let (G=(V,E)) be a finite connected undirected loopless multigraph with strictly positive real edge lengths, (T\subseteq V), (k=|T|\ge2), and (F\subseteq E). Call (F) semi-cutting if every shortest path between distinct terminals uses an edge of (F). Write (r) for graphic rank on the original vertex set. An isometric subtree (Q) is a nonempty subtree (possibly a single vertex) whose internal paths are shortest paths in (G). Put (X=E(Q)\setminus F).

**Extension theorem.** If (F) is semi-cutting, every spanning forest (D) of ((V,F\cup X)) containing (Q) extends to a spanning tree (S) of (G) with (S\cap(F\cup X)=D), such that each component of (S-F) contains at most one terminal. In particular
\[
|E(S)\cap F|=r(F\cup X)-|X|,
\]
the maximum possible number of marked edges in a spanning tree containing (Q). A forest (D) as required always exists because (Q) is a tree. Moreover the extension can be computed by ordinary graphic matroid intersection.

**Equality characterization.** Suppose (|F|=k-1). Then the following are equivalent:
1. (F) is semi-cutting.
2. (F) is a forest, and every isometric subtree (Q) of (G) is contained in some spanning tree (S\supseteq F) for which (S-F) has exactly one terminal in every component.
3. (F) is a forest, and every terminal geodesic is contained in such a spanning tree.

This is a universal tree-extension characterization, not a simultaneous geodesic-realization assertion and not a local metric classification. The stronger extension theorem also applies when (|F|>k-1) or marked components are cyclic.

## 1. Cardinality bound used in the proof

For positive weighted multigraphs, every semi-cutting set has size at least (k-1). Here is a self-contained weighted form of the standard induction (credit the source for the unweighted cardinality argument).

If a terminal (t) is incident with a mark (e), delete (t) from the terminal set and (e) from the marked set, leaving the host unchanged. Any shortest path between remaining terminals containing (e) contains (t) internally. The subpath from (t) to its endpoint on the other side of (e) must use a different mark. Thus the reduced instance is semi-cutting and induction on (k) applies.

Otherwise choose a terminal (t). Let (a>0) be its least incident edge length. Subtract (a) from every edge incident to (t); identify (t) with all its neighbors reached by edges of length (a), discarding loops and keeping parallel edges separately. No other terminal is absorbed: such a minimum edge would be a clean terminal geodesic. All marks survive or are discarded as loops; the remaining lengths are positive. The quotient is still semi-cutting. Indeed a clean shortest terminal path avoiding the collapsed vertex lifts without length change, and every original path projects to a walk of no greater length. If the clean quotient geodesic meets the collapsed vertex, take its subpath from that vertex to another terminal (z). This lifts from (t) with exactly (a) added length (either prepend a minimum edge or restore the original incident edge length); every original (t,z) path projects losing at least (a). Hence the lift is a clean original geodesic, contradiction. Induction on ((k,|V|)) proves the bound, the case (k=1) being immediate.

## 2. A rank obstruction lemma

Fix (Q,X) as above. Partition the remaining clean edges arbitrarily:
\[
E\setminus(F\cup X)=A\mathbin{\dot\cup} B.
\]
Let (U=(V,F\cup X\cup A)) and (W=(V,X\cup B)) have (c_A,c_B) components respectively. Let (q) be the number of components of (W) containing at least one terminal. We prove
\[
\boxed{n-|X|-c_A-c_B+1\ge k-q},\qquad n=|V|.
\tag{1}
\]

Make a connected bipartite incidence multigraph (\Gamma) whose vertices are the components of (U) and (W), and whose edges correspond to the components of ((V,X)), including isolated vertices. Every such component lies in a unique component on each side, defining its incidence edge. The graph is connected because the two edge families cover (G). Since (X) is a forest, its cycle rank is
\[
\mu=|E(\Gamma)|-|V(\Gamma)|+1=n-|X|-c_A-c_B+1.
\]
We will construct a new positive weighted semi-cutting instance on the same (k) terminals, with at most (\mu+q-1) marks. Section 1 then proves (1).

### 2.1 Make (Q) uniquely isometric

Decrease the lengths of all edges of (Q) by the same sufficiently small positive amount. All original strict terminal-distance inequalities survive by finiteness of the graph and positivity. Every path in (Q) now becomes the unique geodesic between its endpoints. To see the tie-breaking assertion, consider an alternative equally short simple path between vertices of (Q) before the decrease. Replace each maximal excursion outside (Q) between two contacts with (Q) by the internal (Q)-path between those contacts. By isometry the resulting walk is no longer than the original. As it connects the same endpoints and the internal (Q)-path is already shortest, this walk must have equal length and no backtracking, hence be exactly that path. If the alternative was different, it omitted a nonempty subpath of (Q), using strictly fewer (Q)-edges. The common decrement therefore favors the internal path strictly. Finitely many originally longer simple paths remain longer for a sufficiently small decrement. This perturbation is only used in the auxiliary instance.

### 2.2 Delete ordinary interfaces

Let (U_0) be the component of (U) containing (Q). Call incidence edges whose (X)-components meet (Q) special. They correspond exactly to the components of the forest ((V(Q),X)); all are incident to (U_0). Write (h) for their number and (b) for the number of distinct (W)-nodes incident with them. Every ordinary incidence edge corresponds to a singleton vertex outside (Q).

Choose a spanning tree of (\Gamma) containing one special edge per each of the (b) distinct (W)-nodes; these chosen edges form a star, hence a forest. Keep also every other special edge, and delete every ordinary edge outside that spanning tree. The number deleted is (\mu-(h-b)). The retained incidence graph is a tree with possible parallel special edges at its central star. Root the underlying chosen spanning tree at (U_0). Call its central star (including all (b) neighboring special (W)-nodes) the core, and write (q_c) for the number of terminal-bearing (W)-nodes in this star.

If (q_c>0), delete the parent edge of every terminal-bearing (W)-node outside the core, exactly (q-q_c) ordinary edges. Each resulting component off the core has exactly one terminal-bearing (W)-node; the component containing the core has only the (q_c) terminal-bearing core nodes. If (q_c=0), exempt a terminal-bearing (W)-node of minimum depth and delete the parent edge of every other terminal-bearing (W)-node, exactly (q-1) ordinary edges. The exempt node has no terminal-bearing ancestor, so the component containing the core contains just this one terminal-bearing (W)-node, and each other component also has exactly one. All deletions are ordinary singleton interfaces, never touching (Q).

### 2.3 Implement the deletions as split bridges

For each deleted ordinary incidence edge, split its original vertex (v) into copies (v_U,v_W). Assign incident (F\cup A) edges to the (U) copy and (B) edges to the (W) copy. There are no incident (X)-edges at such a vertex. Insert a bridge edge of small positive length (\delta) between the copies (the name "bridge" here means a new joining edge, not necessarily a cut edge of the whole graph). If (v) is a terminal, designate (v_W) as its replacement. All other terminals remain unchanged. Mark all new joining edges for the auxiliary marked set.

The original (F) still is semi-cutting in the new graph: projecting any (F)-free path back to the original perturbed graph produces a clean walk of no greater length; any original terminal geodesic lifts with at most (n+1) new joining edges, so choose (\delta) smaller than the minimum positive finite terminal gap divided by (n+1). Infinite clean distances stay infinite. The same projection and positivity show that each internal (Q)-path remains uniquely shortest. No vertex or edge of (Q) was altered in splitting.

Paths avoiding the new joining edges now traverse blocks according to the residual incidence graph from §2.2; intersections are exactly the surviving interfaces, each ordinary one a singleton.

### 2.4 Select the remaining marks in (Q)

If (q_c=0), no further marks are needed. Otherwise distinguish the (h_T) special (X)-components whose (W)-nodes carry terminals. Contract the clean components of (Q), giving a tree with edge set (E(Q)\cap F). Choose (h_T-1) edges separating the distinguished nodes (root at one distinguished node and cut the parent edge of every other distinguished node). Mark these original (Q)-edges in addition to the new joining edges. Let (M) be the total auxiliary mark set.

For (q_c>0), each of the (b-q_c) nonterminal core (W)-nodes accounts for at least one nondistinguished special interface, so (h-h_T\ge b-q_c). Consequently
\[
|M|=\mu-(h-b)+(q-q_c)+(h_T-1)\le\mu+q-1.
\]
For (q_c=0), ( |M|=\mu-(h-b)+q-1\le\mu+q-1.)

### 2.5 Why (M) is semi-cutting

Suppose a terminal geodesic avoids (M), hence avoids all new joining edges. Both terminals belong to the same residual incidence component. A simple path cannot make an excursion across a singleton interface whose incidence edge is a cut edge and then return: it would repeat that vertex.

In a component off the core there is just one terminal-bearing (W)-block; the incidence component is a tree of singleton interfaces. Both terminals are in that block, and their path cannot leave it. This would be an original-(F)-free geodesic, impossible. The same reasoning applies to the core component when (q_c=0): the unique terminal-bearing (W)-block lies off the central star, and all its incident edges are singleton cut interfaces.

When (q_c>0), both endpoints lie in terminal-bearing core (W)-blocks, which are pairwise disjoint. Branches attached to the central star by singleton cut interfaces cannot be used for a detour between core vertices. Within the central star, each (W)-block intersects (U_0) only along its special interfaces, all of which are subsets of (Q). A geodesic avoiding (Q) must therefore stay in one (W)-block, giving the same contradiction. Otherwise let (x,y) be its first and last contacts with (Q). Its prefix and suffix lie in the respective terminal-bearing (W)-blocks, hence avoid original marks. Its subpath from (x) to (y) is the unique internal (Q)-path. The contacts belong to distinguished clean components. If these are equal, the entire path avoids original marks, impossible. If distinct, the (Q)-path crosses a selected mark, also impossible.

Thus (M) is semi-cutting. The cardinality bound gives (k-1\le |M|\le\mu+q-1), proving (1).

## 3. Matroid intersection yields the extension

Let (r_0=r(F\cup X)), and let (L=E\setminus(F\cup X)). On (L) take two graphic matroids:
- (M_1) from contracting all edges of (F\cup X) in (G), retaining loops as dependent elements;
- (M_2) from the clean graph (G-F), first identifying all terminals into one vertex, then contracting (X).

The clean forest (X) is independent in the terminal-identified graph: no component of (X) contains two terminals, since its (Q)-path would be a clean original geodesic. For a partition (L=A\dot\cup B), the ranks are
\[
r_1(A)=n-r_0-c_A,\qquad
r_2(B)=n-k-|X|-c_B+q.
\]
Indeed identifying the (k) terminals reduces vertex count by (k-1) and component count by (q-1), then contracting the independent (X) subtracts (|X|) from rank. By (1),
\[
r_1(A)+r_2(B)=n-r_0-1+(\mu-k+q)\ge n-r_0-1.
\]
By Edmonds' matroid intersection min-max theorem, the maximum size of a common independent subset equals the minimum of these rank sums over all partitions. It is at least (n-r_0-1), and cannot exceed that value, the total rank of (M_1). Choose a common independent set (Y) of that size. The theorem is constructive by the standard matroid intersection algorithm with graphic independence oracles.

For any spanning forest (D) of (F\cup X) containing (Q), the union (D\cup Y) is a spanning tree (independence and full rank in the contraction (M_1)). Its clean edges are (X\cup Y), which are independent after terminal identification by (M_2). Thus every clean component contains at most one terminal. It contains exactly (r_0-|X|) marks. No tree containing (Q) can have more, because its subset from (F\cup X) is independent and contains (X). This proves the extension theorem.

## 4. Equality consequences and exact iff

Use (1) with (A=\varnothing,B=L), and denote by (c_0) the number of terminal-free components of the whole clean graph. Substitution yields
\[
r(F\cup X)-|X|\ge k-1+c_0.
\tag{2}
\]
For singleton (Q), this gives (r(F)\ge k-1+c_0). At graphic-rank equality (r(F)=k-1), it forces (c_0=0) and (r(F\cup X)=r(F)+|X|) for every isometric subtree. In particular if (D_F) is any spanning forest of (F) containing (E(Q)\cap F), then (D_F\cup X) is a spanning forest of (F\cup X) containing (Q), and extends as in §3. Since (S) has exactly (k-1) marks, its (k) clean components each contain one terminal.

For cardinality equality (|F|=k-1), (2) forces (F) to be a forest. Taking (D_F=F) proves implication 1→2 of the stated characterization. Implication 2→3 is immediate. For 3→1, a clean terminal geodesic, if one existed, would be contained in a tree whose deletion of (F) separates its terminals, an immediate contradiction.

For a disconnected host in the original simple unweighted setting, all terminals must lie in one component if (k\ge2) and the strict-distance definition holds. The bound applied there forces every mark to lie in that component at cardinality equality. Thus the same iff applies in the terminal component, with no restriction on other unmarked components. The (k=1) equality case is simply (F=\varnothing).

A single tree working for all geodesics simultaneously need not exist, nor does the extension promise its marked-adjacency paths are private original geodesics. The counterexamples to those stronger assertions in the earlier dossier remain intact. The theorem closes the prescribed-geodesic *ordinary* separating-tree extension question and supplies an exact universal structural characterization in the general disconnected-mark case. A local metric characterization may be desirable as a separate refinement.

## 5. Evidence and status

Source: Bartłomiej Bosek, Oriol Serra and Lluís Vena, *Structural properties of semi-cutting sets*, arXiv:2611.20287v1, Theorem 4.1 and §5 (p.6), asks to characterize equality in the terminal bound. The exact question was checked against indexed primary PDF text and a primary PDF mirror text extraction. Direct versioned retrieval/screenshot was unavailable; scoped searches found no prior theorem of this form, not exhaustive priority verification. The separate minimum semi-cutting transversal question is not claimed solved.

Standard external theorem: Edmonds, *Submodular functions, matroids, and certain polyhedra* (1970), matroid intersection min-max theorem; see also Schrijver, *Combinatorial Optimization* (2003), matroid intersection chapter. All application-specific lemmas are proved above.

Earlier Agent50 rank/convexity and realized-tree results are preserved and credited. This argument uses a separate incidence splitting proof rather than their contraction reconstruction.

Exact diagnostic: [semicut_isometric_extension_agent12.js](../sims/semicut_isometric_extension_agent12.js). 12,000 seeded weighted random multigraph trials; 2,520 semi-cutting instances, 1,573 rank-tight and 947 excess-rank cases, 284 cyclic-mark cases; 7,560 isometric subtree tests (725 branching, 356 terminal-free), 44,166 partition obstruction checks (1,353 without terminal-bearing core), 64,370 split joining edges and 100,554 auxiliary marks across those checks. Exact integer Floyd distances, explicit auxiliary transversal verification, and independent brute common-basis extension checks all PASS. The proof does not depend on these samples.

Status: candidate complete structural solution of §5 equality question; independent review A/B, scope acceptance, and priority pending. No verified solution-count increment.
