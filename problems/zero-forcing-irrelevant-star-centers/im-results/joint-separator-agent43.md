# Optimal joint-relevance multiplicity cutoffs for one- and two-vertex separators

**Agent 43, 2026-12-02 — analytic theorem.** Extends [Agent26's optimal single-mark cutoff](sharp-linear-relevance-cutoff-agent26.md) and [fixed-witness separator kernel](general-separator-copy-agent26.md). Independent review and external priority pending; no new original-problem count.

**Subsequent strengthening:** [Sharp general linear joint cutoffs](linear-joint-cutoff-agent43.md) supersedes the general quadratic bounds below: exact deletion q+2k-2, exact two-direction q+2k-2 for q>=1, with only a possible one-unit gap for q=0 at k>=4 (the [three-cut sharpness theorem](three-cut-exterior-agent43.md) establishes C_3(0)=5). The small-separator exact results remain valid.

## 1. Statement

Let B be a specified vertex separator of size k. Among the components of G-B, consider m copies of a single B-labeled isomorphism type (adjacency to the individual boundary vertices is preserved). Specify any nonempty set Q of marked vertices and optionally a forbidden set Z disjoint from Q. A joint witness is a minimal nonempty fort containing all Q and avoiding Z. Let q be the number of repeated components containing at least one mark. Isomorphisms of the repeated type are required to preserve forbidden labels; other components and marks are arbitrary.

**Theorem.** For k=1 and k=2, respectively, the exact universal cutoff is
```
C_1(q) = max(2,q),
C_2(q) = max(3,q+2).
```
For any m at least the indicated cutoff, deleting arbitrary unmarked copies down to that cutoff preserves existence of a joint witness, including all exterior/boundary marks and forbidden labels. Increasing multiplicity above the cutoff preserves existence as well. These thresholds are optimal for each q subject to retaining the marked copies. The theorem permits arbitrarily many marks within each marked component; q, rather than total mark count, governs the cutoff.

For general k>=2, the following stronger deletion-only theorem is proved:
```
D_k(q) = max(k+1, q+k(k-1)).
```
Every joint witness at m>D_k(q) can be transferred to the graph with any chosen unmarked copy deleted. In fact its entire selected fragment on every retained component may be preserved up to permutations fixing all marked copies. Combined with Agent26's fixed-witness duplication bound L(k)=1+min(k*2^(k-1),2k^2-k), this gives a two-direction joint cutoff max(D_k(q),L(k)) for k>=3. The exact general joint cutoff is not asserted here. For a single mark Agent26's optimal k+1 remains stronger.

## 2. Local facts and improved fixed-boundary protection

Write F for a minimal fort, T=F intersect B, t=|T|, H_i for components of G-B, S_i=F intersect H_i, and c_b(S_i)=|N(b) intersect S_i|. A subset W of S_i is U-feasible if every vertex in H_i outside W has a neighbor count other than one in U union W. Empty subsets are permitted. These local conditions are union-closed even for differing boundary subsets: the union of a U-feasible fragment and a V-feasible fragment is (U union V)-feasible. For a vertex outside both fragments, its two neighbor sets have sizes zero or at least two; their union cannot have size one. In particular a nonempty family of U-feasible subsets has a unique largest member, their union.

Call a component dirty if S_i contains a nonempty local fort (a nonempty 0-feasible subset). There are at most k dirty components if T is nonempty: otherwise choose one local fort from each of k+1 dirty components. If any boundary vertex sees exactly one chosen neighbor, delete the unique contributing component. This makes that boundary count zero permanently. At most k deletions are possible, leaving a nonempty rootless fort contained properly in F, contradiction. If a single dirty fragment has counts different from one at every boundary coordinate it is already a forbidden rootless subfort.

Two useful monotonicities:
* deleting components cannot create a rootless subfort of the restricted witness (such a subfort would remain a fort in the original graph, with deleted components empty);
* adding a locally clean component fragment cannot introduce a rootless subfort, provided the original rootless obstruction holds.

For T empty, every selected component fragment is a local fort. Starting with any nonempty fragment and adding entire original fragments to repair boundary counts of one gives a nonempty fort in at most k+1 components. Every repair raises that boundary count to at least two permanently. Minimality forces this to be F itself. Hence support is at most k+1. Deleting an empty-fragment copy or adding an empty-fragment copy preserves the witness.

For nonempty T, call a component reducible if it has a proper T-feasible subset of S_i. We improve the fixed-T protection bound from 3(k-t) to **2(k-t)**. Let R be the set of reducible components, d=|R|, and for each i in R choose one proper T-feasible W_i. For b outside T, put
```
D_b = |N(b) intersect T| + sum_{i notin R} c_b(S_i),
C_b = |N(b) intersect F|,
delta_{i,b} = c_b(S_i)-c_b(W_i) >=0.
```
Call b vulnerable if D_b<=1. For any nonempty J subset R, simultaneously replacing S_i by W_i for i in J gives a proper subset with boundary T and valid local conditions. It cannot be a fort, so at some vulnerable coordinate b, C_b-sum_{i in J} delta_{i,b}=1. Coordinates with D_b>=2 cannot witness failure. The polynomial over the vulnerable coordinates
```
prod_b (C_b - 1 - sum_{i in R} delta_{i,b} x_i)
```
is nonzero at x=0 and zero at every other Boolean vector. Its multilinearization is a nonzero constant times prod_i(1-x_i) and has degree d (uniqueness of multilinear Boolean-cube representation, e.g. by iterated finite differences). Thus there are at least d vulnerable coordinates.

Protect all d reducible components. At each b outside T protect enough nonreducible components to preserve min(2,D_b), including the fixed contribution from T. This requires at most one protected component at each vulnerable coordinate and at most two at each other coordinate. The total is at most
```
d + 2(k-t) - number_of_vulnerable_coordinates <= 2(k-t).
```
Deletion or duplication of any unprotected component with its full selected fragment preserves full-fort validity and excludes every proper subfort with the same boundary T. Indeed nonreducible fragments cannot be shrunk in such a candidate, the protected reducible choice families are unchanged, and the saturated nonreducible contributions are unchanged. This improves the fixed-T part of the earlier protection argument, independently of the component type.

## 3. General deletion-only improvement

For each a in T choose a successful zero-forcing chronology starting with white set F minus {a}; it exists by minimality (a stalled nonempty white set is a fort). Protect only the components that contain a source of a force into B in that chronology. At most t-1 such forces occur, because initially just t-1 boundary vertices are white. Across all t seeds this protects at most t(t-1) components. Crucially, a deletion-only argument need not protect targets of forces from B into the components.

Delete any unprotected components. In each chronology omit steps whose targets were deleted and steps wholly inside deleted components. A deleted source cannot have a retained target except in B, and those source components were protected. Every retained step remains legal, since removing vertices cannot add white neighbors to a source. The replay clears the restriction of F minus {a}. Consequently no nonempty subfort omitting any element of T survives. With Section 2's fixed-T protection, the restricted witness remains minimal after arbitrary deletion of unprotected components. The total protection bound for t>=1 is
```
t(t-1)+2(k-t) <= k(k-1)   (k>=2).
```
The inequality follows by convexity in t and comparing the endpoints t=1,k. At k=1 the bound is zero. For T empty protect the at most k+1 nonempty fragments instead. With q marked copies protected as well, whenever m>max(k+1,q+k(k-1)) there is a safe unmarked copy to delete. An automorphism of the repeated type fixing all marked copies and exterior vertices sends it to any desired unmarked copy. Iterate. The earlier Agent26 full fixed-witness duplication bound L(k) supplies increasing multiplicity when m>=L(k), giving the stated general two-direction cutoff.

## 4. Sharp increasing multiplicity at k=1 and k=2

We prove a stronger extension property for small k: if m>=k+1, **every** minimal fort F extends to a minimal fort in the graph with one extra copy, preserving its entire old selection. Marks and forbidden labels follow automatically. For T empty use an empty new fragment.

For k=1, T=B, all S_i are locally T-minimal (there is no outside boundary coordinate). There is at most one dirty component, so among at least two repeated copies choose a clean one and duplicate its fragment. No same-T subfort is possible, and clean addition cannot introduce a rootless subfort. This proves extension. Section 3 gives the matching deletion bound max(2,q).

For k=2 write B={a,b}. First consider T=B. All S_i are locally T-minimal. For each singleton U subset B, say U={a}, there are two possible kinds of obstruction to a subfort with boundary U:
1. Some component has no U-feasible subset. Its presence remains an obstruction under any duplication.
2. All components have a maximum U-feasible subset. Their union with U must violate the boundary condition at the single omitted boundary vertex b, so its selected-neighbor count there is exactly one. If that unique neighbor is in U itself (edge ab), every component contribution is zero and duplication is harmless. Otherwise exactly one component, called critical for U, has a positive maximum contribution (one), and every other contributes zero. Every U-feasible subset in that critical component must contribute one: otherwise it could be combined with the other maxima to give an actual U-subfort of boundary count zero. Duplicating a noncritical component is harmless for this obstruction.

We show at most two components in the entire graph are dirty or critical. If an obstruction of type 2 holds for U, any local rootless fort W in a component is contained in its maximum U-feasible subset: union W with any U-feasible choice using union closure. Thus W has zero count at the omitted boundary unless its component is the critical one.
* If type 2 holds for both singletons, every dirty component must be critical for at least one, because otherwise its local fort has both boundary counts zero, a global rootless fort.
* If type 2 holds for just one singleton, there is at most one critical component. Every dirty component outside it has zero count at the omitted boundary and necessarily count one at the other (else its local fort is global). Two such components would give a rootless fort by union. Hence at most one further dirty component.
* If neither singleton has type 2, there are no critical components and at most two dirty ones by Section 2.

This includes the case where type 2 has no critical component due to edge ab. Among at least three repeated copies there is a clean, noncritical component. Duplicate its full fragment. Local T-minimality, both singleton obstructions and rootless obstruction all persist, proving extension when T=B.

Finally let T={a}, with omitted boundary b. If no component is reducible, any clean copy may be duplicated, since local T-minimality is unchanged and the full boundary count cannot become one by adding another fragment. There are at most two dirty components, so such a copy exists.

If a reducible component i exists, there is exactly one (Section 2 with k-t=1). Let D be the full count at b from T and all other components. For any proper T-feasible W subset S_i, minimality requires
```
D+c_b(W)=1.
```
Hence D<=1, and the full fragment S_i has positive b contribution. There are at most two components with positive full b contribution: i and possibly one other j contributing the single unit of D. Duplicating a clean zero-contribution component preserves minimality: it is nonreducible, contributes zero to every same-T candidate, and cannot introduce a rootless subfort. If none of the m>=3 repeated copies has these properties, every one either contributes positively to b or is dirty with zero contribution. At most one dirty zero-contribution component can exist: its local fort must have count one at a and zero at b, and two would give a global rootless fort. Thus this exceptional case requires exactly three repeated copies, the two positive contributors i,j and a dirty zero-contribution component p. In particular D=1 from j, and every proper T-feasible W subset S_i has c_b(W)=0.

Choose such a W. It is clean: if it contained a nonempty local fort, that fort has count zero at b, necessarily one at a, and its union with a local fort from p would be a rootless subfort of F. Take an inclusion-minimal T-feasible subset W_0 of W (possibly empty). Add the new copy with selected fragment W_0 using the labeled isomorphism. It is clean, contributes zero at b, and is locally T-minimal. The enlarged selection remains a fort. Any same-T subfort must keep W_0 and would restrict to a same-T subfort of F; any rootless subfort cannot use W_0 and would already have existed. Hence the enlarged selection is minimal. This resolves the only exceptional case without deleting any marked vertex or changing any old fragment.

We have proved the extension threshold k+1 for k=1,2. For k=2 the deletion bound from Section 3 is max(3,q+2), proving the full upper bound.

## 5. Sharpness

At k=1, q=0 use the star with its center marked: the center is relevant at one leaf and irrelevant at two. At q=1 mark both center and the single retained leaf; their joint witness exists at one leaf and is impossible at two. For q>=2 the cutoff q is the minimum possible since all q marked copies must be retained.

At k=2, q=0 use Agent26's sharp clique-component example at m=2 versus m=3; for q=1 also mark any selected vertex of one retained copy in its m=2 minimal fort. At m=3 the marked boundary vertex is irrelevant, so the joint predicate fails. This establishes threshold three in both cases.

For every q>=2 the following same four-vertex component gives sharp threshold q+2. Take independent boundary vertices a,b. Each copy is the path 3-0-1-2, with a adjacent to its local vertices 0,2 and b adjacent to 0,1,3. There are no other vertices or edges. Mark both a,b and vertices 0,1 of each of q fixed copies. Direct local feasibility gives exactly four inclusion-minimal B-feasible fragments:
```
S       {a}-feasible subsets of S     {b}-feasible subsets of S
{0,1}   {1}                           {0}
{0,2}   none                          {0}, {0,2}
{1,3}   {1}, {1,3}                    none
{2,3}   none                          {2,3}
```
All four fragments are clean. The table follows by checking the 16 subsets of the path against the two specified boundary neighborhoods; each listed fragment is B-feasible, every other B-feasible subset contains one of the four, and the singleton-boundary columns follow by testing their four subsets. No nonempty subset of any listed fragment is a local fort (a nonempty path fort must contain both endpoints and the pair {2,3} leaves a neighbor with count one).

In every minimal fort with both boundary marks, each local fragment must be B-minimal. The q marked copies are therefore forced to use {0,1}. Their {a}-feasible maxima each contribute one neighbor at b, and their {b}-feasible maxima each contribute one neighbor at a. Since q>=2, neither singleton obstruction can hold by a unique-neighbor count if all components have feasible subsets. Thus some unmarked copy must block {a} locally and some must block {b} locally. No single fragment blocks both. At m=q+1 only one free copy exists, so joint relevance fails. At m=q+2 use {0,2} in one free copy and {1,3} in the other. The full selection with B is a fort; its fragments are locally minimal and clean, and both singleton obstructions hold. It is a minimal fort containing every mark. Therefore q+2 is necessary, for every q>=2. The graph is connected and leafless, so the lower bound is not caused by pendant leaves. (Local vertices all have degree at least two; boundary degrees grow with m.)

## 6. Finite profile generalization

The same arguments apply to nonisomorphic repeated components with equal finite fragment-realization profiles, provided marks in retained components are preserved directly. For this full-witness statement use the signature of a fragment S consisting of its capped boundary counts, nonemptiness, local feasibility for each U subset B, and all records (U,capped_count(W),nonempty(W),proper(W)) over U-feasible W subset S. The proper flag distinguishes W=S from strict subsets. A profile is the set of such signatures realized by fragments avoiding forbidden vertices. It is finite depending only on k.

Matching signatures preserve full-fort validity and existence of a proper nonempty subfort: choose a common boundary U subset T and one feasible record in each component, check capped boundary conditions, and require either U proper in T or a proper local choice, and global nonemptiness. Thus full selected fragments may be transferred between unmarked equivalent components, preserving minimality. The deletion arguments did not need isomorphism except to assign the safe deleted copy to the desired unmarked location. After deleting a safe one, transfer selected fragments among unmarked equivalent components using matching signatures. For extension one can add a virtual copy of the chosen existing component (or its subset fragment in the exceptional case) and replace it by the new equivalent component with matching signature. The marked components themselves remain unchanged. Consequently the same cutoffs hold at this finite-profile level.

## 7. Exact diagnostics and scope

[Orbit-enumeration diagnostic](../sims/joint_separator_agent43.cpp) enumerates all selected fragment multisets and boundary/exterior selections, testing full fort validity and each pivotal zero-forcing closure. For joint predicates it compares all projections onto the specified number of retained marked copies, using exact inclusion matching against the other fort family. Local-coordinate permutations are not used; only permutations of identical copies.

Actual deterministic runs (C++17 -O3):
```
./check 1 2 2 3000 4  : PASS checked=3032
./check 2 3 1 4000 4  : PASS checked=4540
./check 2 4 2 2000 4  : PASS checked=2540
./check 2 4 3 4000 3  : PASS checked=4540 (stronger empirical restriction q=3,m=4; not a theorem)
./check --sharp       : sharp q=2,3,4,5 transitions PASS
```
The fourth exploratory run used only component order <=3, before discovery of the four-vertex sharp example, and does not establish a lower cutoff. The analytic proofs establish the stated exact thresholds at every order. The general upper bound improves the many-mark regime of earlier r(k+1)+1 (r total marks) and q+L(k)-1 fixed-witness corollaries. Exact general thresholds are addressed by the subsequent linear theorem linked above. No original Grood et al. source/priority gate or original problem count is changed.
