# General fixed-density rooted-extension maximum: candidate solution for all fully grounded patterns

Agent 45, 2026-11-30. This manuscript answers the general question posed in Vakhrushev–Zhukovskii, arXiv:2306.06243v1, §1, p. 2, for fixed p∈(0,1) and every fixed fully grounded rooted graph. It removes the full-interaction and asymmetry restrictions of [the multilevel cascade theorem](generic-rooted-extension-cascade-agent45.md). The limit is specified by an explicit finite-depth Poisson construction with shared rows and vertex-exclusion constraints. All normalizing constants are given. This is a candidate complete proof, pending independent review and literature/novelty certification; it is not an increment of the verified solution count.

The crucial new points are (1) a connected-component split *within* equal-density levels, (2) identifying exact normalized score arrays as a single point event, (3) a general full-overlap collision lemma using the witness parent's incidence constraints and critical caps, (4) a finite transcript Bonferroni argument that avoids assuming independence or moment determinacy of a complicated random exploration, and (5) uniform truncation with equal-density components. Sections 2–7 are self-contained modulo standard concentration and finite-dimensional Berry–Esseen.

## 1. Statement, notation and source convention

Take G(n,p) with p fixed, a finite graph H with k≥1 distinguished ordered roots and t≥1 nonroots, and assume every root has a nonroot neighbor. Let X(P) count the non-induced rooted subgraph copies extending an injective assignment P of the roots. As in the source, edges between the roots are not required. Let m_B be the number of nonroots with exact root-neighbor set B⊆[k], f the number of edges among nonroots, A the number of automorphisms fixing the roots pointwise, and m=n-k. For labeled extension embeddings use A=1 instead. Set

    r=p(1-p), θ=√r/p,
    K=p^(f+Σ_B |B|m_B)/A,
    w_T=θ^|T| Σ_(B⊇T) m_B   (∅≠T⊆[k]),
    F_J=(n-|J|)^(-1/2) Σ_(v∉J) ∏_(i∈J) [(A_iv-p)/√r],
    L(P)=Σ_(∅≠T⊆[k]) w_T F_(P(T)),
    U=√(2 log n).

All singleton weights are positive. Other weights may be zero. The theorem in fact applies to any fixed such nonnegative feature array, regardless of whether it is derived from a rooted graph.

Form V(S)=Σ_(∅≠T⊆S)w_T². Starting A_0=∅, take B_j to be the inclusion-largest nonempty subset of the remaining roots maximizing

    ρ_j = [V(A_(j-1)∪B_j)-V(A_(j-1))]/|B_j|,

and put A_j=A_(j-1)∪B_j. Stop when A_l=[k]. Existence/uniqueness of the largest maximizer and ρ_1>...>ρ_l>0 follow from supermodularity (Section 2).

Within B_j, make a hypergraph whose edges are all nonempty T∩B_j for w_T≠0, T⊆A_j. Split B_j into its connected components B_(j,a), a=1,...,c_j (singletons count as components). These are the elementary blocks. Write E=B_(j,a), ℓ=|E|, Aprev=A_(j-1). Its increment is

    L_E(P)=Σ_(T⊆Aprev∪E, T∩E≠∅) w_T F_(P(T)).
    σ_E²=Σ_(T⊆Aprev∪E, T∩E≠∅) w_T²=ℓρ_j,
    H_E=L_E/σ_E,  c_T=w_T/σ_E.

Every feature in L occurs in exactly one increment, namely at the last greedy level it meets and the unique component there that it meets. Its *active anchor* coordinates are those members of Aprev that appear in a nonzero coefficient of this increment. The normalized residual coefficient array c, with distinct active anchor labels held fixed, is a finite pattern on its new coordinate set E and its active anchors. Let Γ_E be the group of permutations of E that preserve this array while fixing the anchors pointwise. Define

    g_E=|Γ_E|,
    h_E=B((n)_ℓ/g_E),
    B(N)=√(2log N)-(log log N+log(4π))/(2√(2log N)),
    Y_E=h_E(H_E-h_E),
    β_j=√ρ_j.

For S⊆E put d_E(S)=Σ_(T⊆Aprev∪S, T∩S≠∅) c_T². Then d_E(S)≤|S|/ℓ. Let C_E be its proper nonempty equality subsets. For independent standard normals N_i, i∈E, with average Nbar, set

    I_E=Pr(Σ_(i∈S)(N_i-Nbar)≤0 for all S∈C_E).          (1)

For empty C_E use I_E=1. The connected-component split ensures I_E>0, even when some equality subsets exist.

Here is the explicit random variable W giving the answer.

**Poisson exploration.** A row key consists of a normalized elementary coefficient array with active anchor coordinates replaced by already chosen distinct vertex labels, modulo relabeling of the new coordinates. Include the number ℓ of new coordinates. In particular, two arrays with no active anchors that differ only by a permutation of new coordinates have the same global row key, including when they arise at different greedy levels with different original (unnormalized) weights. Arrays proportional by a positive factor are identical after normalization. Row keys include actual anchor labels, not just abstract anchor types.

For each distinct key independently take a PPP of marks y∈R of intensity I_E exp(-y)dy. Here I_E and g_E are determined by the normalized key, so they agree across all its occurrences. Each point of this PPP is given ℓ distinct fresh vertex labels, never used at another point of any row, and the normalized array on those labels and the fixed anchor labels. There are exactly g_E assignments of the new roles to those labels preserving that array. Allow all of them. When the same key is queried again, use the same points and labels, not a fresh PPP. Formally one may use countable recursive labels (key, point rank, position), with a canonical ordering of each key's new coordinates; row keys only contain finitely constructed anchor labels, and a distinct row has independent randomness. A PPP has a decreasing sequence of marks tending to -∞, so ranks are well-defined.

