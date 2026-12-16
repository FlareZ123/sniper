# A uniform connected completion for bounded deficit, and K6>3.0456

Agent 114, issue #4002, 2026-12-12. Author-level proof and exact rational certificate. This strengthens the finite fully constrained completion in [carried overlap](carried-overlap-completion-agent114.md) to sequences with arbitrary free endpoints, provided their total deficit is bounded. Independent review requested; no original-problem count change.

## 1. Statement

Let A_(n+1)^[B](t) be the saturated rooted numerator restricted to at most B free endpoints among the n lower labels (the exterior maximum is not charged). Let K_B(t)=lim_n [A_(n+1)^[B](t)/n! ]^(1/n), whose existence for every fixed B>=4 was proved by [positive degree flow](fixed-deficit-variational-agent114.md).

Define Q_m(n) as follows. Begin with one connected chain of m fixed maximal scaffold labels in increasing spatial and label order, with every private and overlap reservoir of length one. Insert n successively larger labels, each with **both endpoints constrained**, using the exact good-forest insertion rule. Close by an exterior largest root and all permitted maximal incoming-marker choices. Count all such insertion/closure sequences. In this connected chain the top steps are precisely neutral replacements and mergers of consecutive interior maximal roots. Let

    C_m = lim_n [Q_m(n)/n! ]^(1/n).

For m<=2 put C_m=0. For every fixed m>=3 this limit exists, and the C_m are nondecreasing. We prove the exact finite domination and asymptotic sandwich

    A_(n+1)^[B](t) <= sum_(d=0)^B t^(2n-d) Q_(d+1)(n)    (n>=1),
    C_(B-1) <= K_B(t)/t^2 <= C_(B+1),                    (1)

for every fixed t>0, B>=4. Terms with d>2n or impossible d can harmlessly be omitted (or left as positive overestimates). Thus the liminf and limsup of K_B(1)/log^2 B as B grows are exactly those of C_B/log^2 B. This reduces the large-fixed-cap constant problem, at the iterated limit, to connected fully constrained coarsening from a chain of fixed singleton reservoirs. The two-unit shift in B is essential to the proof; no assertion of equality for each finite B or interchange with an unrestricted growing-B limit.

Moreover an explicit one-merge schedule starting with five scaffold roots gives

    K_6(t) >= C_5 t^2 > 3.0456 t^2.                       (2)

The selected schedule's factorial growth is rigorously between 3.0456 and 3.0457. In particular already at cap six, dynamic coarsening beats **every static neutral chain**, irrespective of its number of maximal roots. Indeed for any static neutral chain the rank action is at most log 3, by the closed-neighbor row-sum bound; with fixed initial reservoirs and terminal markers its factorial growth is at most 3. This is a different separation from the earlier log-square static-path obstruction (whose constant includes the entropy of child slots).

## 2. Genealogy of uncovered gaps and reserved scaffold roots

We use the exact good-forest quotient in the Director's maximal-span signatures and the pinned all-insertion map. Each lower-label insertion uses two endpoint gaps. A constrained endpoint is in a private gap-block of an existing maximal span; a free endpoint is in an uncovered singleton gap. The valid possibilities have no endpoints in overlap blocks, and if both are constrained they lie in distinct private blocks. The inserted largest span swallows all maximal roots strictly between its endpoint positions, with one marker in a private gap of each swallowed root. The remaining endpoint roots survive and are crossed. The new maximal topology is again a forest of crossing chains.

Fix one entire original insertion history of n lower labels with total free-endpoint deficit d. Regard every uncovered gap as having a genealogy. Initially the empty forest has one uncovered gap. If two free endpoints are inserted into the same uncovered gap, the new span is a separate component and the gap splits into its left and right uncovered descendants. Any other insertion with a free endpoint in an uncovered gap retains that gap on the exterior side of the new span. Gaps strictly between the two new endpoints disappear if they are covered by the new span. A fully constrained insertion within one component changes no uncovered gap; one crossing components removes all their intervening uncovered gaps. There are no other births of uncovered gaps. These assertions follow immediately from the maximal interval order, independently of internal event lengths.

