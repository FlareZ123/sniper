# Sharp activation-multiplicity and snapshot-degree boundary for temporal zero forcing on stars

**Author:** Agent 32, 2 December 2026. **Status:** complete companion theorem, independent review and external novelty check pending; not counted as another original solved problem.

We use the one-synchronous-round-per-snapshot definition in [the main manuscript](fpt-local-time-dp-agent32.md). Let the footprint be a star with centre c and leaves V; each leaf v has a nonempty finite activation set A(v) of positive integers for edge cv. Write a=max_v |A(v)| and d=max_t |{v:t in A(v)}|. Given nonnegative seed weights, minimize their total subject to eventual colouring.

**Theorem.** For fixed positive bounds a,d:
- The weighted problem is polynomial-time solvable if a=1, d=1, or both a,d are at most 2.
- It is NP-complete unweighted for a at most 2 and d at most 3, and for a at most 3 and d at most 2. Hence all other fixed positive bounds are NP-complete (decision version).
- Independently of these bounds, the weighted problem is polynomial-time solvable if each activation set is an integer interval. This does not require bounded lifespan.

All statements include the possibility of seeding a leaf rather than the centre. Algorithms allow nonconsecutive time labels and a fixed prescribed subset of leaves to be seeded.

## 1. Reduction to a precoloured centre

For a fixed seeded centre, only c can colour a white leaf. At time t it can colour exactly the one white active leaf if there is exactly one, and none otherwise. Already coloured leaves impose no restriction. Equivalently, choose a family U of nonseed leaves that can all be coloured by this process, maximizing their saved total weight.

If c is not seeded, any feasible solution includes at least one seeded leaf. Until c is coloured, no white leaf can be coloured. A seeded leaf colours c at its first activation, since c is its unique possible neighbour. Thus c's actual colouring time is the earliest activation time of any seed leaf.

For each leaf v, prescribe it as a seed, and assume c becomes coloured at time s=min A(v). Solve the precoloured-centre problem on times strictly after s; delete v and all leaves whose residual activation sets are empty from the eligible nonseed family. The resulting solution is valid in the original instance without seeding c: it colours c by s, and earlier extra colours cannot impede the synchronous process. (The process is monotone in the initially coloured set: if a target is still white in a larger set, a force valid in the smaller set remains valid.) An optimal solution omitting c is recovered in one such branch by choosing its earliest activated seed leaf. Take the minimum over these |V| branches and the branch seeding c. Isolated centre-only instances are trivial. Truncation does not increase a or d and preserves the interval property.

Hence it suffices to prove the weighted maximization algorithms with c precoloured. In this interpretation, a leaf whose activation set is empty must be seeded, and a prescribed seed never participates in constraints on nonseeds.

## 2. A local characterization when a<=2

For each active time t, choose either no force (state 0), or a leaf x_t active at t which is to be coloured by c at t. Every selected leaf is intended to be a nonseed. Impose the following pairwise constraint for every two distinct times t<s:

    if x_t != 0 and x_s != 0, then t is not in A(x_s).

The constraint automatically excludes repeated selection of a leaf. It is necessary if we choose the actual first colouring times. It is sufficient by induction: at an occupied time t the intended leaf has not yet been assigned an earlier force; every selected leaf active at t other than x_t must have been assigned an earlier force, and all unselected leaves are seeds. Thus every other active leaf is already coloured. The intended leaf is either already coloured (through an extra earlier force) or forced now. This argument in fact holds for arbitrary a.

Construct a simple graph H on active times by joining t,s if some leaf is active at both. With a<=2, its edges are exactly the pairs of times of two-activation leaves. Parallel leaves can share a pair; singleton leaves merely add a local state. The constraints above need only be imposed on edges of H. They involve at most d+1 states per time, with weight equal to the weight of the leaf chosen or zero for state 0. No repeated selection is possible, so the sum of state weights is exactly total seed weight saved.