Starting with the empty placement, at each level j and for every valid prior prefix placement of Aprev, form the key of each component E after fixing its active anchors to the prefix labels. Choose one point from each of these rows and an allowed orientation of its new labels, subject to all new labels being distinct from each other and from the entire prefix, including inactive anchors. Extend the prefix by the resulting assignments. At the last level every resulting complete placement has real score

    Σ_(j,a) β_j y_(j,a).

Define W as the supremum of these scores. The same row may supply different points at different levels or components; vertex exclusion prevents using the same labels twice in a single placement. Section 7 proves W is finite, attained, continuous in distribution, and nondegenerate.

**Main theorem.** With the above deterministic constants,

    [max_P X(P) - K m^t - K m^(t-1/2) Σ_E σ_E h_E]
       / [K m^(t-1/2)/U]    ⇒    W.                        (2)

All terms and the distribution construction depend only on p and the rooted pattern. This gives an affirmative answer to the full fixed-density question in arXiv:2306.06243 §1, not just the symmetric subcase or the Fig. 2 example. If desired the law can be approximated by truncating all PPP marks to [-D,D] and enumerating the finite exploration, then taking D→∞; the truncation proof below controls the error. No closed elementary CDF is claimed in full generality.

## 2. Deterministic reduction and density blocks

Condition on all edges incident to the root placement. Write C_B for the number of exterior vertices adjacent to all roots in B, C_empty=m. The number of labeled nonroot assignments satisfying all required root incidences is ∏_B C_B^(m_B)+O(n^(t-1)), since assignments with repeated labels number O(n^(t-1)). Conditional expectation of the extension count is p^f/A times this expression, up to the same error. For t≥2 changing a single exterior edge changes X by O(n^(t-2)); the bounded-difference inequality over O(n²) independent exterior edges and a union bound over at most n^k root placements give uniform error O_P(n^(t-1)√log n). For t=1 the conditional count is deterministic. Also uniformly C_B=mp^|B|+O_P(√(n log n)) by concentration of bounded independent sums and the same union bound. Expanding the product around these means, its remainder of degree at least two in the deviations is O_P(n^(t-1)log n). The exact identity A_iv=p+√r(A_iv-p)/√r shows that the linear term has coefficient w_T on feature F_T. Using the full exterior of the root placement rather than the exterior of a feature's own set changes its normalized value by O(n^-1/2) uniformly. Therefore

    X(P)=K m^t+K m^(t-1/2)L(P)+O_P(n^(t-1)log n),        (3)

uniformly in P. This uses the source's non-induced subgraph convention: each actual rooted copy corresponds to exactly A embeddings; for labeled embeddings A=1. The error in (3) is o_P(n^(t-1/2)/U). Ungrounded roots can be discarded without changing the maximum at this scale (removing them only changes the excluded nonroot labels by finitely many vertices, hence O(n^(t-1)) copies). The source restricts to fully grounded patterns; an entirely ungrounded pattern is not part of its question.

The function V is supermodular because each nonnegative term w_T² multiplies the indicator T⊆S. For fixed Aprev the residual function of B is also supermodular, zero at ∅. The union of two maximizing-density sets is again maximizing, by supermodularity and the upper bound on all densities (including their intersection, with zero value if empty). Thus an inclusion-largest maximizer exists uniquely. The next residual maximizing density must be strictly smaller: otherwise adjoining its set to the preceding maximizer improves that density or contradicts its inclusion-largest property. Positivity follows from singleton weights. The residual density inequality on every S⊆B_j is

    V(Aprev∪S)-V(Aprev)≤ρ_j|S|.

No residual feature can meet two different connected components of the residual hypergraph. Their variances therefore add to ρ_j|B_j|, while each is bounded by ρ_j times its size; hence equality holds individually. Dividing the subset inequality by σ_E² proves d_E(S)≤|S|/ℓ.

The critical family together with ∅ and E is a lattice under union/intersection, since d_E is supermodular and bounded by the modular |S|/ℓ. To see I_E>0, aggregate the residual squared coefficients by their nonempty new subset R⊆E; denote the square roots of the aggregated weights by q_R. They have total squared norm one, positive singletons, and connected support. Their subset variance function is d_E. With Z standard normal in this feature space and G=Z-q(q·Z), the Gaussian cap variables q_S·G have covariance d_E(S∩T)-d_E(S)d_E(T), equal on critical sets to the bridge covariance (|S∩T|-|S||T|/ℓ)/ℓ. Thus (1) is their joint nonpositive probability. The system q_S·g<0 for all proper critical S with g orthogonal to q has a solution: otherwise the elementary strict separating-hyperplane alternative gives a nonzero nonnegative combination Σ λ_S q_S proportional to q. Divide on each nonzero feature coordinate by q_R; the sums Σ_(S⊇R)λ_S would be the same for every support R. Compare each R with its singleton members. Every positive-λ set must then contain all of R whenever it contains one member, so be a union of connected components, impossible for a nonempty proper set in connected support. Hence the strict Gaussian cone has positive measure. If there are no constraints this is immediate. This also explains why it is necessary to split disconnected equal-density blocks: without splitting, their jointly critical component caps would force a Gaussian equality and zero intensity.

