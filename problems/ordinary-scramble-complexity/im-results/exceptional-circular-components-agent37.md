# Exceptional-circular components of cheap-bond split systems

**Agent 37, 2 December 2026. Candidate theorem; independent review and external priority pending.** This is a strict extension of Agent 10's [mixed circular / bounded-clique theorem](component-circular-clique-fpt-agent10.md) (input blob e740c63a5c7baf23a892c2da7291d92472aea3c4). It does not settle unrestricted ordinary scramble FPT (Connor et al., Q6.4).

## 1. Statement

Use the definitions of P(h,r), cheap bonds, and large cheap-bond incompatibility graph I_ell in the input theorem. Thus G is a connected finite loopless undirected multigraph with positive integer capacities, h>=r>=1, and a large cheap bond has capacity <r and both connected shores of size >ell.

For each component C of I_ell let delta(C) be the minimum number of splits to delete from C so that all remaining splits admit one common cyclic vertex order (each shore is an interval). For nonnegative integers ell,d set

    b(ell,d) = max { omega(C) : C a component of I_ell, delta(C)>d },

with empty maximum zero.

**Theorem.** P(h,r) is uniformly FPT in

    h+r+ min_{ell,d>=0} (ell+d+b(ell,d)).

The algorithm needs no supplied bounds, component lists, exceptional splits, circular orders, or tree decomposition. Binary capacities are allowed. The directional variant is FPT with additional parameters underlying treewidth and length of the fixed MSO egg-eligibility formula; in that variant the graph is still assumed positive-capacity here. The case d=0 recovers the preceding mixed-component theorem. Exceptional splits may differ between components and need not be bounded in total across the graph.

The proof below uses the established orientation and small-shore reductions and the candidate bounded-interface circular shuffle of Agent 10. The new steps are FPT row-deletion recognition, retention of **original** component atoms, exception-bit encoding, and a strict-separation family. The inherited shuffle implementation is theorem-level; independent checking of the full combined proof remains necessary.

## 2. Recognition without supplied split systems or parameters

Fix trial bounds ell,d,s. First use the ordinary treewidth gate tw(G)>=h => YES (tw<=sn); otherwise obtain a bounded-width decomposition. In the directional version obtain the promised parameter-bounded decomposition without the YES gate. Capacities may be capped at r, preserving cheap cuts.

Agent 10's FPT-delay MSO enumeration lists large cheap bonds uniquely by orienting their shores away from a fixed root x and recursively assigning vertices to shores, pruning prefixes for which no qualifying shore exists. The test uses connectivity of both shores, size bounds and crossing capacity. The following cap ensures an FPT total enumeration time on accepted trials and allows rejection without enumerating exponentially many bonds.

There are at most 2n-3 nonempty components of I_ell for n>=2: select one split per component, orient away from x, and obtain a laminar family of distinct nonempty subsets of n-1 elements. If delta(C)<=d, then |C|<=n(n-1)/2+d since each retained split is specified by two gaps of a single circular order. If omega(C)<=s, orient every split away from x; the shores containing a fixed vertex have antichain size <=s under inclusion (incomparable such shores are incompatible) and chain length <=n-1. Thus |C|<=s(n-1)^2. In particular every valid trial obeys the safe cap

    (2n-3)*(max(1,s)*n^2+d).

Stop and reject the trial as soon as the cap is exceeded. Handle n<=1 directly. Otherwise form the incompatibility graph explicitly in polynomial time.

For each component C compute its **original atoms**, the nonempty equivalence classes of vertices agreeing on membership in every split of C, by sorting membership signatures. Restrict splits to a single representative of each atom; no rows coincide or become trivial. Any circular order of vertices realizing any subset of C restricts to a circular order on those atom representatives; conversely expand every original atom into an arbitrary contiguous block. Thus restricting to representatives preserves delta(C) exactly, including after any row deletions.

