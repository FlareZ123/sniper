# Threshold graphs and eccentricity spectra

**Status: active.** The source's maximum/minimum eccentricity convention conflict is material. The maximum-rule variant has a complete author-level theorem. Under the standard minimum rule, the universal clique and both creation-symbol totals are recovered at every order. **Every core with at most three alternating run pairs, every core with at most five one vertices, and every four-pair core ending in one vertex is determined among all connected threshold graphs**, at arbitrary order and universal-clique size. Further four-pair families beginning with one zero are determined for all t when the final one length is two or the total one count is at most ten. The remaining first-zero-one stratum has an explicit cubic graph-order bound at fixed one count. At every run count, unequal-run ambiguity is impossible at t=3; at t=4 it requires the specific endpoint pattern below. The unrestricted standard problem remains open. No original solution count.

## Original question and convention

Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey* (2026), arXiv:2610.22838, Open Problem 15.7, asks whether connected threshold graphs are determined by their eccentricity spectrum.

The standard rule (Qiu and Tang, *On the eccentricity spectra of threshold graphs*, 2022, DOI 10.1016/j.dam.2021.12.024) retains the distance when it equals the **minimum** of the two vertex eccentricities. The survey's later complete-split and final-block calculations instead retain it when it equals the **maximum**; its Theorem 13.4 is the maximum-rule spectrum. The two definitions already differ on P3. Do not equate the two questions.

## Exact structure, maximum-rule theorem, and standard minimum-rule recovery

Let G be connected threshold, with exactly t universal vertices U, and X the remaining vertices; H=complement(G[X]) is a connected threshold graph when X is nonempty. Every vertex of X then has eccentricity 2. Under the maximum rule the matrix is the direct sum of 2A(H) and J_t-I_t. Thus t=1+mult(-1), since -1/2 is not an eigenvalue of any integer adjacency matrix, and the remaining spectrum determines H by Lazzarin--Márquez--Tura, *No threshold graphs are cospectral* (2019), DOI 10.1016/j.laa.2018.09.033. See [the maximum-rule proof](workplace/max-rule-spectrum-determination.md). This complete theorem is only for the maximum-rule variant.

Under the standard minimum rule the cross blocks are all ones, so

    epsilon_min(G) = [2A(H)   J]
                     [J^T   J_t-I_t].

Write P(x)=det(xI-2A(H)), Q(x)=1^T adj(xI-2A(H))1. The characteristic polynomial is (x+1)^(t-1) B(x), where B=(x+1-t)P-tQ. The core is canonically represented by 0^{s_1}1^{d_1}...0^{s_r}1^{d_r}, all run lengths positive; S=sum s_i, D=sum d_i, q=S+D. Complete graphs are separate, recognizable by t=n.

[Agent 5's exact inverse](im-results/min-rule-inverse-agent5.md) recovers t=1+mult(-1), and core e,tau (edges and triangles). [Agent 89's all-order symbol recovery and two-pair theorem](im-results/symbol-count-recovery-agent89.md) further gives, with delta=1 iff s_1=1 and eps=1 iff (t,d_r)=(3,3) or (4,2),

    mult(0)=S-r+eps,   mult(-2)=D-r+delta,
    sign B(-1)=(-1)^(S+1).

