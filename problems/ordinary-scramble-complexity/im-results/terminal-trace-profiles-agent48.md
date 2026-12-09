# Finite directional terminal-trace profiles

Agent 48, 2026-11-30, Issue #154. Candidate local theorem; independent review and external novelty pending. This is a directional equivalence, not an unrestricted gadget replacement.

## 1. Statement

Let an arbitrary exterior graph A meet a connected region W in precisely its labeled terminal set T, |T|=p, and have no edges to W's interior. Edges between terminals may be assigned to either side (parallel copies allowed); capacities are positive integral and the sides' edge sets are disjoint. A directional scramble is one all of whose eggs meet A. Its order must be at least k.

**Theorem A (robust p-terminal profiles).** Suppose every two distinct terminals have >=2p-1 internally vertex-disjoint paths in W, each containing an internal vertex, avoiding all other terminals. For p>=2, the directional threshold problem has finite context-equivalence index in k,p on this class, given explicitly below by mincut/avoidance profiles. On regions of underlying treewidth <=t, a bounded-size representative with the same profile can be constructed in FPT time in k,p,t. No lower bound k on terminal edge connectivity is assumed.

**Theorem B (two paths suffice at two terminals).** For p=2, it is enough that W contains two internally vertex-disjoint nontrivial u--v paths (each has an internal vertex, so a direct uv edge does not count). The profile includes at most four distinguished interior vertices and a bounded matrix of additional cut values. The same finite-index and FPT representative conclusion holds.

In each theorem equivalence preserves the exterior intersections of eggs in the sense that transferring a family may include several eggs with the same exterior intersection, and every transferred egg has an exterior intersection from the normalized original family. The equivalence is valid also when the directional condition requires that every egg meet a designated subset R of A. The representative is independent of A and R.

## 2. Normalizing egg traces

For any nonempty S subset T and H subset W-T with |H|<p, write C(S,H) for the union of components of W-(T-S)-H meeting S, including S itself. Under Theorem A's path hypothesis this is connected: for two terminals in S, a prescribed path avoids all other terminals and survives the deletion H. Under Theorem B the same holds (one terminal is trivial, and both terminals remain connected after deletion of at most one interior vertex).

Given an order-k directional scramble F, for every vertex set D of size <k select a witness egg as follows. Put D_A=D intersect A and H=D intersect (W-T).

* If |H|>=p, use an original egg avoiding D_A union T, whose size is <=|D|<k. This egg lies entirely in A and avoids T.
* If |H|<p, choose an original egg avoiding D. If it avoids T, it is entirely in A; leave it unchanged. Otherwise put E_A=E intersect A and S=E_A intersect T, and replace E by E_A union C(S,H).

The enlarged egg is connected: every component of E_A meets S (otherwise it could not connect through W), and C(S,H) is connected and contains S. Each original interior vertex of E belongs to C(S,H), because E connects it to S without passing through forbidden terminals or H. Thus enlarging does not introduce a cheap separating cut; the chosen egg still avoids D. Taking the family of all these witnesses gives an order-k directional scramble. Every rooted egg now has a trace maximal after deletion of fewer than p interior vertices. Every other egg lies entirely in A and avoids T. The normalization preserves the exterior intersections and the property of meeting R.

The significance is that arbitrarily large vertex hitting sets in W need not be encoded: p terminals can substitute for any >=p deleted interior vertices.

## 3. Robust p-terminal case

Under Theorem A, every pair of rooted normalized eggs intersects. If their terminal sets S,S' intersect, this is immediate. Otherwise choose u in S and v in S'. Among the 2p-1 internally disjoint nontrivial paths between them avoiding other terminals, at least one avoids H union H' (at most 2p-2 vertices). Its internal vertices belong to both C(S,H) and C(S',H'). Thus no cut can separate two rooted eggs.

Cap all following capacities at k. Define mu(Q), for Q subset T, as the minimum W-cut with exactly Q terminals on its first side. For S nonempty and S subset Q, define nu(S,H,Q) as the minimum W-cut with Q terminals on its first side and with all of C(S,H) there. The second side contains T-Q. These cuts always exist (put C(S,H) union Q on the first side), so capping is well defined. For H of size h<p, let v(H) be the finite vector of all nu(S,H,Q). The profile consists of mu and, for each h=0,...,p-1, the **set** P_h of vectors v(H) realized by interior deletion sets of size h. P_0 has one vector, and P_h can be empty if there are too few interior vertices. Multiplicities of vectors are immaterial.

There are finitely many profiles in k,p: mu has 2^p entries, each vector at most 3^p entries, all in {0,...,k}, and each P_h is a subset of a finite universe.

### Context equivalence proof

