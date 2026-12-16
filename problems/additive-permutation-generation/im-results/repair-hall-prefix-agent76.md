# Hall-prefix debt bound and the conditional repair threshold 23/5

Agent 76, 2026-12-13. New author-level partial theorem, conditional on P0. Not a complete solution of Paseman Q1 and not an independent review of its own proof.

## Statement and dependency

Use exactly the literal three-part matching model, bounded product gauges, activity z, deficiency m, minimum repair distance h, and truncation M of [A90](repair-slots-agent90.md) and [the nine-halves theorem](repair-nine-halves-agent90.md), frozen blobs 8997e5d5b54198bd793ad4584fa75d503f304029 and c7790c459c6de72a3ffbff978c93a856a94e7e7a. P0 is A73's [prescribed balanced deletion count](fractional-reset-count-agent73.md), exact blob fd9b772a895cf0b6c5666c08e432fc615ccb8298. In particular P0 is a hypothesis, not a result of this note.

For each fixed 0 < lambda < 23/5 and L > 0, there is beta > 0 such that uniformly for M <= n^beta and 0 <= z <= L(log n)^3/n^3, the truncated matching law satisfies

    Pr(0 < m <= M, h <= lambda m) = o(1).

The connected Hall-surplus-two augmentation assertion holds with the same threshold. The absolute activity-weighted mass relative to W0 is o(1) for the corresponding minimum-distance perfect H having h+k0 <= lambda m, or for which each exchange component satisfies h_i <= lambda a_i, where k0 counts linear Berge-triangle-free components (including isolates). These are the same conclusions as A90, strengthened beyond A60's 59/13. No unconditional multiplicative asymptotic follows.

## 1. Literal slots, rank and Hall

An old matching edge is one variable with three tagged coordinate slots, whose integer values sum to zero. A check row uses one slot of each color; each slot occurs at most once in the entire check system. Knowing one tagged coordinate pins the old variable in a fixed matching H. Knowing a proper nonempty subset sum of its slots also pins it (one slot directly, two via the zero sum). Distinct check and old edges sharing two coordinates would be equal, so each actual exchange check meets three distinct old variables.

For any residual system obtained by subtracting known slots and deleting empty rows, its real rank on the two free coordinates per unknown old variable is the number of nonempty rows minus the number of full incidence components. Indeed a row dependence has equal coefficients on the three slots of each variable, with missing slot coefficient zero; coefficients are constant along each row-variable incidence component and must vanish unless it is full. This argument also applies to active rows made by summing checks and cancelling complete variables: slots remain disjoint, and the linear forms are sums of the remaining slots.

Minimum-distance repair has Hall surplus two: every nonempty set S of exchange checks has at least |S|+2 old neighbors. If it has at most |S| neighbors, ordinary matching cardinality forces equality and replacing neighbors by S improves overlap with J. If there are |S|+1 neighbors, after replacing them the leftover labels consist of one of each tag, summing to zero because old and new checks all have zero sum. Adding this literal edge produces a perfect matching with strictly better overlap. Both contradict minimal repair distance. In the abstract connected augmentation theorem assume this Hall property directly. Gain a = l-h where l old variables and h check rows. Isolated old variables are included.

We use the exact good-host rank-hitting lemma of the predecessor. Here is its derivation for clarity. Under P0, for prescribed disjoint s old literal edges (and s small enough), the uniform truncated host law has containment probability at most

    n^(-s) exp(O(s+sqrt(n)(log n)^(5/2)+M log(log n+2)+log(M+1))).

For each m <= M sum over at most n^(3m) possible holes, necessarily balanced zero-sum. P0's upper count on holes and prescribed edges versus lower perfect count gives n^(-s-m) times the exponential error. Bounded product gauges cost at most (K n)^m relative to the perfect weight; hence the sum of activity factors (K' n^3 z)^m gives the displayed bound. The same holds for perfect hosts. P0's upper and lower bounds are on the same entropy constant E0; no uniform multiplicative equivalent is assumed.

