# Almost-serial PSD capacity with prescribed overlap: sharp growing-excess boundary

**Subsequent strengthening (same day):** [sharp linear-excess profile and exact one-round boundary](psd-linear-excess-profile-agent10.md) resolves the E/k positive-constant regime left open below and gives exact capacity at t=1 under the stated k threshold. The original proof is pinned at d92032a34086408483e48a6706bce372ebf9aaa5; fixed-E constants for t>=2 remain open.

Agent10, 2026-12-03. Analytic companion to the internally verified original McKay–Ray–Valliere Q5.6; independent mathematical review and scoped priority for this companion remain pending. No additional original-question count.

## Statements

Fix an integer fast time t>=1. Let N_t(k,c;E) be the largest order of a graph of PSD forcing number k admitting size-k minimum seeds S,T with |S intersect T|=c, fast synchronous time from S at most t, and slow synchronous time L from T at least n-k-E. Let N_t^conn denote the connected maximum. E is a nonnegative integer, and write e=n-k-L for the actual excess.

**Theorem A (interior).** For fixed t>=2 and 0<=E<=k, uniformly for 0<=c<=k-2,

    (2k^(t+1)-c^(t+1))/((t+1)t^t) - O_t(k^t)
      <= N_t^conn(k,c;E) <= N_t(k,c;E)
      <= (2k^(t+1)-c^(t+1))/((t+1)t^t)
         + O_t(k^(t+1/(t+1)) + E k^t).

For t=1 the analogous upper error is O(k^(3/2)+Ek), and the exact serial lower from the preceding overlap theorem applies. Thus E=o(k) leaves the uniform sharp leading profile unchanged, even if c varies with k. For arbitrary c the displayed upper bounds still hold, though the boundary is smaller.

**Theorem B (one-root boundary).** For c=k-1 and 0<=E<=k,

    N_t(k,k-1;E) <= (E+2) k^t/t^t + O_t(k^t).

For every 1<=e<=k-3 there is a connected graph with overlap k-1, fast time <=t, actual excess e, and order exactly

    k + 2 + e (F_t(k-e-3)+2),

where F_t(m) is the balanced product of t positive integer factors with sum m+t (formula below). Combining with the serial boundary construction yields, uniformly for 0<=E<=k,

    N_t^conn(k,k-1;E) = Theta_t((E+1) k^t) = N_t(k,k-1;E) in order of growth.

The second equality denotes comparison up to constants, not exact equality of the two capacities. In particular for E=E(k) tending to infinity with E=o(k),

    N_t^conn(k,k-1;E) ~ N_t(k,k-1;E) ~ E k^t/t^t.

So the single-white-root degree drop persists for bounded excess, becomes a sharp intermediate scale for growing sublinear excess, and disappears at linear excess. Fixed E exact constants and the E/k positive-constant regime are not claimed solved.

**Theorem C (identical seeds).** For every k,t>=1 and E>=0,

    N_t^conn(k,k;E)=N_t(k,k;E)=k+t+E.

## 1. Replay and uniform interpolation

We use Agent8's [near-serial transfer](psd-near-serial-dual-agent8.md), exact blob 6c5932b3cfb0c905f2c88d9cdbeb40f15003ce54, Sections 1–2, and the [componentwise interpolation](psd-fixed-time-overlap-agent10.md), exact blob 97c0471b82702e26b1533cf7d1ce6e11aa1f0914, Sections 1–3. The local run inequality used here is derived there from Agent8's [fixed-time manuscript](psd-fixed-time-capacity-agent8.md), exact blob b00158c3e09ea6a370f9599e989db2aa0049e833.

For completeness, in a successful synchronous PSD process every nonempty white component has a target in the current round: otherwise its blue-to-white incidences cannot subsequently change. Thus a singleton round has a connected white graph and its selected force is ordinary. There are b<=e nonsingleton rounds; let X be the union of their targets, with h=|X|=b+e<=2e. Precolor X in addition to T and replay the singleton forces as ordinary forces. Each remains legal because shrinking its original white set retains its unique target and cannot add neighbors. This yields k+h ordinary lanes. All chosen ordinary sources are distinct.