Suppose W,W' satisfy the hypothesis and have identical profiles, with the same terminal labels. Use the same arbitrary A in both. Normalize an order-k directional scramble in A union W by Section 2. Transfer its terminal-avoiding exterior eggs unchanged. For each rooted egg E_A union C(S,H), where |H|=h<p, include in the new family all eggs E_A union C'(S,H') for deletion sets H' of size h with v'(H')=v(H). Such H' exist. Every new egg is connected, and has the same exterior intersection.

No new cheap separating cut is possible. Two rooted eggs intersect, both before and after transfer. For two terminal-avoiding exterior eggs, a separating partition of A with terminal pattern Q has minimum extension cost mu(Q) in W (and the same capped cost in W'). For a rooted egg and a terminal-avoiding egg, take the rooted egg on the first side; the pattern Q contains S and the minimum extension cost is nu(S,H,Q). The equality of vectors preserves this cost for each transferred variant. Thus any cut of total capacity <k separating two transferred eggs would extend a separating cut of no greater capacity in the original graph. (A capped value k cannot occur in a cheap cut.) This contradicts the original order.

For hitting, take any D' of size <k in the new graph. If |D' intersect (W'-T)|>=p, the normalized original family includes an exterior terminal-avoiding egg missing (D' intersect A) union T; it transfers unchanged. Otherwise take H' as its interior part, choose an original H of equal size and vector, and use the normalized witness for (D' intersect A) union H. If terminal-avoiding, it transfers unchanged. Otherwise the transferred variant indexed by H' avoids D'. Hence the hitting number is >=k. The reverse implication uses the same argument with W,W' exchanged. This proves Theorem A's equivalence.

## 4. Two-terminal refinement

Let T={u,v}, and fix two internally vertex-disjoint nontrivial paths P_1,P_2 from u to v. Let D be the set of their first and last internal vertices, at most four (coincident first/last vertices of a length-two path are one vertex). Give distinct vertices in D distinct labels. For z an interior vertex, write U_z=C({u},{z}) and V_z=C({v},{z}); use U_*,V_* for empty deletion.

**Intersection lemma.** U_z and V_w intersect whenever either index is *, or at least one of z,w is outside D.

Proof: if z=* then U_z contains all internal vertices of both paths, while V_w contains those of at least one path. Symmetrically for w=*. If z is not on either path, U_z contains both. If z lies on one path and w on the same path or on neither, the other path survives both deletions. If z lies on P_i and w on P_j, i!=j, V_w contains all internal vertices of P_i; U_z contains the prefix of P_i before z. If z is not the first internal vertex, this prefix contains an internal vertex, giving intersection. If z is first, then z is in D. Symmetrically U_z contains all internal vertices of P_j, and V_w contains the suffix after w, which gives intersection unless w is the last internal vertex (in D). Thus disjointness implies both indices in D. QED.

Define a_z=mincut(U_z,v) capped k, b_z=mincut(u,V_z) capped k, for z=* or an interior vertex. Define f(z,w)=minimum W-cut separating U_z and V_w, capped at k, with value k if they intersect. The profile now consists of:

* the capped u--v mincut mu;
* the pair (a_*,b_*);
* the number and labels of D, with (a_z,b_z) for each labeled z;
* the set of pairs (a_z,b_z) for all interior z outside D;
* the <=4 by <=4 matrix f(z,w) for labeled vertices z,w in D.

All other f values are k by the intersection lemma. Deletion types are empty, each individual distinguished label, and each realized ordinary pair. In particular all representatives of one ordinary pair have identical relevant cut costs to every opposite deletion type.

Normalize as in Section 2 (p=2). Transfer each rooted egg to all traces with its matching deletion type; for empty deletion use the empty trace variant. A both-terminal egg may use C({u,v},H), which is connected after every single interior deletion and intersects every rooted egg at a terminal. Same-root eggs intersect. The only new pairwise case is an egg rooted solely at u and one solely at v. Any separating exterior cut puts the roots on opposite sides, so its minimum extension cost in W is f(z,w). The profile preserves all these capped values. Rooted-versus-terminal-avoiding comparisons use a_z or b_z when the terminal pattern splits the roots, and cost zero when both roots are on the rooted side. Terminal-avoiding pairs use mu when roots split. Both-terminal versus terminal-avoiding uses zero W-cost. The hitting transfer is identical to Section 3: interior deletion size >=2 is handled by forbidding both terminals, one-vertex deletion by a matching type, and empty deletion directly. All exterior intersections are preserved. This proves Theorem B.

The two-path condition is weaker than robust three-path connectivity at p=2. Direct edges alone cannot substitute for these nontrivial paths, because an intersecting internal vertex is needed in the proof.

## 5. Effective bounded representatives at bounded treewidth

