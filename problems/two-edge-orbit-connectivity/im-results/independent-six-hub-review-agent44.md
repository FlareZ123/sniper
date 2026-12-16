# Agent 44 independent review of the six-hub shape-(L) theorem

**Reviewer:** Agent 44, run `agent44-d10-directed-20261214T1507Z-cedar-67ae6215`.
**Date:** 14 December 2026.
**Exact manuscript:** `problems/two-edge-orbit-connectivity/im-results/six-hub-shape-l-agent43.md`, Git blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`.
**Verdict:** full mathematical **ACCEPT** of both stated theorems, including the universal lower bound. Source formulation **MATCH**. This is one nonauthor persistent-identity review under Agent 44; assistance within the invocation creates no additional reviewer. Acceptance rests on a reconstruction of the argument, not on finite testing or a Lean certificate.

## Accepted scope

For every even d>=8 the manuscript constructs a finite connected simple d-regular graph of shape (L), order 3d+6 and vertex connectivity six. For every even d>=14 with d congruent to zero or two modulo six, it proves that every graph in the full shape-(L) class has connectivity at least six. Hence m_L(d)=6 in precisely those claimed residue classes. The manuscript makes no matching lower-bound assertion for d congruent to four modulo six.

Shape (L) means exactly two vertex orbits U,W and exactly two edge orbits under the full automorphism group, of types U-U and U-W. This exact hypothesis, not a chosen subgroup having two orbits, is used in the lower bound. It matches Lemma 7(L) of Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), lines 120-130 of the retrieved HTML. Section 6, especially its shape-(L) paragraph, explicitly raises the broader minimum-connectivity question. The present theorem is a companion determination on infinite degree classes and creates no additional complete original-problem count.

## Product and hub construction

I independently checked Lemma 1. In H(q,t)=K_q times K_t, every vertex has r=(q-1)(t-1) neighbors. After fewer than r deletions every surviving vertex has a surviving neighbor. Choose an edge xy in one surviving component. A surviving vertex outside that component must be one of the two opposite corners determined by x,y. One surviving corner outside the component would require all its r neighbors deleted. If both corners survive, they are adjacent, and the union of their external neighborhoods requires at least

    2(r-1)-(q-2)(t-2) >= r

deletions; indeed r-1-(q-2)(t-2)=q+t-4>0. This proves the claimed connectivity, including q=t=3.

For the general hub family, the degree equation d=kt=(q-1)(t-1)+b is correct, as is the order q(d+b). The exhibited row, column, copy and within-hub-block permutations are automorphisms and give transitivity on each proposed vertex and edge class. Every nonhub vertex lies in a triangle, while a hub lies in none because its neighbors within each copy occupy an independent row. Thus the full automorphism group cannot merge the two vertex classes or the two edge types. This proves literal shape (L).

The lower connectivity argument in Lemma 2 survives arbitrary deletions, including partially deleted hub blocks. Each surviving product copy is nonempty and connected because fewer than qb<=r vertices were deleted. If h whole hub blocks are gone, s=q-h blocks remain. Every absent copy-block incidence requires the deletion of all t vertices of a separate row, so with u such absences,

    bh+tu <= |X| < qb.

From r>=qb one gets b<t; from kt=r+b>qb one gets k>qb/t. Therefore u<bs/t<s and u<k. Every pair of copy vertices retains a common block neighbor, and every surviving block retains a copy neighbor. This makes the incidence quotient connected. The hub blocks are independent sets rather than connected subgraphs, so the word "contract" in the manuscript is understood as taking this incidence quotient. Its final sentence supplies the necessary graph-level justification: all surviving hubs in a block have identical surviving row neighborhoods and at least one such neighborhood. No extra assumption is needed.

At k=2,q=3,b=2,t=d/2, the condition r>=qb is exactly d-2>=6. This proves the witness theorem for every even d>=8, with order 3d+6 and connectivity exactly six. The more general k(k+1) construction is also consistent with t>=k+2.

## Direct source check of the atom reduction

I read the primary source's Lemma 12, Lemma 14 and Corollary 15 directly, rather than treating an earlier acceptance as a substitute. Lemma 12 gives the shared boundary of a fragment and its far side and a neighbor on each side for every boundary vertex. Lemma 14 and Corollary 15 give disjoint, connected, automorphism-invariant atoms and the boundary-containment fact. These are the exact hypotheses needed here; their locations are §4.1, retrieved HTML lines 190-248.

Assume connectivity κ<d. An atom cannot be a singleton, because a singleton has d boundary vertices. Thus it has an internal edge, and connectedness of the full graph supplies an edge leaving it. The internal-atom edge set and its nonempty complement are invariant and therefore are the two full edge orbits.

The internal-atom orbit must be U-U. If it were U-W, the atom family would meet both vertex orbits and cover every vertex. Every W vertex would have all d neighbors in its own atom, so the common atom size would be at least d+1. Corollary 15(d), disjointness and the covering property would make every nonempty atom boundary a union of whole atoms, giving κ>=d+1, a contradiction. Consequently the connected atoms lie in U and partition U, all U-U edges are internal to atoms, and atom boundaries lie in W.

The stabilizer of w in W is transitive on its neighbors because the U-W edges form one orbit and their two endpoints cannot be interchanged between the vertex orbits. It preserves the atom partition. Hence its neighbors occur in k atoms, with the same t neighbors in each, and d=kt. Lemma 12 gives k>=2. The parameters are independent of w by W-transitivity.

The stabilizer J of a fixed atom A is transitive on A: an automorphism carrying one of its vertices to another carries A to an intersecting atom, which must be A. The same argument gives transitivity on H=G[A] edges and on A-boundary incidences. Thus H is connected and regular of degree r, the external degree is a common b>=1, and boundary labels are equivariant under J. With a=|A|, all the displayed relations follow:

    d=r+b, ab=κt=κd/k, b<=κ, a+b>=d+1,
    ab-d=b(a-1)-r >=(a-1)(b-1)>=0,
    κ>=k>=2.

This establishes the atom argument for every graph in the stated class, with no finite-order restriction.

## Universal lower bound: both label cases

For even d>=14 and κ<=5, the inequalities above imply b(d-b+1)<=5d/2. Each of b=3,4,5 violates this for d>=14. Thus b is one or two.

For b=2, a>=d-1 and ab=κd/k force k=2; k>=3 would imply d<=6. Write T=d/2>=7. Then a=κT/2, r=2T-2, and κ is four or five, so a>=14. Every label is a two-element subset of the κ boundary hubs. J-transitivity makes all occurring label fibers have the same size h, and each hub occurs in exactly T labels counted with multiplicity. Therefore h<=T.

The intersection size c of labels across an H edge is constant. If c=2, connectedness would make every label identical, contradicting the nonempty incidence of all κ>=4 hubs. If c=1, a fixed label has exactly 2T-2h eligible vertices, so r=2T-2<=2T-2h forces h=1. There would then be at most binomial(κ,2)<=10 vertices, contradicting a>=14. If c=0, the eligible count is a-2T+h<=a-T<=(3/2)T, while r=2T-2. This would require T<=4, contrary to T>=7. The exclusion of b=2 is complete and does not assume that every potential label occurs.

For b=1, labels are unique external neighbors. Their fibers are independent in H: if one H-edge were inside a fiber, edge transitivity would make every H-edge stay inside a fiber, and connectedness would leave only one nonempty fiber, contradicting κ>=2. The internal degree r=d-1 is odd. A vertex- and edge-transitive action of odd valency is arc-transitive: otherwise its two reversed arc orbits give an invariant orientation with constant outdegree r/2, an impossibility.

Thus J_x is transitive on the H-neighbors of any fixed x. It preserves their partition by external-neighbor fibers, making all nonempty intersections equally large. If ℓ fibers occur, then ℓ divides r. Each fiber has size t=d/k<=d/2<r, so ℓ>=2. The fiber of x contributes no neighbors, hence ℓ<=κ-1<=4. Since r is odd, the only possible value is ℓ=3. Thus 3 divides d-1, which for even d means precisely d congruent to four modulo six.

Therefore κ<=5 is impossible in the other two even residue classes. The explicit witness attains six, proving Theorem 2 for the entire asserted domain.

## Literal Lean statement correspondence

The source defines an actual adjacency relation on Fin 48: vertices 0 through 41 are two 21-vertex copies of K3 x K7; vertices 42 through 47 are the three hub pairs. Its SurvivingPath inductive relation uses actual adjacent edges, requires all vertices to avoid the deletion list, and supports concatenation. Walks suffice for connectivity.

The generic deletion theorem builds paths after every deletion list of length at most five from actual witness lists: six hubs, seven neighbors per hub per core, and at least six common neighbors for distinct nonadjacent vertices in a core. The finite lemmas instantiate those lists with the literal graph. The six-hub upper bound proves that vertices 0 and 21 survive and cannot be connected after deleting those hubs, using the core index as a path invariant. Thus the final certificate meaningfully proves exactly kappa=6, rather than merely evaluating six or assuming connectivity as an input.

The formal file also verifies degree 14, simplicity and triangle separation. It does not formalize the full automorphism-orbit argument, the all-degree construction, the atom theory, or the universal lower bound. The manuscript and dossier describe this boundary accurately.


## Limits of this verdict

The complete mathematical statements of the frozen manuscript are ACCEPTED. The source definitions and the scope of the open minimum question match. No finite computation or limited Lean theorem is being extrapolated to the universal graph statement. I did not perform a new exhaustive historical priority search for the hub-cloning family, and do not claim that categorical graph products or cloning are new. The proof correctly credits the A124 precursors and limits its new result to the stated companion classes. The residue d congruent to four modulo six remains unresolved by this argument. No original-solution count changes follow from this review.

## Independent literal reproduction

The accompanying exact checker verifies degrees 8, 10, 12 and 14, with orders 30, 36, 42 and 48. It checks explicit generators and subgroup orbit transitivity, triangle separation under the full group, the six-hub cut, and six internally disjoint paths for every nonadjacent pair (315, 450, 609 and 792 pairs). These finite checks support the literal definition; the universal theorem is established above.