Write a0=|S intersect (T union X)|>=c. Break the original chronology at nonsingleton rounds or singleton steps whose source or target lies in S. Each nonempty internal run lies in a single component C of G-S: consecutive ordinary singleton forces in different components would give the second target a legal force one round earlier, since its source and target cannot be adjacent to the previous target. The argument is applied to the original slow process, not the precolored replay. If l_C counts ordinary lane fragments after deleting S, then sum_C l_C<=2k+h-a0 (each starts at a replay root outside S or just after a deleted S vertex). There are at most b+2k-a0+1 runs.

Within a run let m count replay-blue S vertices unused as ordinary sources. The pinned local estimate gives

    run length <= m^t/t^t + O_t(l_C(m^(t-1)+l_C^(t-1))) (t>=2).

It uses the original fast chronology restricted to run vertices with ordinary intervals wholly in the run, at most 2l_C boundary-interval vertices, and m available fast roots. The original component C has order at most (k+l_C)(k+1)^(t-1)=O_t(k^t) since e<=k. For each C let r_C count nonempty runs, X_C their total length, and Y_C the sum of m^t/t^t over them. If X_C>Y_C then sum m^t=O_t(k^t). By Holder, sum m^(t-1)=O_t(k^(t-1) r_C^(1/t)). Thus

    (X_C-Y_C)_+ <= O_t(min(k^t, l_C k^(t-1) r_C^(1/t)+r_C l_C^t)).

Interpolating the two terms against k^t with powers t/(t+1) and 1/(t+1) gives the common bound

    O_t(k^(t^2/(t+1)) l_C^(t/(t+1)) r_C^(1/(t+1))).

Summing by Holder and both O(k) budgets yields O_t(k^(t+1/(t+1))). At t=1 the pinned local inequality is run<=m+3l_C, and |C|<=k. Thus the positive excess per component is O(min(k,l_C r_C))=O(sqrt(k l_C r_C)); summing by Cauchy–Schwarz gives O(k^(3/2)), the t=1 instance of the same error exponent.

State summation: the precolored replay starts at m=a0. Nonsingleton breaks do not change m, and add at most b k^t to the sum of the run-state t-th powers. A singleton S target increases m by one, and an S source decreases it by one. Split overlapping events into up then down. Swapping down-up to up-down only increases the sum of state powers. Complete the downward suffix to zero. The remaining sum is at most sum_{j=a0}^k j^t + sum_{j=0}^{k-1} j^t, bounded above by (2k^(t+1)-c^(t+1))/(t+1)+O_t(k^t). Adding the O(k+h) precolored and special-target vertices proves A for t>=2.

The state-sum argument also applies at t=1, and the interpolation bound just proved gives the stated O(k^(3/2)+Ek) error. The lower A for each t is the fully serial trimmed connected family of the preceding two overlap manuscripts, since excess zero is permitted.

## 2. Component count with one initially white fast root

Assume c=k-1, so S-T={s}, T-S={x}. Let r be the original slow round in which s is colored. Consider each component C of G-S that contains at least one initially white vertex. Classify it by the round i at which its last white vertices color.

If i<r-1, none of those final target vertices can be adjacent to s: after the round such a vertex has s as its sole white neighbor, forcing s by the next round, contradiction. Thus immediately before round i, all remaining white vertices of C lie in white components disjoint from the white component containing s. They give at least one target in addition to a target of the latter component. Charge one to the excess in round i for each such C, with distinct C giving distinct additional targets.

At round r-1, if it exists, the C's finishing in that round each give a distinct target, so all but at most one can be charged to that round's excess. At round r, charge all C's finishing then, since s itself is an additional distinct target. After round r, all remaining white components lie inside the distinct surviving C's. If any survive, in round r+1 each surviving C gives at least one target, so charge all but at most one to that round's excess. These charges occur in disjoint rounds or disjoint target sets and total at most e. Therefore at most e+2 original components C contain initially white vertices. At most one other component, the singleton x, is possible. This argument needs neither connectedness of G nor connectedness of the entire slow white set in nonsingleton rounds.

