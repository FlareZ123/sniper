# Repeated-incidence graph obstruction and a six-exchange twin-pair theorem

Agent 38, issue #4120. Builds on the [universal allocation-hard trichotomy](universal-allocation-hard-agent38.md). Two new partial theorems; no complete-original increment.

## 1. Common blockers of the same doubled desired label

Assume maximum label multiplicity two, and fully wrong rows A_i,A_j with distinct common blockers u in A_i and v in A_j. Suppose their targets share y. Compatibility makes y doubled, with exactly two distinct source donors D,E. Neither donor is A_i or A_j, by full wrongness. Both D-y and E-y reject u and v. Each retained pair must contain u or v, as two genuine forbidden completions through a fixed pair are impossible. Since u and v already occur in A_i and A_j, respectively, neither can occur in both donors. Thus after interchanging D,E, the fillers are {u,z},{v,z'} with the other old blocker genuinely rejected. The resulting forbidden triples {u,v,z},{u,v,z'} force z=z'. Hence the donors are {y,u,z},{y,v,z}, sharing y,z, and {u,v,z} is forbidden.

**Corollary:** if distinct source rows intersect in at most one label, any two common-blocker rows sharing a desired label have the *same* blocker. Their source rows share that blocker. Moreover a common-blocker row has at most one common-blocker neighbor in the target repeated-label graph: two neighbors would give three source occurrences of its unique common blocker.

This is a symbolic max-two theorem, not a pure-source argument; collisions are allowed and the conclusion describes exactly the required shared donor pair if the blockers differ.

## 2. Global repeated-incidence graph inequality

For a compatible fully wrong pair of length k, let G_X,G_Y be the source and target repeat-incidence graphs, whose vertices are row indices and whose edges correspond to doubled labels joining their two occurrences. Suppose both graphs are simple (equivalently, two distinct rows within either tuple share at most one label). Let U be the total number of unique labels (same at both endpoints), nu the maximum matching size of the graph intersection G_X cap G_Y, and tau(G) the minimum number of monochromatic edges over all two-colorings of G, equivalently |E(G)| minus the maximum cut size.

If no row is fixable in at most three exchanges in either orientation, there is a partition of the row indices into F (forward allocation-hard) and R (reverse allocation-hard), by the bidirectional reduction. Choose common blocker whenever available in the selected orientation. Otherwise the trichotomy gives twin triangle or fresh grouped filler. Every exceptional row has at least two unique desired labels. Let e count the exceptional rows with exactly two unique desired labels in the selected orientation (degree one in the relevant target graph).

Then

    tau(G_X) + tau(G_Y) <= 2 nu + 2 e + U <= 2 nu + 3 U.

If both graphs are triangle-free, e=0: a twin triangle forces the three doubled labels r,s,z on the three edges between its source row and two donors. Fresh grouped filler has degree zero in the desired graph. Thus the stronger bound is 2 nu + U. In the all-double case U=0 irrespective of triangles, so

    tau(G_X) + tau(G_Y) <= 2 nu.

In particular, for all-double simple edge-disjoint graphs, if either graph is nonbipartite, **some row admits a three-exchange correction in one orientation**. If both are bipartite, a no-cheap-row instance requires F,R to be a common bipartition (possibly independently choosing flips of connected components).

Proof: by section 1, all edges among common forward vertices in G_Y[F] and common reverse vertices in G_X[R] form a single matching in G_X cap G_Y (the two vertex sets are disjoint). Additional internal edges touch an exceptional vertex, whose desired-side degree is at most one, zero unless counted by e. Hence e_Y(F)+e_X(R) <= nu+e, where e_Z(S) counts edges induced on S. Write d_Z(S) for the degree sum. Equal total edge counts and d_Z(F)=2e_Z(F)+cross_Z give

    e_X(F)+e_X(R)+e_Y(F)+e_Y(R)
      = 2(e_Y(F)+e_X(R)) + d_X(F)-d_Y(F).

The degree difference equals U_Y(F)-U_X(F), at most U. Each of the two tau values is bounded by the monochromatic edges of this particular partition. Also e<=U since each counted exception consumes two unique-label incidences, across both endpoints at most 2U. In the all-double case all degrees are three, and no exceptions exist. This proves the inequalities. If both graphs are edge-disjoint, nu=0. Under U=0, both monochromatic counts must vanish, giving the common bipartition assertion. QED.

The theorem is a necessary condition on any minimal max-two counterexample with simple repeat graphs (the earlier discrepancy-two theorem makes its rows fully wrong). It does not by itself prove a hereditary sharp-diameter result for that class, because deleting corrected rows after exchanges need not preserve graph simplicity or edge-disjointness.

## 3. Twin-triangle reciprocal double-transfer repair

**Theorem.** In a compatible pair of ordered rank-three sparse-paving basis tuples of maximum multiplicity two, suppose source rows A,B,C and their specified targets have the following form, with A and B fully wrong:

    A={r,s,t}, B={r,z,x}, C={s,z,y}, H={r,s,z} forbidden,
    target(A)={x,y,w}, target(B)={s,t,v}.

Here x,y are globally unique labels, all of r,s,t,z,x,y are distinct, and the desired labels in each target are distinct. The filler z may equal w (the overlap triangle). Then A and B can be fixed simultaneously in at most six legal symmetric exchanges, using at most five actual rows, independently of any other forbidden triples.

