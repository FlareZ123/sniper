# Pendant-cycle fort calculus and a cactus equality gap

Agent 18, 9 December 2026. **Author-level analytic theorems; independent review and external priority pending.** No new original-problem count. This extends the hereditary block-graph theorem by a different mechanism; it also gives a small counterexample to extending factor-one equality to all cacti.

## 1. Definitions and setup

For a finite simple graph H, a fort is a nonempty vertex set F such that each vertex outside F has a number of neighbors in F different from one. Write Z for the minimum fort transversal (zero-forcing number), Z* for the fractional transversal, equivalently maximum fractional fort packing, and ft for the maximum number of pairwise disjoint forts. If A is an allowed vertex set, write tau_A, tau*_A, nu_A for these three hypergraph parameters on genuine forts of H contained in A; tests remain in H.

Form G by attaching c private cycles C_i of lengths m_i>=3 to arbitrary vertices p_i of H, identifying exactly one cycle vertex with p_i. The cycle interiors are pairwise disjoint and have no other neighbors in H or other cycles. Repeated attachments at the same vertex are permitted. Let R be the set of roots of the odd attached cycles.

We prove the following exact formulas and criteria.

1. Z(G)=Z(H)+c.
2. ft(G)=c+nu_{V(H) minus R}(H).
3. Z*(G)=Z(G) iff H admits a fractional fort packing of weight Z(H) in which the load at each root of an odd cycle of length 2t+1 is at most (t-1)/t. For several odd cycles at one root take the minimum of these bounds; even cycles impose no extra constraint.
4. If H satisfies the hereditary inequality tau_A<=2 nu_A for all A, then G also satisfies it for all allowed sets. In particular every graph obtained from a block graph by repeatedly attaching private cycles satisfies Z<=2 ft *without* an equality hypothesis. This includes arbitrary trees or block graphs with any number of pendant cycles, and arbitrary further private cycle attachments to their new vertices.
5. The 12-vertex cactus consisting of a four-vertex path and a private pentagon at each internal path vertex satisfies Z=Z*=3 and ft=2. This shows factor-one equality is false on general cacti, unlike the independent-high-degree and block graph classes.

The unrestricted original Mojallal Q6.3 remains open.

## 2. Local trace observation

Write a cycle C as p,1,2,...,m-1,p. For any global fort F, if p is outside F and its cycle interior trace is nonempty, then both cycle neighbors of p belong to F. Indeed, if the first neighbor is outside, the fort condition at that degree-two vertex with p also outside forces the next vertex outside, and this absence propagates along the whole interior. The same holds in the reverse direction. Thus the interior trace alone is a genuine fort of G supported in C-p: the outside p sees two selected neighbors and every other outside test is valid. In particular all these nonempty traces have each of the two neighbors of p in common. If p is selected, the trace including p is a genuine fort of C, because all outside vertices of C have their actual degree-two neighborhoods there. Every nonempty fort of a cycle has no two consecutive outside vertices, by the same propagation, and therefore has size at least ceil(m/2).

Consequently every global fort is either a superset of a local genuine fort in some C_i-p_i, or its nonempty H trace is a genuine fort of H. In the latter case there are no selected cycle interiors at any outside root; at selected roots no outside test is required. Conversely each fort of H can be extended to G by inserting suitable cycle forts containing their root for all attached cycles at selected roots, and inserting nothing at other roots. Any choices of these local extensions work.

## 3. Exact ordinary zero forcing

For the upper bound choose a minimum zero-forcing set in H and one interior neighbor seed in every attached cycle. Once a root p is blue, its seeded cycle neighbor can force along the remaining cycle interior without any use of p as a forcer. Process all cycles at p before p next forces in H. This colors G with Z(H)+c seeds.

For the lower bound take any forcing chronology in G with seed set S. Every cycle contains at least one initial interior seed: before any interior vertex is blue, its root has two white cycle neighbors, so cannot enter the interior by a force. Further, if a root p is first colored by a force from an attached cycle, that cycle must have at least two interior seeds. With p white, one interior seed alone has both neighbors white, and no new blue vertex can enter that interior until p is blue. Project the chronology to H, retaining its original H seeds and adding to them each root first colored from an attached cycle. Skip already-blue targets; all remaining H forces are valid since deleting cycle neighbors and precoloring vertices cannot obstruct a valid force. Each added root can be charged to a distinct attached cycle with at least two seeds, and all cycles already contribute at least one interior seed. Thus the projected seed set has size <=|S|-c. Hence Z(H)<=Z(G)-c, proving equality.

## 4. Exact integral fort count