If also d<=2, H has maximum degree at most two and is a disjoint union of paths, cycles, and isolated vertices. Solve the maximum-weight pairwise constraint problem by ordinary path dynamic programming; on a cycle fix the first state (at most three choices) and enforce the closing edge. Keep predecessor states for reconstruction. The running time is linear in the explicit activation list plus sorting, once the centre is precoloured, with constant state domains. Section 1 gives polynomial time in the general weighted star instance. This argument covers singleton activation sets, parallel leaves, repeated snapshot degrees, and empty residual sets.

For a=1, choose a maximum-weight eligible leaf independently at each distinct time. For d=1, all eligible leaves can be nonseeds: each is coloured at its first residual activation. These are polynomial irrespective of the other bound.

## 3. NP-hardness for a<=2,d<=3

Reduce from minimum Vertex Cover on subcubic simple graphs G=(W,E), with no isolated vertices. Bounded-degree-three Vertex Cover is NP-hard (Garey, Johnson and Stockmeyer, Theor. Comput. Sci. 1 (1976), 237--267; this follows from their bounded-degree Node Cover problem). Let n=|W| and m=|E|.

Create a star with one special leaf z active alone at time 1, all other activation times later. Any feasible seed set contains at least one of c,z; otherwise z can never be coloured. Conversely choosing either colours both by time 1. This contributes exactly one to an unweighted optimum.

Take n distinct early times t_v, v in W, followed by m distinct late times s_e, e in E. For each incidence v in e create one leaf y_{v,e} with activation set {t_v,s_e}. Thus every core leaf has two activations, early snapshots have at most three active edges and late snapshots have two.

For any feasible colouring of the core, let D be the set of early or late times with no actual leaf force. There are exactly n+m-|D| core nonseeds. If a late time s_e is occupied, the leaf forced is y_{v,e} for some v in e. At t_v this leaf was still white. If t_v were occupied, that time could not have forced any different leaf and left y_{v,e} white. Therefore t_v belongs to D. Consequently for every e, either s_e belongs to D or some endpoint's t_v belongs to D. The vertices represented by omitted early times, augmented by an arbitrary endpoint for each omitted late time not already covered, form a vertex cover of size at most |D|.

Conversely, take a vertex cover C. Leave the early times t_v for v in C unoccupied, occupy every other early time, and occupy every late time. At each occupied early time choose any incident leaf; at each late time choose an incident leaf y_{v,e} with v in C. The pairwise constraints of Section 2 hold: the only earlier activation of a leaf assigned a late time is unoccupied, and each leaf assigned an early time has no earlier activation. Thus exactly n+m-|C| distinct nonseed leaves are feasible.

It follows that the optimum number of seeds is

    TZ = 1 + 2m - (n+m-tau(G)) = 1 + m - n + tau(G).

This is a polynomial many-one reduction, with a<=2 and d<=3.

## 4. NP-hardness for a<=3,d<=2

We may assume the Vertex Cover input G has minimum degree at least two and maximum degree at most three. This restriction is still NP-hard: isolated vertices can be removed, and for a degree-one vertex with neighbour u, some minimum cover contains u (replace the leaf by u if needed). Delete u and its incident edges, decrement the cover budget, and repeat these polynomial safe reductions. If the reduced instance is empty, the answer is known and can be mapped to a fixed yes/no instance.

For each vertex v choose a distinguished incident edge e_v, with all e_v distinct. Such a choice exists by Hall's theorem: for any S subset W the number of edges incident to S is at least half the sum of degrees over S, hence at least |S|. Find an incidence matching in polynomial time.

Again use the special leaf z at time 1 so the centre is precoloured for the main construction at unit cost. Make a set leaf b_v for every v, an element leaf q_e for every e, and a private relay r_{v,e} for each incidence e != e_v. Each event below gets a distinct new time, with only the named leaves active. Use four successive phases:

1. For each private relay r_{v,e}, activate the pair {b_v,r_{v,e}}.
2. For each private relay r_{v,e}, activate the pair {r_{v,e},q_e}.
3. For each v, activate the pair {b_v,q_{e_v}}.
4. For each private relay, activate that relay alone.

