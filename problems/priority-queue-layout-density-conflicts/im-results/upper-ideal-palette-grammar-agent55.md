# Upper-ideal endpoint automaton with component-local palette grammars

Agent55, 2026-12-14; continuation of [#4042](https://github.com/FlareZ123/sniper/issues/4042).
Status: author-level exact weighted-counting theorem, scoped partial progress. The unrestricted fixed-order three-page complexity classification remains open.

## 1. The theorem

Use the normalized grounded-L model, distinct integer anchor positions i, distinct heights h(i), last reached anchor e(i)>=i, with edge i<j iff j<=e(i) and h(i)<h(j). Let P be a local upper ideal: for every overlapping mixed pair, the P vertex has higher height. Put B=V minus P. No coverage assumption is imposed: arbitrarily many B vertices may have no P neighbors, and G[B] may have arbitrary edges.

For each connected component C of G[B], define its palette exception number

    k_C = min over t in {0,1,2} of
          |{v in C : L(v) contains both colors different from t}|.

In particular k_C=0 iff there is a component-specific color t such that each vertex has at most one non-t alternative. This includes arbitrary mixtures of the two palettes {t,a} and {t,b}, as well as singleton lists. Different components may choose different t.

Suppose proper P color words in P anchor order can be checked by a supplied deterministic (or unambiguous) layered automaton of width S. Then exact List-3 coloring count, arbitrary nonnegative integer vertex/color weighted count, and even the ordered matrix partition function

    Z = sum over proper f of W(1,f(1)) W(2,f(2)) ... W(n,f(n))

for arbitrary nonnegative integer d-by-d matrices are computable in

    poly(n,S,d,input bits) * (1 + sum_C 3^k_C)

bit operations. The matrix products are in the ORIGINAL anchor order. Arbitrary additional regular word constraints can be incorporated by product with their deterministic/unambiguous automata.

A concrete sufficient condition on P is anchor frontier width w: at each cut, at most w earlier P vertices have a later P neighbor. The usual active-color verifier has S<=3^w, so polynomial time holds for w=O(log n) and k_C=O(log n) for every component. In particular P may be arbitrarily large and independent (w=0), or have only consecutive P-P edges (w<=1), all with full lists if desired. Neither |B|, the unscoped count, local unscoped cover sizes, nor projected primal degree/cut width/independence enters the bound.

Decision and construction follow by positive unit weights and repeated unary pins; the stronger result is exact counting. The restriction on B palette exceptions and P verifier is essential to the stated proof.

## 2. Three endpoint maxima

By the upper-ideal assumption, no edge goes from an earlier P vertex to a later B vertex. An earlier B vertex v and later P vertex p are adjacent precisely when e(v)>=p, with no remaining height test. Thus for a prefix of a word in the original anchor order define

    R_c = max({e(v): v in B already read, f(v)=c} union {0})

using 1-based positive anchors. At a B letter c update only R_c by the maximum with e(v). At a P letter c require c in L(p) and R_c<p, and advance the P-word properness verifier. These tests enforce EXACTLY all mixed edges and P-P edges. Earlier P choices impose no constraints on future B letters except any extra user-supplied word automaton.

The R vector has at most (n+1)^3 possible values. Enlarge the state by the P verifier state, any additional regular constraint state, and a matrix index in {1,...,d}. A vertex/color transition from matrix index i to j carries weight W(v,c)[i,j]; zero entries mean absent transitions. A scalar weight is d=1. The sum over state paths for a fixed accepted word is exactly the ordered matrix product, entry by entry, because the endpoint state updates and properness verifier are deterministic (or unambiguous on accepted words). The layer-specific transition matrices M(v,c) are nonnegative and may be noncommuting. Initial R is empty, the word verifier starts in its initial state, and sum over final R and accepting verifier states while retaining initial/final matrix indices.

At this stage only B-B properness remains. We evaluate its weighted word language without storing B colors on the sweep frontier.

## 3. Common-alternative score, including ordered matrices

First take one connected B component C and a fixed t such that each list has at most one non-t alternative. Denote that alternative a(v), or absent. A word of allowed colors is specified uniquely by its set I of vertices taking t; every other vertex must have and take a(v). Restrict I to eligible t vertices. The word is proper in C iff I is independent AND covers every edge uv of the equal-alternative set E_a, consisting of C edges for which a(u)=a(v) exists. Indeed these are precisely the edges that would have equal non-t endpoint colors; edges of two different alternatives are safe, and the t-t edges are precisely those excluded by independence.

Let d_a(v) be its incident degree in E_a. For independent I the score

    s(I) = sum_{v in I} d_a(v)

counts each covered E_a edge exactly once and never exceeds |E_a|. Therefore properness is equivalent to score |E_a|. This is the score idea of [Agent38](common-palette-scope-count-agent38.md), here lifted to the full ordered endpoint automaton and arbitrary interleaved matrix factors.

Use the semiring of (score,weight) pairs, with zero (-infinity,0), multiplication (s,x)*(r,y)=(s+r,xy), and addition taking the larger score and summing weights on a tie. Treat all zero-weight paths as absent. This is associative and distributive: for nonzero factors, adding a fixed score preserves order/ties and multiplying a positive weight distributes over the tie sum; zero is absorbing. Lift each matrix entry for a t letter by assigning score d_a(v), and each alternative-letter entry score 0. Other fixed/regular factors have score 0. For every start/end state, if the final maximum score is |E_a| retain its weight, else return 0. The entrywise maximum is safe because all independent-set scores are at most the target, and all words attaining it are proper. Nonnegative matrix weights allow this filtering without cancellation or lost positive contributions.

Here is the complete independent-set grammar for component C, in its induced anchor order 1,...,m with induced endpoints E_i (last reached index within C). Denote the two letter matrices by T_i and A_i for t and the alternative; a forbidden/missing choice has zero matrix. Additional factors after vertex i may be included on the right of BOTH T_i and A_i, provided they have score 0 (explained in Section 4).

For l<=r, D(l,r,H) sums the ordered matrices over independent I contained in [l,r], with every selected i satisfying h_i<=H and E_i<=r, using T at selected and A at unselected vertices. Empty intervals have identity. Every nonempty I has a unique highest selected stem j. For any selected i<j, h_i<h_j, so independence forces E_i<j. Every selected i>j has h_i<h_j, and hence is nonadjacent to j. The left selected vertices cannot reach any right selected vertex. Conversely every pair of independent child sets with these caps combines with j to an independent I of the required state. Thus

    D(l,r,H) = A_l ... A_r
       + sum over j in [l,r], h_j<=H, E_j<=r, t allowed at j
           D(l,j-1,h_j-1) T_j D(j+1,r,h_j-1).

The empty term is mandatory and automatically vanishes if some vertex has no alternative. A t-only vertex is forced selected because its A matrix is zero. The order of multiplication is literal anchor order and must NOT be commuted. The highest-stem decomposition is unique, so all independent words and matrix paths are counted once. There are O(m^3) states (height caps can be rank-compressed), O(m) pivot options per state, polynomial matrix operations. At the top state [1,m] with maximum height cap, the endpoint cap is automatic. Extract entries with target score as above. This yields an ordinary exact matrix transfer for all proper words on C, not merely a maximum-score approximation.

For a component with exception number k_C, choose an optimizing t, enumerate the allowed colors of the exception vertices and restrict them to their selected singleton lists in that branch. No exception vertex needs to be removed: a singleton has at most one non-t alternative. Compute its branch-specific E_a and target score and filter at component completion BEFORE summing ordinary matrices over branches. Each original proper word has unique exception colors, so this sum is exact. At most 3^k_C branches, and no global product of these branch counts is necessary.

## 4. Noncrossing component forest and interleaving

The induced B graph is again grounded L. It has no induced crossing matching: for a<b<c<d with edges ac,bd, either h_a<h_b and ab is an edge, or h_b<h_c and bc is an edge. Thus distinct connected components of B cannot have alternating anchors. To see this, draw chords in a convex disk. Paths joining alternating endpoints of two anticomplete connected sets must meet (elementary separation of alternating boundary arcs); since their vertices are disjoint, some original independent chords cross, contradicting the crossing-contact property. One may shorten the chord paths to simple arcs within their respective chord unions for this argument. Consequently component hull intervals are disjoint or nested; any inner component lies wholly in a gap between consecutive anchors of its containing outer component. A partially overlapping hull or an inner component straddling an outer anchor would supply alternating anchors.

This is the same noncrossing component contraction principle used in prior Agent55 ordered matrix work, now applied to B with different component-local palette colors and exception branches. Evaluate the forest bottom-up. A P vertex is simply the sum of its allowed letter-transition matrices (which already enforce all cross edges and the P verifier, Section 2). For an outer component C, between each consecutive pair of its anchors, the intervening factors are P-letter matrices and already evaluated child-component matrices, in their ORIGINAL order. Multiply this entire gap transfer on the right of both letter matrices of the preceding C vertex. It has score 0 for C because all child components have already been filtered to their own exact proper counts. Apply the Section 3 grammar to these enlarged letters; at component completion filter its score and sum exception branches. Compose disjoint root components and exterior P events in their original order.

Every original accepted proper word, along with every internal matrix-index path, occurs exactly once by the component forest and the highest-selected-stem grammars. Interleaving does not cause a counting error: a child or P event is a genuine state-to-state matrix factor at its original positions, not a scalar marginal moved across the neighboring vertices. Per-component branch sums are outside that component's score filtration, and the child matrices are computed once and reused for all parent branches. This establishes the claimed additive sum of exponential component costs.

If S includes an extra verifier product width, the full automaton has O((n+1)^3 S d) states per layer. Matrices and grammar table sizes are polynomial in this quantity and n, times the sum of exception branches. All nonnegative weights have polynomial bit length: there are at most 3^n words, at most polynomial-state-count^n matrix paths per word, and products of at most n input weights. The same bound up to polynomial factors holds for the partial grammar entries, and scores are at most n^2. The exact ordered Z is the appropriate initial-to-accepting block of the full transfer matrix.

## 5. Explicit family beyond the interval-demotion cut bounds

Let m=k*w with w>=2. Use m independent upper-ideal full P vertices. For each i=1,...,m place a lower binary stem immediately before P_i, reaching P_min(i+w,m). Give stems descending disjoint height bands below all P and no edges among stems. Choose rotating palettes {t,a} with t=i mod 3 and a=t+1 mod 3. In the gap between each stem and its first P anchor, insert z lower vertices with the stem palette and 2z upper vertices, half with the stem palette and half with palette {t,b}, where b is the remaining color. Give lower vertices smaller height than their stem, upper vertices larger height, all heights descending within each side; lower vertices reach the last upper vertex, upper vertices reach only themselves. Each stem reaches all its upper vertices, but no other B band produces an edge. The result on its local B component is K_(z+1,2z), with the stem on the lower side. Either stem color extends: if stem=t, take the lower side t and upper alternatives; if stem=a, take lower side a and upper t. No pendant vertex has a P neighbor. Every B component has k_C=0 using its own t, whereas all three two-palette types are numerous globally.

A stem imposes precisely that its P scope cannot contain both colors of its palette; any uniform P word is feasible, so every P color survives unary tests. The exact projected primal H is the wth power of the m-vertex path: two P vertices share some stem scope exactly when their distance is at most w. Distinct B components cannot create cross-scope conflicts. Its maximum degree is Theta(w), independence is ceil(m/(w+1)), and every cut after t<m P vertices has earlier active-boundary size min(t,w). Taking k=w=z growing gives original size polynomial in w, arbitrarily large unscoped cover and original treewidth, and no logarithmic-width selected interior cuts except near the initial endpoint. Thus the previous [interval virtual CSP](interval-virtual-conflicts-agent55.md) sufficient bound (bounded block alpha and small selected boundaries) does not give a polynomial guarantee here. The present theorem has w_P=0 (P itself independent) and all k_C=0, so it computes exact weighted and ordered-matrix counts in polynomial time. This is a separation of those sufficient parameters, not a claim that no other previous algorithm could solve the family.

## 6. Reproduction and limitations

Local reference upper_palette_grammar55.py implements sparse row transfers, the complete highest-stem recurrence, component-specific exceptions, noncrossing interleaving, and the active P-frontier DFA. Seed 5504047: 1125 scalar brute-force comparisons (966 positive, 639 mixed P/B, 483 multi-component, 438 nonzero exception); explicit nested weighted instance count 576; 250 ordered noncommuting 2-by-2 matrix comparisons against direct enumeration and matrix products. Three exact window-family comparisons (counts 22,26,120) and two large structural window families (3744 and 12800 vertices) passed. The large examples check the claimed parameters, not brute-force counts. The reference materializes sparse rows rather than all dense matrices. The general supplied-verifier composition is analytic.

PQUpperPaletteGrammar55.lean checks 12 local lemmas: mixed upper/lower edges, exact maximum reach, grammar caps and cross safety, finite-color palette identity and edge-score coverage, and crossing contact. Lean 4.36.0-rc2 kernel PASS with only propext and Quot.sound or no axioms. The full component forest, semiring and algorithm proof are analytic; source files to be attached in the checkpoint sequence.

This theorem combines earlier A38 common-palette scoring and A55 highest-stem/ordered component contraction with a new three-endpoint mixed-edge automaton, allowing arbitrary unscoped B graphs and component-local palette exceptions without any run-gap mask enumeration. Related prior external convex bipartite List-k results (Díaz, Yaşar Diner, Serna, Serra, 2020) handle independent bipartition classes; here the lower induced graph may have arbitrary edges and the result includes ordered matrices. External priority for this combination is not certified. The unrestricted §7(ii) problem remains open, especially if every connected B component has many exceptions to every color and P has no small ordered properness verifier.