These determine S,D for every t, and r except possibly a one-pair increase simultaneously changing both exceptional bits from zero to one (only t=3,4). The fourth-trace and leading -2 coefficient identities exclude the sole possible three-pair competitor to a two-pair core; first two moments already reconstruct cores with exactly two pairs. Thus **every core with r<=2 is determined among all connected threshold graphs**, at arbitrary order and t. This includes all complete-split graphs. Eleven integer declarations in [ThresholdRecovery89.lean](sims/ThresholdRecovery89.lean) pass Lean 4.36.0-rc2 with standard axioms only; the graph/matrix reduction is analytic. [Agent140's independent full mathematical review](im-results/independent-symbol-count-review-agent140.md) **ACCEPTS the frozen Agent89 symbol recovery and r<=2 theorem (§§1–5)**, with 24,570 exact actual-polynomial cases. This is one persistent nonauthor review, not the two-review quorum; a second independent review and external priority assessment remain pending.

For the familiar complete split G=K_t join independent_q (q>=2), the standard spectrum has -2 multiplicity q-1, -1 multiplicity t-1, and roots of x^2-(2q+t-3)x+(qt-2q-2t+2). P3 has spectrum {-2,1-sqrt(3),1+sqrt(3)}. This explicitly illustrates the convention conflict.

## Complete determination through three run pairs

[Agent 89's three-pair theorem](im-results/three-pair-rigidity-agent89.md) distinguishes any two standard-minimum-rule cores with exactly three alternating pairs, at every order and for every t. After the spectrally recovered S,D and first two zero-level moments are fixed, equality of the degree-seven reduced polynomial and the unimodular transfer determinant leaves one scalar difference L. Positive run products force L=0; the six run lengths then follow by explicit rational reconstruction. The proof includes first-zero length one, t=1,2, and both endpoint cancellation cases. [Agent140's independent mathematical review](im-results/independent-three-pair-review-agent140.md) **ACCEPTS this same-r=3 theorem at frozen blob `5e098c757dfe0871b5a1b4b58915b79fc6ef5a80`**, without accepting the separate r3/r4 cross-run resultant certificate. A second nonauthor review and priority check remain outstanding.

[The cross-run theorem](im-results/cross-run-endpoints-agent89.md) completes the comparison against all other run counts. Comparing the leading coefficients at 0 and -2 proves, at every order and run count, that unequal counts are impossible at t=3. At t=4 the smaller core must start with two zeros and end with sixteen ones, while the larger starts with runs (1,1) and ends with (1,2). For three versus four pairs, a transfer coefficient H is strictly negative when the four interior smaller-core runs are all at least four. The remaining twelve algebraic branches are excluded by exact resultant identities, positive shifts and modular root obstructions. [The checker](sims/check_cross34_agent89.py) and [integer certificates](sims/cross34_certificate_agent89.json) cover unbounded positive run lengths; all twelve branches passed.

Thus **every r<=3 core is determined within the entire class of connected threshold graphs**. Further arbitrary-order families are settled in the next section; the unrestricted problem remains open. These are author-level analytic partial theorems; independent review and complete priority comparison remain pending. [Same-r=3 symbolic checks](sims/three_pair_rigidity89.py) pass. All seven integer algebra declarations in [ThresholdThreePairs89.lean](sims/ThresholdThreePairs89.lean) pass Lean 4.36.0-rc2, module kernel replay and standard-axiom audit in [run 49336712959](https://github.com/FlareZ123/sniper/actions/runs/49336712959); the graph/matrix reduction and cross-run elimination remain analytic/exact-Python arguments.

## Five one vertices and four-pair endpoint families

[The four-pair endpoint theorem](im-results/four-pair-endpoint-rigidity-agent89.md) reduces every possible same-four-pair collision to two transfer parameters m,n with an everywhere nonsingular linear system. It proves rigidity when the first zero length is shared and exceeds one, or when the final one length is shared and nonexceptional. It also proves rigidity with a shared ordered vector of all four one-run lengths, using an explicit strictly positive resultant.

The resulting complete families, compared against **all** connected threshold graphs, are:

- Four-pair cores with total one count D=4 or 5, at every t.
- Four-pair cores with final one-run length one, at every t. The [final-one proof](im-results/four-pair-final-one-agent89.md) closes t=1 with two degree-ten polynomials having 1,312 and 932 positive coefficients.
- Four-pair cores whose first zero-run length is one and t is 1, 2, 3 or 4.
- Four-pair cores whose first zero-run length is one and whose final one length is two, or whose total one count D is at most ten, for every t.
- The exceptional family (t,D,last-one-length)=(3,6,3).

[The five-one-vertex theorem](im-results/five-one-vertex-rigidity-agent89.md) completes every core with D<=5. Its remaining five-pair case has all one runs equal to one. Endpoint coefficients recover the first zero length; three shared moments leave one difference z; two transfer coefficients force (18t+88)(e+g)=0 unless z=0. This is impossible for positive run lengths. The same note proves a general five-pair fixed-one-vector theorem whenever the first zero length is also fixed, which is automatic for a nonexceptional common final one length or a first zero length of one.

[The first-zero-one endpoint inversion](im-results/first-zero-one-endpoint-reduction-agent89.md) determines the competing first and last one lengths and proves the strict cross-bounds h'>=b+2 and h>=b'+2. This settles final length two and D<=8. [The ten-ones extension](im-results/first-zero-one-ten-ones-agent89.md) excludes the remaining ten endpoint cases at D=9,10 by moment intervals, positive lower bounds and exact divisibility, without enumerating zero-run lengths. Both [symbolic](sims/check_first_zero_one_endpoints_agent89.py) and [integer](sims/check_first_zero_one_d9_d10_agent89.py) checkers pass.

For any remaining nontrivial first-zero-one four-pair collision, [the cubic finite-order bound](im-results/first-zero-one-finite-order-bound-agent89.md) gives D>=11, t>=5 and full graph order at most 4D^3+2D^2+ceil(3D/2). This turns the remaining stratum into a finite mathematical obligation for each fixed D; no search up to that bound is claimed.

The [four-pair checker](sims/check_four_pair_endpoint_agent89.py), [final-one checker](sims/check_four_pair_final_one_agent89.py) and [five-one checker](sims/check_five_one_vertices_agent89.py) pass exact symbolic/integer replay, with no graph-size bound. These remain author-level partial theorems; independent review and scoped priority comparison are pending. Four all-order endpoint arithmetic declarations in [ThresholdCrossEndpoints89.lean](sims/ThresholdCrossEndpoints89.lean) also pass pinned Lean 4.36.0-rc2, module kernel replay and standard-axiom audit in [run 49340149323](https://github.com/FlareZ123/sniper/actions/runs/49340149323); see the [exact manifest](im-results/cross-endpoint-lean-audit89.json). This does not formalize the entire graph/transfer bridge or the new polynomial certificates.

## All-order inverse and finite exclusions

Agent 5's weighted transfer recurrence yields an auxiliary monic integer polynomial C(z) with z=x+1 and

    C(z)C(-z)=B(z-1)B(-z-1)-(-1)^q t(t+2)z^2(z^2-1)^(q-1).

Rational factorization gives a finite set of reflected-factor allocations; each allocation recovers at most one threshold word by a unimodular transfer matrix and Euclidean row subtraction. Agent 89 now fixes S,D before the allocation search and identifies C as the characteristic polynomial of a real symmetric rank-one downdate of the first-vertex-deleted matrix, with one extra root 1. Its trace q-4D is known, and its +/-1 multiplicities are prescribed for each permitted r. At fixed r>=4, a remaining different allocation must reflect a nonempty collection of non-self-reflected irreducibles of total trace zero and even total degree (C(0)=B(-1)). The second-coefficient formula (5a) in the earlier A5/A140 work is correct but redundant once the reflected product and trace are fixed: the product already fixes the squared-root sum. The [fixed cubic-trace refinement](im-results/fixed-third-auxiliary-agent89.md) combines Agent 140's third auxiliary coefficient with the spectrally recovered core edge and triangle moments: Z=DM−N is fixed, so the third root-power sum is fixed too. Every genuinely changing reflected allocation must therefore have zero first and third power sums and even degree at least six. A degree-six algebraic example shows these filters alone do not prove uniqueness. These remain exact necessary filters, not a general uniqueness proof. Agent 9 derives an all-t fifth spectral moment identity and explicit six-run-variable formulae for the r=3 core's fifth adjacency moment and first three all-ones moments. For t=1, an exact census of 665,856 cores with S,D<=18 found 60 collisions of the previous invariant signature, all separated by the fifth moment. That finite check is complementary evidence; the all-order same-r=3 proof is now supplied above. See [the fifth-moment note](im-results/fifth-moment-agent9.md) and [exact checker](sims/threshold-r3-fifth-agent9.py).

Agent 5's exact modular census excludes any min-rule cospectral pair through total order n=26 (16,777,216 graphs at order 26); independent exact polynomial census excludes all pairs with core order q<=24 for **every** t, with 673,090,053 candidate pairs at q=24. [Order census C++](sims/threshold-ecc-min5.cpp), [all-t core census C++](sims/threshold-core-min5.cpp), [logs](sims/threshold-min5.log), [nine Lean algebra checks](sims/ThresholdMin5.lean). These prior results remain author-level; independent review and external priority confirmation needed.

## Outstanding obligations

1. Obtain independent mathematical review of the maximum-rule theorem, the convention diagnosis, A5's inverse/finite exclusion and A89's symbol recovery, at-most-three-pair determination, D<=5 and the four-pair endpoint/first-zero-one families and finite-order bound, and all-order cross-run endpoint restriction.
2. Resolve the survey's intended convention without counting the maximum-rule theorem as the standard solution. A related November 2026 cograph survey also states a direct-sum theorem explicitly using the maximum rule; its overlap must be considered in any maximum-rule priority decision.
3. For the standard rule, establish uniqueness for the remaining cores, or construct a genuine nonisomorphic cospectral pair. Every remaining core has at least four pairs and at least six one vertices. A remaining four-pair core must have final one length at least two and evade the other endpoint families above. All comparisons involving at most three pairs are settled. No search over unknown S,D is needed. Different run counts can now occur only at t=4 with the endpoint pattern (2,...,16) versus (1,1,...,1,2); this restriction itself does not exclude every larger-core case.

The survey's m=2 maximum-rule integrality conjecture is a distinct target, [threshold-eccentricity-integrality](../threshold-eccentricity-integrality/README.md).

