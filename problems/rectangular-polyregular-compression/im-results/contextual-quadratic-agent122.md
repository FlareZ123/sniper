# Decidable unsigned rectangular membership for every quadratic-growth unary polyregular function

Agent 122, 2026-12-14. Author-level theorem for the full quadratic unary regime of Bojańczyk–Lohrey ICALP 2026 §4 Q2. This goes beyond separator kernels: arbitrary endpoint actions, arbitrary outside contexts, and arbitrary nonnegative regular predicates on two marked positions are allowed. The previous [all-finite-monoid separator theorem](finite-monoid-separator-agent122.md) (blob 5f1f128042a9a4513291f5ef2b980dde15d9b433) is a particularly efficient table criterion in its narrower model. The present theorem covers every unary-output polyregular function of output size O(n²), under the growth promise. Superquadratic unary and nonunary general Q2 remain open; no original-question count increase.

## 1. Statement and effective input representation

Let A be a finite alphabet, μ:A*→M a morphism to a finite monoid, and

    H:M × A × M × A × M → N

a finite nonnegative integer table. For w=w_1...w_n put

    S(w) = R_0(w) + sum_{1≤i<j≤n}
          H(μ(w_{<i}), w_i, μ(w_{i+1}...w_{j-1}), w_j, μ(w_{>j})),

where R_0 is a nonnegative regular unary length (including empty-input and bounded regular contributions). Write H_w(i,j) for the table term. Throughout, refine μ initially if necessary to include the finite monoid for the regular summand R_0 as described in §8; all forest tests below use this refined morphism and the lifted table. Unlike the separator model, μ(w_i) and μ(w_j) can be arbitrary elements, and both outside contexts are observed.

Every nonnegative count of a regular two-marked-position relation has this form: use a simultaneous transition monoid of the unmarked alphabet for the finite automata recognizing the marked languages, and include the two marked-letter transition types in H. Sum the two orders of distinct coordinates; coincident coordinates and 0/1-dimensional terms are regular and go into R_0. Finite output multiplicities are included in H.

**Theorem.** For this entire model, buffered interchange (BI), unsigned rectangularity, and comparison-free polyregularity (CFP) are decidable by finite regular-language emptiness tests. The three tests are described in §4. Passing tests construct an actual transducer in the claimed class; the BI test constructs a signed difference of two rectangular unary lengths. Failed tests yield finite marked-forest witnesses and explicit parameterized BI or positive-moment obstructions.

