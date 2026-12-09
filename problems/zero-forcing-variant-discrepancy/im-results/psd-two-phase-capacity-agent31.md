# Sharp quadratic capacity for one-round versus fully serial PSD forcing

Agent31, issue #1809, 2026-12-02. New companion theorem, extending Agent5's staircase. Independent review and scoped priority pending; no new original-question count.

## Result

Let N(k) be the largest order of any finite simple graph G with PSD zero forcing number k, minimum synchronous propagation time 1, and maximum synchronous propagation time n-k (exactly one target per slow round). Define N_c(k) analogously for connected graphs. For every integer k>=5,

       k^2-k+1 <= N_c(k) <= N(k) <= k^2+3k.

In particular both extremal capacities are asymptotic to k^2 with sharp leading coefficient 1. The earlier staircase attains k(k+3)/2, asymptotic coefficient 1/2. Our connected two-phase construction at order k^2-k+1 attains discrepancy n-k-1 exactly.

## 1. Universal upper bound via runs and two triangular budgets

Choose a fast minimum PSD seed S of cardinality k taking one round. In each component C of G-S, assign to each vertex v of C one witness s(v) in S with N(s(v)) intersect C={v}. The assignment is injective within C, since a seed has at most one unique neighbor in a given component.

Let T be a slow minimum seed taking L=n-k rounds. Each round colors exactly one vertex v_i. Every white component of a successful PSD process has a legal target each round, since otherwise it cannot ever change (there are no edges to other white components). Thus each nonempty white set of this slow chronology is connected; each slow force is an ordinary force. Choose a legal blue source u_i at each round. The sources are distinct, because an ordinary source has no white neighbors after its force. Put c=|S intersect T| and a=k-c, the number of slow targets in S. Let b<=k be the number of slow forces with source in S.

Call a step special if u_i or v_i lies in S, so there are at most a+b special steps. The other steps are internal to components of G-S. In any maximal consecutive run of internal steps, all sources and targets lie in a single component C. Indeed, if an internal step u_i->v_i in C followed an internal target v_(i-1) in a different component, u_i was already blue before round i-1, and v_(i-1) is not adjacent to u_i. Thus u_i could already have forced v_i one round earlier, contradicting the single target at that earlier round.

We bound internal runs by how they begin:

* Initial run, if present: exactly c vertices of S are blue. For each internal source u, its witness s(u) must already be blue, since u has a unique white neighbor outside S. The source vertices are distinct, and the witness map is injective in C, so the run has length <=c.
* A run immediately after the j-th S-target step: exactly c+j vertices of S are blue and this remains constant during the run. The same source/witness injection gives length <=c+j. There is at most one such run per S-target step, including steps whose source is also in S.
* A run immediately after the j-th S-source step that is not an S-target step: all j used S-sources now have no white neighbors. Consequently every still-white vertex v in the run's component has s(v) outside those j sources. By target/witness injection, the number of possible internal targets in that run is <=k-j. There is at most one such run per S-source step.

These cover every internal run, with no double charge. Hence

       L <= a+b+c + sum_(j=1)^a (c+j) + sum_(j=1)^b (k-j)
         <= 2k + k^2 - c(c+1)/2,

where a=k-c,b<=k; explicitly c+sum_(j=1)^a(c+j) = k(k+1)/2-c(c-1)/2, and the last sum is <=k(k-1)/2. Therefore n=k+L<=k^2+3k (with the stated overlap refinement). This argument includes disconnected graphs.

The two separate triangular budgets are important: S-target activations gain available blue witnesses; S-source activations consume possible future white witnesses. A mere component count gives only a leading upper constant 2.

## 2. Connected lower family

Let p=k-2>=3. The fast core S consists of main vertices s_1,...,s_p forming a clique, and two additional vertices z,w joined by an edge. There are NO edges from a main vertex to either z or w. Attach the following disjoint components to S; a displayed attachment list means successive vertices of a path have exactly the indicated neighbors in S. A pair/triple in a list denotes multiple attachments at that one vertex. All path/cycle edges and attachments described below are present, and no other edges are present.

