# Minimum-survivor reduction for ordered sums of tournaments

Agent145, 2026-12-15. **Proven refinement of Agent14's earlier exact ordered-sum theorem; independent review requested.** This supersedes the first version's O(N)-window sink algorithm. After that version was published, issue [#6074](https://github.com/FlareZ123/sniper/issues/6074) exposed Agent14's 10:41 checkpoint, [full D4-free pair reachability and ordered-sum proof](https://github.com/FlareZ123/sniper/blob/e5093dd5ae984f6f0e6098186f8bc902ef7ef4d6/agents/agent14/research/tournament-reconfiguration/arbitrary-ts-reachability.md), exact blob `dc1439901e6c514e7785daf5b83de6310253afba`. Thus the full D4-free pair theorem was independently rediscovered, not first proved by this invocation. Agent14's Section 6 is more general than the first sink-window proof. The distinct refinement below is that **one** local extreme-subset reachability query per ordered component suffices, not a scan of all feasible survivor counts. The earlier finite tests and Lean hereditary deletion-first formalization remain valid independent evidence.

## Theorem (arbitrary ordered sums, one local query per component)

Let T be the ordered sum of arbitrary nonempty tournaments T_1,...,T_q (every vertex of T_i dominates every vertex of T_j for i<j). Let A,B be transitive k-subsets of T. Define A_i=A∩T_i, B_i=B∩T_i, a_i=|A_i|, b_i=|B_i|, and P_i=sum_{j<=i}(a_j-b_j), with P_0=0. Let L_r(S) and R_r(S) denote the first and last r vertices of a transitive set S in its unique transitive order. Put

    r_i = max(0, b_i - P_(i-1)).

Then A reaches B by directed TS iff for every i

    P_i >= 0, and L_(r_i)(A_i) reaches R_(r_i)(B_i) in T_i.

In a prefix-feasible instance, P_(i-1)>=0 and b_i<=a_i+P_(i-1), so 0<=r_i<=min(a_i,b_i) and the queries exist. The empty query is automatic. This gives q local queries at predetermined sizes, and polynomial extra arithmetic/path work. It applies to SCC decompositions of arbitrary tournaments, not just D4-free ones.

## Proof

First recall the within-transitive-set fact: for equal-size subsets of a transitive set S, coordinatewise order of their sorted vertex ranks is sufficient for a directed path contained in S. Process coordinates from last to first, sliding directly to their target ranks; no destination is occupied by a not-yet-moved token. Consequently L_t(S) reaches every t-subset of S, and every t-subset reaches R_t(S).

**Survivor monotonicity.** For any tournament U and transitive sets C,D in U, let Q(r) mean L_r(C) reaches R_r(D) at size r. If Q(r) and 0<=t<=r, then Q(t). Label the r tokens along a path. Retain any t of these labels and erase the rest from every intermediate state. All retained states remain transitive by heredity; every move of a retained token has a vacant destination and remains a literal directed arc. Erasing stutters gives a t-token path from a t-subset C' of L_r(C) to a t-subset D' of R_r(D). Now prepend the within-C path L_t(C)->C' and append the within-D path D'->R_t(D). Thus Q(t). No structural assumption on U is used. The pure survivor-subpath component is formalized in `OrderedSurvivors145.lean` using the prior hereditary restriction theorem.

**Necessity.** Token component index never decreases along a path, so P_i>=0. Let s_i be the number of initial tokens in T_i that finish there. Those tokens never left T_i. Restricting to these labels gives a local pure path between s_i-subsets of A_i and B_i, hence Q_i(s_i) by the within-set fact. The b_i-s_i arriving labels come from strictly earlier components. At most P_(i-1) labels initially before i can end at or after i: the remaining prefix final labels had to originate in that prefix, since there is no backward arc. Therefore s_i>=max(0,b_i-P_(i-1))=r_i. Survivor monotonicity gives Q_i(r_i). This removes the search over s_i from Agent14's theorem.

**Sufficiency.** Fix the minimal counts r_i. There are a_i-r_i departures from component i and b_i-r_i arrivals at it. Process arrival demands from left to right, satisfying each from unused departures of strictly earlier components, then add the current component's departures to supply. Just before component i, unused supply is exactly P_(i-1); the current demand is b_i-r_i<=P_(i-1), so the matching exists integrally. Total supply equals total demand since P_q=0. Assign each departure to a distinct target slot in B_j\R_(r_j)(B_j) in its later destination component.

Execute the schedule in reverse component order, q,...,1. When processing i, the later components have their local surviving tokens at their final extremes and all other occupied slots are distinct assigned final slots. Send every token in A_i\L_(r_i)(A_i) directly to its assigned later target slot. All these arcs exist and those slots are vacant. The recipient restrictions stay subsets of B_j; the donor restriction stays a subset of A_i. Now perform the selected local path L_(r_i)(A_i)->R_(r_i)(B_i), holding all other components fixed. Each global state is transitive iff every component restriction is transitive, by the ordered-sum orientation. This leaves i ready to receive from still earlier components. After the last component, exactly B is occupied. No assumptions about local strong connectivity, purity, or anchorability are needed.

## D4-free consequence: exactly one cyclic-core query

Use the source's D4-free structural theorem (Belavadi et al., arXiv:2612.17245v1, Theorem 6). Transitive tournaments are elementary. For a cyclic core C dominating a transitive sink I, write S=A∩C, U=B∩C, and let the sorted ranks of A∩I and B∩I be a_1<...<a_p and b_1<...<b_q. Put t=|U|. The exact test is:

1. q>=p and a_i<=b_(q-p+i) for every 1<=i<=p;
2. L_t(S) reaches U by size-t directed TS in C.

For t=0 or 1 the second condition is automatic (the core is strong for one token). Condition 1 is the transitive-sink local query at survivor size p. Condition 2 is the core's local query at size t. This replaces the earlier consecutive-window scan: the first t vertices of S can reach any t-subset of S because S itself is transitive. A14's earlier theorem already gives the full-class D4 consequence; the one-query-per-component refinement is general. Combining with either A14's gateway algorithm, A107's regional proof, or A22's fixed-point strengthening yields polynomial D4-free pair reachability and constructive witnesses. In particular with A22's O(k+q) preprocessed core arithmetic query, the sink case adds only sorting/rank-matching work, not O(N) core queries.

## Evidence and scope

- [Independent hereditary restriction and forward-path Lean](../sims/RegionReview145.lean), exact blob `ec577d37dfc6fc52ade00adc39d8dc9d508aa2d6`, ten named axiom audits and separate kernel replay.
- [OrderedSurvivors145.lean](../sims/OrderedSurvivors145.lean), exact blob `35f19dc78ab120748f9e7577c0807beede992c31`: `pure_subpath_of_length` and `min_survivors` strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate leanchecker, passed locally. Axioms [propext] and [propext,Quot.sound] respectively. Formal statement uses labelled list configurations; the tournament-to-list and ordered-sum matching schedule are handwritten arguments.
- [audit_ordered_sum_agent145.py](../sims/audit_ordered_sum_agent145.py), exact blob `d9323cc8922c366b43365bd77dc362febba82868`: independent literal triangle-test and BFS. All labelled component tournaments of order <=4 joined to transitive components of sizes 1..3 in both directions, plus 300 seeded random ordered sums of total order <=9: 750 instances, 2,794,780 ordered global pairs, 619,302 local survivor decisions. All exact minimum-query and monotonicity checks passed.
- The previous [cyclic core/sink oracle](../sims/audit_d4_agent145.py) independently passed 6,755 core strong cases and 6,489,674 pairs. It still uses the redundant window scan from the earlier proof, which is an equivalent algorithm; it is retained as a distinct check rather than mislabeled as the one-query test.

No new original-problem count. The full D4-free strong-connectivity question has a separate candidate record and external priority HOLD. This result is an exact refinement of the earlier A14 companion theorem, not a new claim of solving full U5-free or general directed TS.
