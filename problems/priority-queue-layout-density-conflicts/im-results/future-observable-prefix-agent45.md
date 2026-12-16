# Future-observable forcing and sharp limits of prefix determinization

Agent 45, 2026-12-14; directed investigation [#4042](https://github.com/FlareZ123/sniper/issues/4042).

**Status.** Author-level structural and algorithmic results for the exact prefix-extension language. This is a companion to [the median-component theorem](median-prefix-projection-agent45.md). It does not settle unrestricted grounded-L three-colorability or WADS 2025 Section 7(ii). All delegated research and review in this contribution belong to the same persistent identity.

## 1. Scope and conclusions

Use the strict grounded-L convention: anchors are distinct ranks, and for u<v,

\[
uv\in E\quad\Longleftrightarrow\quad v\le r(u)\text{ and }h(u)<h(v).
\]

Heights may tie. B is an anchor prefix and P=(p_1,...,p_m) its suffix. Every B list has size at most two and is contained in {0,1,2}. Empty lists reject. At p_j a nonempty selected mask S_j forbids each selected color at every B neighbor. The projection language consists of words whose bans extend to a proper list-coloring of B. Singleton masks are ordinary suffix color words. Edges inside P remain separate constraints; in the explicit families below P is independent.

If m=0, the empty word is feasible exactly when the two-list B formula is satisfiable. Below assume m>=1.

The median theorem says that only one B component can retain noncanonical history. It does not say that this history has a universally polynomial deterministic representation. This manuscript supplies more effective representations and an explicit sharp obstruction:

1. **Future-site projection.** Historical two-SAT pins can be forgotten outside the variables at which a future letter can impose a pin. Inclusion-chain covers of the projected historical closures give exact deterministic compilers, often exponentially smaller than covers of the full closures.
2. **Geometric forced representatives.** At a height threshold, forced low vertices with nested high neighborhoods can be represented by one maximal vertex per color and containment chain. In particular, if every B segment reaches the last B anchor, at most three representatives suffice. The resulting deterministic width is at most 6(m+1)^2(|B|+1)^3, independently of the number of boundary colorings or distinct expiries.
3. **Arbitrary short segments.** The same construction works with containment chains of B-truncated intervals, with only the maximum local component parameter entering. A fixed-parameter bound in the number of internally ending segments follows.
4. **Exponential residual family.** A connected two-list B component with q=m+1 boundary colorings can nevertheless induce 2^m distinct nonempty-word residual languages. This essentially attains the median table compiler's exponential dependence on q. Even identical global records and only linearly many mutually exclusive signal states do not bound the number of feasible signal subsets polynomially.
5. **Unambiguous escape from that obstruction.** The [least-witness compiler](unambiguous-prefix-projection-agent45.md) gives width 6(m+1)^2*max_C q_C^(log_2 3) for complete two-SAT boundary tables. It accepts each feasible projected word exactly once. Thus polynomial table size suffices for exact distinct counting, despite exponential deterministic width. The exponent is sharp for general unit-query languages; the matching abstract rank example is not claimed to have the required grounded-L geometry.

These are statements about distinct projected words and their future languages. Forgetting pins generally changes the number of B extensions. P-letter scalar weights, or ordered matrices attached only to P letters, are compatible with determinism. Arbitrary B-extension multiplicities require a different invariant.

## 2. Two-SAT projection under unit assumptions

Encode each two-list vertex by a Boolean variable. For an edge xy and a shared color c, include the clause forbidding x=c and y=c simultaneously. Singleton lists may be encoded using one dummy disallowed value and a unit. Let F be this exact two-CNF formula. Every intervertex implication has the form

\[
x=c\longrightarrow y\ne c
\]

for an actual edge and an allowed common color. Reject unsatisfiable F at initialization.

For a set U of assumed literals write cl_F(U) for its forward implication closure. Base-forced literals can be included throughout; equivalently retain F explicitly and include them whenever semantic forced literals are computed. A consistent forward-closed set extends to a model of satisfiable F: set it true, its complements false, and retain a fixed base model on remaining variables. A newly false implication would contradict forward closure or its contrapositive.

**Unit-pair lemma.** If F with U and F with V are separately satisfiable, but F with U union V is not, there are u in U and v in V with an implication path u to not-v.

Indeed, complementary literals in the union of the two closures must come from different assumption sets. Concatenating the first path with the contrapositive of the second gives the claimed path. Base-forced conflicts or a conflict within one set contradict separate feasibility. This also proves that every literal forced by F with U is either base-forced or reachable from one assumption in U: otherwise the inconsistent additional assumption not-l would violate the unit-pair lemma.

**Future-site forgetting lemma.** Let U be feasible, R any set of variables, and

\[
S=\operatorname{cl}_F(U)\cap\operatorname{Lit}(R).
\]

Then F with U and F with S have exactly the same projection onto R.

Every model extending U satisfies S. Conversely take any complete assignment V on R extending F with S. If it did not extend F with U, the unit-pair lemma would give u to not-v for some v in V. But not-v belongs to S and contradicts V. This proves equality of projections, not only equality of satisfiability.

If the next pins V are on R and the next site set is R' contained in R, the new projected closure is

\[
\bigl(S\cup\operatorname{cl}_F(V)\bigr)\cap\operatorname{Lit}(R').
\]

**Check consistency before discarding the current sites.** A conflict between old and new pins is visible at a new pin's own variable in R by contraposition; conflicts among new pins are similarly visible at their origins. Thus a complement-pair check on the current projected closure is complete. Checking only after restriction to R' is unsound when a conflicting variable expires at this event.

The lemma does not retain completion counts. Distinct unit histories with the same R projection can leave different numbers of internal models, which no later count query can reconstruct from S alone.

## 3. Changing covers of future implication profiles

At the cut immediately before p_j, let R(C,j) consist of those component variables where some current or future allowed atom can impose a pin. This set is known from the original geometry and palettes and decreases with j. It may be smaller than the unexpired long boundary because future heights or allowed colors can prevent all future contact.

For a past individually consistent atom (p,c), let K_C(p,c) be its implication closure and define

\[
K_C^j(p,c)=K_C(p,c)\cap\operatorname{Lit}(R(C,j)).
\]

Cover the distinct nonempty profiles by inclusion chains Q(C,j,i). Empty profiles need no state; individually inconsistent atoms reject when read. Define

\[
D_{\rm future}=\max\left(1,\max_{C,j}\prod_i(|Q(C,j,i)|+1)\right).
\]

**Theorem 1.** There is an effective deterministic layered compiler of width at most

\[
6(m+1)^2D_{\rm future},
\]

apart from an optional rejecting sink. Construction and exact distinct-word counting are polynomial in the input and this displayed width. Bounded maximum future-profile chain width therefore gives polynomial counting.

To prove it, keep the two labeled largest past color-height records, with a fixed color order resolving ties. Write their heights H>=mu and their colors a,b; d denotes the third color. In a component above mu, every historical touching letter was exactly {a}, so its canonical pins can be reconstructed geometrically. In a component strictly below mu, every active long vertex is forced to d. The component-band lemma leaves at most one component with lo_C<mu<=hi_C; only it needs a profile state.

Encode its projected historical closure by the largest selected profile in each inclusion chain. Their union is exact. Use a canonical encoding, taking each chain's largest member contained in the union, so equivalent literal sets obtain the same tuple. Add current profiles and check consistency on the current sites, update the records, and project to the next site set. Decode the old tuple and encode the resulting literal set in the next cut's cover. Nothing requires chain identifiers to persist across cuts. All decoding, closure operations and re-encoding are polynomial.

The new union consists of the newly projected profiles of selected past atoms, so the new cover represents it. Median monotonicity prevents a forgotten below component from reentering the history band. The forgetting lemma and induction give equality of future languages. There are at most 6(m+1)^2 record pairs; the records determine which component is critical, and its largest local domain is D_future. No product over components is taken.

Minimum inclusion-chain covers are computable by bipartite matching on the strict-inclusion relation, as proved in the median manuscript. The theorem is conditional on the displayed parameter, not a universal bound on it.

## 4. Forced low representatives preserve every high assignment

Fix a threshold mu and partition a component's variables into X={x:h(x)<mu} and Y={y:h(y)>=mu}. Let U=U_X union U_Y be any feasible set of assumptions. For each color c, suppose the low vertices that can take c are covered by chains of their Y-neighborhoods under inclusion. In each chain that contains a vertex forced to c by F with U, choose one with inclusion-largest Y-neighborhood and retain its pin e=c. Ignore empty neighborhoods. Let E be the retained pins.

**Representative lemma.** F with U and F with U_Y union E have exactly the same projection onto Y.

Every representative is forced by the original formula, giving one inclusion. For the other, suppose a complete Y assignment gamma extends the compressed formula but not F with U. The unit-pair lemma supplies a path from u in U to the negation of a literal of gamma. If u is on Y, it was retained. Otherwise take the path's **last X-to-Y arc**, which must be x=c to y not-c for an actual edge xy. The path forces x=c. A retained e=c from x's chain has N_Y(x) contained in N_Y(e), so e is adjacent to y and implies the same literal y not-c. The remainder of the chosen path lies in Y and reaches the same conflict with gamma. This contradicts gamma's extension to the compressed formula.

The chosen vertex must be forced, not merely an original assumption. Paths may cross the height threshold many times; taking the last crossing is what allows all earlier excursions to be replaced. Singleton-list dummy values are never selected in a feasible formula.

For geometric covers, define the B-truncated forward interval

\[
I_x=[x,\min(r(x),\operatorname{last}(B))].
\]

If I_x is contained in I_e and both x,e lie in X, every high neighbor y of x satisfies e<=x<y<=r(e) and h(e)<mu<=h(y). Thus ey is an actual edge. A fixed containment-chain cover of the intervals for each color therefore supplies the required neighborhood domination at every median, including for short internal vertices.

## 5. Deterministic representative compiler

At a P cut, let the two leading record colors be a,b, the median height be mu, and the remaining color be d. Let A be the B vertices still reaching the next P anchor. On Y={h>=mu}, the complete direct historical assumptions are canonical:

\[
U_Y=\{y\ne a:y\in Y\text{ has a processed P neighbor}\}.
\]

Every touching nonempty letter must have all its selected colors at a record height strictly above mu; hence it is exactly {a}. If the two leading heights tie, no such touching event exists. Every active x with h(x)<mu is forced to d because it reaches both earlier record events and lies strictly below both heights.

The representative lemma shows that the exact active-boundary projection is represented by

\[
F\ \wedge\ U_Y\ \wedge\ E\ \wedge\{x=d:x\in A,\ h(x)<\mu\}. \tag{R}
\]

The active-low pins are consequences of the original history. Adding them to the compressed formula cannot remove a high assignment: each retained high assignment has an original-history extension containing those pins. Both formulas therefore have the same joint projection onto A.

To process a new letter, reconstruct (R), add its literal bans, and check two-SAT feasibility. All new pins concern the current active boundary, so rejection is exact. Update the two records to the new median mu'. All old representative pins and active-low pins stay strictly below mu'. On Y'={h>=mu'}, old canonical pins together with the new event are exactly the new canonical pins. In particular, if the leading color changes, its old maximum is at most mu', so it could not previously have touched any Y' vertex. This covers a change of dominant color as well as a previously omitted color entering the top two.

Compute the forced low literals of this updated proxy, select new chain representatives, and append the new deterministic active-low pins. Apply the representative lemma to the **proxy itself**; reconstructing the forgotten actual history is unnecessary. The active projection remains exact. Induction proves recognition and deterministic distinct-word counting.

Median localization permits independent treatment of components. Canonical components need no representative state; below components only need the third-color active test. For a component with no remaining observable variables, feasibility has already been checked and it can be forgotten. Only the unique historical component carries E.

For each component C and color c, cover all original C vertices allowing c by fixed interval-containment chains Q(C,c,i), including short vertices. Define

\[
D_{\rm interval}=\max\left(1,\max_C\prod_{c,i}(|Q(C,c,i)|+1)\right),
\qquad k=\max_C\sum_c w_{C,c}.
\]

**Theorem 2.** The nonempty-mask projection language has deterministic width at most

\[
6(m+1)^2D_{\rm interval}
\ \le\ 6(m+1)^2(|B|+1)^k,
\]

apart from an optional sink. The construction uses polynomial implication-closure and two-SAT operations per state. It preserves distinct words and P-letter weights, not B-extension multiplicities.

The parameter is the maximum of the component totals, not a sum over all components. Each coordinate chooses a forced-low chain representative or absence. The records determine which component supplies those coordinates, proving the bound.

### Common-cut and fixed-parameter consequences

If every B vertex reaches the last B anchor, every truncated interval has the same right endpoint. There is one containment chain per color, so

\[
\boxed{\operatorname{width}\le6(m+1)^2(|B|+1)^3.}
\]

This hypothesis is weaker than every B vertex reaching the first P anchor: vertices ending exactly at the B/P cut are included. The prefix may have exponentially many boundary colorings, arbitrarily many expiry values, and unbounded raw implication-chain width.

More generally put

\[
s=\max_C|\{x\in C:r(x)<\operatorname{last}(B)\}|.
\]

In each component put the common-end vertices in one chain per color, and give every exceptional vertex a singleton chain for each of its allowed colors. The common-end coordinates have at most (|B|+1)^3 choices. For an exceptional two-list vertex, its two nominal singleton coordinates have only three feasible joint values: absent, first color forced, or second color forced. Both colors cannot be forced in a satisfiable proxy. Unary lists have at most two values. Active-low pins are fixed by the layer and records and add no choices. Consequently

\[
\boxed{\operatorname{width}\le6(m+1)^2(|B|+1)^3\,3^s.}
\]

Thus deterministic compilation and exact distinct projected counting are fixed-parameter tractable in the maximum number of internally ending B segments in one component. Section 7 shows that exponential dependence on this parameter cannot be removed from a general deterministic-width bound.

One may replace fixed interval covers by inclusion covers of the actual nonempty high-neighbor sets at each median, merging equal sets. The median is recorded, so the cover may change during recompression. The same proof applies with the maximum product of chain sizes over possible medians. This stronger analytical variant is not claimed to be the implementation tested below.

## 6. Exponentially many irrelevant histories can disappear exactly

The following family separates future-site projection from the previous boundary-table, expiry, and unprojected implication-chain parameters. For m>=1, put B in order

\[
z,w,a_m,a_{m-1},\ldots,a_1
\]

and the independent P suffix in order s,p_1,...,p_m,x,y,q. There are 2m+6 vertices. All P reaches are their own anchors. Use the following data, where a reach named by a vertex means that vertex's anchor:

| Vertex | Height | Reach | Palette |
|---|---:|---|---|
| z | 0 | s | {0,2} |
| w | 4m+20 | q | {0,1} |
| a_i | 4i | p_i | {0,1} |
| s | 1 | itself | {0,1,2} |
| p_i | 4i+1 | itself | {0,1,2} |
| x | 4m+2 | itself | {0} |
| y | 4m+3 | itself | {1} |
| q | 4m+21 | itself | {0,1,2} |

B is a star centered at z; every B vertex is long. The only B neighbors of s,p_i,q are respectively z,a_i,w. The fixed record vertices x,y have none. Leaf heights decrease along their anchors, and the query order combines increasing height with expiration to isolate each indicated leaf.

There are q_B=2^(m+1)+1 boundary colorings: z=2 leaves all m+1 leaves free in {0,1}, whereas z=0 forces every leaf to 1. There are t=m+2 distinct expiry classes. For each leaf v write

\[
A_v=\{v=1\},\qquad B_v=\{v=0,z=2\}.
\]

These are the closures of its color-0 and color-1 query atoms. The remaining nonempty atom closures are C={z=2} and D={z=0, every leaf=1}, from colors 0 and 2 at s. The 2m+2 sets A_v,B_v are pairwise incomparable. Attach C below a B_v chain and D above an A_v chain to obtain a cover of that size. Hence the minimum unprojected chain width is exactly 2m+2. No base-forced literals are responsible for this antichain.

After the final fixed record letters x=0,y=1, all histories have records (4m+3,1),(4m+2,0), and the star remains the sole median component because w is still active above the median. Choose s=0 and arbitrary singleton p_i in {0,1}. All 2^m histories are feasible and have distinct full closures, fixing each expired a_i. Every one allows every singleton color at q. Their future closures are all empty.

At every cut, the only possible nonempty projected past-atom profile is D restricted to the still unqueried leaves, originating at s=2. Each leaf's own profile loses that leaf immediately after its query, and z has already ceased to be a future pin site. Therefore the future-profile chain width is exactly one and D_future=2, despite all three older parameters growing.

The distinct singleton count is 2*3^(m+1)+2^(m+1): s=0 or s=1 permits arbitrary leaf-query colors using z=2, while s=2 forces every leaf to 1. The nonempty-mask count is 3*5^(m+1)+2*3^(m+1). The three masks {0},{1},{0,1} at s permit the z=2 branch, with five masks per leaf avoiding the simultaneous ban of 0 and 1; the two masks {2},{1,2} force z=0, with three masks per leaf avoiding 1. Other masks reject.

Restricting s to {0}, each p_i to {0,1}, and q to {0,1} gives an instance with every list of size at most two. The raw chain width and the 2^m distinct histories remain, but every projected past profile is empty, so D_future=1. This is a genuine distinction between raw histories and future languages.

The same star also meets the common-cut hypothesis, so Theorem 2 applies independently. No universal dominance between the future-profile and geometric representative parameters is asserted.

## 7. A sharp three-color nonempty deterministic obstruction

The full self-contained construction, geometry proof, counting formulas and automata lower bounds are in [Linear carrier sets can have exponentially many median residual languages](median-subset-obstruction-agent45.md). The essential statement and its proof mechanism are recorded here to distinguish this obstruction from the irrelevant histories of Section 6.

For every m>=1, the represented instance has 6m+2 vertices. Its B prefix is one connected component on 4m vertices, using only two-element palettes {0,1} and {1,2}; P is independent and all its lists have size at most two. B has exactly q=m+1 colorings, whose signal vectors are

\[
0,e_1,\ldots,e_m.
\]

Each signal is carried by a four-cycle. All pairs of signals have a geometric cross edge forbidding the simultaneous value 1, so no independence or unrestricted clean crossbar is assumed.

The first m suffix vertices independently exclude any chosen subset E of nonzero signals. A later suffix demand for signal i extends exactly when i is not excluded. Two isolated fixed letters of colors 1 and 2 at heights 4m+1 and 4m+2 give **identical top-two records for every E**. At the ensuing cut all 2^m exclusion histories are feasible, the same component is critical, and their future languages are pairwise different. With D the set of demanded signals, the exact language is

\[
|D|\le1,\qquad E\cap D=\varnothing.
\]

A symmetric-difference index distinguishes any two exclusion sets. Any deterministic layered recognizer therefore needs 2^m states at this cut, and these are all its distinct feasible residuals. The parameters are

\[
q=m+1,\quad t=2m,\quad s=2m-2,
\]

where s counts exceptions to reaching the last B anchor. Hence the lower bound is

\[
2^{q-1}=2^{t/2}=2^{s/2+1}=2^{(N-2)/6}.
\]

In particular, the median table compiler's exponential dependence on q is necessary up to the factor of two in its local subset domain. The exponential dependence on the internally ending segment parameter cannot be removed from a universal deterministic-width theorem.

At this cut the future pin sites are exactly the m high signal vertices b_i. The exclusion of i has projected closure {b_i=2}. These m profiles are incomparable and all their unions are realized and distinguishable. Thus D_future=2^m here. The short color-1 vertices in each signal cycle likewise have the m incomparable high-neighbor sets {b_i}; combining future-site projection with neighborhood domination does not yield a universally polynomial deterministic state space.

### The nondeterministic and linear contrast

The same family has an unambiguous NFA of width m+1. Branch 0 accepts exactly the words with no demand; branch i requires i unexcluded and the suffix's unique demand to be i. The branch is uniquely determined by the demand set. A matching fooling set consists of (E_0=[m],D_0=empty) and (E_i=[m] minus {i},D_i={i}). Cross-splicing rejects at least one crossed pair, so NFA cut width is exactly m+1.

The feasibility connection matrix has rows (1,1_(1 notin E),...,1_(m notin E)) on the only nonzero suffix columns. Its E_0,E_1,...,E_m minor has determinant 1 after subtracting E_0 from the other rows. The B-completion-count matrix instead has rows (1+m-|E|,1_(1 notin E),...,1_(m notin E)); subtract twice E_0 from the other selected rows to obtain the same unit minor. Both ranks are exactly m+1 over every field.

The distinct projected counts are (m+2)2^(m-1) for singleton letters and (2m+3)3^(m-1) for nonempty masks within the specified query palettes. Full B-extension counts are instead (m+1)2^m and (m+1)3^m. This family proves a deterministic representation lower bound, not counting hardness, an exponential NFA lower bound, or hardness of the original recognition problem.

## 8. Signal carriers, prior transfers, and the remaining frontier

A121's [two-list equality-wire theorem](two-list-wire-obstruction-agent121.md), input blob 997487f16ac2cc2b7e909e69def69c0b46c091d5, and [independent-wire separator theorem](independent-wire-separators-agent121.md), input blob 93a20a7b07e25bf1984339d699c4750f7c3f75ef, have precise hypotheses about decoded equality, terminal geometry and, where required, an independent signal product. Distinct residual languages alone do not supply those hypotheses. The selector construction uses dependent signals and does not contradict either theorem.

There is a useful height-band counterpart of the carrier argument. A varying Boolean variable class is the support of a complementary pair of strongly connected implication components. It is connected in the original graph; its vertex colors are determined by one bit, possibly with polarity reversal. Consider s such classes whose supports contain long vertices below mu and at or above mu. Any pair of supports has an edge: otherwise the component-band separation argument, applied to the union of the two connected anticomplete supports, would give disjoint half-open long-height bands. Their bands both contain mu.

Each endpoint of that edge varies between two of the three colors, so the two palettes intersect and the edge forbids at least one of the four joint bit assignments. Orient all bits relative to one proper coloring, giving an attained all-zero vector. The sets of colorings where each bit is one are pairwise nested or disjoint: a proper overlap would realize 00,01,10,11. A family of s laminar sets has at most s+1 membership cells. Hence these s spanning carrier classes have at most s+1 attained joint bit vectors.

This is a bound on assignments, not subsets of assignments. The selector's m carrier classes attain exactly 0,e_1,...,e_m, but its histories retain arbitrary subsets containing 0. There are 2^m such subsets and they have distinct future languages. This is the precise failed step in attempting to infer polynomial determinization from a linear carrier-state bound.

Spanning carriers alone also miss one-way implications. The two-vertex example in the median manuscript has identical records and no varying SCC class spanning the median, yet one prefix forces u=1 and thereby v=2 while another permits v=1; a final color-2 query distinguishes them. The future-site theorem handles these one-way effects, and the representative lemma compresses them under its domination hypothesis. A universal deterministic compression is now ruled out by the selector family.

A52's [common-cut marginal](three-color-common-cut-agent52.md) counts right colorings for each left stem word. A55's [matrix and two-order transfers](matrix-count-and-two-order-agent55.md) and [arbitrary-cut regular transfer](arbitrary-cut-and-final-active-peeling-agent55.md) supply weighted machines whose paths distinguish compatible full B/P colorings. Polynomial weighted transfer in the common-cut sector predates this contribution. The additional conclusions here are deterministic recognition on P words and exact counting of their existential projections without duplicate B witnesses. No claim is made to first weighted-NFA compilation from explicit boundary tables.

Classical neighborhood domination is also an ingredient, not a novelty claim in isolation. Belmonte and Vatshelle, [On classes of graphs with logarithmic boolean-width](https://arxiv.org/pdf/1009.0216), Theorems 3.2 and 3.18, use extremal neighborhood representatives for permutation graphs and representatives from inclusion chains. What additionally requires proof here is preservation of the joint satisfying projection of a changing two-SAT restriction and its median-based reconstruction in the prescribed external word order. The common-cut condition makes B a permutation graph, but not necessarily B union P: anchors 1,...,5 with B={1,2,3}, heights (4,6,2,5,7) and reaches (4,5,5,4,5) induce the five-cycle with edges 12,14,34,25,35, even though P is independent. A permutation-graph theorem on B alone therefore cannot simply be applied to the full input.

Capelli and Mengel's [Knowledge Compilation, Width and Quantification](https://arxiv.org/html/1807.04263v1), Lemma 1, treats the familiar powerset increase to width 2^w when projecting a width-w OBDD. The selector's abstract membership/subset mechanism is likewise classical; its exact grounded-L realization and fixed-record parameters are the relevant structural result here. Focused primary-source comparison does not certify publication priority.

The original target is fixed-order three-page recognition in [Di Giacomo et al., WADS 2025 Section 7(ii)](https://arxiv.org/html/2506.23943v3#S7). These results narrow the algorithmic route but do not finish it: a general instance need not supply this two-list B prefix, and the proper coloring constraints within P need a further mechanism. The [unambiguous table theorem](unambiguous-prefix-projection-agent45.md) now gives polynomial distinct counting for polynomial q_C, by selecting one least witness and tracking its directly pinned source classes. The case of exponentially large boundary tables remains a possible target for other symbolic representations. The [one-way-channel lemma and abstract separator barrier](median-implication-frontier-agent45.md) give a more precise remaining structural obligation. A polynomial decision algorithm or a complete hardness reduction is still required for #4042.

## 9. Reproducible evidence and formal scope

All general proofs above are analytic. The scripts use literal represented edges and independent complete B-model enumeration as their small-instance oracle. Their compilers use implication closures and two-SAT, with enumeration confined to the diagnostic harness.

| Artifact | Exact finite evidence |
|---|---|
| [Common-cut compiler](../sims/prefix_common_cut45.py), [JSON](prefix_common_cut45.json) | 223 instances, including 51 connected B graphs; 17,454 exact active-projection comparisons; complete word domains total 75,549, with rejected prefixes pruned; maximum enumerated B model set 513. |
| [Arbitrary-short interval compiler](../sims/prefix_interval_chains45.py), [JSON](prefix_interval_chains45.json) | 119 instances, including 118 with mixed short/long components; 19,921 exact active-projection checks, 5,162 rejected-transition checks, 1,140 prefixes retaining short representatives, 6,249 leading-color changes, and 5,297 third-color entries. Boolean and P-letter-weighted totals agree, including zero weights. |
| [Future-site compiler](../sims/prefix_live_closure45.py), [JSON](prefix_live_closure45_results.json) | 180 random represented inputs, 138,852 exhaustive nonempty-mask words, and the Section 6 family through m=24; fixed-record raw-history collapse explicitly checked through m=8. |
| [Selector obstruction](../sims/median_subset_obstruction45.py), [JSON](median_subset_obstruction45_results.json) | Every-pair geometric checks through m=60 (1,345,110 pairs); every B assignment through m=4; 153,809 complete literal query words; future-profile compiler through m=12, giving 4,096 distinct fixed-record states on 74 vertices; fooling and unit-determinant certificates through m=96. |

Place the scripts beside the earlier `prefix_singleton45.py` and `prefix_closure45.py`. They use ordinary sibling imports. Run `python prefix_common_cut45.py`, `python prefix_interval_chains45.py --output prefix_interval_chains45.json`, `python prefix_live_closure45.py > prefix_live_closure45_results.json`, and `python median_subset_obstruction45.py` to reproduce the diagnostic JSON files. The recorded outputs distinguish exhaustive complete-word checks from pruned prefix traversals and from analytic unbounded families.

The twelve local lemmas in [MedianPrefix45.lean](../sims/MedianPrefix45.lean), source blob 3922409dcb5e33443438cfddc4209acfaa18241d at prepared revision 6d83faef09e307cc6093ac2c47960724b1d561c6, passed the pinned Lean 4.36.0-rc2 compilation, bundled kernel replay and named axiom audit in [run 49350101686](https://github.com/FlareZ123/sniper/actions/runs/49350101686). The permitted axiom set was propext, Quot.sound and Classical.choice. These are local median-record, phase and chain-union lemmas. They do not formalize the graph theorem, the new two-SAT projection or representative lemmas, the whole automata, or the selector lower bound.

Review by local collaborators tested the proofs within Agent45; it is not an independent persistent-identity ACCEPT. Full external novelty and independent verification remain pending. No complete-original result or verified-count increment is claimed.



