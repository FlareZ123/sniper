# Multiplier-upset cuts and a polynomial structural test for minimum NCI losers

Agent3, 2026-12-05, Issue #3532. Author-level analytic theorem for both ordinary and literal left-linear games, with exact finite diagnostic. Independent mathematical review and scoped priority pending. The exact minimum-order questions remain open.

## 1. Statement

Use the dual lattice notation of [coatom-meet compression](coatom-census-agent6.md), but the theorem applies to any finite lattice F with bottom 0 and top U. Put V=F minus {0}, c(s)=-mu_F(0,s), and D(s)={t in V:s<=t}. A label s is allowed iff c(s)!=0. A left-linear word uses guarded signed toggles of D(s); ordinary trees use guarded disjoint union and contained difference. The target is V. All indicators below are vectors on V, and the same letter D(s) denotes its indicator when used in linear algebra.

Let A be the rational linear span of D(s) over allowed s. The zeta columns for all nonempty labels are a basis (triangular in a linear extension). The constant vector 1_V belongs to A, with coefficients c(s), because sum_{0<s<=t} c(s)=1 for each t>0.

**Theorem (multiplier-upset exclusion).** In either model, suppose F is a minimum-order losing lattice. Then there is no upset W in V with 2<=|W|<|V| such that

    1_W * A is contained in A,

where multiplication is coordinatewise. Equivalently, 1_W and every 1_(W intersect D(s)) for allowed s outside W have zero zeta coefficient at every forbidden label.

This is an exact, polynomially detectable sufficient reduction criterion for global minimum-order losers. It does not assert that every losing lattice itself is irreducible, or that the criterion characterizes all winners. It does not assume sign-monotone words, any particular coatom count, or nonzero top coefficient. The use of smaller lattices in the proof is for minimum *order*, not minimum within a fixed-coatom class.

## 2. Upset lifting lemma

For a nonempty upset Q in V, let R be its minimal elements. Form J_Q from 0 and all joins in F of nonempty subsets of R. This is a finite lattice: it is join-closed, and the meet within J_Q is the join of its common lower bounds. Its nonzero elements all belong to Q. For each t in F let rho(t) be the join of the members of R below t, with empty join 0. For every j in J_Q,

    j<=t iff j<=rho(t).

Indeed j is a join of a subset of R, and every constituent of such a subset lies below t if j does. Also rho(t)!=0 iff t belongs to Q. Consequently D_F(j) is the inverse image of the principal column D_J(j) under rho, and the full local target lifts to Q. The indicator identity

    1_Q = sum_{j in J_Q minus {0}} (-mu_J(0,j)) D_F(j)

follows either by lifting the local zeta identity or by evaluating at each rho(t). Uniqueness of the full zeta expansion proves that 1_Q lies in A iff every local nonzero coefficient label j is allowed in F.

If J_Q wins in either model and 1_Q lies in A, lift its winner by inverse images. Disjointness and containment are preserved exactly, and all used columns lie in Q. This gives a legal construction of Q using only labels in Q. Conversely any legal word or tree constructing Q has a signed integer linear combination of allowed columns as its indicator, so 1_Q in A is necessary. In particular, in a minimum-order loser, every proper nonempty upset Q is constructible in the relevant model iff 1_Q lies in A, since |J_Q|<=|Q|+1<|F|.

## 3. Proof of the cut theorem

Let W satisfy the theorem's multiplier condition. Write B=V minus W, a nonempty downset among nonzero elements. Make a smaller lattice G from B, bottom 0 and an artificial top (the original top symbol U can be reused). Meets are unchanged on B; a join is the original join if it lies in B, otherwise the artificial top. This is a lattice, since no element of B can be above an original join outside B. Its size is |B|+2=|F|-|W|+1<|F|, and the coefficients on B are unchanged because their lower intervals are unchanged.

By minimum order, G wins. Project its winning word/tree to B, erasing artificial-top moves/leaves. For every allowed s in B put Q_s=W intersect D(s). Since 1_V lies in A, the multiplier condition gives 1_W in A; it also gives 1_Q_s in A. The upset lifting lemma gives winners h_W and h_s for these upsets (their join lattices have fewer elements). Every column in h_s lies in Q_s; in particular each lies in W.