## 3. Moderate deviations and good compact events

Fix any finite number of actual endpoint labels and features. In each feature remove all these endpoints from the exterior sum. Its change is O(n^-1/2) deterministically. Given all edges among the endpoints, the remaining feature vector is a normalized sum of independent bounded identically distributed vectors, with covariance identity on distinct nonempty feature sets, up to the O(1/n) normalization change. Orthogonality is exact for the centered Bernoulli products before this normalization change: for distinct subsets, at least one independent centered factor occurs just once. At parameters λ=O(U) the log mgf is

    ||λ||²/2+O(U³/√n),
    gradient λ+O(U²/√n), Hessian Id+O(U/√n).              (4)

All errors are uniform over the finite endpoint assignments and internal-edge values. We use the following consequences, also proved in the companion manuscripts.

For d orthogonal unit score directions H_i, and thresholds z_i between positive constant multiples of U, the joint upper tail is

    (1+o(1)) ∏_(i≤d) φ(z_i)/z_i.                       (5)

Tilt by Σ z_i c_i. The mean error is o(1/U), covariance tends to identity, and undoing the tilt gives exp(-Σ z_i²/2+o(1)) times the integral of exp(-Σ z_i(H_i-z_i)) over the upper orthant. Under the tilted Gaussian this integral is asymptotic to (2π)^(-d/2)∏ z_i^-1. A fixed-dimensional convex-set Berry–Esseen bound of O(n^-1/2) (Bentkus, Theory Probab. Appl. 49 (2005), 311–323) applies uniformly under tilt: bounded third moments, covariance eigenvalues bounded away from zero. Successive integration by parts of the product bounded-variation exponential weight against rectangles incurs only O(n^-1/2), negligible relative to U^-d. With extra finitely many half-space constraints on the residual, intersections of these rectangles and half-spaces are convex, so the same bound applies. Under the tilted Gaussian each H_i-z_i tends to zero in probability under the exponentially weighted orthant integral, and its orthogonal residual tends to the standard Gaussian on the orthogonal complement. Thus extra caps whose limiting boundary has Gaussian probability zero multiply (5) by the corresponding Gaussian probability. Orthogonal feature-support groups give independent Gaussian factors. All estimates are invariant under deterministic O(n^-1/2) threshold shifts.

For one elementary event E impose the following good caps:
- on each active feature, F_(P(T))≤√ℓ c_T U+(log n)^(1/4);
- on each critical S, H_(E,S):=Σ_(T⊆Aprev∪S,T∩S≠∅) c_T F_(P(T))/√d_E(S) ≤√|S| U-ε, with ε=(log n)^(-1/4).

Fix a compact window [-D,D]. Query component rows only at parent paths whose previous elementary increments all lie in this window. The caps change this entire exploration with probability o(1). For the individual cap, count all prior prefix assignments plus the current component assignment, at most n^(|Aprev|+ℓ). On each such assignment ancestor elementary directions are orthogonal to each other and to the current residual space. The joint Chernoff exponent for ancestor lower thresholds and current tail plus individual cap violation improves on -(|Aprev|+ℓ)log n by Ω(√log n)-O(log log n): in the current score-feature plane the extra exponent is (cap-c_T z)^2/[2(1-c_T²)] if c_T<1, with positive multipliers; for c_T=1 use the larger feature threshold alone. Thus the union bound tends to zero. For a critical S, count only the prior prefix and the new subset S, at most n^(|Aprev|+|S|) possibilities. The joint tail of the ancestor lower thresholds and H_(E,S)>√|S|U is O(n^(-|Aprev|-|S|)/U) by (5), so no such event occurs whp. For the strip between √|S|U-ε and √|S|U count full current assignments; conditional on all ancestor and current upper tails, H_(E,S)-√d_E(S)h_E has a continuous Gaussian limit of variance 1-d_E(S)>0, and √d_E(S)h_E=√|S|U+o(1). Its strip probability tends to zero. Formula (5) gives full tail O(n^(-|Aprev|-ℓ)), so a union bound excludes the strip as well. Sum over finitely many components and critical subsets. This argument also works for an individual query point that cannot be combined with other components; it only needs a valid earlier prefix.

For events with disjoint actual residual feature supports, (5) with all good caps gives, for fixed positive-length mark intervals J_E⊆[-D,D],

    Pr(all Y_E∈J_E, all good) ∼ ∏_E [g_E n^-ℓ I_E ∫_(J_E)e^(-y)dy].     (6)

Indeed h_E=B((n)_ℓ/g_E), and the normalized upper-tail probability is g_E n^-ℓ e^-y. Individual caps asymptotically cost nothing; critical caps have the Gaussian bridge probability (1), as shown in Section 2, and their separate residual spaces factor. Differences of joint tail probabilities give the interval formula. This is the basic asymptotic for collision-free finite diagrams, not a claim of global independence.

## 4. General overlap lemma: distinct score events cannot share new labels on compact windows

This is the essential step beyond the fully interacting cascade.

An **event identity** is the actual normalized coefficient vector on actual feature sets, including all zeros outside its support. All singleton coefficients on its new labels are positive; all singleton coefficients on anchors are zero. Therefore equality of event identities implies equality of the new-label set (the singleton support), of ℓ, of the active anchor set, of the row key, and of the mark Y and all caps. In particular it is a single point event even if several full prefix placements, role permutations or greedy levels query it. Deduplicate these identical events. A distinct event has its own normalized vector.