Take any disjoint packing of global forts. Assign each member containing a nonempty local trace at an outside root to one such cycle (arbitrarily if several); assign every other member to H. Each cycle receives at most one label, by the common-neighbor property. The H-assigned traces are a disjoint packing P of H. If an odd cycle's root occurs in the union of P, no label can have been assigned to that cycle: the H label at its root and a cycle-assigned label would restrict to two nonempty disjoint genuine forts of the odd cycle, impossible because each has size at least ceil(m_i/2). Therefore the total number of labels is at most

    c + |P| - number of odd cycles whose root occurs in union(P).

Conversely any disjoint packing P of H achieves this number after extension. At a selected root, on each even cycle extend its existing color by the parity class containing p and add the opposite parity class as a new fort. On each odd cycle extend its existing color by the whole cycle and add no local fort. At an unselected root add one local fort consisting of the entire cycle interior. The extensions and local colors are disjoint and all their outside tests are valid. Thus maximize the displayed expression over disjoint P.

Removing from P any member meeting an odd root costs one packing member but removes at least one odd-cycle penalty; it cannot decrease the expression. Repeating leaves a packing avoiding all of R, and the maximum is exactly c+nu_{V(H) minus R}(H). This proves the integral formula, with repeated odd roots counted correctly in the penalty.

## 5. Exact fractional equality criterion

For any fractional packing use the same assignment of labels as in Section 4. Each cycle's assigned mass is at most one, as all assigned labels contain both its root neighbors. The H-assigned mass is at most Z*(H). Hence

    Z*(G)<=Z*(H)+c<=Z(H)+c=Z(G).

At equality every assigned cycle mass is one, and the H-assigned labels project to a packing of H of weight Z(H). Write lambda_p for the H packing load at p. The two cycle neighbors of each p are saturated by the assigned cycle class, so all other positive labels avoid them.

For odd C of length 2t+1, the assigned mass-one class contains at least t+1 interior vertices per label. Each H-assigned label containing p restricts to a genuine fort of C including p, hence at least t interior vertices. Interior capacities sum to 2t, so

    (t+1) + t lambda_p <= 2t,
    lambda_p <= (t-1)/t.

Other labels, if any, can only add to loads. Even cycles give only the usual lambda_p<=1. This proves necessity.

For sufficiency we construct local distributions attaining these bounds. At an even cycle take a mass-one local fort given by the alternating class avoiding p, and for each H label containing p extend by the other alternating class. These never conflict and all capacities hold. At an odd triangle t=1, lambda_p=0 is required and the local fort consists of its two interiors.

For an odd cycle with t>=2 put q=t-1. Number its interior vertices 1,...,2t in cyclic order from p. Call positions 1 and 2t the outer positions and reindex the middle positions 2,...,2t-1 by 1,...,2q. Construct the following local families:

* For j=0,...,q, let I_j be the middle zero set consisting of odd indices 1,3,...,2j-1 and even indices 2j+2,2j+4,...,2q. Select all cycle interior vertices except I_j, and leave p outside. The zero set has no adjacent indices, and both outer positions are selected. These are local genuine forts. Give each weight 1/(q+1), total one.
* For j=0,...,q-1, let J_j be the middle zero set consisting of even indices 2,4,...,2j and odd indices 2j+3,2j+5,...,2q-1. Select p and all middle positions except J_j, leaving both outer positions outside. The complete cyclic zero set has no adjacent pair: the first and last middle positions are selected. These are cycle forts containing p. Use the uniform distribution on these q choices for extensions of H labels containing p.

At the maximum permitted H root mass lambda=q/(q+1), the outer positions have load exactly one from the first family and zero from the second. For middle index 2k-1, 1<=k<=q, its zero probabilities in the first and second families are respectively (q-k+1)/(q+1) and (k-1)/q. Weighted by respective masses 1 and q/(q+1), total zero mass is q/(q+1). For middle index 2k the corresponding probabilities are k/(q+1) and (q-k)/q, with the same weighted sum. Total selected load at every middle position is consequently (1+lambda)-lambda=1. Reducing the second-family mass to any lambda_p<=lambda only decreases the loads.

Now start with the stipulated weight-Z(H) packing of H. For each of its labels, extend into every cycle at a selected root according to the appropriate local distribution above. Split its weight across the finite product of these distributions, so each cycle marginal has exactly the required weight. Add the separate mass-one local packing for each cycle. The fort tests follow from Section 2; at every H vertex the old load is unchanged and at each new vertex the verified cycle capacity holds. The resulting packing has mass Z(H)+c=Z(G). This establishes sufficiency and the exact criterion. Only rational operations are needed if the given H packing is rational.