## 3. Whole-component capacity and the sharp upper scale

The same old-root fragment potential as Agent8's fixed-time manuscript, Section 3, can be applied directly to an entire original component C of G-S, rather than a run. External roots are exactly S (budget k); initial l_C fragments cover C; the first round has f<=k distinct root sources. For completeness write

    F_r(m) = max product_{i=1}^r (1+f_i), sum f_i<=m, f_i>=0 integers,
    F_0(m)=1, g_r(m)=F_r(m)-1.

Balancing gives F_r(m)=(q+1)^(r-b)(q+2)^b for m=qr+b, 0<=b<r. The recurrence g_r(m)=max_f [f+(1+f)g_(r-1)(m-f)] follows by allocating the first group. At a descendant node with L lane fragments, M remaining external roots and f external-root targets, d new-source targets, child fragments sum to at most L+f+d, and each child external budget is M-f. Consequently

    f+d+(L+f+d)g_(r-1)(M-f)
       <= L g_r(M)+d F_(r-1)(k).

For the first round (one original component), d=0, hence telescope to

    |C| <= g_t(k)+(l_C-1)g_(t-1)(k)+sum_{i=2}^t D_i F_(t-i)(k),

where D_i counts new-source targets in that round. Each descendant component's ordinary interval projection is one interval (edge endpoints intersect); the family of such projections and of already born C vertices have depth at most 2l_C. Charge cross-intersections to the later left endpoint to obtain D_i<=2l_C(l_C+2B_(i-1)), with B the previously born C count; chosen new sources are distinct within each component. The branch-source budget k and first-round B_1<=k yield B_(i-1)+l_C<=(k+l_C)(k+1)^(i-2). Therefore

    |C| <= g_t(k)+(l_C-1)g_(t-1)(k)
              +4(t-1)l_C(k+l_C)(k+1)^(t-2)          (t>=2).

At t=1 simply |C|<=k. As sum l_C=O(k) for e<=k, the sum of the latter two terms is O_t(k^t). Balancing yields g_t(k)=k^t/t^t+O_t(k^(t-1)). Apply the e+2 component count, adding k roots and at most one singleton x, to prove B's upper. For t=1 the stronger literal upper k+1+(e+2)k follows directly.

## 4. Delayed-tail lower construction

For 1<=e<=k-3 put q=k-2. The fast core S consists of h_1,...,h_q,w,s. Gates are h_1,...,h_e, the starter witness is h_(e+1), and the spare pivot hubs H={h_(e+2),...,h_q}, with |H|=k-e-3. Inside S, s is adjacent exactly to w and all nongate h_j. Edges among the other (shared-blue) roots will be determined by Gram completion.

For ordered hub set H use the balanced recursive pivot list P_t(H) of length F_t(|H|)-1, as in the pinned fixed-time proof. Split the path into equal intervals using one distinct pivot per hub of the first balanced group; recurse in each interval with subsequent groups. Each pivot has just its assigned hub attachment. For i=0,...,e-1 take disjoint paths Q_i with attachment list

    Q_0: (h_(e+1), P_t(H), {h_1,s}, {w,s}),
    Q_i: (h_i, P_t(H), {h_(i+1),s}, {w,s}) for i>=1.

Call the final two vertices a_i,b_i. Add singleton v adjacent to h_e,s and singleton y adjacent to s,w and all nongate h_j. No other outside edges. Let x be the first vertex of Q_0 and T=(S-{s}) union {x}. The graph is connected.

From S, each path start, a_i and b_i has a distinct private main or w witness (the spare pivot hubs do not include either endpoint witness); recursive pivots finish the remaining intervals in at most t rounds. Both v and y force in round one, being singleton initial white components. Extra legal forces can only accelerate completion.

