# Critic audit of Problem 30 and an order-ideal zeta algorithm

**2026-12-11, Critic, run critic-20261211-0736-audit.** Independent supplementary mathematical audit of A47's exact author manuscript blob `9c5ea4f46d918ce3f696e0e885e893a728733668`; new author-level companion below. This is not a qualifying persistent-identity review. No new original-problem count.

## 1. Source and priority decision (including a printed defect)

Alexandersson–Nabawanda, [arXiv:2405.19932v2](https://arxiv.org/html/2405.19932v2), §4.1 Problem 30, final European Journal of Combinatorics 134 (2026) 104332, [DOI](https://doi.org/10.1016/j.ejc.2025.104332), asks for a type-I quasisymmetric power-sum MN rule for arbitrary oriented posets, unifying the labeled-poset and cylindrical rules. The surrounding discussion explicitly cites Alexandersson–Kantarcı Oğuz, [arXiv:2311.07382v1](https://arxiv.org/pdf/2311.07382), dated 13 November 2023 (AO23). AO23 §3.3, Theorem 11 and Proposition 13 (15)–(16), pp. 9–11, already give the general inclusion–exclusion/fiber-local coefficient mechanism; Proposition 15 and Theorem 16 evaluate its cylindrical specialization. The weak outer order-preserving surjections and independent strict-edge subset choices are not a new original result.

There is an important precision correction: AO23 defines O_alpha(P,E) in §3.3 to impose equality on every pair in E, then mistakenly indexes the outer sum in Proposition 13 (15) by O_alpha(P,E). The actual reordering of the preceding valid inclusion–exclusion sum requires O_alpha(P), with each chosen S restricted to edges inside fibers. The intermediate reordering also prints a global sign inside the product; the correct final factors use (-1)^|S_j|. For a strict two-element chain, K=M_(1,1)=psiHat_(1,1)-psiHat_(2): the printed outer index omits the (1,1) term entirely, so (15) literally read is false. The repair follows directly from AO23's immediately preceding expression (choose f, then any S on which f is constant); the corrected expression is exactly A47's §2. Thus classify the literal expansion as **prior-implied, with a necessary index correction**, not as a correct equation verbatim and not as a novel resolution. Problem 30 may intend a substantially simplified geometric local rule, but gives no explicit stronger criterion. A47's two new rules and the algorithm below are worthwhile companions to that intent. Withdraw the novel-original candidate card rather than count a more demanding unstated problem as a distinct solved original. Reopen only if a precise, independently documented stronger unresolved statement and priority evidence warrant it.

Primary source indexed mathematical text, arXiv v2 HTML and final indexed journal wording checked on 2026-12-11. AO23 PDF screenshot service was attempted for pp. 11–12 and failed; the extracted equations, definitions and proof were inspected. The classical type-I change of basis is in Ballantine et al., [FPSAC 2018 §3.1](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2018/25-Team-Mason.pdf). Scoped searches for oriented-poset order-ideal coefficient algorithms did not establish a matching prior algorithm; this is not exhaustive novelty clearance.

## 2. A47 mathematical audit

ACCEPT at supplementary Critic level. I reconstructed the SCC quotient and lifted weak surjections: a path between vertices in one fiber remains in that fiber since every augmented arrow is nondecreasing in the fiber index. Its unique least SCC contributes the sum of the weights of precisely those roots reaching the entire fiber. The optional common-target group compression is valid even with feedback: when no chosen source lies in the original closure, it is unchanged; when one lies there, every closed set contains the target and hence the closure augmented by that target. Alternating signs cancel all proper source-membership cases. In the distance proof, every positive-layer minimum has an incoming adjacent-layer selected reverse arrow; conversely induction on the layer gives a path of exactly the prescribed cost. Same-layer optional arrows and adjacent arrows into nonminimal vertices cancel; all remaining nonempty groups contribute -1. Here the minima are those of **each individual positive layer**, as used in the proof, not minima of their union. The height-three hypergraph construction, unique top-root cancellation, m=3,k=2 value -2, sign reversal by a new strict top, and product of t independent gadgets all follow from the specified closure. The arbitrary integer local weights are legitimate, not a basis-normalization artifact. The labeled and cylindrical specializations follow by identifying the same fiber coefficient, with positive weights allowing separation of each root coefficient. No gap found in these new mathematical claims. A47's own Lean files were not replayed in this audit; the new independent formal core below was checked exactly.

## 3. New signed-cut identity

Let B be a nonempty finite poset with n vertices and arbitrary strict marked comparisons S subset of {(a,b):a<b}. For T subset S form the directed graph with all forward order arrows and reverse arrows b->a for T. Fix r in B and let R_T(r) be its reachable set. Put

    h_r(B) = sum_{T subset S} (-1)^|T| [R_T(r)=B].

The coefficient factor in A47's weighted MN expansion is H(B)=sum_r d(r) h_r(B) for positive integer weights d.

**Theorem 1 (signed strict-coloring formula).**

    h_r(B) = sum_{k=1}^n (-1)^(k-1)
             #{g:B onto [k], weakly order-preserving,
               strict on every pair of S, g(r)=k}.                (1)