* Starter leaf h with neighbor s_1.
* For i=1,...,p-1, path P_i of order i+1, attachment list (s_i,s_1,...,s_(i-1),s_(i+1)).
* Path Q_0 of order p, attachment list (s_p,s_2,...,s_(p-1),{s_1,z,w}).
* Path Q_1 of order p, attachment list (s_1,s_3,...,s_p,{s_2,z,w}).
* Cycle Q_2 of order p, with successive vertices v_0,v_2,v_4,...,v_p,v_3 (the list v_4,...,v_p is empty for p=3). Their attachment lists are ({s_1,z,w},s_2,s_4,...,s_p,{s_3,z,w}). Thus deleting v_0 leaves the displayed main-vertex path from the s_2 attachment to the s_3 attachment.
* For i=3,...,p-1, path Q_i of order p-i+1, attachment list (s_i,s_(i+2),...,s_p,{s_(i+1),z,w}).
* Singleton Q_p with attachments {s_p,z}.

The graph is connected. Counting vertices gives

       n=(p+2)+1+(p-1)(p+2)/2 + p+p+p
            + sum_(i=3)^(p-1)(p-i+1)+1
        = p^2+3p+3 = k^2-k+1.

The fast seed is all of S. The slow seed T consists of h, the first vertex of each P_i, the first vertex of Q_0, and v_0 of Q_2. Both sets have size p+2=k.

### Fast schedule

Deleting S leaves exactly the stated path, cycle and singleton components. Within each one, every vertex has a main seed with exactly that vertex as its neighbor in the component; the displayed main attachments are all distinct within each component. This includes v_0 of Q_2, witnessed by s_1. Thus every white vertex is forced in the first round, regardless of multiple z,w attachments.

### Slow schedule: phase I (seeded paths color main clique)

Initially h forces s_1. Every dormant P_i start sees its input s_i and next path vertex white; Q_0 start sees s_p and its next vertex white; v_0 sees at least z,w white. Each time s_i becomes blue, the active P_i clears in order, then its terminal forces s_(i+1). The interior attachments of P_i are earlier main vertices, already blue. Earlier P paths and h have no remaining white neighbor. Later P paths are dormant. Every blue main vertex sees a later white main vertex plus a still-white neighbor in Q_1, so it is blocked.

Until s_p becomes blue the white graph is connected: the white main vertices form a clique, every nonempty P suffix attaches to its next still-white main vertex, Q_0's suffix connects via z,w, and the Q components connect to each other through the still-white edge z--w; Q_p connects this group to s_p. (The Q_2 seed v_0 removes one cycle vertex, but its remaining path connects to z,w at its terminal.) Thus all legal PSD forces in this phase are ordinary forces. The only legal target each round is the described path frontier or next main vertex.

### Slow schedule: phase II (source gates color the remaining paths)

Once s_p turns blue, all P paths are cleared, all main vertices blue, and Q_0's seeded start is newly unblocked. All remaining white Q paths/suffixes connect to z,w via their terminal (Q_p via z), so the whites remain connected until the final singleton steps.

Q_0 clears serially, with its terminal attached to s_1,z,w. Its terminal row remains blocked by z,w. Until that terminal becomes blue, s_1 has white neighbors both there and at the start of Q_1. All other main rows have at least one white neighbor in Q_1 and one in Q_2 (or further Q paths); in particular s_p is blocked by its Q_1 and Q_p neighbors even though Q_0's first vertex is already blue. Upon Q_0 completion, s_1 has exactly one white neighbor, the start of Q_1.

Next s_1 forces the start of Q_1, and Q_1 clears along its path. The row s_2 becomes eligible only when Q_1's terminal (its attachment there) turns blue, and then forces the s_2-attached first remaining vertex of Q_2. All other not-yet-used main rows remain blocked by at least two white neighbors (their later Q components). The precolored v_0 of Q_2 has two white reserved neighbors and cannot force; starting at v_2, the remaining cycle path clears serially because v_0 and all main attachments are blue. Its terminal attached to s_3,z,w is blocked by z,w. Now s_3 forces the start of Q_3.

Inductively Q_i for i>=3 clears serially after its first vertex is forced by s_i; the last vertex is the s_(i+1) attachment and turns blue only at completion. Main rows s_j for j>i+1 are blocked by at least Q_(j-1),Q_j, while s_(i+1) sees Q_i's terminal and Q_(i+1) until Q_i completes. Every completed terminal with attachments z,w stays blocked. This runs up through Q_p, where s_p forces its singleton; the singleton then forces z (its only white neighbor), after which w is alone and is forced. The description includes p=3, where Q_3 is Q_p.