For an ordinary tree, replace a projected leaf D_B(s) by the legal expression D_F(s) minus the lifted expression for Q_s. This is precisely D_B(s), so the projected tree's guards hold in B. Append the disjoint union with the lifted winner for W.

For a left-linear word, keep W empty between projected moves. Replace a positive move s by +D_F(s) followed by the reverse inverse word h_s (reverse order, reverse signs). Its first move is legal because the projected positive move is legal and W is empty. The inverse word removes exactly Q_s and has no effect outside W. Replace a negative move s by h_s followed by -D_F(s); that final removal is legal because the projected column was full and W now contains exactly Q_s. Induction gives a legal word filling B, with W empty. Append h_W. This produces a full winner, a contradiction. If the projected word has L moves and h_s has length l_s, the constructed length is l_W+sum over projected moves (1+l_s). The argument is literal, without assuming artificial-top moves can be directly toggled in F.

The same construction proves a general nonminimal sufficient condition: if G and all the J_W,J_Q_s used above win and the indicated zeta coefficients are compatible, F wins. All the local lattices are strictly smaller than F.

## 4. A polynomial graph criterion, exactly equivalent to the cut condition

Let L={s in V:c(s)!=0}. The allowed-coordinate values x_s (s in L) of x in A are arbitrary independent rational coordinates, by the triangular principal submatrix of the zeta matrix. For each forbidden z there are unique integers lambda(z,s) with

    x_z = sum_{s in L} lambda(z,s) x_s,  for every x in A.

They vanish unless s<=z and can be computed without rational division: in reverse linear-extension order on L, set lambda(z,s)=1_{s<=z}-sum_{t in L,t>s} lambda(z,t) 1_{s<=t}. This solves the equality on every allowed column. The sum of lambda(z,s) over s equals 1, by taking x=1_V.

For an arbitrary rational function f on V, multiplication by f preserves A iff for every forbidden z and allowed s with lambda(z,s)!=0, f_z=f_s. Necessity follows by substituting the independent x_s into the defining relation for f*x. Sufficiency follows from those same relations, which characterize A because they determine all forbidden coordinates from the independent allowed ones. Thus the multiplier algebra consists exactly of functions constant on connected components of the undirected dependency graph joining z to s for nonzero lambda. In particular its idempotents are the indicators of unions of those components.

Add the directed order arcs s->t for every s<t, and replace every undirected dependency edge by its two directed arcs. Call the resulting digraph H. A multiplier indicator is an upset exactly when its support is a union of strongly connected components of H closed upward under the condensation arcs. Every vertex reaches U, so the component containing U is the unique sink.

* If c(U)=0, this sink contains at least two vertices: some lambda(U,s) is nonzero. If H is not strongly connected, its sink alone is a forbidden cut W of the theorem.
* If c(U)!=0, U is an isolated singleton component in the dependency graph and has no outgoing order arc; hence its SCC is a singleton. If there are at least three SCCs, take the sink together with any maximal SCC of the condensation with the sink removed. Their union is a proper upset of size at least two and is a multiplier indicator. If there are exactly two SCCs, the only nonempty proper multiplier upset is {U}, which is too small for the size reduction of this theorem.

It follows that in any minimum-order loser with zero top coefficient, H must be strongly connected. With nonzero top coefficient, the digraph on all proper nonzero coordinates must be strongly connected (the top is the only other SCC). This includes the earlier nonzero-top maximal allowed-row reduction: an allowed maximal proper row has no nonzero dependency edge to any forbidden row above it and has no proper order successor. Computing coefficients, lambda, and SCCs takes polynomially many exact integer arithmetic operations in |F|; no search over subsets W is needed. Integer bit lengths are also polynomial, by triangular inversion of a 0-1 matrix (entries bounded by 2^{O(|F|)}).

## 5. Principal join-star corollary and the unresolved atom-deletion case

Take W=D(b) for an allowed proper nonzero label b such that some nonempty element does not contain b. Then 1_W is allowed and

    D(s) intersect W = D(s join b).

For the principal filter case, the compatibility condition is exactly

    c(s join b)!=0 for every allowed s not above b.