A finite diagram consists of finitely many elementary event occurrences, each with a *witness* earlier full prefix path in the diagram, and the events along these witness paths. The new labels of an occurrence are disjoint from its witness prefix. Some occurrences may have the same identity, which we collapse. Order distinct events by first occurrence in an order with witness parents before their queried event (e.g. by greedy level, then put any extra terminal queries after their witness paths). Each actual vertex in the diagram is a new label of some event. Call an overlap accidental if two distinct identities have intersecting new-label sets. We prove: for each fixed finite role-coincidence pattern of a diagram containing an accidental overlap, with v distinct actual vertex labels, the joint probability of all its distinct events being good and in [-D,D] is o(n^-v). There are O(n^v) assignments, so such diagrams make a negligible contribution to every fixed finite diagram count. The lemma includes queries that are only single component extensions of their witness parents.

Scale each event direction by √ℓ, so its coefficient array D has squared norm ℓ and lower and upper compact-window score bounds

    ℓ U - O(log log n/U) ≤ D·F ≤ ℓ U + O(log log n/U).

Retain the first occurrence of each actual feature across the ordered distinct events. For an event, let S be its new coordinates already seen at previous events. A discarded feature can have new-coordinate members only in S; the lost squared coefficient norm is at most ℓ d_E(S)≤|S|. The retained coefficient array R therefore has V0=||R||²≥v. Individual caps bound each discarded term by its squared coefficient times U plus O((log n)^(1/4)). The retained score is at least V0 U-o(U). If some loss inequality is strict, V0≥v+c for a fixed c>0 since the pattern is fixed. Chernoff at parameter U R gives o(n^-v), using (4).

Otherwise every loss is equality. If a proper nonempty S occurs, S is critical and every active feature of its residual subprojection was discarded. Its discarded score sum is at most |S| U-√|S|ε. For S empty no subtraction; for S full with equality the entire score is discarded and that node's redundant inequality may be omitted. Hence if any proper overlap occurs the retained lower bound is v U+cε-O(log log n/U); Chernoff at U R gives n^-v exp(-c ε U+O(log log n))=o(n^-v).

It remains to handle equality of every loss with only empty or full new-coordinate overlaps. Let b be the earliest full-overlap distinct event; its entire support is already retained. All earlier distinct events have pairwise disjoint new-label sets. Write D for b's scaled coefficient array, new-label set N_b, and R the final retained array. For each earlier event a with new-label set N_a meeting N_b, write S_a=N_a∩N_b, viewed in a's new roles. The S_a partition N_b.

**Key incidence observation.** Every b-feature is retained from an earlier event a introducing at least one of its b-new vertices, and every a-new member of that feature belongs to S_a. To prove it, a retained feature must contain at least one new label of its introducing event. Any member of the b-feature is either b-new or a b-active anchor. If a introduces a b-anchor in this feature, the witness prefix of b already contains that anchor, introduced by an event a' in the witness path. Before the first accident distinct events have disjoint new-label sets; therefore a'=a as identities. All new labels and all active anchors of a belong to this witness prefix (the active anchors of an identical event are identical as labels, irrespective of its orientation). Thus a's entire feature support uses labels in the witness prefix of b. It cannot contain a b-new label, by injectivity. This contradicts the definition of a b-feature. So no a-new member of a retained b-feature is a b-anchor; they must all be b-new, proving the observation. In particular no full-interaction hypothesis is needed.

It follows that the squared norm of R restricted to b's feature support, contributed by each earlier a, is at most ℓ_a d_a(S_a)≤|S_a|. The groups are disjoint by retention. Consequently ||R|_(supp D)||²≤Σ|S_a|=ℓ_b, and

    R·D≤ℓ_b

by Cauchy–Schwarz. If the inequality is strict, the extra b-tail together with the retained lower bound R·F≥v U-O(log log n/U) gives a strict exponent improvement: use parameter U(R+δD) for fixed sufficiently small δ>0. By (4) the probability exponent is at most

    -U²[v/2+δ(ℓ_b-R·D)-δ²ℓ_b/2]+O(log log n)+o(1),

which is o(n^-v).

If R·D=ℓ_b, equality holds throughout: R|_(supp D)=D; every nonempty S_a attains its variance bound; and the b-features retained from a are **exactly** all active residual features of a whose new subset lies in S_a, since their squared weights sum to the complete subset variance. If some S_a is proper in a's block, the critical cap for a bounds this group's score by |S_a| U-√|S_a|ε. If S_a is all of a's block, its compact upper bound is |S_a|U+O(log log n/U). Summing these groups, any proper S_a forces D·F≤ℓ_b U-cε+O(log log n/U), contradicting b's compact lower bound.

Thus all S_a must be full blocks of their respective a. If there is more than one such a, choose the earliest of them. Every b-feature with new subset contained in S_a was retained by a, by the incidence observation and uniqueness of the earlier new-label sets. Conversely every feature retained from a on b's support has b-new subset contained in S_a, since any other b-new vertex would have been introduced by a later event, not present in a's prefix or its features. Hence the b-subprojection on S_a equals a's complete scaled score, and its squared coefficient norm is |S_a|. This is a proper critical subset of b; b's cap forces this score ≤|S_a|U-√|S_a|ε, while a's compact lower bound is |S_a|U-O(log log n/U), a contradiction. If there is just one a, it has N_a=N_b, all its active coefficients are present, and its scaled array equals D. The normalized arrays are identical (same ℓ), contrary to b being a distinct event identity. This exhausts the equality case. The overlap lemma is proved.