Root the restricted split system at one atom. The binary matrix with rows the shores avoiding that atom and columns all other atoms admits the consecutive-ones property precisely when the split system admits a circular order: cut at the root atom and conversely insert that atom between the two ends of a consecutive-ones ordering. This equivalence holds for every subset of rows. Apply the FPT algorithm for Consecutive Ones Submatrix by Row Deletion, parameter d, of N. S. Narayanaswamy and R. Subashini, *Obtaining Matrices with the Consecutive Ones Property by Row Deletions*, Algorithmica 71 (2015), 758–773, [DOI](https://doi.org/10.1007/s00453-014-9925-1), [preprint](https://arxiv.org/abs/1303.1643). A deletion witness can also be extracted by self-reduction: while the matrix is not consecutive-ones, find a row whose removal leaves a YES instance with budget one smaller, and repeat. This costs at most d times the row count in decision calls. A PQ-tree then supplies the retained order. Expand the original atoms, not atoms recomputed after deletion.

If no such deletion set exists, test omega(C)<=s by Agent 10's pinned-shore MSO test: for each explicit member, test the existence of s additional large shores incompatible with it and pairwise incompatible. All those shores belong to C; no n^s enumeration is needed. When s=0 a nonempty component fails this test directly. Reject any component violating both promises. Testing ell+d+s in increasing order and stopping at the first accepted trial costs FPT time in the stated minimum. It remains to give a decision algorithm for every accepted trial.

## 3. Orientation localization and the two-anchor certificate

The input orientation reduction is recalled to make the new exception step precise. In a valid scramble every cheap bond has a unique allowed shore containing an egg (otherwise endpoints of its <r edges hit all eggs), and every egg intersects that allowed shore (otherwise a cheap egg-cut results). Allowed shores intersect pairwise. Conversely an arbitrary choice of allowed shores for all cheap bonds is sufficient if for every H with |H|<h an eligible connected set disjoint from H meets all the chosen shores. Taking these sets as eggs gives hitting number >=h and egg-cut number >=r: a cheap separating cut of minimum size can be chosen to be a bond between two connected eggs in a connected graph. Eligibility is omitted in the ordinary problem.

Fix x and represent each large split by its shore avoiding x. In any consistent orientation the selected rooted shores are upward closed, and their inclusion-minimal elements form an incompatibility clique K. The entire orientation is recovered by choosing a rooted shore iff it contains a member of K. If K is empty this is the principal orientation toward x; otherwise K lies in one original component C.

For any split outside C, exactly one shore B lies in a single original C-atom. Indeed compatibility with any member of C implies one shore is strictly contained in a member's shore, and the opposite shore A meets both its shores. Propagate this property along an incompatibility edge of C: if the next split split B, compatibility with the outside split would force one of its shores entirely inside B, contradicting incompatibility with the preceding split. Hence B is unsplit by all members of C. Its opposite A meets both shores of every C-member. The rooted-minima rule forces selection of A: if x lies in B, rooted A contains all members of K; if x lies in A, rooted B contains none. Also, if |C|>=2, each member is incompatible with another member, so both of its shores meet at least two distinct original atoms.

Use the input theorem's bounded-clique MSO branch with j=0,...,max(1,s,d) rooted generators. It covers the principal orientation, all components with omega(C)<=s, singleton components, and the case where a deletion witness removes all members of C (then |C|<=d). It checks the common egg condition, choosing small-shore orientations as in the input theorem.

Consider now an original component C with |C|>=2 and recognized exception set X of size <=d, with nonempty retained D=C minus X. Use the retained circular order on original atoms from Section 2. The actual chosen shores of D are circular intervals, pairwise intersecting. Let I be an inclusion-minimal one. Every chosen shore in D contains one of the two endpoint vertices a,b of I: otherwise its intersection with the interior of I, together with avoidance of both endpoints, forces that interval to be strictly contained in I. Since I spans at least two original C-atoms, a,b lie in different original atoms A_a,A_b. Every chosen outside-C shore contains one of a,b because its opposite is confined to a single original atom. No such restriction is imposed on the exceptional shores.

Enumerate a component C and a pair of anchor vertices in distinct original atoms, and label A_a,A_b and one shore of each exception split by unary predicates on vertices. Branch on its <=d exception bits, one per split. This uses at most 2^d assignments and introduces no incidence edges. For every large bond, apply the first matching rule:

1. If this is a split in X, use its assigned bit (recognition by equality with its labelled shore or complement).
2. If a,b lie on the same side, choose that side.
3. Otherwise let S be its a-shore. If S is contained in A_a choose its complement; if V minus S is contained in A_b choose S.
4. Otherwise the split is a retained member of C separating the anchors. Use the circular shuffle orientation described below.

For rule 3, the atom lemma forces precisely the claimed directions on the outside-C split-anchor bonds. The two containment cases cannot coincide because C is nontrivial. A retained C-member cannot satisfy either case, because both its shores meet multiple original atoms. Thus rule 4 handles exactly the retained split-anchor bonds. All predicates are MSO on the original vertex sets and unary labels; it is unnecessary to encode the large split incidence graph or recomputed atoms. In particular the proof does not incorrectly assume that the surviving incompatibility graph is connected.

## 4. Inherited scalar-window shuffle, with exception bits

For rule 4 use the two-list circular shuffle theorem in [Agent 10's circular manuscript](circular-bond-fpt-agent10.md), as extended to small shores in Sections 3 and 5 of the mixed-component input. Its hypotheses hold on the subset of retained ambiguous split cells, even when some circular intervals are not bonds or are exceptions.

Specifically, split the circular order into the two arcs from a to b. An a-shore consists of two prefixes with lengths i,j. Write alpha(i), beta(j) for the total cross-arc capacities incident to these prefixes, and c_P(i), c_Q(j) for their within-arc cut capacities. With p=r-1, cheapness implies c_P(i),c_Q(j)<=p and |alpha(i)-beta(j)|<=p. The choices of a-shores are monotone in the two prefix lengths by consistency. If any cell is positive, take t to be the minimum alpha among positive cells. Every cell with alpha<t is negative, and every cell with alpha>t+2p is positive: its beta>t+p, which is at least the beta of a positive pivot, and its alpha is greater too. Equal-alpha or equal-beta runs are handled by the actual prefix order; the strict inequalities here avoid relying on a converse to monotonicity of capacities. Enumerate t among O(n) gap values or the all-negative case. Only the gap windows alpha in [t,t+2p], beta in [t-p,t+3p] and within-arc capacity <=p need a two-chain shuffle, with opposite traversal directions and the rule that a Q-gap precedes a P-gap iff the cell is positive. Monotonicity of a partial table guarantees an extending shuffle (the same two-chain order-extension lemma as in the input theorem).

The scalar-window bounded-interface construction marks only active gaps; its cross-strip/exterior capacity bound is 10p, with within-strip prefix cut capacity <=p. The input's small connected shore markers are obtained by bounded-degree connected-set enumeration and have bounded multiplicity per vertex; the input's Section 5 establishes that they can be included in the same MSO-type grid DP without losing bounded frontier size. The only new labels are the two original atoms and at most d fixed exception shores. Unary labels do not change treewidth, active gap incidence, crossing capacity, or frontier size. Add to the existing MSO sentence the tests of rule 1, universally requiring an egg to meet the chosen side of every exception, and let the existing window rule apply only to rule 4. The number of MSO types and states increases only by a function of d and the other parameters. No extra interleaving dimension is needed.

Soundness requires only that the guessed rules orient every cheap bond and that every small hitting set is avoided by an eligible connected set meeting their chosen shores, not that every arbitrary guessed shuffle produces a consistent orientation. Completeness follows by the actual scramble, its original active component, the minimal retained interval, its exception bits, and a shuffle extending the actual monotone partial table. The other cases are covered by the bounded-rooted-minima branch. Per accepted trial the number of components, anchor pairs and pivots is polynomial with constant exponent, the bit assignments cost <=2^d, and the two-list grid has polynomially many positions times a parameter-bounded number of types. This proves the claimed FPT running time subject to the inherited theorem-level machinery.

## 5. Strict separation from the d=0 mixed parameter

For integers t>=1,m>=2, form a cycle with four anchors a,b,c,d_0 in order, successive anchors at distance L=2m+1 edges along the cycle. Give the central edge of each of the four arcs capacity t and all other cycle edges capacity 2t. Add the two opposite-anchor chords ac and bd_0, each of capacity t. Let h=r=k=4t+1 and n=4L. (The notation d_0 here names a vertex, not the exception budget.)

Every noninterval split crosses at least four cyclic edges. If it is cheap, their total must be <=4t, so exactly the four central edges cross and neither chord crosses. There is precisely one such unordered split X: the union of the a- and c-centered segments versus the other two segments. Both shores are connected via their respective chords and the capacity is exactly 4t. Every other cheap bond is circular in the given cyclic order. Hence for ell=0 all components are at row-deletion distance <=1 from circularity, and the new structural parameter is at most 1.

Consider the two other splits determined by cutting opposite pairs of central edges, i.e. grouping the anchor-centered segments AB|CD and AD|BC. Each has two connected interval shores and capacity 2t from the two central edges plus 2t from the crossing chords. On the four anchors these are the two remaining two-plus-two partitions; all three partitions are pairwise incompatible. No cyclic order of four elements realizes all three as interval splits, since one partitions opposite elements. Restricting a cyclic order of all vertices to the anchors would therefore be impossible. Both shores of each split have 2L vertices, and all three belong to one noncircular incompatibility component.

Number the vertices on arc ab by 0,...,L (a=0,b=L). The m interval shores [i,i+m] for i=1,...,m each avoid the anchors and have two boundary edges of capacity 2t, so they too give cheap bonds. The interval shores intersect pairwise, are distinct and incomparable, and their complements share every anchor, giving an incompatibility clique of size m. Each crosses X: it straddles the central edge of ab, and its complement contains anchors on both sides of X. These shores have m+1 vertices, so for every ell<=m the three core splits and the entire clique survive as large bonds in the same noncircular component. Consequently b(ell,0)>=m for ell<=m, while ell>m already gives ell+b(ell,0)>m. Thus min_ell(ell+b(ell,0))>=m, unbounded for fixed k, whereas the new min_{ell,d}(ell+d+b(ell,d))<=1.

For t=2 this is at k=9, underlying treewidth 3 (a subdivision of K4), and edge connectivity <=6 by isolating a vertex adjacent to a central edge, so this example is not an instance of the previously settled lambda>=k-2 regime. The family demonstrates a strict parameter separation; it is not a hardness claim or a counterexample to any earlier algorithm.

## 6. Reproduction and status

Run:

    node problems/ordinary-scramble-complexity/sims/exceptional_circular_agent37.js

The deterministic diagnostic independently enumerates pairwise-intersecting orientations of 300 small split systems, computes original atoms and optimal deletion sets by exhaustive atom orders, and checks active-component localization, two-anchor existence, the exact rule-2/3/4 reconstruction and partial-table monotonicity. It also checks the explicit weighted family for t=1,2,3 and 2<=m<=20. Results: 4,920 orientations; 1,213 components at distance <=2 (172 at positive distance); 3,701 applicable nontrivial active-component orientations; 30,353 ordered variable-cell pair checks; 81,738 cheap interval cuts encountered; 7,980 ordered clique-pair checks. PASS. These are finite checks of the new split-system certificate and separation construction, not a fully implemented MSO solver or independent proof review.

Source scope: the original question is ordinary scramble FPT, not the restricted row-deletion parameter. The row-deletion theorem is an external algorithmic dependency, not new mathematics here. The new contribution is a candidate exact FPT extension with strict parameter separation. A scoped search did not identify this extension in prior scramble work; external priority and independent review remain pending. No new solved-problem count. The unrestricted parameter k and the low-connectivity fixed-six slice remain open.