Here we give the uniform construction, not just a finite-index counting argument. Work with the vertex-edge incidence structure of W, with unary node sorts and distinct terminal labels (and D labels in Theorem B). Each edge occurrence is an edge node adjacent to two distinct vertex nodes. This structure has treewidth <=max(t,2) when the underlying graph has treewidth t: attach a bag consisting of each edge node and its endpoints to a bag containing the endpoints. Capacities can equivalently be capped at k before constructing the incidence graph.

For fixed k,p, the profile and path hypotheses are definable by finite MSO sentences on this structure.

* A cut of capacity at most r<k with prescribed terminal sides and prescribed vertex sets on those sides is expressed by a vertex-set variable for the shore and at most r distinct crossing edge nodes covering all edges with opposite-side endpoints. Exact capped mincut value is the conjunction of existence of a cut at most r and nonexistence of one at most r-1 when r<k; for value k use nonexistence of a cut at most k-1. Empty shores can be allowed when no terminals are required on one side.
* C(S,H) is MSO-definable by connectivity from S in the graph after deleting forbidden terminals and H. Connectivity/reachability is expressed by absence of a separating vertex-set partition in the allowed induced graph. The parameters S,Q are finite subsets of labeled terminals. In Theorem B distinguish U_z,V_w and test their intersection or the corresponding mincut.
* For Theorem A, require the internally disjoint nontrivial path hypothesis. By vertex Menger it is equivalent to u and v remaining connected after any deletion of <=2p-2 internal vertices in the graph with all other terminals and direct uv edges removed. This is MSO-expressible with a bounded-cardinality deletion set. For Theorem B, one can require two paths with D as their labeled first/last internal vertices by quantifying their edge/vertex sets in the incidence structure, requiring paths, distinct internal vertices, nontriviality and the specified endpoint neighbors. Alternatively require directly the intersection lemma for all ordinary indices plus connectivity of u,v after any one interior deletion; these are the precise properties used in Section 4.
* The realized-vector/pair sets are specified by an existential deletion set of the stated size for each present vector, and nonexistence for every absent vector. The universe has size depending only on k,p. All terminal and distinguished labels are required unique, with the known equality pattern of first/last path vertices if used.

Thus a given profile (and hypothesis) has a computable MSO sentence of length bounded in k,p. To calculate the input profile in FPT time, test the finitely many vector realizability formulas by bounded-treewidth MSO model checking; do not enumerate n^(p-1) deletion sets. The distinguished labels in Theorem B can be found by a two-unit vertex-capacitated max flow after removing direct uv edges, then following the two paths. Given t, a width-t decomposition can be computed by the standard FPT treewidth algorithm, or supplied. Each sentence evaluation is f(k,p,t)n^O(1).

For the representative, use the standard constructive MSO tree automaton on finite graph-algebra terms of width max(t,2), with boundary labels and unary sorts. Include in the sentence the validity of the incidence graph (edge nodes have exactly two distinct vertex endpoints), connectedness of W, terminal uniqueness, the profile, and the respective hypothesis. The language is nonempty because the input graph admits such a term. The automaton is finite and effectively constructible from the parameter-size sentence and width. A shortest accepted term can be obtained by finite-state reachability/minimum term-size DP (states include boundary sorts). No repeated state need occur along a branch of a shortest accepted tree: the lower subtree with the same state can replace the upper one. With fixed maximum term arity, this gives a computable size bound in the number of states. Evaluate the term to obtain a bounded-size incidence graph and hence a bounded-size multigraph with exactly the required profile. Parallel occurrences may be capped at k without changing any capped cut values or underlying path hypotheses.

This gives a uniform f(k,p,t)n^O(1) algorithm for a bounded representative independent of the exterior graph. The graph need not be a minor of W. No assumption of external novelty or efficient practical parameter dependence is made.

## 6. Scope and obstacle

This is strictly a **directional** theorem. An unrestricted scramble inside a representative need not transfer unless every egg meets the exterior (or the final solver explicitly imposes that condition). The profile intentionally ignores eggs wholly internal to W; adding a large clique at one terminal can create such scrambles without changing many directional profiles. Thus the theorem cannot simply replace the unconditional lifting lemmas used in the cactus-elimination algorithm. In a directional decomposition with a fixed retained set met by every egg, however, these replacements compose: every projection/transfer preserves the relevant exterior intersection.

Theorem B confines all pairwise rooted-trace conflicts to at most four special deletion vertices. The unresolved case is a two-terminal region with only one nontrivial internally disjoint terminal path (especially deep series/parallel nesting), or multiple terminals without the robust path hypothesis. A further exact finite-profile or serial-normal-form theorem there could extend the bounded cactus result toward all treewidth-two regions. General k-only FPT remains open.