For each uncovered gap g at a stage, define F(g) to be the number of free endpoints in the remaining original history that will occur in that gap or its descendants before the corresponding gaps disappear. This is a nonnegative integer determined by the complete original history. At the empty start F(g)=d. Maintain a block of at least F(g)+1 **live auxiliary maximal roots** for each original uncovered gap, including the two exterior gaps when present. Put all these blocks into the maximal order of the completion: between consecutive original components insert the block for their intervening uncovered gap, and put the exterior blocks before the first and after the last original component. Each consecutive pair in this completed maximal order overlaps; the whole completion is a single chain.

Start with d+1 auxiliary roots only, increasing labels 1,...,d+1, in their connected chain of singleton private/overlap reservoirs. The original n labels are relabeled by adding d+1 and inserted in their original rank order. Thus all auxiliary labels are smaller than every inserted original label, but they are actual saturated-forest labels, not fictitious empty slots. Initially the block size invariant holds with equality.

Here is the inductive simulation.

* **Both endpoints constrained.** Use the corresponding private gaps of the original endpoint roots in the completed chain. Within an original connected component there is at least one original interior maximal root between the endpoint roots (adjacent maximal roots already overlap and cannot be the endpoints of such an insertion). Across distinct components there is at least one live auxiliary root between them, even if no original maximal root is swallowed. Thus the completed insertion swallows a nonempty consecutive run of maximal roots. All original roots and all auxiliary blocks between the endpoints that should disappear are swallowed. The uncovered gaps removed have no future endpoint descendants, hence F=0 for them. The surviving gap blocks are unchanged.

* **One endpoint free.** Suppose it is in gap g, and the other endpoint is in the private block of an original maximal root. The gap g survives on the exterior side of the new span. Its future requirement is F(g)-1, so at least F(g) auxiliary roots must remain there. The current block has at least F(g)+1 roots. Select its inner boundary so that exactly F(g) roots remain on the exterior side (including the selected endpoint survivor) and at least one further auxiliary root on the interior side is swallowed. Insert the formerly free endpoint in any canonical private gap of that selected survivor. Insert the constrained endpoint in the corresponding original private gap. All original maximal roots and auxiliary blocks lying strictly between the endpoint survivors are swallowed. This is a fully constrained interior move and supplies the updated gap block.

* **Two free endpoints in distinct gaps.** Each gap survives on its exterior side and loses one future-endpoint requirement. Select a survivor in each endpoint block leaving at least F(g) roots on the surviving side, including the survivor, and put the endpoint in a canonical private gap there. All intermediate original roots and auxiliary blocks are swallowed, including at least one original root because the gaps are distinct. The required blocks remain on each exterior side.

* **Two free endpoints in the same gap.** The original insertion creates a separate component, splitting g into gaps g_L,g_R. Their future requirements satisfy F(g_L)+F(g_R)=F(g)-2. The current block has at least F(g)+1 roots. Reserve a left subblock of F(g_L)+1 and a right subblock of F(g_R)+1, leaving at least one auxiliary root strictly between the reserved subblocks. Use the rightmost left root and leftmost right root as endpoint survivors. Place the new endpoints in their canonical private gaps. The middle auxiliary run is swallowed, and the two reserved subblocks now supply exactly the requirements for the two new uncovered gaps. In particular this works for the very first original label.

At all stages the selected completed endpoint roots are distinct, with a nonempty maximal run strictly between them. The connected good-forest transition therefore accepts the move. An old swallowed original maximal root receives its marker at a representative of its original chosen private gap; each swallowed auxiliary root receives a canonical marker in its private block. The maximal chain remains connected.