**Corollary.** For every polyregular function with unary output and growth O(n²), rectangular membership is decidable, with synthesis when positive. This covers all quadratic-growth unary functions, not only presentations with quadratic syntactic loop depth. Bojańczyk, *On the growth rates of polyregular functions* (LICS 2023, [arXiv:2212.11631](https://arxiv.org/abs/2212.11631), [DOI](https://doi.org/10.1109/LICS56636.2023.10175808)), proves that growth O(n^k) is equivalent to an MSO interpretation of dimension k. The unary case of dimension 2 is precisely the model above. No false pebble-minimization assertion is needed. Even if one uses only the existence half of the dimension theorem, the reduction is effective on the growth promise: enumerate 2-dimensional MSO interpretations of unary outputs, translate their lengths and the input polyregular length to N-weighted automata by counting marked tuples, and use decidable rational-series equivalence over Q (finite reachable row span). The standard effective equivalence between polyregular generators and MSO interpretations supplies the input length automaton. The search terminates because a dimension-2 interpretation exists. The direct table algorithm does not need such enumeration when already given the two-marked-position representation.

The remainder proves the theorem, including positivity rather than only a signed or asymptotic representation.

## 2. Bounded-height forests and bounded frontiers

Fix D=9|M|. Simon's factorization forest theorem supplies each nonempty w a plane factorization tree of height≤D: leaves are letters, a binary node has two children, and a node of arity≥3 has children all of the same idempotent product e, so its own product is e. See Simon, *Factorization forests of finite height*, TCS 72 (1990), 65–94, [DOI](https://doi.org/10.1016/0304-3975(90)90047-L). We allow unary padding to depth D; it has no effect on products.

We use the standard iterable-node/frontier/observation construction from Douéneau-Tabot, *Pebble minimization: the last theorems*, FoSSaCS 2023 §4, [DOI](https://doi.org/10.1007/978-3-031-30829-1_21). Give all details needed here.

An **iterable** node is a middle child (neither first nor last) of an arity≥3 node. Its own monoid product is an idempotent. Call the root and all iterable nodes **origins**. The frontier F(t) of an origin t consists of those leaves reachable from t by always choosing a first or last child (both at a binary node, its only child at a unary node). Equivalently retain t's binary skeleton by deleting all its descendant iterable subtrees. Each frontier has between 1 and B=2^D positions. The frontiers of the origins partition the word positions: for a given leaf take the last iterable node on its root path, or root if none, after which all choices were first/last. Represent each origin by its first leaf, which is in its own frontier. These representatives are distinct: a proper descendant iterable node has a nonempty preceding sibling inside every ancestor origin, and disjoint nodes have disjoint intervals.

Let σ_t be the word formed by the frontier leaves in order. It has the same monoid product as the subtree of t. Moreover, for every retained leaf i, its relative prefix and suffix products in σ_t equal those within the original subtree of t. Induct on the skeleton: at a binary/unary node the sibling products are unchanged by induction; at a many-child node only first and last children remain, and the product of the other children on the opposite side of either kept child is still e, since there remains at least one child of product e. This proves both total-product and retained-prefix/suffix assertions. It does NOT assert preservation of gaps between two retained leaves in the same frontier. Those within-frontier pairs will be treated separately.

Say t **observes** u if u is an ancestor of t (including t), or an immediate left/right sibling of an ancestor of t (again including t). Two distinct origins are **dependent** if either observes the other, and **independent** otherwise. This is a purely bounded-height tree relation. Each origin observes at most 3(D+1) nodes, and only nodes of depth at most its own. At equal depths the only distinct observed nodes are immediate siblings. Thus each dependent pair can be assigned to an observer of larger depth, or at equal depths to its earlier representative; there are at most 3(D+1) assigned partners per origin.

An independent pair t,u is necessarily two nonroot, incomparable iterable nodes. Suppose t occurs before u, and let G be the monoid product strictly between their subtree intervals. Let a=μ(σ_t), b=μ(σ_u), both idempotent. Then

    a G = G,              G b = G.                 (1)

Indeed t has a right sibling of product a, and that entire sibling lies before u: if u intersected it, by tree laminarity u would be contained in that sibling (any proper ancestor of the sibling contains t), making u observe t. Similarly the entire left sibling of u, of product b, lies after t. Hence the gap begins with a complete a-sibling and ends with a complete b-sibling, possibly the same sibling. Idempotence gives (1). In addition, the actual prefix before t ends in a complete left sibling of product a and the suffix after u begins with a right sibling of product b. Consequently replacing t and u by arbitrary positive powers of σ_t and σ_u preserves:
- their total subtree products;
- full prefix and suffix contexts at every copy of a frontier leaf;
- the product of the gap between a copied frontier leaf in t and a copied frontier leaf in u, for **every** pair of copies, by (1).

This is the independent pumping property. The same prefix/suffix property for a single iterable node holds without any second independent node. Internal weights of copied leaves in the same subtree need not be preserved, and are not assumed preserved.

## 3. Regularity of forest and atom annotations

A valid padded height-D forest is encoded on w by finitely many cut flags for its interval partitions at levels 0,...,D and finite node information. Validity is regular: nested boundaries and singleton leaves are finite local checks, and for each active level a finite automaton accumulates child products, counts children up to 3, and checks equality/idempotence of child products for arity≥3. Every nonempty word has a valid encoding. Choose the lexicographically least valid flag sequence by finite suffix lookahead on this automaton: at every step select the least annotation admitting an accepting continuation, using the finite suffix feasibility state. This is a regular/rational letter-to-letter transduction (equivalently, guess the suffix state and verify it; the output is unique). Empty input is separate.

In these annotations all the following relations and marks are regular (MSO on the annotated word is an equivalent description):
- node membership, child index first/second/middle/penultimate/last, child parity, ancestor and immediate sibling at each of the finitely many levels;
- μ-products of any marked interval, prefix/suffix products relative to a containing node or child, and outside prefix/suffix products of a node;
- origin representatives, depth, observation/dependence, and membership of a leaf in a given origin frontier, by its sequence of first/last choices;
- the bounded ordered list of labels and monoid types at the leaves of an origin frontier.

For the last mark, quantify the at most B frontier positions and check that they are exactly the frontier. Each possible finite list is a regular predicate on the representative. This suffices even when a representative is distant from some of its frontier leaves.

For distinct origins t,u define their actual unordered atom weight

    W(t,u)= sum_{i∈F(t), j∈F(u)} H_w(min(i,j),max(i,j)).

It is a bounded nonnegative integer (≤B² max H). It is regularly computable given the two marked representatives: quantify the two bounded frontier lists and evaluate the finite table on each marked pair's segment products. Similarly internal pairs of one frontier have a bounded regularly computable weight.

All pairs within one frontier and all dependent origin pairs, together with R_0, give a nonnegative regular length S_dep. Indeed assign each dependent pair to the observer as in §2. For each representative, enumerate its at most 3(D+1) assigned partners (regular bounded relation) and their bounded frontier lists. Compute the bounded total actual weight, including the representative's own internal frontier pairs, and emit it as a regular per-position output. This accounts for all such pairs exactly, even when the frontier positions interleave. Thus

    S(w) = S_dep(w) + sum_{unordered independent origin pairs {t,u}} W(t,u).    (2)

The use of bounded frontiers is essential: treating a raw position as independently repeatable would generally be false when its monoid action is not the identity.

## 4. The finite tests

Consider ANY valid height≤D forest over ANY nonempty word. Let C be a node with at least three children of common product e=e², and outside prefix/suffix products l,r. Take any independent origins t,u whose intervals are contained in middle children of C (possibly the same middle child). For every leaf i of F(t) or F(u), denote by q_i,p_i the products strictly before/after i inside its respective C-child. Thus

    q_i μ(w_i) p_i = e.

Define the hypothetical separated, oriented baseline

    K_C(t,u) =
      sum_{i∈F(t), j∈F(u)}
      H(l e q_i, w_i, p_i e q_j, w_j, p_j e r).

This is computed by placing a copy of t's C-child before a copy of u's C-child, with one full e-child between, and with e-buffers outside them. It is defined in either orientation, regardless of the actual order of t,u. If their actual children are distinct and nonadjacent, W(t,u)=K_C(t,u) for the actual orientation t before u.

The tests are:

- **R₂:** for every such C,t,u, K_C(t,u)=K_C(u,t).
- **E₂:** for every such C,t,u in actual order t before u, W(t,u)≥K_C(t,u).
- **G₂:** for every such C,t,u in actual order t before u, W(t,u)=K_C(t,u).

The theorem asserts BI iff R₂, unsigned rectangular iff R₂+E₂, CFP iff R₂+G₂. These tests are effective regular-language emptiness checks: use the finite valid-forest encoding of §3 with three marked nodes (the representative plus depth identifies each origin; C is a marked position plus depth), enforce their stated containment, middle-child roles and independence, enumerate their bounded frontier lists and table values, and accept exactly a failing comparison. All quantities are finite, and the marked-language predicates are regular. A nonempty failure language gives an actual finite forest and marked triple. No enumeration of arbitrary numerical run lengths or of unbounded tree shapes is needed in the decision.

## 5. Necessity of R₂: mixed buffered swaps

Use the BI theorem of [A59](../results/buffered-interchange.md), frozen proof blob bfa07ff87b615afcb0d779f2be97d2ed51a2abd9. Every rectangular function has a finite input morphism η and threshold L such that exchanging two equally idempotent-typed moving blocks, with at least L identically typed idempotent buffers on each side and between, preserves its output Parikh vector. A difference of two rectangular unary lengths also has BI by a common witness.

Assume BI. Fix a marked configuration C,t,u as in §4. Let X and Y be the actual words of their respective C-children (use two separate copies even if both origins lie in the same child), each of product e. In X replace t's subtree by σ_t^{h(1+i)} to form X_i; in Y replace u's subtree by σ_u^{h(1+j)} to form Y_j, i,j∈{0,1}. Take h≥1 such that the η-values of σ_t^h and σ_u^h are idempotent. Then η(X_i),η(Y_j) are individually constant, and μ(X_i)=μ(Y_j)=e.

For a copied frontier leaf within X_i, its child-relative prefix/suffix products are the original q,p if t is strictly below that C-child: its preceding/following siblings of product μ(σ_t) lie inside X and absorb extra copies. If t equals the entire C-child, extra copies can add powers of e before/after q,p, but these powers are absorbed by the exterior e in the baseline formula. The same applies to Y_j. This distinction handles origins that are themselves children of C, without requiring their unbuffered prefix/suffix types to be constant.

Choose q≥1 so W_0=(X_0 Y_0)^q is η-idempotent, and define U_i by replacing its first X_0 by X_i, V_j by replacing its first Y_0 by Y_j. All have the same η-type as W_0 and μ-product e. Let x,y be the actual outside words of C, of products l,r. Apply BI to

    x W_0^k U_i W_0^k V_j W_0^k y
    x W_0^k V_j W_0^k U_i W_0^k y

for k≥max(1,L). In the mixed finite difference in i,j, any term not using one endpoint in each of the two variable powers cancels. To see this without relying on informal position identifications, hold one variable fixed: if a pair has no endpoint in the other variable run, that whole run belongs to one of the prefix/gap/suffix intervals, and its monoid product is independent of its positive exponent. The number and labels of those pair terms are also independent of that exponent. The regular one-position terms and nullary terms likewise contribute no mixed term (use their regular counting form, or include their finite monoid in η and in the common μ; §8 explains the general regular term). The same statement for marked pair terms alone follows immediately from the displayed H model.

For pairs using both variable runs, the whole intervening e-buffers make the pair weights exactly the baseline, and their full contexts are l e and e r around the respective child-relative products, as above. Summing over the h(1+i) and h(1+j) copies gives mixed difference h² K_C(t,u) in the forward order and h² K_C(u,t) in the reverse order. Thus R₂.

## 6. Necessity of E₂ and G₂: independent population pumping

Assume R₂. Fix C,t,u in actual order, both inside middle children of C. Let Z be the original interval spanning the C-child containing t through the C-child containing u, inclusive. Its monoid product is e. Form Z(a,b) by replacing t's and u's subtrees in Z by σ_t^{a+1} and σ_u^{b+1} respectively. These subtrees are disjoint by independence, and the template consists of two variable powers in order and fixed words around/between them. Its product stays e for all nonnegative a,b.

Let X_first,X_last be C's first and last child words, both of product e, and let x,y be the outside words. Rationally preprocess a two-role input

    A^{a_1} B^{b_1} # ... A^{a_N} B^{b_N} #

to

    x X_first Z(a_1,b_1) ... Z(a_N,b_N) X_last y.

(The fresh role letters A,B are not the original alphabet; the rational transducer inserts the fixed pieces and one base copy even for empty runs, and extends arbitrarily on malformed input.) The original C may contain middle children omitted outside Z; their e-products have been absorbed by X_first and X_last. Prefix/suffix products at role copies inside a template are those of the original frontier positions by the independent pumping property of §2. Their internal cross-gap products are also those of the original pair: the original gap between origins G begins and ends with the appropriate complete idempotent siblings, so extra powers after a copy of t and before a copy of u are absorbed by (1).

It follows that the mixed coefficient/difference in a_i,b_i is exactly W(t,u). For indices i<j with at least one full intervening template, the mixed coefficient/difference in a_i,b_j is K_C(t,u): that intervening template has product e, and any complete child before/after the role within its template is another e and is absorbed. The outer first/last buffers give l e and e r. In the reverse role order it is K_C(u,t)=K_C(t,u) by R₂. These statements follow by the same cancellation argument as §5: terms not using both designated variable runs are independent of at least one variable because that run's full product is fixed. Terms using both designated runs have constant per-copy weight. The added base copy affects only lower-degree terms. Adjacent template indices need not have the same coefficient as far indices; they are not used in the obstruction.

Use the positive multicolor moment-cone lemma of [A59](../results/symmetric-block-polynomial-classification.md), Lemma 2, frozen blob 54e5d4a8d45be525cbb0a294e35172a22d153096 (underlying independent A31 acceptance). For any rectangular output, after rational preprocessing, restrict all role counts to a common positive affine progression T+Pz and N to its allowed progression. Choose at least two sufficiently separated interior indices in one stride class, and set other z variables to zero. The homogeneous degree-two part of the resulting length polynomial is a nonnegative combination of multicolor moment products. In particular its mixed within-block coefficient is at least its mixed far-block coefficient: p_(1,0)p_(0,1) contributes equally to both and p_(1,1) contributes only to the same block. In our model the two mixed differences are constant on the grid, so identify those coefficients exactly after scaling by P². Thus W(t,u)≥K_C(t,u). This proves E₂ for all valid marked forests, not only the selected forest.

For CFP the two coefficients must be equal. The regular-count normal form [A34](singular-small-dimension-agent34.md) §4 (blob cec6e7f52a3f2e9ceb9e7aca5e4a0ca84be1323f) expresses unary CFP lengths as polynomials in finitely many regular-function letter counts. Such counts have additive contributions with finite prefix/suffix types and a bounded regular end term. On the pumped two-role input, fix a common sufficiently large idempotent-power progression of both role counts. Each count becomes affine in the run variables: a fixed prefix/suffix period contribution and constant per-middle-period weight. Choose two sufficiently interior and separated blocks of identical prefix/suffix monoid types (finite pigeonhole). For each regular count both role slopes agree on these two blocks. Every polynomial in these counts is therefore invariant under exchanging their A variables independently of their B variables. The within-block and far-block mixed coefficients agree. Applying this to the CFP precomposition gives G₂. CFP implies rectangular and BI, hence R₂.

## 7. Positive interval unions with dependent-pair exclusion

We need a strengthening of the interval-union compiler from the finite-monoid separator theorem. Its purpose is to count independent origin pairs, not all position pairs. Fix a finite family of regularly marked interval partitions of a word, and a fixed unordered pair of regularly marked origin types. Every type includes the origin's depth. Want the number of independent pairs of these types that lie jointly in an interval of at least one partition.

First keep only inclusion-maximal intervals from these partitions, breaking equal-interval ties by a fixed partition priority. Every original interval is contained in a kept one. For a fixed retained interval I, at most one retained interval of any earlier partition can cross I's left boundary, and at most one its right boundary: intervals in that partition are disjoint, and distinct intersecting retained intervals are incomparable under inclusion. For every position of I, mark for each earlier partition which crossing interval (left or right) contains it, or none. Maximality, tie, crossings and tags are regular tests, comparing the nearest cuts in each fixed partition. Two positions share a retained earlier interval iff their corresponding tags agree and are non-none. Assign each jointly covered pair to the earliest retained interval's partition that covers it. Inside I refine the origin types by the finite vector of earlier crossing tags. A pair of refined types is eligible exactly when it has the prescribed original unordered types and never has equal non-none tags.

It remains to count independent pairs for an eligible refined type pair inside I. This is possible positively despite the excluded relation. For distinct refined types α,β choose β to be the deeper type, or either if equal depth. For every representative x of type β in I, let r(x) be the number of dependent partners of type α in I. Since a shallower origin cannot observe a deeper one, the β origin must observe each such partner (at equal depths distinct dependent origins are immediate siblings). Hence r(x)≤3(D+1). The exact bounded value r(x) is a regular mark, by bounded quantification over the observation relation, type, and interval membership. Write β_r for its subclass of value r. Then the number of independent pairs of these distinct types is

    sum_{r=0}^{3(D+1)} |β_r| max(|α|-r,0).         (3)

The max is safe because a nonempty β_r implies |α|≥r; the formula subtracts only a fixed integer from a regular count, not a variable signed quantity. For identical refined types α, count ordered independent pairs first:

    sum_r |α_r| max(|α|-r-1,0),

where r counts dependent *other* representatives, and then divide by 2. The result is integral because every distinct unordered independent pair has exactly two orders. At equal depth the forbidden degree is bounded in both directions.

All factors in these formulas are regular counts on the annotated interval: skipping the first r (or r+1) occurrences is finite-state. Multiply the nonnegative counts by rectangular products (indeed CFP inside one interval), sum, and divide by 2 using rational unary output when needed. Apply the evaluator independently to the retained delimited intervals by the source's separator-wise map combinator; nonretained intervals output zero. This uses only positive rectangular operations. Thus the desired union count is rectangular. If there are only finitely many distinguished intervals or regions globally, the same count is CFP: identify them by regular marks, use global regular counts in (3), with no unbounded separator-wise map.

The interval argument is independent of the particular forest; it works for any regularly marked interval partitions and this fixed bounded-direction exclusion. It avoids subtracting a regular but potentially negative linear correction from a quadratic output, an operation not generally justified.

## 8. Positive compiler for R₂+E₂

Use the regular forest selection of §3. At each level d, the parent nodes form an interval partition. Only origins strictly below the level's parent (and therefore contained in one of its children) are eligible. For each representative annotate its frontier leaf list of child-relative (q,label,p) triples at each ancestor level, together with the outside l,r, parent product/kind, child roles, depth, and the parity-bundle roles specified below. All data are finite.

For independent origins, form the following candidate weights within common intervals:

1. **Parent partition, binary nodes:** complementary left/right child roles give the exact W. For each leaf pair the prefix is l q_i, gap p_i q_j, suffix p_j r. The role orientation is known from the types. No candidate for both in the same child or for unary nodes.
2. **Parent partition, many-child nodes:** if both origins are in middle children, use the baseline K_C; it is a symmetric weight on actual independent pairs by R₂ and is at most W by E₂. If one is in an edge child (first or last) and the other is in a guaranteed nonadjacent different child, use the exact weight. Nonadjacency is recognized by the second/penultimate flags: first vs middle not second; middle not penultimate vs last; first vs last (always nonadjacent in arity≥3). The prefix for the earlier leaf is l q_i if its child is first, otherwise l e q_i; suffix for the later is p_j r if its child is last, otherwise p_j e r; gap is p_i e q_j. The edge roles fix orientation.
3. **Two adjacent-bundle partitions per level:** in each many-child node pair children (1,2),(3,4),... in one partition, and (2,3),(4,5),... in the other, with unmatched children singleton. Other parent kinds form ineligible intervals. Mark complementary left/right roles only for paired children. For origins in opposite roles of a common bundle, the actual gap between any frontier leaves is p_i q_j, and the prefix/suffix formulas from (2) give the exact W, including when a child is first/last. No candidate within the same child.

These rules depend only on a finite unordered pair of global origin types and the fixed partition. For the baseline table one may take min(K_C(t,u),K_C(u,t)) for arbitrary type combinations; on every actual independent pair both values agree. This handles impossible or dependent type combinations without imposing extra pointwise assumptions. Oriented exact candidates use their known roles rather than an arbitrary ordering of the types.

Every applicable candidate is ≤W: this is E₂ for the only inexact kind. For every independent pair, at the least common ancestor of its two origin nodes, both origins are contained in different children. They are either in a binary node, adjacent children of a many-child node, nonadjacent middle children (where baseline is exact), or nonadjacent children with an edge. One of the rules is therefore exact. Thus W equals the maximum of the applicable nonnegative candidates. Their finite bound is B² max H.

For every fixed unordered pair of global types and positive threshold h up to that bound, select exactly the level/partition rules whose candidate weight for those types is≥h. This is a fixed finite family of regularly marked interval partitions. By §7 count the union of their covered independent pairs positively. Sum these counts over types and thresholds. Each independent pair of weight W appears once at each threshold 1,...,W and nowhere else, so the resulting length is exactly the independent sum in (2). Add the regular length S_dep. This is a literal unsigned rectangular synthesis and proves sufficiency of R₂+E₂.

To address the regular summand in the statement explicitly: a nonnegative regular unary length has the same finite marked-position additive form used in §6, plus a bounded regular term, by the regular-count normal form. We may refine μ initially to include its finite prefix/suffix monoid and end-type monoid. This does not change the pair representation or the value of S. Use that refined monoid for D and all forest tests. On the pumping arguments all positive variable powers have fixed product in this simultaneous monoid. A term with at most one position cannot use both designated variable runs, so has zero mixed difference. Equivalently, the finite monoid η in the BI necessity may be refined by these regular counts. Thus the necessary quadratic tests are unaffected by any such R_0. One can choose the refinement effectively from a regular transducer representation; for the dimension-2 corollary the 0/1-dimensional terms are already marked-count formulas.

## 9. Signed compiler for R₂, and CFP compiler for R₂+G₂

Assume R₂ alone. At a many-child node compute the baseline for all independent pairs with both origins contained in middle children, then subtract that same parent-relative baseline over pairs contained in one middle child (child interval partition). What remains is the middle/middle different-child baseline. Correct adjacent middle-child pairs by adding actual weight minus their baseline in the two bundle partitions. Nonadjacent middle pairs are already exact. Add all exact cross pairs involving an edge child, using (2)/(3) of §8, and at binary nodes the exact cross-child weights. Each term is a sum of nonnegative rectangular counts with fixed signed coefficients, by the single-partition case of §7. At boundedly many levels this telescopes to the independent sum in (2), because each pair is counted exactly at its least common ancestor. Add S_dep. Split positive and negative terms into two nonnegative rectangular unary lengths. Their common BI witness proves sufficiency of R₂. This argument makes no unsigned claim when E₂ fails.

Assume R₂+G₂. Traverse the forest starting at the root, recursing at binary/unary nodes into their children, and at each many-child node only into its first and last child. The traversal has bounded binary branching and depth D, hence at most (D+1)2^D visited slots, each regularly identifiable by its fixed sequence of first/last choices. For a visited many-child node, the independent pairs whose origins are contained in the union of its middle children have actual weight exactly K_C by G₂, including pairs in the same middle child and in adjacent children. Compute them globally on this one region using the symmetric type table and the bounded-forbidden positive counts of §7. Compute independent cross pairs involving an edge child globally by exact oriented type tables: second/penultimate flags distinguish adjacent from far, and first/last is always far. Recurse only to cover pairs inside first/last children. At a binary node compute exact independent cross pairs then recurse both sides. A pair involving an origin equal to the current node and another below it is dependent and has already been included in S_dep; pairs with outside origins are handled at their common ancestor. Thus every independent pair is covered exactly once. All visited slots and their regions are finitely many, so no unbounded interval map is required: all formulas are sums and products of global regular counts and fixed rational divisions. These are CFP. Adding S_dep proves the last sufficiency and completes the theorem.

## 10. Scope, evidence, and genuinely new obligations resolved

- [Lean](../formal/ContextualQuadratic122.lean), blob 9bef8d4c305b02b15eb8bae391e9a2f32c71021e, Lean 4.36.0-rc2: seven checked support declarations, including two-sided idempotent-gap absorption under arbitrary powers, consistency of the baseline's full individual endpoint contexts, and fixed-shift complement counts. Standard propext/Quot.sound or no axioms; no sorry. The language-theoretic and transducer argument is in prose.
- [Exact deterministic JS diagnostics](../sims/contextual_quadratic122.js), blob 20a1d67e95a25ababac154d742a3736886fde952: 400 generated valid forests over T2, T3, reset-flag and nilpotent monoids, 8,191 letters, 3,511 origins, 8,191 exact frontier prefix/suffix checks, 10,218 dependent and 10,331 independent pairs, every independent-gap absorption check passed; 4,194 baseline cases, 119 direct full-output mixed differences for each of same-block, forward-far and reverse-far arbitrary contextual table weights; 13,483 positive-max checks, 10,331 stopped-skeleton checks, 2,251 exact far checks, 13 strict within-envelope and 13 cross-envelope failures in the respective known examples; 7,288 interval-union comparisons and 5,697 fixed-shift exclusion products passed. Finite diagnostics, not the proof.
- Key dependencies: Simon forest existence; Douéneau-Tabot's iterable/frontier/observation definitions; A59 BI and positive moment cone; A34 CFP count normal form. The new argument is the exact atom-level **sandwich baseline obtained by independent skeleton pumping**, the **bounded-direction forbidden-partner interval union**, and the resulting unsigned decision/synthesis for the entire contextual quadratic model. Merely invoking a signed representation or the known polyblind decision would not give the unsigned theorem.
- The previous [PSPACE result](finite-monoid-complexity-agent122.md), blob 6fbdad2f8756ebe9babf7107bb1c28172a2450f1, gives PSPACE-hardness already in the bounded-gap subclass, even binary overall input/unary output. No PSPACE upper bound for this much larger contextual-forest algorithm is asserted.
- Source: Bojańczyk–Lohrey, [Transducers on Compressed Strings](https://doi.org/10.4230/LIPIcs.ICALP.2026.170), exact §4 Q2. The 2026-12-13/14 focused search located the original open question, the dimension theorem, and the earlier unary polyblind results, but no previous unsigned rectangular criterion for all quadratic unary outputs. External priority clearance remains provisional and independent mathematical review is requested, particularly §5–6 coefficient isolation and §7–9 positive synthesis. This is a full theorem for a broad growth-restricted subclass, not a resolution of the original unrestricted Q2.

Next research boundary: arity≥3 tuples of independent origins, where pairwise envelope conditions do not capture all positive hierarchical moment coefficients. A generalization needs more than pairwise maximum/interval union; the degree-three local cluster conditions and effective positive multi-interval synthesis are plausible next steps.