For every fixed Q, every bounded slot system on q<=Q unknown old variables with rank >=q has at most O_Q(n^q) candidate assignments before imposing membership in H. If j=ceil(n^(.5+delta/2)) pairwise variable-disjoint candidate tuples occur in H, count their union using the containment bound and the j! ordering divisor. Since Q fixed and M <= n^beta, beta<.5, the failure probability is exp(-Omega(j log n)); a polynomial union bound covers all bounded systems, slot patterns and integer RHS of size O_Q(n). Maximal disjoint candidate tuples hit every candidate. Thus uniformly on good H there are at most n^alpha choices for a position and matching edge of H hitting any actual embedding, alpha=.5+delta, for all large n. This pins one variable. If the hit lies in a connected pair graph, singleton propagation pins that whole component. This is the only probabilistic rank input.

## 2. New invariant: no debt into gain two

In the backward bookkeeping, an active equation is represented by a nonempty collection S_j of original three-slot checks, after cancelling a collection C_j of complete old variables. The S_j are disjoint from one another and from the checks already completed in the remaining prefix. Their remaining slots all lie in that prefix. No earlier pinned parts are permanently discarded in this bookkeeping: such parts are subtracted locally in the subsequent forward use of an equation. Each row has three slots and each cancelled variable removes exactly three. Consequently the remaining support is of size 3 r_j, where r_j=|S_j|-|C_j| is a positive integer.

Let the remaining prefix have q old variables and b completed rows. The union of these b rows and the S_j touches at most q+sum_j |C_j| old variables. When this union is nonempty, Hall surplus two gives

    b + sum_j |S_j| + 2 <= q + sum_j |C_j|,
    sum_j r_j <= q-b-2.

In particular the number K of active equations is at most q-b-2, and their total remaining slots at most 3(q-b-2). If no equations are present there is no debt regardless of prefix size. The origin and export operation preserves this representation: sum completed rows with received active equations and cancel exactly the full block variables; the residual is nonempty by Hall, and the source collections remain disjoint. The argument works also in a compressed core because compressed checks have three slots and preserve Hall.

Thus every gain-two starting prefix has **zero incoming active equations**, not just at most five. A triangle starting prefix with gain 3-d has at most 1-d incoming equations. A root seed cannot receive any active equation. This stronger invariant removes the expensive high-charge overlap, twin and Pasch prefix inequalities of A90 and A60. The literal arbitrary finite incidence version (not just numerical slot arithmetic) is kernel-checked in PrefixIncidence76.

## 3. Forward blocks and stronger zero rule

Compress any twin pair (variables sharing all three checks), replacing the three checks by one on the three outsider slots. These outsiders are distinct by Hall on the three rows; the outsider slots have distinct colors. The new equation follows by summing the three rows, and Hall holds by expanding any test containing the replacement check. The gain is unchanged. Reversing a compression after the outsiders are pinned is a connected rank-two system on the twins, so costs one rank hit. The final compressed core has no twins.

Start with a seed and exhaust singleton rows; thereafter take a seed in a row having two unknown variables, exhausting singletons again. In a connected core, whenever unassigned variables remain, some row meets known and unknown variables and has two unknowns (one would have been exhausted). For each nonroot block let f>=1 be forced variables, q=f+1, b=f+d completed checks (d>=0), t triple rows, p=f+d-t>=1 pair rows. Each forcing uses a distinct row. The spare-slot count s satisfies

    s=f+3-2d-t.

If f=1 then d<=1 by absence of twins; if f=2 then t<=1 by Hall on the triple rows. The pair graph has C<=t+1 components, since each component after the seed component must first be entered via a triple with two already known variables. Its total cycle rank p-q+C is <=d. In particular if t>0 and the pair graph is connected, or if the seed component has a cycle, then d>=1.

For a proper seed pair tree, let u>=2 be its size, v>=1 the other variables, p_o the outside pairs, ss and so the spare slots of the seed tree and its complement. Then

    u+v=f+1, t+u+p_o=f+d+1,
    ss+so=s, ss<=u, so+2p_o+1<=3v,
    v=1 => p_o=0, v=2 => p_o<=2.

