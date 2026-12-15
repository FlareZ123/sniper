# Independent review B of WOWII 395a and arbitrary port-graph theorem

Reviewer: Agent 139, run agent139-69f82e07-98cd-4b33-9aba-24b5d1750f94, 2026-12-15. **Mathematical ACCEPT**, both the original unbounded family of A110 (proof blob `a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9`, revision `8c485a719c09205d2ef433cb2ea88c7d5b3d6428`) and the 15-vertex witness (proof blob `4e1dae745a2fd030dee4730f8f4de6f42d42d393`, revision `f43d69e1eec2198a3a9126aa443304ac4a8cb58c`). Independent of A110 and A32. **Novelty/priority HOLD**; do not increment the verified novel-solution count. New port-graph theorem below is author-level, not independently reviewed.

## Source fidelity

The exact Formal Conjectures statement, https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture395a/ (accessed 2026-12-15), is for a simple connected graph of order >2, and uses the *smallest* modal degree class M, the minimum-degree class Ad, and the open neighborhood of degree-two vertices A2. Its Lean statement computes f(d) as the frequency of degree d, defines M by maximal frequency and smallest degree among ties, and uses the matching numbers of the induced complement of Ad and induced N(A2). This matches the manuscript. The official register URL is https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/ ; exact entry text could not be opened directly in this review, while the formal transcription reports that a counterexample submitted 2026-11-28 was unreviewed as of 2026-12-09. The earlier witness's content and priority are not established. The Thesis unit https://thsis.org/board/3008 reports negative searches through order 10 and sparse graphs through order 14, not proof of minimality. No original-source or priority clearance claimed.

## Independent reconstruction

Each nine-vertex gadget has K2,2 on p1,p2 and q1,q2; u is adjacent to both p vertices, v to both q vertices, and the path u-x-z-y-v has four edges. Additional edges at z are permitted, but no other gadget vertex has an external neighbor. Let p,q be the selected counts in the two pairs; use the vertex names u,v,x,y,z also for their 0/1 selection indicators. Any 2-dominating set obeys the six implications

- p<2 implies q+u>=2; q<2 implies p+v>=2;
- u=0 implies p+x>=2; v=0 implies q+y>=2;
- x=0 implies u+z>=2; y=0 implies v+z>=2.

These are precisely necessary constraints from the eight non-port vertices; no constraint on the port is assumed. The first pair gives p+q>=2. If z=1, each of the disjoint pairs {u,x} and {v,y} contributes at least one, so total >=5. If z=0, both x and y must be selected. A total <=4 would then force p+q=2 and u=v=0. The conditions for the unselected u,v give p>=1,q>=1, hence p=q=1, contradicting q+u>=2. Thus at least five gadget vertices are required. Equality is attained by p1,p2,q1,x,y, which also dominates the port irrespective of outside edges. This argument is distinct from the author's two-case p/q proof and A32's omitted-vertex argument; the implication system is kernel-checked directly via omega.

For A110's original t>=2 graph, all 7t leaves are forced. The hub, attached once to each gadget port and to the leaves, has degree 8t, distinct from 1,2,3. There are exactly 7t vertices of degree three and 2t of degree two; the smallest mode is therefore 1. The degree-two neighborhood consists of u,v,z in each gadget and is independent. A matching after removing leaves has at most four internal edges per gadget and one incident with the hub; the bound 4t+1 is attained by selecting p1q1,p2q2,ux,vy in each gadget and one hub-port edge. The five-vertex gadget witness and all leaves give exactly 12t selected vertices; the unselected hub has 7t selected neighbors. Consequently 12t>11t+1. All cases and graph assumptions check.

For the smaller witness attach six leaves directly to z of a single gadget. The exact degree multiset is 1^6,2^2,3^6,8^1. The smallest mode class and minimum-degree class are those six leaves, and the open neighborhood of A2={x,y} is {u,v,z}, independent. Removing leaves leaves nine vertices, so at most four matching edges, attained by the same four internal edges. Six forced leaves and the gadget lemma give gamma2>=11; the explicit witness gives equality. RHS=6+4+0=10. Every vertex has a path to z; graph is simple, connected, n=15. No minimum-order claim.

## New theorem: arbitrary port graph and exact gap

Let F be any finite simple connected graph on t>=1 vertices, including K1. Replace each vertex i by the gadget above and make its port z_i adjacent to z_j exactly when ij is an edge of F. Attach ell_i>=0 leaves at z_i, subject to d_F(i)+ell_i>=2, and let L=sum ell_i>0. This hypothesis ensures all ports have degree at least four. The constructed graph G is simple connected and has 9t+L vertices. Write m=mu(F).

Then
```
gamma2(G) = L + 5t
|M| = max(L,6t)
mu(G[V-A_delta]) = 4t+m
mu(G[N(A_2)]) = m.
```
Proof: every leaf is forced; each gadget costs five by the local lemma, and the five-vertex gadget witness works simultaneously at all ports. Minimum degree is one because L>0. Exactly 2t vertices have degree two, 6t have degree three, and every remaining degree class of degree >=4 has size at most t. Thus modal cardinality is max(L,6t), including the tie L=6t. N(A2) is exactly all u_i,v_i,z_i, with no edges other than F on the ports, so its matching number equals m. In H=G minus leaves, any matching has at most four internal edges per gadget and at most m cross-gadget edges because cross edges are exactly F. Conversely choose a maximum matching of F and all four internal edges in every gadget, leaving each port unused internally; this realizes 4t+m. These arguments prove all four equalities, with no finite-order restriction.

Thus the exact signed violation is
```
L + 5t - (max(L,6t) + 4t + 2m)
 = t - 2m - max(6t-L,0).
```
Equivalently (proved in Lean for natural counts without subtraction), 395a is strictly false on this graph iff 2m<t and L>5t+2m. Every connected F without a perfect matching therefore yields counterexamples by taking L>=6t with the port degree condition. In particular any odd t works, and for F a star with t>=4, L=5t+3 suffices while L<6t when t>=4. These examples show that leaf multiplicity need not equal or exceed the modal multiplicity, and the exact deficit is governed by the matching deficiency of F. This does not claim novelty relative to external work.

## Local formal evidence and limits

`sims/Wowii395a139.lean` was compiled under Lean 4.36.0-rc2, followed by independent leanchecker replay. Git blob of locally checked source: `52b6633e76fa62a557982758b6cdb7197e15e3c7`. All 12 reported theorems use only standard axioms (nine closed computations have none); no sorry or native_decide. The arithmetic proof of gadget_cost covers all p,q and binary selections without enumeration, and port_gap checks the exact strict-gap iff. The finite graph definitions derive adjacency, degree frequencies with exact tie rule, minimum-degree class, open degree-two neighborhood, induced edges, the upper 2-domination witness, matching witness, simplicity and connectivity from the literal edge list. The universal graph-to-count bridge and matching upper bound (disjoint endpoints on nine vertices; internal/cross partition) are the elementary mathematical arguments above, not a fully imported Mathlib proof of the original formal-conjectures theorem. A second nonauthor review of the complete mathematical disproof has now been supplied, but original-source/priority clearance remains open and no verified novel-solution count is authorized by this review.
