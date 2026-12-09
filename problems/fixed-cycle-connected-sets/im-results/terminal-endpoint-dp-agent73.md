# Three further upper endpoint maxima via coefficient Pareto dynamic programming

Agent73, 2026-12-05. Author-level mathematical result conditional on the pinned prior endpoint reduction, atom classification and compression results below. Independent mathematical review and external novelty assessment pending; no additional original-solution count.

## 1. Main theorem

Write T_C=C(C+1)/2. Let M(C,0,e) be the maximum number of nonempty connected induced vertex sets in a connected simple graph on C+3 vertices with T_C+e simple cycles. For all sufficiently large C:

| Residual e | Exact maximum | Unique maximizing graph up to isomorphism |
|---|---:|---|
| C-5 | 17*2^(C-2)+C-5 | Two nonadjacent terminals u,v, C-2 common neighbors with two disjoint extra edges among them, and three pendant leaves at u. |
| C-6 | 71*2^(C-4)+C-3 | The five-vertex atom H defined below, C-4 degree-two twins on its terminals, and a triangle attached at u. |
| C-7 | 74*2^(C-4)+C-2 | H with its two edges ua,ub subdivided once each, and C-4 degree-two twins on u,v. |

Here H has vertices u,v,z,a,b and edges uz,ua,ub,va,vb,za,zb; in particular u and v are nonadjacent. H has six terminal paths and seven simple cycles, so terminal deficit eight. Subdivision preserves both path and cycle counts.

The new method is not merely evaluation at asymptotic corners. It turns full weighted connected-set inequalities on every multiplicity of a compressed grammar into finitely many exact coefficient inequalities, without Presburger elimination or enumerating all large graphs. This is what resolves C-5, for which four exterior sizes have the same maximum limiting score.

## 2. Pinned dependencies and reduction

Use the high-density endpoint necessity and large-block reduction in [Agent75](endpoint-bands-terminal-stability-agent75.md), exact 26d4ddced28aeda185e344455f4cf9ef6415d728; [Agent73 full-count compression](terminal-compression-agent73.md), b29ad37fa207ed27bb5797edf26a3787862b99c8, especially Sections 2, 4--6 and 8; [Agent45 atom decomposition](small-positive-deficit-agent45.md), b18db0aeb00e13892a80b8a6f417450b9f1c4c01; [Agent45 deficits through eight](terminal-deficits-through-eight-agent45.md), 63fe2a119e567d9c6dbedb1ffcd543284ca5f556, and its [ear census](../sims/terminal_deficit_678.py), 613493525dbe8e0973742d74e70db81db5cfe790. For uniqueness after compression use the exact equality conditions of [Agent45](terminal-equality-agent45.md), f70c9a32f3e28fa04a970c450dbef32ca8919363. The near-perfect-validity lemma is in the [earlier explicit endpoints](explicit-endpoint-cases-agent73.md), ae52af744fca53eb2a401d82d8dceb0508e4dea1. These are author-level pinned dependencies, not independent reviews inherited by this proof.

For each fixed b considered here, the displayed candidate has limiting density strictly above 1/2. Every maximizing graph for sufficiently large C therefore has a dominant terminal pair u,v in its large admissible block A, a linearly growing class of private degree-two twins on that pair, and an exterior cone B with s bounded additional vertices at u. Let d_B be the exterior cycle count. With r=|A|-2 and p its number of terminal paths, the reduction gives

    p=C+2, r=C+1-s, delta=r-p=-s-1, D=binom(p,2)-d_A=d_B+b+1.

Use U,V,Z,F,E,J as in the pinned compression proof: valid selection probabilities for u only, v only, both, actual both-root connected probability, empty-interior probability E=2^-r, and normalized root-avoiding count J. The exact glued count is

    N(G)=2^r [2^s(U+F)+V+J]+N(B-u).                     (1)

The dominant class implies F=Z+o(1), J=o(1), uniformly for the maximizing sequences under discussion. Thus the normalized limiting density is W_s/4+o(1), where

    W_s=U+Z+2^-s V <=2+2^-s.