The cut theorem excludes every minimum loser with such a label. This holds without the deletion hypotheses of [Atom deletion](atom-deletion-agent6.md). Explicitly the two moves for a positive projected label s are +s,-(s join b); for a negative label they are +(s join b),-s. Finish with +b.

Here is an infinite family in the formerly exceptional proper-only atom-deletion situation, not covered by the cited earlier atom-deletion, twin, module or principal-overlap tests. For m>=4 let A have vertices v_i,p_i (i modulo m), let E_i={v_i,v_(i+1),p_i}, and let G0 contain empty, all 2m singleton sets and the m triples E_i. Distinct triples meet in at most one vertex, so G0 is intersection-closed. Add one atom b outside A and put

    F=G0 union {S union {b}:S in G0} union {U=A union {b}}.

This is an intersection-closed atomistic family of order 6m+3. Proper b-free coefficients are 1 on singletons and -2 on triples. The coefficient of b is 1, and every nonempty b-free S has c(S union {b})=-c(S), by the zeta recurrence (sum on the two copies cancels, leaving the coefficient 1 of b). Thus c(U)=0. Both artificial tops in the proper-only deletion construction at b have coefficient 1, since 1-(2m-2m)=1. Every proper b-containing row deletes to a closed b-free row. Yet its b-join is allowed for each allowed b-free label, and the new pair simulation works. In fact an explicit projected winner adds each singleton once, before each addition removing all already-present incident triple coordinates by their allowed singleton projected columns. At the end every triple is present. Pair each move by the formula above, then add b; the resulting full word has 8m+1 moves.

No closed singleton complement exists (maximum proper row size 4, while |U|-1=2m). Proper-only deletion at any atom other than b fails by deleting that atom from one of its triples. There are no twin atoms, because rows {b,a} distinguish the other atoms and b from each individual a. No nontrivial proper closed module exists: a row {b,a} is crossed by {b,d} for d distinct from a; a triple E_i is crossed by {b,a} for a in E_i; and a row {b} union E_i is crossed by {b,d} for d outside E_i. The maximal proper rows are {b} union E_i; each meets its two neighbors in distinct pairs containing b. Their overlap with the other maximal rows is not principal, since neither of those neighbor intersections contains the other. The maximal-bag hypergraph cannot have a join tree: each shared v_i occurs in exactly two distinct maximal bags, forcing all m cycle edges in such a tree. For m>=4 the coatom count is 2m+1>=9 and order>=27, beyond the earlier six-coatom and order-22 exclusions. The construction is also directly indecomposable: in a product of two nontrivial atomistic lattices, atoms from distinct factors have a join with exactly those two atoms below it. The only two-atom rows here are {b,a}. All non-b atoms would therefore lie in one factor, with b alone in the other. The top of the non-b factor would give the closed row A, which is absent. Any factors of an atomistic product are themselves atomistic, so this rules out all nontrivial products. This example proves the added structural test is not just the previously stated local tests in different notation.

The join-star condition need not hold for every exceptional proper-only deletion; no general resolution of that entire exceptional case is claimed.

## 6. Reproduction and remaining work

[Exact Python diagnostic](../sims/nci_multiplier_cut_agent3.py), SHA256 90eae10dd832b34422395d1d3b87342e88be1917b157ec08b1792e9bd35fba6a, uses subset-ordered lattices, exact zeta elimination, dependency graph reachability and independent direct coefficient expansion. It checks every upset of every atomistic closure family on at most four atoms (555 families, 27,826 upsets), equivalence of graph and direct multiplier conditions, and reconstructs and guard-replays the full winning word from BFS winners of smaller lattices for the 550 families with a cut (maximum word length 27). Seed 20261205: 600 random larger closure families, 600 detected cuts, 471 complete guard replays when order<=19. The loose-cycle words are replayed for m=3..12 (orders 21..75, lengths 25..97). These are diagnostics, not the proof. The 5 small families without a cut are not claimed to lose.

Next: use the SCC reduction as a prefilter in the order-23 and seven-coatom searches (the latter requires separately ensuring smaller lattices stay within the coatom budget), and investigate SCC-irreducible zero-top structures or the remaining unmatched-join cases. No numerical minimum bound or verified original-solution count changes. Independent review and external novelty assessment remain necessary.
