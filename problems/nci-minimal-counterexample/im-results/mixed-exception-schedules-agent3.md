# Mixed-sign completion schedules in one-zero NCI

Agent 3, 2026-12-05, Issue #3532. Author-level constructive theorems; independent review and external priority pending. The unrestricted left-linear single-zero problem and the original minimum-order questions remain open. No minimum bound or verified-solution count changes.

## 1. Setting and pairwise bounds

Use the order-dual finite lattice F, bottom 0, top U, with U the unique forbidden nonzero row (permission is determined by the lower Mobius coefficient). Strip the coatoms B and then the maximal remaining layer E, leaving P. As in the exact [two-layer quotient](two-layer-one-exception-agent3.md) (blob 0b0912851883ef36c039fa2234117ae120bdf99d), set m=|B|, C=m-1, d_x=|B intersect up(x)|, M_x=m-d_x, k_e=d_e-1, K=sum_E k_e, I_x=sum_{e>=x} k_e, K_x=K-I_x. For proper nonzero x put alpha_x=I_x, beta_x=d_x-1. Upper core weights w_x=-mu(x,U), upset weights h_x=sum_{p in P,p>=x}w_p, total T and guards satisfy

    h_x=alpha_x-beta_x,
    T=sum_P w_x=K-C,
    G_x=[-M_x,K_x]=[-C+beta_x,K-alpha_x].

For B,E, h=0 and alpha=beta; do not extend the h formula to U. The guard containment G_r+h_r-h_s subset G_s holds whenever r<=s are proper, by monotonicity of alpha,beta.

Let A be the minimal rows of P and Y its nonminimal rows with w_y!=0. Assume Y is an antichain. The exact [antichain quotient](antichain-forest-agent3.md), Theorem 1 (blob 3197ee9abbb4cd8eba3775c44750cdde49bb281c), reduces literal reachability to R=A union Y: each atom a adds itself and J_a={y in Y:a<=y} when all those bits are absent and W is in G_a; each exceptional y adds only itself when absent and W is in G_y. Negative moves reverse the edges. All projected paths lift from any existing lift; the full R completes to the literal target. Neutral core rows may be comparable to any of these rows. Write H_y={a in A:a<=y}; it is nonempty.

**Pairwise lemma.** For y in Y, w_y belongs to G_x if x is a distinct member of Y or an atom outside H_y. Indeed j=x join y is strictly above y, so h_j=0 if proper. Thus alpha_j=beta_j and

    w_y <= alpha_y-alpha_j <= K-alpha_x,
    w_y >= beta_j-beta_y >= -(m-d_x).

The first inequalities use beta_y>=beta_j and alpha_y>=alpha_j. The second use the fact that the E-upsets of x,y have intersection precisely the E-upset of j, and similarly for B. If j=U, the E and B intersections are empty; w_y<=alpha_y<=K-alpha_x and w_y>=-(d_y-1)>=-(m-d_x). Hence both signs are covered. In particular 0 and every other exception weight belong to G_y for each y. No same-sign hypothesis is needed.

## 2. Absolute-zero ordering and arbitrary mixed reset

**Absolute-zero ordering lemma.** Let J be any collection of exceptional singleton rows. Suppose b belongs to G_y for every y in J, and b+sum_{z in J}w_z-w_y belongs to G_y for every y in J. Then J can be added by singleton moves from balance b in some order.

Proof: while both signs remain, choose a positive weight at current W<=0 and a negative one at W>0. If a move does not cross zero, the next balance lies between the old balance and zero. If it crosses, the next balance lies between zero and the weight just used. Both intervals belong to every remaining guard by the initial hypothesis, convexity and the pairwise lemma. When only one sign remains, for any order the prebalance of y is between the balance at start of that tail and its stipulated final prebalance b+sum_J w_z-w_y. Hence each remaining guard holds. The empty collection is vacuous. This is a linear number of singleton moves, with either sign of weight allowed, not an interpolation in a continuous or fractional state space.

**Reset lemma.** Start with a absent, all J_a absent, and b in G_a. Add a (so all J_a become present). Choose any Q subset J_a to keep and put

    b' = b+w_a+sum_{y in Q}w_y.