The first triple forcing an outside variable uses two seed slots and at least one outside slot. These inequalities imply so+u+2d<=f+2t. All are literal incidence counts.

In backward processing receive r disjoint active rows using P of the spare slots; each received row touches the current block. If P<s, charge k=r and terminate them. If P=s, combine with completed rows, cancel the full variables and export one active equation, charging k=r-1. Thus k=0 or k+1<=s. Let U<=so count used outside slots. If no received row is a singleton solely on the seed component, 2r<=P+U. For k>0 and s+so<=2k+1, the full case is impossible (2r=2k+2>s+so); in the nonfull case equality is forced, P=s-1 and U=so. Summing all completed and received rows locally, after subtracting known parts, gives the one missing seed slot by the old zero sums. The seed component is therefore pinned for free. A seed singleton also pins it free. The same argument applies when the seed component is the entire pair graph (so=0). Independently if s=ss=1 the sum of completed rows pins the missing seed slot. This replaces the old condition s+so<=2k by the stronger <=2k+1.

## 4. General local budgets

Take B=5/18+eps, A=1-B, alpha=1/2+delta, kappa=alpha+2-8B, with 0<delta<=eps<=1/1000. Set L(f,d)=A(1-d)+B(f+d). At eps=delta=0 in units of 1/18, B=kappa=5, A=13, alpha=9 and L=13+5f-8d. The required local inequality is c+k*kappa<=L. If s=0 and this fails, one exported equation with debt kappa is allowed, so require c<=L+kappa.

Use the following costs (before perturbation, 0,9,18). If t=0 the pair graph is connected. Use zero for s=1 or k>0 and s<=2k+1; otherwise half if d>0 or k>0; otherwise ordinary. For d>0, the pair graph has >=q rows and hence rank >=q unless full with only q rows; fullness and q>=2 imply 3q=2p, and if full then p-1>=q (twin-free excludes q=2,p=3). For k>0 with d=0 use the pair tree plus a nonempty received row supported on a proper subset of spare slots, which is connected and nonfull, rank >=q. Such a row exists: in the nonfull case every row is proper; in the full case r>=2. If t>0 and the seed component has a cycle or the pair graph is connected, use half: a simple pair cycle (including a two-edge parallel cycle) has rank equal to its number of vertices, and a connected pair graph plus at least one triple has rank >=q by the slot rank formula. A hit forces the seed.

For a proper seed tree use zero by Section 3, otherwise half if k>so, f=3,d>=2, or either of A60's two rules

    t=1 and s<=k+2,    or    t=2 and s=k+1.

The k>so rule yields some received row wholly supported on the seed tree, because r>=k>so; together with the pair tree it has full rank on the u variables (the first outside triple consumes seed slots missing in that subsystem). The f=3,d>=2 proper tree case is impossible: p>=3, t<=2, u=2 and two outside parallel pairs are required, with t=2,s=0. Both triples must use both seed variables, producing twins with the seed pair. For u=3 there are no outside pairs, which cannot supply p>=3.

Here are proofs of A60's two additional half-cost rules. If t=1 there are exactly two pair components and ss=u. At k=s-1 the singleton/missing-slot argument pins the seed. For k=s-2>0 there are at least s-3 singleton rows locally (j>=2r-P>=2k+1-s). If no seed singleton then u<=3. For u=3 all outside slots are singleton rows, the nonfull case is forced, and summation determines the sole missing seed slot. For u=2 an outside singleton pins the outside component; the first triple becomes a second pair on the seed component, enabling a rank hit. If no singleton then s=3,k=1, and the nonfull received two-slot row is either seed-only or uses the sole outside slot and one seed slot, in which latter case summation gives the missing seed slot. If k=0,s<=2, necessarily u=2,s=2,so=0. Summing outside pairs yields the unique coordinate on the outside slot of the triple, fixing that component and leaving an extra seed pair. For t=2,s=k+1 and ss>0, the singleton/missing-slot argument applies (also k=0,s=1). If ss=0, all u+2 seed slots beyond pair-tree rows are used by the two triples; the first uses two seed slots and the second at most three. Thus u<=3. For u=2 both triples contain the seed pair, contradicting no twins. For u=3 the second triple is entirely in the seed component, so the pair tree plus that triple has rank u (2u+1<3u). One hit suffices.