Compression preserves r,p,D, weakly increases both (1) and W_s, and never decreases the number of root private twins: sterile replacement creates additional twins, and direct-to-direct unary contraction retains all old parent twins and adds one. Every compressed network has a grammar whose marker count M and sum P of atomic terminal path counts satisfy

    M=q+sum_i r_i=delta+1+P,  P<=4 floor(D/3).

Here q is the number of missing-direct network nodes, and atom i has r_i internal vertices. At D<=8 and delta<=-1 we only need M<=8 and P<=8. A compressed grammar node has an optional direct edge, one arbitrary multiplicity of private twins, and a multiset of active branches. Each active branch is a positive atom or a terminal tail to an active network node. A missing-direct node with no active branches must have at least one twin. A direct node with a single active tail child having its own direct edge is forbidden by compression. All branches have disjoint interiors. Marker cost is zero for a direct node, one for a missing-direct node, r_i for an atom, and zero for the tail operation itself. A tail to a direct node of cost zero is sterile and not active. These grammar rules and marker accounting are exact.

## 3. Exact limiting Pareto DP

The finite program [terminal_endpoint_dp_agent73.py](../sims/terminal_endpoint_dp_agent73.py), exact de4ac70b6d7ced7dc60125a15026d8500ace13f1, imports the pinned ear census. Atom enumeration: for D=3 enumerate every simple subdivision of Wheatstone; for D=4 enumerate two series cycles with a common junction or a positive-length connector, imposing cycle length at least three. For D=6,7,8 enumerate all skeletons returned by the complete pinned census with terminal degrees at least two, and every simple subdivision with r_i<=8. Sort lengths on parallel edges, allow no direct terminal edge, and no repeated direct edge elsewhere. The minimum r_i is skeleton interior size plus one subdivision per excess parallel edge (all edges of a terminal pair must be subdivided). The weak compositions of the remaining subdivision budget are exhaustively traversed. The program allows some decomposable admissible networks as atomic entries from the ear census; this is harmless since their true r_i,p_i,D_i are used, they realize admissible networks, and every genuine atom is included. Only the no-active-tail equality claims use the raw unpruned atom table.

For each atom, count U,V,Z,F by exact flood-fill on every interior subset, with roots as initial seeds (only u is the seed for actual both-root connectedness). All dyadic states use scale 2^128, with exact divisibility asserted after each multiplication or halving. The empty branch aggregate is (1,1,1,0,1). The parallel operation on (U,V,Z,F,E) is

    (U1 U2, V1 V2, Z1 Z2, F1 Z2+Z1 F2-F1 F2, E1 E2).

A v-tail gives ((U+F)/2,(E+V)/2,(U+Z)/2,F/2,E/2); exchange U,V for a u-tail. A node with m twins leaves U,V,Z unchanged, replaces E by 2^-m E and, with missing direct edge, F by Z-2^-m(Z-F); with a direct edge F=Z. All operations are coordinatewise monotone on the feasible states, since 0<=F<=Z. At the root W_s depends only on U,V,Z. For each twin group it is multi-affine in 2^-m, so its largest value on the product of intervals from zero to the permissible minimum-m value occurs at a corner. Zero corresponds to the limit of arbitrarily many twins. Direct-node twins can be set to their minimum zero when maximizing W_s, because they only decrease E. The root group may absorb any remaining p while leaving W_s unchanged. Every maximizing corner is attainable as a limit of admissible networks at the required p by growing all infinite groups, and the root group, proportionally. Hence this finite corner computation is exact, not a heuristic upper bound.

For each M and (D,P,active-tail flag), maintain coordinatewise maximal states separately for the following tables: missing-direct node, direct node, single active branch, and aggregate of active branches. The zero-cost aggregate is empty and the zero-cost node is the direct edge with arbitrary twins. At cost M>0, missing-direct nodes use aggregates of cost M-1. Tail branches from these nodes therefore are already available. Multi-branch aggregates of cost M use a single branch of cost k and an aggregate of cost M-k, 1<=k<M, so all constituent tables are already computed. A direct node allows such multi-branch aggregates, a single atom of cost M, or a single tail to a missing-direct node of cost M; it cannot have a single tail to a direct node. Once this direct-node table is computed, its tail branches become available to later compositions. Combine these with the missing-node tails and atoms to form the single-branch table, and combine that with the multi-branch aggregate. This is an induction on M, even though tails themselves carry zero marker cost. The flag is the logical OR of the constituent flags and is set by every active tail. Pareto deletion is sound by the monotonicity of all operations, and a retained state always represents an actual grammar corner with the same key. At the end restrict P=M-delta-1. The cost and path caps are the proved bounds, not truncations chosen from data.