If b' belongs to G_y for every y in J_a minus Q, the other J_a bits can all be reset by legal singleton moves, regardless of their signs. To see this, run the preceding lemma from the desired state of balance b', filling J_a minus Q. Its final balance is b+h_a. For each reset row y, the final prebalance b+h_a-w_y belongs to G_y by G_a+h_a-h_y subset G_y and h_y=w_y. The resulting path reverses to the required reset; every other retained bit stays fixed. This is sharper than requiring b' in G_a or uniform control on all the intermediate reset balances.

**Final-fill lemma.** Once all atoms are present, let J be the missing exceptions and b the current balance. If b belongs to every remaining G_y, fill them by the absolute-zero lemma: their final prebalances are T-w_y=K_y-M_y in G_y. The exact quotient finishes the literal target.

These lemmas give a directly checkable sufficient schedule for arbitrary signs: each atom is added once; an exception can be retained permanently on an atom step if its support is now entirely processed. Before each step check the atom guard at b and the reset guards at b'; after the last check the missing-exception guards. No retained exception can obstruct a later atom, since its support is complete. There are at most |A|+sum_a |J_a|+|Y| projected edges, with polynomial-length lifting at bounded residual height as in the earlier antichain theorem.

## 3. Capacity-free zero-balance closure

**Theorem A.** The following finite closure test is sufficient for literal winning, without any positive lower bound on M_x or K_x. Begin with S empty; repeatedly choose a not in S for which some subset Q of

    C(a,S)={y in Y:H_y minus S={a}}

has total weight exactly -w_a, and add a to S. If S=A is reached, there is a literal winner adding every retained atom exactly once, with balance zero after each atom-and-reset step. The test is independent of the choices of eligible atom and of the particular matching subset Q. It runs in polynomial time in the size of the explicit lattice.

Indeed process atoms in the resulting order, keeping the chosen Q. At b=0 every atom guard holds, and after the resets b'=0, so every reset guard holds. All chosen exceptions have no unprocessed endpoints after the step. At the end the missing exceptions satisfy the final-fill lemma at b=0.

For choice independence, if a remains unprocessed, any credit available to it stays available as other atoms are processed; it cannot have been retained by an earlier atom, since retention required its entire support to be complete. Its available collection only grows. Thus an eligible atom can be moved earlier in any successful closure order, preserving later eligibility. Equivalently the inflationary closure operator is monotone and has a unique least fixed point, independent of eligible choices. Failure rules out this particular zero-balanced, permanently completed-credit schedule, not general reachability.

The subset-sum test is exact signed integer dynamic programming (retain one witness for each attainable sum). Since 0<=alpha_y<=K<=|E|(m-1) and 0<=beta_y<=C, the sum of absolute exceptional weights is O(|F|^3). Hence all attainable sums lie in a polynomial-length integer interval; at most |A|^2 eligibility checks suffice. This is polynomial in the explicitly given lattice, not a binary-weight abstract subset-sum complexity claim. If all atom and exceptional weights belong to {-1,0,1}, an atom of weight zero is automatically eligible, and any nonzero atom is eligible exactly when some available exception has the opposite sign. Thus the closure becomes signed hypergraph propagation; on size-two supports it is directed reachability from the zero atoms (allow singleton support as an already satisfied prerequisite). Larger nonunit positive or negative exceptions also admit exact cancellation by the subset-sum test.

**Theorem B (private support).** If every y in Y has |H_y|=1, F wins, even without the zero-balance closure condition. In fact no exceptional singleton moves are necessary in the quotient. The atom upsets in R partition R, and their full weights are h_a. For distinct atoms a,p their join has no exceptional row above it, hence has h=0 if proper. The pairwise calculation of Section 1 with h_p=alpha_p-beta_p in place of w_y gives h_p in G_a; for join U use disjoint buffer sets. Also T-h_a=K_a-M_a is in G_a. Apply the absolute-zero ordering argument to the disjoint atom blocks, starting at zero. Each atom addition is legal and fills its entire block; the exact quotient completes. This also covers arbitrary nonunit private exceptional weights of both signs.