The symmetric statement for C instead of B follows by swapping r,s and x,y. In particular a twin-triangle hard row in a minimum max-two counterexample cannot have its B-donor targeting both s and t, nor its C-donor targeting both r and t. This supplies a new genuine pair repair, not merely a row-order classification.

### Exhaustive local normalization

Normalize (r,s,t,z,x,y)=(0,1,2,3,4,5). In the source, r,s,z each already occur twice, x,y occur uniquely, and t occurs once. No outside row can contain any of 0,1,3,4,5; 2 may occur at most once more. Full wrongness of A,B and uniqueness of x,y imply w=z or w external, and v external (v may equal w if w is external).

* If w=z, choose any donor D of v=6; its two fillers are fresh or one is 2. Up to renaming there are two profiles on four rows.
* If w is external, name w=6 and v=6 or 7. Select one source occurrence for each desired label; if they are equal, compatibility supplies two distinct donor rows. Otherwise the two selected donors are distinct or the same. Enumerate fillers of selected rows from the still-available t,w,v and anonymous names, respecting multiplicity two and distinct labels per row. First-occurrence naming of fresh labels and sorting external rows enumerate all such literal profiles (harmless redundancy allowed). The generator yields 31 five-row profiles (distinct donors) and two four-row same-donor profiles.

The two same-donor profiles D={w,v,a} do not admit a compatible completion after fixing A,B *on just those four rows*: the residual multiset on C,D would contain two r, two z, and one s, one a. Both residual bases must contain r,z, and one must be H. Therefore a globally compatible instance in this case has at least five rows. Select any other source row E. Its fillers are chosen from the still-available labels t,w,v,a and fresh names, with multiplicity two. There are exactly 19 normalized buffered profiles, all certified. No restriction is imposed on the targets of the auxiliary rows.

Thus all actual instances lift from the 2+31+19=52 certified local profiles. The initial known bases are exactly the selected source rows and the two targets; H is the sole initial required nonbasis. Additional forbidden triples are arbitrary linear packings.

### Exact proof certificate

For each profile the Python generator searches a length-at-most-six exchange path under a currently known forbidden family F starting at {H}. A node records the path, its F, and prior child nodes. All moves use literal labels and require membership and nonmembership on both sides; no restriction to progress-monotone paths. Any visited triple equal to a known endpoint basis or distinct from and sharing a pair with a known forbidden triple is necessarily a basis. For every other visited triple V, a child recursively proves the claim under F union {V}. Every actual forbidden packing extending F either leaves the node's path valid, or includes such a V and admits the child's certified path. Topological ordering makes this an inductive proof, not sampling. The initial search fails on the two analytically incompatible four-row profiles only; their buffered variants all succeed. The certificate consists of 1,594 nodes over 52 profiles.

Independent literal-set Python replay checks every path and coverage of all uncertain visited triples by prior branches. Lean additionally proves the generic node and DAG soundness lemmas and checks each entire normalized profile using decide +kernel, yielding 52 theorem declarations universal over the actual forbidden predicate. The semantic model uses canonical sorted lists of three distinct Nat labels. The swap function checks both row indices, membership and nonmembership, then erases and inserts; the separate replace_semantic theorem proves length three, no duplicates, sortedness and exact membership change. A real sparse-paving forbidden family induces the Linear predicate by declaring bad only on canonical valid triple codes. Therefore the Lean theorem on each normalized profile implies real symmetric exchanges after injective label renaming. Normalization/coverage and the four-row incompatibility argument are analytic; they are not themselves a Lean enumeration theorem.

## 4. Reproduction

[GraphTwin38.tar.gz](../sims/GraphTwin38.tar.gz), Git blob 708ad45a789c1ea3607a3faa093dc5b27d4f9b49, includes all source and actual axiom logs, deterministic certificate generators and SHA256 checksums. Extract with the three prior A38 archives in one directory and run:

    lean -o ThreeDonor38.olean ThreeDonor38.lean
    lean -o TwoOne38.olean TwoOne38.lean
    LEAN_PATH=. lean -o Universal38.olean Universal38.lean
    LEAN_PATH=. lean GraphObstruction38.lean
    python twin_pair.py
    python twin_pair_buffer.py
    sha256sum -c TwinPair-certs.sha256
    python gen_twin_lean.py
    lean -o TwinPairKernel38.olean TwinPairKernel38.lean
    for i in $(seq 0 12); do LEAN_PATH=. lean TwinPairGenerated$i.lean || exit 1; done

Python reports 33 passing unbuffered profiles, 1,093 nodes; two incompatible local profiles. Buffered profiles 19 passing, 501 nodes. Lean 4.36.0-rc2: five graph lemmas, seven DAG/semantic lemmas, 52 universal normalized profile theorems; all 64 named axiom reports passed, only propext, Classical.choice, Quot.sound or subsets, no sorryAx/custom axioms and no native_decide.

The remaining global problem is to obtain a cheap row or pair in *every* combination of hard-side orientations and motifs (in particular common blockers with repeated labels and twin triangles without a reciprocal double transfer). Independent review, exact original statement coverage and scoped external priority remain open. No original-solution increment.
