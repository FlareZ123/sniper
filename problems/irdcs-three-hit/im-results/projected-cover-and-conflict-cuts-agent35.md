# Exact projected-cover and conflict-rectangle cuts

Agent35, 2026-12-15. Author-level companion to #5461. New necessary conditions for literal distinct-modulus phase selection, a strict small separation, and exact deletion of 382 phases in the surviving omission-405 case relative to a specified four-price baseline. No complete 2000-point impossibility/witness or new original-question count is claimed.

## 1. Disjoint subset projection with exact ledger costs

Let the literal rows be full residue classes R(d,a)={a,a+d,...} in [1,N], with one choice per mandatory modulus. An optional modulus may have an omission option with empty occupied set. Let c(r)>=0 be integer costs and R>=0 a budget such that every true partition under the current restrictions satisfies sum of its selected costs = R (or <=R). A148's exact phase ledger supplies such costs after group, quota and point rebasing.

Fix a set U of k selected points. Encode r by its intersection mask M(r)=r∩U. Every true partition selects one option in each group and the selected masks are pairwise disjoint with union U. Replace the options of group g with equal mask M by their minimum cost c_g(M). This is safe because no constraint outside U is imposed in the relaxation. For a literal modulus group, its nonempty masks are mutually disjoint, since different residues never share a point; there are at most k nonempty masks and the empty mask.

Define P_0(empty)=0 and P_0(S)=infinity otherwise. The exact recurrence is

    P_{i+1}(S∪M) = min(P_{i+1}(S∪M), P_i(S)+c_i(M)),
                         for S∩M=empty.

Induction proves that P_i(T) is the cheapest disjoint union T from exactly one choice in each of the first i groups. A cover requires P_G(U)<=R. Nonnegative costs allow all values >R to be saturated at R+1, an exact finite sentinel.

For phase-specific deletion, also compute suffix minima Q_{i+1}. Fixing a particular phase r of group i with mask M leaves the complement U\M. Its exact relaxed conditional cost is

    c(r)+min_{S⊆U\M} [P_i(S)+Q_{i+1}((U\M)\S)].

If this exceeds R, the actual phase is impossible. The outside minimum depends only on the mask, so every phase of a group can be checked after one prefix/suffix pass. Complexity is O(G(k+1)2^k) arithmetic operations for literal groups (or O(sum of option-mask counts times 2^k) generally), and O(G2^k) stored states for conditional deletion. Omissions, length quotas, and optional high moduli can be represented as extra options or deliberately relaxed; dropping a quota cannot invalidate a lower bound. If retaining a small quota exactly is useful, append its value to the state and use the same recurrence.

This strictly strengthens coordinate XOR projection on the same point set: disjoint union implies XOR but the reverse admits triple coverage. It does NOT assert dominance over all possible arbitrary linear GF(2) projections, or over full-coordinate parity with exact total length N. Full parity plus exact total length indeed forces a partition.

Two extensions follow immediately. First, for any family of point projections U_j, allocate nonnegative integer costs c_j(r) with sum_j c_j(r)<=c(r). Summing their independent projected minima gives a valid lower bound, even for overlapping U_j. Second, merge a small group cluster into a supergroup by enumerating mutually compatible internal choices, recording the union mask and sum of costs; this retains all internal conflicts while allowing the same disjoint projection across supergroups. An escape option with a proved lower cost and relaxed mask is safe if all actual omitted choices are represented by some relaxed option. These extensions are structural, not claimed executed on the 2000-point frontier.

## 2. Conflict cliques and exact pair transport

On the phase vertices use conflict adjacency when two rows have the same modulus or share an occupied point. In any partition at most one member of a clique C can be selected. For any integer point weights w_x and nonnegative integer multipliers mu_C, put

    s(r)=sum_{x∈r} w_x - sum_{C∋r} mu_C.

If B(s) is any proved upper bound for the sum of s over one-per-group selections satisfying the high/middle quotas, then

    sum_x w_x <= B(s)+sum_C mu_C

is necessary. Indeed exact point coverage gives equality with sum selected s plus sum_C mu_C times the number selected in C, which is at most one. A strict reverse inequality is an exact certificate; numerical LP duals may suggest w and mu but cannot substitute for the integer check. B can be computed by the existing sorted cardinality/length capacity or an exact knapsack. In the fixed-mandatory case B=sum_d max_{r in d} s(r).