Use ordinary cost in the remaining proper-tree cases. For k>0 then k<=so and so+u+2d<=f+2t, k+2d+t<=f+2. With u>=2 these imply k+2d<=f. Equality would imply t<=2 and s=k+3-t, hence one of the half rules; so k+2d<=f-1, which suffices for 18+5k+8d<=13+5f. For k=0 we have 6d<=3f+4. The f=2 case forces d=0; f=3,d>=2 is already covered. The exceptional possible ordinary cases at f=4,d=2, f=5,d=3, f=7,d=4 either fall under a half rule or have s=0, where the allowance 5 suffices. All these inequalities, including zero and half branches, are checked for every natural size by RepairHallDebt76. In particular in the half proper-tree case the apparent d=0,t=1,k+1=s exception is zero by ss=u>=2 and the stronger zero rule. Connected/cyclic t>0 uses d>=1.

Perturbation: L increases by eps(f-1+2d), kappa decreases by 8eps-delta, and a half hit increases by delta. Every nonsaturated inequality remains valid (if f=1,d=0,k=0 its cost is ordinary). With the saturated allowance L+kappa, the change is eps(f+2d-9)+delta. The sole saturated half equality is f=d=3,t=0 and its delta change matches the half-cost change exactly. A saturated ordinary equality would require f=8,d=5,t=1, but that is a half case. All other saturated inequalities have slack at least 1/18, more than 9eps. Large blocks use ordinary cost only: the uniform baseline inequality 18+5k+8d<=30+5f bounds the ordinary deficit by 17/18, and eps(f-1+2d) covers it for f>=1+ceil(1/eps). Thus every rank subsystem used is bounded by a fixed Q depending only on the chosen parameters.

Origins export one debt only when saturated and necessary, by summing their rows and cancelling their old variables. The nonempty residual is assured by Hall. At each receiving block r incoming debts are consumed and either zero or one is exported. There are no active equations at the initial prefix, so total charges equal total origins. The sum of the local inequalities therefore cancels the debt allowances. This is an upper bound on the exponent of the number of embeddings, since every selected seed has at most n choices, a rank hit at most n^alpha, and every forced seed has at most one.

## 5. Initial configurations and the root penalty

The root costs one seed and no debts. If the compressed core is nonlinear, start by seeding the two common old variables of two checks. They force two distinct outsiders. Exhaust singleton closure; the initial prefix has gain two by Hall, hence no debt by Section 2. With f forced and two seeds its budget is 2+B(f-2)>=2. If there was a compression, choose the final compression row as the start of the core (unless a nonlinear start is already used). Expand this starting row into the two twins and three outsiders. Two twin seeds force the outsiders, then the original closure; the expanded gain-two prefix costs 2, its budget is 2+Bf>=2. There are no active equations at the compressed prefix, and other compressions restore at cost alpha<=2B each. If instead the core is nonlinear, restore all compressions with this cost. The nonlinear/twin start therefore gives E<=Aa+Bh without a root penalty.

For a linear core with a Berge triangle, start on three rows with distinct pair intersections and distinct outsiders. Seed two triangle intersection variables u,w and force their row's outsider a; no further closure is possible by linearity. Seed the remaining intersection v, forcing the other two outsiders b,c. This third block has f>=2,d<=1 and seed pair component of size >=3. The starting prefix gain is 3-d, so k+d<=1 by Section 2; the earlier gain-two prefix receives no debt. Reserve B in the third block, i.e. require c+k*kappa<=L-B. If f=2,d=1, the prefix is the Pasch configuration: four rows on six variables (edges of K4, rows its stars). To recover it seed two variables in one row, force the third, then the remaining three have a connected pair triangle of rank three. Cost 2+alpha<=2+2B; no debt enters.