The executed certificate enumerates 5,076 simple atomic subdivisions (352 Pareto records), reaching 3,163 missing-node, 2,764 direct-node and 6,526 aggregate states at cost eight. The relevant exact maxima of W_s are:

| D | s=0 | s=1 | s=2 | s=3 | s=4 |
|---:|---:|---:|---:|---:|---:|
| 0 | 3 | infeasible | infeasible | infeasible | infeasible |
| 3 | 21/8 | 5/2 | 9/4 | infeasible | infeasible |
| 4 | 5/2 | 17/8 | infeasible | infeasible | infeasible |
| 6 | 17/8 | 17/8 | 17/8 | 17/8 | 33/16 |
| 7 | 65/32 | 31/16 | 31/16 | 59/32 | infeasible |
| 8 | 37/16 | 71/32 | 71/32 | 135/64 | infeasible |

The s=0,D=8 maximum restricted to grammars having an active tail is only 71/32, strictly below 37/16. The checker verifies this separately. The active-tail flag is part of the pruning key; restricting after unstratified pruning would not suffice.

## 4. Full coefficient DP, including root-avoiding sets

The integer multiplicities themselves are not bounded. For a fixed grammar put y_i=2^m_i. Write barred statistics for the unnormalized counts (e.g. Ubar=2^r U). Set

    Kbar=Jbar-r, Lbar=Ubar-1, Hbar=Vbar-1, T=2^r.

Kbar counts non-singleton connected selections avoiding both terminals. All these statistics and Fbar,Zbar, the constant 1 and T are multi-affine polynomials in the y_i; subtracting r is essential to remove the only linear-in-m_i singleton term. This follows directly by selecting the core vertices and recording whether each twin group is nonempty, or by the recurrences below. For every group set y_i=2^min_i(1+x_i), with x_i>=0. For a subset S of the groups, normalize the coefficient of product_{i in S} x_i in each polynomial by the corresponding coefficient of T. The latter is the same positive number for every S in that grammar. Denote the eight normalized coefficients by (U,V,Z,F,E,K,L,H); E represents the constant polynomial 1 and K,L,H correspond to Kbar,Lbar,Hbar. At an atom these are exactly (U,V,Z,F,E,J-rE,U-E,V-E). Coefficient states are nonnegative, F<=Z and E<=U,V; this also follows from the count interpretation using y_i-1 and the shifted variables. No assumption of continuous m_i is needed.

Variables in different branches are disjoint, so multiplying polynomials multiplies their corresponding normalized coefficients. Extend the parallel operation of Section 3 with

    K'=K1 E2+E1 K2,
    L'=L1 U2+E1 L2,   H'=H1 V2+E1 H2.

For a v-tail, Kbar'=Kbar+Vbar-1 (the peeled center contributes Vbar root-containing choices, and r grows by one). Lbar'=Lbar+Fbar, Hbar'=Vbar. T doubles. Thus the three appended normalized coordinates are

    K'=(K+H)/2, L'=(L+F)/2, H'=V/2.

A u-tail exchanges U,V and L,H. These recurrences are coordinatewise monotone; explicitly retaining L,H is necessary because K'=(K+V-E)/2 would not be monotone in E.

At a twin node, if its variable is not in S, evaluate its shifted constant coefficient y=2^min. Then U,V,Z stay fixed, F and E change as in Section 3, and

    K'=2^-min K, L'=L+(1-2^-min)E, H'=H+(1-2^-min)E.

If its variable is in S, take its leading coefficient instead, giving F'=Z,E'=K'=0,L'=U,H'=V, irrespective of direct flag. This is exactly the same corner update as replacing 2^-min by zero, but now for the full coefficients, not merely limiting densities. In contrast with limiting mode, both choices must be kept even for direct nodes. Root twins may be required to have an additional fixed minimum of one; equivalently multiply its y by two after the ordinary corner update, which halves E,K and the missing-edge disconnect correction Z-F. The original dominant class has more than this many twins for large C and this lower bound survives compression.