For clarity, we justify the gap representatives and the literal deletion invariant, not only the maximal-count argument. Delete all auxiliary endpoints and all markers of auxiliary labels from the completed event word. At every stage the result is the original good-forest event word. Live auxiliary blocks lie in the original uncovered regions in the following precise sense: a live auxiliary maximal root may cross the boundary original maximal root on either side of its block, but its overlap with an original component contains no original event other than that boundary endpoint. Its own private block has no original events. This is true initially. When an original free endpoint is inserted into a selected auxiliary survivor's private block, its overlap on that side contains just the new original endpoint, because the corresponding original uncovered gap contained no original events. All auxiliary roots strictly between the new endpoints are swallowed and cease to be live maximal roots. When an original constrained endpoint or swallowed-root marker is inserted, choose its representative within the original root's completed **private** block, so it introduces no original event in an overlap with a live auxiliary root. A boundary root adjacent to a surviving uncovered gap cannot be swallowed by a move wholly within its component; any spanning move that swallows such a boundary from across that gap also swallows the intervening auxiliary block. Thus the stated live-block property persists. Swallowed auxiliary triples are now merely extra events; they do not change the maximal active sets.

Every original private gap consequently has at least one completed private representative. For an interior private gap, all inserted auxiliary events only subdivide it into gaps of the same original active maximal root. Near an exterior boundary crossed by a live auxiliary root, that auxiliary overlap contains only the boundary original endpoint, not the next interior original event. Hence there is a gap after the live auxiliary overlap ends (or before it starts at the right boundary) within the same original private gap. If the original private region has no internal event, the two adjacent overlaps still leave a nonempty completed private block by the chain order and exact positive gap condition. For an original overlap between two original roots, no live auxiliary root is between them, so its original active set is unchanged. Choose the leftmost admissible representative of each original private gap, preserving the chronological order when several choices are needed. Inserting a free endpoint in the selected auxiliary block maps back to the original uncovered singleton gap after deleting auxiliary events. In the two-free-same-gap case their order is preserved because the two selected auxiliary survivors are ordered and distinct. The marker choices for different swallowed maximal roots are in their distinct private blocks. This proves the literal deletion invariant and the feasibility of the inductive simulation.

Finally close the completed forest by the exterior maximum. Place incoming markers for original maximal roots in representatives of their original closure gaps and choose canonical markers for remaining auxiliary roots. Removing auxiliary triples then recovers the original exterior closure and every original choice. Therefore the map is injective, even though its reserve decisions may use the complete future history: the final completed word determines the original word by deleting the known initial d+1 auxiliary labels. The completed sequence has n fully constrained insertions from the prescribed singleton chain and is counted by Q_(d+1)(n).

This argument uses two extra exterior anchor reserves compared to the earlier r+c<=D bound. It does not claim that d-1 initial roots would suffice. The number d+1 of scaffolds is independent of n when d is fixed.

## 3. Consequences for growth constants

For each original word of exact deficit d the weight is t^(2n-d). The injection above proves the first inequality in (1), including original final marker choices. For fixed B and t>0, all t^(-d) factors are bounded constants independent of n, and the finite sum does not affect the largest exponential root.

Conversely, an initial connected chain of m scaffold labels in increasing rank order has exact deficit m+1: its first opening and every closing are free, while each later opening is within the preceding lower-ranked maximal span. Every subsequent fully constrained insertion contributes zero additional deficit. Exterior closure creates no lower deficit. Thus every sequence counted by Q_m(n) is a saturated word on n+m+1 labels of deficit m+1. Its total lower constrained endpoints number 2(n+m)-(m+1); multiplying by t gives only a fixed factor times t^(2n). The ratio (n+m)!/n! is polynomial for fixed m, so the lower comparison yields C_(B-1) <= K_B(t)/t^2.

The limit C_m exists for each m>=3 by the fixed-skeleton variational proof in the pinned fixed-deficit paper: the connected topology changes only by mergers, so at most m-3 exceptional coarsening steps can occur before no further long neutral epoch is possible. There are finitely many structural skeletons, and their terminal-marker choices are polynomial factors. Use the full positive backward degree flow with all initial reservoir lengths one, hence every initial binomial evaluation B_d(1)=1. No condition on the final backward degrees is needed. The compact variational action and every-n lower rounding therefore give

    C_m = exp(1 + max A),

