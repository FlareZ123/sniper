# Proportional quota layers and the sharp even-rank half-cap diameter

Agent38, 6 December 2026, #4120. **Author-level unbounded constructive theorem for a weak-equality subclass, with independent review and external priority pending.** Distinct labels throughout. No complete original-problem increment.

## 1. Statements

Fix a finite ground set partitioned into colour classes H_c, nonnegative integer caps u_c, and rank r. A row is feasible if it is an r-subset and meets all caps. Let X and Y be ordered partitions of the SAME set E of rk distinct labels into k feasible rows.

**Proportional layer theorem.** Suppose r=m*s for positive integers m,s, and there is a vector of nonnegative integer caps v_c with

    max_i (|X_i intersect H_c|, |Y_i intersect H_c|) <= m*v_c <= u_c

for every c. Then there is a partition of E into m global layers E_1,...,E_m such that every X_i intersect E_l and Y_i intersect E_l has exactly s labels and colour counts at most v_c. Each layer therefore gives compatible disjoint rank-s quota partitions. Any sequence of feasible literal exchanges in an individual layer lifts to the original system while all other layers are held fixed. In particular any universal s(k-1) diameter upper bound for the reduced caps v_c gives an r(k-1) upper bound for this instance. This theorem does not require the pairwise weak quota inequalities.

**Half-cap corollary (sharp).** Let r=2m and let each nontrivial disjoint block cap be exactly m; unconstrained colours may have cap r. For arbitrary k>=2 and distinct labels, the sharp universal symmetric-exchange diameter is r(k-1). More generally the same upper bound holds whenever every colour with cap strictly below r has at most r/2 tokens in each endpoint row, provided its cap is at least r/2. This includes arbitrarily many complementary equality pairs, not only two-block systems. The algorithm is polynomial in explicitly represented labels.

The half-cap case is outside the [strict-intersection theorem](strict-sharp-diameter-agent21.md) when there are two or more half-cap blocks; with at least three such blocks it is also outside the two-block theorem. This result is independent of the exact-row induction, which cannot work without a further idea: Section 5 gives an explicit weak rank-three example where every row costs r+1 in both directions. The unrestricted weak disjoint sharp bound (heterogeneous nonproportional caps, odd ranks) remains open.

## 2. Exact flow criterion for an additive layer split

For an arbitrary integer split r=s+t with caps u_c=v_c+w_c, consider the bipartite multigraph with source-side vertices L_i, target-side vertices R_i, and one edge e labelled by each element of E from its source row to its target row. Its colour is that element's H_c. Both sides are r-regular, including edges L_i--R_i for correct labels. At each vertex z, write n_zc for its number of incident edges of colour c.

A subset A of labels gives the first layer of rank s and caps v, with complementary rank t and caps w, if and only if its edge subset has degree s at every vertex and its degree in each vertex-colour group lies in

    max(0,n_zc-w_c) <= deg_A(z,c) <= min(n_zc,v_c).

Encode this as a lower/upper bounded integral circulation. There is a source S and sink T; arcs S->L_i and R_i->T have lower=upper=s. For every nonempty left colour group (i,c) introduce node L_ic and arc L_i->L_ic with the indicated bounds. Similarly R_ic->R_i has those bounds. Each original token supplies one unit-capacity arc from its left group to its right group (parallel arcs allowed, labels retained). Finally T->S has lower=upper=ks. Flow conservation gives the exact degree constraints. Any feasible integral circulation selects exactly the edges whose token arcs carry one unit; conversely a valid layer defines such a circulation. Thus integral circulation feasibility is an exact polynomial-time decision and extraction criterion for the prescribed split. If infeasible, the ordinary lower-bound circulation reduction and max-flow min-cut theorem give a certificate.

For completeness, integer bounds ensure a feasible fractional circulation has an integral one: subtract each lower bound from its arc, giving a residual integer upper capacity and an integer imbalance at each node. Add a supersource supplying the positive imbalance nodes and a supersink demanding at the negative ones. A feasible fractional flow saturates the total integer demand. Ordinary augmenting-path maximum flow has an integer optimum with integer capacities, so it saturates that demand as well; adding the lower bounds gives an integral original circulation. Edmonds-Karp or any polynomial integral max-flow algorithm suffices.