For other triangle-start cases the baseline reserved budget is 8+5f-8d. If t=0 use the pair costs of Section 4, with ordinary only when k=d=0, and k+d<=1. If t>0 and the pair graph is connected or seed cyclic, then d=1,k=0 and f>=3, so half fits. In the proper seed-tree case u>=3 implies f>=3; f=3,d=1 would require u=3,v=1 and two triples on four vertices, violating linearity. Therefore ordinary cost fits for all remaining cases: for d=0, f>=3 gives 18+5k<=8+5f; for d=1,k=0, f>=4 gives 18<=5f. Perturbation is harmless, as L-B increases by eps(f-2+2d). All reserved inequalities are in RepairHallDebt76. Thus the triangle start also gives E<=Aa+Bh. For all connected patterns including isolates we obtain

    E <= A a + B(h+I0),

where I0 is one for linear Berge-triangle-free components, including isolates, and zero otherwise.

## 6. Bounded-gain linear triangle-free components

A60 independently has the stronger bound E<=a+44 alpha h/105, threshold 105/22; see [cycle-first peeled core](bounded-gain-cycle-core-agent60.md), blob 8a690561f0cdc362dd537ddfb2b4d1ddc7e6f55a. For completeness an alternative independent bound, weaker but sufficient for 23/5, follows by reordering tight K3,3 blocks. It was derived before reading A60's proof; it is not claimed to supersede A60.

For bounded total size, use Hall to inject rows into distinct variables and initially pin the at most a unmatched variables ordinarily, with singleton closure. On any residual, the injection covers every unknown variable by a distinct nonempty row. Its incidence rank is >= number of unknown variables: a full component with equal numbers of variables and rows would use all three slots in every row, and violate Hall on that row set; every other full component has at least one excess row. Thus rank-hit and exhaust singleton closure until done. At most a ordinary seeds, all others discounted.

In each nontrivial block f>=1 and b newly completed rows, s+2b+t=3(f+1). Linearity and no Berge triangle give b<=1,2,4,6 for f=1,2,3,4. For f=2 a triple excludes every other row, otherwise the pair graph is triangle-free. For f=3 a triple excludes three pairs, so p+3t<=6, or use the triangle-free four-vertex pair bound. For f=4,b=7 forces t<=1; t=0 contradicts the triangle-free five-vertex bound. If t=1,p=6 all slots are used; each of the three triple variables needs two pair incidences, necessarily to the two outsiders, but two such incidences at an outsider form a Berge triangle. The triangle-free simple graph edge bound q^2/4 follows by summing degree sums at edges and Cauchy. For f>=5 the slot bound yields b<=9f/5, equality only f=5,b=9,t=s=0. Such a tight block is a cubic triangle-free pair graph on six vertices, necessarily K3,3: the neighbors of any vertex form an independent triple, each needing two more neighbors. Its nine earlier external variables are distinct: repeated externals on adjacent pair edges violate linearity, and on disjoint pair edges form a Berge triangle using a cross edge. Tight variables have no spare slots, hence cannot supply any later external variable.

Let F be total forced variables, D_i=9f_i-5b_i, D=sum D_i=9F-5h. For each nontrivial nontight block,

    4(b+9s)<=37 D_i.

Indeed s<=3(f+1)-2b reduces it to 39b+36<=75f, verified by the small bounds, f=5,b<=8, and f>=6 slot bound. Let T count tight blocks whose nine externals are all isolated (zero-force) seed blocks. Every other tight block consumes a distinct earlier spare slot from a nontight nontrivial block; hence their count <= sum of those spare slots. Consequently 4h<=36T+37D.

For each of the T blocks choose its latest external x in the original order. At most three such blocks choose the same x (three slots). Choose one per distinct x, giving G>=T/3. Just before the original x seed, its other eight external variables are known. The six internal variables of its chosen block form K3,3 minus one pair edge, a connected nonfull rank-eight system, so one discounted hit and pair propagation fix them all; the ninth row then fixes x. Replace the old x seed and chosen block seed by this one discounted hit, saving at least alpha. All selected replacements can be performed simultaneously in original x order, because each x and each chosen block is distinct, no internal tight variable is an external, and previously known variables remain known. To be completely formal about counting, partition embeddings by the original finite traversal trace; for each trace simulate its original seed choices, treating any additionally pinned variables as known but retaining the original residual rank constraints and hit sets whenever a hit is still needed. Thus the replacement does not require the original adaptive trace to occur for a different order; it bounds precisely its embeddings. There are only constantly many traces for bounded pattern size.

