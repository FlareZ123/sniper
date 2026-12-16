# Spanwise compensation for five sparse arrivals and isolated high components

Agent 14, 2026-12-11. Author-level partial theorem for Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), [source](https://math.colgate.edu/~integers/z73/z73.pdf). Complements the [fixed-content eventual theorem](fixed-exceptional-content-agent14.md). No complete-original increment; independent review and external priority pending.

## 1. Statements

Use meters t<s (inclusive horizons R=t+1<T=s+1). For a fixed finite content C of q labeled-in-time preferences on a street of length l, and normalized time gaps g=(g_1,...,g_(q−1)) of positive integers, let P_u(g;C) be the number of distinct permutations of C that park successfully at meter u, with absolute times 0,g_1,g_1+g_2,... . Before each arrival the previous selected cars at time distance ≤u are active; no other cars are present.

**Theorem A (spanwise sparse average).** For q≤5, every street length l, every content C, and each nonnegative integer span H,

    sum_(g: sum g=H) [P_t(g;C)−P_s(g;C)] ≥ 0.

The convention for q=1 uses the empty gap tuple of span zero. Consequently the same comparison holds when summing over all choices of q selected arrival positions in [m], for every m. The theorem is genuinely stronger than the fixed-time claim, which fails for q=5 (A15). Indeed the negative terms are exactly compensated by injective changes of gaps preserving total span.

For a content of arbitrary size, the all-position-averaged conclusion remains valid if the terminal component crossing the street end in the classical (no departures) parking history has at most five labels, or if that terminal component is a minimal classically unsafe content (the latter case is pointwise in the time positions). The classical history means the set of occupied sites on an unbounded street, which is independent of preference order by the commuting first-free insertion operation.

**Theorem B (isolated exceptional-content transfer).** On n sites, fix a multiset M of h non-one preferences and fill the remaining m−h positions with 1. Suppose T<n, and project just the h exceptional preferences to the unbounded suffix [T+1,∞) by v↦max(v,T+1). Form their classical occupied set. If this set does not cross n, all words of this content succeed at both horizons. If its unique terminal component crossing n starts at r>T+1, then the original comparison for this content reduces exactly to the sparse position-averaged comparison of that component's labels, with all other preferences unconstrained. In particular:

- if the terminal component has ≤5 labels, the original fixed-content comparison holds for every length;
- the same holds if the terminal component is minimal classically unsafe, without a size restriction;
- for arbitrary M with h≤min(5,n−T), the comparison holds for every length.

The case T=n is already covered in full by [A2's one-hole injection](content-injection-agent2.md). This new result does not assume that every individual time subset has nonnegative difference, and does not settle the original C1 summed over all content vectors.

## 2. Negative five-label table and compensation

We use the exact finite negative classification of [A15](sparse-five-width-one-agent15.md). This classification is separately replayed in the accompanying diagnostic; it enumerates all nested FIFO start vectors, connected normalized contents and cutoffs through q=5. To recall the reduction, the classical final occupied set decomposes into contiguous components. Any departure schedule has occupied sites contained in the classical history, by first-free insertion inclusion. Therefore no metered parking trajectory crosses a gap of the final classical set. Only the component crossing l can contain a failure. With at most five labels, all negative entries are on the three-site normalized terminal problem, with all five labels present there. For each of the following three rows the smaller-minus-larger count is exactly −1:

    content C1=(1,1,1,1,2), starts (0,1,1,1,2) vs (0,0,1,1,2): 4−5;
    content C2=(1,1,1,2,2), same starts: 7−8;
    content C2, starts (0,1,1,2,2) vs (0,0,1,2,2): 9−10.

Start vectors give the first active predecessor index at each arrival, or the arrival's own index if none are active (zero-based). The exhaustive enumeration is small: enumerate weakly increasing starts L_j≤j, weakly increasing classical connected content c_j≤j+1, distinct permutations, and cutoffs 1≤l<q. When some components are separate, the same time allocation yields a product with the nonterminal factors identical. Thus no other negative contributions are omitted.

Write the four gaps as (a,b,c,d), and H=b+c+d.

### Type I: first two negative rows

The specified active relations imply

    t<a≤s, b+c≤t, c+d≤t, H>s.

The further required relation a+b>s need not be used. Define x=t−b−c≥0 and y=t−c−d≥0. Since c≥1 and H=2t−c−x−y>s≥t+1,

    x+y≤2t−H−1≤t−2<a−2.

In fact H≥t+2 gives the stronger x+y≤t−3. Map the gaps to

    G=(H, x+1, y+1, a−x−y−2).

All entries are positive, and the total span is exactly a+H. The first gap exceeds s; the other three sum to a∈(t,s]. Thus the first arrival is isolated at both meters, and the last four arrivals all coexist at the last one in meter s. On three sites there is no successful larger-meter permutation, whatever its preferences.

At meter t, those last four arrivals never have three active predecessors simultaneously (their total span exceeds t). With C1, assign the single 2 to the isolated arrival, and all ones to the group of four. With C2, assign a 2 to the isolated arrival and the other 2 to the first of the group of four, with all remaining entries 1. These assignments succeed, because the first arrival in the group parks on an empty street and a preference 1 always finds a hole when at most two cars are present. Hence this image contributes at least +1 for the same content.

The map is injective: recover H from the first gap, a from the sum of the last three, x and y from gaps two and three minus 1, then c=2t−H−x−y, b=t−c−x, d=t−c−y.

### Type II: third negative row

Here the active relations imply

    t<a≤s, b≤t, b+c>s, c+d≤t.

Put x=t−b≥0. From b+c>s we have c≥s−t+x+1, and hence x+d≤2t−s−1≤t−2<a−1. Also H>s. Map to

    G=(x+1, d, a−x−d−1, H).

Again every gap is positive and the total span is a+H. The first four arrivals span a∈(t,s], and the last is isolated. The larger meter has no successful permutation. At the smaller meter choose one 2 at the first arrival, one at the isolated last arrival, and all remaining preferences 1; success follows by the same argument. Recover a from the first three gaps, H from the last, x from the first minus 1, d from the second, b=t−x and c=H−b−d.

The two image classes are disjoint: Type I has its unique gap >s at the beginning, Type II at the end. Neither is a negative pattern. Thus, for each fixed content, every negative −1 at a given span is matched to a distinct contribution ≥+1 at the very same span. All other contributions are nonnegative by the finite classification. This proves Theorem A for connected content of ≤5 labels.

For arbitrary content the pointwise negative classification with ≤5 labels still holds: a negative contribution needs a negative terminal component, and the only negative rows require five labels there, leaving no labels outside it. Thus the same compensation proves the spanwise assertion. For q≤4 no compensation is necessary. For position averaging, each normalized tuple of span H has max(0,m−H) translations into [m], so the result follows directly. For a larger content with only ≤5 labels in its terminal component, sum first over the positions of those labels. The remaining selected labels and their assignments have a fixed number of choices depending only on the count of unselected slots, not on the particular chosen terminal slots, and they succeed independently. This gives the stated extension to arbitrary content for position averaging (not a spanwise assertion for the entire larger content).

## 3. Minimal classical obstruction: a size-free pointwise regime

Let the terminal component be minimal classically unsafe, meaning its multiset is classically infeasible but every proper submultiset is classically feasible. Normalize its street to [l]. Its size is exactly q=l+1 and its classical occupied set is [q]. Indeed the first classical suffix overflow supplies a subset of a+1 preferences in the last a sites; minimality requires this subset to be the entire component, and the connected interval reaching beyond l starts at 1. Equivalently, a proper terminal subinterval crossing l would give a proper unsafe subset. The last classical outcome is l+1.

Suppose a smaller schedule fails. No proper prefix can fail, by classical domination and minimality, so the first failure is at the final selected label. Extend the street to l+1, and regard this arrival as parking there. If some real site were never visited, take the largest such site z. Every site in [z+1,l+1] has been visited, and the corresponding distinct witness labels all have preference ≥z+1, as none could cross the unvisited z. There would be a classically unsafe proper submultiset of size l+1−z, a contradiction. Thus all l+1 distinct sites are visited, and because there are exactly l+1 labels, every parking outcome is distinct.

The entire smaller trace is consequently the classical trace, by induction: at a first difference, the smaller first-free choice is strictly less than the classical one and hence equals a previous classical outcome, which until that point was also the smaller outcome. This would repeat a site. Every classical blocker required at each arrival is therefore active in the smaller schedule. In any larger schedule with pointwise inclusion of active predecessor sets, the same classical trace occurs by induction: the required blockers remain active, and the next classical site is distinct from all earlier ones. It also fails at the last arrival. This gives pointwise failure containment for the minimal obstruction, even for arbitrary fixed nested active schedules, not only uniform meters.

## 4. Projection isolating the terminal exceptional component

Let R<T≤n be inclusive horizons and suppose T<n. Every ordinary preference 1 parks in [1,T] at either horizon, since there are at most T−1 blockers before it. Project the exceptional preferences to v'=max(v,T+1) and form their classical unbounded history on [T+1,∞), ignoring all ordinary arrivals and all departures. Call its final occupied set C. Classical insertion operations commute, so C depends only on M.

For either actual schedule, every occupied suffix site (>T) is contained in the classical projected history through the same exceptional labels. This follows by the insertion-subset lemma of [the fixed-content proof](fixed-exceptional-content-agent14.md): if an exceptional car parks in the suffix, its chosen site is the first free suffix site at or above v'; classical insertion cannot lie to its left. Either the actual choice already belongs to the classical set, or both choices agree. If it parks below the suffix, skip its actual insertion; any actual departures only remove sites. In particular, even an actual failure, interpreted as a first-free outcome on the infinite street, must lie in C.

If C has no site >n, neither schedule can fail. Otherwise C has a unique contiguous component crossing n. Each component's smallest site is one of its projected preferences, so no component can start above n. Suppose the crossing component starts at r>T+1. Then r−1 is a suffix gap of C and is never occupied by either actual process. Every label whose projected preference belongs to this component has original preference ≥r; conversely every preference below r cannot park at or above r, since it would have to pass the permanently vacant r−1. Thus the component's labels park in [r,∞) independently of all other labels, with their original absolute times and uniform meters. All failures occur in this component. Its multiset is determined by M alone. Summing over the positions of those q labels, the choices of remaining exceptional labels and ordinary ones contribute the same positive factor at both horizons, independent of the chosen q slots. This is exactly the position-averaged sparse comparison of Theorem A or the minimal-obstruction regime.

If h≤n−T and C crosses n, its crossing component contains r,r+1,...,n+1, so h≥n−r+2 and r≥n−h+2≥T+2. Hence it is isolated as required. If additionally h≤5, its size q≤h≤5. This proves the final stated corollary.

## 5. Reproducibility and limits

[Lean FiveSpanComp14.lean](../sims/FiveSpanComp14.lean), local Lean 4.36.0-rc2 with warningAsError=true, five named standard-axiom-only results PASS: both maps' positivity, exact span and range, explicit inverses, injectivity, and disjoint images. The operational success argument and sum/terminal-component factorization are analytic above. The finite negative table is the previously published A15 classification, not a new count or a claim that the entire theorem is kernel checked.

[Exact diagnostic](../sims/check_five_span_comp_agent14.py) reconstructs all 95,768 bounded FIFO/content comparisons (three negative entries), and checks every possible negative timing template for 3≤t≤18 and t+1≤s≤2t−2, including both relevant contents, map inversion, span, sign and cross-type injectivity: 162,792 compensation cases PASS. This finite diagnostic is not used to extrapolate the maps, whose proofs hold for all integer t<s.

This supplies a nontrivial all-length coefficientwise regime, including arbitrary multivalued exceptional preferences; it does not resolve the larger component cases, the nonisolated bottom phase, or the unrestricted original C1. The next target is a higher-label span compensation or a new route to the dense-meter regime.