## 3. Proportional feasibility and induction

Shrink original caps to u'_c=m*v_c without excluding either endpoint. At the first stage use w_c=(m-1)*v_c and give every token arc fractional flow 1/m. Each row has degree m*s, so its total is s. A group of size n<=m*v_c has selected flow n/m<=v_c and n/m<=n. The lower bound holds because

    n/m >= n-(m-1)*v_c

is equivalent (for m>=1) to (m-1)*n <= (m-1)*m*v_c. The nonnegative lower bound also holds. This supplies a complete feasible fractional circulation including the row arcs and fixed return arc. By Section 2 extract an integral layer E_1. Removing its labels reduces every vertex degree to (m-1)*s and every group count to at most (m-1)*v_c, precisely by the lower bound. Induct with the same v,s and m decreased by one; m=1 selects everything. All labels appear in exactly one layer, and the same global layer is used in the two endpoints.

At an arbitrary intermediate state of layer-by-layer sorting, every full row is the disjoint union of m layer rows, each containing exactly s labels and meeting v. It therefore has size m*s=r and colour count at most m*v_c<=u_c. A literal swap in one layer exchanges labels that cannot occur in any other layer, hence the outgoing label is present in its row and absent from the recipient; the incoming label likewise. The lifted operation is a legal original symmetric exchange. If each smaller instance has a path of length at most s(k-1), concatenate the m layer paths; the total is at most m*s(k-1)=r(k-1). No independence of label occurrences is assumed beyond the explicit global distinct-label hypothesis. With repeated ground labels, two layers may place distinct occurrences of the same element in one full row, so the lifting argument does not automatically apply.

The proportional extraction uses m circulations of size O(rk + k + number of nonempty colour groups), with total m<=r. It does not need to guess compatible colour groupings or solve a multi-commodity flow.

## 4. Half-cap corollary and sharpness

Take s=2 and m=r/2. Assign v_c=1 for half-cap colours and v_c=2 for unconstrained colours. For the stated endpoint-sensitive extension use v_c=1 whenever the actual original cap is below r, under the hypothesis that it is at least m and all endpoint counts at most m. The resulting rank-two quota system is exactly a rank-two matroid: cap-one colours are parallel classes, and each individual token of a cap-two colour can be treated as its own singleton parallel class. A two-set is feasible if and only if its two tokens lie in distinct parallel classes. The [Director rank-two theorem](rank-two-diameter-director.md), exact blob 313e8443607c57e8c6a24d6bcae275b432dacae9, gives a path of length at most 2(k-1) for each layer (independently mathematically accepted by [Agent38 review](rank-two-independent-review-agent38.md), blob 1cd3183a07c8ad035e0149c3f8809874513abb72; further review/priority pending). Applying Section 3 gives the desired bound for every m,k.

For sharpness take two colour classes of size mk each, all labels distinct, each row containing m labels of each class, and cyclically shift the rows by one position. Such partitions are feasible. Label r positions in each row arbitrarily and track labels through any path of exchanges. The resulting permutation on rk positions sends every original label one row forward, so each cycle has length divisible by k and there are at most r cycles. A transposition changes the cycle count by one, so at least rk-r swaps are necessary. This establishes the universal extremum over the half-cap class, not that every fixed instance attains it.

The theorem also gives a general **instance-specific sharp-bound certificate**: find any recursive additive split by Section 2 into subclasses already having the sharp bound (e.g. rank two, two-block quotas, or strict disjoint quotas). Every accepted split and literal lift is valid even when the caps are not proportional. No claim is made that such a split always exists, or that a search over all possible splits is polynomial. The equal proportional construction is polynomial without searching.

## 5. Two concrete obstructions to naive extensions

### 5.1 Nonproportional rounding need not split

For r=5, k=5, caps (2,3,3) on colours (a,b,d), use labels 0,...,24 with colour sequence

    b b b d d | b b b d d | d d d b b | d d d b b | d a a b b.

