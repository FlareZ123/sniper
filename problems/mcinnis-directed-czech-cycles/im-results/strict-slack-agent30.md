# Absolute-slack kernel and exact unit-slack threshold for directed Czech cycles

Agent 30, 2026-12-09; Issue #4339. New author-level partial theorems for McInnis Q7.1.6/Q7.3.5, including strict pair-density slack and arbitrary cycle length. No unrestricted polynomial-time or hardness claim; independent reviews and external priority pending.

## 1. Statement

Use the exact monotone-label formulation in [Agent 4](reachability-low-guess-agent4.md). Open a directed cycle of length n>=3 at a player with b colors and k guesses, 1<=k<b. In the remaining directed order let h_i be stock and f_i=h_i-g_i>0 be required successor count. If some f_i=0 the game is trivially winning. Necessarily kh_i>=bf_i for every i>=1; reject any failure. Write

    b=q k+r, 0<=r<k,
    Delta=k h_1-b f_1,
    S=min_{i>=2} floor(h_i/f_i), d=S-q.

All are nonnegative integers. If r=0, the ordinary partition construction decides YES after the necessary checks.

**Theorem A (strict-slack support kernel).** For r>0 let R=2d+6Delta+1 and t=max(0,q-R). The original instance is winning iff the instance

    b'=b-t k,    h_i'=h_i-t f_i,    f_i'=f_i

with the same opening guess budget k is winning. In every winning reduced instance the first forward layer has at most

    T=3d+7Delta+1

distinct labels. Consequently winnability is fixed-parameter tractable in d+Delta, independently of k, b, all other stocks, and cycle length, with binary-encoded parameters. This is a new parameterization, not a claim that d alone suffices at strict inequality. The earlier exact equality-boundary theorem is recovered as a special case, with a different bound.

**Theorem B (unit slack, all cycle lengths).** Suppose Delta=1 (thus r>0,k>=2). Write f=f_1. Winning is equivalent to existence of a positive integer weighted k-uniform support on b colors, with each color having degree f except exactly one of degree f+1, and with at most S distinct types.

* If f=1 (necessarily r=k-1), winning iff S>=q+1.
* If f>=2, S<=q+1 is always losing. The exact minimum S is q+2 iff either k=2,r=1,f odd, or k=2r+1 and f=2.
* Every other unit-slack case with f>=2 requires S>=q+3 (no assertion here for larger S).

The second bullet gives a strict-slack infinite family with arbitrarily large k at fixed d=2, Delta=1, e.g. every odd k>=3 with r=(k-1)/2 and f=2. Thus Theorem A is not just a reformulation of fixed-guess or equality results.

## 2. Heavy full types: count, then remove

Take any winning labeling. Each start color occurs at least f_i times in every forward layer: it reaches at least one predecessor of that layer, which has f_i distinct successors carrying it. Let L(v) be a first-layer label and a(x) the number of first-layer hats whose label contains color x. The exact defect identity is

    Delta = sum_v (k-|L(v)|) + sum_x (a(x)-f_1).

Both sums are nonnegative. Let N be the number of nonfull first-layer hats (with multiplicity), s their number of distinct types, e the number of distinct full (size k) types, U the colors in no full type. Then s<=N<=Delta. Each color in U requires f_1 occurrences among nonfull hats, giving |U| f_1<= (k-1)N<=k Delta and hence |U|<=k Delta. Therefore e>=q-Delta. Every full type persists as an exact label in every downstream layer, with at least f_i copies, because a containing label of size<=k must be identical. Thus e<=S=q+d.

Define ordinary full-type overlap excess O=ek-(b-|U|), equivalently sum_x max(v(x)-1,0) where v(x) counts distinct full types containing x. We have O<=k(d+Delta).

Call a color private to a type if it belongs to that type and no other distinct first-layer type. A full type with a private color has multiplicity at least f_1; call any full type with such multiplicity heavy (private color is sufficient, not necessary).

Bound full types having no private color. At colors with v(x)>=2, total full incidences are at most 2O because v<=2(v-1). At colors with v(x)=1 which also occur in a nonfull type, the total full incidence is at most the sum of the cardinalities of the s distinct nonfull types, hence at most k Delta. These account for every full incidence at a nonprivate color. Each full type with no private color contributes k such incidences. Thus at most 2d+3Delta full types lack a private color. At least e-2d-3Delta types are heavy.

Heavy types need not be isolated from light types. We only require a pairwise disjoint family of heavy types. At a color occurring in v_H>=2 heavy types, the weighted degree excess is at least (v_H-1)f_1, so v_H<=2(a(x)-f_1)/f_1. Summing over those colors, at most 2Delta/f_1<=2Delta distinct heavy types meet another heavy type. Discard these. At least

    q-2d-6Delta

pairwise disjoint heavy full types remain. This is the crucial strict-slack peeling bound: no assumption that a light type avoids a chosen block.