For collision-free diagrams, distinct event feature supports are disjoint: every feature includes a label newly introduced by its event, and all other labels in it are from its new block or earlier witness prefix. If two events' features coincided, the earlier one would contain a label newly introduced by the later distinct event, impossible. Thus (6) applies to such diagrams.

## 5. Compact-window distribution via finite transcript inclusion–exclusion

We prove convergence to the specified shared-row exploration on every compact mark window. This section supplies the distribution argument even when row queries multiply and the total number of prefixes is a polynomial of Poisson counts; no assumption of exponential moments or moment determinacy of that total is needed.

In the finite graph, do the following finite-depth exploration with window [-D,D] and good caps. For every valid prefix of Aprev query each current component's row, including **all** its point identities with marks in the window and new vertices disjoint from that full prefix. The row contains no duplicates of the same identity; all role assignments realizing an identity are permitted. Record every point of every query, even if no full block combination uses it. Form all valid next prefixes by the prescribed disjointness checks. Iterate l levels. Same-key queries can use different inactive-parent exclusions; record the union of their actual queried points. An identity appearing in more than one query is recorded once, and from its new labels, coefficient array, and row key one recovers exactly which queries accept it (disjointness from that query's prefix). Each recorded point has at least one witness prefix. No global row-independence claim is made for the graph. As proved in Section 3, omitting caps changes this entire procedure with probability o(1).

For the limiting process use the same exploration with the independent PPP per key construction of Section 1. A previously unseen key creates fresh labels for all its points, hence none are excluded at its first query. A repeated key uses the same points and may exclude some for that prefix. The compact process is finite almost surely by induction: finitely many parent prefixes query finitely many keys, each with a finite window PPP, and finitely many role assignments and combinations are available. This argument does not require any moment bounds. Distinct point identities in this model have disjoint new-label sets by construction.

Partition [-D,D] into finitely many mark-color intervals with positive lengths. An abstract transcript H is a finite labeled diagram consisting of all queried point identities, their normalized coefficient arrays (on abstract labels), their new-label sets, and their mark colors, with all prefixes and queries generated by the recorded points. Require that distinct identities have disjoint new-label sets, and that the transcript be *consistent*: from the empty prefix, the deterministic exploration using only the recorded points produces precisely the indicated prefixes and queries, and every recorded point is accepted by at least one such query. The point identity defines its row key and which role permutations it realizes, so this consistency rule uses only the finite diagram. No query depends on a mark within its color interval, only its membership in the window. The set of isomorphism classes of finite transcripts is countable, including the empty one. Isomorphism is by bijection of abstract vertex labels preserving the arrays and colors, with fixed original root roles for the derived placements.

Fix such a transcript H with v abstract labels, e distinct point identities, and a finite set of queried row keys Q(H). Denote

    μ_a=I_a ∫_(color interval of a)e^(-y)dy,
    P_H=∏_(a∈H) g_a μ_a,
    Λ_H=Σ_(q∈Q(H)) I_q ∫_(-D)^D e^(-y)dy.

For an injection φ of H's abstract labels into [n], require its recorded events to occur and be good of the indicated colors. Then all derived witness queries exist in the actual exploration. Let K_φ be the number of distinct **extra** good identities in the union of these fixed queries, with marks in the window and not among the recorded identities of H. If K_φ=0, the entire graph exploration equals the embedded transcript: by induction over stages there are no additional queried points, hence no additional prefixes or queries. Conversely an exact transcript gives such embeddings. Thus if N_H^exact counts embeddings with no extra event, it equals |Aut(H)| times the indicator of that exact isomorphism class.

For each fixed r≥0, consider

    E Σ_φ 1_(recorded events occur and good) binom(K_φ,r).                (7)

Each term is a finite diagram of the e distinct recorded points and r additional distinct point identities, with the extras accepted by at least one of the fixed witness queries of H. Assign each extra to one such query by a fixed finite ordering if necessary; equivalently group by its row key and use membership in the union of that key's allowed queries. Each extra is required to be good and in the window. Order the H events by a witness order and put extras last. Any accidental overlap between distinct identities contributes o(1) by Section 4: for each fixed r only finitely many role coincidence patterns and query choices occur, and for v' actual distinct labels each contributes O(n^v')o(n^-v'). In the collision-free terms, extras use fresh distinct labels relative to H and one another, so an extra with a given key is valid for **every** query of that key. For a specified ordered list of r keys q_1,...,q_r, the number of assignments is asymptotic to

    n^(v+Σ ℓ_qi) / ∏ g_qi.

The factor n^v counts injections of the labeled H; each extra identity is represented by exactly g_qi new-role permutations for its fixed key. The event supports are disjoint, so (6) yields asymptotic expectation

    P_H ∏_(i≤r) [I_qi ∫_(-D)^D e^(-y)dy].

Indeed the g factors for extras cancel, while the g factors for labeled H remain. Sum over the finitely many ordered lists of keys and divide by r!, since the extras are unordered distinct identities in (7). We obtain the exact fixed-r limit

    (7) → P_H Λ_H^r/r!.                               (8)

This formula also handles r=0, and empty H with nonempty initial query list (derived from the empty prefix).