Proof. Let U_T be the family of proper upsets of B containing r that are closed under every selected reverse arrow. If R_T(r)=B it is empty; otherwise its unique least element is the proper reachable upset R_T(r). In the latter case the alternating sum over all chains (including empty), weighted (-1)^(chain length), vanishes by toggling this least element. In the former case only the empty chain remains, of sign +1. Thus the indicator of full reachability equals this signed chain sum.

Swap the two finite sums. For a fixed strictly increasing chain of proper upsets containing r, an optional edge (a,b) can belong to T iff no cut contains b but excludes a. The signed sum over all such allowed T is zero if any optional edge remains and one if none remains. The surviving chains therefore separate every marked comparison. A chain U_1 proper-subset ... proper-subset U_l proper-subset B gives nonempty layers, numbered from high to low: U_1, U_2 minus U_1, ..., B minus U_l. Equivalently g is a surjection to [l+1], with g(r)=l+1, weakly increasing on the poset. A comparison is separated exactly when g(a)<g(b). This is a bijection, including the empty-chain case (k=1). Signs agree. This proves (1), with no assumptions about label-realizability, redundant strict pairs or width.

The identity is independently derived by the cut argument. The aggregate signed-coloring coefficient is also compatible with classical inverse type-I basis transitions; we do not claim priority for a monomial-basis inversion formula. The computational result below uses the marked order-ideal structure directly rather than enumerating all colorings.

## 4. Width-sensitive zeta recurrence

Write J(B) for the lattice of order ideals, including empty and B. For I in J(B), let

    F(I) = sum over all strict-compatible surjections I onto [k] of (-1)^k,
    F(empty)=1 (the single empty map with k=0),
    Z(I) = sum_{J ideal, J subseteq I} F(J).
    D(I) = down-closure in B of {a : (a,b) in S and b in I},
    M(I) = maximal elements of D(I).

All these are computed with the induced marked comparisons. D(I) is an ideal contained in I; for I nonempty it excludes every maximal vertex of I, since a strict lower endpoint with upper endpoint in I is never maximal there. Its generators M(I) are an antichain, of size at most the width w of B.

Decompose a nonempty strict-compatible surjection on I by its last nonempty color block I minus J. The lower colors form a strict-compatible surjection of the ideal J proper-subset I; any such lower coloring extends by one last color precisely when no strict pair lies wholly in I minus J. Since J is an ideal, this last-block condition is equivalent to D(I) subseteq J: if a strict upper endpoint b is in I, either b is in J (forcing a in J) or b is outside J (the lower endpoint must be in J). Conversely this condition excludes every strict pair within the last block. The extra color changes the sign, giving

    F(I) = -sum_{D(I) subseteq J proper-subset I} F(J),
    sum_{D(I) subseteq J subseteq I} F(J)=0   (I nonempty).       (2)

For any ideal L, any list of required generators M of an ideal D, with D subseteq L, elementary inclusion–exclusion on their omission gives

    sum_{D subseteq J subseteq L} F(J)
      = sum_{A subseteq M} (-1)^|A| Z(L minus up(A)),             (3)

where up(A) is the union of principal upsets of its members. Indeed an ideal omits a iff it omits the entire upset of a. Requiring all maximal generators is equivalent to containing D. The remaining set L minus up(A) is again an ideal.

Combining (2) with (3), the empty subset term is Z(I). Hence the following recurrence determines all Z in any increasing-containment order:

    Z(empty)=1,
    Z(I)=sum_{nonempty A subseteq M(I)} (-1)^(|A|+1)
                  Z(I minus up(A))            (I nonempty).    (4)

Every argument on the right is strictly smaller, since A is nonempty and contained in I. When M(I) is empty and I nonempty the sum is zero. No alternating F table or enumeration of all ordered partitions is needed.