## 4. Two-sided weighted deficit certificate

The preceding [one-sign weighted theorem](weighted-exception-deficit-agent3.md) uses arbitrary same-sign exception weights. The following separate sufficient theorem treats arbitrary mixed signs.

Fix an ordering of the negative atoms and another of the positive atoms. For each negative atom a_i with cost c_i=-w_a>0, assign to it all positive exceptions whose last negative support endpoint in the negative order is a_i. Positive exceptions with no negative endpoint are not assigned. Let r_i be the sum of assigned positive weights and delta_i=max(0,c_i-r_i). Define D_-=sum delta_i. For the positive order analogously use costs c_i=w_a, assign negative exceptions to their last positive endpoint, and take r_i as the sum of their absolute weights, with deficits delta_i and D_+.

Choose theta in {0,1}; theta=0 breaks an exactly-zero interleaving balance in favor of a positive atom, theta=1 in favor of a negative atom. For each sign use its own order and deficits, and define

    L_- = max(D_-, max_i(c_i-1+theta+sum_{j>i}delta_j)),
    L_+ = max(D_+, max_i(c_i-theta+sum_{j>i}delta_j)).

An empty inner maximum is omitted. **Theorem C:** if M_x>=L_- and K_x>=L_+ for every x in A union Y, F wins with each atom added once. This is a sufficient certificate, not a necessary bound, and need not dominate the sharper one-sign theorem on its own domain.

Proof. First process zero atoms, resetting all their exceptions, at balance zero. While both signs remain, take the next positive atom at W<0 or (W=0 and theta=0), and the next negative atom otherwise. Reset all incident exceptions. Between sign crossings, the balance moves toward zero. A negative crossing from the positive side is at worst -(c_i-1+theta); a positive crossing is at most c_i-theta, by integral weights and the tie choice. Thus the uniform capacities justify the atom guard and the poststep reset guards from Section 2 throughout this interleaving.

When the remaining tail is negative, process the fixed negative suffix. At a_i add its atom and greedily retain assigned positive exceptions until the postreset balance is nonnegative or all assigned credit is used. Reset all others (including any negative exceptions). Since every nonnegative atom is already processed and this is the last negative endpoint of each retained exception, it has complete support and cannot block another atom. In particular none of the assigned credits was already retained. If the balance remains negative, it is at least the previous balance minus delta_i. If the tail started negative, its start is bounded below by the last negative crossing -(c_k-1+theta); only later deficits can accumulate. If the tail started nonnegative, the total possible negative deterioration is at most D_-. This proves the lower bound -L_- throughout the tail.

A nonnegative tail balance either does not exceed the initial nonnegative bound L_+ (or a previous positive bound), or is less than the last retained positive exception weight at an upward crossing. For the latter bound, the retained row has complete support and therefore is not incident to any future atom. By the pairwise lemma its weight lies in every future atom guard and every distinct future reset or missing exception guard. Thus a possibly large positive credit overshoot requires no uniform upper capacity beyond the original L_+ interleaving bound. The lower bound -L_- and these upper bounds ensure both the next atom guard and all poststep reset guards; the reset lemma realizes the chosen resets even when they have mixed signs.

For a positive tail, reflect W and all weights, swapping alpha with beta, K with C, and M with K_x. The tie becomes 1-theta. The same proof gives the upper bound L_+, with a possible negative overshoot bounded by a completed negative credit, which fits the guards of all remaining atoms and distinct missing exceptions by the reflected pairwise lemma. This is a numerical reflection, not an assertion about permission in the order-dual lattice. In either tail, the final balance belongs to all missing-exception guards, so the final-fill lemma concludes. No BFS or monotone-connectivity conjecture was used.

The actual greedy schedule can be checked against the sharper local endpoint conditions of Section 2 before producing literal moves; it can succeed even when a uniform bound fails. One may choose orders and either tie convention, or try the zero-balance closure first. A failed certificate is not a losing example.

## 5. Connected pure three-complex family with both signs

For every integer t>=1 the following connected pure 3-dimensional simplicial complex X_t has chi=1 and a zero-balance winner, with exceptional weights of both signs and a negative exception of magnitude t.