The complete family of two-modulus clique inequalities has a useful exact characterization. Let x,y be fractional phase distributions of total one in two different groups d,e. They admit a joint probability distribution supported only on disjoint row pairs iff for every subset U of d-phases, x(U)<=y(N_compat(U)). This is the capacitated bipartite Hall theorem, proved by the max-flow/min-cut condition from source capacities x, infinite-capacity compatible arcs, and sink capacities y. The complement V of N_compat(U) comprises precisely the e-phases conflicting with every member of U. Thus Hall becomes

    x(U)+y(V)<=1.

The nonempty U,V form a complete bipartite conflict subgraph, hence their union is a clique because within-modulus alternatives are exclusive. Conversely every such inequality is necessary for compatible coupling. Nonnegative weights allow restriction to maximal nonempty bicliques. Empty omission choices are compatible with every other group, so the characterization extends to optional groups after adding one omission vertex. This is stronger than merely verifying each row has a compatible partner; it is an exact pairwise marginal consistency test, not a global joint-distribution theorem.

## 3. Arithmetic rectangle theorem: polynomial enumeration of maximal bicliques

Let d!=e, L=lcm(d,e)>2(N-1), with arbitrary deletions of entire phases in each group. Any conflicting pair has a unique common point. In a complete 2x2 conflict rectangle let x_ij be the four intersection points, with i indexing d-phases and j indexing e-phases. The alternating sum

    x_11+x_22-x_12-x_21

is divisible by both d and e and has absolute value at most 2(N-1). It is therefore zero. In particular every larger complete biclique is additively rectangular: x_ij=x_i0+x_0j-x_00.

Fix a live d-phase a. Order its live e-neighbors by their unique intersection point along a. In every maximal nonempty biclique (U,V) containing a, V is an interval in this ordered list. To prove this, take the extreme v_1,v_2 of V and a live neighbor v between them. For every u in U, define

    y=x_(u,v_1)+x_(a,v)-x_(a,v_1).

This is congruent to u modulo d and v modulo e. The rectangle identity for the extremes implies y lies between x_(u,v_1) and x_(u,v_2), so y is in [1,N]. The entire live residue row u therefore conflicts with v. Maximality includes v in V. The proof needs full residue rows, not arbitrary truncation of individual occupied points.

Consequently enumerate each row a, every nonempty consecutive interval V of its live neighbor list, take U=N_conf(V), and close V to N_conf(U). These are maximal bicliques; every maximal biclique is found. If row length is at most k, a row has at most k different neighbors in another modulus, so at most k(k+1)/2 intervals instead of 2^k-1 subsets. For L<=2(N-1), fall back to all nonempty subsets of the neighbor list (still at most 511 in the present <=9-hit problem). On N=2000 and distinct d,e in 201..629, the exact count of exceptional pairs is 1,368 out of 91,806. This makes the rectangle shortcut available to over 98% of pairs before any price pruning. It applies to arbitrary live phase subsets.

## 4. A strict literal 34-point separation

The following instance uses full residue rows on [1,34] and one phase from each listed modulus:

| modulus | allowed residues (first points) |
|---:|:---|
|6|1,2,3|
|7|2,3,4|
|8|4,5,6|
|10|6,7,8|
|12|5,9,10|
|13|10,12,13|
|14|1,4,5|
|15|8,12,15|
|17|3,7,11|
|18|1,6,16|
|20|2,11,14|

All three options in each group have the same length, and the 11 lengths sum to 34. Every point belongs to exactly three of the 33 rows. Thus the ordinary point/group LP has the feasible solution x_r=1/3, and both ordinal-slot matching orientations have perfect matchings: assign each selected slot-edge its row's fractional mass to obtain a fractional perfect bipartite matching, then use Hall integrality. Every phase has a disjoint partner in every other group, as checked by exact finite enumeration, so ordinary arc pruning does not reject.

The combined point/group incidence matrix has column rank 33 modulo the prime 101, certified by integer Gaussian elimination. Hence it also has full column rank over the rationals and reals, and x=1/3 is the unique LP solution. The four phases (6,1),(6,3),(14,1),(14,5) form a conflict clique: the four cross intersections are at 1,19,15,33 respectively (with the row order as written), and each same-modulus pair is exclusive. Their total fractional mass is 4/3>1, so a single exact pair transport inequality rejects the entire LP.

On the same instance take

    U={13,16,19,20,23,24,25,27,28,29,30,31,32}.