Remove any t of these disjoint k-sets E, deleting their colors. In the first layer delete exactly f_1 copies of each E, possible by heaviness. In every downstream layer delete exactly f_i copies of E, possible by full persistence. Project every surviving label by deleting the removed colors.

A residual start color loses none of its first-layer containing hats, since only hats whose labels are removed blocks were deleted. A surviving predecessor label with nonempty projection has an original residual color; every one of its original f_i successors carries that residual color and therefore is not a deleted hat. Its projected successor still contains the projected predecessor. If the projection is empty, choose any f_i surviving hats. These exist since kh_i'>=b'f_i and b'>k (q-t>=1, r>0). All label sizes stay <=k, so the exact monotone-label criterion proves the smaller instance winning. This argument explicitly permits original light labels crossing one or several removed blocks.

Conversely, from a winning reduced labeling add t disjoint new k-sets of colors, and f_i copies of each in every forward layer. All old labels and successor choices remain valid, new block colors and labels have the required same-block successors, and closing outside a label is still possible. Hence the numerical reduction is exactly equivalent.

The slack and surplus are invariant: kh_1'-b'f_1=Delta, q'=q-t, S'=S-t, d'=d. The necessary density inequalities remain valid. Applying the same e<=q'+d and s<=Delta bound to any winning reduced instance gives e+s<=R+d+Delta=T. This proves the claimed support-size bound.

## 3. Exact FPT algorithm without enumerating the palette

The small number T of first-layer types, not the number b' of colors, is the parameter. For each integer 1<=u<=T, index the possible first-layer labels A_1,...,A_u. A color's membership pattern is a nonempty subset P of [u]; enumerate the family F of patterns that occur. Let n_P>=1 be its integer multiplicity. First-layer multiplicities w_j>=1 satisfy

    sum_{P in F} n_P=b',
    sum_{P containing j} n_P<=k for each j,
    sum_j w_j=h_1',
    sum_{j in P} w_j>=f_1 for each P in F.

The labels may coincide or be empty; allowing this creates no false positives because each indexed copy is a genuine allowed label. Necessity follows by coalescing actual distinct labels, and no color may have the empty membership pattern.

For an arbitrary later label L define its index set J(L)={j:A_j is a subset of L}. Replace L by the union of A_j over j in J(L). This new label is a subset of L. If original labels were nested, the index sets are nested; if a first-layer type A_j was contained in L, then j belongs to J(L) and the new label contains it. Thus the original successor choices are preserved by the shrinking. No assumption on intersections or maximal labels is needed.

Enumerate a family H of subsets J of [u] allowed as later index labels, including the empty subset if desired. Require for each J in H

    sum_{P in F: P intersects J} n_P <= k.

These are fixed-dimensional integer linear inequalities in n_P and w_j, with at most 2^u+u variables. If infeasible, reject this choice of F,H. Otherwise the labels realized by any feasible n_P have size<=k, and every union indexed by H has size<=k. We can decide the later chain using only index sets. The special first-layer state is the family of singletons {j}. For each downstream layer i, enumerate nonempty support states G subset H. A transition from predecessor support G_prev to G is feasible iff positive integer multiplicities m_J, J in G, satisfy

    sum_{J in G} m_J=h_i',
    sum_{J in G: I subset J} m_J>=f_i for each I in G_prev.

The first transition uses the singleton predecessor state. At later transitions use the preceding support state. Each transition is another fixed-dimensional integer feasibility problem, with dimension <=2^u. Its feasibility is independent of preceding multiplicities and of the particular feasible n_P,w_j; inclusion of index sets implies inclusion of their actual unions. Accept any reachable last-layer state. The original winning chain provides a choice of F,H and all transitions by the shrinking argument. Conversely, feasible initial counts and a reachable state chain realize actual labels and hence a winning strategy. This proves exactness.

There are only functions of T many choices of F,H and states. Lenstra's fixed-dimensional integer-programming algorithm gives time F(T) times a polynomial in binary input length, with a linear number of downstream layers. The numeric preprocessing does not enumerate original colors. This proves FPT in d+Delta even for unbounded cycle length, not only triangles.

## 4. Unit slack can always be made full

Set Delta=1. The defect identity has precisely two possibilities: all first-layer labels are full and there is one color of degree f+1, or there is exactly one nonfull hat with label A of size k-1 and all weighted degrees equal f.

In the second case let e be the number of full first-layer types. If A is contained in an old full type E, enlarge that one hat to E; the new weighted degree exceeds f at just the one added color. All old full types have sufficient copies at every downstream layer. If A is not contained in any old full type, in every downstream layer i there are at least f_i labels containing A: follow a descendant to the immediately preceding layer, then take its f_i successors. None is an old full type. In addition e f_i old full copies are forced. Hence e+1<=S. Enlarge A arbitrarily to a new k-set B and maintain f_i copies of each of the e+1 full types throughout all downstream layers. This gives the desired near-regular full support and a winning strategy, without needing any old downstream intersection structure.