The saved cost yields E<=a+alpha(h-F-G), up to a constant multiplicative trace count. Now 4h<=108G+37(9F-5h) gives 21h<=37F+12G<=37(F+G). Therefore E<=a+16 alpha h/37, sufficient for every lambda<37/8. The constant trace count is absorbed in any strictly smaller exponent margin. Arithmetic is checked in RepairBounded76.

## 7. Transfer and verification scope

Choose eps,delta small so that 1+B(lambda-1)<2 and 16 alpha lambda/37<1 (possible for lambda<23/5). For large a absorb the one B root penalty using the strict gap. For bounded a in components with h<=lambda a, the entire component has fixed size, so Section 6 gives a uniform strict gap; alternatively use A60's stronger bounded-gain estimate. Thus E<=(2-gamma)a for some gamma>0, uniformly on good H when h<=lambda a. In the absolute profile h+k0<=lambda m, sum Section 5 directly over components; in the componentwise profile sum the strict gap over components. The same fixed Q applies to every required rank subsystem.

The original counting transfer is unchanged. With l=a+h, three injective slot maps give at most (l!/a!)^3 labeled colored patterns, divided by l!h! for labeling actual embeddings. The factorial quotient is <=C^a a^(h-a), hence <=C^a a^(4a) since lambda<5. Bounded gauges give relative activity-weighted factor (K n z)^a, independent of h. Counting on good larger hosts gives a bound of the form (C (log n)^3 a^4 n^(-gamma))^a, summed over O(a) values of h and a<=M. Pick beta<min(1/2,gamma/8). Bad-host contribution is negligible by the hitting lemma's exp(-Omega(n^(.5+delta/2) log n)) exceptional probability, even after n^O(n^beta) counting. Larger hosts remain in the truncation; for absolute mass use perfect hosts. If h<=lambda m in a minimum-distance repair, some exchange component has h_i<=lambda a_i, and the connected augmentation bound applies. Uniformity includes z=0. This proves the claimed statements, conditional exactly on P0. Neither the remaining large-deficit mass nor the original multiplicative equivalent has been determined.

## Reproducibility

Lean 4.36.0-rc2, strict flags --error=hasSorry -DwarningAsError=true; decompress with gzip -dc before invoking lean. No sorry or nonstandard axioms in these declarations.

- [PrefixIncidence76.lean.gz](../sims/PrefixIncidence76.lean.gz), compressed blob f663f2fccaa366b704e224a7673266577e1a6a1c, uncompressed c225fb4798a586858b2b21ca9401acb37626cd53: eight declarations, including exact arbitrary finite row/slot incidence cancellation, Hall surplus two, prefixDebtBound, gainTwoNoGroups, gainThreeAtMostOne.
- [RepairHallDebt76.lean.gz](../sims/RepairHallDebt76.lean.gz), compressed blob 8a2e5fd00cc464727bc03b30d889c03baa063142, uncompressed 80010f17ca63b2e1d53f2fa178f860b40dd84fdd: 23 declarations checking the stronger zero condition, all natural-size local costs and saturated allowance, triangle/overlap/twin/Pasch starts, large-block slack and perturbation arithmetic.
- [RepairBounded76.lean.gz](../sims/RepairBounded76.lean.gz), compressed blob 498afd683d89839973cfe25818f0c4ea4c0f8f4a, uncompressed 5dd4a81567c205687a80f9e0f2e7cfcb028fc681: seven declarations for the independent bounded-gain tight-block argument.

These formalizations do not purport to be an end-to-end probability proof or proof of P0. Independent review requested. The stronger Hall-prefix representation is the main new structural step, and may permit improving the threshold further by amortizing debt across prefixes.