For finite n, the alternating partial sums of (7) bound E N_H^exact from above and below by the usual Bonferroni inequalities for zero extras, pointwise in each embedding φ. Taking n→∞ first and then the truncation order→∞ in (8), whose alternating exponential series converges absolutely, proves

    Pr(graph transcript is H) → P_H exp(-Λ_H)/|Aut(H)|.                  (9)

For clarity, the same right side is the probability of H in the limiting shared-row model. An embedding of a labeled event into a PPP point of its anchored key has exactly g_a allowed bijections of its new labels; distinct identities of the same row select distinct points, giving the Poisson factorial Campbell measure. Row keys may depend on earlier vertex labels, but their equality in an injective embedding is determined by the abstract arrays and anchor labels, not by the mark values. Group all events of H with the same row key; these groups can be evaluated in topological order of anchor dependencies. A row key uses labels introduced in earlier witness events, and all occurrences of the key have exactly the same active anchor labels. Grouping therefore cannot create a dependency cycle: each member of a group has the same anchor-introducing predecessor events. Equivalently use the independent PPPs indexed by the countable recursive label keys defined in Section 1. Given the previously chosen labels, a distinct key's PPP is independent. For one row, factorial Campbell integration over the specified distinct point choices gives the product of the μ factors, with g_a choices of orientations; the probability of no other points in its window multiplies by exp(-I_q∫e^-y). If a row is reused its other queries simply filter these already chosen points, exactly as consistency requires. Multiply across the finite distinct rows. This yields expected exact labeled embeddings P_H exp(-Λ_H), hence (9). One may also derive it using the same fixed-r Campbell/Bonferroni calculation. In particular adaptive query choices are handled by the witness diagram integration; they are not assumed independent of previously selected scores.

The limiting finite exploration has probability one on these collision-free finite transcripts. Since (9) holds for every such isomorphism class, summing over any finite collection and then exhausting the countable set shows convergence in distribution on this discrete transcript space. It also proves that the total probability of all other graph structures, including any accidental collisions, tends to zero. No need to bound moments of the total adaptive query count. Finally refine the mark-color partitions. Tightness of the finite point counts follows from the transcript convergence for one coarse partition. Limiting marks are diffuse; approximating any score by its color interval incurs at most the fixed number of elementary components times the largest scale times the mesh. This yields compact-window convergence of the maximum and of the finite marked exploration (with the possible deterministic multiplicities of equivalent placements retained).

## 6. Uniform truncation: equal-density components cause no divergence

We must show that complete placements above a fixed normalized final score are captured by a fixed compact window with arbitrarily high probability. The proof extends the cumulative-bin argument to multiple components at a level.

Write b_(E,n)=U σ_E/h_E→β_j for E in B_j. Let x_(j,a)=b_(E,n)Y_E. For each full prefix path define s_0=0, s_j=Σ_(i≤j,a)x_(i,a). The normalized total score in (2) after projection is exactly s_l. Along a single injective path all its elementary score directions are orthogonal (each feature belongs to exactly one residual component/level). This also holds for any prefix followed by just one current component.

With probability tending to one, every feature of size≤k has absolute value ≤C U for a fixed large C, by (4) and a union bound over O(n^k) subsets. Hence all Y_E are within a fixed constant times U² on this event. For integer bins t_E≤Y_E<t_E+1 on a prefix path (possibly with one terminal component), formula (5) gives a uniform bound

    n^(Σ_E ℓ_E) Pr(all these bins) ≤ C exp(-Σ_E t_E).    (10)

For a bin t_E≤-ℓ_E log n, drop its constraint and use n^ℓ_E≤e^-t_E. For all other bins their lower score thresholds h_E+t_E/h_E are between positive constant multiples of U, so (5) applies to the remaining orthogonal directions. The identity exp(-(h+t/h)²/2)=exp(-h²/2-t-t²/(2h²)), with h/(h+t/h) bounded, proves (10); the finite g_E factors are harmless. The same proof covers upper-tail bins. Thus the expected count of prefix assignments satisfying a collection of bin constraints is bounded by C times the sum of exp(-Σ t_E) over its bins. It is enough to bound that sum uniformly.

We impose two kinds of prefix upper bounds inductively. At level i the *component extension caps* will be

    s_(i-1)+x_(i,a) ≤ K_i   for every valid prefix and single component extension,

and the full prefix bound s_i≤M_i for every valid complete level-i prefix. K_i and M_i are finite deterministic constants chosen in order. These are temporary high-probability bounds, not the good caps of Section 3.

Here is the required bin summation lemma. Put x'_(i,a)=b_(E,n)t_E, s'_i=Σ_(h≤i,a)x'_(h,a). Replacing actual x,s by x',s' changes every cumulative or extension bound by a fixed constant (all b bounded). Fix integer bins for s'_i, with q_i≤s'_i<q_i+1. In any full level i with component cap K_i+C, each x'_(i,a) has upper bound K_i+C-s'_(i-1). Since its sum with the other c_i-1 components is s'_i-s'_(i-1), it also has lower bound s'_i-s'_(i-1)-(c_i-1)(K_i+C-s'_(i-1)). Thus each x'_(i,a) lies in an interval with absolute endpoints O(1+|q_(i-1)|+|q_i|+|K_i|). As b_(E,n) are bounded away from zero, the number of integer t-tuples in these cumulative bins is bounded by a fixed polynomial in 1+Σ|q_i|+Σ|K_i|. A terminal level consisting of a single component needs no cap for this bound: its x' is determined up to a bounded interval by the two cumulative bins.