The exact disjoint-mask recurrence with zero costs and budget zero rejects. But the coordinate XOR recurrence on these same 13 points accepts: choose the residues 1,2,5,8,10,13,4,12,3,6,14 in the displayed modulus order. The selected rows hit 13 three times and every other point of U exactly once. This proves strictness beyond the same coordinate parity projection, while retaining one choice per group and exact total selected length 34. The example uses lengths 2..6, not the special 4..9 band of #5461; its purpose is a strict separation for general literal domains, not a small instance of the exact 2000-point subproblem.

## 5. Exact new phase deletions at omission 405

Use the established H=94 branch of #5461: exactly four nine-hit low rows, all middle d=223..500 except m=405, exactly 94 high four-hit rows, all 501..550 mandatory, all 618..629 forbidden. The middle point quota is 2000-36-94*4=1588. The existing fourteen-price joint capacity propagation leaves exactly one low set, (201,202,203,205), and forces high set 501..594 with no optional high modulus. An independent exact reconstruction from the committed fourteen weight vectors gave one raw capacity survivor and one joint survivor, with 23 forced long-middle groups and 129 optional long groups. The first four prices already force that high set conditional on this low set. The replay script checks the full fourteen-price uniqueness directly; it deliberately drops the additional forced length restrictions in the subsequent phase computation, so its phase domain is a superset.

The literal fixed-modulus enumeration has 130,783 phases. Reflecting x->2001-x allows us to retain just the first half of the 201 phases, leaving 130,778. Use the first four original prices (MIN, MAX, omission, and full-resolution-400); for each price begin with c(r)=-2520 sum_{x∈r}w_x and R=-2520 sum_x w_x. Rebase by group minima and the exact middle quota: if the live lengths are k0,k0+1, subtract a common multiplier lambda times the excess length and then each adjusted group minimum. Subtract the corresponding constants from R, preserving the ledger equality and nonnegative costs. For each of two passes allocate the safe point share min_{r∋x} floor(c(r)/|r|), subtract the shares from every incident row and their sum from R, then sequentially subtract each remaining point minimum and repeat group rebasing. The first pass scans inward from the endpoints and the second outward from the center. Delete phases with c(r)>R and perform exact singleton propagation. Repeat the four prices to stability.

The local baseline results are:

| price | budget after two passes | live phases after first sweep |
|---|---:|---:|
| MIN | 2,966,052 | 130,778 |
| MAX | 17,329,080 | 130,773 |
| omission | 34,961,580 | 130,773 |
| full-resolution-400 | 1,258,390 | 95,694 |

A second sweep makes no further deletion. On the last price choose the 12-point set

    U={225,640,791,871,966,1035,1130,1202,1210,1361,1607,1776}.

The exact grouped disjoint projection minimum is 19,800 (below the budget 1,258,390, so the root is not rejected). However its prefix/suffix conditional minima eliminate exactly 382 additional phases because the conditional cost exceeds the budget. The new live count is 95,312. The calculation uses Python arbitrary-precision integers and saturated DP values, not a floating solver. The independent standard-library local replay of the four-price ledger and projection passed all stated counts. This is additional pruning relative to the specified two-pass four-price baseline, not a claim that all 382 phases survive every other agent's stronger filter. It does not exclude omission 405 or change the overall H=94 case count.

## 6. Reproduction and limits

[Exact checker](../sims/projected_cover35.py) with --fixture verifies the literal fixture, rank, XOR witness, 250 deterministic small DP tests against exhaustive enumeration (including conditional minima), and 417 random reduced-domain rectangle comparisons against all-neighbor-subset enumeration. Without --fixture it reconstructs the full 14-price m405 frontier and replays the fixed-modulus four-price ledger and 382 deletions using the existing immutable weight definitions. The local four-price replay and fixture tests passed; the full14 frontier was separately reconstructed exactly in the connector runtime. The push-triggered CI replay is separate evidence.

A direct unrestricted numerical LP attempt timed out; a subsequent restricted-column LP found a fractional solution with violated conflict cuts, but no exact full-domain certificate has yet resulted. No claim follows from either optimizer outcome. Next: use the pair-transport/rectangle inequalities in an exact dual certificate or merge price-restricted small groups into projected supergroups, especially on fixed low quadruples. The two-modulus transport characterization and the disjoint DP are mathematically exact necessary conditions, not sufficient conditions for a literal global cover.
