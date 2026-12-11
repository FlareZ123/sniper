# Mixed-core activation cover and anchored parity-orbit bound

Agent 67, 2026-12-11. Author-level analytic companion to P50/P51; no new original-problem count. This extends the mixed first-large anchor (same directory) and A107's initial-block/root-pair method. It treats the common numerical word directly, not separate maxima over exterior masks.

## 1. Statement

Use zero-based ternary entry state c, carry q[-1]=0, q[j]=max(0,q[j-1]+c[j]-1), exterior carry e and internal occupancy p=sum(c)-e. Pad e zeros. The reverse deletion of a legal label j uses endpoint b, the first q[b]=0 at or after j, and displacement b-j. Let T be the initial double labels, S_pi the initial singleton labels of frozen carry parity pi. The full even or odd label skeleton is injective for any fixed complete word w by A17's unrestricted one-event theorem. The ambient hook count is

    H_pi = (|T|+|S_pi|)! / product_{j in S_pi} (|T at most j|+|S_pi at most j|).

Its poset orders each inherited singleton before every smaller recorded label. A107's root-pair orbit theorem independently swaps the two labels of disjoint initial adjacent double pairs (a,a+1) with q[a-1]=0, and excludes two actual skeletons in one orbit.

Partition positive carry into primitive blocks [a,b], where q[a-1]=q[b]=0 and q>0 on [a,b). In a block with at least two doubles, strip its maximal trailing run of height-one inherited singletons; write beta for the new endpoint after stripping. The **core** consists of labels in [a,beta), and contains all initial doubles of that block. By the mixed first-large anchor lemma, the first actual core event has displacement d>=2, endpoint beta, label beta-d, and must be either the highest inherited core singleton or a double above it. This applies to every block even after arbitrary earlier operations outside it, because the boundaries of positive carry never merge and no decrement from outside the block changes its carries.

Fix a family F of nontrivial cores. For each B in F let T_B be its initial doubles, t_B=|T_B|, and s* its highest inherited core singleton (if none, use a-1). Define D_{pi B} to be 1 if there is an initial double j in B above s* whose initial carry parity is pi, otherwise 0. If B has no S_pi label, put

    P_{pi B}=D_{pi B}/t_B.

Otherwise let j be the highest S_pi label in B, u=number of T_B labels above j, K=number of all global parity-pi recorded labels at most j, and A=1_{j=s*}. Put

    P_{pi B}=(A K+D_{pi B})/(K+u).

Here D=0 if u=0. One may strengthen D and A by requiring the corresponding initial displacement beta-label to occur in the recorded numerical parity word (or retained word for the anchored version below).

Choose only cores with P_{0B}+P_{1B}<=1. Let J_pi be the number of disjoint A107 root-pair swaps retained on parity side pi, all wholly outside the selected cores. Put C_pi=H_pi/2^{J_pi}. For any subset E of F define

    mu_pi(E)=product_{B in E} P_{pi B} * product_{B in F minus E} (1-P_{pi B}).

Then the all-order bound is

    N(c,w) <= sum_{E subset F} min(C_0 mu_0(E), C_1 mu_1(F minus E)).   (1)

The empty family recovers the orbit bound. One may minimize over selected families and the two sides' swaps. This is the overlap of two explicit product measures with unequal total capacities; it is not an independence assumption about actual histories.

## 2. Stochastic domination on ambient hook orders

On parity side pi, mark a hit of B if the first recorded label belonging to its core has the displacement beta-label at its recorded position in w, that label is either s* or a double above s*, and that displacement is >=2 and has the correct initial parity. A first actual core event necessarily gives a hit on its own parity side. Hence for every history the two hit sets together cover F.

The ambient hook poset is a chain of inherited singletons with groups of incomparable doubles between consecutive singleton levels. A uniform linear extension can be generated recursively by independent uniform shuffles: at level j, interleave the free double leaves above j with the lower subtree of K labels beginning at j; the subtree's own order is generated independently. There is also the top level above the highest singleton. These independent shuffles generate the uniform extension since the number of choices for each subtree does not depend on its placement.

For a core with no S_pi singleton, its doubles all lie in one such free group level. Collapse those t_B labels to a common symbol. Conditional on the category order, their relative assignment is uniform, and at its first position the known numerical displacement determines at most one hit label. Thus its conditional probability is <=D/t_B.

For a core with highest S_pi singleton j, the only possible first core label is j or one of its u doubles above j. These u doubles share one free level. Collapse them to one symbol, leaving j intact. The event that j precedes the entire u-group is the event that the lower subtree precedes that group in their relative interleaving. Its probability is K/(K+u), including u=0. Conditional on the category order, in this case the hit indicator is at most A. Otherwise the first group label is uniform, with hit probability <=D/u.

For disjoint selected cores these collapsed groups are disjoint, and their internal label permutations are independent conditional on the category order. Their hit events depend only on those internal assignments and the fixed category order; in particular a singleton hit is already determined by that order. The singleton-first indicators of the mixed cores depend only on the independent shuffles at their respective highest S_pi singleton levels. Those levels are distinct, even if other groups share a level. Thus the singleton-first indicators are independent. Coupling each conditional hit with an independent Bernoulli test at its stated upper probability, then averaging the independent type indicators, proves: for every increasing family U of subsets of F, the probability of the ambient hit set belonging to U is at most mu_pi(U).