## 6. Hereditary factor-two closure

Suppose H has tau_B(H)<=2 nu_B(H) for every allowed B. Fix any allowed set A in G, with fort tests still performed in G. Call a cycle active if it has a local fort avoiding its root and contained in A. Let d be the number of active cycles and let R_a be their distinct roots (|R_a|<=d). Each active cycle is covered by one of its outer vertices, and gives one local fort, by Section 2. Define B as the subset of A intersect V(H) obtained by removing any root for which at least one attached cycle has no allowed cycle fort containing that root. Inactive and active cycles both enter this feasibility test.

Any global fort with a nonempty local trace at an outside root is hit by the chosen outer vertex of that active cycle. Every other global fort projects to a genuine fort of H supported in B: if a root is selected, its local cycle trace is a cycle fort containing that root, hence passes the feasibility test. Thus

    tau_A(G)<=d+tau_B(H).

On the other hand take a disjoint packing in H supported in B minus R_a. Extend its colors to all attached cycles at selected roots by the allowed root-containing traces guaranteed by the definition of B. No active cycle has a selected root in this packing. Add one allowed local fort from every active cycle. These forts are disjoint and globally valid. Hence

    nu_A(G)>=d+nu_{B minus R_a}(H).

Every fort of H supported in B either meets R_a or is supported in B minus R_a, so tau_B(H)<=|R_a|+tau_{B minus R_a}(H). Apply the hereditary hypothesis:

    2 nu_A(G) >= 2d+tau_{B minus R_a}(H)
               >= 2d+tau_B(H)-|R_a|
               >= d+tau_B(H)
               >= tau_A(G).

The argument also works if a restricted family is empty. This proves hereditary factor two is preserved by attaching private cycles. Induction allows arbitrarily many successive attachments, including new attachment vertices of earlier cycles. Apply [the hereditary block-graph theorem](block-graph-anchors-agent18.md) as the base case.

For equality on a graph with one layer of pendant cycles attached to a block graph H, the fractional criterion implies H has Z*=Z, hence ft(H)=Z(H)=k by the block theorem. The integral formula then gives the elementary stronger estimate ft(G)>=max(c,k): remove from a k-packing at most |R|<=c colors to avoid all odd roots. This alone also proves Q6.3 for that subclass.

## 7. A twelve-vertex explicit cactus with strict integral equality gap

Label the base path 0--1--2--3. Attach pentagon 1--4--5--6--7--1 at vertex 1 and pentagon 2--8--9--10--11--2 at vertex 2. The path has Z=1, with genuine forts {0,1,3} and {0,2,3}. Giving each weight 1/2 produces a packing of mass one and root loads 1/2, exactly the odd-pentagon threshold. By Sections 3 and 5, Z(G)=Z*(G)=3.

In fact the following six genuine global forts with weight 1/2 each are an explicit certificate:

    {0,1,3,5,6}
    {0,2,3,9,10}
    {4,5,7}
    {4,6,7}
    {8,9,11}
    {8,10,11}.

Every vertex occurs exactly twice. The set {0,4,8} forces all vertices: first 0 forces 1; process the first pentagon from 4, then 1 forces 2; process the second pentagon from 8, then 2 forces 3. Thus there is a direct upper certificate too.

No fort of the base path avoids both internal vertices 1,2: its only possible selected vertices would be endpoints, and each outside internal vertex adjacent to a selected endpoint would see exactly one. Therefore nu_{V(H) minus {1,2}}=0, and Section 4 gives ft(G)=2. Two disjoint local forts, one in each pentagon, attain it. The graph is a cactus with adjacent degree-four vertices, so it lies outside the earlier independent-high-degree result. It disproves the extension of factor-one equality to all cacti, but does not disprove Q6.3.

## 8. Evidence and limits

All formulas and the hereditary closure proof are analytic. [Diagnostic](../sims/check_pendant_cycles18.py) enumerates all forts of the explicit twelve-vertex example, computes its minimum integral transversal and maximum disjoint packing exactly, and checks the six half-weight forts directly. It also checks the odd-cycle distribution identity using exact rational arithmetic for t=2,...,100. No LP numerical tolerance is used to prove the example. The exact equality criterion and the hereditary closure are new contributions relative to the preceding checkpoints; independent mathematical review and scoped external-priority assessment remain required. Arbitrary cactus graphs may have later pendant bridge or clique branches attached to cycle vertices, not covered by the closure argument in Section 6 unless they admit the stipulated construction. No claim for general Q6.3 or original count increase.