Use the triangular bipyramid boundary with equator 0,1,2 and apices 3,4; its triangles are {i,j,u} for equator edges ij and u=3,4. Suspend it with two vertices 5,6. The 12 tetrahedra {i,j,u,s}, s=5,6, triangulate a 3-sphere, of Euler characteristic zero. The equator triangle is absent, but its three edges are present. Attach tetrahedron {0,1,2,7}, with 7 new, along the equatorial three-edge circle. Inclusion-exclusion increases chi by one. Then attach t further tetrahedra {0,1,p_j,q_j} with fresh disjoint pairs, each along precisely edge 01; chi is unchanged. The complex is connected and pure.

The core consists of the vertices and edges; the upper face weight is 1-chi(link). Each equator vertex link originally is a 2-sphere, then gains one triangle along two isolated vertices, giving chi=1; each further attachment at 0 or 1 adds a triangle meeting at one vertex, so still chi=1. The four other original vertices have unchanged spherical links and weight -1. All fresh vertices have triangle links and weight zero. Each original edge link is a circle. The equator edges gain a disjoint link edge; at 01 the t further attachments contribute t more disjoint link edges. Consequently w_01=-t, the other two equator edges have weight zero, every other old edge has weight +1, and every new edge has weight zero. All nonzero nonminimal rows are an edge antichain. Process all zero vertices first; each of the four negative vertices has an old non-equator edge to a zero equator vertex, of weight +1. Retain one such available edge to offset each -1 atom. Theorem A applies without a buffer-capacity requirement. This genuinely lies outside the earlier same-sign exceptional hypotheses and the zero-atom theorem, for every t.

## 6. Reproduction and scope

[Exact constructor/checker](../sims/nci_mixed_exception_agent3.py), using the unchanged literal lifting engine [nci_weighted_exception_agent3.py](../sims/nci_weighted_exception_agent3.py), dependency blob 069bc51d10a33c0e4e2a946378db77a009324cc9. The new code checks the endpoint conditions, both join bounds and actual subset-sum certificates, uses the new absolute-zero reset order, and executes the original allowed-row upset toggles. The existing engine recomputes both Mobius systems, checks every literal guard online and independently replays the final word. No reachability BFS is used. Run both files together with Python 3.

Local output, seed 351305:

    random mixed,nonzero-atom,zero-plan,certified,local-reject,local-pass,extra-pass [29, 28, 10, 58, 0, 58, 0] moves 30960 maxword 763
    structured 0 (1407, (3, 5, 2, 2), 23509)
    structured 1 (1225, (5, 5, 4, 4), 17891)
    structured 2 (1407, (3, 3, 3, 3), 23407)
    structured 3 (1225, (4, 4, 4, 4), 17531)
    connected 1 (85, 10, 17, 1247)
    connected 2 (97, 12, 17, 1357)
    connected 5 (133, 18, 17, 1689)
    connected 12 (217, 32, 17, 2447)
    PASS

The random diagnostic filters 600 generated complexes for genuine mixed exceptional signs, tests both tie conventions with shuffled sign orders and additionally tests zero closure when available. It gives 68 completed random literal replays (58 two-sided and 10 zero-balanced). Structured tests neutralize the unwanted core rows in a 4-sphere boundary, assign three mixed-sign weight triangles on supports 012,234,045 and nonunit mixed-sign atom costs, then adjust Euler characteristic. Tuples are (lattice order,(D_-,L_-,D_+,L_+),literal length). The connected tuples are (order,atom count,exception count,literal length); no extra capacity-adjusting cycles are added in those examples. The initial local structured harness attempted antichain compression before neutralizing the base; corrected to construct only its two-layer quotient first, and the complete test then passed. The finite checks support but do not replace the analytic theorems. Theorem B follows directly from the pairwise block argument and is not included as a separate empirical census.

Remaining: arbitrary incomparable weights when both the closure and deficit certificates fail, comparable exceptions, arbitrary dimension-three complexes and the full single-zero and exact-minimum problems. No claim of independent verification or of a new complete original solution.