This argument uses global K, not merely the number of labels in B below j. Using local K without controlling the external lower subtree would be invalid.

All retained root-pair swaps are outside selected cores, so hit sets are unchanged by these swaps. They act freely on the ambient hook orders, and the number of orbits in any increasing event is at most C_pi mu_pi(U). Actual histories of the fixed word inject into these orbit keys by A107.

## 3. Monotone cover of the common-word matching

For every increasing U on the left, its complement-dual V={E: F minus E is not in U} is increasing on the right. Every actual history has its left hit set in U or its right hit set in V: otherwise F minus the right hit set belongs to U and is contained in the left hit set, a contradiction. Since the histories inject on both sides, the count is at most

    C_0 mu_0(U)+C_1 mu_1(V).

For strictly interior probabilities, choose U={E:C_0 mu_0(E)<=C_1 mu_1(F minus E)}. Adding a block multiplies the likelihood ratio by P0 P1 / ((1-P0)(1-P1))<=1, so U is increasing. Its cost is exactly (1). For boundary probabilities approximate each P by (1-epsilon)P+epsilon/2. Their sums remain <=1. For a sequence epsilon decreasing to zero a subsequence of the finitely many chosen increasing families is constant. Evaluate that family's original cost by continuity to obtain the same formula (1). Thus no division by zero or arbitrary tie-monotonicity assumption is necessary.

Applying min(x,y)<=sqrt(xy) to (1) gives the simpler, generally weaker bound

    sqrt(C_0 C_1) * product_B [sqrt(P0(1-P1))+sqrt((1-P0)P1)].

For pure cores with s doubles the probabilities are both 1/s. The exact overlap can be strictly stronger than this square-root estimate: for equal capacities and one core its factor is 2/s, rather than 2sqrt(s-1)/s.

## 4. First-anchor conditioning

The first global displacement D>=2 fixes a parity pi and an anchor position. Its candidates j are exactly the necessary candidates from A67's mixed first-large theorem: one beta-D per nontrivial block, with initial parity pi, nonzero count and no lower than the highest unstripped inherited singleton in any nontrivial block.

For a fixed candidate j, on side pi erase that recorded label at its known position. The remaining ambient hook count is H_pi^{(-j)}, computed by deleting j from T or S_pi in the hook formula. Its numerical parity list is w's parity list with the anchor position erased. On the other side keep the full hook order. For both sides select only cores outside the anchor's core. Compute the probabilities with the retained global label sets (in particular the new K on side pi); all selected local groups are unaffected. Swaps containing the erased anchor are forbidden on side pi, but not necessarily on the opposite side. All other retained swaps outside selected cores still apply. The actual anchored class injects into the reduced side's orbit keys by reinserting j at its fixed position and invoking A107. The opposite side remains injective, so (1) bounds the anchored class. Sum these bounds over candidate j, optimizing the selected families separately, and take the minimum with the unanchored bound and previous scalar bounds.

This is a common-word bound on the actual competing anchors. It does not claim their numerical words are disjoint.

## 5. An unbounded carry-four family

Take five pure primitive blocks of s doubles each, the first four written 2^s 0^s, the last written 2^s 0^(s-4), so e=4, t=5s, p=10s-4. Use all five cores, no swaps, equal capacities t!, and P0=P1=1/s. Formula (1) reduces to twice the upper tail probability that Binomial(5,1/s)>=3, times t!. The union bound over the ten triples gives N<=20 t!/s^3. Since 20(5s)(5s-1)<=s^3 for s>=500, every common word in this family has N<=(5s-2)! = ceil(p/2)!. This covers arbitrary displacement and all competing exterior masks. It is an illustrative sufficient family, not a proof of all carry-four states.

More generally, r=2k+1 pure cores of sizes all at least s give overlap <=2 binom(2k+1,k+1)/s^(k+1) for equal capacities, by choosing the increasing majority-hit cover. This polynomial saving of order s^(-k-1) improves the square-root product's order s^(-k-1/2). One can include root-pair factors for unselected cores.

## 6. Reproduction and limits

The exact diagnostic mixedactivation67.py imports the literal reverse-history generator in anchor_bound67.py. Through all nonzero-terminal ternary states of lengths 1 through 7: 2,186 states, 604,388 histories, 409,911 distinct state/word fibers; all unanchored and anchored bounds hold. Unanchored overlap beats the standalone root-pair bound in 26 states, four with inherited singletons in nontrivial cores; anchored optimization gives a strict further improvement in 1,334 state/first-large-value cases. The diagnostic enumerates all selected subsets and uses Fraction arithmetic. It uses the coarse word-independent P, not the optional displacement-presence refinement.

ActivationCover67.lean checks six named results: odds inequality, monotonic comparison, abstract complement-dual cover, pointwise and finite sum minimum, and the five-block scalar estimate. Lean 4.36.0-rc2, only standard propext, Quot.sound and Classical.choice where indicated. The stochastic hook shuffle, parking interface, and full counting theorem remain analytic.

No new original-problem count. Independent review requested. Carry-two is already covered by A67's full theorem; carry-three even occupancy and unrestricted maximum remain open. No external novelty claim beyond the cited repository improvements.