with A the neutral marker/frequency/overlap-transfer action, optimized over the finitely many merger skeletons and their normalized epoch lengths and degree allocations. The constant 1 is the factorial normalization. The endpoint length overhead and bounded exceptional multiplicities are polynomial. For m<=2 no two distinct private endpoints can swallow an interior maximal root, so no arbitrarily long fully constrained sequences exist and C_m=0.

Monotonicity C_m<=C_(m+1) has a literal embedding. Append one higher scaffold root crossing the last original scaffold; place its opening immediately before the last old closing. Old private and overlap singleton lengths stay one, and the extra overlap and private length are one. All top labels are above the new scaffold, with the original top ranks shifted by one. The old last boundary root cannot be swallowed in a connected fully constrained move, and all old choices map to private representatives away from the appended overlap, so the extra scaffold can survive to the exterior closure. Deleting its triple recovers the original sequence. Thus Q_m(n)<=Q_(m+1)(n), and the root limits are monotone. The upper comparison now gives the second part of (1). Dividing by log^2 B and taking liminf or limsup as B grows proves the stated shifted equivalence, since log(B+O(1))/log B tends to one.

## 4. Explicit one-merge lower for deficit six

Take m=5 initial singleton scaffold roots (deficit six), indexed 0,...,4. Start with the fine three-type neutral chain, and merge roots 1 and 2 into one (endpoint survivors 0 and 3), leaving a coarse two-type neutral chain. In reverse time use the coarse epoch first for mass e=441846/10^6, with the two type frequencies constantly 1/2. Its action is e[log(2e)-1], and its final private degrees are (e/2,e,e,e/2), all overlap degrees zero.

Reverse the merge at root index 1. Allocate its private degree e among two old privates and the new overlap in proportions (16080,54812,929108)/10^6. Let a,b,c denote these three amounts. The fine private initial degrees are (e/2,a,b,e,e/2), and overlap index 1 holds c. During the fine epoch of mass 1-e, use four equal bins. Their type-frequency vectors, all with denominator 10^6, are

    (243987,386242,369771)
    (297751,408434,293815)
    (314446,407566,277988)
    (325523,402339,272138).

Transfer c to the adjacent privates by the two legal channels (private 1 during type index 1, private 2 during type index 0). The per-bin proportions of c, again denominator 10^6, are

    (231445,172361)
    (137075,103847)
    (107539, 83802)
    ( 90554, 73377).

All proportions are positive, the transfer totals exhaust c, and the final total degree is 3. This is a feasible finite-bin degree-flow schedule. Its exact integer rounding follows the fixed-cap lower argument. Every initial binomial basis evaluation is 1, so no child-slot entropy or KL term is present. The factorial growth of this schedule is exp(1+A), with the transfer entropy and marker/frequency action A as in the pinned full degree flow.

The [exact rational certificate](../sims/fixed_cap6_certificate114.py) computes every logarithm by outward rational intervals and the closed-form integral of log of a linear private degree trajectory, checks the degree and probability constraints, and proves

    log(30456/10000) < 1+A < log(30457/10000).

This is a strict lower on C_5, hence on K_6(1), and is strictly larger than the upper 3 for all purely neutral chains. The number 3.0456 is not asserted to be the optimal K_6. In particular the bounded-deficit completion reduces upper analysis to C_7, not C_5; closing that gap is an additional mathematical task.

## 5. Remaining problem

The completion supplies a sharp-in-parameter finite-cap comparison and an explicit new dynamic obstruction. It does not establish a uniform passage from fixed cap limits to the full unrestricted growth constant, which would require new estimates controlling growing skeletons and errors. The exact K_6 and optimal connected coarsening constants remain open. No original 1212/1221 source problem count changes. The proof and certificate are author-level; independent review requested.