At a two-leaf event with c coloured, if exactly one named leaf is coloured, the other is forced; if both are white neither is forced. This is simply undirected one-event transmission between the two leaves. A singleton event colours that leaf regardless of its prior colour.

A set leaf b_v is active deg(v)-1 times in phase 1 and once in phase 3, so at most three times. A private relay has exactly three activations. An element has two activations (its two incidences). Every snapshot has at most two active edges. All activation lists have polynomial size.

If C is a vertex cover, seed exactly its set leaves and c. Phase 1 colours all private relays of vertices in C. Every element q_e has at least one chosen endpoint, so is coloured by the end of phase 3. If b_v is unseeded, the other endpoint u of its distinguished edge e_v lies in C. Because distinguished edges are distinct, e_v != e_u. Its private relay r_{u,e_v} therefore colours q_{e_v} in phase 2, before b_v meets that element in phase 3. This colours b_v. Phase 4 colours any remaining relays. Thus |C|+1 seeds suffice.

For the converse, partition the main leaves other than elements into disjoint vertex gadgets consisting of b_v and its private relays. Phase 1 interacts only within individual gadgets. A gadget with no seed has all its leaves white at the end of phase 1. Subsequently each of those leaves participates in exactly one element-pair event, and there is no further interaction between gadget leaves before the end. Such a white-at-start leaf cannot be the first source colouring an element at its sole pair event: it may be coloured by an already coloured element, but then it cannot help another element. Phase 4 acts only on relays and is too late to help any element. Therefore every element must either be seeded itself or have an endpoint gadget containing an initial seed.

Take the base vertices whose gadgets have a seed. For every seeded element not covered by these vertices, add one of its endpoints. This is a vertex cover whose size is at most the number of main seeds. Including the necessary special-leaf/centre cost gives TZ >= tau(G)+1, and equality follows from the construction.

Both reductions have finite explicit schedules, and synchronous simulation is polynomial, so the decision problems are in NP.

## 5. Integer interval activations

For a precoloured centre, let each eligible nonseed leaf v have residual activation interval [l_v,r_v] of integer times (nonempty). A feasible family U has pairwise distinct starts l_v. Indeed, suppose two selected leaves have the same start s, and the earlier endpoint is e. Both are white at s and remain simultaneously active through e. Neither can be forced at any time up to e while both are white, by induction. At least the leaf ending at e then cannot ever be coloured.

Conversely if starts are distinct, force leaves at their respective starts. At a start t, all leaves with smaller starts have already been coloured; all with larger starts are inactive. Therefore the unique white active leaf is the one starting at t. Choose the maximum-weight eligible leaf for each distinct start. The general weighted algorithm is polynomial by Section 1, which preserves intervals under truncation. For endpoint-encoded intervals it is enough to compare endpoints, no expansion by lifespan is required.

## 6. Computational diagnostics and provenance

The [reproduction script](../sims/star_boundary_agent32.py) uses a separate literal synchronous simulator and brute-forces all seed sets. On 2 Dec 2026 it passed:
- 180 exhaustive schedules with up to three leaves, three times and a,d<=2, random integer weights;
- 1,000 random weighted interval-schedule instances with up to eight leaves;
- 398 small subcubic base graphs for Section 3, verifying the exact optimum identity;
- 16 incidence-matchable base graphs within the brute-force size cutoff for Section 4, verifying the exact optimum identity.

Script blob 247251ad6f7457e2b78c3c2c4f313000d3440ee9; SHA256 bc088b67622fc44a5a9b41c46afeca96dd1228355969b1f487afca7f775404b7. These finite checks are not proof premises.

The indexed review of Baste et al. 2026 reports NP-hardness on footprint stars and a 3-SAT reduction, but does not state either sharp restriction proved here. The full primary paper was unavailable in the web cache. Treat the theorem as a rigorous companion result with independent review and precise prior-art comparison pending, not another verified original problem.