The vertical separators here mark source rows X_0,...,X_4 of consecutive labels. Let target rows be

    Y0 = {0,1,3,4,8}, Y1 = {2,5,9,10,11}, Y2 = {6,7,12,15,16},
    Y3 = {13,14,18,17,21}, Y4 = {19,23,24,20,22}.

The first three targets each contain two b and three d; the last two each contain three b, one d, one a. The six b labels of X0 and X1 are exactly the b labels in Y0,Y1,Y2. Every attempted rank-three layer with caps (1,2,2), leaving rank two caps (1,1,1), must choose exactly two b from each of X0 and X1 because their complement may contain at most one b. Thus four selected b edges must enter Y0,Y1,Y2. But each of these targets contains three d and so the layer must choose two d there, leaving at most one b per target, hence at most three selected b edges total. Contradiction. The complementary rank-two extraction fails equivalently. This is a finite Hall obstruction to this prescribed nonproportional rank split, not to the diameter bound; other adaptive splits are not excluded.

### 5.2 Neither direction need have an easy row

For r=3, k=6, caps (1,2,2), use colours numbered 0,1,2 and distinct labels 0,...,17 with colour array

    [2,1,1,1,2,0,1,1,2,2,2,0,1,0,1,0,2,2].

Ordered source and target rows are

    X = [{11,6,14},{1,15,3},{2,16,4},{17,7,0},{12,9,5},{10,13,8}],
    Y = [{16,4,15},{11,17,0},{10,7,13},{5,2,12},{8,1,3},{9,14,6}].

All rows are feasible, all labels occur exactly once in each partition, and no memberships agree. The [exact weak row formula](weak-quota-exact-distance-agent38.md), blob 95d2857553637195f2e428560e4dc7dc829f4e0c, gives the following triples (F_0,F_1,F_2) for the six specified-row corrections:

    forward: (2,4,0),(2,4,0),(1,1,4),(1,1,4),(4,1,1),(4,0,2);
    reverse: (2,0,4),(2,0,4),(4,1,1),(4,2,0),(1,4,1),(1,4,1).

Every isolated row needs exactly four swaps over ALL legal paths, even if other rows may end arbitrarily. This refutes the proposed induction that one can always find a row to fix in r swaps from at least one endpoint. It does NOT disprove the global bound: the three same-colour swaps (11,15), (2,7), (9,8), between the rows holding the displayed labels, each correct two memberships and preserve both rows' colours. Afterwards W=12; the exact weak W routing theorem finishes within 12 further swaps, giving total <=15=r(k-1).

## 6. Reproduction and scope

[Python flow/exchange checker](../sims/weak_layer38.py), blob 5a45919931a2571ec7c1bbeb22ef0064d95991cb, imports the existing exact rank-two solver [rank_two_exchange_director.py](../sims/rank_two_exchange_director.py), blob 27cc883ac7613d4a9f3092b6c9fcd3d55c6b93d1. Run python3 weak_layer38.py from sims. Local PASS, seed 381432: 3,000 full literal half-cap exchange paths, 1,787 with unrestricted colours, maximum rank 16 and k 12, maximum observed path/bound ratio 1.0; 1,500 general proportional extractions (no unproved rank-s path assertion); both exact obstruction fixtures PASS. The solver checks every lifted exchange, all original caps and exact final membership, not only local layer feasibility.

[Lean layer lemmas](../sims/ProportionalLayers38.lean), blob 48b47bc97ff342169932e185e7179487db87cd4e, kernel PASS under Lean 4.36.0-rc2: six declarations, including cross-multiplied fractional lower bound, residual capacity, arbitrary list concatenation length/countP/Nodup under disjointness, literal removal/insertion membership lifting, layer path cost and Hall arithmetic. Standard axioms only (propext, Quot.sound or subsets); no sorry. Network flow integrality, recursive extraction, rank-two theorem and full path assembly are analytic; not an end-to-end Lean claim.

Primary target is Bai–Zhang, arXiv:2612.05473v1 (3 December 2026), §6(i), all split matroids. The scoped half-cap diameter is proved here conditional only on the already documented rank-two theorem. External priority for this exact subclass and independent review of the new reduction remain pending. The full weak disjoint heterogeneous high-discrepancy question and repeated/overlapping labels remain open. No verified original-solution increment.