Let δ_n=max_E |1/b_(E,n)-1/β_level|→0. The exact relation between the t's and x's gives

    Σ_E t_E = Σ_i (s'_i-s'_(i-1))/β_i
                    + O(δ_n Σ_E |x'_E|)
             = s'_j/β_j - Σ_(i<j)(1/β_(i+1)-1/β_i)s'_i
                    + O(δ_n Σ_E |x'_E|),                            (11)

for any terminal depth j. The component caps just proved bound Σ|x'_E| by a constant times 1+Σ|s'_i|+Σ|K_i|, including a possible terminal single component. Since β_i strictly decrease between levels, all earlier gaps in (11) are positive. For large n the error coefficient can be made smaller than half every such gap and half 1/β_j (if j=1 just the latter). With earlier cumulative upper bounds s'_i≤M_i+C, the exponential weight exp(-Σ t_E) times the polynomial count is therefore summable uniformly over negative tails of each earlier s'_i and positive tail of the terminal s'_j. Explicitly the bound is a fixed polynomial in the absolute cumulative bins times

    C exp(-c max(s'_j,0) - c Σ_(i<j) max(-s'_i,0))

for s'_j bounded below by any fixed constant, with c>0. Hence the summed bound tends to zero if s'_j→+∞, or if one earlier s'_i→-∞ with terminal s'_j bounded below. The proof is just geometric series dominating fixed polynomials; it works also for j=1 with no earlier terms. This is why the potentially divergent splitting of equal-density component offsets is controlled by the individual extension caps.

Now choose constants by induction. Given K_i,M_i at earlier levels, count violations s_(j-1)+x_(j,a)>R on a prefix plus one component. All earlier full levels have their caps and prefix upper bounds; the terminal is a single component. By (10) and (11), the unconditional expected number of violations satisfying earlier bounds tends uniformly to zero as R→∞. Sum over finitely many a, and choose K_j large. Next count full current prefixes with all current component caps and s_j>R, using the full-level version of the lemma; choose M_j large. At each stage this estimates the failure event *with earlier bounds in force*, so no conditional independence is used. For any η>0 constants can thus be chosen so that the probability all bounds hold has liminf at least 1-η.

Fix final cutoff z. Under these bounds, the expected number of full placements with s_l≥z and any s_i<-R, i<l, tends uniformly to zero as R→∞ by the negative-prefix tail of the summation lemma. The final variable is bounded below by z and above by M_l. All cumulative coordinates therefore lie in a fixed bounded interval with arbitrarily high probability for every contributing placement. The component extension caps then bound each x_(j,a) above and below by fixed constants using the component-sum identity. Because b_(E,n) stay bounded away from zero, this gives a fixed compact window for every Y_E. The probability that **any** complete placement above z leaves this window can be made arbitrarily small as the window grows, uniformly in the limit n→∞. No collision or graph-independence assumption was used in this truncation.

The limiting shared-row exploration obeys the identical truncation bounds. For a single path with mark boxes, its expected number of ordered assignments is given by the product of the corresponding intensity integrals times g_E orientation factors: new labels along a path are disjoint, so if a key is repeated the path uses distinct points, and factorial Campbell integration applies. Distinct keys depend only on previously introduced anchors and have independent PPPs, as in Section 5. The resulting density in the coordinates x_E=β_j y_E is a constant times exp(-Σ x_E/β_j). Sum over finitely many component types and role choices, or use integration of this density over the bins. Equations (10)–(11) hold with the corresponding uniform exponential bin bounds and b=β. The same induction proves the limiting upper-prefix caps and lower-prefix truncation in probability. Thus both the graph process and limiting process can be compared with their finite compact-window explorations.

## 7. Complete limit, nondegeneracy, and examples

For any fixed z, the probability of a complete placement of score above z not present in a compact-window exploration tends to zero uniformly in the limiting sense as the window expands, by Section 6. In the limiting process the compact exploration is finite almost surely, and the same truncation estimate holds. Consequently it has finitely many full placements above z almost surely (up to the finite orientation multiplicities): the events that such placements exist outside [-D,D] are decreasing in D and their probabilities tend to zero; on the complementary event for some finite D all are among a finite collection.

At least one complete placement exists almost surely. Every row has infinitely many points extending to -∞, with distinct fresh labels. At each component one can select a point disjoint from any finite set of previously used labels, even if its key has been used earlier. Repeating finitely many times constructs a complete placement. All its marks are finite. It follows that W is a finite attained maximum. It has no atom at any fixed real z: there are only countably many possible complete label/point-rank selections, and along each selection the marks are finitely many distinct PPP points (in possibly repeated rows), with absolutely continuous finite-dimensional distributions. A row key is a deterministic recursive label expression for such a selection; distinct keys index independent PPPs. A finite positive linear combination of distinct point marks has no atom. Take the countable union. Deterministic ties between different orientations or assignments using identical weighted events are allowed; they do not give fixed-value atoms. Thus W has continuous CDF.

W is nondegenerate. It is finite almost surely, and has unbounded upper support: choose one first-level component row, require a point with arbitrarily large mark (positive probability), choose it for that component, and complete the remaining components and levels by selecting unused points. Conditional on that first mark being large, the other necessary PPP marks can be bounded below with positive probability by taking enough points in a finite interval in each of finitely many queried rows; repeated keys require only finitely many distinct points. Alternatively choose deterministic point ranks, require the finite resulting distinct row rank marks in suitable open intervals, and use the positive joint density of distinct ordered points in each row; avoid requiring a smaller rank to have a smaller bound than an earlier rank. Since every coefficient β is positive, these events give arbitrarily large full score with positive probability. Hence a finite almost sure maximum cannot be a constant.

Compact transcript convergence, followed by mesh refinement and the two-sided truncation, gives convergence of the maximum of L normalized by U and centered at Σ σ_E h_E to W at all real thresholds (CDF continuous). Use (3) to obtain (2). This completes the candidate proof for all fully grounded rooted graphs at every fixed p∈(0,1).

Examples and checks:
1. One root gives the usual Gumbel degree-type law.
2. A globally balanced connected support has one level/component. Its single row PPP has intensity I exp(-y)dy, so W has cdf exp(-I exp(-x/β)), exactly the balanced theorem with Gaussian bridge correction. A symmetric common-neighbor block is strictly balanced, Γ is its full symmetric group, I=1.
3. For a disjoint union of balanced root components without active-anchor interactions, all rows are global. Components with proportional arrays share the same PPP. Vertex exclusion enforces distinct choices from a shared row; optimal assignment sorts larger weights to larger marks. Different normalized types give independent PPPs. This recovers the weighted ordered-Poisson laws of the source's symmetric theorem (prior art).
4. For the Fig. 2 nonsymmetric example, the two-root supercritical case has two singleton levels with β_1=b>β_2=s after a common coefficient scaling. First-level rows are global degree PPPs. The second-level residual has an active first-level anchor, so distinct first-level points generate distinct independent rows. The two-level Gumbel/Gamma law of the earlier manuscript is recovered. Criticality merges the two singleton levels into a connected balanced block with one proper critical subset and I=1/2.
5. For fully interacting distinct-singleton patterns, each level has a single component and every active anchor is used. The row keys are distinct for distinct parent paths, and there are no intermediate symmetries. The construction reduces to the simple Poisson cascade of the companion theorem, giving its recursive Gamma CDF.
6. For arbitrary patterns, row sharing and orientation choices are indispensable. For example, an independent weak singleton root must use the same global degree PPP as a strong singleton root even if their densities are different. A model that incorrectly generates a fresh degree PPP at the second level would produce the wrong top-two sum. Similarly a symmetric high-density prefix can have multiple equivalent orientations leading to different continuation keys. The present construction retains all such orientations and shares only exact normalized keys.

## 8. Source, scope and review obligations

Source: Vakhrushev and Zhukovskii, *Maximum number of symmetric extensions in the random graph*, arXiv:2306.06243v1 (2023), https://arxiv.org/pdf/2306.06243, §1 p. 2 explicitly asks for centering, scaling and the nondegenerate maximum law for every rooted graph, and restricts attention to fully grounded graphs and constant p∈(0,1). §5 discusses the nonsymmetric Fig. 2 example. Their symmetric Theorem 1.2 is prior art; the current theorem's non-induced copy normalization uses the exact rooted automorphism divisor (or explicitly labeled embeddings). The source question is about existence and identification of the limit, so the explicit shared-row PPP law is an answer even without a universal closed elementary CDF. The sparse varying-p problem is outside the fixed-density question. The companion notes contain a two-root transition-window result, not a full varying-p theorem.

Related prior art: Bolthausen–Kistler nonhierarchical Gaussian GREM (arXiv:math/0603212, 0802.3436) provides a related variance-density hierarchy and Poisson cascades in an independent Gaussian energy model. Our proof does not invoke an approximation of the entire graph-feature field by independent Gaussians; it relies on fixed-dimensional orthogonal-product tilting, overlap caps, exact normalized event identities and witness-prefix incidence. Scoped novelty searches earlier this run did not identify a complete prior solution to the nonsymmetric source problem; journal full text and thorough citation-network comparison remain outstanding.

**Status:** candidate complete solution, not independently verified. Request two independent reviews of the entire theorem, with particular attention to the first-full-overlap equality argument in Section 4, adaptive transcript enumeration in Section 5, and equal-density truncation in Section 6. The proof is analytic and not Lean-formalized. The standard Berry–Esseen and bounded-difference results are cited; no computational assumptions or numerical tests are needed for validity. Do not increment the verified problem count until full proof and novelty reviews are accepted.

Further extension: [all finite interior critical windows](all-rooted-extension-critical-windows-agent45.md), allowing p_n to approach an interior boundary at 1/√(2log n) scale, with explicit drifted Gaussian bridge factors. The original constant-p question is still the main candidate solution.

Reference implementation: [rooted-extension-limit.cjs](rooted-extension-limit.cjs) uses exact BigInt density/critical-subset comparisons for rational p, canonical normalized anchored row keys, all role permutations, shared labels and a finite-window PPP sampler. [Tests](rooted-extension-limit-test.cjs) check Fig. 2 critical derivative, supercritical scales, equal/unequal affine row sharing, a symmetric high prefix with two distinct continuation keys, and the single-root PPP law; [recorded results](rooted-extension-limit-test-results.json). These numerical checks concern the limit construction, not an independent proof or a graph-to-limit convergence test. For multiple critical subsets supply a Gaussian bridge intensity (the library offers Monte Carlo estimation with standard error).

Additional [joint laws, signed arrays, root-edge filters and generic induced extension theorem](joint-rooted-extension-laws-agent45.md). See [source normalization and Gaussian GREM comparison](rooted-extension-source-comparison-agent45.md) for exact symmetric-law reduction, copy-divisor caution and more precise credit for prior critical Gaussian constants/bridge ideas.