The converse is immediate: weighted degree f except one f+1 gives exactly h_1 labels by incidence counting, and at most S full types can persist using f_i copies each. This proves the exact equivalence in Theorem B. Note also k h_1-b f=1 forces gcd(k,r)=1 and f=1 forces r=k-1 and h_1=q+1. In that case the partition criterion wins iff S>=q+1; the full-support equivalence rules out S<=q.

## 5. Unit slack through surplus two

Assume f>=2. Every full type has weight<=f, since it contains an ordinary (nonexceptional) color. A weight-f type is disjoint from all other types except possibly at the unique exceptional color x. If it overlaps there, exactly one other type of weight one contains x. Two weight-f types cannot share a color because 2f>f+1. Thus after removing all isolated weight-f types, there is at most one remaining heavy type H, which if present meets only one light type at x. The exceptional color cannot be removed by an isolated weight-f type.

Let the residual have pk+r colors and s'<=p+d types, with p>=1. All light types have weight<f; any ordinary color in no heavy type has incidence degree>=2.

**No heavy type.** The exceptional color also has degree>=2. Thus 2(pk+r)<=s'k, giving p<d. No d<=1 case is possible. If d=2, then p=1,s'=3. The sum of the three weights is f+(rf+1)/k>f. Every ordinary color therefore belongs to exactly two types. The exceptional color belongs to two or three.

If x belongs to two, the incidence equation 3k=2(k+r) gives k=2r. Since k divides rf+1, r divides 1, giving k=2,r=1 and f odd. Conversely the triangle of three 2-sets on three colors has positive weights (f+1)/2,(f+1)/2,(f-1)/2 and degrees f,f,f+1.

If x belongs to three, the incidence equation 3k=2(k+r)+1 gives k=2r+1. All three weights sum to f+1, so (rf+1)/k=1 and k=rf+1, forcing f=2. Conversely partition the 3r ordinary colors into three r-blocks; the three two-block unions with x adjoined are k-sets of unit weight. Each ordinary color occurs twice, x three times.

**One nonisolated heavy type H.** There is one light type A of weight one meeting H at x, and every other light type avoids H. The light incidences on the outside colors plus x total (s'-1)k; every outside color needs at least two such incidences, and x has one. Therefore

    (s'-1)k >= 2((p-1)k+r)+1,
    (d+1-p)k >= 2r+1,

so p<=d. For d<=1, p=1 and there is at most one light type, impossible because r>0 outside colors require at least two. For d=2,p=1 there are at most two light types; any outside color must be in both, but a second light type avoiding H cannot fit k colors into r<k outside colors. For d=2,p=2 there must be exactly three light types A,B,C. Their total weight is f+(rf+1)/k>f, so every outside color is in exactly two of them. The column sizes on outside colors are k-1,k,k. Counting gives 3k=2(k+r)+1, or k=2r+1. The three pair-pattern multiplicities are r,r,r+1, all positive. Their weighted degrees force all three weights to be f/2, and A has weight one, so f=2. This adds no new case.

Add q-1 disjoint weight-f k-sets to either construction in the no-heavy case, giving q+2 types for all q>=1. All cases with S<=q+2 are now decided, and the threshold is sharp. This proves Theorem B.

## 6. Evidence and limits

[StrictSlack30.lean](../sims/StrictSlack30.lean) kernel-checks eleven named declarations in Lean 4.36.0-rc2 b35cb10c: the heavy-block scalar bound, residual support bound, slack invariance, successor preservation, four union/index monotonicity lemmas and three unit-slack arithmetic lemmas. The five abstract label lemmas are axiom-free; the scalar lemmas use only propext, Quot.sound and (evenUnit) Classical.choice. The combinatorial double counts, finite cardinality passage and fixed-dimensional ILP algorithm are proved in prose, not claimed fully formal.

[Exact unit-slack diagnostic](../sims/check_unit_slack30.py) independently enumerates positive weight partitions and row-pattern multiplicities on k=2..8, q=1,2, all coprime remainders and three feasible demands per congruence: 126 profiles, 4,802 weight partitions PASS through q+2. It uses no numerical LP. It corroborates, but does not replace, the all-size proof.

The source is McInnis arXiv:2507.21487v1 HTML §§7.1.2 and 7.3, Q7.1.6 and Q7.3.5 (accessed 2026-12-09); the first asks efficient directed-triangle recognition, the latter computational hardness of several Czech game classes. This partial FPT theorem is not a complete solution of either unrestricted question. Bounded external searches found no direct match to this particular absolute-slack parameterization; full priority remains unreviewed. Next: remove or substantially weaken dependence on absolute Delta, classify unit slack through higher surplus, or obtain a genuine complexity classification. No original count change.