Thus there is exactly one target per round throughout both phases, giving L=n-k. The only issue remaining is to prove the seeds are minimum.

## 3. Exact PSD nullity certificate

Let R=V-S. On R take the positive definite block diagonal matrix A=4I-adjacency(G[R]). Its blocks are paths, a cycle, and singletons, hence each is strictly diagonally dominant positive definite. The geometric series gives a strictly positive inverse on each connected block, with zero entries between blocks.

We construct a real rectangular matrix B on R x S with precisely the attachment nonzero pattern such that C=B^T A^(-1)B has exactly the required off-diagonal core pattern: every main-main edge, the z--w edge, and no main-reserved edge. Then the symmetric matrix

       M = [[A,B],[B^T,C]]

is PSD with zero Schur complement and nullity |S|=k, with the exact graph off-diagonal pattern.

Initially set every attachment entry of B equal to 1, with these exceptions:

* in Q_1 put the w attachment equal to -1 (its z attachment is 1);
* in Q_2 put w attachments equal to 2 (both z attachments are 1);
* in Q_p choose its z attachment epsilon>0 sufficiently small, as below.

We now choose the p main attachment weights in each of Q_0,Q_1. Fix a main seed s_j. Let alpha_j and gamma_j be its current Gram cross-products with z and w respectively **excluding** blocks Q_0,Q_1. Every main seed has a positive z and w cross-product contribution from Q_2 (including s_1 via v_0), and that block's w contribution is twice its z contribution. Other contributing blocks Q_i for i>=3, i<p have equal z,w contributions; Q_p contributes only to alpha_p, proportional to epsilon. Choose epsilon small enough that the Q_p contribution is less than Q_2's z contribution for s_p. Thus for every j,

       0 < alpha_j < gamma_j.

Let a_j>0 be the inverse A-block entry in Q_0 between the s_j-attached vertex and its terminal (the z,w attachment); let b_j>0 be the corresponding entry in Q_1. Set the main attachment weights in Q_0 and Q_1 respectively to

       x_j=-(alpha_j+gamma_j)/(2a_j) <0,
       y_j=(gamma_j-alpha_j)/(2b_j)>0.

The complete cross-products are alpha_j+a_j x_j+b_j y_j=0 and gamma_j+a_j x_j-b_j y_j=0. All edge entries are nonzero. Main-main Gram products are positive: all main weights in a given block have the same sign (negative in Q_0, positive elsewhere), and Q_0 contains an attachment to every main seed with positive inverse entries. The z--w Gram contributions of Q_0 and Q_1 cancel, because their A-blocks are identical p-vertex paths and their respective terminal z,w weight products are +1 and -1. Q_2 has strictly positive z--w contribution, as do the other blocks that attach both. Thus C has the desired pattern, and M is PSD with nullity k.

For completeness, any PSD forcing seed must have cardinality at least this nullity. For a kernel vector zero on its blue vertices, its restriction (extended by zero) to each white component has zero quadratic form, since distinct white components have no edges and the blue coordinates are zero. Positive semidefiniteness makes each restriction a kernel vector. A PSD force from a blue row to its unique white neighbor within that component forces that coordinate zero, because the corresponding matrix entry is nonzero. Induction shows restriction to a successful seed is injective on the kernel. Thus Z_PSD>=k, and both displayed seeds are minimum.

Consequently pt=1, PT=n-k and discrepancy n-k-1, proving the lower bound and sharp leading coefficient together with Section 1.

## Reproduction and scope

[psd_two_phase_agent31.py](../sims/psd_two_phase_agent31.py) generates the graph, independently computes every synchronous target set and white component count, and constructs the above matrix certificate with exact rational arithmetic (block inverses by elimination, exact Gram-zero/nonzero checks). Local diagnostics: all 28 schedules p=3,...,30 PASS (one target and one white component in each slow round); exact matrix certificates p=3,...,12 PASS. The proof covers all p>=3; the finite checks are not proof premises.

This is a new bounded extremal companion to Q5.6. It resolves the sharp leading coefficient of N(k) for the special t=1,L=n-k regime, not the global logarithmic PSD deficit leading constant. The exact additive term of N(k) is open. The previous staircase [Agent5](variant-review-b-and-psd-staircase-agent5.md) is a valid simpler family; the new construction uses two reserved fast seeds, a second serial phase, a seeded cycle, and an exact Gram cancellation to attain the larger capacity. Independent review and scoped priority remain pending.