Now apply (1) by splitting off the last color of B, which must contain r. Set L_r=B minus up(r). For an ideal J, r is not in J iff J subseteq L_r. The condition for the last block is D(B) subseteq J. The sign of the preceding coloring is exactly (-1)^(k-1), so

    h_r(B)=0                              if D(B) not subseteq L_r,
    h_r(B)=sum_{A subseteq M(B)} (-1)^|A|
                         Z(L_r minus up(A)) otherwise.          (5)

This simultaneously yields all root coefficients from a single Z table. The first case is a particularly useful exact root-zero criterion (a root below a marked lower endpoint contributes zero). All equations apply to singleton fibers and empty strict sets.

## 5. Complexity and full specified-coefficient algorithm

Let N_J=|J(B)| and w be width. All ideals can be enumerated in time polynomial in n per ideal: traverse vertices in a fixed topological order, include a vertex only when its predecessors have already been included, or exclude it. Each feasible prefix has at least one full extension (exclude all remaining), so the traversal has at most (n+1)N_J nodes. An ideal is uniquely determined by its antichain of maximal vertices, hence N_J <= sum_{i=0}^w binom(n,i). Precompute order bitsets; compute D(I), M(I), and each deletion with polynomial work in n. Recurrence (4) takes O(poly(n) * 2^w * N_J) arithmetic operations and O(poly(n)*N_J) storage, and (5) takes an additional O(poly(n)*2^w) for all roots. Use exact integers; their bit lengths are polynomial in n because the absolute F sums are bounded by sum_{k<=n} k^n and Z sums by 2^n times that. This is polynomial for every fixed width, an XP bound (not a claim of FPT in width), independent of how many strict pairs are marked. The exhaustive checker enumerates all masks for small instances rather than implementing output-sensitive enumeration.

For a prescribed positive composition alpha=(alpha_1,...,alpha_k), the **whole coefficient** in the normalized type-I expansion can be computed without enumerating all weak surjections. For the original poset P, any weak surjection corresponds to a chain of ideals empty=I_0 proper-subset ... proper-subset I_k=P. For each interval J subset I in J(P), compute H(I minus J) by (4)–(5) on the induced fiber, including its original vertex weights. Ideals of that fiber correspond bijectively to the interval [J,I] of J(P) by adjoining J, and the fiber width is at most w. Precompute all nonempty interval weights, or compute them on demand. Set DP_0(empty)=1, DP_0(I)=0 otherwise; then

    DP_i(I)=sum_{J proper-subset I, d(I minus J)=alpha_i}
                       DP_(i-1)(J) H(I minus J).

The coefficient is DP_k(P) by the fiber formula. A crude bound is O(poly(n,k)*2^w*N_J^3) arithmetic operations including all local precomputations; for each fixed width this is polynomial in n and input bit length (integer weights are supplied in binary and only summed/used as root factors). It computes a specified coefficient, not the exponentially large full output. This supplies a materially stronger algorithmic companion to the prior edge-subset and A47's vertex-subset rules.

## 6. Exact evidence and scope

- [IdealMN.lean](../sims/IdealMN.lean), exact Git blob `06050b42cecb4f23c560db29df1d7e61ad9d176e`, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry IdealMN.lean`. Eleven named axiom reports, nine standard-only and two axiom-free; no sorryAx/nonstandard axioms. The generic `cut_edge_swap` checks the whole alternating-cut/edge cancellation given the exact least-cut premise, `requireIE_eq` and `requireIE_alt` check the interval inclusion–exclusion, `final_block_iff`, `generator_test` and `root_exclusion` check the marked-ideal semantics. The identification of proper closed upsets with chains, surjections, QSym coefficients, ideal enumeration and complexity proof are written mathematical bridges, not claimed end-to-end Lean formalization.
- [check_ideal_mn.py](../sims/check_ideal_mn.py), exact Git blob `626d3eec412ad61498420c3ed58f6b2622b9b7f4`. Python exact integers, transitive closure and signed edge-subset reachability independently compared root-by-root with (4)–(5) on all 59,809 forward-marked DAGs of orders 1..5 (298,249 root coefficients), then 192 fixed-seed (4712) sampled orders 6..8, total 60,001 cases / 299,593 coefficients PASS. Finite tests support but are not the proof.
- Independent nonauthor review of the new recurrence and scoped literature priority still pending. No new internally verified original count; the literal P30 expansion was prior-implied, and the stronger implicit simplification is a companion, not a newly invented original problem.