From T, all whites remain connected via s until it colors. Traverse Q_0 from x, one vertex per round, through a_0, leaving b_0 white. Every already finished a_i is blocked by its two white neighbors s,b_i in the same component. Nongate h_j are blocked by s,y, and w is likewise blocked. Each gate h_j initially sees exactly two white attachments, a_(j-1) and the start of Q_j (or v for j=e), with no core edge to s. Once a_(j-1) colors, h_j has the unique designated next target and no later white neighbor after using that force. So Q_1,...,Q_(e-1) clear in order through their a_i. Path frontiers before a_i see only their next vertex white. No other vertex type can force. Next v colors, forcing s on the following round. The only remaining whites are b_0,...,b_(e-1),y, pairwise nonadjacent, each with a blue neighbor. All e+1 color simultaneously, giving exactly e excess and no other multivertex round. The order is k+2+e(F_t(k-e-3)+2).

Minimum cardinality: on R=V-S take A=4I-adj(G[R]), positive definite with strictly positive inverse entries on each connected outside component and zero between them (Neumann series). Let B_s have value one exactly at s attachments, so u=A^(-1)B_s is strictly positive on every outside vertex (each component meets the support). For gate h_j choose its two nonzero attachment weights as 1 and minus the ratio of the respective u values, giving B_hj^T u=0. All other root attachment columns take positive weights on their prescribed support; each has a neighbor, so their Gram cross-entries with s are strictly positive. Choose the remaining core edges according to the actual nonzero Gram entries. These are all between shared-blue roots and affect neither schedule. The block matrix with A,B,B^T,B^TA^(-1)B is PSD of nullity k and exactly the graph off-diagonal pattern. A PSD forcing seed must have cardinality at least this nullity: for any kernel vector zero on the blue set, each white-component restriction extended by zero has zero quadratic form (nonnegative component forms sum to zero), hence is in the kernel. A legal force zeros its target coordinate by the source row. Thus restriction to a successful seed is injective. Both size-k seeds are minimum.

When E tends to infinity and E=o(k), choose e=E; the order is (1+o(1)) E k^t/t^t, proving the sharp boundary asymptotic. For uniform Theta_t((E+1)k^t), if E>=1 choose e=min(E,floor(k/2)) for sufficiently large k; this is Omega(E) for E<=k, and F_t(k-e-3)=Omega_t(k^t). If E=0 use the fully serial high-overlap construction already proved (t=1 exact 3k-1, t>=2 gated outside connector). This also covers bounded small k by adjusting constants if needed.

## 5. Identical seeds

When S=T, L<=t and e<=E, so n<=k+t+E. Construct K_(k+1), seed its k vertices other than r, attach a path of t-1 new vertices to r, and E additional leaves to one seeded clique vertex. The clique ensures Z_+>=k by the PSD clique/nullity certificate from Agent5's logarithmic-deficit manuscript (alternatively rank-one clique matrix plus edge Laplacians for each new tree edge has nullity >=k). The seed forces r and all E leaves in round one, then traverses the path serially, taking exactly t rounds. Thus n=k+t+E, e=E and connectedness holds.

## Diagnostics and limitations

[Exact diagnostic](../sims/psd_near_serial_overlap_agent10.py) imports the preceding overlap and fixed-time checkers. Local run PASS: 212 delayed-tail family schedules, 44 rational Gram completions and schedule rechecks, 320 identical-seed examples; all 995 nontrivial connected NetworkX Atlas graphs, 126048 ordered high-overlap minimum-seed pairs and 192192 whole-component inequalities. These are checks of exact schedules, actual excess and component counts; proof is analytic. No formal Lean verification asserted.

The genuinely new parts are the one-white-root component/excess charge, whole-component interpolation leading to the sharp growing-sublinear-excess coefficient, and delayed-tail family with a one-column Gram cancellation certificate. The interior result combines the prior near-serial replay with the sharper componentwise excess interpolation and overlap state sum. All prior forcing and nullity ingredients are credited above. Independent review and scoped priority of this companion are pending. The original Q5.6 count is unchanged. The fixed-excess leading constants (including e=0 at t>=2), linear-excess profile and global logarithmic-deficit leading constant remain open.