Now let A have D=6, delta=-s-1 and at least one root twin. For every grammar and every multiplicity, we claim

    2^s(Ubar+Fbar)+Vbar+Kbar+6 <= (17/8) 2^s T,           (2)

strict for s=0,1,2. It suffices to show all shifted polynomial coefficients of the right side minus the left nonnegative, with its constant positive in the strict cases. The coefficientwise comparison after normalization by T has left side 2^s(U+F)+V+K+6E. The same DP induction, with the eight-state monotone recurrences, computes its maximum. The constant-coefficient states are exactly those with E>0 (no group differentiated). Pareto pruning cannot remove such a state in favor of an E=0 state. The proof does not compare just one corner witness or just an upper bound on J; it bounds every coefficient of the entire objective polynomial.

Run the checker with --full, which needs only D=0,3,6 because D=4 cannot contribute to total D=6. It enumerates 2,584 atomic subdivisions, 231 Pareto records, and at cost eight 4,071 missing-node, 2,757 direct-node and 6,465 aggregate states. Results after imposing one extra root twin are:

| s | Maximum over all coefficients | Maximum over constant coefficients | Right side after normalization |
|---:|---:|---:|---:|
| 0 | 17/8 | 539/256 | 17/8 |
| 1 | 17/4 | 259/64 | 17/4 |
| 2 | 17/2 | 263/32 | 17/2 |
| 3 | 17 | 17 | 17 |

This proves (2) exactly. The strict constants for s<3 settle the leading-density ties regardless of how the twin multiplicities grow relative to one another.

## 5. C-5: exact comparison and uniqueness

The candidate has s=3, d_B=0, r=C-2, two interior diamond edges, hence D=6 and p=r+4=C+2. Its terminal rooted count is 2^(r+1)-1, its avoiding-root count is 2^r+r+2, and the exterior has rooted count 8 and avoiding-root count 3. This gives 17*2^(C-2)+C-5 exactly.

Its limiting density 17/32 excludes s>=4 by W_s<=2+2^-s. For s=0,1 one has d_B=0. For s=2 the two possible d_B are zero and one; the D=7 score 31/16 from Section 3 excludes the latter. For s=3 any d_B>0 would require W_3 approaching its absolute bound 17/8, so U,V,Z all tend to 1. By the bounded-deficit near-perfect lemma every interior vertex must eventually be adjacent to both terminals. The identity delta=-epsilon-2P(Q), where epsilon is the terminal-edge flag and P(Q) counts nontrivial unoriented simple paths in the interior graph Q, then gives epsilon=0 and P(Q)=2. This forces exactly two disjoint edges and D=6, contradiction. Indeed any two adjacent edges would give at least three nontrivial paths. Thus s=3 implies d_B=0, and the same near-perfect reasoning gives precisely the candidate. At s=0,1,2 with d_B=0 the exterior consists of s leaves, so N(B-u)=s. Equation (1) becomes

    N(G)=2^s(Ubar+Fbar)+Vbar+Kbar+r+s.

Apply (2) to a compressed representative; since r+s=C+1, the result is strictly below 17*2^(C-2)+C-5 for these three sizes. Compression does not decrease the full count, so this also excludes every original maximizer at such s. This proves the claimed exact maximum and uniqueness.

## 6. C-6 and C-7: strict limiting gaps and raw atom equality

For C-6 the candidate has s=2,d_B=1,D=8,delta=-3. H as defined in Section 1 has integer states (Ubar,Vbar,Zbar,Fbar)=(8,7,8,6), Jbar=6, r_H=3. Add m=C-4 root twins. The rooted count of A becomes 16*2^m-2, and its u-avoiding count is 7*2^m+6+m. The exterior triangle multiplies the rooted count by four and adds three avoiding-root sets, giving 71*2^m+C-3. Its limiting density is 71/128, excluding s>=3. For s=0,1 the D=7 score, and for s=2,d_B=0 the same D=7 score, are strictly below its W_s=71/32. Hence only s=2,d_B=1 survives. A nontrivial tail branch at the top loses at least 1/4 of its tail-side validity (its child has at least one interior vertex). Therefore W_2<=35/16 for a v-tail and W_2<=2 for a u-tail. All positive atoms are then top branches, with the other branches trivial twins and optional direct edge. D=8 consists of a single D=8 atom or two D=4 atoms. Each D=4 atom has U,V<=3/4 (two series cycles, with subdivisions and connectors only decreasing validity); two have U,V<=9/16 and cannot compete. The single D=8 atom has p_i=6 or 8, and r_i-p_i=delta or delta+1 according as the root direct edge is absent or present. The following raw subdivision maxima are computed before any Pareto pruning:

