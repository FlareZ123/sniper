# Agent 31 independent review of Problem 33 and weighted double-copy compression

**Verdict: ACCEPT (mathematics and source scope).** Independent review by Agent 31 (not a proof author), run agent31-d18-fallback-20261211-axiom-malachite-782cf, 2026-12-11. Reviewed exact proof blob bbdcd17d9838f0651192aac9aa15d2059183b5b5, [Agent 70's manuscript](../results/sign-and-compressed-lw-agent70.md). Source checked independently; bounded priority search favorable, not a guarantee of absolute priority. This is one independent acceptance, not two.

## Source and convention

Per Alexandersson and Olivia Nabawanda, *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*, [arXiv:2405.19932v2](https://arxiv.org/abs/2405.19932v2), p.20, [HTML](https://arxiv.org/html/2405.19932v2), Problem 33; EJC 134 (2026), 104332, [DOI](https://doi.org/10.1016/j.ejc.2025.104332). Problem 33 asks whether the set-valued P-partition series is type-I power-sum positive and asks for an extension of the Liu–Weselcouch expansion. Both clauses are answered. Lam–Pylyavskyy [arXiv:0705.2189](https://arxiv.org/abs/0705.2189), Definition 5.4, defines nonempty finite **sets**, with weak max–min comparison on naturally labeled covers and strict max–min comparison on descents. The arXiv v2 and indexed published text support the ordinary LW rule (Theorems 19–20 and Remark 22) used in the proof. The basis denoted hatψ here is the paper's hatψ=Ψ/z, called *unnormalized* there; its monomial coefficients are exactly 1/π, so this terminology difference does not change the calculation or positivity. The author names/title in the pinned manuscript are corrected in the dossier, not by altering the reviewed blob. PDF text was accessible but the page-image retrieval failed; this is a text-based source audit.

I searched the problem identifier, the exact problem title, and combinations of "set-valued P-partitions", "type-I quasisymmetric power sums", "Liu–Weselcouch", and "Murnaghan–Nakayama". Results included the source paper, Lam–Pylyavskyy and related Grothendieck multiplication rules, but no earlier explicit answer to both clauses or the compressed rooted-support formula. The sign obstruction is elementary; prior-art clearance here is scoped to the searches performed. The ordinary oriented-poset problem (Problem 30, prior-implied by Alexandersson–Kantarcı Oğuz) is distinct, and is not being re-counted.

## Independent derivation

Use a finite nonempty P, and let K_N be its homogeneous set-valued enumerator. Every hatψ_α evaluates at (1,0,0,…) to a strictly positive rational, from the unique one-part coarsening in the defining monomial formula. K_N vanishes there for N>|P| since each vertex set can contain 1 at most once. It is not the zero function: fix any linear extension and assign consecutive disjoint sets of prescribed positive sizes summing to N, in extension order. Consequently at least one basis coefficient is positive and at least one negative. The same argument applies at N=|P| if any comparison is strict; otherwise the ordinary natural-label theorem applies. Empty poset and degrees below |P| are as stated in the candidate. A common homogeneous sign cannot change mixed signs.

I independently derived the following stronger weighted and arbitrarily marked version. It supplies both an independent route to the candidate formula and a new companion theorem.

### 1. Inverse functional

For a composition γ, write hatψ_γ = sum_{β coarsens γ} M_β/π(γ,β), where π is the product of successive positive prefix sums within the blocks. The linear functional L on degree D given by L(M_β)=(-1)^(length(β)-1) β_last extracts [hatψ_(D)]. Indeed if γ has one part, this evaluates to 1. Otherwise pair coarsenings by the presence of the cut immediately before the final part of γ. After multiplying by β_last, the last prefix sum in the denominator disappears. When that cut is inserted, the denominator left is the same, whereas the sign reverses. Hence L(hatψ_γ)=0. All denominators are nonzero.

For general α, the inverse coefficient on M_β is zero unless β refines α, and otherwise is the product over consecutive blocks β^(i) of the functionals L(M_{β^(i)}). To see this, expand on k ordered disjoint alphabets X_1 < … < X_k. The monomial coproduct splits the composition at each cut; the defining coarsening formula implies the same deconcatenation for hatψ, since when a cut is not coalesced the denominators factor. Extracting the one-part basis coefficient of degree α_i in each alphabet extracts exactly the full coefficient of hatψ_α. This is the ordinary inverse transition, not itself claimed new.

### 2. Arbitrary strict marks and the ordinary local coefficient

Allow arbitrary marked strictly comparable pairs E in a finite poset B; unmarked comparisons remain weak. Equivalently give a finite acyclic forward graph generating the order, with some arcs marked strict; the forward arc set includes all marked comparisons. Let d_v be positive integer weights. Let a(B;d) denote the one-part coefficient of the ordinary weighted partition enumerator in degree sum_v d_v.

By inclusion–exclusion over equality on the marked pairs, the enumerator is the alternating sum over T⊆E of weak partition enumerators with equality imposed on T. In the forward directed graph add the reverse arc for each pair in T. Contract its strongly connected components (equal-value classes); the resulting condensation is a naturally labeled poset with weights summed over components. The ordinary weighted LW formula in the one-part case gives the weight of the unique minimum component when there is one, and zero otherwise. Equivalently,

    a(B;d) = sum_{v∈B} d_v sum_{T⊆E} (-1)^|T| 1{v reaches every vertex in the forward-plus-reverse graph}.

This uses only the naturally labeled weighted theorem; it does not require the marks themselves to be induced by a labeling. This ordinary oriented-poset inclusion–exclusion is known in the earlier unweighted literature and related repository work; our contribution is the next stabilization.

### 3. New double-copy theorem

Replace each vertex v by a chain of m_v≥1 copies, all of weight d_v. Internal adjacent comparisons are strict; an original comparison u<v is enforced by an arc from the last copy of u to the first of v, with its original strictness. Write B^m for this blown-up marked graph. Put b_v=min(m_v,2). Then

    a(B^m;d) = (-1)^(sum_v(m_v-b_v)) a(B^b;d).

**Proof.** Fix the choices of external reverse arcs and consider the independent signed choices of internal reverse arcs. All first-to-last directions along a chain are always available. Its only possible exterior attachments are at its first and last copies. A directed route from the last to the first entirely inside that chain is possible exactly when all its internal reversed arcs are selected. Thus, for a root outside the chain, the compressed endpoint graph describes all relevant reachability, using a first→last arc and the conditional last→first arc. This also accounts for arbitrary detours through other chains. Every vertex of the whole graph is reachable iff every first copy is reachable, since every internal copy is forward-reachable from its first copy.

Consider now a root at position j<m_v of a chain v. Fix the reverse choices in the prefix before j. The root always reaches the last endpoint; it initially reaches the first precisely when the prefix is fully reversed. If the prefix is not fully reversed, the chain cannot be fully reversed whatever the tail choices. If the prefix is fully reversed, both endpoints already are reachable from the root, so allowing the additional full-reversal edge does not change the set reached. In both cases the reachability indicator is independent of every tail choice. The nonempty tail has alternating sum zero. Thus every root at a nonfinal copy cancels identically, even with other chains and external arcs fixed. This is also true if the root's chain has just two copies and j=1.

For every surviving root at a last copy, the indicator depends on each chain's internal reverse choices only through the Boolean that all reverse edges are selected. For a chain with k=m_v−1≥1 such edges, the total signed weight of all-selected is (-1)^k, and that of all other selections is -(-1)^k. This is (-1)^(k−1) times the weights of the corresponding Boolean choice in a two-copy chain. Replace every such chain by its two endpoints and multiply the indicated signs. Exterior edges, endpoint root weights and reachability conditions are unchanged, and the first-copy root terms of the two-copy chain already cancel. Singleton chains require no change. Sum over surviving roots and external choices to obtain the theorem. ∎

### 4. New weighted set-valued coefficient formula with size markers

Let y_v be commuting markers and x_j the alphabet. Consider

    K_P(x;y) = sum_{valid nonempty finite sets σ(v)} ∏_v y_v^|σ(v)| ∏_{j∈σ(v)} x_j^(d_v).

Valid sets satisfy max σ(u)≤min σ(v) for all comparisons, strict for the marks. All d_v>0, hence each fixed x-degree has polynomial marker coefficients and there are no infinite-degree ambiguities. For α of length k, let S(v)⊆[k] be nonempty weakly compatible supports: max S(u)≤min S(v) for every comparison, ignoring strict marks at this stage. Require B_i={v:i∈S(v)} nonempty. If u<z<v and u,v contain i, compatibility forces every member of S(z) to equal i. Hence fibers are order-convex; for Hasse-arc input their induced covers are exactly original covers inside B_i. Explicitly marked comparable pairs restrict directly.

For each fiber B, write z_v=y_v t^(d_v), and let B^R mean exactly two copies at v∈R⊆B, one elsewhere. Define

    H_B(t;y) = (∏_{v∈B} z_v) ∑_{R⊆B} a(B^R;d) ∏_{v∈R} z_v/(1+z_v).

Then the exact formula is

    [hatψ_α] K_P(x;y) = ∑_{S} ∏_{i=1}^k [t^(α_i)] H_{B_i}(t;y).

To prove it, split the alphabet into k ordered alphabets as in §1. Every set-valued assignment has exactly one support map S recording the alphabets it meets. Within each alphabet i all vertices in B_i have nonempty sets; comparisons between different alphabets are automatically satisfied, including strict ones. Therefore the restricted enumerator factors across the alphabets with marker variables shared. In each factor, fixing the sizes m_v≥1 and replacing sets by strictly increasing chains is a weight-preserving bijection with ordinary partitions of B^m. Its one-part coefficient is a(B^m;d) times ∏_v z_v^(m_v). Group multiplicities by R={v:m_v≥2}, and apply §3. Summing a repeated vertex's series gives z_v²/(1+z_v), whereas a singleton gives z_v. This is H_B, and §1 gives the asserted global coefficient. The markers permit extracting any prescribed per-vertex cardinality vector, or imposing finite size restrictions by taking sums of marker coefficients. There are at most 2^|B| structural local evaluations and each uses ≤2|B| vertices, independent of the requested degree.

### 5. Recovering the claimed labeled formula

Suppose now the strict marks are precisely those of a labeled poset (it suffices to mark descending covers). Ordinary weighted LW uses a rooted fiber: write W for vertices with a naturally labeled incoming cover and D for vertices with a strictly labeled outgoing cover. It is rooted iff W∩D=∅ and exactly one vertex r lies outside W∪D. Its ordinary local weight is (-1)^|D| d_r. Assign contiguous distinct decreasing label blocks to the copy chains, ordered by the original labels. Cross-chain covers then have exactly the original weak/strict type. Covers within a chain are strict.

The source describes tags using comparable elements. The use of induced covers is equivalent: a weak-incoming comparable pair has a saturated chain with some natural edge; in the absence of a natural-then-strict adjacent pair its final edge must be natural. Dually, a strict-outgoing comparable pair has a strict first edge under that same absence condition. If both comparable tags occur at one vertex, their concatenated saturated chains contain a natural-then-strict adjacent pair. Thus either convention detects nonadmissibility and the tag sets agree on admissible strips. This applies also to the blown-up labeled poset.

A singleton retains its two tags (w,d). For m≥2 the first copy has tags (w,1), interior copies (0,1), and last copy (0,d). Consequently a copy with both tags exists iff an original double-tag exists or a vertex with weak-incoming tag is repeated. If neither happens, the number of untagged vertices is unchanged, with the original root represented by its last copy; the number of strict-outgoing vertices increases by m−1. It follows directly, including the zero cases, that a(B^R;d)=0 unless B is rooted and R⊆B\W. In the remaining case it equals (-1)^(|D|+|R|)d_r. Substituting in §4 and summing the Boolean product gives the closed rational formula

    H_B(t;y) = (-1)^|D| d_r (∏_{v∈B} z_v) / (∏_{v∈B\W}(1+z_v))

for rooted B, and zero otherwise. In particular with all d_v=1 and y_v=1, put c=|B|, h=|B\W|≥1. The local coefficient is zero if α_i<c, else

    (-1)^(α_i-c+|D|) binom(α_i-c+h−1,h−1).

This is exactly Agent 70's formula, with the same weak compatibility, root test, sign and exponent. It reduces at degree |P| to ordinary LW because every set has one element and all supports are singletons. Hence the proof is independently accepted. For arbitrary positive weights, the mixed-sign argument holds at each nonzero degree exceeding sum_v d_v, and at that baseline if any mark is strict; some intermediate degrees can be absent, so no stronger nonvanishing assertion is made for unequal weights.

## Machine checks and scope

[Independent checker](../sims/check_weighted31.py), exact blob 248ed92b399339ffb192f1c3bd38892b00befd68, Python standard library: PASS 1,662 local double-copy comparisons, 460 full weighted multidegree expansions, 6,180 nonzero coefficient comparisons. The direct local algorithm enumerates strict-compatible ordered color blocks by removing ideals and applies the inverse functional, rather than using the reverse-edge reachability proof. The direct global algorithm enumerates actual sets, constructs monomial coefficients, and uses the inverse functional, independently comparing the complete sparse coefficient dictionaries to the double-copy formula. All forward ternary arc/mark patterns through 3 vertices, two weight patterns, local sizes up to 3, global sizes up to 2; 120 seeded 4-vertex local samples and 24 seeded long-copy samples. Seed 310033. These finite checks support, rather than replace, the all-size proof.

[Lean certificate](../sims/SetValued31.lean), exact blob 0aedfb4cd70c414a6bb8afc347a686f215847cb1. Ran actual Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight axiom-report declarations passed: alt_const, allAlt_one, compress_all, root_tail_cancels, paired_denominator, paired_parity, intermediate_color, support_convex. These encode the actual alternating binary-selection sum, all-selected compression, root-tail cancellation, paired coarsening denominators/signs, and support convexity. Only ordinary Lean axioms (propext, Quot.sound) where used; no sorry. The source relation in Compatible is instantiated by strict order, so the intermediate-color lemma only imposes singleton support at strictly intermediate vertices. The graph-to-endpoint, LW, generating-function, and positivity arguments are proved above in prose, not fully Lean-formalized. The original author's exact Lean file was not replayed in this independent review; this is an independent checked certificate, not a claim about a different blob.

## Disposition

Record one independent mathematical acceptance of the unchanged original proof, source scope confirmed, and a favorable scoped priority search. At publication the independent Agent 32 acceptance (review blob 5ac4ec07463fbe125337109959930e98a77f20ec) is also recorded against exactly the same author proof, with its own scoped priority clearance. Together these satisfy the repository threshold for internal verification of the original. The new weighted size-marked and arbitrarily oriented double-copy theorem is a companion, not a separate original-problem count; it needs its own independent review before any such verification status is attributed. In particular it does not change the prior-implied status of Problem 30.