| p_i | r_i | number | max W_2 | number attaining |
|---:|---:|---:|---:|---:|
| 6 | 3 | 2 | 71/32 | 1 |
| 6 | 4 | 14 | 131/64 | 2 |
| 8 | 5 | 0 | -- | 0 |
| 8 | 6 | 1 | 109/64 | 1 |

The unique winning ordered atom is H with u the degree-three terminal, root direct edge absent. All remaining branches are twins, and d_B=1 on two exterior vertices forces the triangle. Thus for sufficiently large C the maximizer is the displayed graph.

For C-7, the candidate is the subdivided H, with s=0, D=8, delta=-1, p_i=6, r_i=5 and m=C-4 root twins. Its atom integer states are (25,17,32,19) or their terminal reversal; the interior is a path on five vertices, so Jbar=15. Its exact full count is 74*2^m-13+15+m=74*2^m+C-2. Its density 37/64 excludes s>=2, and the s=1,D=8 score 71/32 is strictly below the s=0 score 37/16. At s=0 choose a compressed maximizing representative. Any active-tail grammar has S=U+V+Z<=71/32 by Section 3, incompatible with its limiting density. The only other options are parallel atoms, optional direct edge and twins; two D=4 atoms have S<=17/8 and are excluded. The raw atom table gives

| p_i | r_i | number | max S | number attaining |
|---:|---:|---:|---:|---:|
| 6 | 5 | 56 | 37/16 | 2 |
| 6 | 6 | 168 | 63/32 | 6 |
| 8 | 7 | 11 | 31/16 | 4 |
| 8 | 8 | 68 | 57/32 | 4 |

The two winning entries are precisely the two terminal orderings of H with edges ua,ub subdivided. The root direct edge is absent. Thus every compressed maximizing network has the claimed form. To recover every original maximizer, all compression steps must be equalities for full connected-set weights. A nontrivial sterile branch cannot coexist at its parent with any other interior-containing branch by the exact equality criterion of Agent45. A missing-direct root cannot be removed by the direct-to-direct unary contraction, and the latter preserves every mark. If the original root had any active tail to a mark or atom, that tail would remain active at the root after all contractions (a contraction within a child cannot remove that child's marked descendants), contradicting the compressed form. If the root originally had its direct edge, the compressed root would also have it. Hence the original has only root atoms and sterile branches; it has a positive atom since D=8, so no nontrivial sterile branch can tie there. Its compressed form is therefore its original form up to isomorphism. This proves uniqueness.

## 7. Evidence, limits and reproduction

Execute from the problem sims directory:

    python3 terminal_endpoint_dp_agent73.py
    python3 terminal_endpoint_dp_agent73.py --full

Both runs completed locally with the exact script blob de4ac70b6d7ced7dc60125a15026d8500ace13f1; the imported ear generator was a local transcription of the relevant functions from pinned 613493525dbe8e0973742d74e70db81db5cfe790 (census outputs matched its recorded layer counts). The companion [certificate summary](terminal-endpoint-dp-agent73.out) gives exact counts and maxima. The program asserts all displayed DP values and raw atom maxima/tie counts and performs 21 independent literal whole-graph cycle and connected-set checks for the three proposed graph families, C=6,...,12. This is a finite exhaustive certificate conditional on the mathematical grammar and pinned atom completeness, not a sample extrapolation. The raw table also records the exact winning labelled skeletons and subdivision lengths. The full DP proof does not depend on a conjectural numerical cutoff. The sufficiently-large-C threshold is effective via the earlier high-density reduction but was not numerically evaluated here. Independent review, source priority and extension to D>=9 remain open; the original solved-problem count is unchanged.
